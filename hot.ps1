param(
    [Parameter(Mandatory = $true)] [string] $Example,
    [string] $Runtime = (Join-Path $PSScriptRoot "..\fluxent\build\mingw\x86_64\release")
)

$env:PATH = "$((Resolve-Path $Runtime).Path);$env:PATH"
Push-Location $PSScriptRoot
try {
    ":hot" | cabal repl "exe:$Example" --flags=hot "--repl-options=-ghci-script=hot.ghci"
} finally {
    Pop-Location
}
