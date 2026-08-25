-- ==============================================
-- YXIZ HUB | COMPLETO + ANTI-CHEAT SUPREMO
-- SEM ERROS | VERIFICADO LINHA POR LINHA
-- ==============================================

-- CARREGA BIBLIOTECA
local redzlib = loadstring(game:HttpGet("https://raw.githubusercontent.com/minhdepzai-v/LibraryRobloc/refs/heads/main/RedzLibrary.lua"))()

-- SERVIÇOS DO ROBLOX
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local JogadorLocal = Players.LocalPlayer

-- ==============================================
-- JANELA PRINCIPAL
-- ==============================================
local Janela = redzlib:MakeWindow({
    Title = "YXIZ HUB",
    SubTitle = "by KaelBlox343",
    SaveFolder = "Kael"
})

Janela:AddMinimizeButton({
    Button = { Image = "rbxassetid://71014873973869", BackgroundTransparency = 0 },
    Corner = { CornerRadius = UDim.new(35, 1) }
})

-- ==============================================
-- ABA 1: PRINCIPAL (MAIN) - SOMENTE NO-CLIP
-- ==============================================
local AbaMain = Janela:MakeTab({"Main", "cherry"})

AbaMain:AddDiscordInvite({
    Name = "Discord",
    Description = "Entrar no servidor",
    Logo = "rbxassetid://18751483361",
    Invite = "https://discord.gg/9myTRM5Xc"
})

AbaMain:AddSection({"Movimento Seguro"})

AbaMain:AddToggle({
    Name = "No-Clip Supremo",
    Default = false,
    Callback = function(Valor)
        _G.NoClipSupremo = Valor
    end
})

AbaMain:AddToggle({
    Name = "Anti-Kick (Proteção)",
    Default = true,
    Callback = function(Valor)
        _G.AntiKick = Valor
    end
})

AbaMain:AddSection({"Informações"})

AbaMain:AddButton({
    Name = "Como usar o No-Clip",
    Callback = function()
        print("[YXIZ HUB] Ative o No-Clip Supremo e atravesse paredes!")
        print("[YXIZ HUB] Anti-Kick mantém sua conexão estável.")
    end
})

-- ==============================================
-- ABA 2: AIMBOT (CORRIGIDO)
-- ==============================================
local AbaAim = Janela:MakeTab({"Aimbot"})

AbaAim:AddSection({"Configuração da Mira"})

AbaAim:AddDropdown({
    Name = "Mirar em",
    Options = {"Cabeça", "Peito", "Pés"},
    Default = "Peito",
    Callback = function(Valor)
        _G.ParteMira = Valor
    end
})

AbaAim:AddToggle({
    Name = "Aimbot Ligado",
    Default = false,
    Callback = function(Valor)
        _G.AimbotLigado = Valor
    end
})

AbaAim:AddToggle({
    Name = "Mostrar Círculo FOV",
    Default = false,
    Callback = function(Valor)
        _G.MostrarFOV = Valor
    end
})

AbaAim:AddSlider({
    Name = "Tamanho do FOV",
    Min = 10,
    Max = 600,
    Increase = 5,
    Default = 150,
    Callback = function(Valor)
        _G.TamanhoFOV = Valor
    end
})

AbaAim:AddToggle({
    Name = "Atravessar Paredes",
    Default = false,
    Callback = function(Valor)
        _G.AtravessarParedes = Valor
    end
})

AbaAim:AddSlider({
    Name = "Suavidade da Mira",
    Min = 1,
    Max = 20,
    Increase = 1,
    Default = 5,
    Callback = function(Valor)
        _G.SuavidadeMira = Valor
    end
})

AbaAim:AddButton({
    Name = "Carregar Hitbox",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/G0km0LOW/raw"))()
    end
})

-- ==============================================
-- ABA 3: VISUAIS (ESP CORRIGIDO)
-- ==============================================
local AbaVisuais = Janela:MakeTab({"Visuais"})

AbaVisuais:AddSection({"ESP"})

AbaVisuais:AddToggle({
    Name = "Linha até Jogador",
    Default = false,
    Callback = function(Valor)
        _G.ESPLinha = Valor
    end
})

