#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/Downloaded_PDFs"
BASE="https://ocw.mit.edu"
mkdir -p "$OUT"

# Each entry is a course slug from the official MIT OCW download page.
COURSES=(
  "15-402-finance-theory-ii-spring-2003"
  "15-431-entrepreneurial-finance-spring-2011"
  "15-393-nuts-and-bolts-of-new-ventures-january-iap-2025"
  "15-501-introduction-to-financial-and-managerial-accounting-spring-2004"
  "15-040-game-theory-for-managers-spring-2004"
  "15-818-pricing-spring-2010"
  "15-760b-introduction-to-operations-management-spring-2004"
  "14-382-econometrics-spring-2017"
  "18-642-topics-in-mathematics-with-applications-in-finance-fall-2024"
  "15-015-macro-and-international-economics-fall-2011"
  "6-006-introduction-to-algorithms-fall-2011"
  "6-046j-design-and-analysis-of-algorithms-spring-2012"
  "6-867-machine-learning-fall-2006"
  "6-830-database-systems-fall-2010"
  "6-042j-mathematics-for-computer-science-fall-2005"
)

for slug in "${COURSES[@]}"; do
  dir="$OUT/OCW_${slug}"
  mkdir -p "$dir"
  html="$dir/_download_page.html"
  echo "== $slug"
  curl -L -f -s --max-time 120 -o "$html" "$BASE/courses/$slug/download/"

  grep -oE '[^" ]+\.pdf' "$html" | sort -u > "$dir/_pdf_paths.txt"
  count=0
  while IFS= read -r path; do
    [[ -z "$path" ]] && continue
    if [[ "$path" == http* ]]; then
      url="$path"
    else
      url="$BASE$path"
    fi
    name="$(basename "$path")"
    if [[ -s "$dir/$name" ]] && head -c 4 "$dir/$name" | grep -q '%PDF'; then
      continue
    fi
    if curl -L -f -s --max-time 180 -o "$dir/$name" "$url" && \
       head -c 4 "$dir/$name" | grep -q '%PDF'; then
      count=$((count + 1))
    else
      rm -f "$dir/$name"
    fi
  done < "$dir/_pdf_paths.txt"
  echo "   downloaded $count new PDFs"

  # Merge the lecture notes into one PDF, keeping exams and sets separate.
  merged="$dir/${slug}_Complete_Lecture_Notes.pdf"
  if command -v pdfunite >/dev/null 2>&1; then
    mapfile -t notes < <(find "$dir" -maxdepth 1 -name '*.pdf' \
      ! -name '*sol*' ! -name '*quiz*' ! -name '*final*' ! -name '*exam*' \
      ! -name '*ps[0-9]*' ! -name '*hw[0-9]*' ! -name '*rec*' \
      ! -name '*practice*' ! -name "${slug}_Complete_Lecture_Notes.pdf" \
      | sort)
    if ((${#notes[@]} > 1)); then
      pdfunite "${notes[@]}" "$merged"
      pages=$(pdfinfo "$merged" 2>/dev/null | awk '/^Pages:/ {print $2}')
      echo "   merged ${#notes[@]} lecture notes into $pages pages"
    fi
  fi
  rm -f "$html" "$dir/_pdf_paths.txt"
done

echo "Complete course packages are in $OUT"
