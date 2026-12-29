-- Venoy Roblox Scripts | Tame a Cat Boy
-- Creditos: @venoystudio e @paulovenoy

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local VIM = game:GetService("VirtualInputManager")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("VenoyAuto2x")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "VenoyAuto2x"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
end

local function make(class, properties, parent)
    local instance = Instance.new(class)
    for key, value in pairs(properties) do instance[key] = value end
    instance.Parent = parent
    return instance
end

local window = make("Frame", {
    Name = "Janela", Size = UDim2.fromOffset(370, 480),
    Position = UDim2.new(0.5, -185, 0.5, -240),
    BackgroundColor3 = Color3.fromRGB(12, 22, 42), BorderSizePixel = 0,
}, gui)
corner(window, 12)
make("UIStroke", {Color = Color3.fromRGB(39, 137, 255), Thickness = 1.5}, window)

local header = make("Frame", {
    Name = "Barra", Size = UDim2.new(1, 0, 0, 46),
    BackgroundColor3 = Color3.fromRGB(16, 45, 84), BorderSizePixel = 0,
    Active = true,
}, window)
corner(header, 12)

make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 0),
    Size = UDim2.new(1, -65, 1, 0), Text = "VENOY HUB  |  TAME A CAT BOY  ·  v6",
    TextColor3 = Color3.fromRGB(240, 248, 255), TextSize = 12,
    Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local minimize = make("TextButton", {
    Size = UDim2.fromOffset(38, 34), Position = UDim2.new(1, -43, 0, 5),
    BackgroundTransparency = 1, Text = "—", TextColor3 = Color3.new(1, 1, 1),
    TextSize = 22, Font = Enum.Font.GothamBold,
}, header)

local descricao = make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(15, 57),
    Size = UDim2.new(1, -30, 0, 22), Text = "Tame a Cat Boy  •  pontos 2x",
    TextColor3 = Color3.fromRGB(170, 200, 235), TextSize = 12,
    Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left,
}, window)

local toggle = make("TextButton", {
    Position = UDim2.fromOffset(15, 87), Size = UDim2.new(1, -30, 0, 42),
    BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14, Font = Enum.Font.GothamBold,
}, window)
corner(toggle, 8)

make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.new(0, 10, 1, -42),
    Size = UDim2.new(1, -20, 0, 30),
    Text = "Créditos: @venoystudio  •  @paulovenoy",
    TextColor3 = Color3.fromRGB(150, 186, 228), TextSize = 11,
    Font = Enum.Font.Gotham,
}, window)

local painelFarm = make("Frame", {
    Name = "PainelAutoFarm", Position = UDim2.fromOffset(15, 141),
    Size = UDim2.new(1, -30, 0, 120), BackgroundColor3 = Color3.fromRGB(17, 42, 75),
    BorderSizePixel = 0, ClipsDescendants = true,
}, window)
corner(painelFarm, 8)
local estadoFarm = make("TextLabel", {
    Size = UDim2.new(1, -20, 1, 0), Position = UDim2.fromOffset(10, 0),
    BackgroundTransparency = 1, Text = "Carregando Auto Farm original...",
    TextColor3 = Color3.fromRGB(170, 200, 235), TextSize = 12,
    Font = Enum.Font.Gotham,
}, painelFarm)

-- LocalPlotProps representa os objetos da area local do jogador.
local tpTreino = make("TextButton", {
    Position = UDim2.fromOffset(15, 270), Size = UDim2.new(1, -30, 0, 38),
    BackgroundColor3 = Color3.fromRGB(24, 82, 150), BorderSizePixel = 0,
    Text = "TELEPORTE: MALHACAO", TextColor3 = Color3.new(1, 1, 1),
    TextSize = 12, Font = Enum.Font.GothamBold,
}, window)
corner(tpTreino, 8)

