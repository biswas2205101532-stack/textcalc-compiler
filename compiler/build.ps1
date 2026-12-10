$ErrorActionPreference = "Stop"

Push-Location $PSScriptRoot
try {
    Write-Host "Building TextCalc with Bison, Flex and GCC..."

    bison -d parser.y
    if ($LASTEXITCODE -ne 0) { throw "Bison failed. Check parser.y and your PATH." }

    flex lexer.l
    if ($LASTEXITCODE -ne 0) { throw "Flex failed. Check lexer.l and your PATH." }

    gcc parser.tab.c lex.yy.c -o textcalc.exe
    if ($LASTEXITCODE -ne 0) { throw "GCC failed. Check the compiler output." }

    Write-Host "Build successful: textcalc.exe"
}
finally {
    Pop-Location
}
