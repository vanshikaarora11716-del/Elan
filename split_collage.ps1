Add-Type -AssemblyName System.Drawing
$collagePath = "c:\Users\hp\OneDrive\Desktop\mist\images\collection.png"
$outputDir = "c:\Users\hp\OneDrive\Desktop\mist\images"

if (!(Test-Path $outputDir)) { New-Item -ItemType Directory -Path $outputDir }

# Split collage (8 cells: 4 cols x 2 rows)
$img = [System.Drawing.Image]::FromFile($collagePath)
$width = $img.Width
$height = $img.Height
Write-Output "Image Dimensions: $width x $height"

$cellWidth = [int][Math]::Floor($width / 4)
$cellHeight = [int][Math]::Floor($height / 2)
Write-Output "Cell Dimensions: $cellWidth x $cellHeight"

# File mapping based on collage positions (Top Row 1-4, Bottom Row 5-8)
$fileNames = @(
    "collage_solenne.png", "collage_fleur.png", "collage_elixir.png", "collage_velvet.png",
    "collage_lumiere.png", "collage_golden.png", "collage_rose.png", "collage_noir.png"
)

$index = 0
for ($row = 0; $row -lt 2; $row++) {
    for ($col = 0; $col -lt 4; $col++) {
        $rect = New-Object System.Drawing.Rectangle ($col * $cellWidth), ($row * $cellHeight), $cellWidth, $cellHeight
        $bmp = New-Object System.Drawing.Bitmap $cellWidth, $cellHeight
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        
        # Use high quality interpolation
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $destRect = New-Object System.Drawing.Rectangle 0, 0, $cellWidth, $cellHeight
        $g.DrawImage($img, $destRect, $rect, [System.Drawing.GraphicsUnit]::Pixel)
        $g.Dispose()
        
        $outputPath = Join-Path $outputDir $fileNames[$index]
        $bmp.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)
        $bmp.Dispose()
        Write-Output "Saved: $($fileNames[$index])"
        $index++
    }
}
$img.Dispose()
Write-Output "Successfully split collage into 8 individual images."
