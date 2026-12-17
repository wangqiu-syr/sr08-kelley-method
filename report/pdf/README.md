# report/pdf/

The PDF build for [report/report.md](../report.md). It follows the build of sr08-replication.

- `build.sh`: pandoc writes a standalone HTML page from `report.md`, with the TeX math (`$…$`, `$$…$$`) as MathML, and Chromium (Playwright) prints it to `report/report.pdf`, with a footer giving the author, the version and the page number.
- `build_windows.ps1`: the same pandoc step on Windows; headless Chrome (or Edge) prints the page, with the footer and margins of `print.js` given as print CSS (`page.css`).
- `filter.lua`: points relative links to the files on GitHub, and builds APA 7 tables and figures: a bold "Table N" or "Figure N" line and an italic title become the caption, and the *Note.* that follows (with any list that continues it, up to `<!-- end of note -->` where that is given) is kept with the table or figure. A display equation numbered with `\tag{n}` (which pandoc's MathML drops) gets its number at the right.
- `print.js`: prints the HTML page with Playwright's Chromium (US Letter, footer, margins).
- `style.css`: the print style (body text 10.5 pt, notes 9 pt, tables and footer 8 pt; math in Cambria Math, with sub- and superscripts at 8 pt or more).

The figures are read from `analysis/figures/` and embedded in the PDF.

Run from the repository root:

```sh
bash report/pdf/build.sh                                         # pandoc 3 or later, Node with Playwright
powershell -ExecutionPolicy Bypass -File report\pdf\build_windows.ps1   # pandoc 3 or later, Chrome or Edge
```

`REF` sets the GitHub ref that the PDF's relative links point to (default: the version in `CITATION.cff`, as a tag).

## How the committed report.pdf was built

With `build_windows.ps1`, pandoc 3.4 and Chrome 158 on Windows. Liberation Serif was not installed, so the text is set in Times New Roman, and the math in Cambria Math. Page size: US Letter.
