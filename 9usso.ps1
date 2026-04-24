# ===== ADMIN =====
if (-not ([Security.Principal.WindowsPrincipal] `
[Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(`
[Security.Principal.WindowsBuiltInRole]::Administrator)) {

    Start-Process powershell "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# ===== EFFECT =====
function Type-Text($text) {
    foreach ($c in $text.ToCharArray()) {
        Write-Host -NoNewline $c
        Start-Sleep -Milliseconds 10
    }
    Write-Host ""
}

function Header($title) {
    Clear-Host
    Write-Host "============================" -ForegroundColor DarkCyan
    Write-Host " $title" -ForegroundColor Cyan
    Write-Host "============================" -ForegroundColor DarkCyan
}

# ===== MENU =====
function Menu {
    Clear-Host
    Write-Host "==== 9ussox67 MENU ====" -ForegroundColor Magenta
    Write-Host "1. Process"
    Write-Host "2. Network"
    Write-Host "3. DNS"
    Write-Host "4. Reset Network"
    Write-Host "5. Boot Tweaks"
    Write-Host "6. Exit"
}

# ===== FUNCTIONS =====

function Process-Page {
    Header "PROCESS BOOST"

    Type-Text "[1] Ping test..."
    ping 127.0.0.1 -n 2

    Type-Text "[2] Set java priority..."
    Get-Process javaw -ErrorAction SilentlyContinue | ForEach-Object {
        $_.PriorityClass = "RealTime"
        Write-Host "javaw.exe -> RealTime"
    }

    Type-Text "[3] Start BITS..."
    sc start BITS

    Write-Host "`nDone." -ForegroundColor Green
    Read-Host "Press Enter to return"
}

function Network-Page {
    Header "NETWORK MTU"

    Type-Text "Setting MTU to 1500..."
    netsh interface ipv4 set subinterface "Ethernet" mtu=1500 store=persistent

    Write-Host "Done." -ForegroundColor Green
    Read-Host "Press Enter to return"
}

function DNS-Page {
    Header "DNS OPTIMIZER"

    Type-Text "Releasing IP..."
    ipconfig /release

    Type-Text "Renewing IP..."
    ipconfig /renew

    Type-Text "Flushing DNS..."
    ipconfig /flushdns

    Type-Text "Setting Cloudflare DNS..."
    netsh interface ipv4 set dnsservers "Ethernet" static 1.1.1.1
    netsh interface ipv4 add dnsservers "Ethernet" 1.0.0.1

    Write-Host "Done." -ForegroundColor Green
    Read-Host "Press Enter to return"
}

function Reset-Page {
    Header "NETWORK RESET"

    Type-Text "Resetting IP..."
    netsh int ip reset

    Type-Text "Resetting Winsock..."
    netsh winsock reset

    Type-Text "Flushing DNS..."
    ipconfig /flushdns

    Write-Host "Done (Restart Recommended)" -ForegroundColor Yellow
    Read-Host "Press Enter to return"
}

function Boot-Page {
    Header "BOOT TWEAKS"

    Type-Text "Applying tweaks..."
    bcdedit /set useplatformtick yes
    bcdedit /set disabledynamictick yes
    bcdedit /set nx optout

    Write-Host "Done (Restart Required)" -ForegroundColor Yellow
    Read-Host "Press Enter to return"
}

# ===== LOOP =====
do {
    Menu
    $c = Read-Host "Select"

    switch ($c) {
        "1" { Process-Page }
        "2" { Network-Page }
        "3" { DNS-Page }
        "4" { Reset-Page }
        "5" { Boot-Page }
        "6" { break }
    }

} while ($true)