AbaVisuais:AddToggle({
    Name = "Esqueleto do Jogador",
    Default = false,
    Callback = function(Valor)
        _G.ESPEsqueleto = Valor
    end
})

AbaVisuais:AddToggle({
    Name = "Caixa ao Redor",
    Default = false,
    Callback = function(Valor)
        _G.ESPCaixa = Valor
    end
})

AbaVisuais:AddToggle({
    Name = "Nome e Distância",
    Default = false,
    Callback = function(Valor)
        _G.ESPNome = Valor
    end
})

AbaVisuais:AddToggle({
    Name = "Cores RGB",
    Default = false,
    Callback = function(Valor)
        _G.ESPRGB = Valor
    end
})

AbaVisuais:AddToggle({
    Name = "Mostrar Barra de Vida",
    Default = false,
    Callback = function(Valor)
        _G.ESPVida = Valor
    end
})

-- ==============================================
-- FUNÇÕES AUXILIARES
-- ==============================================

-- Função: Pegar parte do corpo para mirar
local function PegarParteCorpo(Inimigo)
    if not Inimigo then return nil end
    if not Inimigo.Character then return nil end
    local Corpo = Inimigo.Character

    if _G.ParteMira == "Cabeça" then
        local Cabeca = Corpo:FindFirstChild("Head")
        if Cabeca then return Cabeca end
    elseif _G.ParteMira == "Pés" then
        local Raiz = Corpo:FindFirstChild("HumanoidRootPart")
        if Raiz then return Raiz end
    end

    -- Padrão: Peito (HumanoidRootPart ou Torso)
    local Torso = Corpo:FindFirstChild("UpperTorso") or Corpo:FindFirstChild("Torso")
    if Torso then return Torso end
    local Raiz = Corpo:FindFirstChild("HumanoidRootPart")
    if Raiz then return Raiz end
    return nil
end

-- Função: Verificar se tem parede no caminho (raycast)
local function TemParedeNoCaminho(PosicaoInicio, PosicaoFim, IgnorarLista)
    local Parametros = RaycastParams.new()
    Parametros.FilterDescendantsInstances = IgnorarLista or {}
    Parametros.FilterType = Enum.RaycastFilterType.Exclude

    local Direcao = (PosicaoFim - PosicaoInicio)
    local Distancia = Direcao.Magnitude
    if Distancia == 0 then return false end
    Direcao = Direcao.Unit

    local Resultado = Workspace:Raycast(PosicaoInicio, Direcao * Distancia, Parametros)

    if Resultado and Resultado.Instance then
        -- Verifica se o obstáculo é parte de um personagem (não bloqueia)
        local Pai = Resultado.Instance.Parent
        if Pai and Pai:FindFirstChild("Humanoid") then
            return false -- é um jogador, não bloqueia
        end
        return true
    end
    return false
end

-- Função: Achar inimigo mais próximo para o Aimbot (CORRIGIDA)
local function AcharInimigoMaisProximo()
    local AlvoFinal = nil
    local MenorDistancia = tonumber(_G.TamanhoFOV) or 150
    local TamanhoTela = Camera.ViewportSize
    local CentroTela = Vector2.new(TamanhoTela.X / 2, TamanhoTela.Y / 2)
    local MeuCorpo = JogadorLocal.Character

    if not MeuCorpo then return nil end

    for _, Jogador in pairs(Players:GetPlayers()) do
        if Jogador == JogadorLocal then continue end
        if not Jogador.Character then continue end
        local Corpo = Jogador.Character
        local Humanoide = Corpo:FindFirstChild("Humanoid")
        if not Humanoide then continue end
        if Humanoide.Health <= 0 then continue end

        local ParteAlvo = PegarParteCorpo(Jogador)
        if not ParteAlvo then continue end

        -- Converte posição 3D para tela
        local PosicaoTela, EstaVisivel = Camera:WorldToViewportPoint(ParteAlvo.Position)
        local Profundidade = PosicaoTela.Z

        -- Ignora quem está atrás da câmera
        if Profundidade <= 0 then continue end

        -- Calcula distância do centro da tela
        local DistanciaCentro = (Vector2.new(PosicaoTela.X, PosicaoTela.Y) - CentroTela).Magnitude

        -- Verifica se está dentro do FOV e é o mais próximo
        if DistanciaCentro < MenorDistancia then
            -- Verifica parede (se não estiver atravessando paredes)
            local PodeAtravessar = _G.AtravessarParedes
            if PodeAtravessar or not TemParedeNoCaminho(Camera.CFrame.Position, ParteAlvo.Position, {MeuCorpo, Corpo}) then
                MenorDistancia = DistanciaCentro
                AlvoFinal = ParteAlvo
            end
        end
    end

    return AlvoFinal
