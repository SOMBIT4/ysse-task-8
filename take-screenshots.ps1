# Screenshot script for YSSE Portal
# This script uses Chrome DevTools Protocol via Edge to take screenshots

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create screenshots directory
$screenshotsDir = Join-Path $PSScriptRoot "screenshots"
if (-not (Test-Path $screenshotsDir)) {
    New-Item -ItemType Directory -Path $screenshotsDir | Out-Null
}

Write-Host "Screenshots will be saved to: $screenshotsDir"

# Function to take screenshot using Edge
function Take-Screenshot {
    param(
        [string]$Url,
        [string]$OutputFile,
        [int]$WaitSeconds = 3
    )
    
    Write-Host "Taking screenshot of: $Url"
    
    try {
        # Start Edge in headless mode
        $edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
        if (-not (Test-Path $edgePath)) {
            $edgePath = "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
        }
        
        if (-not (Test-Path $edgePath)) {
            Write-Host "Edge not found, trying Chrome..."
            $edgePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"
            if (-not (Test-Path $edgePath)) {
                $edgePath = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
            }
        }
        
        $arguments = @(
            "--headless"
            "--disable-gpu"
            "--screenshot=$OutputFile"
            "--window-size=1920,1080"
            "--hide-scrollbars"
            "--force-device-scale-factor=1"
            $Url
        )
        
        $process = Start-Process -FilePath $edgePath -ArgumentList $arguments -Wait -PassThru -WindowStyle Hidden
        
        Start-Sleep -Seconds $WaitSeconds
        
        if (Test-Path $OutputFile) {
            Write-Host "✓ Screenshot saved: $OutputFile"
            return $true
        } else {
            Write-Host "✗ Failed to create screenshot: $OutputFile"
            return $false
        }
    }
    catch {
        Write-Host "Error taking screenshot: $_"
        return $false
    }
}

# Base URL
$baseUrl = "http://localhost:5173"

# Pages to screenshot
$pages = @(
    @{ Path = "/"; Name = "01-home-page.png"; Description = "Home Page" },
    @{ Path = "/about"; Name = "02-about-page.png"; Description = "About Page" },
    @{ Path = "/notices"; Name = "03-notices-page.png"; Description = "Notices Page" },
    @{ Path = "/programs"; Name = "04-programs-page.png"; Description = "Programs Page" },
    @{ Path = "/programs/youth-leadership"; Name = "05-program-details-leadership.png"; Description = "Program Details - Leadership" },
    @{ Path = "/programs/tech-skills"; Name = "06-program-details-tech.png"; Description = "Program Details - Tech Skills" },
    @{ Path = "/contact"; Name = "07-contact-page.png"; Description = "Contact Page" },
    @{ Path = "/not-found-404"; Name = "08-404-page.png"; Description = "404 Page" }
)

Write-Host "`nStarting screenshot capture...`n"

$successCount = 0
foreach ($page in $pages) {
    $url = "$baseUrl$($page.Path)"
    $outputPath = Join-Path $screenshotsDir $page.Name
    
    Write-Host "[$($page.Description)]"
    $result = Take-Screenshot -Url $url -OutputFile $outputPath -WaitSeconds 2
    
    if ($result) {
        $successCount++
    }
    
    Start-Sleep -Milliseconds 500
    Write-Host ""
}

Write-Host "`n=========================================="
Write-Host "Screenshot capture complete!"
Write-Host "Successfully captured: $successCount / $($pages.Count)"
Write-Host "Location: $screenshotsDir"
Write-Host "==========================================" 

# Try to take mobile responsive screenshots (smaller viewport)
Write-Host "`nAttempting mobile responsive screenshots...`n"

function Take-MobileScreenshot {
    param(
        [string]$Url,
        [string]$OutputFile,
        [int]$WaitSeconds = 3
    )
    
    Write-Host "Taking mobile screenshot of: $Url"
    
    try {
        $edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
        if (-not (Test-Path $edgePath)) {
            $edgePath = "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
        }
        
        if (-not (Test-Path $edgePath)) {
            $edgePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"
            if (-not (Test-Path $edgePath)) {
                $edgePath = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
            }
        }
        
        $arguments = @(
            "--headless"
            "--disable-gpu"
            "--screenshot=$OutputFile"
            "--window-size=375,812"
            "--hide-scrollbars"
            "--force-device-scale-factor=1"
            $Url
        )
        
        $process = Start-Process -FilePath $edgePath -ArgumentList $arguments -Wait -PassThru -WindowStyle Hidden
        
        Start-Sleep -Seconds $WaitSeconds
        
        if (Test-Path $OutputFile) {
            Write-Host "✓ Mobile screenshot saved: $OutputFile"
            return $true
        }
    }
    catch {
        Write-Host "Error: $_"
        return $false
    }
}

# Take mobile screenshots for home and navigation
$mobilePages = @(
    @{ Path = "/"; Name = "09-mobile-home.png"; Description = "Mobile - Home" },
    @{ Path = "/programs"; Name = "10-mobile-programs.png"; Description = "Mobile - Programs" }
)

$mobileSuccessCount = 0
foreach ($page in $mobilePages) {
    $url = "$baseUrl$($page.Path)"
    $outputPath = Join-Path $screenshotsDir $page.Name
    
    Write-Host "[$($page.Description)]"
    $result = Take-MobileScreenshot -Url $url -OutputFile $outputPath -WaitSeconds 2
    
    if ($result) {
        $mobileSuccessCount++
    }
    
    Start-Sleep -Milliseconds 500
    Write-Host ""
}

Write-Host "`nMobile screenshots: $mobileSuccessCount / $($mobilePages.Count) captured"
Write-Host "`nAll screenshots saved to: $screenshotsDir"
