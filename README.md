# DNS and WHOIS Information Gathering

## Project Overview
This project demonstrates domain information gathering using DNS lookup and WHOIS utilities on Windows PowerShell.

## Tools Used
- Windows PowerShell 5.1
- nslookup
- Resolve-DnsName
- Sysinternals Whois
- CSV export

## Target Domain
example.com (reserved documentation domain)

## Features
- Retrieves A and AAAA records.
- Retrieves NS, MX, TXT and SOA records.
- Collects domain registration information using WHOIS.
- Exports DNS records into a CSV file.
- Saves WHOIS output in a text file.

## Requirements
- Windows operating system
- PowerShell 5.1
- Microsoft Sysinternals Whois utility

Download Whois: https://learn.microsoft.com/en-us/sysinternals/downloads/whois

## How to Run
1. Download and extract Sysinternals Whois.
2. Place the required WHOIS executable in the project directory.
3. Open PowerShell in the project directory.
4. Run the PowerShell script:

   .\dns_whois_project.ps1

## Output Files
- dns_results.csv
- whois_output.txt

## Documentation
Refer to the project report in the report folder for implementation details, screenshots, observations and conclusions.

## Author
Kumar Aditya Yadav

## Academic Session
2026–2027
