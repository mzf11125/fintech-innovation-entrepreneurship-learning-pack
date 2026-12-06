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

# Openly licensed books and university readers
fetch "Princeton_Bitcoin_and_Cryptocurrency_Technologies.pdf" \
  "https://d28rh4a8wq0iu5.cloudfront.net/bitcointech/readings/princeton_bitcoin_book.pdf"

fetch "MIT_OCW_FinTech_Class5_Blockchain_Cryptocurrencies.pdf" \
  "https://ocw.mit.edu/courses/15-s08-fintech-shaping-the-financial-world-spring-2020/2fe764d9b57e1c9da32b0ccdd42cf37b_MIT15-S08S20_class5.pdf"

fetch "MIT_OCW_FinTech_Class6_Payments.pdf" \
  "https://ocw.mit.edu/courses/15-s08-fintech-shaping-the-financial-world-spring-2020/94d9a16a723af8341e92ad1eb76836a6_MIT15-S08S20_class6.pdf"

fetch "MIT_OCW_Blockchain_and_Money_Class13_Payments.pdf" \
  "https://ocw.mit.edu/courses/15-s12-blockchain-and-money-fall-2018/6b5a1d608b9c6712068070b86ca9a336_MIT15_S12F18_ses13.pdf"

fetch "LibreTexts_Principles_of_Financial_Management.pdf" \
  "https://storage.downloads.libretexts.org/pdf/biz-140052/Full.pdf"

fetch "LibreTexts_Introduction_to_Investments.pdf" \
  "https://downloads.libretexts.org/api/v1/download/biz-79426/pdf"

fetch "LibreTexts_Finance_Banking_and_Money.pdf" \
  "https://downloads.libretexts.org/api/v1/download/biz-510/pdf"

fetch "OpenStax_Principles_of_Microeconomics_3e.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/principles-microeconomics-3e_-_WEB.pdf"

fetch "OpenStax_Principles_of_Macroeconomics_3e.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/principles-macroeconomics-3e_-_WEB.pdf"

fetch "OpenStax_Principles_of_Accounting_Vol1_Financial.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/principles-financial-accounting_-_WEB.pdf"

fetch "OpenStax_Principles_of_Accounting_Vol2_Managerial.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/principles-managerial-accounting_-_WEB.pdf"

fetch "OpenStax_Introductory_Business_Statistics_2e.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/introductory-business-statistics-2e_-_WEB.pdf"

fetch "Think_Stats_2e_Downey.pdf" "https://greenteapress.com/thinkstats2/thinkstats2.pdf"

fetch "Think_Python_2e_Downey.pdf" "https://greenteapress.com/thinkpython2/thinkpython2.pdf"

fetch "MIT_OCW_Probabilistic_Systems_Lecture_Slides.pdf" \
  "https://ocw.mit.edu/courses/6-041-probabilistic-systems-analysis-and-applied-probability-fall-2010/60eede37f87fd886d4ba574e1cf26617_MIT6_041F10_lec_slides.pdf"

fetch "MIT_OCW_Finance_Theory_I_Fixed_Income_Lectures.pdf" \
  "https://ocw.mit.edu/courses/15-401-finance-theory-i-fall-2008/df418b972d36cd53ae5c375b8af61e53_MIT15_401F08_lec04.pdf"

fetch "FederalReserve_The_Fed_Explained.pdf" \
  "https://www.federalreserve.gov/aboutthefed/files/the-fed-explained.pdf"

# Complete MIT 15.401 Finance Theory I lecture notes, problem sets and exams
MIT_BASE="https://ocw.mit.edu/courses/15-401-finance-theory-i-fall-2008"
MIT_DIR="$OUT/MIT_OCW_Finance_Theory_I_Full"
mkdir -p "$MIT_DIR"
fetch_into() {
  local dir="$1" name="$2" url="$3"
  local path="$dir/$name"
  if [[ -s "$path" ]] && head -c 4 "$path" | grep -q '%PDF'; then
    echo "skip   $name"
    return
  fi
  echo "fetch  $name"
  curl -L -f -s --max-time 180 -o "$path" "$url"
  head -c 4 "$path" | grep -q '%PDF' || { rm -f "$path"; return 1; }
}
while IFS='|' read -r name file; do
  [[ -z "$name" ]] && continue
  fetch_into "$MIT_DIR" "$name.pdf" "$MIT_BASE/$file"
