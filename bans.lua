--// ========================================== \\--
--// KICK SE ID ESTIVER NA LISTA                  \\--
--// ========================================== \\--

local Players = game:GetService("Players")
local player = Players.LocalPlayer

--// ========================================== \\--
--// LISTA DE IDs BLOQUEADOS                      \\--
--// ========================================== \\--
local BLOCKED_IDS = {
    123456789,   -- exemplo
    987654321,   -- exemplo
    111111111,   -- exemplo
    -- adicione mais IDs aqui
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

É só fazer a Gui adicionar ou remover os Ids desse script que vou adicionar ao Github 