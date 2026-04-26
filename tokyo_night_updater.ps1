$directories = @(
  "d:\anitgravity\src\pages\admin",
  "d:\anitgravity\src\pages\teacher",
  "d:\anitgravity\src\pages\student"
)

foreach ($dir in $directories) {
  if (Test-Path $dir) {
    $files = Get-ChildItem -Path $dir -Filter "*.jsx" -Recurse
    foreach ($file in $files) {
      $content = Get-Content $file.FullName -Raw
      
      $content = $content -replace 'bg-white', 'bg-[#1f2335]'
      $content = $content -replace 'border-gray-100', 'border-[#292e42]'
      $content = $content -replace 'border-gray-200', 'border-[#292e42]'
      $content = $content -replace 'text-gray-800', 'text-white'
      $content = $content -replace 'text-gray-900', 'text-white'
      $content = $content -replace 'text-gray-600', 'text-[#c0caf5]'
      $content = $content -replace 'text-gray-500', 'text-[#c0caf5]'
      $content = $content -replace 'bg-gray-50', 'bg-[#1a1b26]'
      $content = $content -replace 'bg-gray-100', 'bg-[#1a1b26]'
      $content = $content -replace 'hover:bg-gray-50', 'hover:bg-[#1a1b26]'
      $content = $content -replace 'hover:bg-gray-100', 'hover:bg-[#1a1b26]'
      $content = $content -replace 'border-b ', 'border-b border-[#292e42] '
      $content = $content -replace 'bg-\[#f8fafc\]', 'bg-[#1a1b26]'
      $content = $content -replace 'bg-\[#EEF2FF\]', 'bg-[#7aa2f7]/20'
      $content = $content -replace 'bg-blue-50', 'bg-[#7aa2f7]/10'
      $content = $content -replace 'bg-blue-100', 'bg-[#7aa2f7]/20'
      $content = $content -replace 'text-blue-600', 'text-[#7aa2f7]'
      $content = $content -replace 'text-blue-500', 'text-[#7aa2f7]'
      $content = $content -replace 'bg-blue-600', 'bg-[#7aa2f7]'
      $content = $content -replace 'hover:bg-blue-700', 'hover:bg-[#8eb0f8]'
      $content = $content -replace 'shadow-sm', 'shadow-lg'
      
      # For input borders
      $content = $content -replace 'className="border ', 'className="border border-[#292e42] bg-[#1a1b26] text-white '
      $content = $content -replace 'className="w-full border rounded-lg', 'className="w-full border border-[#292e42] bg-[#1a1b26] text-white rounded-lg'
      
      Set-Content -Path $file.FullName -Value $content -Encoding UTF8
      Write-Host "Updated $($file.Name)"
    }
  }
}
Write-Host "Done"
