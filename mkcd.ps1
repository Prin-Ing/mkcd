# mkcd: create directories (like mkdir -p), then cd into the last one.
# Dot-source this file from your PowerShell profile:  . path\to\mkcd.ps1

function mkcd {
    param(
        [Parameter(Mandatory = $true, ValueFromRemainingArguments = $true)]
        [string[]]$Path
    )
    foreach ($p in $Path) {
        New-Item -ItemType Directory -Force -Path $p -ErrorAction Stop | Out-Null
    }
    Set-Location -LiteralPath $Path[-1]
}
