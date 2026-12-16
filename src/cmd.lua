
local cmd   = {}
local utils = require "utils"
local new   = require "new"

function delete_backup()
    local backups = utils.glob_backups()
    if #backups == 0 then
        print("no backups found; there is nothing to delete.")
        return
    end
    
    print("backups:")
    for _, backup in ipairs(backups) do
        print(backup)
    end

    io.write("select a backup to delete: ")
    local backup_to_delete = io.read()

    if not utils.contains(backups, backup_to_delete) then
        print("err: backup not found")
        return
    end

    io.write("are you sure you want to delete " .. backup_to_delete .. "? (y/n): ")
    local confirmation = io.read()

    if not utils.confirm(confirmation) then return end

    local status = os.execute("rm -rf '" .. os.getenv("HOME") .. "/but/backups/" .. backup_to_delete .. "'")

    if status == true or status == 0 then
        print("Done! Deleted backup: " .. backup_to_delete)
    else
        print("err: failed to delete backup")
    end
end

function list_backups()
    local file_count = #utils.glob_backups()

    if file_count == 0 then
        print("no backups found")
        return
    end

    print("backups:")

    local backups = utils.glob_backups()
    for _, backup in ipairs(backups) do
        print(backup)
    end
end


function cmd.run(input)
    if input == "new" then
        new.run()
    elseif input == "del" then
        delete_backup()
    elseif input == "list" then
        list_backups()
    elseif input == "help" then
        -- Sorry for the weird indentation. If I had it normally indented, then it would be printed with like eight tabs to the left.
        print([[
Commands:
new  -> create a new backup
del  -> delete a backup
list -> list all backups
help -> you're here — print a help message
exit/quit -> exit the program
        ]])
    elseif input == "exit" or input == "quit" then
        print("exiting...")
        os.exit(0)
    else
        print("err: command not found. Type 'help' for a list of commands.")
    end
end

return cmd
