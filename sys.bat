# Step 1: Run System File Checker
sfc /scannow

# Step 2: Repair Windows image
DISM /Online /Cleanup-Image /RestoreHealth

# Step 3: Reset Settings app
Get-AppxPackage *windows.immersivecontrolpanel* | Reset-AppxPackage

# Step 4: Fix Gaming Services
Get-AppxPackage *gamingservices* -allusers | remove-appxpackage -allusers
Start-Process -FilePath "ms-windows-store://pdp/?productid=9MWPM2CQNLHN"

# Step 5: Resync time
w32tm /resync
