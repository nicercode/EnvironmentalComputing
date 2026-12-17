-- Any chapter that offers a file from datasets/ for download also links to the
-- Datasets page: a note is added after the first block holding such a link.
local function has_download(block)
  local found = false
  pandoc.walk_block(pandoc.Div({ block }), {
    Link = function(link)
      if link.target:match("datasets/[^/]+%.%w+$") then found = true end
    end
  })
  return found
end

function Pandoc(doc)
  if quarto.doc.input_file:match("datasets%.qmd$") then return nil end
  for i, block in ipairs(doc.blocks) do
    if has_download(block) then
      local page = quarto.project.offset .. "/content/datasets.html"
      doc.blocks:insert(i + 1, pandoc.Para({
        pandoc.Str("All the data files used in this book are on the "),
        pandoc.Link("Datasets page", page),
        pandoc.Str(".")
      }))
      return doc
    end
  end
end
