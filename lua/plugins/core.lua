local M = {}

local uv = vim.loop
local fn = vim.fn

local PACK_ROOT = fn.stdpath("data") .. "/site/pack/deps/start"

local function to_repo(src)
  if src:match("^https?://") then
    return src
  end
  return "https://github.com/" .. src
end

local function scandir(path)
  local handle = uv.fs_scandir(path)
  if not handle then
    return {}
  end

  local out = {}
  while true do
    local name, t = uv.fs_scandir_next(handle)
    if not name then
      break
    end
    if t == "directory" then
      out[#out + 1] = name
    end
  end

  return out
end

local function run_cmd(cmd, cwd)
  local full = cwd and ("cd " .. cwd .. " && " .. cmd) or cmd
  vim.notify("[plugins] " .. full)
  os.execute(full)
end

local function normalize(list)
  local out = {}

  for _, item in ipairs(list) do
    local p

    if type(item) == "string" then
      p = { src = to_repo(item) }
    elseif type(item) == "table" then
      p = vim.deepcopy(item)
      p.src = to_repo(p.src)
    else
      error("invalid plugin entry")
    end

    p.name = p.name or p.src:match(".+/(.+)$")
    out[#out + 1] = p
  end

  return out
end

local function cleanup(plugins)
  local keep = {}
  for _, p in ipairs(plugins) do
    keep[p.name] = true
  end

  for _, dir in ipairs(scandir(PACK_ROOT)) do
    if not keep[dir] then
      fn.delete(PACK_ROOT .. "/" .. dir, "rf")
    end
  end
end

local function run_build(p)
  if not p.build then
    return
  end

  local path = PACK_ROOT .. "/" .. p.name
  if fn.isdirectory(path) == 0 then
    return
  end

  if type(p.build) == "string" and p.build:sub(1, 1) == ":" then
    vim.cmd("packadd " .. p.name)
    vim.cmd(p.build:sub(2))
    return
  end

  run_cmd(p.build, path)
end

function M.setup(list, opts)
  opts = opts or {}

  local plugins = normalize(list)

  if opts.clean ~= false then
    cleanup(plugins)
  end

  vim.pack.add(plugins)

  for _, p in ipairs(plugins) do
    if p.run then
      vim.defer_fn(function()
        run_cmd(p.run)
      end, 10)
    end
    run_build(p)
  end

  return plugins
end

return M
