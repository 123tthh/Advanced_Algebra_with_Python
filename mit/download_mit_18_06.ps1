[CmdletBinding()]
param(
    [string]$Destination = (Join-Path $PSScriptRoot "MIT18.06"),
    [switch]$IncludeVideos,
    [switch]$KeepArchive
)

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$courseUrl = "https://ocw.mit.edu/courses/18-06-linear-algebra-spring-2010/"
$downloadPageUrl = "${courseUrl}download/"
$archiveUrl = "${courseUrl}18.06-spring-2010.zip"
$archivePath = Join-Path $Destination "18.06-spring-2010.zip"
$coursePath = Join-Path $Destination "course"

New-Item -ItemType Directory -Path $Destination -Force | Out-Null

if (-not (Test-Path -LiteralPath (Join-Path $coursePath "index.html"))) {
    Write-Host "Downloading the MIT OCW course package..."
    Invoke-WebRequest -Uri $archiveUrl -OutFile $archivePath -Resume

    Write-Host "Extracting course materials..."
    New-Item -ItemType Directory -Path $coursePath -Force | Out-Null
    Expand-Archive -LiteralPath $archivePath -DestinationPath $coursePath -Force
} else {
    Write-Host "Course package already exists; skipping it."
}

if ($IncludeVideos) {
    $videoPath = Join-Path $Destination "videos"
    New-Item -ItemType Directory -Path $videoPath -Force | Out-Null

    Write-Host "Finding official video downloads (this may total several GB)..."
    $page = Invoke-WebRequest -Uri $downloadPageUrl
    $videoUrls = $page.Links.href |
        Where-Object { $_ -match '^https?://(www\.)?archive\.org/.+\.(mp4|m4v)(\?.*)?$' } |
        Select-Object -Unique

    if (-not $videoUrls) {
        throw "No video links were found. MIT OCW may have changed the download page."
    }

    foreach ($videoUrl in $videoUrls) {
        $fileName = [Uri]::UnescapeDataString(([Uri]$videoUrl).Segments[-1])
        $target = Join-Path $videoPath $fileName
        if (Test-Path -LiteralPath $target) {
            Write-Host "Skipping existing video: $fileName"
            continue
        }

        Write-Host "Downloading video: $fileName"
        Invoke-WebRequest -Uri $videoUrl -OutFile $target -Resume
    }
}

if ((Test-Path -LiteralPath $archivePath) -and -not $KeepArchive) {
    Remove-Item -LiteralPath $archivePath
}

Write-Host "Done: $Destination"
Write-Host "Open: $(Join-Path $coursePath 'index.html')"
