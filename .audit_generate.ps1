param(
    [string]$Root = 'C:\Users\marti\Documents\BlackMarkDominion\all-repositories'
)

$ErrorActionPreference = 'Continue'
$Output = Join-Path $Root 'company-platform-audit'
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$classification = @{
    'Aphelion-Research--dominion' = @('Integrated Python/C++ quantitative platform','internal platform','high')
    'Aphelion-Research--Finance-101' = @('Finance and quantitative-methods course','educational','low')
    'Aphelion-Research--from' = @('C++/CUDA research, data, simulation, and command platform','production candidate','critical')
    'Aphelion-Research--Future-engine' = @('Point-in-time feature engineering library','research tool','high')
    'Aphelion-Research--GIGA-NI' = @('Python/C++ quantitative platform integration branch','prototype platform','high')
    'Aphelion-Research--VORTEX' = @('XAUUSD strategy research and validation framework','research tool','critical')
    'Aphelion-Research--Website' = @('Blackmark Dominion institutional website','supporting product','medium')
    'Aphelion-Research--WSL' = @('Dominion WSL research workstation and historical quant workspace','legacy evidence repository','critical')
    'MatinDeevv--31232131' = @('Hackathon static web page','unrelated','low')
    'MatinDeevv--agi' = @('Automated mathematics/problem-solving experiment archive','experiment','low')
    'MatinDeevv--Aphelion-nueral' = @('Neural/ML and regime-research modules','research prototype','high')
    'MatinDeevv--Aphelion-Reasearch' = @('Legacy Aphelion quantitative platform','legacy prototype','high')
    'MatinDeevv--aphelion-research-hub' = @('Aphelion research-content website','prototype website','medium')
    'MatinDeevv--bmd' = @('Blackmark Dominion institutional website duplicate','supporting product','medium')
    'MatinDeevv--cpp-cooker' = @('C++ evolutionary strategy, replay, and robustness engine','research prototype','high')
    'MatinDeevv--data' = @('Data repository shell','stub','low')
    'MatinDeevv--DataPipeline' = @('MT5 ingestion and versioned dataset compiler','internal platform','critical')
    'MatinDeevv--dataset' = @('Empty repository shell','empty','low')
    'MatinDeevv--dominion' = @('Nested Dominion/Aphelion platform copy','legacy duplicate','high')
    'MatinDeevv--from' = @('Earlier personal FROM C++/CUDA platform fork','legacy platform','critical')
    'MatinDeevv--MatinDeevv' = @('GitHub profile content','unrelated','low')
    'MatinDeevv--merger' = @('Consolidation staging repository with extracted snapshots','archive/integration staging','high')
    'MatinDeevv--nacktester' = @('Python backtester and strategy-bundle experiments','research prototype','critical')
    'MatinDeevv--silver-spork' = @('Blackmark Dominion website variant','supporting product','medium')
    'MatinDeevv--traderbolt' = @('Small neural XAUUSD simulator/trader prototype','prototype','high')
    'MatinDeevv--traderguy' = @('README-only repository shell','stub','low')
    'MatinDeevv--vm' = @('Empty repository shell','empty','low')
    'MatinDeevv--wsl' = @('Dominion local-first research and engineering workstation','internal platform','high')
}

$repos = Get-ChildItem -LiteralPath $Root -Directory -Force |
    Where-Object { $_.Name -ne 'company-platform-audit' } |
    Sort-Object Name

$inventory = New-Object System.Collections.Generic.List[object]
$artifacts = New-Object System.Collections.Generic.List[object]
$evidence = New-Object System.Collections.Generic.List[string]
$repoNumber = 0
$artifactNumber = 0