done <<'MIT_LIST'
01_Introduction|6445d784e4bacb5a5b0fee96716bc084_MIT15_401F08_lec01.pdf
04_Fixed_Income|df418b972d36cd53ae5c375b8af61e53_MIT15_401F08_lec04.pdf
07_Lecture_07|1aea40b063cad5a335e980ecf30d84b7_MIT15_401F08_lec07.pdf
08_Lecture_08|a66f697aaeb23b8cfd2bda020172feb5_MIT15_401F08_lec08.pdf
10_Lecture_10|c40ecc0cc0dce0fbf2d229bc4027c43b_MIT15_401F08_lec10.pdf
12_Lecture_12|637f2121ff813c0385c42c8f7d376761_MIT15_401F08_lec12.pdf
13_Lecture_13|dd628e151309a7f23962b1a31b9356e5_MIT15_401F08_lec13.pdf
15_Lecture_15|411d7d9df37d4d0440b18e17e8cea3a9_MIT15_401F08_lec15.pdf
18_Lecture_18|06b2ce70ad26ae3d3be8d94145495be6_MIT15_401F08_lec18.pdf
21_Lecture_21|ce45c66100cf852cb9ac8ce41f931341_MIT15_401F08_lec21.pdf
22_Course_Summary|55322b0a932baa9a97c5603eeab0d766_MIT15_401F08_summary.pdf
Problem_Sets|36b761fc18615eeee3419cd2407dadc4_MIT15_401F08_Problem_Sets.pdf
Midterm|d06836b650ba4d4b3e8e1d6e2ed0b43f_MIT15_401F08_midterm.pdf
Midterm_Solutions|0c0d8c56431c697295bea540e555336b_MIT15_401F08_midterm_sol.pdf
Final|f8870d5f537f04e75e7ecc243416e02a_MIT15_401F08_final.pdf
Final_Solutions|984300de6e683683f0924ff450cc51ee_MIT15_401F08_final_sol.pdf
MIT_LIST

if command -v pdfunite >/dev/null 2>&1; then
  pdfunite "$MIT_DIR"/01_Introduction.pdf "$MIT_DIR"/04_Fixed_Income.pdf \
    "$MIT_DIR"/07_Lecture_07.pdf "$MIT_DIR"/08_Lecture_08.pdf \
    "$MIT_DIR"/10_Lecture_10.pdf "$MIT_DIR"/12_Lecture_12.pdf \
    "$MIT_DIR"/13_Lecture_13.pdf "$MIT_DIR"/15_Lecture_15.pdf \
    "$MIT_DIR"/18_Lecture_18.pdf "$MIT_DIR"/21_Lecture_21.pdf \
    "$MIT_DIR"/22_Course_Summary.pdf \
    "$MIT_DIR/MIT15_401_Complete_Lecture_Notes.pdf"
fi

# Official fintech, payments, crypto, AI and resilience reports
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/120 Safari/537.36"
fetch_ua() {
  local name="$1" url="$2" path="$OUT/$name"
  if [[ -s "$path" ]] && head -c 4 "$path" | grep -q '%PDF'; then
    echo "skip   $name"
    return
  fi
  echo "fetch  $name"
  curl -L -f -s -A "$UA" --max-time 300 -o "$path" "$url"
  head -c 4 "$path" | grep -q '%PDF' || { rm -f "$path"; return 1; }
}

fetch "BIS_WP655_FinTech_Opportunity.pdf" \
  "https://www.bis.org/publications/working-paper-655-fintech-opportunity.pdf"
fetch "WorldBank_Fintech_and_Future_of_Finance.pdf" \
  "https://documents1.worldbank.org/curated/en/099450005162250110/pdf/P17300600228b70070914b0b5edf26e2f9f.pdf"
fetch "WorldBank_Digital_Financial_Services.pdf" \
  "https://thedocs.worldbank.org/en/doc/305a39cbb6f35567db78bda6709c5cd8-0430012025/original/World-Bank-DFS-Whitepaper-DigitalFinancialServices.pdf"
fetch "BIS_Papers117_Fintech_Digital_Transformation.pdf" \
  "https://www.bis.org/publications/paper-117-fintech-and-digital-transformation-financial-services-implications-market-structure-and-public-policy.pdf"
fetch "BIS_FSI_Insights23_Policy_Responses_Fintech.pdf" \
  "https://www.bis.org/publications/fsi-insight-23-policy-responses-fintech-cross-country-overview.pdf"
fetch "BIS_Digitalisation_of_Finance.pdf" \
  "https://www.bis.org/publications/digitalisation-finance.pdf"
