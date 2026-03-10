-- Filter für Übungsblatt-spezifische Blöcke
-- Unterstützt: hinweis, anmerkung, stern (für ⋆-Aufgaben)

local block_types = {
  "hinweis",
  "anmerkung",
  "loesung",
}

local supported_blocks = {}
for _, t in ipairs(block_types) do
  supported_blocks[t] = true
end

function Div(div)
  local func_name = nil
  for _, class in ipairs(div.classes) do
    if supported_blocks[class] then
      func_name = class
      break
    end
  end

  if func_name then
    local title = div.attributes["title"] or ""
    local content = pandoc.write(pandoc.Pandoc(div.content), "typst")

    local typst_code
    if title ~= "" then
      typst_code = "#" .. func_name .. "(title: \"" .. title .. "\")[\n" .. content .. "\n]"
    else
      typst_code = "#" .. func_name .. "()[\n" .. content .. "\n]"
    end

    return pandoc.RawBlock("typst", typst_code)
  end
end
