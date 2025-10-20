# Znajduje pliki większe niż 100 MB na dysku C i zapisuje wynik do pliku tekstowego

Write-Host "Skanowanie dysku C:\ w poszukiwaniu plikow.." -ForegroundColor Cyan

$results = @()

Get-ChildItem -Path "C:\" -Recurse -File -Force -ErrorAction SilentlyContinue |
Where-Object { $_.Length -gt 100MB } |
Sort-Object Length -Descending |
ForEach-Object {
    $sizeMB = [math]::Round($_.Length / 1MB, 2)
    $results += "$($_.FullName); $sizeMB MB"
}

$results | Out-File -FilePath "znalezione_pliki.txt" -Encoding UTF8

Write-Host "zakonczono. Wyniki zapisano w folderze programu pod nazwa: znalezione_pliki.txt" -ForegroundColor Green