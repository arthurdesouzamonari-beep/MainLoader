--// ========================================== \\--
--// KICK SE ID ESTIVER NA LISTA                  \\--
--// ========================================== \\--

local Players = game:GetService("Players")
local player = Players.LocalPlayer

--// ========================================== \\--
--// LISTA DE IDs BLOQUEADOS                      \\--
--// ========================================== \\--
local BLOCKED_IDS = {
    111111111,
    123456789,
    987654321,
    12039180380,
}

--// ========================================== \\--
--// VERIFICAÇÃO                                  \\--
--// ========================================== \\--
local userId = player.UserId

for _, blockedId in ipairs(BLOCKED_IDS) do
    if userId == blockedId then
        -- Tenta kickar via servidor (funciona em executores)
        player:Kick("youre banned")
        return
    end
end