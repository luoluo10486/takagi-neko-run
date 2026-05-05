$ErrorActionPreference = "Stop"

$runDir = "C:\Users\HP\Documents\New project\takagi-neko-run"
$petSkillDir = Join-Path $env:USERPROFILE ".codex\skills\hatch-pet\scripts"
$generateScript = Join-Path $petSkillDir "generate_pet_images.py"
$statusScript = Join-Path $petSkillDir "pet_job_status.py"
$finalizeScript = Join-Path $petSkillDir "finalize_pet_run.py"
$pendingRows = @("waiting", "running", "review")

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw "python is not available in PATH."
}

if (-not (Test-Path $generateScript)) {
    throw "Missing generate script: $generateScript"
}

if (-not $env:OPENAI_API_KEY) {
    throw "OPENAI_API_KEY is not set. This fallback path calls the Images API directly."
}

Write-Host "Checking current pet job status..."
python $statusScript --run-dir $runDir

foreach ($row in $pendingRows) {
    Write-Host ""
    Write-Host "Generating pending row: $row"
    python $generateScript `
        --run-dir $runDir `
        --skip-base `
        --job-id $row `
        --model gpt-image-2 `
        --size 1024x1024
}

Write-Host ""
Write-Host "Re-checking job status..."
python $statusScript --run-dir $runDir

Write-Host ""
Write-Host "Finalizing pet run..."
python $finalizeScript --run-dir $runDir