tpTreino.MouseButton1Click:Connect(function()
    local localProps = workspace:FindFirstChild("LocalPlotProps")
    local trainingArea = localProps and localProps:FindFirstChild("TrainingArea")
    local trainingSpot = trainingArea and trainingArea:FindFirstChild("TrainingSpot")
    local character = Players.LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then
        tpTreino.Text = "PERSONAGEM INDISPONIVEL"
    elseif not trainingSpot or not trainingSpot:IsA("BasePart") then
        tpTreino.Text = "MALHACAO NAO ENCONTRADA"
    else
        root.CFrame = trainingSpot.CFrame * CFrame.new(0, 3, 5)
        tpTreino.Text = "TELEPORTADO!"
    end
    task.delay(2, function()
        if tpTreino.Parent then tpTreino.Text = "TELEPORTE: MALHACAO" end
    end)
end)

local tpLoja = make("TextButton", {
    Position = UDim2.fromOffset(15, 315), Size = UDim2.new(1, -30, 0, 38),
    BackgroundColor3 = Color3.fromRGB(24, 82, 150), BorderSizePixel = 0,
    Text = "TELEPORTE: LOJA", TextColor3 = Color3.new(1, 1, 1),
    TextSize = 12, Font = Enum.Font.GothamBold,
}, window)
corner(tpLoja, 8)

tpLoja.MouseButton1Click:Connect(function()
    local props = workspace:FindFirstChild("LocalPlotProps")
    local shop = props and props:FindFirstChild("FoodShop")
    local zone = shop and shop:FindFirstChild("ZonePad")
    local character = Players.LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then
        tpLoja.Text = "PERSONAGEM INDISPONIVEL"
    elseif not zone or not zone:IsA("BasePart") then
        tpLoja.Text = "LOJA NAO ENCONTRADA"
    else
        root.CFrame = zone.CFrame * CFrame.new(0, zone.Size.Y / 2 + 3, 0)
        tpLoja.Text = "TELEPORTADO!"
    end
    task.delay(2, function()
        if tpLoja.Parent then tpLoja.Text = "TELEPORTE: LOJA" end
    end)
end)

local reopen = make("TextButton", {
    Name = "Reabrir", Size = UDim2.fromOffset(56, 56),
    Position = UDim2.new(0, 15, 0.5, -21),
    BackgroundColor3 = Color3.fromRGB(24, 110, 220), BorderSizePixel = 0,
    Text = "V", TextColor3 = Color3.new(1, 1, 1),
    TextSize = 12, Font = Enum.Font.GothamBold, Visible = false,
}, gui)
corner(reopen, 28)
make("UIStroke", {Color = Color3.fromRGB(98, 178, 255), Thickness = 2}, reopen)

