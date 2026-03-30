#!/bin/bash
BASE="https://readberserk.com/"
MAIN="${BASE}"

OUT_ROOT="./output"

THREADS=32 # Number of parallel downloads (adjust as needed)

mkdir -p "$OUT_ROOT"

echo "Fetching chapter links..."
curl -k -s "$MAIN" \
  | grep "btn btn-sm btn-primary mr-2" \
  | cut -d '"' -f2 \
  > chapters.txt

TOTAL=$(wc -l < chapters.txt | tr -d ' ')
echo "Found $TOTAL chapters."
echo "Saved to chapters.txt"

read -p "Press ENTER to start download..."
read -p "Start download from chapter (press ENTER for all): " START_CHAPTER

process_chapter() {
    local url="$1"

    if [[ "$url" =~ ^https?:// ]]; then
        FULL_URL="$url"
    else
        [[ "$url" == /* ]] || url="/$url"
        FULL_URL="${BASE}${url}"
    fi

    # ReadBerserk URLs look like /chapter/berserk-chapter-1/
    # basename will correctly select "berserk-chapter-1"
    local chap=$(basename "$url")
    local OUT_DIR="$OUT_ROOT/$chap"

    mkdir -p "$OUT_DIR"

    echo ">>> Downloading $chap"

    curl -k -s "$FULL_URL" \
      | grep "class=\"pages__img\"" \
      | cut -d '"' -f4 \
      > "$OUT_DIR/imglist.txt"

    local count=1
    while read -r img; do
        ext="${img##*.}"
        save_ext="${ext%%\?*}"
        # Support default fallbacks if parsing misses extension
        if [[ -z "$save_ext" ]]; then save_ext="jpg"; fi
        
        curl -k -s "$img" -o "$OUT_DIR/$count.$save_ext"
        count=$((count+1))
    done < "$OUT_DIR/imglist.txt"

    rm "$OUT_DIR/imglist.txt"
    echo "<<< Finished $chap"
}

export -f process_chapter
export BASE OUT_ROOT

running=0

# Use a string match skip toggle to avoid awk float errors with non-numeric chapter names (like 'a')
skip_mode=0
if [[ -n "$START_CHAPTER" ]]; then
    skip_mode=1
fi

while read -r url; do
    if [[ "$skip_mode" -eq 1 ]]; then
        chap_name=$(basename "$url")
        if [[ "$chap_name" == *"$START_CHAPTER"* ]]; then
            skip_mode=0
        else
            continue
        fi
    fi
    process_chapter "$url" &

    ((running++))
    if (( running >= THREADS )); then
        wait -n
        ((running--))
    fi
done < chapters.txt

wait

rm chapters.txt
echo "All chapters downloaded."
echo "Saved under: $OUT_ROOT"