fetch "NIST_IR_8202_Blockchain_Technology_Overview.pdf" \
  "https://www.govinfo.gov/content/pkg/GOVPUB-C13-8fadd34ed9c2a64fec356a4016160553/pdf/GOVPUB-C13-8fadd34ed9c2a64fec356a4016160553.pdf"

fetch_ua "BIS_CPMI_CBDC.pdf" \
  "https://www.bis.org/publications/central-bank-digital-currencies.pdf"
fetch_ua "FederalReserve_Money_and_Payments.pdf" \
  "https://www.federalreserve.gov/publications/files/money-and-payments-20220120.pdf"
fetch_ua "BankOfEngland_Innovation_in_Money_and_Payments.pdf" \
  "https://www.bankofengland.co.uk/-/media/boe/files/paper/2024/the-boes-approach-to-innovation-in-money-and-payments.pdf"
fetch_ua "FSB_Global_Stablecoin_Recommendations.pdf" \
  "https://www.fsb.org/uploads/P131020-3.pdf"
fetch_ua "FSB_Cryptoasset_Recommendations_2023.pdf" \
  "https://www.fsb.org/uploads/P170723-2.pdf"
iosco_path="$OUT/IOSCO_Crypto_Policy_Recommendations.pdf"
if [[ -s "$iosco_path" ]] && head -c 4 "$iosco_path" | grep -q '%PDF'; then
  echo "skip   IOSCO_Crypto_Policy_Recommendations.pdf"
else
  echo "fetch  IOSCO_Crypto_Policy_Recommendations.pdf"
  curl -L -f -s -A "$UA" -e "https://www.iosco.org/" --max-time 300 \
    -o "$iosco_path" "https://www.iosco.org/library/pubdocs/pdf/IOSCOPD747.pdf"
  head -c 4 "$iosco_path" | grep -q '%PDF' || { rm -f "$iosco_path"; exit 1; }
fi
fetch_ua "BIS_Principles_for_Operational_Resilience.pdf" \
  "https://www.bis.org/publications/202103-guidelines-principles-operational-resilience.pdf"
fetch_ua "FSB_Third_Party_Risk_Toolkit.pdf" \
  "https://www.fsb.org/uploads/P041223-1.pdf"
fetch_ua "NIST_AI_RMF_1.0.pdf" \
  "https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.100-1.pdf"
fetch_ua "BIS_FSI_Regulating_AI_in_Finance.pdf" \
  "https://www.bis.org/publications/fsi-insight-63-regulating-ai-financial-sector-recent-developments-and-main-challenges.pdf"
fetch_ua "IFSB-10_Shariah_Governance_Systems.pdf" \
  "https://ifsb.org/wp-content/uploads/2023/10/IFSB-10-December-2009_En.pdf"
fetch_ua "WorldBank_WDR_2022_Finance_for_Equitable_Recovery.pdf" \
  "https://documents1.worldbank.org/curated/en/408661644986413472/pdf/World-Development-Report-2022-Finance-for-an-Equitable-Recovery.pdf"
fetch_ua "WorldBank_Global_Findex_2021.pdf" \
  "https://documents1.worldbank.org/curated/en/099818107072234182/pdf/IDU06a834fe908933040670a6560f44e3f4d35b7.pdf"

# Entrepreneurship, innovation and venture finance
fetch "OpenStax_Introduction_to_Business.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/IntroductionToBusiness-OP_8D04gAa.pdf"
fetch "OpenStax_Principles_of_Management.pdf" \
  "https://assets.openstax.org/oscms-prodcms/media/documents/principles-management_-_WEB.pdf"
fetch "LibreTexts_Entrepreneurship_and_Innovation_Toolkit.pdf" \
  "https://downloads.libretexts.org/api/v1/download/biz-21245/pdf"
fetch "MIT_OCW_Entrepreneurial_Finance_Lecture01_New_Venture_Valuation.pdf" \
  "https://ocw.mit.edu/courses/15-431-entrepreneurial-finance-spring-2011/4a2e49e2bb9d4dbfe0bb7b89cccb1016_MIT15_431S11_lec01.pdf"
fetch "MIT_OCW_Beginners_Guide_to_Venture_Capital.pdf" \
  "https://ocw.mit.edu/courses/15-393-nuts-and-bolts-of-new-ventures-january-iap-2025/mit15_393_iap25_beginners-guide-to-vc_ses5_part1.pdf"