-- Alguns executores permitem registrar um PNG local como imagem Roblox.
-- Se nao permitirem, o botao continua utilizavel com a letra V.
task.spawn(function()
    local registerAsset = getcustomasset or getsynasset
    if type(registerAsset) ~= "function" or type(writefile) ~= "function" then return end
    local ok, asset = pcall(function()
        local url = "https://raw.githubusercontent.com/paulovenoy/venoyRobloxScripts/main/assets/venoy-logo.png"
        local data = game:HttpGet(url)
        assert(type(data) == "string" and #data > 100, "Imagem vazia")
        writefile("venoy-hub-logo.png", data)
        return registerAsset("venoy-hub-logo.png")
    end)
    if ok and type(asset) == "string" and gui.Parent then
        reopen.Text = ""
        make("ImageLabel", {
            Size = UDim2.new(1, -12, 1, -12), Position = UDim2.fromOffset(6, 6),
            BackgroundTransparency = 1, Image = asset, ScaleType = Enum.ScaleType.Fit,
        }, reopen)
    end
end)

minimize.MouseButton1Click:Connect(function()
    window.Visible = false
    reopen.Visible = true
end)
reopen.MouseButton1Click:Connect(function()
    reopen.Visible = false
    window.Visible = true
end)

local active = true
local running = true

-- Conteudo rolavel para manter todos os controles acessiveis em telas menores.
local conteudo = make("ScrollingFrame", {
    Name = "Conteudo", Position = UDim2.fromOffset(0, 87),
    Size = UDim2.new(1, 0, 1, -133), BackgroundTransparency = 1,
    BorderSizePixel = 0, ScrollBarThickness = 4,
    ScrollBarImageColor3 = Color3.fromRGB(71, 156, 255),
    CanvasSize = UDim2.fromOffset(0, 880),
}, window)
-- Navegacao entre secoes sem esconder os controles em telas menores.
local nav = make("Frame", {
    Position = UDim2.fromOffset(12, 52), Size = UDim2.new(1, -24, 0, 30),
    BackgroundColor3 = Color3.fromRGB(13, 35, 63), BorderSizePixel = 0,
}, window)
corner(nav, 8)
local abas = {
    {"INICIO", 0}, {"PLAYER", 303}, {"CODIGOS", 580}, {"SOCIAL", 775},
}
local navButtons = {}
for i, info in ipairs(abas) do
    local b = make("TextButton", {
        Position = UDim2.new((i - 1) / #abas, 2, 0, 2),
        Size = UDim2.new(1 / #abas, -4, 1, -4), BorderSizePixel = 0,
        BackgroundColor3 = i == 1 and Color3.fromRGB(31, 110, 211) or Color3.fromRGB(13, 35, 63),
        Text = info[1], TextColor3 = Color3.fromRGB(228, 242, 255),
        Font = Enum.Font.GothamBold, TextSize = 10,
    }, nav)
    corner(b, 6)
    table.insert(navButtons, b)
    b.MouseButton1Click:Connect(function()
        local maxY = math.max(0, conteudo.AbsoluteCanvasSize.Y - conteudo.AbsoluteSize.Y)
        conteudo.CanvasPosition = Vector2.new(0, math.min(info[2], maxY))
        for j, button in ipairs(navButtons) do
            button.BackgroundColor3 = j == i and Color3.fromRGB(31, 110, 211) or Color3.fromRGB(13, 35, 63)
        end
    end)
end

-- Tons Venoy e bordas discretas no cabecalho e nos controles principais.
make("UIGradient", {Color = ColorSequence.new(Color3.fromRGB(18, 65, 122), Color3.fromRGB(20, 42, 78)), Rotation = 0}, header)
for _, b in ipairs({toggle, tpTreino, tpLoja}) do
    make("UIStroke", {Color = Color3.fromRGB(49, 131, 222), Transparency = 0.5, Thickness = 1}, b)
end
make("UIStroke", {Color = Color3.fromRGB(49, 131, 222), Transparency = 0.6, Thickness = 1}, painelFarm)

descricao.Parent = conteudo
descricao.Position = UDim2.fromOffset(15, 4)
toggle.Parent = conteudo
toggle.Position = UDim2.fromOffset(15, 32)
painelFarm.Parent = conteudo
painelFarm.Position = UDim2.fromOffset(15, 84)
tpTreino.Parent = conteudo
tpTreino.Position = UDim2.fromOffset(15, 213)
tpLoja.Parent = conteudo
tpLoja.Position = UDim2.fromOffset(15, 258)

local function secao(texto, y)
    return make("TextLabel", {
        Position = UDim2.fromOffset(15, y), Size = UDim2.new(1, -30, 0, 24),
        BackgroundTransparency = 1, Text = texto, TextSize = 12,
        Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(149, 202, 255),
    }, conteudo)
end
local function controle(texto, y)
    local b = make("TextButton", {
        Position = UDim2.fromOffset(15, y), Size = UDim2.new(1, -30, 0, 36),
        BackgroundColor3 = Color3.fromRGB(24, 82, 150), BorderSizePixel = 0,
        Text = texto, TextColor3 = Color3.new(1, 1, 1),
        TextSize = 12, Font = Enum.Font.GothamBold,
    }, conteudo)
    corner(b, 8)
    return b
end

secao("MOVIMENTACAO E VISUAL", 303)
local flyBtn = controle("FLY: DESLIGADO", 330)
local subir = controle("SEGURE PARA SUBIR", 371)
local descer = controle("SEGURE PARA DESCER", 412)
local speedBtn = controle("SPEED: DESLIGADO (32)", 453)
local invisBtn = controle("INVISIVEL LOCAL: DESLIGADO", 494)
local giantBtn = controle("GIGANTE LOCAL: DESLIGADO", 535)
secao("CODIGOS PARA TESTAR", 580)
local code1 = controle("COPIAR C4TB0Y", 607)
local code2 = controle("COPIAR POWER2XD", 648)
make("TextLabel", {
    Position = UDim2.fromOffset(15, 690), Size = UDim2.new(1, -30, 0, 70),
    BackgroundTransparency = 1, TextWrapped = true, TextSize = 11,
    Text = "Codigos sem confirmacao. Resgate no menu do jogo. Invisibilidade e tamanho sao locais e podem nao aparecer para outros jogadores.",
    TextColor3 = Color3.fromRGB(170, 200, 235), Font = Enum.Font.Gotham,
}, conteudo)
secao("SOCIAL - ACOES VISIVEIS SE O JOGO PERMITIR", 775)
local waveBtn = controle("EMOTE: ACENAR", 804)
local danceBtn = controle("EMOTE: DANCAR", 845)
local jumpBtn = controle("PULO INFINITO: DESLIGADO", 886)
local chatField = make("TextBox", {
    Position = UDim2.fromOffset(15, 930), Size = UDim2.new(1, -30, 0, 40),
    BackgroundColor3 = Color3.fromRGB(18, 43, 73), BorderSizePixel = 0,
    Text = "", PlaceholderText = "Digite sua mensagem para o chat", ClearTextOnFocus = false,
    TextColor3 = Color3.fromRGB(240, 248, 255), PlaceholderColor3 = Color3.fromRGB(146, 175, 205),
    TextSize = 12, Font = Enum.Font.Gotham,
}, conteudo)
corner(chatField, 8)
local sendBtn = controle("ENVIAR MENSAGEM AO CHAT", 975)
local socialStatus = make("TextLabel", {
    Position = UDim2.fromOffset(15, 1016), Size = UDim2.new(1, -30, 0, 45),
    BackgroundTransparency = 1, TextWrapped = true, TextSize = 10,
    Text = "Emotes e movimento dependem das regras do servidor. Chat envia somente ao clicar.",
    TextColor3 = Color3.fromRGB(166, 197, 228), Font = Enum.Font.Gotham,
}, conteudo)
conteudo.CanvasSize = UDim2.fromOffset(0, 1070)

local infJump = false
jumpBtn.MouseButton1Click:Connect(function()
    infJump = not infJump
    jumpBtn.Text = infJump and "PULO INFINITO: LIGADO" or "PULO INFINITO: DESLIGADO"
end)
local jumpListener = UIS.JumpRequest:Connect(function()
    if not infJump then return end
    local char = Players.LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
end)
gui.Destroying:Connect(function() jumpListener:Disconnect() end)

local function playEmote(name)
    local char = Players.LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not humanoid then socialStatus.Text = "Personagem indisponivel."; return end
    local ok, result = pcall(function() return humanoid:PlayEmote(name) end)
    socialStatus.Text = ok and result and ("Emote solicitado: " .. name) or "Emote indisponivel neste personagem ou jogo."
end
waveBtn.MouseButton1Click:Connect(function() playEmote("wave") end)
danceBtn.MouseButton1Click:Connect(function() playEmote("dance") end)
sendBtn.MouseButton1Click:Connect(function()
    local message = chatField.Text:match("^%s*(.-)%s*$")
    if message == "" then socialStatus.Text = "Digite uma mensagem primeiro."; return end
    sendBtn.Active = false
    local ok, err = pcall(function()
        local chat = game:GetService("TextChatService")
        local channels = chat:FindFirstChild("TextChannels")
        local channel = channels and channels:FindFirstChild("RBXGeneral")
        assert(channel and channel:IsA("TextChannel"), "Chat geral indisponivel")
        channel:SendAsync(message)
    end)
    sendBtn.Active = true
    if ok then
        chatField.Text = ""
        socialStatus.Text = "Mensagem enviada ao canal geral."
    else
        socialStatus.Text = "Nao foi possivel enviar pelo chat geral."
        warn("[Venoy Hub] Chat:", err)
    end
end)

local function copiarCodigo(botao, codigo)
    local ok = type(setclipboard) == "function" and pcall(setclipboard, codigo)
    botao.Text = ok and ("COPIADO: " .. codigo) or ("CODIGO: " .. codigo)
    task.delay(2, function()
        if botao.Parent then botao.Text = "COPIAR " .. codigo end
    end)
end
code1.MouseButton1Click:Connect(function() copiarCodigo(code1, "C4TB0Y") end)
code2.MouseButton1Click:Connect(function() copiarCodigo(code2, "POWER2XD") end)

local player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local flying, speedy, invisible, giant = false, false, false, false
local verticalUp, verticalDown = false, false
local previousSpeed, previousPlatform, scaleSnapshot, transparencySnapshot
local flyVelocity

local function current()
    local char = player.Character
    return char, char and char:FindFirstChildOfClass("Humanoid"), char and char:FindFirstChild("HumanoidRootPart")
end
local function stopFly()
    flying = false
    verticalUp, verticalDown = false, false
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    local _, humanoid = current()
    if humanoid and previousPlatform ~= nil then humanoid.PlatformStand = previousPlatform end
    previousPlatform = nil
    if flyBtn.Parent then flyBtn.Text = "FLY: DESLIGADO" end
end
flyBtn.MouseButton1Click:Connect(function()
    if flying then stopFly(); return end
    local _, humanoid, root = current()
    if not humanoid or not root then flyBtn.Text = "PERSONAGEM INDISPONIVEL"; return end
    previousPlatform = humanoid.PlatformStand
    humanoid.PlatformStand = true
    flyVelocity = Instance.new("BodyVelocity")
    flyVelocity.Name = "VenoyFlyVelocity"
    flyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    flyVelocity.Velocity = Vector3.zero
    flyVelocity.Parent = root
    flying = true
    flyBtn.Text = "FLY: LIGADO"
end)
local function segurar(botao, isUp)
    botao.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if isUp then verticalUp = true else verticalDown = true end
        end
    end)
    botao.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if isUp then verticalUp = false else verticalDown = false end
        end
    end)
end
segurar(subir, true)
segurar(descer, false)
local flyConnection = RunService.Heartbeat:Connect(function()
    if not flying then return end
    local _, humanoid, root = current()
    if not humanoid or not root or not flyVelocity or flyVelocity.Parent ~= root then stopFly(); return end
    local up = verticalUp or UIS:IsKeyDown(Enum.KeyCode.Space)
    local down = verticalDown or UIS:IsKeyDown(Enum.KeyCode.LeftControl)
    local y = (up and 1 or 0) - (down and 1 or 0)
    flyVelocity.Velocity = humanoid.MoveDirection * 55 + Vector3.new(0, y * 45, 0)
end)
speedBtn.MouseButton1Click:Connect(function()
    local _, humanoid = current()
    if not humanoid then return end
    if speedy then
        if previousSpeed ~= nil then humanoid.WalkSpeed = previousSpeed end
        speedy = false; previousSpeed = nil
        speedBtn.Text = "SPEED: DESLIGADO (32)"
    else
        previousSpeed = humanoid.WalkSpeed
        humanoid.WalkSpeed = 32
        speedy = true; speedBtn.Text = "SPEED: LIGADO (32)"
    end
end)
invisBtn.MouseButton1Click:Connect(function()
    local char = current()
    if not char then return end
    if invisible then
        for obj, value in pairs(transparencySnapshot or {}) do
            if obj.Parent then pcall(function() obj.LocalTransparencyModifier = value end) end
        end
        transparencySnapshot = nil; invisible = false
        invisBtn.Text = "INVISIVEL LOCAL: DESLIGADO"
    else
        transparencySnapshot = {}
        for _, obj in ipairs(char:GetDescendants()) do
            if obj:IsA("BasePart") then
                transparencySnapshot[obj] = obj.LocalTransparencyModifier
                obj.LocalTransparencyModifier = 1
            end
        end
        invisible = true; invisBtn.Text = "INVISIVEL LOCAL: LIGADO"
    end
end)
giantBtn.MouseButton1Click:Connect(function()
    local _, humanoid = current()
    if not humanoid then return end
    if giant then
        for obj, value in pairs(scaleSnapshot or {}) do
            if obj.Parent then pcall(function() obj.Value = value end) end
        end
        scaleSnapshot = nil; giant = false
        giantBtn.Text = "GIGANTE LOCAL: DESLIGADO"
    else
        local snapshot = {}
        for _, name in ipairs({"BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale"}) do
            local value = humanoid:FindFirstChild(name)
            if value and value:IsA("NumberValue") then snapshot[value] = value.Value end
        end
        if not next(snapshot) then giantBtn.Text = "GIGANTE INDISPONIVEL NESTE AVATAR"; return end
        scaleSnapshot = snapshot
        for obj, value in pairs(snapshot) do obj.Value = value * 2 end
        giant = true; giantBtn.Text = "GIGANTE LOCAL: LIGADO"
    end
end)
local characterConnection = player.CharacterAdded:Connect(function()
    stopFly()
    speedy, invisible, giant = false, false, false
    previousSpeed, scaleSnapshot, transparencySnapshot = nil, nil, nil
    if gui.Parent then
        speedBtn.Text = "SPEED: DESLIGADO (32)"
        invisBtn.Text = "INVISIVEL LOCAL: DESLIGADO"
        giantBtn.Text = "GIGANTE LOCAL: DESLIGADO"
    end
end)
gui.Destroying:Connect(function()
    stopFly()
    local _, humanoid = current()
    if speedy and humanoid and previousSpeed ~= nil then humanoid.WalkSpeed = previousSpeed end
    for obj, value in pairs(transparencySnapshot or {}) do
        if obj.Parent then pcall(function() obj.LocalTransparencyModifier = value end) end
    end
    for obj, value in pairs(scaleSnapshot or {}) do
        if obj.Parent then pcall(function() obj.Value = value end) end
    end
    flyConnection:Disconnect()
    characterConnection:Disconnect()
end)
local function refresh()
    toggle.Text = active and "AUTO 2X: LIGADO" or "AUTO 2X: DESLIGADO"
    toggle.BackgroundColor3 = active and Color3.fromRGB(25, 115, 230) or Color3.fromRGB(57, 72, 93)
end
refresh()
toggle.MouseButton1Click:Connect(function() active = not active; refresh() end)

-- Arraste a janela pela barra superior com mouse ou toque.
local dragging, dragInput, dragStart, startPosition
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = window.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
local dragConnection = UIS.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        window.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
    end
end)
gui.Destroying:Connect(function() running = false; dragConnection:Disconnect() end)

