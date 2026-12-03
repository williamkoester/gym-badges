# Zips the datapack and resource pack into .\dist and prints the SHA-1 for server.properties.
# (Uses .NET directly: Compress-Archive in Windows PowerShell writes "\" paths that Minecraft can't read.)
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = $PSScriptRoot
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
foreach ($kind in 'datapack', 'resourcepack') {
    $src = (Resolve-Path -LiteralPath (Join-Path $root "$kind\Gym Badges")).Path
    $zipPath = Join-Path $dist "GymBadges-$kind.zip"
    if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath }
    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
    try {
        Get-ChildItem -LiteralPath $src -Recurse -File | ForEach-Object {
            $entry = $_.FullName.Substring($src.Length + 1).Replace('\', '/')
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $entry) | Out-Null
        }
    } finally { $zip.Dispose() }
    Write-Host "Built $zipPath"
}
$sha = (Get-FileHash -Algorithm SHA1 (Join-Path $dist 'GymBadges-resourcepack.zip')).Hash.ToLower()
Write-Host ""
Write-Host "resource-pack-sha1=$sha"