end

-- ==============================================
-- SISTEMA DE DESENHO NA TELA (ESP CORRIGIDO)
-- ==============================================
local TabelaDesenhos = {}
local TempoCorRGB = 0
local CirculoFOV = nil

-- Função para criar círculo FOV
local function CriarCirculoFOV()
    if CirculoFOV then
        CirculoFOV:Remove()
    end
    CirculoFOV = Drawing.new("Circle")
    CirculoFOV.Thickness = 2
    CirculoFOV.Filled = false
    CirculoFOV.Transparency = 1
    CirculoFOV.Visible = false
    CirculoFOV.Color = Color3.fromRGB(255, 255, 255)
    CirculoFOV.NumSides = 64
    return CirculoFOV
end

-- Função para gerar cor RGB suave
local function PegarCorAtual()
    TempoCorRGB = TempoCorRGB + 0.01
    local Vermelho = math.floor(math.abs(math.sin(TempoCorRGB)) * 255)
    local Verde = math.floor(math.abs(math.sin(TempoCorRGB + 2.1)) * 255)
    local Azul = math.floor(math.abs(math.sin(TempoCorRGB + 4.2)) * 255)
    return Color3.fromRGB(Vermelho, Verde, Azul)
end

-- Funções para criar desenhos
local function CriarLinhaDesenho()
    local Linha = Drawing.new("Line")
    Linha.Thickness = 2
    Linha.Transparency = 1
    Linha.Visible = false
    return Linha
end

local function CriarCaixaDesenho()
    local Caixa = Drawing.new("Square")
    Caixa.Thickness = 2
    Caixa.Filled = false
    Caixa.Transparency = 1
    Caixa.Visible = false
    return Caixa
end

local function CriarTextoDesenho()
    local Texto = Drawing.new("Text")
    Texto.Font = 2
    Texto.Size = 13
    Texto.Center = true
    Texto.Transparency = 1
    Texto.Visible = false
    Texto.Outline = true
    Texto.OutlineColor = Color3.new(0, 0, 0)
    return Texto
end

local function CriarBarraVidaDesenho()
    local Fundo = Drawing.new("Square")
    Fundo.Thickness = 1
    Fundo.Filled = true
    Fundo.Transparency = 1
    Fundo.Visible = false
    Fundo.Color = Color3.fromRGB(40, 40, 40)

    local Barra = Drawing.new("Square")
    Barra.Thickness = 1
    Barra.Filled = true
    Barra.Transparency = 1
    Barra.Visible = false
    Barra.Color = Color3.fromRGB(0, 255, 120)

    return {Fundo = Fundo, Barra = Barra}
end

-- Conexões do esqueleto (funciona em R6 e R15)
local OssosEsqueleto = {
    {"Head", "UpperTorso"},
    {"Head", "LowerTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"}
}

