# Tawf Labs: FinTech, Innovation and Entrepreneurship Learning Pack

A public, coursework style curriculum for building institution grade financial
technology, with a focused track for Islamic finance infrastructure.

This repository turns the original Tawf Institution Builder pack into a college
style program of study. It adds a three semester curriculum, course syllabi,
program learning outcomes, assessment rubrics, and an annotated reading list
built from openly licensed textbooks and official standards.

## Important licensing note

The repository contains original curriculum documents, indexes and scripts.
It does not contain the third party PDF books and standards. Several of those
documents are free to download but copyright restricted, so they are fetched
from their official publishers by `scripts/download_sources.sh` and ignored by
git. See `docs/sources.md` for the full source and license register.

The original written material here is licensed CC BY-NC-SA 4.0. See `LICENSE`.

## Repository structure

```
.
├── README.md
├── LICENSE
├── .gitignore
├── Tawf_Institution_Builder_12_Week_Study_Plan.pdf   (original custom PDF)
├── Tawf_Institution_Builder_Workbook.pdf             (original custom PDF)
├── PDF_and_Video_Source_Index.txt                    (original index)
├── Resource_Links.html                               (original clickable links)
├── docs/
│   ├── curriculum/
│   │   └── fintech_innovation_entrepreneurship_curriculum.md
│   ├── reading-list/
│   │   └── annotated_reading_list.md
│   ├── videos/
│   │   └── curated_video_guide.md
│   └── sources.md
└── scripts/
    └── download_sources.sh
```

## Quick start

```bash
git clone https://github.com/mzf11125/tawf-fintech-innovation-entrepreneurship.git
cd tawf-fintech-innovation-entrepreneurship
bash scripts/download_sources.sh
```

The script downloads openly licensed books and official standards into
`Downloaded_PDFs/` in your local copy. That folder is git ignored.

## Curriculum at a glance

| Semester | Focus | Credits |
| --- | --- | --- |
| 1 | Finance, accounting, Islamic finance, opportunity analysis | 12 |
| 2 | Financial markets, fintech, blockchain, innovation strategy | 12 |
| 3 | Risk, cyber resilience, venture finance, integrated capstone | 12 |

A non credit quantitative bridge course is recommended before semester 1.

Each course carries three credits and runs for a sixteen week semester with
about three contact hours per week plus reading and applied work. The original
Tawf twelve week plan is retained as the applied lab that runs alongside the
theoretical coursework.

## How to use this pack

1. Read `docs/curriculum/fintech_innovation_entrepreneurship_curriculum.md` for
   program outcomes, course syllabi and assessment rules.
2. Use `docs/reading-list/annotated_reading_list.md` to choose readings by
   course and level. It now includes the expanded open library of books and
   official reports.
3. Use `docs/videos/curated_video_guide.md` for full university video courses,
   including three MIT sequences, mapped to the semester plan.
4. Run the download script to get local PDFs from official sources.
5. Work through the two original PDFs for the founder application layer.
6. Open `Resource_Links.html` for the original video and course links.

## Contributing

Issues and pull requests are welcome. Keep contribution focus on curriculum
quality, source verification, link maintenance and accessibility. Do not commit
copyrighted third party PDFs. When adding a source, include the direct official
URL, the license or reuse note, and a short annotation explaining academic use.

## Scope and disclaimer

This is a self study curriculum modeled on rigorous college coursework. It is
not an accredited degree and does not replace qualified legal, regulatory or
Shariah advice. Confirm Tawf's exact activities and legal perimeter with
qualified Indonesian counsel and Shariah advisers before launching products.
