
local cmd   = require "cmd"
local new   = require "new"
local utils = require "utils"

-- Check if the but backups directory — ~/but/backups — exists and ask the user to install it.
local function dir_check()
    if utils.dir_exists(new.BDIR) then return end

    while not utils.dir_exists(new.BDIR) do
        print("needed dir(s) not found: " .. new.BDIR)
        io.write("create it? (y/n): ")
        local input = string.lower(io.read())

        if utils.confirm(input) then
            os.execute("mkdir -p '" .. new.BDIR .. "'")

            -- There should probably be a check here but it's fine.
            print("created dir(s): " .. new.BDIR)
            break
        elseif input == 'n' then
            print("exiting...")
            os.exit(0)
        else
            print("err: write 'y' or 'n'")
        end
    end
end

print("but backup util (type 'help' for a list of commands)")
dir_check()

while true do
    io.write("> ")

    local raw = io.read()
    
    if not raw then
        print("exiting...")
        os.exit(0)
    end

    local input = string.lower(utils.trim(raw))
    
    cmd.run(input)
end
