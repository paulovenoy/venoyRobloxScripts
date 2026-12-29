-- Venoy Hub | Tower of Hell
-- Creditos: @venoystudio e @paulovenoy
-- Referencia para localizar o final: retpirato/Roblox-Scripts, Tower Of Hell.lua
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local old = playerGui:FindFirstChild("VenoyTowerOfHell")
if old then old:Destroy() end

local function create(class, props, parent)
    local obj = Instance.new(class)
    for name, value in pairs(props) do obj[name] = value end
    obj.Parent = parent
    return obj
end
local function round(obj, radius)
    create("UICorner", {CornerRadius = UDim.new(0, radius or 9)}, obj)
end
local gui = create("ScreenGui", {Name = "VenoyTowerOfHell", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, playerGui)
local window = create("Frame", {Name = "Window", Size = UDim2.fromOffset(330, 440), Position = UDim2.new(.5, -165, .5, -220), BackgroundColor3 = Color3.fromRGB(11, 21, 40), BorderSizePixel = 0}, gui)
round(window, 14)
create("UIStroke", {Color = Color3.fromRGB(45, 140, 255), Thickness = 1.5}, window)
local header = create("Frame", {Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = Color3.fromRGB(17, 47, 89), BorderSizePixel = 0, Active = true}, window)
round(header, 14)
create("TextLabel", {Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -60, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "VENOY HUB  |  TOWER OF HELL", TextSize = 13, TextColor3 = Color3.fromRGB(240, 248, 255), TextXAlignment = Enum.TextXAlignment.Left}, header)
local minimize = create("TextButton", {Position = UDim2.new(1, -44, 0, 5), Size = UDim2.fromOffset(38, 38), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "—", TextSize = 23, TextColor3 = Color3.new(1, 1, 1)}, header)
local reopen = create("TextButton", {Size = UDim2.fromOffset(55, 55), Position = UDim2.new(0, 14, .5, -27), BackgroundColor3 = Color3.fromRGB(26, 108, 219), BorderSizePixel = 0, Font = Enum.Font.GothamBold, Text = "V", TextSize = 20, TextColor3 = Color3.new(1, 1, 1), Visible = false}, gui)
round(reopen, 28)
create("UIStroke", {Color = Color3.fromRGB(100, 180, 255), Thickness = 2}, reopen)
minimize.MouseButton1Click:Connect(function() window.Visible = false; reopen.Visible = true end)
reopen.MouseButton1Click:Connect(function() reopen.Visible = false; window.Visible = true end)
-- O logo usa capacidade opcional do executor; sem ela, mantem o V.
task.spawn(function()
    local assetFn = getcustomasset or getsynasset
    if type(assetFn) ~= "function" or type(writefile) ~= "function" then return end
    local ok, asset = pcall(function()
        local bytes = game:HttpGet("https://raw.githubusercontent.com/paulovenoy/venoyRobloxScripts/main/assets/venoy-logo.png")
        assert(type(bytes) == "string" and #bytes > 100, "Logo indisponivel")
        writefile("venoy-hub-logo.png", bytes)
        return assetFn("venoy-hub-logo.png")
    end)
    if ok and type(asset) == "string" and gui.Parent then
        reopen.Text = ""
        create("ImageLabel", {Size = UDim2.new(1, -12, 1, -12), Position = UDim2.fromOffset(6, 6), BackgroundTransparency = 1, Image = asset, ScaleType = Enum.ScaleType.Fit}, reopen)
    end
end)

local content = create("ScrollingFrame", {Position = UDim2.fromOffset(0, 53), Size = UDim2.new(1, 0, 1, -100), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = Color3.fromRGB(76, 161, 255), CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y}, window)
create("UIPadding", {PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 17)}, content)
create("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, content)
local order = 0
local function label(text)
    order += 1
    return create("TextLabel", {LayoutOrder = order, Size = UDim2.new(1, 0, 0, 23), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(151, 203, 255), TextXAlignment = Enum.TextXAlignment.Left}, content)
end
local function button(text)
    order += 1
    local b = create("TextButton", {LayoutOrder = order, Size = UDim2.new(1, 0, 0, 37), BackgroundColor3 = Color3.fromRGB(24, 80, 151), BorderSizePixel = 0, Text = text, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1)}, content)
    round(b, 8)
    return b
end
local function input(placeholder, default)
    order += 1
    local field = create("TextBox", {LayoutOrder = order, Size = UDim2.new(1, 0, 0, 37), BackgroundColor3 = Color3.fromRGB(21, 40, 66), BorderSizePixel = 0, Text = default, PlaceholderText = placeholder, ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = Color3.new(1, 1, 1)}, content)
    round(field, 8)
    return field
end
local status = create("TextLabel", {Position = UDim2.new(0, 12, 1, -43), Size = UDim2.new(1, -24, 0, 18), BackgroundTransparency = 1, Text = "Pronto para jogar", TextColor3 = Color3.fromRGB(171, 208, 247), Font = Enum.Font.Gotham, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd}, window)
create("TextLabel", {Position = UDim2.new(0, 12, 1, -24), Size = UDim2.new(1, -24, 0, 17), BackgroundTransparency = 1, Text = "@venoystudio  •  @paulovenoy", TextColor3 = Color3.fromRGB(116, 157, 205), Font = Enum.Font.Gotham, TextSize = 10}, window)
local function say(text) if status.Parent then status.Text = text end end

label("TORRE")
local tp = button("CHEGAR AO TOPO")
local auto = button("AUTO TOPO POR RODADA: DESLIGADO")
local save = button("SALVAR POSICAO")
local back = button("VOLTAR A POSICAO SALVA")
label("AJUDAR UM JOGADOR")
local selectPlayer = button("JOGADOR: SELECIONAR")
local gotoPlayer = button("IR ATE O JOGADOR")
local assistPlayer = button("CARONA: POSICIONAR ABAIXO")
label("MOVIMENTACAO")
local fly = button("FLY: DESLIGADO")
local flySpeedInput = input("Velocidade do Fly (10 a 100)", "55")
local ascend = button("SEGURAR PARA SUBIR")
local descend = button("SEGURAR PARA DESCER")
local jump = button("PULO INFINITO: DESLIGADO")
local speedInput = input("Velocidade (16 a 100)", "32")
local speedButton = button("APLICAR VELOCIDADE")
local resetSpeed = button("RESTAURAR VELOCIDADE")
local jumpPowerInput = input("Forca do pulo (20 a 150)", "70")
local applyJumpPower = button("APLICAR FORCA DO PULO")
local resetJumpPower = button("RESTAURAR FORCA DO PULO")
local clickTp = button("CTRL + CLIQUE PARA TELEPORTE: DESLIGADO")
label("VISUAL")
local bright = button("FULLBRIGHT: DESLIGADO")
local esp = button("DESTACAR JOGADORES: DESLIGADO")

local function character()
    local char = player.Character
    return char, char and char:FindFirstChildOfClass("Humanoid"), char and char:FindFirstChild("HumanoidRootPart")
end
-- Seleciona entre jogadores presentes, sem alterar o personagem deles.
local selectedPlayer
local selectionIndex = 0
selectPlayer.MouseButton1Click:Connect(function()
    local candidates = {}
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player then table.insert(candidates, other) end
    end
    table.sort(candidates, function(a, b) return a.Name:lower() < b.Name:lower() end)
    if #candidates == 0 then
        selectedPlayer = nil; selectPlayer.Text = "JOGADOR: NENHUM DISPONIVEL"; return
    end
    selectionIndex = selectionIndex % #candidates + 1
    selectedPlayer = candidates[selectionIndex]
    selectPlayer.Text = "JOGADOR: " .. selectedPlayer.Name
end)
local function selectedRoot()
    if not selectedPlayer or selectedPlayer.Parent ~= Players then
        say("Selecione um jogador presente"); return nil
    end
    local c = selectedPlayer.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then say("Personagem do jogador indisponivel") end
    return root
end
gotoPlayer.MouseButton1Click:Connect(function()
    local target = selectedRoot()
    local _, _, root = character()
    if target and root then root.CFrame = target.CFrame * CFrame.new(3, 0, 0); say("Voce foi ate " .. selectedPlayer.Name) end
end)
assistPlayer.MouseButton1Click:Connect(function()
    local target = selectedRoot()
    local _, _, root = character()
    if target and root then
        -- Apenas move o proprio personagem. O outro jogador decide se tenta subir.
        root.CFrame = target.CFrame * CFrame.new(0, -3, 0)
        say("Peca ao jogador para subir em voce; carona nao garantida")
    end
end)

local function finishPart()
    local tower = workspace:FindFirstChild("tower") or workspace:FindFirstChild("Tower")
    if not tower then return nil end
    local sections = tower:FindFirstChild("sections") or tower:FindFirstChild("Sections")
    local finish = sections and (sections:FindFirstChild("finish") or sections:FindFirstChild("Finish"))
    local part = finish and (finish:FindFirstChild("Finish") or finish:FindFirstChild("finish"))
    if part and part:IsA("BasePart") then return part end
    local finishes = tower:FindFirstChild("finishes") or tower:FindFirstChild("Finishes")
    part = finishes and (finishes:FindFirstChild("Finish") or finishes:FindFirstChild("finish"))
    if part and part:IsA("BasePart") then return part end
    return nil
end
local function teleportTop()
    local part = finishPart()
    local _, _, root = character()
    if not root then say("Personagem indisponivel"); return false end
    if not part then say("Final nao encontrado nesta torre"); return false end
    root.CFrame = part.CFrame + Vector3.new(0, 3, 0)
    say("Teleportado ao ponto final; confira a conclusao")
    return true
end
tp.MouseButton1Click:Connect(teleportTop)
local autoOn = false
local lastFinish
local alive = true
auto.MouseButton1Click:Connect(function()
    autoOn = not autoOn
    lastFinish = nil
    auto.Text = autoOn and "AUTO TOPO POR RODADA: LIGADO" or "AUTO TOPO POR RODADA: DESLIGADO"
end)
task.spawn(function()
    while alive do
        task.wait(1)
        if autoOn then
            local part = finishPart()
            if part and part ~= lastFinish and teleportTop() then lastFinish = part end
        end
    end
end)
local saved
save.MouseButton1Click:Connect(function()
    local _, _, root = character()
    if root then saved = root.CFrame; say("Posicao salva nesta sessao") else say("Personagem indisponivel") end
end)
back.MouseButton1Click:Connect(function()
    local _, _, root = character()
    if root and saved then root.CFrame = saved; say("Voltou a posicao salva") else say("Salve uma posicao primeiro") end
end)

local flying, infiniteJump, up, down = false, false, false, false
local flyVelocity, platformBefore, speedBefore
local flySpeed = 55
local jumpBefore, useJumpPowerBefore
local function stopFly()
    flying = false; up = false; down = false
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    local _, h = character()
    if h and platformBefore ~= nil then h.PlatformStand = platformBefore end
    platformBefore = nil
    if fly.Parent then fly.Text = "FLY: DESLIGADO" end
end
fly.MouseButton1Click:Connect(function()
    if flying then stopFly(); return end
    local _, h, root = character()
    if not h or not root then say("Personagem indisponivel"); return end
    platformBefore = h.PlatformStand
    h.PlatformStand = true
    flyVelocity = create("BodyVelocity", {Name = "VenoyFlyVelocity", MaxForce = Vector3.new(1e6, 1e6, 1e6), Velocity = Vector3.zero}, root)
    flying = true; fly.Text = "FLY: LIGADO"
    say("Use movimento e botoes subir/descer")
end)
local function hold(btn, isUp)
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then if isUp then up = true else down = true end end
    end)
    btn.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then if isUp then up = false else down = false end end
    end)
