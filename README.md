# UA Graduate College Thesis Template

A Quarto template for University of Arizona graduate theses and dissertations, formatted according to Graduate College requirements.

## Features

- **Triple output formats**: PDF (for submission), DOCX (for committee review), HTML (for portfolio/sharing)
- **UA Graduate College compliant**: Proper formatting for title page, approval page, front matter, and chapters
- **APA 7th edition citations**: Pre-configured bibliography with APA style
- **Profiles for different outputs**: Separate configurations for PDF vs HTML rendering

## Installation

To use this template, run the following command:
```bash
quarto use template uainfosci/azinfosci-thesis
```

This will create a new directory with all the template files.

## Usage

### Rendering

**For PDF submission:**
```bash
quarto render --profile pdf
```

**For HTML portfolio:**
```bash
quarto render --profile html
```

**For DOCX committee review:**
```bash
quarto render --to docx
```

### Customization

1. **Edit `_quarto.yml`**: Update the thesis metadata (title, author, degree, department, committee members, year)

2. **Edit chapter files**: Replace placeholder content with your actual thesis content

3. **Add your signed approval page**: Save as `signed-approval.pdf` in the project directory

4. **Update `references.bib`**: Add your bibliography entries

## File Structure

```
azinfosci-thesis/
├── _quarto.yml           # Main configuration
├── _quarto-pdf.yml       # PDF-specific chapter list
├── _quarto-html.yml      # HTML-specific chapter list
├── index.qmd             # Acknowledgements
├── dedication.qmd        # Dedication page
├── toc.qmd               # Table of contents (PDF only)
├── abstract.qmd          # Abstract
├── 01-introduction.qmd   # Chapter 1
├── 02-literature-review.qmd
├── 03-methods.qmd
├── 04-results.qmd
├── 05-discussion.qmd
├── appendix-a.qmd        # Appendix
├── references.qmd        # References
├── before-body.tex       # LaTeX title/approval pages
├── references.bib        # Bibliography
├── reference.docx        # DOCX reference template
└── infosci-thesis.scss   # HTML theme
```

## Requirements

- [Quarto](https://quarto.org/) >= 1.4
- LaTeX distribution (for PDF output) - [TinyTeX](https://yihui.org/tinytex/) recommended
- R (optional, for code chunks)

## License

This template is provided by the University of Arizona College of Information Science for use by graduate students.

## Support

For questions about Graduate College formatting requirements, consult the [UA Graduate College Manual](https://grad.arizona.edu/gsas/dissertations-theses).

For technical issues with this template, please open an issue on the GitHub repository.
