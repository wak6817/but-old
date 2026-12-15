local cmd = {}

local function new_input()
    io.write("> ")
    local input = io.read()
    cmd.run(input)
end

function cmd.run(input)
    if input == "new" then
        require("new").run()
    elseif input == "del" then
        print("backups:")
        os.execute("ls -1 $HOME/but/backups/")
        io.write("backup to delete: ")
        new_input()
    elseif input == "list" then
        -- Thanks Lua. This is how we have to check the size of a directory.
        local handle = io.popen("ls -1 \"$HOME/but/backups/\" 2>/dev/null | wc -l")
        local file_count = tonumber(handle:read("*a")) or 0
        handle:close()

        if file_count == 0 then
            print("no backups found")
            new_input()
            return
        end

        print("backups:")
        os.execute(
            "for f in \"$HOME\"/but/backups/*; do [ -e \"$f\" ] && du -h -d 0 \"$f\" | awk -F '\\t' '{n=$2; sub(/^.*\\//, \"\", n); print $1, n}'; done")
        new_input()
    elseif input == "help" then
        -- Sorry for the weird indentation. If I had it normally indented, then it would be printed with like eight tabs to the left.
        print([[
Commands:
new  -> create a new backup
del  -> delete a backup
list -> list all backups
help -> you're here — print a help message
exit -> exit the program
        ]])
        new_input()
    elseif input == "exit" then
        print("exiting...")
        os.exit(0)
    else
        print("err: cmd not found. Type 'help' for a list of commands.")
        new_input()
    end
end

return cmd
