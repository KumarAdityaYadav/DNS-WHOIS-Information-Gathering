# DNS and WHOIS Information Gathering
# PowerShell 5.1
# Target used in the practical: example.com

$ErrorActionPreference = "Continue"
$Domain = "example.com"

# The script is stored in the scripts folder. Results are saved in the
# repository's results folder (one level above scripts).
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$ResultsFolder = Join-Path $ProjectRoot "results"

if (-not (Test-Path $ResultsFolder)) {
    New-Item -ItemType Directory -Force -Path $ResultsFolder | Out-Null
}

Write-Host "`n=== DNS AND WHOIS INFORMATION GATHERING ===" -ForegroundColor Cyan
Write-Host "Target domain: $Domain`n"

# Step 1: Basic DNS lookup using nslookup
Write-Host "=== Basic DNS lookup (nslookup) ===" -ForegroundColor Yellow
nslookup $Domain

# Step 2 and 3: Query the six DNS record types and export the results.
Write-Host "`n=== Retrieving DNS records ===" -ForegroundColor Yellow
$Types = @("A", "AAAA", "NS", "MX", "TXT", "SOA")
$DnsResults = foreach ($Type in $Types) {
    Write-Host "Querying record type: $Type"
    Resolve-DnsName -Name $Domain -Type $Type -ErrorAction SilentlyContinue
}

$DnsCsvPath = Join-Path $ResultsFolder "dns_results.csv"
$DnsResults | Export-Csv -Path $DnsCsvPath -NoTypeInformation -Encoding UTF8
Write-Host "DNS results saved to: $DnsCsvPath" -ForegroundColor Green

# Step 4: Locate the Sysinternals Whois executable.
# Place whois64.exe in the repository's top-level folder, or make it
# available through PATH.
$WhoisPath = Join-Path $ProjectRoot "whois64.exe"

if (-not (Test-Path $WhoisPath)) {
    $WhoisCommand = Get-Command "whois64.exe" -ErrorAction SilentlyContinue
    if ($WhoisCommand) {
        $WhoisPath = $WhoisCommand.Source
    }
}

if (Test-Path $WhoisPath) {
    Write-Host "`n=== WHOIS lookup ===" -ForegroundColor Yellow
    $WhoisOutputPath = Join-Path $ResultsFolder "whois_output.txt"

    & $WhoisPath -accepteula $Domain 2>&1 |
        Out-File -FilePath $WhoisOutputPath -Encoding UTF8

    Write-Host "WHOIS output saved to: $WhoisOutputPath" -ForegroundColor Green
}
else {
    Write-Warning "whois64.exe was not found."
    Write-Host "Download Sysinternals Whois from:"
    Write-Host "https://learn.microsoft.com/en-us/sysinternals/downloads/whois"
    Write-Host "Extract it and place whois64.exe in: $ProjectRoot"
}

# Step 5: Display the generated output files.
Write-Host "`n=== Generated files ===" -ForegroundColor Yellow
Get-ChildItem -Path $ResultsFolder

Write-Host "`nPractical completed." -ForegroundColor Cyan
