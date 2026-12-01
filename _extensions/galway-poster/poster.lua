--[[
  poster.lua  -  turns simple Markdown "fenced divs" into Typst layout.

  1. Columns
       :::: {.columns}
       ::: {.column width="50%"}
       ...left column...
       :::
       ::: {.column width="50%"}
       ...right column...
       :::
       ::::

     * The number of columns = the number of ::: {.column} blocks.
     * Widths are RELATIVE: "60%" + "40%", "3" + "2" or "3fr" + "2fr"
       all give a 3:2 split. Leave width out for equal columns.
     * Absolute widths such as "20cm" also work.
     * Gap between columns: poster: column-gutter in the YAML header,
       or per block: :::: {.columns gutter="3cm"}

  2. Highlight box
       ::: {.keybox title="Key message"}
       Text here
       :::
     Optional colour="aqua" (any University of Galway palette name).
]]

local default_gutter = "1.8cm"

local function str(x)
  if x == nil then return nil end
  return pandoc.utils.stringify(x)
end

local function width_to_track(w)
  if w == nil or w == "" then return "1fr" end
  local num = w:match("^%s*([%d%.]+)%s*%%%s*$")
      or w:match("^%s*([%d%.]+)%s*fr%s*$")
      or w:match("^%s*([%d%.]+)%s*$")
  if num then return num .. "fr" end
  return w -- absolute length, e.g. 20cm
end

local function typst(s) return pandoc.RawBlock("typst", s) end

local function columns(el)
  local tracks, out = {}, pandoc.List()
  local cells = pandoc.List()
  for _, blk in ipairs(el.content) do
    if blk.t == "Div" and blk.classes:includes("column") then
      table.insert(tracks, width_to_track(blk.attributes["width"]))
      cells:insert(blk.content)
    end
  end
  if #cells == 0 then return nil end
  local gutter = el.attributes["gutter"] or default_gutter
  out:insert(typst(string.format(
    "#grid(columns: (%s,), column-gutter: %s, align: top,",
    table.concat(tracks, ", "), gutter)))
  for _, content in ipairs(cells) do
    out:insert(typst("["))
    out:extend(content)
    out:insert(typst("],"))
  end
  out:insert(typst(")"))
  return out
end

local function keybox(el)
  local args = {}
  if el.attributes["title"] then
    table.insert(args, "title: [" .. el.attributes["title"] .. "]")
  end
  if el.attributes["colour"] or el.attributes["color"] then
    table.insert(args, string.format('colour: galway.at("%s")',
      el.attributes["colour"] or el.attributes["color"]))
  end
  local out = pandoc.List({ typst("#keybox(" .. table.concat(args, ", ") .. ")[") })
  out:extend(el.content)
  out:insert(typst("]"))
  return out
end

return {
  {
    Meta = function(meta)
      if meta.poster and meta.poster["column-gutter"] then
        default_gutter = str(meta.poster["column-gutter"])
      end
    end
  },
  {
    Div = function(el)
      if not quarto.doc.is_format("typst") then return nil end
      if el.classes:includes("columns") then return columns(el) end
      if el.classes:includes("keybox") then return keybox(el) end
      -- Reference list: smaller text so it fits on the poster
      if el.identifier == "refs" then
        return { typst("#[#set text(size: 0.5em); #set par(spacing: 0.4em)"), el, typst("]") }
      end
    end
  }
}
