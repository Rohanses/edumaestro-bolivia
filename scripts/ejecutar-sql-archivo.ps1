param([Parameter(Mandatory)][string]$archivo)
$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

$sql = [System.IO.File]::ReadAllText($archivo, [System.Text.Encoding]::UTF8)
$obj = [PSCustomObject]@{ query = $sql }
$payload = $obj | ConvertTo-Json -Compress
$payloadBytes = [System.Text.Encoding]::UTF8.GetBytes($payload)

try {
  Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payloadBytes | Out-Null
  Write-Output "OK: $archivo ejecutado"
} catch {
  Write-Output "ERR: $($_.Exception.Message)"
  if ($_.ErrorDetails) { Write-Output $_.ErrorDetails.Message }
}
