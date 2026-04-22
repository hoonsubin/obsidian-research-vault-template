--[[
wikilinks.lua — Pandoc Lua filter for Obsidian vault export
============================================================
Strips Obsidian [[wikilinks]] to plain text during pandoc conversion.
Pandoc [@citekey] citations are left completely untouched.

Handles three forms:
  [[target]]              → target (plain text, filename without extension)
  [[target|display text]] → display text
  [[target#heading]]      → target (heading anchor dropped)

Also handles Link elements that pandoc may generate from wikilinks when
processed with certain markdown extensions.

Run before --citeproc (ensured by placement in lua-filters list in defaults.yaml).
--]]


-- ── Helper: resolve the display text from a wikilink inner string ─────────────

local function resolve_wikilink(inner)
  -- Strip heading anchors: [[target#Heading]] → target
  local target = inner:match("^([^#|]+)") or inner
  target = target:match("^%s*(.-)%s*$")  -- trim whitespace

  -- Check for display text: [[target|display]]
  local display = inner:match("|(.+)$")
  if display then
    display = display:match("^%s*(.-)%s*$")
    if display ~= "" then
      return display
    end
  end

  -- No display text: use the target (strip path separators for cleanliness)
  -- e.g. [[002_Literature Notes/vaswani2017attention]] → vaswani2017attention
  local basename = target:match("([^/\\]+)$") or target
  return basename
end


-- ── Str filter: catches [[wikilinks]] that arrive as raw text strings ─────────
-- This is the common case in standard pandoc markdown parsing.

function Str(el)
  local text = el.text
  if not text:find("%[%[", 1, true) then
    return el  -- fast path: no wikilink brackets present
  end

  -- Replace all [[...]] occurrences with resolved display text
  local result = text:gsub("%[%[(.-)%]%]", resolve_wikilink)
  if result ~= text then
    return pandoc.Str(result)
  end
  return el
end


-- ── Link filter: catches wikilinks pandoc auto-converts to Link AST nodes ────
-- Pandoc may turn [[target]] into a Link element when using certain extensions.
-- We strip these back to their inline content (display text).

function Link(el)
  local url = el.target or ""

  -- Only strip internal links (no scheme = internal Obsidian link)
  -- Preserve external http/https/doi links unchanged.
  if url:find("^https?://") or url:find("^doi:") or url:find("^mailto:") then
    return el
  end

  -- Return the link's inline content (already the display text)
  -- If content is empty, fall back to the URL (filename) as plain text
  if #el.content == 0 then
    local display = resolve_wikilink(url)
    return pandoc.Str(display)
  end

  return el.content
end


-- ── RawInline filter: catches wikilinks in raw markdown pass-through blocks ──
-- Rare, but handles cases where pandoc wraps unparsed syntax as RawInline.

function RawInline(el)
  if el.format ~= "markdown" and el.format ~= "html" then
    return el
  end
  local result = el.text:gsub("%[%[(.-)%]%]", resolve_wikilink)
  if result ~= el.text then
    return pandoc.RawInline(el.format, result)
  end
  return el
end
