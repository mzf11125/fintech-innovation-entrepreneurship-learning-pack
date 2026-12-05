#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/Downloaded_PDFs"
mkdir -p "$OUT"

fetch() {
  local name="$1"
  local url="$2"
  local path="$OUT/$name"
  if [[ -s "$path" ]] && head -c 4 "$path" | grep -q '%PDF'; then
    echo "skip   $name"
    return
  fi
  echo "fetch  $name"
  if ! curl -L -f -s --max-time 300 -o "$path" "$url"; then
    echo "FAILED $name from $url" >&2
    rm -f "$path"
    return 1
  fi
  if ! head -c 4 "$path" | grep -q '%PDF'; then
    echo "FAILED $name was not a PDF" >&2
    rm -f "$path"
    return 1
  fi
}

fetch "OpenStax_Entrepreneurship.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/Entrepreneurship-WEB.pdf"

fetch "OpenStax_Principles_of_Finance_2e.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/Principles_of_Finance_2e_-_WEB_.pdf"

fetch "IFSB-17_Core_Principles_Islamic_Finance_Regulation_Banking.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/12/IFSB-17_En.pdf"

fetch "IFSB-30_Corporate_Governance_IIFS.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2024/01/IFSB-30-Revised-Guiding-Principles-on-Corporate-Governance-for-IIFS.pdf"

fetch "IFSB-31_Shariah_Governance_Supervision.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2025/07/IFSB-31-Guiding-Principles-for-Effective-Supervision-of-Shariah-Governance.pdf"

fetch "IFSB-1_Risk_Management_IIFS.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/ifsb1.pdf"

fetch "BIS_IOSCO_PFMI.pdf" \
  "https://www.bis.org/pages/principles-financial-market-infrastructures/d101a.pdf"

fetch "Basel_Core_Principles_Banking_Supervision.pdf" \
  "https://www.bis.org/publications/202404-standards-core-principles-effective-banking-supervision.pdf"

fetch "NIST_CSF_2.0.pdf" \
  "https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=957258"

fetch "IMF_Islamic_Finance_Opportunities_Challenges_Policy_Options.pdf" \
  "https://www.imf.org/-/media/websites/imf/imported-full-text-pdf/external/pubs/ft/sdn/2015/_sdn1505.pdf"

echo "Done. Files are in $OUT"
echo "These PDFs are git ignored. Do not commit them."
