function onInit()
    print("Whitelist Plugin loaded successfully!")
    MP.RegisterEvent("onPlayerAuth", "onPlayerAuth")
end

function loadWhitelist()
    local file, err = io.open("Resources/Server/whitelist/whitelist.json", "r")
    
    if not file then
        print("Error: Could not read whitelist.json - " .. tostring(err))
        return nil
    end

    local content = file:read("*all")
    file:close()

    if not content or content == "" then
        print("Error: whitelist.json is empty")
        return nil
    end

    local decodedContent = Util.JsonDecode(content)
    if not decodedContent then
        print("Error: Could not decode whitelist.json")
        return nil
    end
    return decodedContent
end
function onPlayerAuth(player_name, role, isGuest, identifiers)
    print("Player authenticating: " .. tostring(player_name))
    local whitelist = loadWhitelist()
    if not whitelist then
        print("Warning: Whitelist not loaded, denying connection")
        return "Server configuration error"
    end
    local onList = false
    for _, allowedName in ipairs(whitelist) do
        if player_name == allowedName then
            onList = true
            break
        end
    end
    if not onList then
        print("Player " .. player_name .. " denied by whitelist")
        return "This server is private Chill vibes only ^.^"
    end
    print("Player " .. player_name .. " allowed by whitelist")
end