fetch_ua "OECD_Financing_SMEs_and_Entrepreneurs_2024.pdf" \
  "https://www.oecd.org/content/dam/oecd/en/publications/reports/2024/03/financing-smes-and-entrepreneurs-2024_015c0c26/fa521246-en.pdf"
fetch_ua "OECD_SME_and_Entrepreneurship_Outlook_2023.pdf" \
  "https://www.oecd.org/content/dam/oecd/en/publications/reports/2023/06/oecd-sme-and-entrepreneurship-outlook-2023_c5ac21d0/342b8564-en.pdf"
fetch_ua "NBER_Venture_Capital_and_Innovation_Strategies.pdf" \
  "https://www.nber.org/system/files/working_papers/w13636/w13636.pdf"
fetch_ua "Kauffman_Enabling_Entrepreneurial_Ecosystems.pdf" \
  "https://www.kauffman.org/wp-content/uploads/2019/12/enabling_entrepreneurial_ecosystems.pdf"
fetch_ua "WorldBank_Growth_Entrepreneurship_Developing_Countries.pdf" \
  "https://documents1.worldbank.org/curated/en/587331562049723102/pdf/Growth-Entrepreneurship-in-Developing-Countries-A-Preliminary-Literature-Review.pdf"
fetch_ua "Stanford_GSB_Entrepreneurial_Ecosystems.pdf" \
  "https://www.gsb.stanford.edu/sites/default/files/publication/pdfs/nme-entrepreneurship-report-jan-8-2014.pdf"

# Islamic finance standards, reports and books
fetch_ua "IFSB-7_Capital_Adequacy_Sukuk_Securitisations.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/ifsb7.pdf"
fetch_ua "IFSB-12_Liquidity_Risk_Management.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/IFSB-12-March-2012_En.pdf"
fetch_ua "IFSB-14_Takaful_Risk_Management.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/2013-12-16_eng_IFSB14-Risk-Management-for-Takaful-Undertakings_Dec-2013.pdf"
fetch_ua "IFSB-21_Islamic_Capital_Market_Core_Principles.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/IFSB-21-December-2018_En.pdf"
fetch_ua "IFSB-23_Capital_Adequacy.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/IFSB-23_En.pdf"
fetch_ua "IFSB-24_Investor_Protection.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/IFSB-24_En.pdf"
fetch_ua "IFSB_TN3_Financial_Inclusion.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/TN-3_-Technical-Note-on-Financial-Inclusion-and-Islamic-Finance_En.pdf"
fetch_ua "IFSB_TN5_Shariah_Compliant_Liquidity_Tools.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/11/Final-TN-5-Technical-Note-on-Shariah-compliant-Liquidity-Management-Tools.pdf"
fetch_ua "IFSB_WP19_Digital_Transformation_Islamic_Banking.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/WP-19_En.pdf"
fetch_ua "IFSB_Stability_Report_2023.pdf" \
  "https://www.ifsb.org/wp-content/uploads/2023/10/Islamic-Financial-Services-Industry-Stability-Report-2023_En.pdf"
fetch_ua "WorldBank_Economic_Development_Islamic_Finance.pdf" \
  "https://documents1.worldbank.org/curated/en/798771468050094748/pdf/798910PUB0Econ00Box377374B00PUBLIC0.pdf"
fetch_ua "WorldBank_IsDB_Global_Report_Islamic_Finance_2016.pdf" \
  "https://documents1.worldbank.org/curated/en/628081489782181707/pdf/Islamic-finance-a-catalyst-for-shared-prosperity.pdf"
fetch_ua "WorldBank_Malaysia_Islamic_Finance_Inclusion.pdf" \
  "https://documents1.worldbank.org/curated/en/834381601013056532/pdf/Malaysia-Islamic-Finance-and-Financial-Inclusion.pdf"
fetch_ua "IRTI_Islamic_Finance_and_Banking_Ch1-4.pdf" \
  "https://courses.edx.org/asset-v1:IRTIx+IFB1x+1T2016+type@asset+block/Islamic_Finance_and_Banking_Chapters_1-4.pdf"
fetch_ua "Handbook_of_Islamic_Finance_ASBU.pdf" \
  "https://kutuphane.asbu.edu.tr/sites/idari_birimler/kddb.asbu.edu.tr/files/inline-files/adnan-islami%20finans-41a_1.pdf"
fetch_ua "IsDB_UNDP_Innovations_Islamic_Finance_Case_Studies.pdf" \
  "https://www.isdb.org/sites/default/files/media/documents/2023-12/Case%20Studies%20On%20Innovations%20in%20Islamic%20Finance%2C%20March%202023.pdf"

