# FinTech, Innovation and Entrepreneurship Learning Pack

A public, founder focused, college style curriculum for building institution
grade financial technology, with a focused track for Islamic finance
infrastructure.

This repository is a college style program of study with a founder track. It
adds a three semester curriculum, course syllabi, program learning outcomes,
assessment rubrics, and an annotated reading list built from openly licensed
textbooks and official standards. Every course has a founder deliverable. A
founder lab runs alongside the theory and produces a venture file that ends in
an investor readiness package and a defended institutional blueprint.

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
├── CONTRIBUTING.md
├── .gitignore
├── docs/
│   ├── curriculum/
│   │   └── fintech_innovation_entrepreneurship_curriculum.md
│   ├── reading-list/
│   │   └── annotated_reading_list.md
│   ├── videos/
│   │   └── curated_video_guide.md
│   ├── courses/
│   │   └── complete_course_packages.md
│   ├── msc_fintech_programmes.md
│   └── sources.md
└── scripts/
    └── download_sources.sh
```

## Quick start

```bash
git clone https://github.com/mzf11125/fintech-innovation-entrepreneurship-learning-pack.git
cd fintech-innovation-entrepreneurship-learning-pack
bash scripts/download_sources.sh
```

The script downloads openly licensed books and official standards into
`Downloaded_PDFs/` in your local copy. That folder is git ignored. The complete
MIT Finance Theory I lecture set is included in the download.

## Curriculum at a glance

| Semester | Focus | Credits |
| --- | --- | --- |
| 1 | Finance, accounting, Islamic finance, opportunity analysis | 12 |
| 2 | Financial markets, fintech, blockchain, innovation strategy | 12 |
| 3 | Risk, cyber resilience, venture finance, integrated capstone | 12 |

A non credit quantitative bridge course is recommended before semester 1.

Each course carries three credits and runs for a sixteen week semester with
about three contact hours per week plus reading and applied work. The applied
lab supplies the venture specific artefacts and runs alongside the theoretical
coursework.

## How to use this pack

1. Read `docs/curriculum/fintech_innovation_entrepreneurship_curriculum.md` for
   program outcomes, course syllabi and assessment rules.
2. Use `docs/reading-list/annotated_reading_list.md` to choose readings by
   course and level. It includes the expanded open library of books and
   official reports.
3. Use `docs/videos/curated_video_guide.md` for full university video courses,
   including three MIT sequences, mapped to the semester plan.
4. Use `docs/msc_fintech_programmes.md` to compare the MSc FinTech curricula at
   Warwick, UCL and Birmingham, with open substitutes for each module.
5. Use `docs/courses/complete_course_packages.md` for full university course
   packages that have been merged into single PDFs.
6. Run the download scripts to get local PDFs from official sources.
7. Open `Resource_Links.html` for the original clickable resource links.

## Contributing

Issues and pull requests are welcome. Keep contribution focus on curriculum
quality, source verification, link maintenance and accessibility. Do not commit
copyrighted third party PDFs. When adding a source, include the direct official
URL, the license or reuse note, and a short annotation explaining academic use.

## Scope and disclaimer

This is a self study curriculum modeled on rigorous college coursework. It is
not an accredited degree and does not replace qualified legal, regulatory or
Shariah advice. Confirm a venture's exact activities and legal perimeter with
qualified local counsel and Shariah advisers before launching products.
