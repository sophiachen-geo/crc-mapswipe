-- Adds "Open in Colab", "Launch Binder" and "Download notebook" buttons under the
-- title of every page rendered from a .ipynb file. Links are built from the
-- notebook's path in the repo, so new notebooks get working buttons automatically.
-- Settings come from `run-buttons:` in _quarto.yml.

local function str(x)
  if x == nil then return nil end
  return pandoc.utils.stringify(x)
end

local function urlencode(s)
  return (s:gsub("[^%w%-%._~]", function(c)
    return string.format("%%%02X", string.byte(c))
  end))
end

local function button(href, icon, label, extra)
  return string.format(
    '<a class="run-btn" href="%s"%s><i class="bi bi-%s" aria-hidden="true"></i>%s</a>',
    href, extra or "", icon, label)
end

function Pandoc(doc)
  local input = quarto.doc.input_file
  if not input or not input:match("%.ipynb$") then return doc end

  local cfg = doc.meta["run-buttons"]
  if not cfg then return doc end
  local repo = str(cfg.repo)
  local branch = str(cfg.branch) or "main"
  if not repo then return doc end

  local root = quarto.project.directory
  local rel = input:gsub("\\", "/")
  if root then
    root = root:gsub("\\", "/")
    if rel:sub(1, #root) == root then rel = rel:sub(#root + 2) end
  end
  local file = rel:match("([^/]+)$")

  local colab = "https://colab.research.google.com/github/" .. repo .. "/blob/" .. branch .. "/" .. rel
  local binder = "https://mybinder.org/v2/gh/" .. repo .. "/" .. branch .. "?labpath=" .. urlencode(rel)

  local html = '<div class="run-buttons" role="group" aria-label="Run this notebook">'
    .. '<span class="run-label">Run this page:</span>'
    .. button(colab, "google", "Open in Colab", ' target="_blank" rel="noopener"')
    .. button(binder, "rocket-takeoff", "Launch Binder", ' target="_blank" rel="noopener"')
    .. button(file, "download", "Download notebook", ' download data-noresolveinput')
    .. '</div>'

  table.insert(doc.blocks, 1, pandoc.RawBlock("html", html))
  return doc
end