end
hold(ascend, true); hold(descend, false)
flySpeedInput.FocusLost:Connect(function()
    local n = tonumber(flySpeedInput.Text)
    if not n then flySpeedInput.Text = tostring(flySpeed); say("Digite uma velocidade de Fly valida"); return end
    flySpeed = math.clamp(n, 10, 100)
    flySpeedInput.Text = tostring(flySpeed)
end)
local flyConnection = RunService.Heartbeat:Connect(function()
    if not flying then return end
    local _, h, root = character()
    if not h or not root or not flyVelocity or flyVelocity.Parent ~= root then stopFly(); return end
    local vertical = ((up or UIS:IsKeyDown(Enum.KeyCode.Space)) and 1 or 0) - ((down or UIS:IsKeyDown(Enum.KeyCode.LeftControl)) and 1 or 0)
    flyVelocity.Velocity = h.MoveDirection * flySpeed + Vector3.new(0, vertical * flySpeed, 0)
end)
jump.MouseButton1Click:Connect(function()
    infiniteJump = not infiniteJump
    jump.Text = infiniteJump and "PULO INFINITO: LIGADO" or "PULO INFINITO: DESLIGADO"
end)
local jumpConnection = UIS.JumpRequest:Connect(function()
    if infiniteJump and not flying then
        local _, h = character()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
speedButton.MouseButton1Click:Connect(function()
    local _, h = character()
    if not h then say("Personagem indisponivel"); return end
    local n = tonumber(speedInput.Text)
    if not n then say("Digite uma velocidade entre 16 e 100"); return end
    n = math.clamp(n, 16, 100)
    if speedBefore == nil then speedBefore = h.WalkSpeed end
    h.WalkSpeed = n; speedInput.Text = tostring(n); say("Velocidade solicitada: " .. n)
end)
resetSpeed.MouseButton1Click:Connect(function()
    local _, h = character()
    if h and speedBefore ~= nil then h.WalkSpeed = speedBefore; speedBefore = nil; say("Velocidade restaurada") else say("Nenhuma velocidade salva") end
end)
applyJumpPower.MouseButton1Click:Connect(function()
    local _, h = character()
    local value = tonumber(jumpPowerInput.Text)
    if not h or not value then say("Personagem ou forca de pulo indisponivel"); return end
    if jumpBefore == nil then jumpBefore = h.JumpPower; useJumpPowerBefore = h.UseJumpPower end
    value = math.clamp(value, 20, 150)
    h.UseJumpPower = true; h.JumpPower = value; jumpPowerInput.Text = tostring(value)
    say("Forca do pulo solicitada: " .. value)
end)
local function restoreJump()
    local _, h = character()
    if h and jumpBefore ~= nil then h.JumpPower = jumpBefore; h.UseJumpPower = useJumpPowerBefore end
    jumpBefore, useJumpPowerBefore = nil, nil
end
resetJumpPower.MouseButton1Click:Connect(function() restoreJump(); say("Forca do pulo restaurada") end)
local clickTpOn = false
clickTp.MouseButton1Click:Connect(function()
    clickTpOn = not clickTpOn
    clickTp.Text = clickTpOn and "CTRL + CLIQUE PARA TELEPORTE: LIGADO" or "CTRL + CLIQUE PARA TELEPORTE: DESLIGADO"
end)
local clickConnection = UIS.InputBegan:Connect(function(i, processed)
    if processed or not clickTpOn or i.UserInputType ~= Enum.UserInputType.MouseButton1
        or not UIS:IsKeyDown(Enum.KeyCode.LeftControl) then return end
    local mouse = player:GetMouse()
    local _, _, root = character()
    if root and mouse.Target then root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)) end