# University of Birmingham MSc FinTech open readings
fetch_ua "Bham_AI_Corporate_Digital_Responsibility.pdf" \
  "https://pure-oai.bham.ac.uk/ws/portalfiles/portal/185575597/s12115_021_00594_8.pdf"
fetch_ua "Bham_Social_Licence_FinTech.pdf" \
  "https://pure-oai.bham.ac.uk/ws/portalfiles/portal/323287305/AitkenM2020Establishing.pdf"
fetch_ua "Bham_Blockchain_Factors.pdf" \
  "https://pure-oai.bham.ac.uk/ws/portalfiles/portal/235162458/SakkasA2024Blockchain.pdf"
fetch_ua "Bham_Cryptocurrency_Research_Directions.pdf" \
  "https://pure-oai.bham.ac.uk/ws/portalfiles/portal/235231178/UrquhartA2023Cryptocurrency.pdf"
fetch_ua "Bham_Bitcoin_Research_Frontiers.pdf" \
  "https://pure-oai.bham.ac.uk/ws/portalfiles/portal/292050713/Bitcoin_research_What_are_the_new_frontiers_PURE.pdf"
fetch_ua "Bham_Business_School_Module_Handbook.pdf" \
  "https://www.birmingham.ac.uk/Documents/international/study-abroad/2019-20-Module-Handbook-Business-School-Exchange-Students.pdf"

# University of Warwick MSc Financial Technology descriptors and readings
for spec in \
  "Warwick_IB99W_Blockchain_DLT|IB99W-15.pdf" \
  "Warwick_IB9HG_Cybersecurity_Business|IB9HG-15.pdf" \
  "Warwick_IB99X_FinTech_Consumer_Financial_Services|IB99X-15.pdf" \
  "Warwick_IB9YW_Digital_Currencies_DeFi|IB9YW-15.pdf" \
  "Warwick_IB9MX_Foundations_Finance|IB9MX-15.pdf" \
  "Warwick_IB9AU_Generative_AI|IB9AU-15.pdf" \
  "Warwick_IB99Z_Programming_Big_Data|IB99Z-15.pdf" \
  "Warwick_IB9TF_Agentic_AI_Finance|IB9TF-15.pdf" \
  "Warwick_IB9CD_Algorithmic_Trading|IB9CD-15.pdf" \
  "Warwick_IB9MJ_Financial_Analytics|IB9MJ-15.pdf" \
  "Warwick_IB9HI_Case_Studies_Data_Science|IB9HI-15.pdf" \
  "Warwick_IB9LG_Creating_AI_Startups|IB9LG-15.pdf" \
  "Warwick_IB9ZE_Digital_Business_Services|IB9ZE-15.pdf" \
  "Warwick_IB9AV_Digital_Finance_Blockchain|IB9AV-15.pdf" \
  "Warwick_IB9CV_AI_Innovation_Hackathon|IB9CV-15.pdf"; do
  name="${spec%%|*}"; file="${spec#*|}"
  fetch_ua "${name}.pdf" "https://courses.warwick.ac.uk/modules/2026/$file"
done
fetch_ua "Warwick_Postgraduate_Prospectus_2027.pdf" \
  "https://warwick.ac.uk/study/postgraduate/university-of-warwick-postgraduate-prospectus-2027.pdf"
fetch_ua "Warwick_WRAP_Stablecoins_Peg_Stability.pdf" \
  "https://wrap.warwick.ac.uk/id/eprint/173269/1/WRAP-What-keeps-stablecoins-stable-23.pdf"
fetch_ua "Warwick_WRAP_DeFi_Interest_Rate_Rules.pdf" \
  "https://wrap.warwick.ac.uk/id/eprint/181754/1/WRAP-interest-rate-rules-decentralized-finance-evidence-from-compound-2023.pdf"
fetch_ua "Warwick_WRAP_Blockchain_Currency_Markets.pdf" \
  "https://wrap.warwick.ac.uk/id/eprint/199912/1/WRAP-blockchain-currency-markets-2026.pdf"
fetch_ua "Warwick_WRAP_DEX_Liquidity_Concentration.pdf" \
  "https://wrap.warwick.ac.uk/id/eprint/186143/1/WRAP-blockchain-scaling-liquidity-concentration-decentralized-exchanges-2024.pdf"
