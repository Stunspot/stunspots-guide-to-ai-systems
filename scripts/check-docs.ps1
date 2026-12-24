[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = (git rev-parse --show-toplevel).Trim()
if (-not $repoRoot) {
    throw 'Run this script inside the Git repository.'
}

Push-Location $repoRoot
try {
    $failures = [System.Collections.Generic.List[string]]::new()

    function Add-Failure {
        param([string]$Message)
        $failures.Add($Message)
    }

    function Get-TextSha256 {
        param([string]$Path)
        return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
    }

    function Get-H1Counts {
        param([System.IO.FileInfo[]]$Files)

        $counts = [System.Collections.Generic.Dictionary[string, int]]::new([System.StringComparer]::Ordinal)
        foreach ($file in $Files) {
            foreach ($line in [System.IO.File]::ReadLines($file.FullName)) {
                if (-not $line.StartsWith('# ')) {
                    continue
                }

                $heading = $line.Substring(2).Trim()
                if ($counts.ContainsKey($heading)) {
                    $counts[$heading]++
                }
                else {
                    $counts[$heading] = 1
                }
            }
        }
        return $counts
    }

    function Get-NormalizedMarkdown {
        param([string]$Path)

        $fullPath = if ([System.IO.Path]::IsPathRooted($Path)) {
            $Path
        }
        else {
            Join-Path $repoRoot $Path
        }

        return [System.IO.File]::ReadAllText($fullPath).
            TrimStart([char[]]@([char]0xFEFF)).
            Replace("`r`n", "`n").
            Replace("`r", "`n")
    }

    function Get-CanonicalReportBody {
        param([System.IO.FileInfo]$Report)

        $text = Get-NormalizedMarkdown $Report.FullName
        if ($text.StartsWith("---`n")) {
            $fmMatch = [regex]::Match($text, '\A---\n[\s\S]*?\n---\n+')
            if ($fmMatch.Success) {
                $text = $text.Substring($fmMatch.Length)
            }
        }
        $matches = [regex]::Matches($text, '(?m)^## Attribution[ \t]*$')
        if ($matches.Count -ne 1) {
            Add-Failure "$($Report.FullName) has $($matches.Count) attribution boundaries; expected 1."
            return $null
        }

        return $text.Substring(0, $matches[0].Index).TrimEnd([char[]]"`n")
    }

    function Test-LocalTarget {
        param(
            [string]$SourcePath,
            [string]$RawTarget
        )

        $target = [System.Net.WebUtility]::HtmlDecode($RawTarget.Trim())
        $target = $target.Trim('<', '>', '"', "'")

        if (-not $target -or
            $target.StartsWith('#') -or
            $target.StartsWith('//') -or
            $target.Contains('{{') -or
            $target.Contains('{%') -or
            $target -match '^[A-Za-z][A-Za-z0-9+.-]*:') {
            return
        }

        $cut = $target.IndexOfAny([char[]]'?#')
        if ($cut -ge 0) {
            $target = $target.Substring(0, $cut)
        }
        if (-not $target) {
            return
        }

        try {
            $target = [System.Uri]::UnescapeDataString($target)
        }
        catch {
            Add-Failure "$SourcePath has an invalid encoded target: $RawTarget"
            return
        }

        if ($target.StartsWith('/')) {
            $resolved = Join-Path $repoRoot $target.TrimStart('/')
        }
        else {
            $sourceDirectory = Split-Path -Parent (Join-Path $repoRoot $SourcePath)
            $resolved = Join-Path $sourceDirectory $target
        }

        try {
            $resolved = [System.IO.Path]::GetFullPath($resolved)
        }
        catch {
            Add-Failure "$SourcePath has an invalid local target: $RawTarget"
            return
        }

        if (-not (Test-Path -LiteralPath $resolved)) {
            Add-Failure "$SourcePath -> $RawTarget (missing local target)"
        }
    }

    $requiredSupportFiles = @(
        'README.md',
        'CONTRIBUTING.md',
        'SUPPORT.md',
        'SECURITY.md',
        'LICENSE.md',
        'NOTICE.md',
        'CITATION.cff',
        'docs/CITATION.cff',
        'docs/index.md',
        'docs/how-to-use-this-canon.md',
        'docs/canon-map.md',
        'docs/knowledge-packs.md',
        'docs/agents-skills-augments-tools-and-capabilities.md',
        'docs/worked-example-promptcraft.md',
        'docs/worked-example-refund-agent.md',
        'docs/assets/brand/stunspots-guide-readme-hero.png',
        'docs/assets/brand/stunspots-guide-pages-hero.png',
        'docs/assets/brand/stunspots-guide-social-preview.png'
    )
    foreach ($required in $requiredSupportFiles) {
        if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
            Add-Failure "Required support file is missing: $required"
        }
    }

    $allRepositoryFiles = @(git ls-files --cached --others --exclude-standard)
    if ($LASTEXITCODE -ne 0) {
        throw 'git ls-files failed.'
    }

    $debrisNames = @('README copy.md', 'stunspots-guide-readme-hero.jpg', '.DS_Store', 'Thumbs.db')
    foreach ($path in $allRepositoryFiles) {
        $leaf = Split-Path -Leaf $path
        if ($debrisNames -contains $leaf -or $leaf -match '\.(bak|tmp)$') {
            Add-Failure "Packaging debris is present: $path"
        }
    }

    $expectedLicenseHash = 'f5b745ef98087f531e719ee8ca6a96809444573ecc7173c6fa68eaad39b3cc3f'
    if (Test-Path -LiteralPath 'LICENSE.md' -PathType Leaf) {
        $actualLicenseHash = Get-TextSha256 'LICENSE.md'
        if ($actualLicenseHash -ne $expectedLicenseHash) {
            Add-Failure "LICENSE.md SHA-256 mismatch: expected $expectedLicenseHash, got $actualLicenseHash"
        }
    }

    if ((Test-Path -LiteralPath 'CITATION.cff') -and (Test-Path -LiteralPath 'docs/CITATION.cff')) {
        $rootCff = [System.IO.File]::ReadAllBytes((Join-Path $repoRoot 'CITATION.cff'))
        $pagesCff = [System.IO.File]::ReadAllBytes((Join-Path $repoRoot 'docs/CITATION.cff'))
        if (-not [System.Linq.Enumerable]::SequenceEqual($rootCff, $pagesCff)) {
            Add-Failure 'CITATION.cff and docs/CITATION.cff are not byte-identical.'
        }
    }

    $brandImagePaths = @(
        'docs/assets/brand/stunspots-guide-readme-hero.png',
        'docs/assets/brand/stunspots-guide-pages-hero.png',
        'docs/assets/brand/stunspots-guide-social-preview.png'
    )
    $brandImageHash = $null
    if (($brandImagePaths | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf }).Count -eq $brandImagePaths.Count) {
        $brandImageHashes = @($brandImagePaths | ForEach-Object {
            (Get-FileHash -LiteralPath $_ -Algorithm SHA256).Hash.ToLowerInvariant()
        })
        $uniqueBrandImageHashes = @($brandImageHashes | Sort-Object -Unique)
        if ($uniqueBrandImageHashes.Count -ne 1) {
            Add-Failure 'README, Pages hero, and social-preview images are not byte-identical.'
        }
        else {
            $brandImageHash = $uniqueBrandImageHashes[0]
        }
    }

    $reportFiles = @(Get-ChildItem -LiteralPath 'docs' -Recurse -File -Filter 'ai-eng-*.md' |
        Where-Object { $_.Directory.Name -match '^volume-\d{2}$' } |
        Sort-Object FullName)
    if ($reportFiles.Count -ne 37) {
        Add-Failure "Expected 37 canonical reports, found $($reportFiles.Count)."
    }

    $partPacks = @(Get-ChildItem -LiteralPath 'knowledge-packs/by-part' -File -Filter '*.md' | Sort-Object FullName)
    $volumePacks = @(Get-ChildItem -LiteralPath 'knowledge-packs/by-volume' -File -Filter '*.md' | Sort-Object FullName)
    $omnibusPacks = @(Get-ChildItem -LiteralPath 'knowledge-packs/omnibus' -File -Filter '*.md' | Sort-Object FullName)
    if ($partPacks.Count -ne 5) { Add-Failure "Expected 5 by-part packs, found $($partPacks.Count)." }
    if ($volumePacks.Count -ne 12) { Add-Failure "Expected 12 by-volume packs, found $($volumePacks.Count)." }
    if ($omnibusPacks.Count -ne 1) { Add-Failure "Expected 1 omnibus pack, found $($omnibusPacks.Count)." }

    if ($partPacks.Count -gt 0 -and $volumePacks.Count -gt 0 -and $omnibusPacks.Count -gt 0) {
        $partHeadings = Get-H1Counts $partPacks
        $volumeHeadings = Get-H1Counts $volumePacks
        $omnibusHeadings = Get-H1Counts $omnibusPacks

        foreach ($report in $reportFiles) {
            $firstHeading = [System.IO.File]::ReadLines($report.FullName) |
                Where-Object { $_.StartsWith('# ') } |
                Select-Object -First 1
            if (-not $firstHeading) {
                Add-Failure "$($report.FullName) has no level-one report heading."
                continue
            }

            $heading = $firstHeading.Substring(2).Trim()
            foreach ($packSet in @(
                @{ Name = 'by-part'; Counts = $partHeadings },
                @{ Name = 'by-volume'; Counts = $volumeHeadings },
                @{ Name = 'omnibus'; Counts = $omnibusHeadings }
            )) {
                $count = if ($packSet.Counts.ContainsKey($heading)) { $packSet.Counts[$heading] } else { 0 }
                if ($count -ne 1) {
                    Add-Failure "$($packSet.Name) coverage for '$heading' is $count; expected 1."
                }
            }
        }
    }

    $canonicalPackBodyChecks = 0
    $normalizedPacks = @{}
    foreach ($pack in @($partPacks + $volumePacks + $omnibusPacks)) {
        $normalizedPacks[$pack.FullName] = Get-NormalizedMarkdown $pack.FullName
    }

    foreach ($report in $reportFiles) {
        $body = Get-CanonicalReportBody $report
        if (-not $body) {
            continue
        }

        $volumeNumber = [int]$report.Directory.Name.Substring('volume-'.Length)
        $partNumber = if ($volumeNumber -le 4) {
            1
        }
        elseif ($volumeNumber -le 6) {
            2
        }
        elseif ($volumeNumber -le 8) {
            3
        }
        elseif ($volumeNumber -le 10) {
            4
        }
        else {
            5
        }

        $expectedPacks = @{
            'by-volume' = @($volumePacks | Where-Object {
                $_.Name -like ('stunspots-guide-volume-{0:d2}-*' -f $volumeNumber)
            })
            'by-part' = @($partPacks | Where-Object {
                $_.Name -like ('stunspots-guide-part-{0:d2}-*' -f $partNumber)
            })
            'omnibus' = @($omnibusPacks)
        }

        foreach ($tier in $expectedPacks.Keys) {
            if ($expectedPacks[$tier].Count -ne 1) {
                Add-Failure "$tier mapping for $($report.Name) resolved to $($expectedPacks[$tier].Count) packs; expected 1."
                continue
            }

            $pack = $expectedPacks[$tier][0]
            $packText = $normalizedPacks[$pack.FullName]
            $first = $packText.IndexOf($body, [System.StringComparison]::Ordinal)
            $last = $packText.LastIndexOf($body, [System.StringComparison]::Ordinal)

            if ($first -lt 0) {
                Add-Failure "$tier pack $($pack.Name) does not contain the exact canonical body of $($report.Name)."
            }
            elseif ($first -ne $last) {
                Add-Failure "$tier pack $($pack.Name) contains the canonical body of $($report.Name) more than once."
            }
            else {
                $canonicalPackBodyChecks++
            }
        }
    }

    $markdownFiles = @($allRepositoryFiles | Where-Object { $_ -match '\.md$' -and (Test-Path -LiteralPath $_ -PathType Leaf) })
    $jsonOpeningPattern = [regex]::new('(?mi)^[ ]{0,3}```json[ \t]*\r?$')
    $jsonFencePattern = [regex]::new('(?msi)^[ ]{0,3}```json[ \t]*\r?\n(.*?)^[ ]{0,3}```[ \t]*\r?$')
    $markdownTargetPattern = [regex]::new('!?\[[^\]]*\]\((?<target><[^>]+>|[^)\s]+)(?:\s+["''][^"'']*["''])?\)')
    $htmlTargetPattern = [regex]::new('(?i)(?:href|src)\s*=\s*["''](?<target>[^"'']+)["'']')
    $jsonBlockCount = 0

    foreach ($path in $markdownFiles) {
        $text = [System.IO.File]::ReadAllText((Join-Path $repoRoot $path))

        $jsonOpenings = $jsonOpeningPattern.Matches($text).Count
        $jsonMatches = $jsonFencePattern.Matches($text)
        if ($jsonOpenings -ne $jsonMatches.Count) {
            Add-Failure "$path has $jsonOpenings fenced JSON opening(s) but $($jsonMatches.Count) complete block(s)."
        }

        foreach ($match in $jsonMatches) {
            $jsonBlockCount++
            try {
                if ($PSVersionTable.PSVersion.Major -ge 6) {
                    $null = $match.Groups[1].Value | ConvertFrom-Json -Depth 100
                }
                else {
                    $null = $match.Groups[1].Value | ConvertFrom-Json
                }
            }
            catch {
                Add-Failure "$path has invalid fenced JSON: $($_.Exception.Message)"
            }
        }

        foreach ($match in $markdownTargetPattern.Matches($text)) {
            Test-LocalTarget $path $match.Groups['target'].Value
        }
        foreach ($match in $htmlTargetPattern.Matches($text)) {
            Test-LocalTarget $path $match.Groups['target'].Value
        }
    }

    $htmlFiles = @($allRepositoryFiles | Where-Object { $_ -match '\.html$' -and (Test-Path -LiteralPath $_ -PathType Leaf) })
    foreach ($path in $htmlFiles) {
        $text = [System.IO.File]::ReadAllText((Join-Path $repoRoot $path))
        foreach ($match in $htmlTargetPattern.Matches($text)) {
            Test-LocalTarget $path $match.Groups['target'].Value
        }
    }

    $cssFiles = @($allRepositoryFiles | Where-Object { $_ -match '\.css$' -and (Test-Path -LiteralPath $_ -PathType Leaf) })
    $cssTargetPattern = [regex]::new('(?i)url\(\s*(?<target>[^)]+?)\s*\)')
    foreach ($path in $cssFiles) {
        $text = [System.IO.File]::ReadAllText((Join-Path $repoRoot $path))
        foreach ($match in $cssTargetPattern.Matches($text)) {
            Test-LocalTarget $path $match.Groups['target'].Value
        }
    }

    if ($failures.Count -gt 0) {
        Write-Host "Documentation integrity FAILED ($($failures.Count) finding(s)):" -ForegroundColor Red
        foreach ($failure in $failures) {
            Write-Host " - $failure" -ForegroundColor Red
        }
        exit 1
    }

    Write-Host 'Documentation integrity PASS' -ForegroundColor Green
    Write-Host " - canonical reports: $($reportFiles.Count)"
    Write-Host " - knowledge packs: $($partPacks.Count) by part, $($volumePacks.Count) by volume, $($omnibusPacks.Count) omnibus"
    Write-Host " - exact canonical report bodies in expected packs: $canonicalPackBodyChecks"
    Write-Host " - Markdown files checked: $($markdownFiles.Count)"
    Write-Host " - fenced JSON blocks parsed: $jsonBlockCount"
    Write-Host " - license SHA-256: $expectedLicenseHash"
    Write-Host " - shared published brand image SHA-256: $brandImageHash"
}
finally {
    Pop-Location
}