foreach ($repo in $repos) {
    $repoNumber++
    $repoId = 'R{0:d3}' -f $repoNumber
    $gitDir = Join-Path $repo.FullName '.git'
    $isGit = Test-Path -LiteralPath $gitDir
    $head = $null
    $branch = $null
    $lastCommit = $null
    $remote = $null
    $commitCount = 0
    $dirtyTracked = 0
    $untracked = 0
    $ignored = 0
    $branches = 0
    $tags = 0
    $ahead = $null
    $behind = $null
    $trackedRows = @()

    if ($isGit) {
        $headValue = git -C $repo.FullName show-ref --head --hash HEAD 2>$null
        if ($LASTEXITCODE -eq 0 -and $headValue) { $head = [string]($headValue | Select-Object -First 1) }
        $branch = [string](git -C $repo.FullName branch --show-current 2>$null)
        if (-not $branch) { $branch = '(unborn/detached)' }
        $lastCommitValue = git -C $repo.FullName log -1 --format=%cI 2>$null
        if ($LASTEXITCODE -eq 0) { $lastCommit = [string]$lastCommitValue }
        $remote = [string](git -C $repo.FullName remote get-url origin 2>$null)
        if ($remote) { $remote = $remote -replace '(https?://)[^/@]+@', '$1[redacted]@' }
        $dirtyTracked = @(git -C $repo.FullName status --porcelain=v1 -uno 2>$null).Count
        $untracked = @(git -C $repo.FullName ls-files --others --exclude-standard 2>$null).Count
        $ignored = @(git -C $repo.FullName ls-files --others --ignored --exclude-standard 2>$null).Count
        $branches = @(git -C $repo.FullName for-each-ref refs/heads --format='%(refname)' 2>$null).Count
        $tags = @(git -C $repo.FullName tag -l 2>$null).Count
        if ($head) {
            $commitCount = [int](git -C $repo.FullName rev-list --count HEAD 2>$null)
            $trackedRows = @(git -C $repo.FullName ls-tree -rl -r HEAD 2>$null)
        }
        $ab = [string](git -C $repo.FullName rev-list --left-right --count '@{upstream}...HEAD' 2>$null)
        if ($LASTEXITCODE -eq 0 -and $ab) {
            $parts = $ab -split '\s+'
            if ($parts.Count -ge 2) { $behind = [int]$parts[0]; $ahead = [int]$parts[1] }
        }
    }

    $fileCount = 0
    $presentFiles = 0
    [int64]$bytes = 0
    $extensions = @{}
    $testFiles = 0
    $docFiles = 0
    $ciFiles = 0
    $infraFiles = 0
    $manifests = New-Object System.Collections.Generic.List[string]

    foreach ($row in $trackedRows) {
        if ($row -notmatch '^\d+\s+blob\s+([0-9a-f]+)\s+(-|\d+)\t(.*)$') { continue }
        $blob = $Matches[1]
        $treeSize = if ($Matches[2] -eq '-') { 0 } else { [int64]$Matches[2] }
        $rel = $Matches[3]
        $full = Join-Path $repo.FullName $rel
        $actualSize = $treeSize
        if (Test-Path -LiteralPath $full -PathType Leaf) {
            $presentFiles++
            $actualSize = (Get-Item -LiteralPath $full).Length
        }
        $fileCount++
        $bytes += $actualSize
        $ext = [IO.Path]::GetExtension($rel).ToLowerInvariant()
        if (-not $ext) { $ext = '[none]' }
        if (-not $extensions.ContainsKey($ext)) { $extensions[$ext] = 0 }
        $extensions[$ext]++
        if ($rel -match '(^|[\\/])(tests?|specs?)([\\/]|$)' -or $rel -match '(^|[\\/])(test_|.*_test\.|.*\.test\.|.*\.spec\.)') { $testFiles++ }
        if ($rel -match '(^|[\\/])(README|CHANGELOG|CONTRIBUTING|docs?)([\\/.]|$)') { $docFiles++ }
        if ($rel -match '(^|[\\/])\.github[\\/]workflows[\\/]') { $ciFiles++ }
        if ($rel -match '(^|[\\/])(Dockerfile|docker-compose|compose\.ya?ml|k8s|kubernetes|terraform|helm)') { $infraFiles++ }
        if ($rel -match '(^|[\\/])(pyproject\.toml|setup\.py|setup\.cfg|requirements[^\\/]*\.txt|Pipfile|poetry\.lock|uv\.lock|package\.json|package-lock\.json|pnpm-lock\.yaml|yarn\.lock|Cargo\.toml|Cargo\.lock|CMakeLists\.txt|vcpkg\.json|go\.mod|Dockerfile|docker-compose[^\\/]*\.ya?ml|Makefile)$') { $manifests.Add($rel) }

        $strongArtifactExt = $ext -match '^\.(csv|tsv|parquet|arrow|feather|h5|hdf5|nc|sqlite|db|duckdb|jsonl|pkl|pickle|joblib|onnx|pt|pth|ckpt|safetensors|ipynb|pdf|xlsx|xls|html|zip|7z|tar|gz|bi5|xml|log)$'
        $contextArtifact = ($ext -match '^\.(json|yaml|yml|toml|txt|md)$') -and ($rel -match '(^|[\\/])(data|datasets|reports?|results?|outputs?|artifacts?|models?|checkpoints?|logs?|experiments?|backtests?|trades?|ledgers?|archive)([\\/]|$)' -or $rel -match '(manifest|metrics|result|report|ledger|trade|equity|backtest|model|experiment|study|audit)')
        if ($strongArtifactExt -or $contextArtifact) {
            $artifactNumber++
            $artifactId = 'A{0:d4}' -f $artifactNumber
            $role = if ($rel -match '(^|[\\/])(data|datasets)([\\/]|$)') { 'data' } elseif ($rel -match '(^|[\\/])(models?|checkpoints?)([\\/]|$)' -or $ext -match '^\.(pkl|pickle|joblib|onnx|pt|pth|ckpt|safetensors)$') { 'model' } elseif ($rel -match 'report|result|output|equity|backtest') { 'report/result' } elseif ($rel -match 'log') { 'log' } elseif ($ext -match '^\.(zip|7z|tar|gz)$') { 'archive' } else { 'unknown/derived' }
            $sensitive = [bool]($rel -match '(secret|credential|account|private|\.env)')
            $artifacts.Add([pscustomobject]@{
                artifact_id = $artifactId
                repository_id = $repoId
                repository = $repo.Name
                path = $rel
                type = $ext
                role = $role
                size_bytes = $actualSize
                git_blob = $blob
                instruments = if ($rel -match '(?i)xau|gold') { 'XAU/gold (path inference)' } elseif ($rel -match '(?i)xag|silver') { 'XAG/silver (path inference)' } else { 'unknown' }
                period = 'unknown'
                producer_trace = 'not yet traced'
                reproducibility = 'unknown'
                sensitive_path_indicator = $sensitive
                anomalies = if (-not (Test-Path -LiteralPath $full -PathType Leaf)) { 'missing from worktree; present in HEAD' } else { '' }
                decision_use = 'census; materiality reviewed separately'
            })
        }
    }

    $topExtensions = @($extensions.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 10 | ForEach-Object { '{0}:{1}' -f $_.Key, $_.Value }) -join ';'
    $meta = $classification[$repo.Name]
    if (-not $meta) { $meta = @('Unclassified','unknown','medium') }
    $inventory.Add([pscustomobject]@{
        repository_id = $repoId
        local_name = $repo.Name
        local_path = $repo.FullName
        remote = $remote
        branch = $branch
        head = $head
        last_commit = $lastCommit
        commit_count = $commitCount
        dirty_tracked_paths = $dirtyTracked
        untracked_files = $untracked
        ignored_files = $ignored
        local_branches = $branches
        tags = $tags
        ahead = $ahead
        behind = $behind
        tracked_files = $fileCount
        present_tracked_files = $presentFiles
        tracked_bytes = $bytes
        test_files = $testFiles
        documentation_files = $docFiles
        ci_files = $ciFiles
        infrastructure_files = $infraFiles
        major_extensions = $topExtensions
        manifests = (@($manifests | Sort-Object -Unique) -join ';')
        likely_purpose = $meta[0]
        maturity = $meta[1]
        audit_priority = $meta[2]
        relationship_note = 'pending lineage synthesis'
        inventory_confidence = if ($repo.Name -eq 'Aphelion-Research--WSL') { 0.70 } else { 0.95 }
    })
    $evidence.Add(([ordered]@{
        evidence_id = 'E{0:d4}' -f $repoNumber
        repository_id = $repoId
        observed_at = '2026-07-11T23:00:00-04:00'
        source = 'local Git/file inventory'
        locator = $repo.FullName
        fact = ('Git={0}; HEAD={1}; tracked={2}; present={3}; dirty_tracked={4}' -f $isGit,$head,$fileCount,$presentFiles,$dirtyTracked)
        status = 'observed'
    } | ConvertTo-Json -Compress))
}

$inventory | Export-Csv -LiteralPath (Join-Path $Output 'repository_inventory.csv') -NoTypeInformation -Encoding UTF8
[IO.File]::WriteAllText((Join-Path $Output 'repository_inventory.json'), ($inventory | ConvertTo-Json -Depth 5), $Utf8NoBom)
$artifacts | Export-Csv -LiteralPath (Join-Path $Output 'artifact_inventory.csv') -NoTypeInformation -Encoding UTF8
[IO.File]::WriteAllLines((Join-Path $Output 'evidence_ledger.jsonl'), $evidence, $Utf8NoBom)

[pscustomobject]@{
    repositories = $inventory.Count
    artifacts = $artifacts.Count
    evidence_rows = $evidence.Count
    output = $Output
} | ConvertTo-Json -Compress
