#!/bin/bash

# Batch convert all images to 4 styles:
# 1. Normal black and white
# 2. Vintage black and white (old/grainy)
# 3. SFC-style black and white (pixelated)
# 4. SFC-style color (pixelated color)

OUTPUT_DIR="converted_images"
mkdir -p "$OUTPUT_DIR"

echo "Starting batch conversion..."
echo "Output directory: $OUTPUT_DIR"

count=0
for input in *.jpg *.jpeg *.png *.webp; do
    if [ -f "$input" ]; then
        filename=$(basename -- "$input")
        name="${filename%.*}"
        ext="${filename##*.}"

        echo ""
        echo "[$((count+1))] Processing: $filename"

        # Skip if it's already a converted image
        if [[ "$filename" =~ _(bw|vintage|sfc_bw|sfc_color)\. ]]; then
            echo "  Skipping (already converted)"
            ((count++))
            continue
        fi

        # 1. Normal Black and White
        echo "  → Creating normal black and white..."
        ffmpeg -y -i "$input" \
            -vf "format=gray,eq=brightness=0.5:contrast=1.3" \
            "$OUTPUT_DIR/${name}_bw.png" \
            -loglevel error 2>&1

        # 2. Vintage Black and White (with noise, grain, old feel)
        echo "  → Creating vintage black and white..."
        ffmpeg -y -i "$input" \
            -vf "format=gray,\
                 eq=brightness=0.45:contrast=1.4:saturation=0,\
                 noise=alls=60:allf=t,\
                 format=gray,\
                 vignette=angle=PI/4" \
            "$OUTPUT_DIR/${name}_vintage.png" \
            -loglevel error 2>&1

        # 3. SFC-style Black and White (pixelated)
        echo "  → Creating SFC-style black and white..."
        ffmpeg -y -i "$input" \
            -vf "format=gray,\
                 eq=brightness=0.5:contrast=1.35:saturation=0,\
                 noise=alls=50:allf=t,\
                 format=gray,\
                 scale=iw*0.25:ih*0.25:flags=neighbor,\
                 scale=iw/0.25:ih/0.25:flags=neighbor,\
                 vignette=angle=PI/4" \
            "$OUTPUT_DIR/${name}_sfc_bw.png" \
            -loglevel error 2>&1

        # 4. SFC-style Color (pixelated color)
        echo "  → Creating SFC-style color..."
        ffmpeg -y -i "$input" \
            -vf "eq=brightness=0.5:contrast=1.2:saturation=2.5,\
                 scale=iw*0.25:ih*0.25:flags=neighbor,\
                 scale=iw/0.25:ih/0.25:flags=neighbor" \
            "$OUTPUT_DIR/${name}_sfc_color.png" \
            -loglevel error 2>&1

        echo "  ✓ Completed: $filename"
        ((count++))
    fi
done

echo ""
echo "=========================================="
echo "Batch conversion complete!"
echo "Processed $count images"
echo "Output saved to: $OUTPUT_DIR/"
echo "=========================================="
echo ""
echo "Generated files per image:"
echo "  - ${name}_bw.png         (Normal B&W)"
echo "  - ${name}_vintage.png    (Vintage B&W)"
echo "  - ${name}_sfc_bw.png     (SFC-style B&W)"
echo "  - ${name}_sfc_color.png  (SFC-style Color)"