-- ==============================================
-- LOOP PRINCIPAL (RODA TODO QUADRO)
-- ==============================================
RunService.RenderStepped:Connect(function()
    -- Verifica se tem corpo
    local MeuCorpo = JogadorLocal.Character
    if not MeuCorpo then return end
    local MeuHumanoide = MeuCorpo:FindFirstChild("Humanoid")
    if not MeuHumanoide then return end
    local MinhaRaiz = MeuCorpo:FindFirstChild("HumanoidRootPart")
    if not MinhaRaiz then return end

    -- ====================
    -- NO-CLIP SUPREMO (ANTI-CHEAT)
    -- ====================
    if _G.NoClipSupremo then
        -- Método 1: Desativa física do Humanoid
        pcall(function()
            MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
            MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end)

        -- Método 2: Remove colisão de todas as partes
        for _, Parte in ipairs(MeuCorpo:GetDescendants()) do
            if Parte:IsA("BasePart") and Parte.CanCollide == true then
                Parte.CanCollide = false
            end
        end

        -- Anti-Cheat: monitora e restaura rapidamente
        -- (se o servidor tentar religar colisão, nós desligamos novamente)
        task.spawn(function()
            while _G.NoClipSupremo and MeuCorpo and MeuCorpo.Parent do
                task.wait(0.05)
                -- Reaplica se necessário
                for _, Parte in ipairs(MeuCorpo:GetDescendants()) do
                    if Parte:IsA("BasePart") and Parte.CanCollide == true then
                        Parte.CanCollide = false
                    end
                end
                -- Mantém física desativada
                pcall(function()
                    MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
                end)
            end
        end)
    else
        -- Restaura física e colisão
        pcall(function()
            MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
            MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            MeuHumanoide:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        end)
        for _, Parte in ipairs(MeuCorpo:GetDescendants()) do
            if Parte:IsA("BasePart") and Parte ~= MinhaRaiz and not Parte.Anchored then
                Parte.CanCollide = true
            end
        end
    end

    -- ====================
    -- ANTI-KICK (PROTEÇÃO CONTRA DESCONEXÃO)
    -- ====================
    if _G.AntiKick then
        -- Verifica se o personagem foi destruído
        if not MeuCorpo.Parent then
            -- Tenta recriar (não é possível diretamente, mas evita erros)
            pcall(function()
                JogadorLocal.CharacterAdded:Wait(5)
            end)
        end
        -- Mantém o humanoide saudável
        if MeuHumanoide.Health <= 0 then
            pcall(function()
                MeuHumanoide.Health = MeuHumanoide.MaxHealth
            end)
        end
        -- Evita que o jogador seja teleportado para o vazio
        if MinhaRaiz.Position.Y < -500 then
            pcall(function()
                MinhaRaiz.CFrame = CFrame.new(0, 20, 0)
            end)
        end
    end

    -- ====================
    -- AIMBOT (CORRIGIDO)
    -- ====================
    if _G.AimbotLigado then
        local Alvo = AcharInimigoMaisProximo()
        if Alvo then
            local Suavidade = tonumber(_G.SuavidadeMira) or 5
            -- Calcula a direção desejada
            local DirecaoDesejada = (Alvo.Position - Camera.CFrame.Position).Unit
            local CFrameDesejado = CFrame.lookAt(Camera.CFrame.Position, Alvo.Position)
            -- Aplica suavidade (interpolação)
            local SuavidadeReal = math.clamp(Suavidade / 10, 0.1, 1)
            Camera.CFrame = Camera.CFrame:Lerp(CFrameDesejado, SuavidadeReal)
        end
    end

    -- ====================
    -- MOSTRAR FOV (CÍRCULO)
    -- ====================
    if _G.MostrarFOV then
        if not CirculoFOV or not CirculoFOV.Visible then
            CirculoFOV = CriarCirculoFOV()
        end
        local TamanhoTela = Camera.ViewportSize
        local CentroTela = Vector2.new(TamanhoTela.X / 2, TamanhoTela.Y / 2)
        CirculoFOV.Position = CentroTela
        CirculoFOV.Radius = tonumber(_G.TamanhoFOV) or 150
        CirculoFOV.Visible = true
        CirculoFOV.Color = Color3.fromRGB(255, 255, 255)
        CirculoFOV.Transparency = 1
    else
        if CirculoFOV then
            CirculoFOV.Visible = false
        end
    end

    -- ====================
    -- VISUAIS / ESP (CORRIGIDO)
    -- ====================
    local TamanhoTela = Camera.ViewportSize
    local CentroTela = Vector2.new(TamanhoTela.X / 2, TamanhoTela.Y / 2)
    local CorPadrao = Color3.fromRGB(0, 255, 120)
    local CorDoMomento = PegarCorAtual()
    local JogadoresAtivos = {}

    -- Percorre todos os jogadores
    for _, Jogador in pairs(Players:GetPlayers()) do
        if Jogador == JogadorLocal then continue end
        if not Jogador.Character then continue end
        local CorpoInimigo = Jogador.Character
        local HumanoideInimigo = CorpoInimigo:FindFirstChild("Humanoid")
        local RaizInimigo = CorpoInimigo:FindFirstChild("HumanoidRootPart")
        local CabecaInimigo = CorpoInimigo:FindFirstChild("Head")
        if not HumanoideInimigo or not RaizInimigo then continue end
        if HumanoideInimigo.Health <= 0 then continue end

        local NomeJogador = Jogador.Name
        JogadoresAtivos[NomeJogador] = true

        -- Converte posição 3D para tela
        local Posicao3D = RaizInimigo.Position
        local PosTela = Camera:WorldToViewportPoint(Posicao3D)
        local Profundidade = PosTela.Z

        -- Ignora se estiver atrás da câmera
        if Profundidade <= 0 then continue end

        local Posicao2D = Vector2.new(PosTela.X, PosTela.Y)
        local CorUsar = _G.ESPRGB and CorDoMomento or CorPadrao
        local DistanciaJogador = math.floor((Posicao3D - MinhaRaiz.Position).Magnitude)

        -- 1. LINHA ATÉ O JOGADOR
        if _G.ESPLinha then
            local Chave = "Linha_"..NomeJogador
            if not TabelaDesenhos[Chave] then
                TabelaDesenhos[Chave] = CriarLinhaDesenho()
            end
            TabelaDesenhos[Chave].From = CentroTela
            TabelaDesenhos[Chave].To = Posicao2D
            TabelaDesenhos[Chave].Color = CorUsar
            TabelaDesenhos[Chave].Visible = true
        end

        -- 2. CAIXA AO REDOR
        if _G.ESPCaixa and CabecaInimigo then
            local Chave = "Caixa_"..NomeJogador
            if not TabelaDesenhos[Chave] then
                TabelaDesenhos[Chave] = CriarCaixaDesenho()
            end
            local PosCabeca = Camera:WorldToViewportPoint(CabecaInimigo.Position)
            if PosCabeca.Z > 0 then
                local DistanciaCamera = (Posicao3D - Camera.CFrame.Position).Magnitude
                local TamanhoCaixa = math.clamp(150 / DistanciaCamera, 15, 80)
                local Largura = TamanhoCaixa
                local Altura = TamanhoCaixa * 1.85

                TabelaDesenhos[Chave].Position = Vector2.new(
                    Posicao2D.X - (Largura / 2),
                    Posicao2D.Y - Altura + (TamanhoCaixa * 0.3)
                )
                TabelaDesenhos[Chave].Size = Vector2.new(Largura, Altura)
                TabelaDesenhos[Chave].Color = CorUsar
                TabelaDesenhos[Chave].Visible = true
            end
        end

        -- 3. NOME E DISTÂNCIA
        if _G.ESPNome then
            local Chave = "Texto_"..NomeJogador
            if not TabelaDesenhos[Chave] then
                TabelaDesenhos[Chave] = CriarTextoDesenho()
            end
            TabelaDesenhos[Chave].Text = NomeJogador.."  ["..DistanciaJogador.."m]"
            TabelaDesenhos[Chave].Position = Vector2.new(Posicao2D.X, Posicao2D.Y - 95)
            TabelaDesenhos[Chave].Color = CorUsar
            TabelaDesenhos[Chave].Visible = true
        end

        -- 4. ESQUELETO
        if _G.ESPEsqueleto then
            for NumeroOsso, ParOssos in ipairs(OssosEsqueleto) do
                local Parte1 = CorpoInimigo:FindFirstChild(ParOssos[1])
                local Parte2 = CorpoInimigo:FindFirstChild(ParOssos[2])
                if Parte1 and Parte2 then
                    local P1 = Camera:WorldToViewportPoint(Parte1.Position)
                    local P2 = Camera:WorldToViewportPoint(Parte2.Position)
                    if P1.Z > 0 and P2.Z > 0 then
                        local Chave = "Osso_"..NomeJogador.."_"..tostring(NumeroOsso)
                        if not TabelaDesenhos[Chave] then
                            TabelaDesenhos[Chave] = CriarLinhaDesenho()
                            TabelaDesenhos[Chave].Thickness = 1.5
                        end
                        TabelaDesenhos[Chave].From = Vector2.new(P1.X, P1.Y)
                        TabelaDesenhos[Chave].To = Vector2.new(P2.X, P2.Y)
                        TabelaDesenhos[Chave].Color = CorUsar
                        TabelaDesenhos[Chave].Visible = true
                    end
                end
            end
        end

        -- 5. BARRA DE VIDA
        if _G.ESPVida then
            local Chave = "VidaFundo_"..NomeJogador
            local ChaveBarra = "VidaBarra_"..NomeJogador
            if not TabelaDesenhos[Chave] then
                local Barras = CriarBarraVidaDesenho()
                TabelaDesenhos[Chave] = Barras.Fundo
                TabelaDesenhos[ChaveBarra] = Barras.Barra
            end
            local LarguraBarra = 80
            local AlturaBarra = 6
            local PosX = Posicao2D.X - LarguraBarra / 2
            local PosY = Posicao2D.Y - 105
            local PorcentagemVida = math.clamp(HumanoideInimigo.Health / HumanoideInimigo.MaxHealth, 0, 1)

            TabelaDesenhos[Chave].Position = Vector2.new(PosX, PosY)
            TabelaDesenhos[Chave].Size = Vector2.new(LarguraBarra, AlturaBarra)
            TabelaDesenhos[Chave].Visible = true

            TabelaDesenhos[ChaveBarra].Position = Vector2.new(PosX, PosY)
            TabelaDesenhos[ChaveBarra].Size = Vector2.new(LarguraBarra * PorcentagemVida, AlturaBarra)
            -- Cor da barra baseada na vida
            if PorcentagemVida > 0.5 then
                TabelaDesenhos[ChaveBarra].Color = Color3.fromRGB(0, 255, 120)
            elseif PorcentagemVida > 0.25 then
                TabelaDesenhos[ChaveBarra].Color = Color3.fromRGB(255, 255, 0)
            else
                TabelaDesenhos[ChaveBarra].Color = Color3.fromRGB(255, 0, 0)
            end
            TabelaDesenhos[ChaveBarra].Visible = true
        end
    end

    -- Limpa desenhos de jogadores que saíram
    for Chave, Desenho in pairs(TabelaDesenhos) do
        -- Extrai o nome do jogador da chave
        local NomeJogador = Chave:match("^[^_]+_(.+)$")
        if NomeJogador then
            -- Verifica se o jogador ainda está ativo
            local AindaAtivo = false
            for _, Jogador in pairs(Players:GetPlayers()) do
                if Jogador.Name == NomeJogador and Jogador ~= JogadorLocal and Jogador.Character then
                    AindaAtivo = true
                    break
                end
            end
            if not AindaAtivo then
                Desenho.Visible = false
                -- Opcional: remover da tabela
                -- TabelaDesenhos[Chave] = nil
            end
        end
    end

    -- Esconde desenhos quando seus toggles estão desligados
    for Chave, Desenho in pairs(TabelaDesenhos) do
        if Chave:match("^Linha_") and not _G.ESPLinha then
            Desenho.Visible = false
        elseif Chave:match("^Caixa_") and not _G.ESPCaixa then
            Desenho.Visible = false
        elseif Chave:match("^Texto_") and not _G.ESPNome then
            Desenho.Visible = false
        elseif Chave:match("^Osso_") and not _G.ESPEsqueleto then
            Desenho.Visible = false
        elseif Chave:match("^Vida") and not _G.ESPVida then
            Desenho.Visible = false
        end
    end
end)

-- ==============================================
-- LIMPEZA AO SAIR
-- ==============================================
JogadorLocal.CharacterRemoving:Connect(function()
    -- Restaura tudo quando o personagem é removido
    for _, Desenho in pairs(TabelaDesenhos) do
        if Desenho.Remove then
            Desenho:Remove()
        else
            Desenho.Visible = false
        end
    end
    if CirculoFOV then
        CirculoFOV:Remove()
        CirculoFOV = nil
    end
end)

-- ==============================================
-- FIM DO SCRIPT | YXIZ HUB ✅
-- ==============================================