end)
local espOn = false
local espFolder = create("Folder", {Name = "VenoyPlayerHighlights"}, gui)
local function updateEsp()
    espFolder:ClearAllChildren()
    if not espOn then return end
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.Character then
            create("Highlight", {Name = "PlayerHighlight", Adornee = other.Character,
                FillColor = Color3.fromRGB(55, 156, 255), FillTransparency = 0.65,
                OutlineColor = Color3.fromRGB(225, 245, 255), DepthMode = Enum.HighlightDepthMode.AlwaysOnTop}, espFolder)
        end
    end
end
esp.MouseButton1Click:Connect(function()
    espOn = not espOn
    esp.Text = espOn and "DESTACAR JOGADORES: LIGADO" or "DESTACAR JOGADORES: DESLIGADO"
    updateEsp()
end)
task.spawn(function()
    while gui.Parent do
        task.wait(3)
        if espOn then updateEsp() end
    end
end)
local brightOn, lightingBefore = false, nil
bright.MouseButton1Click:Connect(function()
    if not brightOn then
        lightingBefore = {Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd, GlobalShadows = Lighting.GlobalShadows}
        Lighting.Brightness = 2; Lighting.ClockTime = 14; Lighting.FogEnd = 100000; Lighting.GlobalShadows = false
        brightOn = true; bright.Text = "FULLBRIGHT: LIGADO"
    else
        for prop, value in pairs(lightingBefore or {}) do Lighting[prop] = value end
        lightingBefore = nil; brightOn = false; bright.Text = "FULLBRIGHT: DESLIGADO"
    end
end)

local dragging, dragInput, dragStart, startPosition
header.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = i.Position; startPosition = window.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
header.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then dragInput = i end end)
local dragConnection = UIS.InputChanged:Connect(function(i)
    if dragging and i == dragInput then
        local d = i.Position - dragStart
        window.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + d.X, startPosition.Y.Scale, startPosition.Y.Offset + d.Y)
    end
end)
local characterConnection = player.CharacterAdded:Connect(function()
    stopFly(); speedBefore = nil; jumpBefore = nil; useJumpPowerBefore = nil; lastFinish = nil
end)
gui.Destroying:Connect(function()
    alive = false; stopFly(); restoreJump()
    local _, h = character()
    if h and speedBefore ~= nil then h.WalkSpeed = speedBefore end
    if brightOn then for prop, value in pairs(lightingBefore or {}) do Lighting[prop] = value end end
    flyConnection:Disconnect(); jumpConnection:Disconnect(); dragConnection:Disconnect(); characterConnection:Disconnect(); clickConnection:Disconnect()
end)
