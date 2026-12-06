# Complete course packages

This registry lists university courses whose full downloadable materials have
been collected into one folder and merged into a single PDF. Each package keeps
its original lecture notes, assignments and exams as separate files, plus one
combined lecture note PDF for convenient reading.

All files are stored under `Downloaded_PDFs/` and are git ignored because of
copyright conditions. Use `scripts/download_complete_courses.sh` and
`scripts/download_islamic_finance_courses.sh` to reproduce them.

## How packages are built

1. Find the official course resource page that lists every downloadable PDF.
2. Download each lecture note, problem set, assignment, exam and solution into
   a folder named after the course code.
3. Verify every file is a real PDF.
4. Merge the lecture notes with `pdfunite` into
   `COURSECODE_Complete_Lecture_Notes.pdf`.
5. Record the source URLs and license in `docs/sources.md`.

## MIT OpenCourseWare packages

All MIT packages are CC BY-NC-SA 4.0. Some slide files carry an internal
copyright line, so keep the original attribution footers.

| Course | Term | Merged lecture notes | Files | Course page |
| --- | --- | --- | --- | --- |
| 15.401 Finance Theory I | Fall 2008 | 367 pages | 16 | https://ocw.mit.edu/courses/15-401-finance-theory-i-fall-2008/ |
| 15.402 Finance Theory II | Spring 2003 | 290 pages | 24 | https://ocw.mit.edu/courses/15-402-finance-theory-ii-spring-2003/ |
| 15.431 Entrepreneurial Finance | Spring 2011 | 160 pages | 8 | https://ocw.mit.edu/courses/15-431-entrepreneurial-finance-spring-2011/ |
| 15.393 Nuts and Bolts of New Ventures | January IAP 2025 | 376 pages | 16 | https://ocw.mit.edu/courses/15-393-nuts-and-bolts-of-new-ventures-january-iap-2025/ |
| 15.501 Financial and Managerial Accounting | Spring 2004 | 397 pages | 41 | https://ocw.mit.edu/courses/15-501-introduction-to-financial-and-managerial-accounting-spring-2004/ |
| 15.040 Game Theory for Managers | Spring 2004 | 439 pages | 15 | https://ocw.mit.edu/courses/15-040-game-theory-for-managers-spring-2004/ |
| 15.818 Pricing | Spring 2010 | 67 pages | 13 | https://ocw.mit.edu/courses/15-818-pricing-spring-2010/ |
| 15.760B Introduction to Operations Management | Spring 2004 | 162 pages | 14 | https://ocw.mit.edu/courses/15-760b-introduction-to-operations-management-spring-2004/ |
| 14.382 Econometrics | Spring 2017 | 198 pages | 15 | https://ocw.mit.edu/courses/14-382-econometrics-spring-2017/ |
| 18.642 Mathematics with Applications in Finance | Fall 2024 | 382 pages | 16 | https://ocw.mit.edu/courses/18-642-topics-in-mathematics-with-applications-in-finance-fall-2024/ |
| 15.015 Macro and International Economics | Fall 2011 | 23 pages | 12 | https://ocw.mit.edu/courses/15-015-macro-and-international-economics-fall-2011/ |
| 6.006 Introduction to Algorithms | Fall 2011 | 133 pages | 31 | https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/ |
| 6.046J Design and Analysis of Algorithms | Spring 2012 | 235 pages | 46 | https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2012/ |
| 6.867 Machine Learning | Fall 2006 | 113 pages | 36 | https://ocw.mit.edu/courses/6-867-machine-learning-fall-2006/ |
| 6.830 Database Systems | Fall 2010 | 128 pages | 21 | https://ocw.mit.edu/courses/6-830-database-systems-fall-2010/ |
| 6.042J Mathematics for Computer Science | Fall 2005 | 198 pages | 48 | https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-fall-2005/ |

### Gaps to be aware of

- 15.401 has slide PDFs for 11 sessions, not all 20 lecture sessions.
- 15.402 has no solutions for its twelve written case assignments.
- 14.382 homework is web based with R scripts, not assignment PDFs, and the
  three exams have no posted solutions.
- 18.642 has no exams or exam solutions.
- 15.015 has no assignments and no exam answer keys.
- 6.006 has typed notes for lectures 1 to 7 only.
- 6.046J individual lecture PDFs are missing for lectures 2 to 9, but the
  complete lecture notes PDF covers all 17 lectures.
- 6.867 has lecture notes 1 to 10 only and problem set questions for sets 1 and 2.
- 6.830 has lecture notes for 1 to 7 and 9 only and no problem set solutions.
- 6.042J has eight lecture note PDFs and practice materials from several years.

## Islamic finance course readers

No authoritative open source offers a MIT style Islamic finance course with
separate assignment and exam PDFs. The closest complete alternative is the IRTI
edX series, which provides a textbook PDF and a slide deck PDF per course.
Assessment was hosted online. Copyright IRTI 2016, free access, reuse requires
permission.

| Course | Title | Merged reader | Source |
| --- | --- | --- | --- |
| IFB1x | Islamic Finance and Banking | 132 pages | https://www.edx.org/school/irtix |
| IFB102x | Modes of Finance | 134 pages | https://www.edx.org/school/irtix |
| IFCM101x | Islamic Finance and Capital Markets | 100 pages | https://www.edx.org/school/irtix |
| IFCM103x | Islamic Money Markets and Sukuk | 169 pages | https://www.edx.org/learn/finance/islamic-development-bank-institute-islamic-money-markets-and-sukuk |

## Finance Theory I note

The single file `MIT_OCW_Finance_Theory_I_Fixed_Income_Lectures.pdf` contains
only lectures 4 to 6. The complete set is in the 15.401 folder and supersedes it.