local function visible(object)
    local current = object
    while current and current ~= playerGui do
        if current:IsA("GuiObject") and not current.Visible then return false end
        if current:IsA("ScreenGui") and not current.Enabled then return false end
        current = current.Parent
    end
    return current == playerGui
end

-- Incorpora a janela original sem recriar o botao nem suas conexoes.
local originalIntegrado = false
local originalEncontrado = false
local function integrarJanelaOriginal()
    local ok, coreGui = pcall(game.GetService, game, "CoreGui")
    if not ok then
        estadoFarm.Text = "Auto Farm: CoreGui indisponivel"
        return
    end
    while running do
        local success, err = pcall(function()
            for _, item in ipairs(coreGui:GetDescendants()) do
                local titulo = item:IsA("TextLabel") and item.Text:lower() or ""
                if titulo:find("2cep | tacb", 1, true)
                    or titulo:find("venoy hub | tame a cat boy", 1, true) then
                    local base = item.Parent and item.Parent.Parent
                    if base and base:IsA("GuiObject") then
                        originalEncontrado = true
                        item.Text = "AUTO FARM"
                        item.TextColor3 = Color3.fromRGB(235, 246, 255)
                        item.Font = Enum.Font.GothamBold
                        for _, elemento in ipairs(base:GetDescendants()) do
                            if elemento:IsA("TextButton") then
                                elemento.BackgroundColor3 = Color3.fromRGB(27, 96, 181)
                                elemento.TextColor3 = Color3.fromRGB(255, 255, 255)
                                elemento.Font = Enum.Font.GothamBold
                            elseif elemento:IsA("TextLabel") then
                                elemento.TextColor3 = Color3.fromRGB(232, 243, 255)
                            elseif elemento:IsA("Frame") or elemento:IsA("ScrollingFrame") then
                                elemento.BackgroundColor3 = Color3.fromRGB(17, 42, 75)
                            end
                        end
                        base.BackgroundColor3 = Color3.fromRGB(17, 42, 75)
                        base.AnchorPoint = Vector2.new(0, 0)
                        base.Position = UDim2.fromOffset(0, 0)
                        base.Size = UDim2.fromScale(1, 1)
                        base.Parent = painelFarm
                        estadoFarm.Visible = false
                        originalIntegrado = true
                        return
                    end
                end
            end
        end)
        if not success then
            estadoFarm.Text = "Auto Farm: falha ao integrar; veja o console"
            warn("[Venoy Hub] Falha ao integrar o Auto Farm:", err)
            return
        end
        task.wait(1)
    end
