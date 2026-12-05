#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/Downloaded_PDFs"
mkdir -p "$OUT"

# IRTI (now IsDB Institute) edX course readers. Each course has a textbook PDF
# and a slide deck PDF. Assessment was hosted online, so no exam PDFs exist.
# Copyright IRTI 2016. Free access, reuse requires permission.

course() {
  local dir="$OUT/IRTI_$1"
  mkdir -p "$dir"
  shift
  local merged="$dir/${dir##*/}_Complete_Reader.pdf"
  local files=()
  for url in "$@"; do
    local name
    name="$(basename "${url%%\?*}")"
    name="${name//%2B/+}"
    name="${name//%40/@}"
    name="${name//%3A/:}"
    name="${name// /_}"
    local path="$dir/$name"
    if [[ ! -s "$path" ]] || ! head -c 4 "$path" | grep -q '%PDF'; then
      echo "fetch  $name"
      curl -L -f -s --max-time 180 -o "$path" "$url"
      head -c 4 "$path" | grep -q '%PDF' || { rm -f "$path"; return 1; }
    fi
    files+=("$path")
  done
  if command -v pdfunite >/dev/null 2>&1 && ((${#files[@]} > 1)); then
    pdfunite "${files[@]}" "$merged"
    pages=$(pdfinfo "$merged" 2>/dev/null | awk '/^Pages:/ {print $2}')
    echo "   merged ${#files[@]} files into $pages pages"
  fi
}

course IFB1x \
  "https://courses.edx.org/asset-v1:IRTIx+IFB1x+1T2016+type@asset+block/Islamic_Finance_and_Banking_Chapters_1-4.pdf" \
  "https://d37djvu3ytnwxt.cloudfront.net/asset-v1%3AIRTIx%2BIFB1x%2B1T2016%2Btype%40asset%2Bblock%40Islamic_Financie_and_Banking_Power_point_final.pdf"

course IFB102x \
  "https://courses.edx.org/asset-v1:IRTIx+IFB102x+2T2017+type@asset+block/Islamic_Finance_and_Banking_Modes_of_Finance_IFB102x.pdf" \
  "https://courses.edx.org/asset-v1:IRTIx+IFB102x+2T2017+type@asset+block/Islamic_Finance_and_Banking_Modes_of_Finance_IFB102x_PPT.pdf"

course IFCM101x \
  "https://courses.edx.org/asset-v1:IRTIx%2BIFCM101x%2B1T2016%2Btype%40asset%2Bblock/Islamic_Financial_and_Capital_Markets_Chapter_1-4.pdf" \
  "https://courses.edx.org/asset-v1:IRTIx%2BIFCM101x%2B1T2016%2Btype%40asset%2Bblock@_Islamic_Financial_and_Capital_Markets__pp.pdf"

course IFCM103x \
  "https://studio.edx.org/asset-v1:IRTIx+IFCM103x+1T2017+type@asset+block@Islamic_Money_Markets_and_Sukuk.pdf" \
  "https://studio.edx.org/asset-v1:IRTIx+IFCM103x+1T2017+type@asset+block@Islamic_Money_Markets_and_Sukuk_pp.pdf"

echo "Islamic finance course readers are in $OUT"
