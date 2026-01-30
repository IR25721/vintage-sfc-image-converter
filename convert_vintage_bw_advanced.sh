#!/bin/bash

# Advanced Vintage SFC-style Black and White Image Converter
# Usage: ./convert_vintage_bw_advanced.sh <input_image> <output_image> [style]

INPUT="$1"
OUTPUT="$2"
STYLE="${3:-standard}"

if [ -z "$INPUT" ] || [ -z "$OUTPUT" ]; then
    echo "Usage: $0 <input_image> <output_image> [style]"
    echo "Styles: standard, heavy, light, brutal"
    echo "Example: $0 input.png output.png heavy"
    exit 1
fi

echo "Converting $INPUT to vintage SFC-style black and white..."
echo "Style: $STYLE"

case "$STYLE" in
    "standard")
        # Balanced vintage effect
        SCALE=0.25
        NOISE=30
        CONTRAST=1.2
        BRIGHTNESS=0.95
        BLUR=0.3
        ;;
    "heavy")
        # Heavy vintage/grainy
        SCALE=0.15
        NOISE=50
        CONTRAST=1.4
        BRIGHTNESS=0.85
        BLUR=0.5
        ;;
    "light")
        # Subtle vintage
        SCALE=0.35
        NOISE=20
        CONTRAST=1.1
        BRIGHTNESS=1.0
        BLUR=0.2
        ;;
    "brutal")
        # Extremely rough/pixelated
        SCALE=0.1
        NOISE=60
        CONTRAST=1.5
        BRIGHTNESS=0.8
        BLUR=0.7
        ;;
    *)
        echo "Unknown style: $STYLE"
        echo "Available: standard, heavy, light, brutal"
        exit 1
        ;;
esac

# Advanced filter chain:
# 1. Convert to grayscale
# 2. Adjust brightness and contrast
# 3. Add slight blur for old TV feel
# 4. Add noise/grain
# 5. Downscale for pixelation
# 6. Upscale back with nearest neighbor
# 7. Add vignette

ffmpeg -y -i "$INPUT" \
    -vf "format=gray,\
         eq=brightness=$BRIGHTNESS:contrast=$CONTRAST:saturation=0,\
         gblur=sigma=$BLUR,\
         noise=alls=$NOISE:allf=t,\
         scale=iw*$SCALE:ih*$SCALE:flags=neighbor,\
         scale=iw/$SCALE:ih/$SCALE:flags=neighbor,\
         vignette=angle=PI/4:mode=backward" \
    "$OUTPUT"

echo "Done! Output saved to: $OUTPUT"
echo "Style: $STYLE | Scale: ${SCALE}x | Noise: $NOISE | Contrast: $CONTRAST"
