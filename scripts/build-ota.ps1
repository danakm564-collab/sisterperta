param(
    [switch]$SkipJavaCompile,
    [string]$KeystorePath = "$PSScriptRoot\..\keystore\sister-perta-release.jks",
    [string]$KeyAlias = "sister_perta",
    [string]$KeystorePass = "SisterPertaOta2026!",
    [string]$ApkPublicBaseUrl = "https://github.com/danakm564-collab/sisterperta/releases/latest/download",
    [string]$OutputApkName = "sister-deathcure-redesign.apk"
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..").Path
$env:JAVA_HOME = if ($env:JAVA_HOME -and (Test-Path "$env:JAVA_HOME\bin\java.exe")) { $env:JAVA_HOME } else { 'C:\Program Files\Eclipse Adoptium\jdk-11.0.30.7-hotspot' }
$sdk = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { "$env:LOCALAPPDATA\Android\Sdk" }
$bt = (Get-ChildItem "$sdk\build-tools" -Directory | Sort-Object Name -Descending | Select-Object -First 1).FullName
$androidJar = (Get-ChildItem "$sdk\platforms" -Directory | Sort-Object Name -Descending | Select-Object -First 1).FullName + "\android.jar"
$apktool = 'D:\Projek\dsh sister\_tools\apktool_3.0.3.jar'

if (-not $SkipJavaCompile) {
    Write-Output "=== [1/4] Compiling OTA Java sources -> DEX -> smali_classes3 ==="
    $tmp = "$root\_ota_build"
    if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
    New-Item -ItemType Directory -Path "$tmp\stubs_cls", "$tmp\app_cls", "$tmp\dex" -Force | Out-Null

    & "$env:JAVA_HOME\bin\javac.exe" --release 8 -cp $androidJar -d "$tmp\stubs_cls" "$root\ota-stubs\androidx\core\content\FileProvider.java"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    $javaSrcs = Get-ChildItem "$root\ota-src" -Recurse -Filter '*.java' | ForEach-Object { $_.FullName }
    & "$env:JAVA_HOME\bin\javac.exe" --release 8 -cp "$androidJar;$tmp\stubs_cls" -d "$tmp\app_cls" @javaSrcs
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    $cls = Get-ChildItem "$tmp\app_cls" -Recurse -Filter '*.class' | ForEach-Object { $_.FullName }
    & "$bt\d8.bat" --release --min-api 16 --lib $androidJar --output "$tmp\dex" @cls
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $tmpZip = "$tmp\ota_only.apk"
    $z = [System.IO.Compression.ZipFile]::Open($tmpZip, 'Create')
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($z, "$tmp\dex\classes.dex", 'classes.dex') | Out-Null
    $z.Dispose()

    & "$env:JAVA_HOME\bin\java.exe" -jar $apktool d -r -f $tmpZip -o "$tmp\smali_out"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    $dest = "$root\decoded\smali_classes3\com\unej\sisterforstudent\config\util"
    Get-ChildItem $dest -Filter 'OtaUpdate*.smali' -ErrorAction SilentlyContinue | Remove-Item -Force
    Copy-Item "$tmp\smali_out\smali\com\unej\sisterforstudent\config\util\OtaUpdate*.smali" $dest -Force
    Remove-Item -Recurse -Force $tmp
}

Write-Output "=== [2/4] Building APK via apktool ==="
& "$env:JAVA_HOME\bin\java.exe" -jar $apktool b "$root\decoded" -o "$root\_unsigned.apk"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Output "=== [3/4] Zipalign & Sign APK ==="
& "$bt\zipalign.exe" -f -p 4 "$root\_unsigned.apk" "$root\_aligned.apk"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$outApk = "$root\$OutputApkName"
& "$bt\apksigner.bat" sign --ks $KeystorePath --ks-key-alias $KeyAlias --ks-pass "pass:$KeystorePass" --key-pass "pass:$KeystorePass" --out $outApk "$root\_aligned.apk"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Remove-Item "$root\_unsigned.apk", "$root\_aligned.apk", "$outApk.idsig" -ErrorAction SilentlyContinue
& "$bt\apksigner.bat" verify --print-certs $outApk
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Output "=== [4/4] Updating public/version.json ==="
$yml = Get-Content "$root\decoded\apktool.yml" -Raw
$vCode = if ($yml -match 'versionCode:\s*(\d+)') { [int]$Matches[1] } else { 88 }
$vName = if ($yml -match 'versionName:\s*([^\r\n]+)') { $Matches[1].Trim() } else { 'deathcure' }
$apkSize = (Get-Item $outApk).Length
$sha256 = (Get-FileHash -Algorithm SHA256 $outApk).Hash.ToLower()

$pubDir = "$root\public"
New-Item -ItemType Directory -Path $pubDir -Force | Out-Null
Copy-Item $outApk "$pubDir\sister-for-perta.apk" -Force

$clFile = "$root\changelog.txt"
$existingCl = if (Test-Path $clFile) {
    @(Get-Content $clFile -Encoding UTF8 | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
} else {
    @(
        "Redesain tema Dark Botanical Observatory & logo baru",
        "Sistem pembaruan otomatis OTA in-app (unduh, validasi SHA-256, dan instal langsung timpa)"
    )
}
$manifest = [ordered]@{
    versionCode = $vCode
    versionName = $vName
    apkUrl = "$ApkPublicBaseUrl/sister-for-perta.apk"
    fallbackApkUrls = @(
        "https://sisterperta.vercel.app/sister-for-perta.apk",
        "https://sister.cure.my.id/sister-for-perta.apk"
    )
    apkSize = $apkSize
    sha256 = $sha256
    forceUpdate = $false
    changelog = $existingCl
}
$jsonText = $manifest | ConvertTo-Json -Depth 4
[System.IO.File]::WriteAllText("$pubDir\version.json", $jsonText, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "DONE! APK: $outApk (v$vCode / $vName, $apkSize bytes, sha256=$sha256)"
