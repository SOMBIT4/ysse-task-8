# Screenshot capture script for YSSE Portal
# Uses Chrome/Edge with CDP (Chrome DevTools Protocol)

param(
    [string]$BaseUrl = "http://localhost:5173",
    [string]$OutputDir = "screenshots"
)

# Create output directory
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$screenshotsPath = Join-Path $scriptDir $OutputDir

if (-not (Test-Path $screenshotsPath)) {
    New-Item -ItemType Directory -Path $screenshotsPath | Out-Null
}

Write-Host "Screenshots will be saved to: $screenshotsPath`n" -ForegroundColor Cyan

# Find Chrome or Edge executable
$browserPath = $null
$possiblePaths = @(
    "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "${env:LOCALAPPDATA}\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles}\Microsoft\Edge\Application\msedge.exe",
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
)

foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
        $browserPath = $path
        Write-Host "Found browser: $path`n" -ForegroundColor Green
        break
    }
}

if (-not $browserPath) {
    Write-Host "Error: Chrome or Edge browser not found!" -ForegroundColor Red
    exit 1
}

# Function to take screenshot
function Capture-Screenshot {
    param(
        [string]$Url,
        [string]$OutputFile,
        [int]$Width = 1920,
        [int]$Height = 1080,
        [int]$WaitMs = 2000
    )
    
    $fullPath = Join-Path $screenshotsPath $OutputFile
    
    Write-Host "Capturing: $Url" -ForegroundColor Yellow
    Write-Host "  → Size: ${Width}x${Height}"
    Write-Host "  → Output: $OutputFile"
    
    # Chrome/Edge arguments for screenshot
    $arguments = "--headless=new --disable-gpu --disable-software-rasterizer --disable-dev-shm-usage --no-sandbox --window-size=$Width,$Height --screenshot=`"$fullPath`" --hide-scrollbars --virtual-time-budget=$WaitMs `"$Url`""
    
    try {
        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = $browserPath
        $psi.Arguments = $arguments
        $psi.UseShellExecute = $false
        $psi.RedirectStandardError = $true
        $psi.CreateNoWindow = $true
        
        $process = [System.Diagnostics.Process]::Start($psi)
        $process.WaitForExit(10000)  # 10 second timeout
        
        Start-Sleep -Milliseconds 500  # Give file system time to finish writing
        
        if (Test-Path $fullPath) {
            $fileInfo = Get-Item $fullPath
            Write-Host "  [OK] Success! ($($fileInfo.Length) bytes)`n" -ForegroundColor Green
            return $true
        } else {
            $stderr = $process.StandardError.ReadToEnd()
            Write-Host "  [FAIL] Failed - file not created" -ForegroundColor Red
            if ($stderr) {
                Write-Host "  Error: $stderr" -ForegroundColor Red
            }
            Write-Host ""
            return $false
        }
    }
    catch {
        Write-Host "  [ERROR] Error: $_`n" -ForegroundColor Red
        return $false
    }
}

# Pages to capture
$pages = @(
    @{ 
        Path = "/"
        Name = "01-home-page.png"
        Description = "Home Page"
    },
    @{ 
        Path = "/about"
        Name = "02-about-page.png"
        Description = "About Page"
    },
    @{ 
        Path = "/notices"
        Name = "03-notices-page.png"
        Description = "Notices Page"
    },
    @{ 
        Path = "/programs"
        Name = "04-programs-page.png"
        Description = "Programs Page"
    },
    @{ 
        Path = "/programs/youth-leadership"
        Name = "05-program-details-leadership.png"
        Description = "Program Details - Youth Leadership"
    },
    @{ 
        Path = "/programs/tech-skills"
        Name = "06-program-details-tech.png"
        Description = "Program Details - Tech Skills"
    },
    @{ 
        Path = "/programs/entrepreneurship"
        Name = "07-program-details-entrepreneurship.png"
        Description = "Program Details - Entrepreneurship"
    },
    @{ 
        Path = "/contact"
        Name = "08-contact-page.png"
        Description = "Contact Page"
    },
    @{ 
        Path = "/this-page-does-not-exist"
        Name = "09-404-page.png"
        Description = "404 Not Found Page"
    }
)

# Mobile responsive pages
$mobilePages = @(
    @{ 
        Path = "/"
        Name = "10-mobile-home.png"
        Description = "Mobile - Home Page"
        Width = 375
        Height = 812
    },
    @{ 
        Path = "/programs"
        Name = "11-mobile-programs.png"
        Description = "Mobile - Programs Page"
        Width = 375
        Height = 812
    },
    @{ 
        Path = "/contact"
        Name = "12-mobile-contact.png"
        Description = "Mobile - Contact Page"
        Width = 375
        Height = 812
    }
)

# Capture desktop screenshots
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "DESKTOP SCREENSHOTS (1920x1080)" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$desktopSuccess = 0
$desktopTotal = $pages.Count

foreach ($page in $pages) {
    Write-Host "[$($page.Description)]" -ForegroundColor White
    $url = "$BaseUrl$($page.Path)"
    $result = Capture-Screenshot -Url $url -OutputFile $page.Name -Width 1920 -Height 1080 -WaitMs 3000
    
    if ($result) {
        $desktopSuccess++
    }
    
    Start-Sleep -Milliseconds 500
}

Write-Host "Desktop Results: $desktopSuccess / $desktopTotal captured`n" -ForegroundColor Cyan

# Capture mobile screenshots
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "MOBILE SCREENSHOTS (375x812)" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$mobileSuccess = 0
$mobileTotal = $mobilePages.Count

foreach ($page in $mobilePages) {
    Write-Host "[$($page.Description)]" -ForegroundColor White
    $url = "$BaseUrl$($page.Path)"
    $result = Capture-Screenshot -Url $url -OutputFile $page.Name -Width $page.Width -Height $page.Height -WaitMs 3000
    
    if ($result) {
        $mobileSuccess++
    }
    
    Start-Sleep -Milliseconds 500
}

Write-Host "Mobile Results: $mobileSuccess / $mobileTotal captured`n" -ForegroundColor Cyan

# Final summary
$totalSuccess = $desktopSuccess + $mobileSuccess
$totalCount = $desktopTotal + $mobileTotal

Write-Host "========================================" -ForegroundColor Green
Write-Host "SCREENSHOT CAPTURE COMPLETE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "Desktop Screenshots: $desktopSuccess / $desktopTotal" -ForegroundColor White
Write-Host "Mobile Screenshots:  $mobileSuccess / $mobileTotal" -ForegroundColor White
Write-Host "Total:              $totalSuccess / $totalCount" -ForegroundColor White
Write-Host "`nLocation: $screenshotsPath" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Green

# List all captured screenshots
if ($totalSuccess -gt 0) {
    Write-Host "Captured files:" -ForegroundColor Yellow
    Get-ChildItem -Path $screenshotsPath -Filter "*.png" | Sort-Object Name | ForEach-Object {
        $sizeKB = [math]::Round($_.Length / 1KB, 2)
        Write-Host "  - $($_.Name) - ${sizeKB} KB" -ForegroundColor Gray
    }
}
