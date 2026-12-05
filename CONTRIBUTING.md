# Contributing

Thank you for improving this learning pack. Contributions are welcome in four
areas: curriculum quality, source verification, link maintenance, and
accessibility of the written material.

## Ground rules

- Do not commit third party book or standard PDFs. They are copyright restricted
  or openly licensed with conditions, and the repository stores links and
  download scripts instead. `Downloaded_PDFs/` is git ignored on purpose.
- Every new source must have a direct official URL, a license or reuse note, and
  a short annotation that explains its academic use.
- Prefer primary sources. A regulator or standard setter outranks a commentary.
- Keep writing plain and precise. Avoid unexplained jargon.

## Branching and commits

Create a branch for each piece of work. Use `docs/` for documentation changes,
`fix/` for broken links, and `feat/` for new curriculum or reading material.
Write short commit messages in conventional commit form, for example
`docs: add open fintech textbook annotation`.

## Pull requests

Open an issue first for substantial changes so the scope can be agreed. In the
pull request, state what changed, which course or reading it affects, and how
the source was verified. Reference the issue with `Closes #NUMBER` when one
exists. Small link fixes may go straight to a pull request.

## Verification checklist

- Direct PDF URL returns a real PDF from the official publisher.
- License and reuse terms are recorded in `docs/sources.md`.
- The reading is placed in the correct course in the annotated list.
- `scripts/download_sources.sh` is updated only with verified URLs.
- No secrets, credentials or personal data are included.

## Scope

This is a self study curriculum, not an accredited degree. Do not present it as
formal qualification, legal advice or Shariah advice. Questions about a
venture's exact regulatory perimeter belong with qualified practitioners.
