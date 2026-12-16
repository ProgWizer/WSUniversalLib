$ErrorActionPreference = 'Stop'
Add-Type -Path (Join-Path $PSScriptRoot 'dll/WSUniversalLib.dll')
$calc = New-Object WSUniversalLib.Calculation
$cases = @(
    @(3,1,15,200,10,5552),
    @(1,1,5,1800,2,10174),
    @(2,2,5,2156,3,14657),
    @(1,2,1,1,0,2),
    @(2,1,5,997,0,7000),
    @(3,2,1,99.99,100,0),
    @(1,1,1,0.01,0,1),
    @(0,1,1,200,10,-1),
    @(4,1,1,200,10,-1),
    @(1,3,1,200,10,-1),
    @(1,0,1,200,10,-1),
    @(1,1,0,200,10,-1),
    @(1,1,-1,200,10,-1),
    @(1,1,1,0,10,-1),
    @(1,1,1,-5,10,-1),
    @(1,1,1,200,-1,-1),
    @(1,1,1,200,101,-1),
    @(1,1,1,[float]::NaN,10,-1),
    @(1,1,1,200,[float]::PositiveInfinity,-1),
    @(3,1,2147483647,200,0,-1)
)
foreach ($case in $cases) {
    $result = $calc.GetQuantityForOrder($case[0],$case[1],$case[2],$case[3],$case[4])
    if ($result -ne $case[5]) { throw "Case $case returned $result" }
}
Write-Output "Passed $($cases.Count) tests. PDF example: $($calc.GetQuantityForOrder(3,1,15,200,10))"
