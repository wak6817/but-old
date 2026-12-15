local cmd = require "cmd"
local new = require "new"

local function dir_exists(path)
    local result = os.execute("test -d '" .. path .. "'")
    return result == true or result == 0
end

local function dir_check()
    if not dir_exists(new.BDIR) then
        print("needed dir(s) not found: " .. new.BDIR)
        io.write("create it? (y/n): ")
        local c = string.lower(io.read())

        if c == 'y' then
            os.execute("mkdir -p '" .. new.BDIR .. "'")

            -- There should probably be a check here but it's fine.
            print("created dir(s): " .. new.BDIR)
        elseif c == 'n' then
            print("exiting...")
            os.exit(0)
        else
            print("err: write \'y\' or \'n\'")
            dir_check()
            return
        end
    end
end

print("but backup util")
dir_check()

io.write("> ")
local input = io.read()

cmd.run(input)
