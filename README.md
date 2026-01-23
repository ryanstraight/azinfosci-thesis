# University of Arizona Graduate Thesis/Dissertation Template

[![Quarto](https://img.shields.io/badge/Quarto-%3E%3D1.4-blue?logo=quarto)](https://quarto.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![UA College of Information Science](https://img.shields.io/badge/UA-College%20of%20Information%20Science-AB0520)](https://infosci.arizona.edu/)

A comprehensive [Quarto](https://quarto.org/) template for University of Arizona graduate theses, formatted according to Graduate College requirements, customized for the College of Information Science. Write your thesis or dissertation in plain text Markdown with full support for citations, cross-references, equations, R, Python, Julia, and reproducible analysis, all produced simultaneously in Word format (docx), PDF, and an HTML book site.

## Preview

<p align="center">
  <img src="examples/pdf-title-page.png" alt="Title Page" width="30%">
  <img src="examples/pdf-chapter.png" alt="Chapter Page" width="30%">
  <img src="examples/pdf-references.png" alt="References Page" width="30%">
</p>

*Sample PDF output showing title page, chapter formatting, and references.*

## Features

### Output Formats

- **PDF** — Graduate College submission format with proper margins, double-spacing, and Times New Roman
- **HTML** — Interactive web version for portfolios and online sharing
- **DOCX** — Microsoft Word format for committee review and track changes

### Graduate College Compliance

- Title page with U of A text
- Approval page (placeholder for signed version)
- Proper front matter ordering (dedication, acknowledgements, TOC, abstract)
- Chapter and section numbering
- APA 7th edition citations and references
- 1-inch margins, 12pt Times New Roman, double-spaced

### Quarto Features Demonstrated

The template chapters include working examples of:

| Feature | Description |
|---------|-------------|
| Cross-references | `@sec-methods`, `@fig-label`, `@tbl-label`, `@eq-label` |
| Citations | `@citekey`, `[@citekey]`, `[-@citekey]`, `[@key, pp. 1-5]` |
| Executable code | R, Python, Julia, and Observable JS |
| YAML metadata | `{{< meta thesis.field >}}` for consistent references |
| Mermaid diagrams | Flowcharts, Gantt charts, mind maps |
| LaTeX equations | Inline `$x^2$` and display `$$\sum_{i=1}^n$$` |
| Callouts | Note, tip, warning, important, caution |
| Code blocks | Syntax highlighting, folding, line numbers |
| Tables | Markdown tables and `knitr::kable()` |
| Conditional content | Format-specific content for PDF vs HTML |

### Draft Mode

- **PDF**: Diagonal "DRAFT" watermark controlled by `thesis.draft: true` in YAML
- **DOCX**: Watermark built into the reference template

## Quick Start

### Installation

```bash
quarto use template ryanstraight/azinfosci-thesis
```

This creates a new directory with all template files. Enter the directory name when prompted.

### Rendering

```bash
# PDF for Graduate College submission
quarto render --profile pdf

# HTML for web portfolio
quarto render --profile html

# DOCX for committee review
quarto render --profile docx
```

Outputs are saved to separate directories:

- `_output/pdf/Your-Thesis-Title.pdf`
- `_output/html/index.html`
- `_output/docx/Your-Thesis-Title.docx`

## Configuration

### Thesis Metadata

Edit `_quarto.yml` to customize your thesis:

```yaml
book:
  title: "Your Thesis Title"
  author:
    - name: "Your Name"

thesis:
  document-type: Thesis    # Use "Thesis" or "Dissertation"
  author: "Your Name"
  email: "your.email@arizona.edu"
  degree: "Master of Science"
  field: "Information"
  department: "College of Information Science"
  university: "The University of Arizona"
  year: 2025
  chair: "Committee Chair Name"
  members:
    - "Committee Member 1"
    - "Committee Member 2"
  draft: true  # Set to false for final submission
```

### Draft Watermark

**PDF**: Toggle the watermark in `_quarto.yml`:

```yaml
thesis:
  draft: true   # Shows watermark
  draft: false  # Removes watermark for final submission
```

**DOCX**: The watermark is in `_resources/docx-reference-template.docx`. To remove:

1. Open in Microsoft Word
2. **Design** → **Watermark** → **Remove Watermark**
3. Save the file

### Adding Content

1. Edit the chapter `.qmd` files with your content
2. Add bibliography entries to `references.bib`
3. Place images in `assets/`
4. Place data files in `data/raw/`, `data/processed/`, or `data/analysis/`
5. Place analysis scripts in `scripts/`

## File Structure

```
azinfosci-thesis/
├── _quarto.yml              # Main configuration (metadata, bibliography)
├── _quarto-pdf.yml          # PDF profile settings
├── _quarto-html.yml         # HTML profile settings
├── _quarto-docx.yml         # DOCX profile settings
│
├── index.qmd                # Acknowledgements
├── dedication.qmd           # Dedication page
├── toc.qmd                  # Table of contents (PDF only)
├── abstract.qmd             # Abstract
├── 01-introduction.qmd      # Chapter 1: Introduction
├── 02-literature-review.qmd # Chapter 2: Literature Review
├── 03-methods.qmd           # Chapter 3: Methods
├── 04-results.qmd           # Chapter 4: Results
├── 05-discussion.qmd        # Chapter 5: Discussion
├── appendix-a.qmd           # Appendix A
├── references.qmd           # References page
├── references.bib           # BibTeX bibliography
│
├── assets/                  # Your images and figures
├── examples/                # Sample output screenshots
├── data/                    # Your data files
│   ├── raw/                 #   Original, unmodified data
│   ├── processed/           #   Cleaned/transformed data
│   └── analysis/            #   Analysis outputs
├── scripts/                 # Your analysis scripts
│   ├── data-processing/     #   Data cleaning scripts
│   ├── analysis/            #   Statistical analysis
│   └── figures/             #   Figure generation
│
├── _resources/              # Template files (generally do not modify)
│   ├── header.tex           #   LaTeX preamble
│   ├── before-body.tex      #   Title/approval pages
│   ├── draft-watermark.lua  #   PDF watermark filter
│   ├── docx-reference-template.docx
│   └── infosci-thesis.scss  #   HTML styling
│
└── _output/                 # Rendered output (gitignored)
    ├── pdf/
    ├── html/
    └── docx/
```

## Cross-References

### Chapter References

```markdown
# Methods {#sec-methods}

See @sec-introduction for background.
```

| Syntax | Output |
|--------|--------|
| `@sec-methods` | Chapter 3 |
| `[Methods](#sec-methods)` | Methods (custom text) |

### Figures, Tables, and Equations

```markdown
See @fig-results for the visualization.
As shown in @tbl-demographics, ...
Using @eq-regression, we calculate...
```

## Citations

Add entries to `references.bib`:

```bibtex
@article{bandura1977,
  author = {Bandura, Albert},
  title = {Self-efficacy: Toward a Unifying Theory of Behavioral Change},
  journal = {Psychological Review},
  year = {1977},
  volume = {84},
  pages = {191--215}
}
```

Use in text:

| Syntax | Output |
|--------|--------|
| `@bandura1977` | Bandura (1977) |
| `[@bandura1977]` | (Bandura, 1977) |
| `[-@bandura1977]` | (1977) |
| `[@bandura1977, p. 195]` | (Bandura, 1977, p. 195) |
| `[@bandura1977; @davis1989]` | (Bandura, 1977; Davis, 1989) |

### Changing Citation Style

This template defaults to APA 7th edition. To use a different style, change the `csl` field in `_quarto.yml`:

```yaml
csl: https://raw.githubusercontent.com/citation-style-language/styles/master/chicago-author-date.csl
```

**Common citation styles:**

| Style | CSL URL |
|-------|---------|
| APA 7th (default) | `apa.csl` |
| Chicago Author-Date | `chicago-author-date.csl` |
| Chicago Notes | `chicago-note-bibliography.csl` |
| MLA 9th | `modern-language-association.csl` |
| IEEE | `ieee.csl` |
| Harvard | `harvard-cite-them-right.csl` |
| Vancouver | `vancouver.csl` |

All styles available at the [CSL Style Repository](https://github.com/citation-style-language/styles). Use the raw GitHub URL or download the `.csl` file to your project.

## Requirements

- [Quarto](https://quarto.org/) >= 1.4
- LaTeX distribution for PDF output
  - Recommended: [TinyTeX](https://yihui.org/tinytex/) (`quarto install tinytex`)
  - Or: TeX Live, MiKTeX
- Times New Roman font (included with most operating systems)

**Optional (for executable code):**

- [R](https://www.r-project.org/) — for R code chunks
- [Python](https://www.python.org/) — for Python code chunks
- [Julia](https://julialang.org/) — for Julia code chunks
- Observable JS works natively in Quarto (HTML output only)

## Resources

- [UA Graduate College Thesis Manual](https://grad.arizona.edu/gsas/dissertations-theses)
- [Quarto Books Documentation](https://quarto.org/docs/books/)
- [Quarto Cross-References](https://quarto.org/docs/books/book-crossrefs.html)
- [Quarto Citations](https://quarto.org/docs/authoring/citations.html)

## Support

For Graduate College formatting questions, consult the [U of A Graduate College](https://grad.arizona.edu/gsas/dissertations-theses).

For technical issues with this template, please [open an issue](https://github.com/ryanstraight/azinfosci-thesis/issues) on GitHub.

## License

MIT License. See [LICENSE](LICENSE) for details.

---

*Developed by [Ryan Straight](https://github.com/ryanstraight), Assistant Professor of Cyber Operations in the [University of Arizona College of Information Science](https://infosci.arizona.edu/).*
