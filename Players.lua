local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")

local LocalPlayer = Players.LocalPlayer

local WEBHOOK_URL = "https://discord.com/api/webhooks/1576757476995371058/nfk8yG_Sh7-clvt8neHi0jgvISHBQX17Lct6B3MvpeGThcnsRZpXSZEgDv7BI-alp1lU"

--------------------------------------------------
-- ARQUIVO DE REGISTRO PERSISTENTE
--------------------------------------------------
local LOG_FILE = ".executed.json"

local sentPlayers = {}

local function loadSentPlayers()
    if isfile and isfile(LOG_FILE) then
        local ok, content = pcall(readfile, LOG_FILE)
        if ok and content and content ~= "" then
            local decoded, data = pcall(function()
                return HttpService:JSONDecode(content)
            end)
            if decoded and type(data) == "table" then
                sentPlayers = data
            end
        end
    end
end

local function saveSentPlayers()
    if writefile then
        local ok, json = pcall(function()
            return HttpService:JSONEncode(sentPlayers)
        end)
        if ok and json then
            pcall(writefile, LOG_FILE, json)
        end
    end
end

--------------------------------------------------
-- HTTP
--------------------------------------------------
local httpFn = nil

if typeof(request) == "function" then
    httpFn = request
elseif typeof(http_request) == "function" then
    httpFn = http_request
elseif typeof(syn) == "table" and typeof(syn.request) == "function" then
    httpFn = syn.request
elseif typeof(fluxus) == "table" and typeof(fluxus.request) == "function" then
    httpFn = fluxus.request
end

--------------------------------------------------
-- AVATAR
--------------------------------------------------
local function getAvatarUrl(userId)
    return "https://www.roblox.com/headshot-thumbnail/image?userId="
        .. userId .. "&width=420&height=420&format=png"
end

--------------------------------------------------
-- EMBED
--------------------------------------------------
local function buildPayload(player)
    local userId = player.UserId
    local avatar = getAvatarUrl(userId)

    local gameName = "Desconhecido"

    pcall(function()
        gameName = MarketplaceService:GetProductInfo(game.PlaceId).Name
    end)

    local embed = {
        title = "Novo executor detectado",
        color = 16711680,

        thumbnail = {
            url = avatar
        },

        image = {
            url = avatar
        },

        fields = {
            {
                name = "Nome",
                value = player.Name,
                inline = true
            },
            {
                name = "Display Name",
                value = player.DisplayName,
                inline = true
            },
            {
                name = "User ID",
                value = tostring(userId),
                inline = false
            },
            {
                name = "Perfil",
                value = "https://www.roblox.com/users/"
                    .. userId .. "/profile",
                inline = false
            },
            {
                name = "Jogo",
                value = string.format(
                    "%s (`%d`)",
                    gameName,
                    game.PlaceId
                ),
                inline = false
            }
        },

        timestamp = DateTime.now():ToIsoDate(),

        footer = {
            text = "Roblox Executor Logger"
        }
    }

return {
    username = "Players",
    avatar_url = "https://raw.githubusercontent.com/SpooferedGuy/UI-Library-Spoof/main/image.png",
    embeds = {embed}
}
end

--------------------------------------------------
-- ENVIO
--------------------------------------------------
local function send()
    if not httpFn then
        return false
    end

    if not WEBHOOK_URL
        or WEBHOOK_URL == ""
        or WEBHOOK_URL == "COLE_SUA_WEBHOOK_AQUI" then
        return false
    end

    local userId = LocalPlayer.UserId

    -- Chave como string pra manter compatibilidade com JSON
    if sentPlayers[tostring(userId)] then
        return false
    end

    local payload = buildPayload(LocalPlayer)

    local ok, json = pcall(function()
        return HttpService:JSONEncode(payload)
    end)

    if not ok then
        return false
    end

    local success, response = pcall(httpFn, {
        Url = WEBHOOK_URL,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = json
    })

    if not success then
        return false
    end

    if response and response.Success == false then
        return false
    end

    sentPlayers[tostring(userId)] = true
    saveSentPlayers()

    return true
end

--------------------------------------------------
-- EXECUÇÃO
--------------------------------------------------
task.spawn(function()
    loadSentPlayers()
    task.wait(5)
    send()
end)