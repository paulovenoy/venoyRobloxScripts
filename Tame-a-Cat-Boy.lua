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
    Name = "Janela", Size = UDim2.fromOffset(320, 405),
    Position = UDim2.new(0.5, -160, 0.5, -202),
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
    Size = UDim2.new(1, -65, 1, 0), Text = "VENOY HUB  |  TAME A CAT BOY  ·  v4",
    TextColor3 = Color3.fromRGB(240, 248, 255), TextSize = 12,
    Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local minimize = make("TextButton", {
    Size = UDim2.fromOffset(38, 34), Position = UDim2.new(1, -43, 0, 5),
    BackgroundTransparency = 1, Text = "—", TextColor3 = Color3.new(1, 1, 1),
    TextSize = 22, Font = Enum.Font.GothamBold,
}, header)

make("TextLabel", {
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
