Write-Host "Compiling the project..."
If (-Not (Test-Path "build\classes")) {
    New-Item -ItemType Directory -Force -Path "build\classes" | Out-Null
}
Get-ChildItem -Path src -Filter *.java -Recurse | Select-Object -ExpandProperty FullName | Out-File -Encoding ASCII sources.txt
cmd /c "javac -Xlint:none -cp `"lib/*`" -d build\classes @sources.txt"
if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation failed."
    exit $LASTEXITCODE
}
Write-Host "Launching Pharmacy Management System..."
cmd /c "java -cp `"build\classes;lib\*`" main.Login"
