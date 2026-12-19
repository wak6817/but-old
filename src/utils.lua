
-- This file holds utility functions that are reused across the codebase.
-- Take note of all you see here and remember that Lua is an awful programming language.

local utils = {}

-- Check if a file exists
function utils.file_exists(path)
    local f = io.open(path, "r")
    if f then
        f:close()
        return true
    else 
        return false
    end
end

function filter(t, pred)
  local out = {}
  for _, v in ipairs(t) do
    if pred(v) then
      out[#out + 1] = v  -- keeps a gap-free sequence
    end
  end
  return out
end

-- Trim a string; remove leading and trailing whitespace.
function utils.trim(s)
    return s:match("^%s*(.-)%s*$")
end

-- Return true if the input is 'y' or '' (when the user hits enter), and false otherwise.
-- The idiomatic way for confirm prompts to work is to treat hitting enter as a yes, 
-- so this is better than just checking if the input is 'y'.
function utils.confirm(input)
    input = utils.trim(input) -- trim the input
    if input == 'y' or input == '' then
        return true
    else
        return false
    end
end

-- Return true if a directory exists
function utils.dir_exists(path)
    local result = os.execute("test -d '" .. path .. "'")
    return result == true or result == 0
end

-- Glob a directory; return all files within a directory
function utils.glob(dir)
    local files = {}
    local p = io.popen('ls -A "' .. dir .. '"')
    for f in p:lines() do
        files[#files + 1] = f
    end
    p:close()
    return files
end

-- Glob the backups dir — ~/but/backups/
function utils.glob_backups()
    local backups = utils.glob(os.getenv("HOME") .. "/but/backups/")
    -- Filter out .DS_Store, . and ..
    return filter(backups, function(b) return b ~= "." and b ~= ".." and b ~= ".DS_Store" end)
end

-- Check if a value x is in a table xs.
function utils.contains(xs, x)
    for _, v in ipairs(xs) do
        if v == x then return true end
    end
    return false
end

return utils
