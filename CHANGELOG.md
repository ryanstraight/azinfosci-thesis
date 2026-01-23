# Changelog

All notable changes to this template will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.1.1] - 2026-01-22

### Added

- **Thesis/Dissertation toggle**: New `thesis.document-type` YAML field to switch between "Thesis" and "Dissertation" on the title page
- **Multi-language support documentation**: README now documents R, Python, Julia, and Observable JS support
- **Python example**: Complete analysis workflow example in appendix using pandas and statsmodels
- **Julia example**: Basic analysis example in appendix using DataFrames and GLM
- **Observable JS example**: Interactive histogram with slider control (HTML output only)
- **Multi-language callout**: Tip about mixing languages in a single project
- **Citation style guide**: Documentation for switching between APA, MLA, Chicago, IEEE, and other CSL styles
- **CHANGELOG.md**: This file

### Changed

- Title page (`_resources/before-body.tex`) now uses `$thesis.document-type$` variable instead of hardcoded "Thesis"
- README updated to reflect multi-language capabilities
- Requirements section reorganized with optional language dependencies
- Scripts table in appendix shows mixed R/Python workflow example

## [0.1.0] - 2026-01-20

### Added

- Initial release of UA Graduate College thesis template
- PDF, HTML, and DOCX output formats
- Graduate College compliant formatting (margins, fonts, spacing)
- Title page and approval page templates
- Front matter (dedication, acknowledgements, TOC, abstract)
- Five chapter structure with cross-references
- APA 7th edition citations via CSL
- Draft watermark support (PDF and DOCX)
- R code chunk examples with figures and tables
- Quarto features demonstration in appendix
