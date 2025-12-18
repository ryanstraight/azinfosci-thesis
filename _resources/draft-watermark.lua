-- Lua filter to add draft watermark to PDF output
-- Reads thesis.draft from YAML metadata

function Meta(meta)
  -- Check if draft mode is enabled
  local draft = false
  if meta.thesis and meta.thesis.draft then
    draft = meta.thesis.draft
  end

  -- Only add watermark for LaTeX/PDF output
  if draft and quarto.doc.is_format("pdf") then
    -- Add draftwatermark package to header-includes
    local watermark_latex = [[
\usepackage{draftwatermark}
\SetWatermarkText{DRAFT}
\SetWatermarkScale{1.5}
\SetWatermarkLightness{0.97}
\SetWatermarkAngle{45}
]]

    -- Get or create header-includes
    if not meta['header-includes'] then
      meta['header-includes'] = pandoc.MetaList({})
    end

    -- Add the watermark LaTeX as a raw block
    table.insert(meta['header-includes'],
      pandoc.MetaBlocks({pandoc.RawBlock('latex', watermark_latex)}))
  end

  return meta
end
