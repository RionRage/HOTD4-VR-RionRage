# Build a game's Vulkan Quest APK on Windows: .\build-win.ps1 hotd4|hotd4sp
# .\build-win.ps1 hotd4 -WithGame D:\Games\ROMs\HOTD4  -> an APK with the game inside (personal use)
param([string]$Game,[string]$WithGame)
$ErrorActionPreference = 'Stop'
$root = 'D:\Games\_builders\lrp'
$sdk = 'D:\Games\_builders\android\sdk'
$env:JAVA_HOME = 'D:\Games\_builders\android\jdk'
$env:ANDROID_HOME = $sdk
$env:LINDBERGH_FIXED_PACK = "$root\apk-assets\$Game\fixed.lvsp"
$env:PATH = "$sdk\cmake\3.31.6\bin;$env:LOCALAPPDATA\HOTD4-Builder\msys64\mingw64\bin;$env:PATH"
$a = "$root\apk-assets\$Game"
$extra = @()
if (Test-Path "$a\pipelines.lvpr") { $extra += @('--pipeline-recipes', "$a\pipelines.lvpr") }
if (Test-Path "$a\pipelines.bin") { $extra += @('--pipeline-cache', "$a\pipelines.bin") }
if ($WithGame) { $extra += @('--with-game', $WithGame) }
$apk = @{ hotd4 = 'HouseOfTheDead4VR'; hotd4sp = 'HouseOfTheDead4SpecialVR' }[$Game]
python "$root\quest\build_vulkan.py" $Game --sdk $sdk --deps D:\Games\_builders\deps --jobs 16 --gradle-online --release v0.4.7 `
    --shader-pack "$a\game.lvsp" --gl-headers-root D:\Games\_builders\deps\gl-headers @extra `
    --output "D:\Games\_builders\frame\custom\$apk-custom$(if ($WithGame) { '-with-game' }).apk"
if ($LASTEXITCODE) { throw "build failed" }
"BUILD DONE"
