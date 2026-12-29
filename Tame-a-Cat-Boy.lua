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
    Size = UDim2.new(1, -65, 1, 0), Text = "VENOY HUB  |  TAME A CAT BOY  ·  v10",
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
-- Toque abre; arrastar move o icone sem abrir o painel.
local iconDragging, iconMoved, iconStart, iconPosition = false, false, nil, nil
local iconMoveInput
reopen.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    iconDragging = true; iconMoved = false
    iconStart = input.Position; iconPosition = reopen.Position
    input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
            iconDragging = false
            task.delay(0.25, function() iconMoved = false end)
        end
    end)
end)
reopen.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then iconMoveInput = input end
end)
local iconConnection = UIS.InputChanged:Connect(function(input)
    if not iconDragging or input ~= iconMoveInput then return end
    local delta = input.Position - iconStart
    if delta.Magnitude > 5 then iconMoved = true end
    if iconMoved then
        reopen.Position = UDim2.new(iconPosition.X.Scale, iconPosition.X.Offset + delta.X,
            iconPosition.Y.Scale, iconPosition.Y.Offset + delta.Y)
    end
end)
gui.Destroying:Connect(function() iconConnection:Disconnect() end)
reopen.MouseButton1Click:Connect(function()
    if iconMoved then return end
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
    {"INICIO", 0}, {"PLAYER", 345}, {"CODIGOS", 585}, {"DECOR", 755},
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

local sellBtn = controle("VENDER TODOS OS CATBOYS", 303)
local sellPending, sellBusy = false, false
sellBtn.MouseButton1Click:Connect(function()
    if sellBusy then return end
    if not sellPending then
        sellPending = true
        sellBtn.Text = "CONFIRMAR VENDA DE TODOS?"
        task.delay(5, function()
            if sellPending then
                sellPending = false
                if sellBtn.Parent then sellBtn.Text = "VENDER TODOS OS CATBOYS" end
            end
        end)
        return
    end
    sellPending = false; sellBusy = true
    sellBtn.Text = "ENVIANDO PEDIDO..."
    local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("Plot_SellAll")
    if not remote or not remote:IsA("RemoteFunction") then
        sellBtn.Text = "VENDA INDISPONIVEL"
    else
        local ok, result = pcall(function() return remote:InvokeServer() end)
        if not ok or result == false then
            sellBtn.Text = "VENDA NAO CONFIRMADA"
            if not ok then warn("[Venoy Hub] Falha ao solicitar venda:", result) end
        else
            -- O formato de resposta ainda nao foi verificado no jogo.
            sellBtn.Text = "PEDIDO ENVIADO - CONFIRA NO JOGO"
        end
    end
    sellBusy = false
    task.delay(3, function()
        if sellBtn.Parent and not sellPending and not sellBusy then sellBtn.Text = "VENDER TODOS OS CATBOYS" end
    end)
end)

secao("MOVIMENTACAO", 345)
local flyBtn = controle("FLY: DESLIGADO", 372)
local subir = controle("SEGURE PARA SUBIR", 413)
local descer = controle("SEGURE PARA DESCER", 454)
local speedBtn = controle("SPEED: DESLIGADO (32)", 495)
local jumpBtn = controle("PULO INFINITO: DESLIGADO", 536)
secao("CODIGOS PARA TESTAR", 585)
local code1 = controle("COPIAR C4TB0Y", 612)
local code2 = controle("COPIAR POWER2XD", 653)
make("TextLabel", {
    Position = UDim2.fromOffset(15, 695), Size = UDim2.new(1, -30, 0, 50),
    BackgroundTransparency = 1, TextWrapped = true, TextSize = 11,
    Text = "Codigos sem confirmacao. O funcionamento dos controles depende do servidor.",
    TextColor3 = Color3.fromRGB(170, 200, 235), Font = Enum.Font.Gotham,
}, conteudo)
conteudo.CanvasSize = UDim2.fromOffset(0, 755)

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

-- Atalhos para itens possuidos: apenas iniciam o modo de construcao.
-- O jogador continua escolhendo e confirmando a posicao de cada movel.
secao("DECORACAO - SELECIONE O MOVEL", 755)
local decorMelhor = controle("PREPARAR MELHOR MOVEL QUE POSSUO", 782)
local decorComprar = controle("COMPRAR MELHOR QUE CAIBA NO SALDO", 823)
local decorPlantador = controle("PREPARAR PLANTADOR (+7,8%)", 864)
local decorSakura = controle("PREPARAR SAKURA (+7%)", 905)
local decorInfo = make("TextLabel", {
    Position = UDim2.fromOffset(15, 948), Size = UDim2.new(1, -30, 0, 65),
    BackgroundTransparency = 1, TextWrapped = true, TextSize = 11,
    Text = "Abra DECORAR > MOVEIS primeiro. O atalho prepara o item; escolha e confirme a posicao no jogo.",
    TextColor3 = Color3.fromRGB(170, 200, 235), Font = Enum.Font.Gotham,
}, conteudo)
conteudo.CanvasSize = UDim2.fromOffset(0, 1025)

local function visivelNaTela(objeto)
    local atual = objeto
    while atual and atual ~= playerGui do
        if atual:IsA("GuiObject") and not atual.Visible then return false end
        if atual:IsA("ScreenGui") and not atual.Enabled then return false end
        atual = atual.Parent
    end
    return atual == playerGui
end

local function prepararDecoracao(nomeInterno, acao)
    acao = acao or "Place"
    local decor = playerGui:FindFirstChild("Decor")
    local menu = decor and decor:FindFirstChild("Menu")
    local body = menu and menu:FindFirstChild("Body")
    local lista = body and body:FindFirstChild("List")
    local item = lista and lista:FindFirstChild(nomeInterno)
    local inner = item and item:FindFirstChild("Inner")
    local place = inner and inner:FindFirstChild(acao)
    if not lista or not item or not place or not place:IsA("GuiButton") then
        decorInfo.Text = "Item nao encontrado. Abra DECORAR > MOVEIS e tente novamente."
        return
    end
    if not visivelNaTela(place) then
        decorInfo.Text = "Botao indisponivel. Confira se voce possui o item e abriu a aba MOVEIS."
        return
    end
    if lista:IsA("ScrollingFrame") then
        local y = item.AbsolutePosition.Y - lista.AbsolutePosition.Y + lista.CanvasPosition.Y
        local maxY = math.max(0, lista.AbsoluteCanvasSize.Y - lista.AbsoluteWindowSize.Y)
        lista.CanvasPosition = Vector2.new(lista.CanvasPosition.X, math.clamp(y, 0, maxY))
        task.wait(0.15)
    end
    if not visivelNaTela(place) or place.AbsoluteSize.X <= 0 or place.AbsoluteSize.Y <= 0 then
        decorInfo.Text = "O botao nao ficou visivel. Role ate o item e tente de novo."
        return
    end
    local pos, size = place.AbsolutePosition, place.AbsoluteSize
    local x, y = pos.X + size.X / 2, pos.Y + size.Y / 2
    if lista:IsA("ScrollingFrame") then
        local origin, bounds = lista.AbsolutePosition, lista.AbsoluteWindowSize
        if x < origin.X or x > origin.X + bounds.X or y < origin.Y or y > origin.Y + bounds.Y then
            decorInfo.Text = "Botao fora da area visivel; role ate o item e tente novamente."
            return
        end
    end
    local tela = place:FindFirstAncestorOfClass("ScreenGui")
    if tela and not tela.IgnoreGuiInset then
        local inset = GuiService:GetGuiInset()
        x, y = x + inset.X, y + inset.Y
    end
    -- Evita que o proprio painel fique sobre o botao durante o clique.
    local wasVisible = window.Visible
    window.Visible = false
    task.wait()
    local ok, err = pcall(function()
        VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
        VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
    end)
    if window.Parent then window.Visible = wasVisible end
    if ok then
        decorInfo.Text = acao == "Buy" and "Pedido de compra enviado. Confira o saldo e o inventario."
            or "Clique enviado. Escolha a posicao e confirme no modo de construcao."
    else
        decorInfo.Text = "Nao foi possivel clicar. Tente selecionar o item no menu do jogo."
        warn("[Venoy Hub] Decoracao:", err)
    end
end

-- Compara as abreviacoes encontradas no menu. Se houver unidade desconhecida,
-- nao faz compra, evitando tomar uma decisao com saldo mal interpretado.
local ordens = {
    [""] = 0, k = 1, m = 2, b = 3, t = 4, qa = 5, qi = 6,
    sx = 7, sp = 8, oc = 9, no = 10, dc = 11, ud = 12,
    dd = 13, td = 14, qad = 15, qid = 16, sxd = 17,
    spd = 18, ocd = 19, nod = 20, vg = 21, uvg = 22, dvg = 23,
}
local function lerMoeda(texto)
    if type(texto) ~= "string" then return nil end
    local numero, unidade = texto:match("%$%s*([%d%.,]+)%s*([%a]*)")
    if not numero then return nil end
    unidade = unidade:lower()
    local ordem = ordens[unidade]
    numero = tonumber((numero:gsub(",", ".")))
    if not ordem or not numero then return nil end
    return {valor = numero, ordem = ordem}
end
local function cabeNoSaldo(preco, saldo)
    if preco.ordem < saldo.ordem then return true end
    if preco.ordem > saldo.ordem then return false end
    -- O texto do saldo pode estar arredondado: exige pequena margem.
    return preco.valor <= saldo.valor * 0.98
end

local compraEmAndamento = false
decorComprar.MouseButton1Click:Connect(function()
    if compraEmAndamento then return end
    local stats = playerGui:FindFirstChild("StatsGui")
    local container = stats and stats:FindFirstChild("Container")
    local display = container and container:FindFirstChild("MoneyDisplay")
    local valor = display and display:FindFirstChild("ValueLabel")
    local saldo = valor and valor:IsA("TextLabel") and lerMoeda(valor.Text)
    local decor = playerGui:FindFirstChild("Decor")
    local menu = decor and decor:FindFirstChild("Menu")
    local body = menu and menu:FindFirstChild("Body")
    local lista = body and body:FindFirstChild("List")
    if not saldo then decorInfo.Text = "Saldo nao reconhecido; nenhuma compra foi feita."; return end
    if not lista or not visivelNaTela(lista) then
        decorInfo.Text = "Abra DECORAR > MOVEIS antes de comprar."; return
    end
    local melhorNome, melhorBonus, precoTexto = nil, -1, nil
    for _, item in ipairs(lista:GetChildren()) do
        local inner = item:FindFirstChild("Inner")
        local buy = inner and inner:FindFirstChild("Buy")
        local tag = inner and inner:FindFirstChild("BonusTag", true)
        local price = buy and buy:FindFirstChild("Price")
        local priceLabel = price and price:FindFirstChild("Face")
        if buy and buy:IsA("GuiButton") and buy.Visible
            and tag and tag:IsA("TextLabel") and priceLabel and priceLabel:IsA("TextLabel") then
            local text = tag.Text:lower():gsub(",", ".")
            local bonus = tonumber(text:match("%+%s*([%d%.]+)%%"))
            local preco = lerMoeda(priceLabel.Text)
            if preco and bonus and (text:find("money", 1, true) or text:find("dinheiro", 1, true))
                and cabeNoSaldo(preco, saldo) and bonus > melhorBonus then
                melhorNome, melhorBonus, precoTexto = item.Name, bonus, priceLabel.Text
            end
        end
    end
    if not melhorNome then decorInfo.Text = "Nenhum preco acessivel reconhecido; nenhuma compra foi feita."; return end
    decorInfo.Text = "Comprando " .. melhorNome .. " por " .. precoTexto .. "."
    compraEmAndamento = true
    local ok, erro = pcall(prepararDecoracao, melhorNome, "Buy")
    compraEmAndamento = false
    if not ok then
        decorInfo.Text = "Falha ao enviar compra; confira o inventario."
        warn("[Venoy Hub] Compra:", erro)
    end
end)

decorMelhor.MouseButton1Click:Connect(function()
    local decor = playerGui:FindFirstChild("Decor")
    local menu = decor and decor:FindFirstChild("Menu")
    local body = menu and menu:FindFirstChild("Body")
    local lista = body and body:FindFirstChild("List")
    if not lista then
        decorInfo.Text = "Abra DECORAR > MOVEIS e tente novamente."
        return
    end
    local melhorNome, melhorBonus = nil, -1
    for _, item in ipairs(lista:GetChildren()) do
        local inner = item:FindFirstChild("Inner")
        local place = inner and inner:FindFirstChild("Place")
        local tag = inner and inner:FindFirstChild("BonusTag", true)
        if place and place:IsA("GuiButton") and place.Visible
            and tag and tag:IsA("TextLabel") then
            local text = tag.Text:lower():gsub(",", ".")
            local bonus = tonumber(text:match("%+%s*([%d%.]+)%%"))
            if bonus and (text:find("money", 1, true) or text:find("dinheiro", 1, true))
                and bonus > melhorBonus then
                melhorNome, melhorBonus = item.Name, bonus
            end
        end
    end
    if not melhorNome then
        decorInfo.Text = "Nenhum movel possuido com bonus de dinheiro foi encontrado."
        return
    end
    decorInfo.Text = "Melhor encontrado: " .. melhorNome .. " (+" .. melhorBonus .. "%)."
    prepararDecoracao(melhorNome)
end)

decorPlantador.MouseButton1Click:Connect(function() prepararDecoracao("FlowerPlanter") end)
decorSakura.MouseButton1Click:Connect(function() prepararDecoracao("SakuraTree") end)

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
local flying, speedy = false, false
local verticalUp, verticalDown = false, false
local previousSpeed, previousPlatform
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
local characterConnection = player.CharacterAdded:Connect(function()
    stopFly()
    speedy = false
    previousSpeed = nil
    if gui.Parent then
        speedBtn.Text = "SPEED: DESLIGADO (32)"
    end
end)
gui.Destroying:Connect(function()
    stopFly()
    local _, humanoid = current()
    if speedy and humanoid and previousSpeed ~= nil then humanoid.WalkSpeed = previousSpeed end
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