end

task.spawn(integrarJanelaOriginal)

-- Carrega o script externo original; seu codigo e ofuscado.
task.spawn(function()
    -- Primeiro aproveita uma janela original ja aberta na sessao.
    task.wait(2)
    if not running or originalIntegrado or originalEncontrado then return end
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/2cep/rndm-shit/refs/heads/main/TameACatBoy.txt"))()
    end)
    if not ok then
        warn("[Venoy Hub] Erro no script original:", err)
        if estadoFarm.Parent then estadoFarm.Text = "Erro ao carregar Auto Farm original" end
    end
end)

task.spawn(function()
    local starterGui = game:GetService("StarterGui")
    for _ = 1, 10 do
        if not running then return end
        local ok = pcall(function()
            starterGui:SetCore("SendNotification", {
                Title = "Venoy Hub",
                Text = "Agradecemos por usar nosso script! @venoystudio | @paulovenoy",
                Duration = 8,
            })
        end)
        if ok then return end
        task.wait(1)
    end
end)

task.spawn(function()
    while running do
        task.wait(0.2)
        if active then
            local training = playerGui:FindFirstChild("TrainingSequence")
            local layer = training and training:FindFirstChild("TapBonusLayer")
            local point = layer and layer:FindFirstChild("TapBonus")
            if point and point:IsA("GuiButton") and visible(point) then
                local pos, size = point.AbsolutePosition, point.AbsoluteSize
                if size.X > 0 and size.Y > 0 then
                    local x, y = pos.X + size.X / 2, pos.Y + size.Y / 2
                    local screen = point:FindFirstAncestorOfClass("ScreenGui")
                    if screen and not screen.IgnoreGuiInset then
                        local inset = GuiService:GetGuiInset()
                        x, y = x + inset.X, y + inset.Y
                    end
                    local ok, err = pcall(function()
                        VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
                        VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
                    end)
                    if not ok then
                        warn("[Venoy Hub] Erro ao clicar:", err)
                        active = false
                        if gui.Parent then refresh() end
                    end
                end
            end
        end
    end
end)
