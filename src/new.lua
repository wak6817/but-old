local new = {}

new.BDIR = os.getenv("HOME") .. "/but/backups/"

-- Check if a file exists
function file_exists(path)
    local f = io.open(path, "r")
    if f then
        f:close()
        return true
    else
        return false
    end
end

function new.run()
    io.write("dir to backup: ")
    local dir = io.read()

    if not dir then return end

    local result = os.execute("test -d '" .. dir .. "'")

    if result ~= true and result ~= 0 then
        print("directory not found")
        return
    end

    local dirname = dir:match("([^/]+)/?$")
    local date = os.date("%Y-%m-%d_%H-%M-%S")
    local dest = new.BDIR .. dirname .. " " .. date .. ".zip"

    -- Check if the backup already exists and ask to overwrite it
    if file_exists(dest) then
        print("The backup already exists. Do you want to overwrite it? (y/n): ")
        local answer = io.read()
        if answer ~= "y" then return end
    end
    
    local status = os.execute("zip -r '" .. dest .. "' '" .. dir .. "'")


    if status == true or status == 0 then
        print("backup is in " .. dest)
    else
        print("err: backup failed")
    end
end

return new
