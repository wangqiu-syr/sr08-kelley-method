-- Pandoc Lua filter for the PDF build of report/report.md (see build.sh).
-- 1. Relative links (../docs/spec.md, references.bib) point to the files on
--    GitHub at the ref in REPO_BLOB, so they work from the PDF.
-- 2. APA 7 tables and figures: a bold "Table N" or "Figure N" paragraph, an
--    italic title paragraph, then the table or the image, become one table or
--    figure whose caption is the number and the title on two lines. An italic
--    "Note." paragraph that follows is kept with it, with any list that
--    continues the note (up to <!-- end of note -->, where that is given).
-- 3. Otherwise, an image alone in a paragraph becomes a figure captioned by its
--    alt text, and a bold "Table N. ..." paragraph just above a table becomes
--    the table's caption.
-- 4. A display equation numbered with \tag{n} (which pandoc's MathML writer
--    drops) becomes a centred equation with its number "(n)" at the right.

local base = os.getenv("REPO_BLOB")

function Link(el)
  local t = el.target
  if t:match("^%a[%w+.-]*:") or t:match("^#") then
    return nil
  end
  if t:match("^%.%./") then
    el.target = base .. t:sub(4)
  else
    el.target = base .. "report/" .. t
  end
  return el
end

local function is_label(inl, el_type, word)
  return #inl == 1 and inl[1].t == el_type
    and pandoc.utils.stringify(inl[1]):match("^" .. word .. " %d") ~= nil
end

local function is_number(b, word)
  return b and b.t == "Para" and #b.content == 1 and b.content[1].t == "Strong"
    and pandoc.utils.stringify(b.content[1]):match("^" .. word .. " %d+$") ~= nil
end

local function is_title(b)
  return b and b.t == "Para" and #b.content == 1 and b.content[1].t == "Emph"
end

local function is_image(b)
  return b and b.t == "Para" and #b.content == 1 and b.content[1].t == "Image"
end

local function is_note(b)
  return b and b.t == "Para" and #b.content >= 1 and b.content[1].t == "Emph"
    and pandoc.utils.stringify(b.content[1]) == "Note."
end

local function is_end_of_note(b)
  return b and b.t == "RawBlock" and b.text:match("^<!%-%- end of note %-%->") ~= nil
end

local function tagged_equation(b)
  if not (b and b.t == "Para" and #b.content == 1 and b.content[1].t == "Math"
      and b.content[1].mathtype == "DisplayMath") then return nil end
  local m = b.content[1]
  local tag = m.text:match("\\tag{([^}]*)}")
  if not tag then return nil end
  m.text = m.text:gsub("%s*\\tag{[^}]*}", "")
  return pandoc.Div({ pandoc.Para({ pandoc.Span({ m }, pandoc.Attr("", { "eq-body" })),
    pandoc.Span({ pandoc.Str("(" .. tag .. ")") }, pandoc.Attr("", { "eq-no" })) }) },
    pandoc.Attr("", { "equation" }))
end

local function apa_caption(num, title)
  return { long = { pandoc.Plain({ num.content[1], pandoc.LineBreak(), title.content[1] }) } }
end

function Blocks(blocks)
  local out = pandoc.Blocks({})
  local i = 1
  while i <= #blocks do
    local b, b2, b3 = blocks[i], blocks[i + 1], blocks[i + 2]
    local float = nil
    if is_number(b, "Table") and is_title(b2) and b3 and b3.t == "Table" then
      b3.caption = apa_caption(b, b2)
      float = b3
      i = i + 3
    elseif is_number(b, "Figure") and is_title(b2) and is_image(b3) then
      float = pandoc.Figure(pandoc.Plain({ b3.content[1] }), apa_caption(b, b2))
      i = i + 3
    elseif is_number(b, "Figure") and is_title(b2) and b3 and b3.t == "Figure" then
      -- pandoc 3 turns an image alone in a paragraph into a Figure already
      b3.caption = apa_caption(b, b2)
      float = b3
      i = i + 3
    end
    local eq = (not float) and tagged_equation(b) or nil
    if eq then
      out:insert(eq)
      i = i + 1
    elseif float then
      local inner = { float }
      if is_note(blocks[i]) then
        table.insert(inner, blocks[i])
        i = i + 1
        -- a list that continues the note stays with it; a note that runs on
        -- past its list ends at the comment <!-- end of note -->
        local stop = nil
        for k = i, math.min(i + 6, #blocks) do
          if is_end_of_note(blocks[k]) then stop = k; break end
        end
        if stop then
          for k = i, stop - 1 do table.insert(inner, blocks[k]) end
          i = stop + 1
        else
          while blocks[i] and blocks[i].t == "BulletList" do
            table.insert(inner, blocks[i])
            i = i + 1
          end
        end
      end
      out:insert(pandoc.Div(inner, pandoc.Attr("", { "float" })))
    elseif is_image(b) then
      local img = b.content[1]
      local cap = img.caption
      if b2 and b2.t == "Para" and is_label(b2.content, "Emph", "Figure") then
        cap = b2.content[1].content
        i = i + 1
      end
      out:insert(pandoc.Figure(pandoc.Plain({ img }), { long = { pandoc.Plain(cap) } }))
      i = i + 1
    elseif b.t == "Para" and is_label(b.content, "Strong", "Table")
        and b2 and b2.t == "Table" then
      b2.caption = { long = { pandoc.Plain(b.content[1].content) } }
      out:insert(b2)
      i = i + 2
    else
      out:insert(b)
      i = i + 1
    end
  end
  return out
end