fetch_ua "Warwick_WRAP_Generative_AI_Editorial.pdf" \
  "https://wrap.warwick.ac.uk/id/eprint/194801/2/WRAP-Inventing-machines-generative-AI-evolving-landscape-IS-research-25.pdf"
fetch_ua "Warwick_WRAP_Governing_Synthetic_Data_Finance.pdf" \
  "https://wrap.warwick.ac.uk/id/eprint/194157/1/governing-synthetic-data-in-the-financial-sector%20%281%29.pdf"

# University College London MSc Financial Technology material
fetch_ua "UCL_MSc_Financial_Computing_Programme_Spec_2008.pdf" \
  "http://www0.cs.ucl.ac.uk/documents/msc_fc_progspec08.pdf"
fetch_ua "UCL_CBT_Blockchain_Lecture_Aste.pdf" \
  "https://www.systemicrisk.ac.uk/sites/default/files/images/Tomaso%20Aste%20ok.pdf"
fetch_ua "UCL_CBT_Regulation_and_Technology_Aste.pdf" \
  "https://www.systemicrisk.ac.uk/sites/default/files/images/9.ASTE_Tomaso_BlockChainRegulationLondonLSE19.pdf"
fetch_ua "UCL_Discovery_UBRI_Blockchain_Education.pdf" \
  "https://discovery.ucl.ac.uk/id/eprint/10162422/1/ieee-potential-ubri.pdf"
fetch_ua "UCL_Blockchain_Rules_Prospectus.pdf" \
  "https://academy.difc.ae/application/files/6416/6565/5937/UCL_Blockchain_Rules_Online_Prospectus_DIFC_v2021.pdf"

# Founder finance and investor readiness
fetch_ua "UW_Beginners_Financial_Projections_Workbook.pdf" \
  "https://projections.sbdc.wisc.edu/wordpress/wp-content/uploads/2023/09/Beginners-Guide-to-Financial-Projections-Workbook-FINAL.pdf"
fetch_ua "CMU_Founders_Guide_Financial_Modeling.pdf" \
  "https://www.cmu.edu/swartz-center-for-entrepreneurship/assets/Olympus%20pdfs/founders-guide-to-financial-modeling-dave-lishego"
fetch_ua "MIT_Early_Stage_Capital_Term_Sheets_101.pdf" \
  "https://ocw.mit.edu/courses/15-391-early-stage-capital-fall-2010/bdf01e1a1e44145d6365f232557b0e34_MIT15_391F10_lec02.pdf"
fetch_ua "BU_Capitalization_Tables_Tutorial.pdf" \
  "https://www.bu.edu/industry/files/2020/03/Capitalization-Table-tutorial.pdf"
fetch_ua "NBER_How_VCs_Make_Decisions.pdf" \
  "https://www.nber.org/system/files/working_papers/w22587/w22587.pdf"
fetch_ua "NBER_Venture_Capital_Contracts.pdf" \
  "https://www.nber.org/system/files/working_papers/w26115/w26115.pdf"
fetch_ua "NBER_Squaring_VC_Valuations_Reality.pdf" \
  "https://www.nber.org/system/files/working_papers/w23895/w23895.pdf"
fetch_ua "NBER_VC_Role_Financing_Innovation.pdf" \
  "https://www.nber.org/system/files/working_papers/w27492/w27492.pdf"
fetch_ua "Kauffman_Changing_Capital_Entrepreneurial_Finance.pdf" \
  "https://www.kauffman.org/wp-content/uploads/2019/12/Emerging_Trends_in_Entrepreneurial_Finance.pdf"
fetch_ua "Kauffman_Access_to_Capital_2023.pdf" \
  "https://www.kauffman.org/wp-content/uploads/2023/06/Access-to-Capital-for-Entrepreneurs-Report-2-June-2023.pdf"
fetch_ua "UCI_Pitch_Deck_Best_Practices.pdf" \
  "https://merage.uci.edu/_files/documents/Pitch-Deck-Best-Practices-041722.pdf"
fetch_ua "WorldBank_Angel_Investor_Group_Guide.pdf" \
  "https://documents1.worldbank.org/curated/en/568451468124464098/pdf/930370WP0Box380ups0guidbook0final00.pdf"
fetch_ua "SBA_Small_Business_Resource_Guide_2026_2027.pdf" \
  "https://legacy.sba.gov/sites/default/files/2026-06/SBA%20Small%20Business%20Resource%20Guide%202026-2027.pdf"

echo "Done. Files are in $OUT"
echo "These PDFs are git ignored. Do not commit them."
