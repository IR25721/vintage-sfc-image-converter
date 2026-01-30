#!/bin/bash

# Vintage SFC-style Black and White Image Converter using FFMPEG
# Usage: ./convert_vintage_bw.sh <input_image> <output_image> [options]

INPUT="$1"
OUTPUT="$2"

# Default parameters
SCALE_FACTOR=0.25          # Downscale for SFC pixelation
NOISE_AMOUNT=30            # Noise/grain amount
CONTRAST=1.2               # Contrast boost
BRIGHTNESS=0.9             # Slight brightness reduction
SCANLINE_INTENSITY=0.1     # Subtle scanline effect

# Optional parameters
if [ -n "$3" ]; then SCALE_FACTOR=$3; fi
if [ -n "$4" ]; then NOISE_AMOUNT=$4; fi
if [ -n "$5" ]; then CONTRAST=$5; fi

if [ -z "$INPUT" ] || [ -z "$OUTPUT" ]; then
    echo "Usage: $0 <input_image> <output_image> [scale_factor] [noise_amount] [contrast]"
    echo "Example: $0 input.png output.png 0.25 30 1.2"
    exit 1
fi

echo "Converting $INPUT to vintage SFC-style black and white..."
echo "Scale factor: $SCALE_FACTOR"
echo "Noise amount: $NOISE_AMOUNT"
echo "Contrast: $CONTRAST"

# FFMPEG filter chain for vintage SFC-style black and white effect
# 1. Convert to grayscale
# 2. Adjust brightness and contrast
# 3. Add noise/grain
# 4. Downscale for pixelation
# 5. Upscale back to original size with nearest neighbor (sharp pixels)
# 6. Add subtle vignette effect

ffmpeg -y -i "$INPUT" \
    -vf "format=gray,\
         eq=brightness=$BRIGHTNESS:contrast=$CONTRAST:saturation=0,\
         noise=alls=$NOISE_AMOUNT:allf=t,\
         scale=iw*$SCALE_FACTOR:ih*$SCALE_FACTOR:flags=neighbor,\
         scale=iw/$SCALE_FACTOR:ih/$SCALE_FACTOR:flags=neighbor,\
         vignette=angle=PI/4" \
    "$OUTPUT"

echo "Done! Output saved to: $OUTPUT"
