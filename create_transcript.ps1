$transcript = 'C:\Users\HP\.gemini\antigravity\brain\f84d6921-fe2e-4cab-8813-823c50d6c113\.system_generated\logs\transcript.jsonl'
$outPath = 'C:\Users\HP\OneDrive\Documents\New folder\Alberto_062502096\conversation.md'
$lines = Get-Content $transcript -Encoding UTF8
$out = @()
$i = 1
foreach ($line in $lines) {
  $obj = $line | ConvertFrom-Json
  $role = if ($obj.source -eq 'USER_EXPLICIT' -or $obj.source -eq 'USER_INPUT') { 'User' } else { 'Assistant' }
  $ts = $obj.created_at
  $content = $obj.content
  $clean = $content -replace '<[^>]+>', '' -replace '\\',''
  $out += "### $role – $ts`n`n$clean`n`n---`n"
}
Set-Content -Path $outPath -Value ($out -join "`n") -Encoding UTF8
