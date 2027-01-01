_G.legacyserviceloaded = false
local __x = (function()
local errs = {}
pcall(function()
(getgenv and getgenv() or _G).LegacyServiceErrors = errs
end)
return function(f)
local ok, e = pcall(f)
if not ok then
errs[#errs + 1] = tostring(e)
end
end
end)()
__x(function()
local env = (getgenv and getgenv()) or _G
if not env.getgenv then
env.getgenv = function()
return env
end
end
if not env.setclipboard then
env.setclipboard = env.toclipboard or env.set_clipboard or function() end
end
if not env.request then
env.request = env.http_request or (env.syn and env.syn.request)
end
if not env.setfpscap then
env.setfpscap = function() end
end
if not env.cloneref then
env.cloneref = function(x)
return x
end
end
end)
task.delay(14, function()
pcall(function()
local errs = (getgenv and getgenv() or _G).LegacyServiceErrors
if errs and #errs > 0 then
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "Legacy Service",
Text = #errs .. " sections failed to load. " .. string.sub(errs[1], 1, 110),
Duration = 10
})
if setclipboard then
setclipboard(table.concat(errs, "\n"))
end
end
end)
end)
local Players
__x(function()
Players = game:GetService("Players")
end)
local player
__x(function()
player = Players.LocalPlayer
end)
local function safeWait(parent, name, timeout)
timeout = timeout or 10
local startTime = tick()
while parent:FindFirstChild(name) == nil do
if tick() - startTime > timeout then
return nil
end
task.wait(0.1)
end
return parent:WaitForChild(name, timeout)
end
local function safeChain(root, ...)
local current = root
for _, name in ipairs({...}) do
if current == nil then
return nil
end
current = safeWait(current, name, 6)
end
return current
end
local ErrorHandler
__x(function()
ErrorHandler = {
lastError = nil,
errorCount = 0
}
end)
__x(function()
function ErrorHandler:Log(title, message)
self.errorCount = self.errorCount + 1
self.lastError = {title = title, message = message, time = tick()}
end
end)
__x(function()
function ErrorHandler:Safe(func, fallback)
local success, result = pcall(func)
if not success then
self:Log("Execution Error", tostring(result))
if fallback then return fallback() end
return nil
end
return result
end
end)
local function createElement(elementType, properties, parent)
local success, element = pcall(function()
local el = Instance.new(elementType)
if properties then
for prop, value in pairs(properties) do
pcall(function()
el[prop] = value
end)
end
end
if parent then
el.Parent = parent
end
return el
end)
if not success then
return nil
end
return element
end
local blacklist
__x(function()
blacklist = {
[10843492950] = true,
[10933914415] = true,
[4259121871] = true,
[10351887890] = true,
[3418445242] = true,
[2703923001] = true,
[6214327826] = true,
[5442464002] = true,
[2594304260] = true,
[4173702575] = true,
[9849967356] = true,
[4169270440] = true,
[10949366352] = true,
[2552425052] = true,
[6191285628] = true,
[7524746689] = true,
[1602735492] = true,
[8811124870] = true,
[3925605025] = true,
[1314032465] = true,
[5730660940] = true,
[10924882438] = true,
[10369826440] = true,
[5678016749] = true,
[1418580698] = true,
[8470028585] = true,
[3031897432] = true,
[7337951768] = true,
[9165738477] = true,
[1109879759] = true,
[3096623737] = true,
[482412636] = true,
[9829468024] = true,
[4416527291] = true,
[3785359949] = true,
[4701384398] = true,
[10390338903] = true,
[4006367846] = true,
[4576551440] = true,
[10171108494] = true,
[2371184123] = true,
[5147363497] = true,
[4765505719] = true,
[3283567744] = true,
[1614826732] = true,
[8035462420] = true,
[8827396423] = true,
[10894786014] = true,
[10894376478] = true,
[7240313226] = true,
[3446838904] = true,
[7508286398] = true,
[9629729872] = true,
[3708326583] = true,
[10653924439] = true,
[9129601647] = true,
[3737457177] = true,
[10766380123] = true,
[2660799873] = true,
[10837593224] = true,
[1303131962] = true,
[10723269020] = true,
[2656900726] = true,
[5425036926] = true,
[3297689455] = true,
[3025340527] = true,
[10798736371] = true,
[4759483938] = true,
[2257599761] = true,
[10791996634] = true,
[8779758770] = true,
[10794794546] = true,
[10637564471] = true,
[5155864964] = true,
[10785602004] = true,
[3365293121] = true,
[8006773074] = true,
[10531002125] = true,
[10774201066] = true,
[10687686510] = true,
[10131552842] = true,
[1695945117] = true,
[3116553981] = true,
[4639914377] = true,
[10746876787] = true,
[3065681888] = true,
[3060274510] = true,
[10736785430] = true,
[10717223472] = true,
[1165135581] = true,
[10440438172] = true,
[10222758084] = true,
[10706013484] = true,
[1420284337] = true,
[10685737154] = true,
[9575997342] = true,
[9223114170] = true,
[10679011171] = true,
[3882403525] = true,
[4666991745] = true,
[10675594869] = true,
[1744024009] = true,
[8648908234] = true,
[7283008564] = true,
[10304652238] = true,
[10304502709] = true,
[10398926657] = true,
[10668510954] = true,
[8988891364] = true,
[10662802766] = true,
[9837764566] = true,
[10091372800] = true,
[2351815552] = true,
[10663737738] = true,
[10662920806] = true,
[5784075773] = true,
[7754558795] = true,
[2834245971] = true,
[10652069577] = true,
[10422950028] = true,
[7563687996] = true,
[4763507835] = true,
[4770253770] = true,
[2046570902] = true,
[10537151901] = true,
[5718061683] = true,
[8565633070] = true,
[1471515322] = true,
[10550163737] = true,
[7408774797] = true,
[5256549469] = true,
[1937480619] = true,
[8981198590] = true,
[1136831947] = true,
[4163472181] = true,
[10530102378] = true,
[3043189557] = true,
[7787606348] = true,
[659933142] = true,
[10502961269] = true,
[5668355269] = true,
[9187270630] = true
}
end)
__x(function()
if blacklist[player.UserId] then
player:Kick("Blacklisted.")
end
end)
__x(function()
ErrorHandler:Safe(function()
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://115861800482390"
sound.Volume = 1
sound.Parent = workspace
task.delay(0.2, function()
if sound.Parent then
pcall(function() sound:Play() end)
end
end)
end)
end)
local TweenService
__x(function()
TweenService = game:GetService("TweenService")
end)
local Players
__x(function()
Players = game:GetService("Players")
end)
local player
__x(function()
player = Players.LocalPlayer
end)
local gui
__x(function()
gui = Instance.new("ScreenGui")
end)
__x(function()
gui:SetAttribute("LegacySkin", true)
end)
__x(function()
gui.Name = "LegacyServiceGui"
end)
__x(function()
gui.ResetOnSpawn = false
end)
local playerGui
__x(function()
playerGui = safeWait(player, "PlayerGui", 15)
end)
__x(function()
if playerGui then
gui.Parent = playerGui
else
return
end
end)
local frame
__x(function()
frame = Instance.new("Frame")
end)
__x(function()
frame.Size = UDim2.new(0, 0, 0, 0)
end)
__x(function()
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
end)
__x(function()
frame.AnchorPoint = Vector2.new(0.5, 0.5)
end)
__x(function()
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
end)
__x(function()
frame.BackgroundTransparency = 0.35
end)
__x(function()
frame.BorderSizePixel = 0
end)
__x(function()
frame.Parent = gui
end)
local stroke
__x(function()
stroke = Instance.new("UIStroke")
end)
__x(function()
stroke.Color = Color3.fromRGB(255, 255, 255)
end)
__x(function()
stroke.Thickness = 2
end)
__x(function()
stroke.Parent = frame
end)
local corner
__x(function()
corner = Instance.new("UICorner")
end)
__x(function()
corner.CornerRadius = UDim.new(0, 10)
end)
__x(function()
corner.Parent = frame
end)
local title
__x(function()
title = Instance.new("TextLabel")
end)
__x(function()
title.Size = UDim2.new(1, 0, 0.6, 0)
end)
__x(function()
title.Position = UDim2.new(0, 0, 0.05, 0)
end)
__x(function()
title.BackgroundTransparency = 1
end)
__x(function()
title.Text = "LEGACY SERVICE"
end)
__x(function()
title.TextColor3 = Color3.fromRGB(255, 255, 255)
end)
__x(function()
title.TextScaled = true
end)
__x(function()
title.Font = Enum.Font.GothamBold
end)
__x(function()
title.TextTransparency = 1
end)
__x(function()
title.Parent = frame
end)
local subtitle
__x(function()
subtitle = Instance.new("TextLabel")
end)
__x(function()
subtitle.Size = UDim2.new(1, 0, 0.25, 0)
end)
__x(function()
subtitle.Position = UDim2.new(0, 0, 0.63, 0)
end)
__x(function()
subtitle.BackgroundTransparency = 1
end)
__x(function()
subtitle.Text = "maded by: system"
end)
__x(function()
subtitle.TextColor3 = Color3.fromRGB(140, 140, 140)
end)
__x(function()
subtitle.TextScaled = true
end)
__x(function()
subtitle.Font = Enum.Font.Gotham
end)
__x(function()
subtitle.TextTransparency = 1
end)
__x(function()
subtitle.Parent = frame
end)
__x(function()
local panelGrad = Instance.new("UIGradient")
panelGrad.Rotation = 90
panelGrad.Color = ColorSequence.new(Color3.fromRGB(46, 28, 88), Color3.fromRGB(10, 8, 20))
panelGrad.Parent = frame
title.TextColor3 = Color3.fromRGB(221, 214, 254)
stroke.Color = Color3.fromRGB(167, 139, 250)
local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(0.7, 0, 0, 3)
barBack.AnchorPoint = Vector2.new(0.5, 1)
barBack.Position = UDim2.new(0.5, 0, 1, -14)
barBack.BackgroundColor3 = Color3.fromRGB(50, 38, 84)
barBack.BorderSizePixel = 0
barBack.Parent = frame
local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = barBack
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(167, 139, 250)
barFill.BorderSizePixel = 0
barFill.Parent = barBack
local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = barFill
_G.LegacyIntroBar = barFill
end)
__x(function()
local function lib(key, fb)
local ok, v = pcall(function() return Library.Theme[key] end)
if ok and typeof(v) == "Color3" then return v end
return fb
end
frame.ClipsDescendants = true
frame.BackgroundColor3 = lib("Background", Color3.fromRGB(28, 28, 31))
frame.BackgroundTransparency = 0.35
local panelGrad = frame:FindFirstChildOfClass("UIGradient")
if panelGrad then
panelGrad.Color = ColorSequence.new(lib("Secondary", Color3.fromRGB(34, 34, 37)), lib("Background", Color3.fromRGB(28, 28, 31)))
end
stroke.Enabled = false
title.TextColor3 = lib("Text", Color3.fromRGB(242, 236, 226))
title.Font = Enum.Font.Garamond
subtitle.TextColor3 = lib("SubText", Color3.fromRGB(172, 164, 155))
subtitle.Font = Enum.Font.Garamond
if _G.LegacyIntroBar then
_G.LegacyIntroBar.BackgroundColor3 = lib("Accent", Color3.fromRGB(176, 112, 84))
end
local function shine()
if not frame.Parent then return end
local band = Instance.new("Frame")
band.Size = UDim2.new(0, 70, 2, 0)
band.AnchorPoint = Vector2.new(0.5, 0.5)
band.Position = UDim2.new(-0.3, 0, 0.5, 0)
band.Rotation = 22
band.BackgroundColor3 = Color3.new(1, 1, 1)
band.BackgroundTransparency = 0.84
band.BorderSizePixel = 0
band.ZIndex = 2
band.Parent = frame
TweenService:Create(band, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Position = UDim2.new(1.3, 0, 0.5, 0)}):Play()
task.delay(1.2, function() band:Destroy() end)
end
_G.LegacyIntroFx = function()
task.spawn(function()
task.wait(0.7)
while frame.Parent do
shine()
task.wait(2.6 + math.random() * 1.8)
end
end)
end
end)
local tweenSuccess
__x(function()
tweenSuccess = pcall(function()
local openTween = TweenService:Create(
frame,
TweenInfo.new(
0.45,
Enum.EasingStyle.Back,
Enum.EasingDirection.Out
),
{
Size = UDim2.new(0, 360, 0, 110)
}
)
local titleTween = TweenService:Create(
title,
TweenInfo.new(0.3),
{
TextTransparency = 0
}
)
local subtitleTween = TweenService:Create(
subtitle,
TweenInfo.new(0.3),
{
TextTransparency = 0
}
)
openTween:Play()
openTween.Completed:Connect(function()
titleTween:Play()
subtitleTween:Play()
end)
end)
end)
__x(function()
if not tweenSuccess then
frame.Size = UDim2.new(0, 360, 0, 110)
title.TextTransparency = 0
subtitle.TextTransparency = 0
end
end)
__x(function()
if _G.LegacyIntroFx then pcall(_G.LegacyIntroFx) end
local bar = _G.LegacyIntroBar
if bar then
TweenService:Create(bar, TweenInfo.new(6, Enum.EasingStyle.Sine), {Size = UDim2.new(1, 0, 1, 0)}):Play()
end
task.wait(6)
end)
local fadeSuccess
__x(function()
fadeSuccess = pcall(function()
local fadeFrame = TweenService:Create(
frame,
TweenInfo.new(
0.6,
Enum.EasingStyle.Quad,
Enum.EasingDirection.Out
),
{
BackgroundTransparency = 1
}
)
local fadeStroke = TweenService:Create(
stroke,
TweenInfo.new(0.6),
{
Transparency = 1
}
)
local fadeTitle = TweenService:Create(
title,
TweenInfo.new(0.6),
{
TextTransparency = 1
}
)
local fadeSubtitle = TweenService:Create(
subtitle,
TweenInfo.new(0.6),
{
TextTransparency = 1
}
)
fadeFrame:Play()
fadeStroke:Play()
fadeTitle:Play()
fadeSubtitle:Play()
fadeFrame.Completed:Connect(function()
gui:Destroy()
end)
end)
end)
__x(function()
if not fadeSuccess then
task.delay(1, function()
pcall(function() gui:Destroy() end)
end)
end
end)
local StarterGui
__x(function()
StarterGui = game:GetService("StarterGui")
end)
__x(function()
ErrorHandler:Safe(function()
StarterGui:SetCore("SendNotification", {
Title = "Thanks For using Legacy Service",
Text = "Maded by System, say -Cmds to view Commands",
Duration = 5
})
end)
end)
__x(function()
task.wait(1)
end)
local link
__x(function()
link = "https://legacyservice.netlify.app"
end)
local clipboardFunctions
__x(function()
clipboardFunctions = {
setclipboard,
toclipboard,
set_clipboard
}
end)
local clipSuccess
__x(function()
clipSuccess = false
end)
__x(function()
for _, func in ipairs(clipboardFunctions) do
if func then
local result = pcall(function() func(link) end)
if result then
clipSuccess = true
break
end
end
end
end)
__x(function()
if not clipSuccess and syn and syn.write_clipboard then
pcall(function() syn.write_clipboard(link) end)
clipSuccess = true
end
end)
__x(function()
if clipSuccess then
ErrorHandler:Safe(function()
StarterGui:SetCore("SendNotification", {
Title = "Link Copied",
Text = "Official Website of Legacy Service Copied!",
Duration = 5
})
end)
end
end)
local Players
__x(function()
Players = game:GetService("Players")
end)
local UserInputService
__x(function()
UserInputService = game:GetService("UserInputService")
end)
local Lighting
__x(function()
Lighting = game:GetService("Lighting")
end)
local TweenService
__x(function()
TweenService = game:GetService("TweenService")
end)
local TextService
__x(function()
TextService = game:GetService("TextService")
end)
local player
__x(function()
player = Players.LocalPlayer
end)
local Library
__x(function()
Library = {}
end)
__x(function()
Library.SafeLoad = function(url)
local function notify(text)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "Legacy Service",
Text = text,
Duration = 6
})
end)
end
local ok, body = pcall(function()
return game:HttpGet(url)
end)
if not ok or type(body) ~= "string" or body == "" then
notify("Could not download the script. Check your connection or the executor HttpGet")
return nil
end
local fn = loadstring(body)
if type(fn) ~= "function" then
notify("Could not load the downloaded script")
return nil
end
local ran = pcall(fn)
if not ran then
notify("The downloaded script failed to run")
end
return nil
end
end)
local LangDict
__x(function()
LangDict = {}
end)
local function LT(en, es, pt)
LangDict[en] = { es = es, pt = pt }
end
__x(function()
LT("Break Bkit using enlighten", "Romper bkit usando enlighten", "Quebrar bkit usando enlighten")
end)
__x(function()
LT("Breaks bkit using enlighten", "Rompe bkit usando enlighten", "Quebra bkit usando enlighten")
end)
__x(function()
LT("Reset", "Reiniciar", "Reiniciar")
end)
__x(function()
LT("Resets urself", "Te reinicia a ti mismo", "Reinicia você mesmo")
end)
__x(function()
LT("Customize Blocks using enlighten", "Personalizar bloques usando enlighten", "Personalizar blocos usando enlighten")
end)
__x(function()
LT("Customize blocks using enlighten", "Personaliza bloques usando enlighten", "Personaliza blocos usando enlighten")
end)
__x(function()
LT("Stop Customize Blocks", "Detener personalizar bloques", "Parar personalizar blocos")
end)
__x(function()
LT("Fly", "Volar", "Voar")
end)
__x(function()
LT("Fly bro", "Vuela, bro", "Voa, mano")
end)
__x(function()
LT("Mute Boomboxes", "Silenciar boomboxes", "Silenciar boomboxes")
end)
__x(function()
LT("mute all boomboxes", "silencia todos los boomboxes", "silencia todos os boomboxes")
end)
__x(function()
LT("Unmute Boomboxes", "Reactivar boomboxes", "Reativar boomboxes")
end)
__x(function()
LT("unmute all boomboxes", "reactiva todos los boomboxes", "reativa todos os boomboxes")
end)
__x(function()
LT("Mute taco song", "Silenciar canción taco", "Silenciar música taco")
end)
__x(function()
LT("Mute that annoying song", "Silencia esa canción molesta", "Silencia essa música chata")
end)
__x(function()
LT("Unmute Taco Song", "Reactivar canción taco", "Reativar música taco")
end)
__x(function()
LT("unmute that annoying song", "reactiva esa canción molesta", "reativa essa música chata")
end)
__x(function()
LT("Delete all unanchor blocks", "Eliminar todos los bloques unanchor", "Excluir todos os blocos unanchor")
end)
__x(function()
LT("This deletes all unanchored blocks using CFrame, this can be buggy", "Esto elimina todos los bloques sin anclar usando CFrame, puede tener bugs", "Isto exclui todos os blocos desancorados usando CFrame, pode ter bugs")
end)
__x(function()
LT("Prevent fall with noclip", "Evitar caer con noclip", "Evitar cair com noclip")
end)
__x(function()
LT("This prevents u from falling with noclip", "Esto evita que caigas usando noclip", "Isto evita que você caia usando noclip")
end)
__x(function()
LT("Boombox Control interface", "Interfaz de control de boombox", "Interface de controle de boombox")
end)
__x(function()
LT("open the boombox control interface", "abre la interfaz de control de boombox", "abre a interface de controle de boombox")
end)
__x(function()
LT("Open console", "Abrir consola", "Abrir console")
end)
__x(function()
LT("open the console of roblox", "abre la consola de roblox", "abre o console do roblox")
end)
__x(function()
LT("Anti client kick", "Anti kick de cliente", "Anti kick de cliente")
end)
__x(function()
LT("ChatSpy", "ChatSpy", "ChatSpy")
end)
__x(function()
LT("Chatspy", "Chatspy", "Chatspy")
end)
__x(function()
LT("ChatSpy logger", "Registro de ChatSpy", "Registro de ChatSpy")
end)
__x(function()
LT("ChatSpy Logger", "Registro de ChatSpy", "Registro de ChatSpy")
end)
__x(function()
LT("Alert System", "Sistema de alerta", "Sistema de alerta")
end)
__x(function()
LT("alert System for protecting ur server", "sistema de alerta para proteger tu servidor", "sistema de alerta para proteger seu servidor")
end)
__x(function()
LT("Chat spam Ad", "Spam de anuncio en el chat", "Spam de anúncio no chat")
end)
__x(function()
LT("Spam our advertisement", "Spamea nuestro anuncio", "Spama nosso anúncio")
end)
__x(function()
LT("Stop ad spam", "Detener spam de anuncio", "Parar spam de anúncio")
end)
__x(function()
LT("Stop spamming our advertisement", "Deja de spamear nuestro anuncio", "Para de spamar nosso anúncio")
end)
__x(function()
LT("Send ad", "Enviar anuncio", "Enviar anúncio")
end)
__x(function()
LT("Send our advertisement", "Envía nuestro anuncio", "Envia nosso anúncio")
end)
__x(function()
LT("Create Area", "Crear área", "Criar área")
end)
__x(function()
LT("Create the area for the first method to crash", "Crea el área para el primer método de crash", "Cria a área para o primeiro método de crash")
end)
__x(function()
LT("Start First Process", "Iniciar primer proceso", "Iniciar primeiro processo")
end)
__x(function()
LT("Start first process for the method 1", "Inicia el primer proceso para el método 1", "Inicia o primeiro processo para o método 1")
end)
__x(function()
LT("Start Second Process", "Iniciar segundo proceso", "Iniciar segundo processo")
end)
__x(function()
LT("Second Process of the method 1", "Segundo proceso del método 1", "Segundo processo do método 1")
end)
__x(function()
LT("Cancel Second Process", "Cancelar segundo proceso", "Cancelar segundo processo")
end)
__x(function()
LT("Stop the second process", "Detiene el segundo proceso", "Para o segundo processo")
end)
__x(function()
LT("Anti mute interface", "Interfaz anti mute", "Interface anti mute")
end)
__x(function()
LT("Opens the anti mute interface", "Abre la interfaz anti mute", "Abre a interface anti mute")
end)
__x(function()
LT("Old time", "Reloj antiguo", "Relógio antigo")
end)
__x(function()
LT("This gives u the old timer of tco", "Esto te da el reloj antiguo de tco", "Isto te dá o relógio antigo do tco")
end)
__x(function()
LT("Old paint interface", "Interfaz de pintura antigua", "Interface de pintura antiga")
end)
__x(function()
LT("This mades ur paint tool have the old interface of tco", "Esto hace que tu paint tool tenga la interfaz antigua de tco", "Isto faz sua paint tool ter a interface antiga do tco")
end)
__x(function()
LT("Polish tool", "Pulir tool", "Polir tool")
end)
__x(function()
LT("The old way to paint blocks with material", "La forma antigua de pintar bloques con material", "A forma antiga de pintar blocos com material")
end)
__x(function()
LT("Old build and delete texture", "Textura antigua de build y delete", "Textura antiga de build e delete")
end)
__x(function()
LT("Old build and Delete texture of the og tco", "Textura antigua de build y delete del tco original", "Textura antiga de build e delete do tco original")
end)
__x(function()
LT("Enlighten Stash", "Enlighten Stash", "Enlighten Stash")
end)
__x(function()
LT("Stash ur enlighten", "Guarda tu enlighten", "Guarde seu enlighten")
end)
__x(function()
LT("TP to area", "TP al área", "TP para a área")
end)
__x(function()
LT("TP to the stash area", "TP al área de stash", "TP para a área de stash")
end)
__x(function()
LT("Make a Nextbot interface", "Interfaz para crear un Nextbot", "Interface para criar um Nextbot")
end)
__x(function()
LT("Make a nextbot using unanchored blocks", "Crea un nextbot usando bloques sin anclar", "Cria um nextbot usando blocos desancorados")
end)
__x(function()
LT("Disable Delete Sound", "Desactivar sonido de delete", "Desativar som de delete")
end)
__x(function()
LT("Disables the delete sound effect", "Desactiva el efecto de sonido de delete", "Desativa o efeito sonoro de delete")
end)
__x(function()
LT("Fix B-Kit interfaces", "Arreglar interfaces de B-Kit", "Corrigir interfaces de B-Kit")
end)
__x(function()
LT("This fixes every interface bugged of bkit", "Esto arregla todas las interfaces bugueadas de bkit", "Isto corrige todas as interfaces bugadas do bkit")
end)
__x(function()
LT("Customize brick", "Personalizar brick", "Personalizar brick")
end)
__x(function()
LT("Customize the brick of replicated storage", "Personaliza el brick de replicated storage", "Personaliza o brick do replicated storage")
end)
__x(function()
LT("Stop brick customize", "Detener personalización de brick", "Parar personalização de brick")
end)
__x(function()
LT("Stop customizing", "Dejar de personalizar", "Parar de personalizar")
end)
__x(function()
LT("Scrxptdev", "Scrxptdev", "Scrxptdev")
end)
__x(function()
LT("Another script maded by a collaborator[friend] of me(is in spanish only, no english translation)", "Otro script hecho por un colaborador[amigo] mío (está solo en español, sin traducción al inglés)", "Outro script feito por um colaborador[amigo] meu (está só em espanhol, sem tradução para inglês)")
end)
__x(function()
LT("Customize rich text interface", "Interfaz para personalizar texto enriquecido", "Interface para personalizar texto rico")
end)
__x(function()
LT("Customize ur sign or spray texts using this interface", "Personaliza tus textos de sign o spray usando esta interfaz", "Personalize seus textos de sign ou spray usando esta interface")
end)
__x(function()
LT("Tagify", "Tagify", "Tagify")
end)
__x(function()
LT("Bypass every text u want to spray or sign", "Haz bypass a cualquier texto que quieras spray o sign", "Faça bypass em qualquer texto que queira spray ou sign")
end)
__x(function()
LT("Decal tool", "Decal tool", "Decal tool")
end)
__x(function()
LT("Spray every image u want, u need enlighten", "Haz spray de cualquier imagen que quieras, necesitas enlighten", "Faça spray de qualquer imagem que quiser, precisa de enlighten")
end)
__x(function()
LT("Command Brick interface", "Interfaz de Command Brick", "Interface de Command Brick")
end)
__x(function()
LT("Opens a interface to make a real functional button", "Abre una interfaz para crear un botón realmente funcional", "Abre uma interface para criar um botão realmente funcional")
end)
__x(function()
LT("Unanchor tool control", "Control de unanchor tool", "Controle de unanchor tool")
end)
__x(function()
LT("Control unanchored blocks with a tool", "Controla bloques sin anclar con un tool", "Controle blocos desancorados com um tool")
end)
__x(function()
LT("Legacy service 2", "Legacy Service 2", "Legacy Service 2")
end)
__x(function()
LT("A complement for Legacy Service[this will get deleted soon, all his content will be stay in Legacy Service", "Un complemento para Legacy Service [esto se eliminará pronto, todo su contenido se quedará en Legacy Service]", "Um complemento para Legacy Service [isto será removido em breve, todo o conteúdo ficará em Legacy Service]")
end)
__x(function()
LT("Crash Machine with bkit", "Crash Machine con bkit", "Crash Machine com bkit")
end)
__x(function()
LT("Crash machine using bkit", "Crash machine usando bkit", "Crash machine usando bkit")
end)
__x(function()
LT("Clear Json", "Limpiar Json", "Limpar Json")
LT("From Paste", "Desde el portapapeles", "Da área de transferência")
LT("Uses the newest JSON copied to your clipboard directly, skipping the textbox so long JSON never gets cut off", "Usa directamente el JSON más reciente que copiaste, sin pasar por la casilla de texto, así nunca se corta por ser muy largo", "Usa diretamente o JSON mais recente que você copiou, sem passar pela caixa de texto, assim nunca é cortado por ser muito longo")
LT("Search Roblox's marketplace for an image and tap it to turn it into pixel art and paste it into the JSON box automatically", "Busca una imagen en el marketplace de Roblox y tócala para convertirla en pixel art y pegarla automáticamente en la casilla de JSON", "Busque uma imagem no marketplace do Roblox e toque nela para transformá-la em pixel art e colá-la automaticamente na caixa de JSON")
LT("Search failed, try again", "La búsqueda falló, intenta de nuevo", "A pesquisa falhou, tente novamente")
LT("No results", "Sin resultados", "Sem resultados")
end)
__x(function()
LT("Clears the JSON textbox", "Limpia el cuadro de texto del JSON", "Limpa a caixa de texto do JSON")
end)
__x(function()
LT("Side to Side", "De lado a lado", "De lado a lado")
end)
__x(function()
LT("Bottom to Top", "De abajo hacia arriba", "De baixo para cima")
end)
__x(function()
LT("Rotate X 90°", "Rotar X 90°", "Girar X 90°")
end)
__x(function()
LT("Rotate Y 90°", "Rotar Y 90°", "Girar Y 90°")
end)
__x(function()
LT("Rotate Z 90°", "Rotar Z 90°", "Girar Z 90°")
end)
__x(function()
LT("Select Corners", "Seleccionar esquinas", "Selecionar cantos")
end)
__x(function()
LT("Tap two opposite corner bricks of a canvas that already exists. Corner 1 gets a red outline and corner 2 a green one", "Toca dos bricks de esquinas opuestas de un canvas que ya existe. La esquina 1 queda marcada en rojo y la esquina 2 en verde", "Toque dois bricks de cantos opostos de um canvas que já existe. O canto 1 fica marcado em vermelho e o canto 2 em verde")
end)
__x(function()
LT("Confirm Import", "Confirmar importación", "Confirmar importação")
end)
__x(function()
LT("Imports every brick between the two selected corners as a canvas you can paint", "Importa todos los bricks entre las dos esquinas seleccionadas como un canvas que puedes pintar", "Importa todos os bricks entre os dois cantos selecionados como um canvas que você pode pintar")
end)
__x(function()
LT("Start Canvas", "Iniciar Canvas", "Iniciar Canvas")
end)
__x(function()
LT("Start building the canvas", "Comienza a construir el canvas", "Começa a construir o canvas")
end)
__x(function()
LT("Stop Canvas", "Detener Canvas", "Parar Canvas")
end)
__x(function()
LT("Stop building the canvas", "Detiene la construcción del canvas", "Para a construção do canvas")
end)
__x(function()
LT("Continue Canvas", "Continuar Canvas", "Continuar Canvas")
end)
__x(function()
LT("Continues the last canvas from where it stopped after dying or pressing Stop", "Continúa el último canvas desde donde se quedó tras morir o presionar Stop", "Continua o último canvas de onde parou após morrer ou pressionar Stop")
end)
__x(function()
LT("Next Canvas", "Siguiente Canvas", "Próximo Canvas")
end)
__x(function()
LT("Switches to the next saved canvas", "Cambia al siguiente canvas guardado", "Muda para o próximo canvas salvo")
end)
__x(function()
LT("Previous Canvas", "Canvas anterior", "Canvas anterior")
end)
__x(function()
LT("Switches to the previous saved canvas", "Cambia al canvas guardado anterior", "Muda para o canvas salvo anterior")
end)
__x(function()
LT("Paint Method", "Método de pintura", "Método de pintura")
LT("Paint tool (bkit)", "Paint tool (bkit)", "Paint tool (bkit)")
LT("Paint method: ", "Método de pintura: ", "Método de pintura: ")
LT("PaintBucket gear", "Gear PaintBucket", "Gear PaintBucket")
LT("Switches between the PaintBucket gear and the bkit Paint tool (paints from anywhere, verifying and repainting each block)", "Alterna entre el gear PaintBucket y el Paint tool del bkit (pinta desde cualquier lugar, verificando y repintando cada bloque)", "Alterna entre o gear PaintBucket e a Paint tool do bkit (pinta de qualquer lugar, verificando e repintando cada bloco)")
end)
__x(function()
LT("Cycles between the Paint tool with teleport, the PaintBucket remote and the Paint aura (stands within range, no teleport per brick)", "Alterna entre el Paint tool con teletransporte, el remote de PaintBucket y el aura de pintura (se queda dentro del rango, sin teletransportarse por cada brick)", "Alterna entre a Paint tool com teleporte, o remote do PaintBucket e a aura de pintura (fica dentro do alcance, sem teleportar a cada brick)")
end)
__x(function()
LT("Paint Canvas", "Pintar Canvas", "Pintar Canvas")
end)
__x(function()
LT("Paints the saved canvas bricks using the pasted JSON with the selected paint method", "Pinta los bricks del canvas guardado usando el JSON pegado con el método de pintura seleccionado", "Pinta os bricks do canvas salvo usando o JSON colado com o método de pintura selecionado")
end)
__x(function()
LT("Paint Text", "Pintar texto", "Pintar texto")
end)
__x(function()
LT("Draws the text above as pixel art fitted to the canvas, with smaller letters and several lines if needed, keeping upper and lower case, then paints it", "Dibuja el texto de arriba como pixel art ajustado al canvas, con letras más pequeñas y varias líneas si hace falta, respetando mayúsculas y minúsculas, y luego lo pinta", "Desenha o texto acima como pixel art ajustado ao canvas, com letras menores e várias linhas se necessário, respeitando maiúsculas e minúsculas, e depois pinta")
end)
__x(function()
LT("Next Frame", "Siguiente frame", "Próximo frame")
end)
__x(function()
LT("Paints the next frame of the animation using the selected paint method", "Pinta el siguiente frame de la animación usando el método de pintura seleccionado", "Pinta o próximo frame da animação usando o método de pintura selecionado")
end)
__x(function()
LT("Previous Frame", "Frame anterior", "Frame anterior")
end)
__x(function()
LT("Paints the previous frame of the animation using the selected paint method", "Pinta el frame anterior de la animación usando el método de pintura seleccionado", "Pinta o frame anterior da animação usando o método de pintura selecionado")
end)
__x(function()
LT("Play Animation", "Reproducir animación", "Reproduzir animação")
end)
__x(function()
LT("Paints every frame in a loop using the fps from the JSON until you press Stop Paint", "Pinta cada frame en bucle usando los fps del JSON hasta que presiones Stop Paint", "Pinta cada frame em loop usando o fps do JSON até você pressionar Stop Paint")
end)
__x(function()
LT("Clear Canvas", "Limpiar Canvas", "Limpar Canvas")
end)
__x(function()
LT("Paints the whole saved canvas white using the selected paint method", "Pinta todo el canvas guardado de blanco usando el método de pintura seleccionado", "Pinta todo o canvas salvo de branco usando o método de pintura selecionado")
end)
__x(function()
LT("Stop Paint", "Detener pintura", "Parar pintura")
end)
__x(function()
LT("Stops painting and keeps the saved bricks and what is already painted", "Detiene la pintura y conserva los bricks guardados y lo que ya está pintado", "Para a pintura e mantém os bricks salvos e o que já foi pintado")
end)
__x(function()
LT("Mirror Image", "Espejar imagen", "Espelhar imagem")
end)
__x(function()
LT("Flips the image horizontally if it comes out reversed", "Voltea la imagen horizontalmente si sale al revés", "Inverte a imagem horizontalmente se sair ao contrário")
end)
__x(function()
LT("SAVE BUILD", "GUARDAR BUILD", "SALVAR BUILD")
end)
__x(function()
LT("Saves current bricks with the name entered above", "Guarda los bricks actuales con el nombre ingresado arriba", "Salva os bricks atuais com o nome inserido acima")
end)
__x(function()
LT("EXPORT SELECTED", "EXPORTAR SELECCIONADO", "EXPORTAR SELECIONADO")
end)
__x(function()
LT("Copies selected build JSON to clipboard", "Copia el JSON del build seleccionado al portapapeles", "Copia o JSON do build selecionado para a área de transferência")
end)
__x(function()
LT("IMPORT JSON", "IMPORTAR JSON", "IMPORTAR JSON")
end)
__x(function()
LT("Opens window to paste and import JSON", "Abre una ventana para pegar e importar JSON", "Abre uma janela para colar e importar JSON")
end)
__x(function()
LT("REFRESH BUILDS LIST", "ACTUALIZAR LISTA DE BUILDS", "ATUALIZAR LISTA DE BUILDS")
end)
__x(function()
LT("Reloads saved builds creating dynamic buttons", "Recarga los builds guardados creando botones dinámicos", "Recarrega os builds salvos criando botões dinâmicos")
end)
__x(function()
LT("LOAD SELECTED BUILD", "CARGAR BUILD SELECCIONADO", "CARREGAR BUILD SELECIONADO")
end)
__x(function()
LT("Starts building the last clicked build from list", "Empieza a construir el último build que seleccionaste de la lista", "Começa a construir o último build que você selecionou na lista")
end)
__x(function()
LT("STOP AUTOBUILD", "DETENER AUTOBUILD", "PARAR AUTOBUILD")
end)
__x(function()
LT("Stops current loading process immediately", "Detiene de inmediato el proceso de carga actual", "Para imediatamente o processo de carregamento atual")
end)
__x(function()
LT("SET OFFSET HERE", "ESTABLECER OFFSET AQUÍ", "DEFINIR OFFSET AQUI")
end)
__x(function()
LT("Uses current position as origin for future loads", "Usa tu posición actual como origen para las próximas cargas", "Usa sua posição atual como origem para os próximos carregamentos")
end)
__x(function()
LT("RESET OFFSET", "RESTABLECER OFFSET", "RESETAR OFFSET")
end)
__x(function()
LT("Resets origin to (0,0,0)", "Restablece el origen a (0,0,0)", "Reseta a origem para (0,0,0)")
end)
__x(function()
LT("OPTIMIZE ALL SAVES", "OPTIMIZAR TODOS LOS GUARDADOS", "OTIMIZAR TODOS OS SALVAMENTOS")
end)
__x(function()
LT("Reduces size of all JSON files", "Reduce el tamaño de todos los archivos JSON", "Reduz o tamanho de todos os arquivos JSON")
end)
__x(function()
LT("DELETE SELECTED SAVE", "ELIMINAR GUARDADO SELECCIONADO", "EXCLUIR SALVAMENTO SELECIONADO")
end)
__x(function()
LT("Deletes file of the last clicked build", "Elimina el archivo del último build que seleccionaste", "Exclui o arquivo do último build que você selecionou")
end)
__x(function()
LT("Color: White", "Color: Blanco", "Cor: Branco")
end)
__x(function()
LT("Select white color", "Selecciona el color blanco", "Selecione a cor branco")
end)
__x(function()
LT("Color: Red", "Color: Rojo", "Cor: Vermelho")
end)
__x(function()
LT("Select red color", "Selecciona el color rojo", "Selecione a cor vermelho")
end)
__x(function()
LT("Color: Blue", "Color: Azul", "Cor: Azul")
end)
__x(function()
LT("Select blue color", "Selecciona el color azul", "Selecione a cor azul")
end)
__x(function()
LT("Color: Green", "Color: Verde", "Cor: Verde")
end)
__x(function()
LT("Select green color", "Selecciona el color verde", "Selecione a cor verde")
end)
__x(function()
LT("Color: Black", "Color: Negro", "Cor: Preto")
end)
__x(function()
LT("Select black color", "Selecciona el color negro", "Selecione a cor preto")
end)
__x(function()
LT("Color: Yellow", "Color: Amarillo", "Cor: Amarelo")
end)
__x(function()
LT("Select yellow color", "Selecciona el color amarillo", "Selecione a cor amarelo")
end)
__x(function()
LT("Color: Cyan", "Color: Cian", "Cor: Ciano")
end)
__x(function()
LT("Select cyan color", "Selecciona el color cian", "Selecione a cor ciano")
end)
__x(function()
LT("Color: Purple", "Color: Morado", "Cor: Roxo")
end)
__x(function()
LT("Select purple color", "Selecciona el color morado", "Selecione a cor roxo")
end)
__x(function()
LT("Paint All Blocks", "Pintar todos los bloques", "Pintar todos os blocos")
end)
__x(function()
LT("Paint all blocks using PaintBucket", "Pinta todos los bloques usando PaintBucket", "Pinta todos os blocos usando PaintBucket")
end)
__x(function()
LT("Get PaintBucket Gear", "Obtener gear PaintBucket", "Obter gear PaintBucket")
end)
__x(function()
LT("Request PaintBucket gear via chat", "Pide el gear de PaintBucket por el chat", "Peça o gear do PaintBucket pelo chat")
end)
__x(function()
LT("Copy Job ID", "Copiar Job ID", "Copiar Job ID")
end)
__x(function()
LT("Copies server Job ID to clipboard", "Copia el Job ID del servidor al portapapeles", "Copia o Job ID do servidor para a área de transferência")
end)
__x(function()
LT("Copy Place ID", "Copiar Place ID", "Copiar Place ID")
end)
__x(function()
LT("Copies game Place ID to clipboard", "Copia el Place ID del juego al portapapeles", "Copia o Place ID do jogo para a área de transferência")
end)
__x(function()
LT("Rejoin Server", "Reunirse al servidor", "Reentrar no servidor")
end)
__x(function()
LT("Rejoin current server", "Vuelve a unirte al servidor actual", "Reentra no servidor atual")
end)
__x(function()
LT("Del Clones", "Eliminar clones", "Excluir clones")
end)
__x(function()
LT("Send delete clones command", "Envía el comando para eliminar clones", "Envia o comando para excluir clones")
end)
__x(function()
LT("Get Server Stats", "Obtener estadísticas del servidor", "Obter estatísticas do servidor")
end)
__x(function()
LT("Show current player count", "Muestra la cantidad actual de jugadores", "Mostra a quantidade atual de jogadores")
end)
__x(function()
LT("Find Players", "Buscar jugadores", "Buscar jogadores")
end)
__x(function()
LT("Scan and list all players", "Escanea y lista a todos los jugadores", "Escaneia e lista todos os jogadores")
end)
__x(function()
LT("Teleport to Player", "Teletransportar a jugador", "Teletransportar para jogador")
end)
__x(function()
LT("Teleport to random player", "Teletransporta a un jugador aleatorio", "Teletransporta para um jogador aleatório")
end)
__x(function()
LT("Get My Position", "Obtener mi posición", "Obter minha posição")
end)
__x(function()
LT("Get current player position", "Obtiene tu posición actual", "Obtém sua posição atual")
end)
__x(function()
LT("List All Players", "Listar todos los jugadores", "Listar todos os jogadores")
end)
__x(function()
LT("Get all player names", "Obtiene los nombres de todos los jugadores", "Obtém os nomes de todos os jogadores")
end)
__x(function()
LT("Click to select this build", "Toca para seleccionar este build", "Toque para selecionar este build")
end)
__x(function()
LT("Stop All Auras", "Detener todas las auras", "Parar todas as auras")
end)
__x(function()
LT("Turns off every aura of this group", "Desactiva todas las auras de este grupo", "Desativa todas as auras deste grupo")
end)
__x(function()
LT("Medieval[Default]", "Medieval [Predeterminado]", "Medieval [Padrão]")
end)
__x(function()
LT("Dark charcoal panels with dark metal borders and copper accents", "Paneles de carbón oscuro con bordes metálicos oscuros y detalles de cobre", "Painéis de carvão escuro com bordas metálicas escuras e detalhes de cobre")
end)
__x(function()
LT("Aqua", "Aqua", "Aqua")
end)
__x(function()
LT("Underwater look with bubbles, waves, light rays and glassy blue panels", "Aspecto submarino con burbujas, olas, rayos de luz y paneles azules de vidrio", "Visual subaquático com bolhas, ondas, raios de luz e painéis azuis de vidro")
end)
__x(function()
LT("Retro", "Retro", "Retrô")
end)
__x(function()
LT("Neon purple and magenta with VHS scanlines, tracking bar, glitches and tape overlay", "Morado y magenta neón con líneas de escaneo tipo VHS, barra de tracking, glitches y textura de cinta", "Roxo e magenta neon com linhas de scan estilo VHS, barra de tracking, glitches e textura de fita")
end)
__x(function()
LT("Wii", "Wii", "Wii")
end)
__x(function()
LT("Clean white and sky blue glossy panels with soft rounded corners and floating light orbs", "Paneles blancos y azul cielo brillantes, con esquinas suaves redondeadas y esferas de luz flotantes", "Painéis brancos e azul-céu brilhantes, com cantos suaves arredondados e esferas de luz flutuantes")
end)
__x(function()
LT("Dark Relax", "Relax oscuro", "Relax escuro")
end)
__x(function()
LT("Calm deep blue night mode with a slow aurora, twinkling stars, a soft moon and shooting stars", "Modo nocturno azul oscuro y tranquilo con una aurora lenta, estrellas titilantes, una luna suave y estrellas fugaces", "Modo noturno azul escuro e calmo com uma aurora lenta, estrelas cintilantes, uma lua suave e estrelas cadentes")
end)
__x(function()
LT("Cafeteria", "Cafetería", "Cafeteria")
end)
__x(function()
LT("Warm espresso and cream colors with a soft lamp glow and rising steam", "Colores cálidos de espresso y crema, con un suave brillo de lámpara y vapor que sube", "Cores quentes de espresso e creme, com um brilho suave de lâmpada e vapor subindo")
end)
__x(function()
LT("Realistic", "Realista", "Realista")
end)
__x(function()
LT("Frosted graphite glass with rain droplets, bokeh lights, a light beam with dust and soft shadows", "Vidrio grafito esmerilado con gotas de lluvia, luces bokeh, un haz de luz con polvo y sombras suaves", "Vidro grafite fosco com gotas de chuva, luzes bokeh, um feixe de luz com poeira e sombras suaves")
end)
__x(function()
LT("Send request to alt", "Enviar solicitud a la alt", "Enviar pedido para a alt")
end)
__x(function()
LT("View linked alts", "Ver alts vinculadas", "Ver alts vinculadas")
end)
__x(function()
LT("Unlink all", "Desvincular todas", "Desvincular todas")
end)
__x(function()
LT("TP alts", "TP alts", "TP alts")
LT("Join Me (bring alts into this server)", "Que se unan a mí (traer alts a este servidor)", "Entrar comigo (trazer alts para este servidor)")
LT("Copy Join Link (for mobile shortcuts)", "Copiar enlace para unirse (para atajos en celular)", "Copiar link para entrar (para atalhos no celular)")
LT("Copies a roblox:// link that opens this game directly from your phone's home screen or an automation app", "Copia un enlace roblox:// que abre este juego directo desde la pantalla de inicio de tu celular o una app de automatización", "Copia um link roblox:// que abre este jogo direto da tela inicial do seu celular ou de um app de automação")
LT("Teleports every linked alt into the exact server you are in right now, no manual joining needed", "Teletransporta a cada alt vinculada al servidor exacto en el que estás ahora, sin tener que unirlas a mano", "Teletransporta cada alt vinculada para o servidor exato em que você está agora, sem precisar entrar manualmente")
end)
__x(function()
LT("Bring (bring alts to me)", "Traer (traer alts hacia mí)", "Trazer (trazer alts até mim)")
end)
__x(function()
LT("Refresh canvas bricks", "Actualizar bricks del canvas", "Atualizar bricks do canvas")
end)
__x(function()
LT("Rescans the canvas including your alts' bricks", "Vuelve a escanear el canvas incluyendo los bricks de tus alts", "Reescaneia o canvas incluindo os bricks das suas alts")
end)
__x(function()
LT("Co-op Canvas", "Canvas cooperativo", "Canvas cooperativo")
end)
__x(function()
LT("Splits the canvas into column strips and every account builds one. Set size and options in the Canvas group first", "Divide el canvas en tiras de columnas y cada cuenta construye una. Antes configura el tamaño y las opciones en el grupo Canvas", "Divide o canvas em faixas de colunas e cada conta constrói uma. Antes configure o tamanho e as opções no grupo Canvas")
end)
__x(function()
LT("Co-op Auto Build", "Auto Build cooperativo", "Auto Build cooperativo")
end)
__x(function()
LT("Splits the selected build between all accounts. Alts don't need the file: you send each one its part", "Divide el build seleccionado entre todas las cuentas. Las alts no necesitan el archivo: tú les envías la parte de cada una", "Divide o build selecionado entre todas as contas. As alts não precisam do arquivo: você envia a parte de cada uma")
end)
__x(function()
LT("Stop Co-op", "Detener cooperativo", "Parar cooperativo")
end)
__x(function()
LT("Stop everything on alts", "Detiene todo en las alts", "Para tudo nas alts")
end)
__x(function()
LT("Spawn a Shadow block Bug Glitch", "Generar un glitch de bloque sombra", "Gerar um glitch de bloco sombra")
end)
__x(function()
LT("Spawns a black shadow block that makes the brightness glitch for players on max graphics", "Genera un bloque sombra negro que hace glitchear el brillo a los jugadores con gráficos al máximo", "Gera um bloco sombra preto que faz o brilho dar glitch nos jogadores com gráficos no máximo")
end)
__x(function()
LT("/Kick command", "Comando /Kick", "Comando /Kick")
end)
__x(function()
LT("Kick people using the crash method, needs bkit and enlighten", "Expulsa gente usando el método de crash, necesita bkit y enlighten", "Expulsa pessoas usando o método de crash, precisa de bkit e enlighten")
end)
__x(function()
LT("Anti Crash Machine Lag", "Anti lag de Crash Machine", "Anti lag de Crash Machine")
end)
__x(function()
LT("Removes overlapping bricks to reduce crash machine lag", "Elimina bricks superpuestos para reducir el lag de la crash machine", "Remove bricks sobrepostos para reduzir o lag da crash machine")
end)
__x(function()
LT("Crash machine with bkit v2", "Crash machine con bkit v2", "Crash machine com bkit v2")
end)
__x(function()
LT("Paint Spam in Terrain", "Spam de pintura en Terrain", "Spam de pintura em Terrain")
end)
__x(function()
LT("Spams the paint in the terrain", "Spamea la pintura en el terrain", "Spama a pintura no terrain")
end)
__x(function()
LT("Stop Paint Spam in terrain", "Detener spam de pintura en terrain", "Parar spam de pintura em terrain")
end)
__x(function()
LT("Stops the paint spam in the terrain", "Detiene el spam de pintura en el terrain", "Para o spam de pintura no terrain")
end)
__x(function()
LT("Toxify Aura", "Aura Toxify", "Aura Toxify")
end)
__x(function()
LT("Toxify aura", "Aura toxify", "Aura toxify")
end)
__x(function()
LT("Stop Toxify Aura", "Detener aura Toxify", "Parar aura Toxify")
end)
__x(function()
LT("Stops the toxify aura", "Detiene el aura toxify", "Para a aura toxify")
end)
__x(function()
LT("Advanced Paint", "Pintura avanzada", "Pintura avançada")
end)
__x(function()
LT("Advanced paint interface", "Interfaz de pintura avanzada", "Interface de pintura avançada")
end)
__x(function()
LT("Alternate Day Skybox", "Skybox de día alternativo", "Skybox de dia alternativo")
end)
__x(function()
LT("Neeeds enlighten", "Necesita enlighten", "Precisa de enlighten")
end)
__x(function()
LT("Needs enlighten", "Necesita enlighten", "Precisa de enlighten")
end)
__x(function()
LT("Alternate Night Skybox", "Skybox de noche alternativo", "Skybox de noite alternativo")
end)
__x(function()
LT("create platform", "crear plataforma", "criar plataforma")
end)
__x(function()
LT("Creates the stash platform", "Crea la plataforma de stash", "Cria a plataforma de stash")
end)
__x(function()
LT("Stash ur bkit", "Guarda tu bkit", "Guarde seu bkit")
end)
__x(function()
LT("Stash your bkit", "Guarda tu bkit", "Guarde seu bkit")
end)
__x(function()
LT("Tp to stash", "TP al stash", "TP para o stash")
end)
__x(function()
LT("Teleports to the stash", "Te teletransporta al stash", "Teletransporta para o stash")
end)
__x(function()
LT("ItaScript V2(By itakito)", "ItaScript V2 (por itakito)", "ItaScript V2 (por itakito)")
end)
__x(function()
LT("Third party script by itakito, the key is not provided", "Script de terceros hecho por itakito, la key no está incluida", "Script de terceiros feito por itakito, a key não é fornecida")
end)
__x(function()
LT("Copy Jobid", "Copiar Jobid", "Copiar Jobid")
end)
__x(function()
LT("Copies the job id", "Copia el job id", "Copia o job id")
end)
__x(function()
LT("Copy placeid", "Copiar placeid", "Copiar placeid")
end)
__x(function()
LT("Copies the place id", "Copia el place id", "Copia o place id")
end)
__x(function()
LT("SkyBox customize[Bkit needed]", "Personalizar SkyBox [Se necesita Bkit]", "Personalizar SkyBox [Precisa de Bkit]")
end)
__x(function()
LT("Skybox customize, needs bkit", "Personaliza el skybox, necesita bkit", "Personaliza o skybox, precisa de bkit")
end)
__x(function()
LT("Topbar", "Barra superior", "Barra superior")
end)
__x(function()
LT("Show a bar that opens each group as a draggable window", "Muestra una barra que abre cada grupo como una ventana que puedes arrastrar", "Mostra uma barra que abre cada grupo como uma janela arrastável")
end)
__x(function()
LT("Grief", "Grief", "Grief")
end)
__x(function()
LT("Grief in a radius of 200 studs using bkit", "Haz grief en un radio de 200 studs usando bkit", "Faça grief em um raio de 200 studs usando bkit")
end)
__x(function()
LT("Auto Abuse", "Auto Abuse", "Auto Abuse")
end)
__x(function()
LT("This starts abusing ur admin/enIighten, u need admin or enlighten", "Esto empieza a abusar de tu admin/enlighten, necesitas admin o enlighten", "Isto começa a abusar do seu admin/enlighten, precisa de admin ou enlighten")
end)
__x(function()
LT("Protect from gears", "Protegerse de gears", "Proteger-se de gears")
end)
__x(function()
LT("Protects ur server from dangerous gears using admin[u need it]", "Protege tu servidor de gears peligrosos usando admin [lo necesitas]", "Protege seu servidor de gears perigosos usando admin [você precisa dele]")
end)
__x(function()
LT("Paint Raid", "Raid de pintura", "Raid de pintura")
end)
__x(function()
LT("This spams paint", "Esto spamea pintura", "Isto spama pintura")
end)
__x(function()
LT("Unanchor Raid", "Raid de unanchor", "Raid de unanchor")
end)
__x(function()
LT("Unanchor everything using bkit", "Desancla todo usando bkit", "Desancora tudo usando bkit")
end)
__x(function()
LT("Build Aura spam", "Spam de aura de build", "Spam de aura de build")
end)
__x(function()
LT("Spams Build tool", "Spamea la Build tool", "Spama a Build tool")
end)
__x(function()
LT("Spam Paint [Beach]", "Spam de pintura [Beach]", "Spam de pintura [Beach]")
end)
__x(function()
LT("Spams the paint tool in the beach part of the map", "Spamea la paint tool en la parte de playa del mapa", "Spama a paint tool na parte de praia do mapa")
end)
__x(function()
LT("Paint spam (terrain)", "Spam de pintura (terrain)", "Spam de pintura (terrain)")
end)
__x(function()
LT("Spams paint tool in the terrain part", "Spamea la paint tool en la parte de terrain", "Spama a paint tool na parte de terrain")
end)
__x(function()
LT("Delete Aura", "Aura de delete", "Aura de delete")
end)
__x(function()
LT("Delete aura", "Aura de delete", "Aura de delete")
end)
__x(function()
LT("Delete Bypass", "Bypass de delete", "Bypass de delete")
end)
__x(function()
LT("Use delete tool without equiping it", "Usa el delete tool sin equiparlo", "Usa o delete tool sem equipá-lo")
end)
__x(function()
LT("Paint bypass", "Bypass de pintura", "Bypass de pintura")
end)
__x(function()
LT("use Paint tool without equiping it", "usa el Paint tool sin equiparlo", "usa a Paint tool sem equipá-la")
end)
__x(function()
LT("Shape Bypass", "Bypass de shape", "Bypass de shape")
end)
__x(function()
LT("use shape tool without equiping it", "usa el shape tool sin equiparlo", "usa o shape tool sem equipá-lo")
end)
__x(function()
LT("Shovel Bypass", "Bypass de shovel", "Bypass de shovel")
end)
__x(function()
LT("use shovel tool without equiping it", "usa el shovel tool sin equiparlo", "usa o shovel tool sem equipá-lo")
end)
__x(function()
LT("Anti Maptide Nan", "Anti Maptide Nan", "Anti Maptide Nan")
end)
__x(function()
LT("Anti Maptide nan", "Anti Maptide nan", "Anti Maptide nan")
end)
__x(function()
LT("Anti Jail", "Anti Jail", "Anti Jail")
end)
__x(function()
LT("Anti KnockBack", "Anti KnockBack", "Anti KnockBack")
end)
__x(function()
LT("Anti Ragdoll", "Anti Ragdoll", "Anti Ragdoll")
end)
__x(function()
LT("Anti RagDoll", "Anti RagDoll", "Anti RagDoll")
end)
__x(function()
LT("Anti Teleport", "Anti Teleport", "Anti Teleport")
end)
__x(function()
LT("Anti Vampire", "Anti Vampire", "Anti Vampire")
end)
__x(function()
LT("Prevent Enlighten Drop", "Prevenir drop de Enlighten", "Prevenir drop de Enlighten")
end)
__x(function()
LT("Prevent enlighten Drop", "Prevenir drop de enlighten", "Prevenir drop de enlighten")
end)
__x(function()
LT("Anti AFK", "Anti AFK", "Anti AFK")
end)
__x(function()
LT("Anti Fling", "Anti Fling", "Anti Fling")
end)
__x(function()
LT("Anti Freeze", "Anti Freeze", "Anti Freeze")
end)
__x(function()
LT("Protects u from freeze!", "¡Te protege de quedar freeze!", "Te protege de ficar freeze!")
end)
__x(function()
LT("Anti Void Fall", "Anti caída al vacío", "Anti queda no vazio")
end)
__x(function()
LT("Protects u from falling", "Te protege de caer", "Te protege de cair")
end)
__x(function()
LT("Anti Visuals", "Anti Visuals", "Anti Visuals")
end)
__x(function()
LT("Anti Glitch", "Anti Glitch", "Anti Glitch")
end)
__x(function()
LT("Make u Unglitched Automatic", "Te deja sin glitch de forma automática", "Te deixa sem glitch automaticamente")
end)
__x(function()
LT("Griefs in a radius of 200 studs", "Hace grief en un radio de 200 studs", "Faz grief em um raio de 200 studs")
end)
__x(function()
LT("Build Aura Spam", "Spam de aura de build", "Spam de aura de build")
end)
__x(function()
LT("Spams the build tool in a aura", "Spamea la build tool en un aura", "Spama a build tool em uma aura")
end)
__x(function()
LT("Anti Blind", "Anti Blind", "Anti Blind")
end)
__x(function()
LT("Anti Blind UI", "Interfaz Anti Blind", "Interface Anti Blind")
end)
__x(function()
LT("Anti Bkit Breaker", "Anti Bkit Breaker", "Anti Bkit Breaker")
end)
__x(function()
LT("Anti freeze", "Anti freeze", "Anti freeze")
end)
__x(function()
LT("Anti Blur", "Anti Blur", "Anti Blur")
end)
__x(function()
LT("Anti blur", "Anti blur", "Anti blur")
end)
__x(function()
LT("Anti Colorless", "Anti Colorless", "Anti Colorless")
end)
__x(function()
LT("Anti Fog", "Anti Fog", "Anti Fog")
end)
__x(function()
LT("Anti Toxify", "Anti Toxify", "Anti Toxify")
end)
__x(function()
LT("Chunks", "Chunks", "Chunks")
end)
__x(function()
LT("Build the canvas in square chunks that adapt to the width and height", "Construye el canvas en chunks cuadrados que se adaptan al ancho y alto", "Constrói o canvas em chunks quadrados que se adaptam à largura e altura")
end)
__x(function()
LT("Fast Mode", "Modo rápido", "Modo rápido")
LT("Canvas build method: Normal", "Método de construcción del canvas: Normal", "Método de construção do canvas: Normal")
LT("Canvas Build Method", "Método de construcción del canvas", "Método de construção do canvas")
LT("Normal teleports to every single brick while building. Aura stands in the middle of a reach sized area and builds everything there from one spot (same as turning Fast Mode on)", "Normal se teletransporta a cada brick mientras construye. Aura se queda en medio de un área del tamaño de tu alcance y construye todo desde un solo lugar (es lo mismo que activar Fast Mode)", "Normal teletransporta para cada brick enquanto constrói. Aura fica no meio de uma área do tamanho do seu alcance e constrói tudo a partir de um só lugar (é o mesmo que ativar o Fast Mode)")
end)
__x(function()
LT("Always looks for the fastest route: stands in the middle of reach sized tiles and places every brick of the tile from one spot, shrinking the tiles on its own if bricks are missing. Works with or without Chunks", "Siempre busca la ruta más rápida: se para en medio de tiles del tamaño de tu alcance y coloca cada brick del tile desde un solo punto, reduciendo los tiles por su cuenta si faltan bricks. Funciona con o sin Chunks", "Sempre busca a rota mais rápida: fica no meio de tiles do tamanho do seu alcance e coloca cada brick do tile a partir de um só ponto, reduzindo os tiles sozinho se faltarem bricks. Funciona com ou sem Chunks")
end)
__x(function()
LT("Detail Bricks", "Bricks de detalle", "Bricks de detalhe")
end)
__x(function()
LT("On: detail bricks (1 stud, finest canvas). Off: normal bricks (4 studs, bigger pixels)", "Activado: bricks de detalle (1 stud, canvas más fino). Desactivado: bricks normales (4 studs, pixeles más grandes)", "Ativado: bricks de detalhe (1 stud, canvas mais fino). Desativado: bricks normais (4 studs, pixels maiores)")
end)
__x(function()
LT("Server Mode Save", "Guardado en modo servidor", "Salvamento em modo servidor")
end)
__x(function()
LT("ON: Scans all server models. OFF: Only your local bricks.", "ACTIVADO: escanea todos los models del servidor. DESACTIVADO: solo tus bricks locales.", "ATIVADO: escaneia todos os models do servidor. DESATIVADO: apenas seus bricks locais.")
end)
__x(function()
LT("Teleport While Building", "Teletransportarse al construir", "Teletransportar ao construir")
LT("Build method: Normal", "Método de construcción: Normal", "Método de construção: Normal")
LT("Build Method", "Método de construcción", "Método de construção")
LT("Normal teleports to every block. Aura stays put and builds any block already within reach, only moving when needed", "Normal se teletransporta a cada bloque. Aura se queda quieto y construye cualquier bloque que ya esté a su alcance, moviéndose solo cuando hace falta", "Normal teletransporta para cada bloco. Aura fica parado e constrói qualquer bloco que já esteja ao seu alcance, movendo-se só quando necessário")
end)
__x(function()
LT("Apply Colors", "Aplicar colores", "Aplicar cores")
end)
__x(function()
LT("Random Paint Loop", "Bucle de pintura aleatoria", "Loop de pintura aleatória")
end)
__x(function()
LT("Anti Gravity", "Anti gravedad", "Anti gravidade")
end)
__x(function()
LT("Keeps the gravity at its normal value", "Mantiene la gravedad en su valor normal", "Mantém a gravidade no seu valor normal")
end)
__x(function()
LT("Anti Drag", "Anti arrastre", "Anti arraste")
end)
__x(function()
LT("Prevents other players from dragging you", "Evita que otros jugadores te arrastren", "Evita que outros jogadores te arrastem")
end)
__x(function()
LT("Anti Invisible", "Anti invisible", "Anti invisível")
end)
__x(function()
LT("Asks to reset you when your body gets invisible", "Te pide reiniciarte cuando tu cuerpo se vuelve invisible", "Pede para te resetar quando seu corpo fica invisível")
end)
__x(function()
LT("Anti Stun", "Anti stun", "Anti stun")
end)
__x(function()
LT("Asks to untackle you when you get stunned", "Te pide liberarte cuando quedas stuneado", "Pede para te soltar quando você fica stunado")
end)
__x(function()
LT("Anti Farlands", "Anti Farlands", "Anti Farlands")
end)
__x(function()
LT("Brings you back to the map if you get flung too far away", "Te trae de vuelta al mapa si sales volando muy lejos", "Te traz de volta ao mapa se você for lançado muito longe")
end)
__x(function()
LT("Anti Cursed", "Anti Cursed", "Anti Cursed")
end)
__x(function()
LT("Disables the cursed lighting effects", "Desactiva los efectos de iluminación cursed", "Desativa os efeitos de iluminação cursed")
end)
__x(function()
LT("Noclip", "Noclip", "Noclip")
end)
__x(function()
LT("Walk through blocks and walls", "Camina a través de bloques y paredes", "Caminhe através de blocos e paredes")
end)
__x(function()
LT("Rainbow Terrain", "Terrain arcoíris", "Terrain arco-íris")
end)
__x(function()
LT("Rainbow Aura also paints the terrain and ground parts", "El aura arcoíris también pinta el terrain y las partes del suelo", "A aura arco-íris também pinta o terrain e as partes do chão")
end)
__x(function()
LT("Day/Night Cycle", "Ciclo de día y noche", "Ciclo de dia e noite")
end)
__x(function()
LT("Smoothly cycles day and night overriding the game", "Alterna suavemente entre día y noche anulando al juego", "Alterna suavemente entre dia e noite substituindo o jogo")
end)
__x(function()
LT("Show Legacy Users", "Mostrar usuarios de Legacy", "Mostrar usuários de Legacy")
end)
__x(function()
LT("Shows a card over players using Legacy Service in this server", "Muestra una tarjeta sobre los jugadores que usan Legacy Service en este servidor", "Mostra um cartão sobre os jogadores que usam Legacy Service neste servidor")
end)
__x(function()
LT("Show Me To Others", "Mostrarme a otros", "Mostrar-me para outros")
end)
__x(function()
LT("Lets other Legacy Service users see the card over your head", "Deja que otros usuarios de Legacy Service vean la tarjeta sobre tu cabeza", "Permite que outros usuários do Legacy Service vejam o cartão sobre sua cabeça")
end)
__x(function()
LT("Connect (alt or controller)", "Conectar (alt o controlador)", "Conectar (alt ou controlador)")
end)
__x(function()
LT("Turn it on in ALL accounts. Alts will see the accept popup.", "Actívalo en TODAS las cuentas. Las alts verán el popup para aceptar.", "Ative em TODAS as contas. As alts verão o popup para aceitar.")
end)
__x(function()
LT("Trail (alt train)", "Trail (tren de alts)", "Trail (trem de alts)")
end)
__x(function()
LT("Each alt follows the previous one; the first follows you", "Cada alt sigue a la anterior; la primera te sigue a ti", "Cada alt segue a anterior; a primeira te segue")
end)
__x(function()
LT("Trail Dance (/e dance2)", "Trail Dance (/e dance2)", "Trail Dance (/e dance2)")
end)
__x(function()
LT("Alts slide to you with a tween while playing the dance2 emote", "Las alts se deslizan hacia ti con un tween mientras hacen la emote dance2", "As alts deslizam até você com um tween enquanto fazem a emote dance2")
end)
__x(function()
LT("Auto Donate (;donate to me)", "Auto Donate (;donate to me)", "Auto Donate (;donate to me)")
end)
__x(function()
LT("Each alt donates the amount to you when its leaderboard Time reaches that number", "Cada alt te dona la cantidad cuando su Time del leaderboard llega a ese número", "Cada alt te doa a quantidade quando o Time do leaderboard dela chega a esse número")
end)
__x(function()
LT("Optimize alts", "Optimizar alts", "Otimizar alts")
end)
__x(function()
LT("Alts only: black screen, 3D rendering off, low FPS cap, decorations removed from workspace. Turn off to restore everything", "Solo alts: pantalla negra, render 3D desactivado, límite de fps bajo, decoraciones eliminadas del workspace. Desactívalo para restaurar todo", "Apenas alts: tela preta, renderização 3D desativada, limite de fps baixo, decorações removidas do workspace. Desative para restaurar tudo")
end)
__x(function()
LT("Include me in co-op", "Incluirme en el cooperativo", "Incluir-me no cooperativo")
end)
__x(function()
LT("ON: you also build your own part. OFF: only the alts build", "ACTIVADO: tú también construyes tu propia parte. DESACTIVADO: solo construyen las alts", "ATIVADO: você também constrói sua própria parte. DESATIVADO: só as alts constroem")
end)
__x(function()
LT("Use alts' bricks in canvas", "Usar los bricks de las alts en el canvas", "Usar os bricks das alts no canvas")
end)
__x(function()
LT("The canvas (paint, text, etc.) also takes the bricks your linked alts placed", "El canvas (pintura, texto, etc.) también toma los bricks que colocaron tus alts vinculadas", "O canvas (pintura, texto, etc.) também considera os bricks colocados pelas suas alts vinculadas")
end)
__x(function()
LT("Build Speed", "Velocidad de construcción", "Velocidade de construção")
end)
__x(function()
LT("Resize Wait", "Espera de redimensionado", "Espera de redimensionamento")
end)
__x(function()
LT("History Max", "Historial máximo", "Histórico máximo")
end)
__x(function()
LT("Walk Speed", "Velocidad al caminar", "Velocidade ao caminhar")
end)
__x(function()
LT("Set your character walk speed", "Establece la velocidad al caminar de tu personaje", "Define a velocidade de caminhada do seu personagem")
end)
__x(function()
LT("Jump Power", "Fuerza de salto", "Força do pulo")
end)
__x(function()
LT("Set your character jump power", "Establece la fuerza de salto de tu personaje", "Define a força do pulo do seu personagem")
end)
__x(function()
LT("Aura Range", "Alcance del aura", "Alcance da aura")
end)
__x(function()
LT("Cube radius around you affected by the auras", "Radio cúbico a tu alrededor afectado por las auras", "Raio cúbico ao seu redor afetado pelas auras")
end)
__x(function()
LT("Aura Speed", "Velocidad del aura", "Velocidade da aura")
end)
__x(function()
LT("Blocks processed per second by each aura", "Bloques procesados por segundo por cada aura", "Blocos processados por segundo por cada aura")
end)
__x(function()
LT("Cycle Speed", "Velocidad del ciclo", "Velocidade do ciclo")
end)
__x(function()
LT("In game hours per real second", "Horas del juego por segundo real", "Horas do jogo por segundo real")
end)
__x(function()
LT("Canvas width", "Ancho del canvas", "Largura do canvas")
end)
__x(function()
LT("Width...", "Ancho...", "Largura...")
end)
__x(function()
LT("Canvas height", "Alto del canvas", "Altura do canvas")
end)
__x(function()
LT("Height...", "Alto...", "Altura...")
end)
__x(function()
LT("Paste the JSON code from the pixel art website here", "Pega aquí el código JSON de la página de pixel art", "Cole aqui o código JSON do site de pixel art")
end)
__x(function()
LT("JSON here", "JSON aquí", "JSON aqui")
end)
__x(function()
LT("Text to paint as pixel art on the canvas. Keeps upper and lower case and shrinks the letters and uses several lines if it does not fit", "Texto para pintar como pixel art en el canvas. Respeta mayúsculas y minúsculas, achica las letras y usa varias líneas si no cabe", "Texto para pintar como pixel art no canvas. Respeita maiúsculas e minúsculas, diminui as letras e usa várias linhas se não couber")
end)
__x(function()
LT("Text to draw", "Texto a dibujar", "Texto a desenhar")
end)
__x(function()
LT("Save Name", "Nombre para guardar", "Nome para salvar")
end)
__x(function()
LT("Enter build name to save...", "Ingresa el nombre del build para guardar...", "Digite o nome do build para salvar...")
end)
__x(function()
LT("Alt username", "Usuario de la alt", "Usuário da alt")
end)
__x(function()
LT("TP: target player (empty = me)", "TP: jugador objetivo (vacío = yo)", "TP: jogador alvo (vazio = eu)")
end)
__x(function()
LT("Time amount (e.g. 40)", "Cantidad de Time (ej. 40)", "Quantidade de Time (ex. 40)")
end)
__x(function()
LT("Main🌐", "Principal🌐", "Principal🌐")
end)
__x(function()
LT("Chat💬", "Chat💬", "Chat💬")
end)
__x(function()
LT("Raid🧨", "Raid🧨", "Raid🧨")
end)
__x(function()
LT("Chat🧨", "Chat🧨", "Chat🧨")
end)
__x(function()
LT("Tools⚒️", "Tools⚒️", "Tools⚒️")
end)
__x(function()
LT("Crash Machine💥", "Crash Machine💥", "Crash Machine💥")
end)
__x(function()
LT("Crash machines💥", "Crash machines💥", "Crash machines💥")
end)
__x(function()
LT("Bypass Tools🔨", "Bypass Tools🔨", "Bypass Tools🔨")
end)
__x(function()
LT("Antis🛡", "Antis🛡", "Antis🛡")
end)
__x(function()
LT("Nostalgia🚬", "Nostalgia🚬", "Nostalgia🚬")
end)
__x(function()
LT("Enlighten Stash📥", "Enlighten Stash📥", "Enlighten Stash📥")
end)
__x(function()
LT("Unanchor Abuse📀", "Unanchor Abuse📀", "Unanchor Abuse📀")
end)
__x(function()
LT("Local Player👤", "Jugador Local👤", "Jogador Local👤")
end)
__x(function()
LT("Canvas📜", "Canvas📜", "Canvas📜")
end)
__x(function()
LT("Building🏗", "Construcción🏗", "Construção🏗")
end)
__x(function()
LT("Gears🚧", "Gears🚧", "Gears🚧")
end)
__x(function()
LT("Utils⛏️", "Utilidades⛏️", "Utilidades⛏️")
LT("Search...", "Buscar...", "Pesquisar...")
LT("Auto Rejoin", "Reingreso automático", "Reentrada automática")
LT("Rejoins this server if a teleport fails (kick, crash or connection loss)", "Vuelve a entrar a este servidor si un teletransporte falla (kick, crash o caída de conexión)", "Reentra neste servidor se um teletransporte falhar (kick, crash ou queda de conexão)")
end)
__x(function()
LT("Utilidades⛏️", "Utilidades⛏️", "Utilidades⛏️")
end)
__x(function()
LT("Customize🖌", "Personalizar🖌", "Personalizar🖌")
end)
__x(function()
LT("Griefing💣", "Griefing💣", "Griefing💣")
end)
__x(function()
LT("Extras🛒", "Extras🛒", "Extras🛒")
end)
__x(function()
LT("Extras", "Extras", "Extras")
end)
__x(function()
LT("Themes📚", "Temas📚", "Temas📚")
end)
__x(function()
LT("Auras🌀", "Auras🌀", "Auras🌀")
end)
__x(function()
LT("World🌅", "Mundo🌅", "Mundo🌅")
end)
__x(function()
LT("Users🌐", "Usuarios🌐", "Usuários🌐")
end)
__x(function()
LT("Skybox🌌", "Skybox🌌", "Skybox🌌")
end)
__x(function()
LT("Alt Manager🤖", "Gestor de Alts🤖", "Gerenciador de Alts🤖")
LT("Chess (Canvas)", "Ajedrez (Canvas)", "Xadrez (Canvas)")
LT("Play chess on an 8x8 Canvas using your body and chat commands", "Juega ajedrez en un Canvas de 8x8 usando tu cuerpo y comandos en el chat", "Jogue xadrez em um Canvas de 8x8 usando seu corpo e comandos no chat")
LT("Join as White", "Unirse como Blancas", "Entrar como Brancas")
LT("Registers you as the White player", "Te registra como el jugador de Blancas", "Registra você como o jogador das Brancas")
LT("Join as Black", "Unirse como Negras", "Entrar como Pretas")
LT("Replace White with Bot", "Reemplazar Blancas con el bot", "Substituir Brancas pelo bot")
LT("Hands control of White over to the bot, mid-game or before starting", "Le pasa el control de las Blancas al bot, a mitad de partida o antes de empezar", "Passa o controle das Brancas para o bot, no meio da partida ou antes de começar")
LT("Replace Black with Bot", "Reemplazar Negras con el bot", "Substituir Pretas pelo bot")
LT("Hands control of Black over to the bot, mid-game or before starting", "Le pasa el control de las Negras al bot, a mitad de partida o antes de empezar", "Passa o controle das Pretas para o bot, no meio da partida ou antes de começar")
LT("Registers you as the Black player", "Te registra como el jugador de Negras", "Registra você como o jogador das Pretas")
LT("White player name (if controlling from another client)", "Nombre del jugador de Blancas (si controlas desde otro cliente)", "Nome do jogador das Brancas (se estiver controlando de outro cliente)")
LT("Black player name (if controlling from another client)", "Nombre del jugador de Negras (si controlas desde otro cliente)", "Nome do jogador das Pretas (se estiver controlando de outro cliente)")
LT("Set Players From Boxes", "Asignar jugadores desde las casillas", "Definir jogadores pelas caixas")
LT("Use this on the host client to assign White/Black by username instead of joining yourself", "Usa esto en el cliente anfitrión para asignar Blancas/Negras por nombre de usuario en vez de unirte tú mismo", "Use isto no cliente anfitrião para atribuir Brancas/Pretas por nome de usuário em vez de entrar você mesmo")
LT("Start Chess (needs an 8x8+ Canvas)", "Iniciar ajedrez (necesita Canvas 8x8 o más grande)", "Iniciar xadrez (precisa de Canvas 8x8 ou maior)")
LT("Build and select a square canvas at least 8x8 first (Start Canvas, 30x30 or more makes the pieces much easier to see), then press this to turn it into a chessboard", "Primero construye y selecciona un canvas cuadrado de al menos 8x8 (Start Canvas, 30x30 o más hace que las piezas se vean mucho mejor), luego presiona esto para convertirlo en un tablero de ajedrez", "Primeiro construa e selecione um canvas quadrado de pelo menos 8x8 (Start Canvas, 30x30 ou mais faz as peças ficarem muito mais fáceis de ver), depois pressione isto para transformá-lo em um tabuleiro de xadrez")
LT("Reset Board", "Reiniciar tablero", "Reiniciar tabuleiro")
LT("Stop Chess", "Detener ajedrez", "Parar xadrez")
end)
__x(function()
LT("Control your alts (they must accept the request)", "Controla tus alts (deben aceptar la solicitud)", "Controle suas alts (elas precisam aceitar o pedido)")
end)
__x(function()
LT("📂Normal Server", "📂Servidor Normal", "📂Servidor Normal")
end)
__x(function()
LT("💼OG Server", "💼Servidor OG", "💼Servidor OG")
end)
__x(function()
LT("🛒Extras", "🛒Extras", "🛒Extras")
end)
__x(function()
LT("⚙️Settings", "⚙️Ajustes", "⚙️Configurações")
end)
__x(function()
LT("Paint: no saved canvas", "Pintura: no hay canvas guardado", "Pintura: nenhum canvas salvo")
end)
__x(function()
LT("Link", "Enlace", "Link")
end)
__x(function()
LT("Controls", "Controles", "Controles")
end)
__x(function()
LT("Auto Donate", "Auto Donate", "Auto Donate")
end)
__x(function()
LT("Performance", "Rendimiento", "Desempenho")
end)
__x(function()
LT("Co-op Mode", "Modo cooperativo", "Modo cooperativo")
end)
__x(function()
LT("Language", "Idioma", "Idioma")
end)
__x(function()
LT("Choose the language of Legacy Service. Changes apply immediately", "Elige el idioma de Legacy Service. Los cambios se aplican al instante", "Escolha o idioma do Legacy Service. As mudanças se aplicam na hora")
end)
__x(function()
LT("Current language: English", "Idioma actual: English", "Idioma atual: English")
end)
__x(function()
LT("Auto Build: idle", "Auto Build: en espera", "Auto Build: parado")
end)
__x(function()
LT("Bottom-Up Order", "Orden de abajo hacia arriba", "Ordem de baixo para cima")
end)
__x(function()
LT("Builds the layers from the bottom up so every block has support", "Construye las capas de abajo hacia arriba para que cada bloque tenga soporte", "Constrói as camadas de baixo para cima para que cada bloco tenha suporte")
end)
__x(function()
LT("Skip Existing Bricks", "Omitir bricks existentes", "Pular bricks existentes")
end)
__x(function()
LT("Does not rebuild standard bricks that are already in place", "No vuelve a construir los bricks estándar que ya están en su lugar", "Não reconstrói os bricks padrão que já estão no lugar")
end)
__x(function()
LT("Verify and Repair", "Verificar y reparar", "Verificar e reparar")
end)
__x(function()
LT("After building, checks for missing standard bricks and places them again", "Al terminar, busca bricks estándar que falten y los vuelve a colocar", "Ao terminar, procura bricks padrão que faltam e os coloca novamente")
end)
__x(function()
LT("Gear ID (e.g. 18474459)", "ID del gear (ej. 18474459)", "ID do gear (ex. 18474459)")
end)
__x(function()
LT("The gear ID that gets requested with ;Gear me", "El ID del gear que se pide con ;Gear me", "O ID do gear que é pedido com ;Gear me")
end)
__x(function()
LT("Gear name", "Nombre del gear", "Nome do gear")
end)
__x(function()
LT("The name shown on the button of the saved gear", "El nombre que se muestra en el botón del gear guardado", "O nome mostrado no botão do gear salvo")
end)
__x(function()
LT("Gears: ready", "Gears: listo", "Gears: pronto")
end)
__x(function()
LT("Save Gear", "Guardar gear", "Salvar gear")
end)
__x(function()
LT("Saves the gear permanently with that name. It stays after running the script again", "Guarda el gear de forma permanente con ese nombre. Se queda aunque vuelvas a ejecutar el script", "Salva o gear permanentemente com esse nome. Continua mesmo se você executar o script de novo")
end)
__x(function()
LT("Delete Saved Gear", "Eliminar gear guardado", "Excluir gear salvo")
end)
__x(function()
LT("Deletes the saved gear whose name is written in the name box", "Elimina el gear guardado cuyo nombre está escrito en la casilla del nombre", "Exclui o gear salvo cujo nome está escrito na caixa de nome")
end)
__x(function()
LT("Saved Gears", "Gears guardados", "Gears salvos")
end)
__x(function()
LT("Side Stacking", "Apilado por el lado", "Empilhamento lateral")
end)
__x(function()
LT("When a block has the same size as an already built one and touches it, builds it on the side of that block so the size and properties are copied. Turns itself off if the server does not accept it", "Cuando un bloque tiene el mismo tamaño que uno ya construido y lo toca, lo construye sobre el lado de ese bloque para que se copien el tamaño y las propiedades. Se desactiva solo si el servidor no lo acepta", "Quando um bloco tem o mesmo tamanho de um já construído e encosta nele, constrói no lado desse bloco para copiar o tamanho e as propriedades. Se desativa sozinho se o servidor não aceitar")
end)
__x(function()
LT("Approach Shape Faces", "Acercarse a las caras del shape", "Aproximar-se das faces do shape")
end)
__x(function()
LT("Moves next to the face being shaped so long blocks never go out of reach", "Se mueve junto a la cara que se está modificando para que los bloques largos nunca queden fuera de alcance", "Move-se para junto da face que está sendo modificada para que blocos longos nunca fiquem fora de alcance")
end)
__x(function()
LT("Fling Detector", "Detector de fling", "Detector de fling")
end)
__x(function()
LT("Reports players moving too fast by sending ;noclip with their name in the chat", "Reporta a los jugadores que se mueven demasiado rápido enviando ;noclip con su nombre en el chat", "Reporta jogadores que se movem rápido demais enviando ;noclip com o nome deles no chat")
end)
__x(function()
LT("Fling Speed", "Velocidad de fling", "Velocidade de fling")
end)
__x(function()
LT("Speed in studs per second that counts as a fling", "Velocidad en studs por segundo que cuenta como fling", "Velocidade em studs por segundo que conta como fling")
end)
local LegacyLangFolder
__x(function()
LegacyLangFolder = "LegacyService"
end)
local LegacyLangFile
__x(function()
LegacyLangFile = "LegacyService/Language.txt"
end)
local CurrentLang
__x(function()
CurrentLang = "en"
end)
__x(function()
pcall(function()
if isfile and isfile(LegacyLangFile) then
local saved = readfile(LegacyLangFile)
if saved == "es" or saved == "pt" or saved == "en" then
CurrentLang = saved
end
end
end)
end)
local function Lt(text)
if not text or CurrentLang == "en" then
return text
end
local entry = LangDict[text]
if entry then
return entry[CurrentLang] or text
end
return text
end
local LangRegistry
__x(function()
LangRegistry = {}
end)
local SearchIndex
__x(function()
SearchIndex = {}
end)
local GroupList
__x(function()
GroupList = {}
end)
local function LReg(inst, field, key, group)
if inst and key then
LangRegistry[#LangRegistry + 1] = { inst = inst, field = field, key = key }
if group then
SearchIndex[#SearchIndex + 1] = { inst = inst, field = field, key = key, group = group }
end
end
end
local function LRegGroup(frame, key)
if frame and key then
GroupList[#GroupList + 1] = { frame = frame, key = key }
end
end
local function ApplySearch(query)
query = tostring(query or ""):lower()
if query == "" then
for _, g in ipairs(GroupList) do
pcall(function()
if g.frame and g.frame.Parent then
g.frame.Visible = true
end
end)
end
return
end
local matched = {}
for _, g in ipairs(GroupList) do
local titleText = tostring(Lt(g.key) or "")
if titleText:lower():find(query, 1, true) then
matched[g.frame] = true
end
end
for _, e in ipairs(SearchIndex) do
if not matched[e.group] then
local ok, shown = pcall(function()
return e.inst and e.inst[e.field]
end)
if ok and shown and tostring(shown):lower():find(query, 1, true) then
matched[e.group] = true
end
end
end
for _, g in ipairs(GroupList) do
pcall(function()
if g.frame and g.frame.Parent then
g.frame.Visible = matched[g.frame] == true
end
end)
end
end
local function LApplyAll()
for _, r in ipairs(LangRegistry) do
pcall(function()
if r.inst and r.inst.Parent then
r.inst[r.field] = Lt(r.key)
end
end)
end
end
local function SaveLang(value)
CurrentLang = value
pcall(function()
if writefile then
pcall(function()
if isfolder and not isfolder(LegacyLangFolder) and makefolder then
makefolder(LegacyLangFolder)
end
end)
writefile(LegacyLangFile, value)
end
end)
LApplyAll()
end
local tabChangeSound
__x(function()
tabChangeSound = Instance.new("Sound")
end)
__x(function()
tabChangeSound.SoundId = "rbxassetid://82125543037296"
end)
__x(function()
tabChangeSound.Volume = 0.5
end)
__x(function()
tabChangeSound.Parent = workspace
end)
local buttonClickSound
__x(function()
buttonClickSound = Instance.new("Sound")
end)
__x(function()
buttonClickSound.SoundId = "rbxassetid://17208396156"
end)
__x(function()
buttonClickSound.Volume = 0.5
end)
__x(function()
buttonClickSound.Parent = workspace
end)
__x(function()
Library.Theme = {
Background = Color3.fromRGB(28,28,31),
Secondary = Color3.fromRGB(34,34,37),
Element = Color3.fromRGB(50,50,54),
Border = Color3.fromRGB(70,66,64),
Text = Color3.fromRGB(242,236,226),
SubText = Color3.fromRGB(172,164,155),
Accent = Color3.fromRGB(176,112,84),
ToggleOff = Color3.fromRGB(58,58,62),
AccentHover = Color3.fromRGB(204,136,100),
GroupBackground = Color3.fromRGB(24,24,27)
}
end)
__x(function()
Library.Settings = {
Blur = true,
BlurSize = 8,
Transparency = 0.04,
CornerRadius = 14,
AnimationSpeed = 0.18,
Tooltip = true,
TooltipMaxWidth = 600,
Topbar = false,
PopupWidth = 300,
TopbarKey = Enum.KeyCode.RightShift
}
end)
__x(function()
Library.Flags = {}
end)
local function Tween(obj, info, props)
if not obj or not obj.Parent then
return nil
end
local t = TweenService:Create(obj, info, props)
t:Play()
return t
end
local function Anim(obj, props, speed)
return Tween(
obj,
TweenInfo.new(
speed or Library.Settings.AnimationSpeed,
Enum.EasingStyle.Quart,
Enum.EasingDirection.Out
),
props
)
end
local function Spring(obj, props)
return Tween(
obj,
TweenInfo.new(
0.24,
Enum.EasingStyle.Back,
Enum.EasingDirection.Out
),
props
)
end
local function safeCallback(callback, ...)
if callback then
pcall(callback, ...)
end
end
local function corner(obj, radius)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, radius or Library.Settings.CornerRadius)
c.Parent = obj
return c
end
local function stroke(obj, color, thickness)
local s = Instance.new("UIStroke")
s.Color = Color3.fromRGB(255,255,255)
s.Thickness = (thickness or 1) + 1
s.Transparency = 0
s.Parent = obj
local metal = Instance.new("UIGradient")
metal.Rotation = 90
metal.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(84,80,78)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(26,26,29)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(4,4,6))
})
metal.Parent = s
return s
end
local function surfaceGradient(obj)
local g = Instance.new("UIGradient")
g.Rotation = 90
g.Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(138,138,146))
g.Parent = obj
return g
end
local function innerBevel(obj)
local rim = Instance.new("Frame")
rim.Name = "Bevel"
rim.BackgroundTransparency = 1
rim.BorderSizePixel = 0
rim.Active = false
rim.Size = UDim2.new(1,-6,1,-6)
rim.Position = UDim2.new(0,3,0,3)
rim.ZIndex = obj.ZIndex
rim.Parent = obj
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,7)
c.Parent = rim
local s = Instance.new("UIStroke")
s.Color = Color3.fromRGB(255,255,255)
s.Thickness = 1
s.Transparency = 0.45
s.Parent = rim
local g = Instance.new("UIGradient")
g.Rotation = 90
g.Color = ColorSequence.new(Color3.fromRGB(92,88,86), Color3.fromRGB(10,10,12))
g.Parent = s
return rim
end
local function sinkApply(obj, sunk, speed)
speed = speed or 0.08
local depth = obj:GetAttribute("SinkDepth") or 3
local padding = obj:FindFirstChild("SinkPad")
if not padding then
padding = Instance.new("UIPadding")
padding.Name = "SinkPad"
padding.Parent = obj
end
Anim(padding,{PaddingTop = UDim.new(0, sunk and depth or 0)},speed)
local grad = obj:FindFirstChildOfClass("UIGradient")
if grad then
Anim(grad,{Rotation = sunk and 270 or 90},speed)
end
local outline = obj:FindFirstChildOfClass("UIStroke")
local outlineGrad = outline and outline:FindFirstChildOfClass("UIGradient")
if outlineGrad then
Anim(outlineGrad,{Rotation = sunk and 270 or 90},speed)
end
local bevel = obj:FindFirstChild("Bevel")
local bevelStroke = bevel and bevel:FindFirstChildOfClass("UIStroke")
local bevelGrad = bevelStroke and bevelStroke:FindFirstChildOfClass("UIGradient")
if bevelGrad then
Anim(bevelGrad,{Rotation = sunk and 270 or 90},speed)
end
end
local function sinkPress(obj, pressed, speed)
sinkApply(obj, pressed or obj:GetAttribute("Sunk") == true, speed)
end
local function setSunk(obj, sunk, speed, depth)
if depth then
obj:SetAttribute("SinkDepth", depth)
end
obj:SetAttribute("Sunk", sunk)
sinkApply(obj, sunk, speed)
end
local function buttonAnimation(button, normalColor, hoverColor)
local pressedAt = 0
button:SetAttribute("SinkDepth", 4)
local function releaseSink()
local stamp = pressedAt
task.delay(math.max(0, 0.14 - (tick() - pressedAt)), function()
if pressedAt == stamp then
sinkPress(button,false,0.14)
end
end)
end
button.MouseEnter:Connect(function()
Anim(button,{
Size = UDim2.new(1,0,0,35)
},0.12)
end)
button.MouseLeave:Connect(function()
releaseSink()
Anim(button,{
Size = UDim2.new(1,0,0,34)
},0.14)
end)
button.MouseButton1Down:Connect(function()
pressedAt = tick()
sinkPress(button,true,0.05)
Anim(button,{
Size = UDim2.new(1,-4,0,32)
},0.07)
end)
button.MouseButton1Up:Connect(function()
releaseSink()
Anim(button,{
Size = UDim2.new(1,0,0,35)
},0.1)
end)
end
__x(function()
function Library:CreateWindow(options)
options = options or {}
local Window = {}
Window.Tabs = {}
Window.Groups = {}
Window.CurrentTab = nil
Window.Open = true
local gui = Instance.new("ScreenGui")
gui.Name = options.Name or "Library"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local placedInCoreGui = pcall(function()
gui.Parent = game:GetService("CoreGui")
end)
if not placedInCoreGui then
pcall(function()
local lp = game:GetService("Players").LocalPlayer
gui.Parent = lp:WaitForChild("PlayerGui", 10)
end)
end
Window.Gui = gui
if Library.Settings.Blur then
local blur = Instance.new("BlurEffect")
blur.Name = "LibraryBlur"
blur.Size = Library.Settings.BlurSize
blur.Parent = Lighting
Window.Blur = blur
end
local windowSize = options.Size or UDim2.new(0,500,0,340)
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = windowSize
main.Position = UDim2.new(0.5,0,0.5,0)
main.AnchorPoint = Vector2.new(0.5,0.5)
main.BackgroundColor3 = Library.Theme.Background
main.BackgroundTransparency = Library.Settings.Transparency
main.BorderSizePixel = 0
main.Parent = gui
corner(main)
stroke(main,Library.Theme.Border,2)
surfaceGradient(main)
Window.Main = main
local top = Instance.new("Frame")
top.Name = "TopBar"
top.Size = UDim2.new(1,0,0,42)
top.BackgroundColor3 = Library.Theme.Secondary
top.BorderSizePixel = 0
top.Parent = main
corner(top)
surfaceGradient(top)
local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1,0,0,12)
topFix.Position = UDim2.new(0,0,1,-12)
topFix.BackgroundColor3 = Library.Theme.Secondary
topFix.BorderSizePixel = 0
topFix.Parent = top
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-170,1,0)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundTransparency = 1
title.Text = options.Title or options.Name or "Library"
title.TextColor3 = Library.Theme.Text
title.TextSize = 17
title.Font = Enum.Font.Garamond
title.TextXAlignment = Enum.TextXAlignment.Center
title.Parent = top
local searchBox = Instance.new("TextBox")
searchBox.Name = "GlobalSearch"
searchBox.Size = UDim2.new(0,150,0,26)
searchBox.Position = UDim2.new(1,-160,0.5,-13)
searchBox.BackgroundColor3 = Library.Theme.Background
searchBox.BackgroundTransparency = 0.1
searchBox.TextColor3 = Library.Theme.Text
searchBox.PlaceholderText = Lt("Search...")
searchBox.PlaceholderColor3 = Library.Theme.SubText
searchBox.Font = Enum.Font.Garamond
searchBox.TextSize = 14
searchBox.ClearTextOnFocus = false
searchBox.Text = ""
searchBox.ZIndex = 5
searchBox.Parent = top
corner(searchBox,6)
stroke(searchBox,Library.Theme.Border,1)
local searchPad = Instance.new("UIPadding")
searchPad.PaddingLeft = UDim.new(0,8)
searchPad.PaddingRight = UDim.new(0,8)
searchPad.Parent = searchBox
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
ApplySearch(searchBox.Text)
end)
LReg(searchBox, "PlaceholderText", "Search...")
local tabs = Instance.new("ScrollingFrame")
tabs.Name = "Tabs"
tabs.Size = UDim2.new(0,120,1,-42)
tabs.Position = UDim2.new(0,0,0,42)
tabs.BackgroundColor3 = Library.Theme.Secondary
tabs.BorderSizePixel = 0
tabs.ScrollBarThickness = 2
tabs.ScrollBarImageColor3 = Library.Theme.Border
tabs.AutomaticCanvasSize = Enum.AutomaticSize.Y
tabs.CanvasSize = UDim2.new(0,0,0,0)
tabs.Parent = main
local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding = UDim.new(0,5)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabs
local tabPadding = Instance.new("UIPadding")
tabPadding.PaddingTop = UDim.new(0,8)
tabPadding.PaddingBottom = UDim.new(0,8)
tabPadding.PaddingLeft = UDim.new(0,7)
tabPadding.PaddingRight = UDim.new(0,7)
tabPadding.Parent = tabs
local pages = Instance.new("Frame")
pages.Name = "Pages"
pages.Size = UDim2.new(1,-120,1,-42)
pages.Position = UDim2.new(0,120,0,42)
pages.BackgroundTransparency = 1
pages.Parent = main
local tooltip = Instance.new("Frame")
tooltip.Name = "Tooltip"
tooltip.BackgroundColor3 = Library.Theme.Secondary
tooltip.BackgroundTransparency = 0.02
tooltip.BorderSizePixel = 0
tooltip.Visible = false
tooltip.ZIndex = 1000
tooltip.Parent = gui
corner(tooltip,10)
stroke(tooltip,Library.Theme.Border,1)
local tooltipText = Instance.new("TextLabel")
tooltipText.BackgroundTransparency = 1
tooltipText.Position = UDim2.new(0,9,0,7)
tooltipText.TextColor3 = Library.Theme.Text
tooltipText.Font = Enum.Font.Code
tooltipText.TextSize = 13
tooltipText.TextWrapped = true
tooltipText.TextXAlignment = Enum.TextXAlignment.Left
tooltipText.TextYAlignment = Enum.TextYAlignment.Top
tooltipText.ZIndex = 1001
tooltipText.Parent = tooltip
Window.Tooltip = tooltip
local tooltipConnection
local tooltipToken = 0
local function hideTooltip()
tooltipToken += 1
if tooltipConnection then
tooltipConnection:Disconnect()
tooltipConnection = nil
end
if not tooltip.Visible then
return
end
Anim(tooltip,{
BackgroundTransparency = 1
},0.1)
Anim(tooltipText,{
TextTransparency = 1
},0.1)
task.delay(0.11,function()
if tooltip and tooltip.Parent then
tooltip.Visible = false
end
end)
end
local function showTooltip(text,target)
if not Library.Settings.Tooltip then
return
end
if not text or tostring(text) == "" then
return
end
tooltipToken += 1
local currentToken = tooltipToken
if tooltipConnection then
tooltipConnection:Disconnect()
tooltipConnection = nil
end
text = tostring(Lt(text))
local paddingX = 18
local paddingY = 14
local minWidth = 60
local maxWidth = Library.Settings.TooltipMaxWidth or 600
local rawSize = TextService:GetTextSize(
text,
13,
Enum.Font.Code,
Vector2.new(10000,10000)
)
local width = math.clamp(
rawSize.X + paddingX,
minWidth,
maxWidth
)
local wrappedSize = TextService:GetTextSize(
text,
13,
Enum.Font.Code,
Vector2.new(width - paddingX,10000)
)
local height = math.max(
30,
wrappedSize.Y + paddingY
)
tooltip.Size = UDim2.new(
0,
math.ceil(width),
0,
math.ceil(height)
)
tooltipText.Size = UDim2.new(
1,
-paddingX,
1,
-paddingY
)
tooltipText.Text = text
tooltipText.TextTransparency = 1
local position
if target then
local targetPos = target.AbsolutePosition
local targetSize = target.AbsoluteSize
local camera = workspace.CurrentCamera
local viewport = camera and camera.ViewportSize or Vector2.new(1000,700)
local x = targetPos.X + targetSize.X + 8
local y = targetPos.Y
if x + width > viewport.X then
x = targetPos.X - width - 8
end
if x < 5 then
x = 5
end
if y + height > viewport.Y then
y = viewport.Y - height - 8
end
if y < 5 then
y = 5
end
position = UDim2.new(
0,
math.floor(x),
0,
math.floor(y)
)
else
local mouse = UserInputService:GetMouseLocation()
position = UDim2.new(
0,
mouse.X + 14,
0,
mouse.Y + 14
)
end
tooltip.Position = position
tooltip.Visible = true
tooltip.BackgroundTransparency = 1
Anim(tooltip,{
BackgroundTransparency = 0.02
},0.12)
Anim(tooltipText,{
TextTransparency = 0
},0.12)
if not target then
tooltipConnection = UserInputService.InputChanged:Connect(function(input)
if currentToken ~= tooltipToken then
return
end
if input.UserInputType == Enum.UserInputType.MouseMovement then
local mouse = UserInputService:GetMouseLocation()
tooltip.Position = UDim2.new(
0,
mouse.X + 14,
0,
mouse.Y + 14
)
end
end)
end
end
local function addTooltip(target,info)
if not info then
return
end
target.MouseEnter:Connect(function()
showTooltip(info,target)
end)
target.MouseLeave:Connect(function()
hideTooltip()
end)
target.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Touch then
showTooltip(info,target)
local token = tooltipToken
task.delay(1.8,function()
if token == tooltipToken then
hideTooltip()
end
end)
end
end)
end
local draggingMain = false
local dragInput
local dragStart
local startPos
top.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
draggingMain = true
dragStart = input.Position
startPos = main.Position
end
end)
top.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
UserInputService.InputChanged:Connect(function(input)
if draggingMain and input == dragInput then
local delta = input.Position - dragStart
main.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
draggingMain = false
end
end)
local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0,42,0,42)
toggleButton.Position = UDim2.new(0,15,0.5,-21)
toggleButton.BackgroundColor3 = Library.Theme.Element
toggleButton.Text = "×"
toggleButton.TextColor3 = Library.Theme.SubText
toggleButton.TextSize = 22
toggleButton.Font = Enum.Font.Garamond
toggleButton.AutoButtonColor = false
toggleButton.BorderSizePixel = 0
toggleButton.Parent = gui
corner(toggleButton,12)
stroke(toggleButton,Library.Theme.Border,1)
surfaceGradient(toggleButton)
innerBevel(toggleButton)
local buttonDragging = false
local buttonDragInput
local buttonDragStart
local buttonStartPos
toggleButton.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
buttonDragging = true
buttonDragStart = input.Position
buttonStartPos = toggleButton.Position
buttonDragInput = input
end
end)
toggleButton.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
buttonDragInput = input
end
end)
UserInputService.InputChanged:Connect(function(input)
if buttonDragging and input == buttonDragInput then
local delta = input.Position - buttonDragStart
toggleButton.Position = UDim2.new(
buttonStartPos.X.Scale,
buttonStartPos.X.Offset + delta.X,
buttonStartPos.Y.Scale,
buttonStartPos.Y.Offset + delta.Y
)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
buttonDragging = false
end
end)
toggleButton.MouseEnter:Connect(function()
if not buttonDragging then
Spring(toggleButton,{
BackgroundColor3 = Library.Theme.ToggleOff,
TextColor3 = Library.Theme.Text,
Size = UDim2.new(0,45,0,45)
})
end
end)
toggleButton.MouseLeave:Connect(function()
Anim(toggleButton,{
BackgroundColor3 = Library.Theme.Element,
TextColor3 = Library.Theme.SubText,
Size = UDim2.new(0,42,0,42)
},0.14)
end)
toggleButton.MouseButton1Down:Connect(function()
Anim(toggleButton,{
Size = UDim2.new(0,38,0,38)
},0.07)
end)
local windowClosed = false
local windowTween
local clickStartPosition
toggleButton.MouseButton1Down:Connect(function()
clickStartPosition = toggleButton.Position
end)
toggleButton.MouseButton1Click:Connect(function()
if windowClosed then
windowClosed = false
if windowTween then
windowTween:Cancel()
end
main.Visible = true
main.Size = UDim2.new(
windowSize.X.Scale,
windowSize.X.Offset,
0,
0
)
main.BackgroundTransparency = 1
if Window.Blur then
Window.Blur.Enabled = true
end
toggleButton.Text = "×"
toggleButton.TextSize = 22
windowTween = Tween(
main,
TweenInfo.new(
0.28,
Enum.EasingStyle.Back,
Enum.EasingDirection.Out
),
{
Size = windowSize,
BackgroundTransparency = Library.Settings.Transparency
}
)
return
end
windowClosed = true
hideTooltip()
if windowTween then
windowTween:Cancel()
end
if Window.Blur then
Window.Blur.Enabled = false
end
toggleButton.Text = "≡"
toggleButton.TextSize = 20
windowTween = Tween(
main,
TweenInfo.new(
0.22,
Enum.EasingStyle.Back,
Enum.EasingDirection.In
),
{
Size = UDim2.new(
windowSize.X.Scale,
windowSize.X.Offset,
0,
0
),
BackgroundTransparency = 1
}
)
windowTween.Completed:Connect(function()
if windowClosed then
main.Visible = false
main.BackgroundTransparency = Library.Settings.Transparency
end
end)
end)
toggleButton.MouseButton1Up:Connect(function()
Anim(toggleButton,{
Size = UDim2.new(0,42,0,42)
},0.1)
end)
local HEADER_H = 34
local POPUP_W = Library.Settings.PopupWidth or 300
local TAIL = 126
local DARK = Color3.fromRGB(14, 14, 16)
local popupEntries = {}
local groupEntries = {}
local popupZ = 20
local openCounter = 0
local groupOrder = 0
local TB = {
Horizontal = false,
Names = false,
Locked = false,
Dock = "Left",
Scale = 1,
Opacity = 1,
Enabled = Library.Settings.Topbar == true
}
local GROUP_ICONS = {
["main"] = "compass", ["chat"] = "chat", ["raid"] = "dynamite", ["tools"] = "hammer",
["crash machine"] = "bolt", ["bypass tools"] = "key", ["antis"] = "shield",
["nostalgia"] = "cassette", ["enlighten stash"] = "gem", ["unanchor abuse"] = "chain",
["local player"] = "person", ["canvas"] = "palette", ["building"] = "bricks",
["gears"] = "cog", ["utils"] = "pickaxe", ["customize"] = "sparkle",
["griefing"] = "skull", ["extras"] = "gift", ["themes"] = "contrast",
["auras"] = "aura", ["world"] = "globe", ["users"] = "users", ["topbar"] = "sliders", ["skybox"] = "aura"
}
local ICONS = {
compass = {
".......KK.......",
"....KKKWWKKK....",
"...KWWWLLWWWK...",
"..KWLLDDDDLAWK..",
".KWLLDDDDAALLWK.",
".KWLDDDDAAADLMK.",
".KWDDDAAAADDDMK.",
"KWLDDDWKKADDDLWK",
"KWLDDWWKKDDDDLMK",
".KWDWWWWDDDDDMK.",
".KWLWWDDDDDDLMK.",
".KWWLDDDDDDLLMK.",
"..KWLLDDDDLLMK..",
"...KWMMLLMMMK...",
"....KKKWMKKK....",
".......KK......."
},
chat = {
"............KKK.",
"..KKKKKKKKKKCCCK",
".KWWWWWWWWWCAAAC",
"KWLLLLLLLLLCAAAB",
"KWLLLLLLLLLLCBBK",
"KWLLKKLKKLKKLLMK",
"KWLLKKLKKLKKLLMK",
"KWLLLLLLLLLLLLMK",
"KWLLLLLLLLLLLLMK",
"KWLLLLLLLLLLLLMK",
".KWLLLMMMMMMMMK.",
"..KWLMKKKKKKKK..",
"..KWMK..........",
"..KWK...........",
"...K............",
"................"
},
dynamite = {
"..........K.K...",
".........KCKWK..",
".......KKDDWWWK.",
"......KDDKKKWKCK",
"...KKKDKK.KCKCK.",
"..KLLLLLLK.K.K..",
"..KLDDDDDK......",
"..KCCCCCCK......",
".KCAAAAAACK.....",
".KWWWWWWWWK.....",
".KWLLLLLLMK.....",
".KWMMMMMMMK.....",
".KCAAAAAABK.....",
".KCAAAAAABK.....",
"..KCBBBBBK......",
"...KKKKKK......."
},
hammer = {
"................",
".KKKKKKKKKKKK...",
"KWWWWWWWWWWMMK..",
"KWLLLLLLLLLMDMK.",
"KWLLLLLLLLLMDK..",
"KWLLLLLLLLLMDK..",
"KWMMMMMMMMMMK...",
".KKKKKKLMDKK....",
"......KLMDK.....",
"......KLMDK.....",
"......KLMDK.....",
"......KCCCK.....",
"......KCABK.....",
"......KCABK.....",
"......KCBBK.....",
".......KKK......"
},
bolt = {
"................",
"........K.......",
".......KCK......",
"......KCBK......",
".....KCABK......",
"....KCAABKKKKK..",
"...KCAAAACCCCCK.",
"..KCAAAAAAAABK..",
".KCBBBBAAAABK...",
"..KKKKKCAABK....",
".....KCAABK.....",
".....KCABK......",
".....KCBK.......",
".....KCK........",
"......K.........",
"................"
},
key = {
"................",
"................",
"................",
"...KKKK.........",
"..KWWWWK........",
".KWLLLLWKKKKKKK.",
"KWLLWLLLWWWWWWWK",
"KWLLKKLLWLLLLLMK",
"KWLLKKLLWMMMMMMK",
"KWLLLLLLMKKWWKWK",
".KWLLLLMK.KWMKWK",
"..KWMMMK..KWMKWK",
"...KKKK....KK.K.",
"................",
"................",
"................"
},
shield = {
".KKKKKKKKKKKKK..",
"KWWWWWWWWWWWWWK.",
"KWLLLLLLLLLLLMK.",
"KWLMMMMMMMMMLMK.",
"KWLMDDDCCDDKLMK.",
"KWLMDDDCBDDKLMK.",
"KWLMCCCCCCCCLMK.",
"KWLMCBBBBBBBLMK.",
".KWLMDDCBDDKLMK.",
"..KWLMDCBDKLMK..",
"...KWLMCBKLMK...",
"....KWLCBLMK....",
".....KWLLMK.....",
"......KWMK......",
".......KK.......",
"................"
},
cassette = {
"................",
".KKKKKKKKKKKKKK.",
"KLLLLLLLLLLLLLLK",
"LMLLLLLLLLLLLLML",
"LMLLLDDLLLDDLLMD",
"LMLLDWDDLDWDDLMD",
"LMLLDDDDLDDDDLMD",
"LMLLLDDLLLDDLLMD",
"LMLLLLLLLLLLLLMD",
"LMMMDDDDDDDDMMMD",
"LMMMDKKDDKKDMMMD",
"LMMMDKKDDKKDMMMD",
"LMMMDDDDDDDDMMMD",
"KLDDDDDDDDDDDDDK",
".KKKKKKKKKKKKKK.",
"................"
},
gem = {
"....KKKKKKKK....",
"...KWWWWWWWWK...",
"..KWCCACCACCWK..",
"..KWCCACCACCAK..",
".KWCCACCCCACCWK.",
"KWAAAAAAAAAAAAWK",
"KCCCCBCCCCBCCCCK",
".KCAABAAAABAABK.",
"..KCAABAABAABK..",
"...KCABAABABK...",
"...KCAABBABK....",
"....KCAAAABK....",
".....KCAABK.....",
"......KCBK......",
".......KK.......",
"................"
},
chain = {
"................",
"..........KKKK..",
"........KKWWWWK.",
".......KWWMMLMK.",
"......KWLMKKWMK.",
"......KWMK.KWMK.",
"....KKWMLLKWMK..",
"...KLLWMMDWLMK..",
"..KLMDWLWWMMK...",
"..KLDKWMMMKK....",
".KLDK.KLDK......",
".KLDKKLMDK......",
".KLMLLDDK.......",
".KLDDDKK........",
"..KKKK..........",
"................"
},
person = {
"................",
"......KKKK......",
".....KWWWWK.....",
"....KWLLLLWK....",
"....KWLLLLMK....",
"....KWLLLLMK....",
"....KWLLLLMK....",
".....KWMMMK.....",
"...KKKKKKKKK....",
"..KLLLLLLLLLK...",
".KLMMMMMMMMMLK..",
"KLMMMMMMMMMMDK..",
"KLMMMMMMMMMMDK..",
"KLDDDDDDDDDDDK..",
".KKKKKKKKKKKK...",
"................"
},
palette = {
"................",
"................",
".....KKKKKK.....",
"...KKWWWWWWKK...",
"..KWWLCCLLBBWK..",
".KWLLLCCLLBBLWK.",
".KWLALLLLLLLLMK.",
"KWLAAALLLLLLLLWK",
"KWLLALLLLLLLLLMK",
"KWLLLLLLLLKLLLMK",
".KWLLLLLLKKKLMK.",
".KWLLLLLLKKKLMK.",
"..KWMLLLLLLMMK..",
"...KKWMMMMMKK...",
".....KKKKKK.....",
"................"
},
bricks = {
"................",
".KKKKKKKKKKKKKK.",
"KCCCCCCDCCCCCCCK",
"KCAAAABDCAAAAABK",
"KCBBBBBDCBBBBBBK",
"KDDDDDDDDDDDDDDK",
"KCCCDCCCCCCDCCCK",
"KCABDCAAAABDCABK",
"KCBBDCBBBBBDCBBK",
"KDDDDDDDDDDDDDDK",
"KCCCCCCDCCCCCCCK",
"KCAAAABDCAAAAABK",
"KCBBBBBDCBBBBBBK",
"KDDDDDDDDDDDDDDK",
".KKKKKKKKKKKKKK.",
"................"
},
cog = {
"......KKKK......",
"..KKKKWWWWKKKK..",
".KWWWKWLLMKWWWK.",
".KWLMKWLLMKWLMK.",
".KWMLWLLLLWLMMK.",
".KKKWLLLLLLMKKK.",
"KWWWLLLKKLLLWWWK",
"KWLLLLKDDKLLLLMK",
"KWLLLLKDDKLLLLMK",
"KWMMLLLKKLLLMMMK",
".KKKWLLLLLLMKKK.",
".KWWLMLLLLMLWWK.",
".KWLMKWLLMKWLMK.",
".KWMMKWLLMKWMMK.",
"..KKKKWMMMKKKK..",
"......KKKK......"
},
pickaxe = {
"................",
"................",
"................",
"..KKKKK.........",
".KWWWWWKK.......",
".KWLLLLWWK......",
"..KWMMMLLWK.....",
"...KKKKWAAWK....",
".....KLMAALWK...",
"....KLMDKWLMK...",
"...KLMDK.KWLWK..",
"..KLMDK..KWLMK..",
".KLMDK...KWLMK..",
"KLMDK....KWMMK..",
"LMDK......KKK...",
"KLK............."
},
sparkle = {
"......KWK.......",
"......KWK....K..",
"......KWK...KAK.",
".....KWLWK.KAAAK",
".....KWLMK..KAK.",
"...KKWLLLWKK.K..",
"KKKWWLLLLLWWKKK.",
"WWWLLLLLLLLLWWWK",
"KKKWMLLLLLMMKKK.",
"...KKWLLLMKK....",
".....KWLMK......",
"..K..KWLMK......",
".KAK..KWK.......",
"KAAAK.KWK.......",
".KAK..KWK.......",
"..K....K........"
},
skull = {
"......KKKK......",
"....KKWWWWKK....",
"...KWWLLLLWWK...",
"..KWLLLLLLLLWK..",
"..KWLLLLLLLLMK..",
"..KWLKKLLKKLMK..",
".KWLKKKLLKKKLWK.",
"..KWKKKLLKKKMK..",
"..KWLKLLLLKLMK..",
"..KWLLLKKLLLMK..",
"...KWLLLLLLMK...",
"...KWLKLKLKMK...",
"...KWLKLKLKMK...",
"...KWMMMMMMMK...",
"....KKKKKKKK....",
"................"
},
gift = {
"....KKK..KKK....",
"...KWWWKKWWWK...",
"..KWLMLWWLMLWK..",
"..KWMKWWWMKWMK..",
".KKWMKWWWMKWMKK.",
"KWWWWWMWWWWMWWWK",
"KWCCCCCWLCCCCCAK",
"KWCCCCCWLCCCCCAK",
"KWAAAAAWLAAAAAAK",
".KCAAAAWLAAAABK.",
".KCAAAAWLAAAABK.",
".KCAAAAWLAAAABK.",
".KCAAAAWLAAAABK.",
".KCAAAAWLAAAABK.",
".KCBBBBWLBBBBBK.",
"..KKKKKKKKKKKK.."
},
contrast = {
"................",
".....KKKKKK.....",
"...KKWWWMMMKK...",
"..KWWLLMMDDMMK..",
"..KWLLLMMDDDKK..",
".KWLLLLMMDDDDMK.",
".KWLLLLMMDDDDK..",
".KWLLLLMMDDDDK..",
".KWLLLLMMDDDDK..",
".KWLLLLMMDDDDK..",
".KWLLLLMMDDDDK..",
"..KWLLLMMDDDK...",
"..KWMLLMMDDKK...",
"...KKWMMMKK.....",
".....KKKK.......",
"................"
},
aura = {
".......KK.......",
"....KKKBBKKK....",
"...KBBBBBBBBK...",
"..KBBKKAAKKBBK..",
".KBBKAAAAAAKBBK.",
".KBKAAKKKKAAKBK.",
".KBKAKKWWKKAKBK.",
"KBBAAKWCCWKAABBK",
"KBBAAKWCCAKAABBK",
".KBKAKKWAKKAKBK.",
".KBKAAKKKKAAKBK.",
".KBBKAAAAAAKBBK.",
"..KBBKKAAKKBBK..",
"...KBBBBBBBBK...",
"....KKKBBKKK....",
".......KK......."
},
globe = {
"................",
".....KKKKKK.....",
"...KKLDDDDLKK...",
"..KLLMDMMDMLLK..",
"..KLDWDDDDDDDK..",
".KLMWDMMMMDMMLK.",
".KLMMDMMMMDMMDK.",
".KDDDDDDDDDDDDK.",
".KLMMDMMMMDMMDK.",
".KLMMDMMMMDMMDK.",
".KLMMDMMMMDMMDK.",
"..KLDDDDDDDDDK..",
"..KLDMDMMDMDDK..",
"...KKLDDDDDKK...",
".....KKKKKK.....",
"................"
},
users = {
"................",
"...........K....",
"...KKKKK.KKLKK..",
"..KKWWWKKLLMLLK.",
"..KWLLLWKLMMMDK.",
"..KWLLLMKLMMMDK.",
"..KWLLLMKKLDDK..",
"..KWMLLMKKKKK...",
"..KKKWMKKLLLLK..",
".KKWWLLWKKMMMLK.",
"KKWLLLLLWKKMMMLK",
"KWLLLLLLLWKMMMDK",
"KWLLLLLLLMKMMMDK",
"KWMMMMMMMMKDDDDK",
"KKKKKKKKKKKKKKK.",
"................"
},
sliders = {
"................",
"....KKK.........",
".KKKWWWKKKKKKKK.",
"KMMWLLLWMMMMMMMK",
".KKWLLLMKKKKKKK.",
"...KWMMK.KKKK...",
".KKKKKKKKCCCCKK.",
"KMMMMMMMMCAABMMK",
".KKKKKKKKCAABKK.",
"........KCBBBK..",
".....KKK.KKKK...",
".KKKKWWWKKKKKKK.",
"KMMMWLLLWMMMMMMK",
".KKKWLLLMKKKKKK.",
"....KWMMK.......",
".....KKK........"
},
close = {
"................",
"..KK.......KK...",
".KWWK.....KWWK..",
".KWLWK...KWLMK..",
"..KWLWK.KWLLMK..",
"...KWLWKWLLMK...",
"....KWLWLLMK....",
".....KWLLMK.....",
"....KWLLLMK.....",
"...KWLLMMLWK....",
"..KWLLMKKWLWK...",
".KWLLMK..KWLWK..",
".KWMMK....KWLWK.",
"..KKK......KWK..",
"............K...",
"................"
},
minus = {
"................",
"................",
"................",
"................",
"................",
"...KKKKKKKKKK...",
"..KWWWWWWWWWWK..",
"..KWLLLLLLLLMK..",
"..KWMMMMMMMMMK..",
"...KKKKKKKKKK...",
"................",
"................",
"................",
"................",
"................",
"................"
},
plus = {
"................",
"................",
"......KKK.......",
".....KWWWK......",
".....KWLMK......",
"...KKKWLMKKKK...",
"..KWWWLLLWWWWK..",
"..KWLLLLLLLLMK..",
"..KWMMLLLMMMMK..",
"...KKKWLMKKKK...",
".....KWLMK......",
".....KWLMK......",
".....KWMMK......",
"......KKK.......",
"................",
"................"
},
layoutRow = {
"................",
"................",
".KKKK.KKKK.KKKK.",
"KWWWWKLLLLKLLLLK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWLLMKLMMDKLMMDK",
"KWMMMKLDDDKLDDDK",
".KKKK.KKKK.KKKK.",
"................",
"................"
},
layoutCol = {
"...KKKKKKKKKK...",
"..KWWWWWWWWWWK..",
"..KWLLLLLLLLMK..",
"..KWLLLLLLLLMK..",
"..KWMMMMMMMMMK..",
"...KKKKKKKKKK...",
"..KLLLLLLLLLLK..",
"..KLMMMMMMMMDK..",
"..KLMMMMMMMMDK..",
"..KLDDDDDDDDDK..",
"...KKKKKKKKKK...",
"..KLLLLLLLLLLK..",
"..KLMMMMMMMMDK..",
"..KLMMMMMMMMDK..",
"..KLDDDDDDDDDK..",
"...KKKKKKKKKK..."
},
tile = {
".KKKKKK..KKKKKK.",
"KWWWWWWKKLLLLLLK",
"KWLLLLMKKLMMMMDK",
"KWLLLLMKKLMMMMDK",
"KWLLLLMKKLMMMMDK",
"KWLLLLMKKLMMMMDK",
"KWMMMMMKKLDDDDDK",
".KKKKKK..KKKKKK.",
".KKKKKK..KKKKKK.",
"KLLLLLLKKWWWWWWK",
"KLMMMMDKKWLLLLMK",
"KLMMMMDKKWLLLLMK",
"KLMMMMDKKWLLLLMK",
"KLMMMMDKKWLLLLMK",
"KLDDDDDKKWMMMMMK",
".KKKKKK..KKKKKK."
},
dockLeft = {
"................",
".KKKKKKKKKKKKKK.",
"KLLLLLLLLLLLLLLK",
"KLCCCDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCABDDDDDDDDDDK",
"KLCBBDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
".KKKKKKKKKKKKKK.",
"................"
},
dockRight = {
"................",
".KKKKKKKKKKKKKK.",
"KLLLLLLLLLLLLLLK",
"KLDDDDDDDDDCCCDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCABDK",
"KLDDDDDDDDDCBBDK",
"KLDDDDDDDDDDDDDK",
".KKKKKKKKKKKKKK.",
"................"
},
dockTop = {
"................",
".KKKKKKKKKKKKKK.",
"KLLLLLLLLLLLLLLK",
"KLCCCCCCCCCCCCDK",
"KLCAAAAAAAAAABDK",
"KLCBBBBBBBBBBBDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
".KKKKKKKKKKKKKK.",
"................"
},
dockBottom = {
"................",
".KKKKKKKKKKKKKK.",
"KLLLLLLLLLLLLLLK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLDDDDDDDDDDDDDK",
"KLCCCCCCCCCCCCDK",
"KLCAAAAAAAAAABDK",
"KLCBBBBBBBBBBBDK",
"KLDDDDDDDDDDDDDK",
".KKKKKKKKKKKKKK.",
"................"
},
default = {
".......K........",
"......KWK.......",
".....KWLWK......",
"....KWLLLWK.....",
"...KWLLLLLWK....",
"..KWLLLLLLLWK...",
".KWLLLLKKLLLWK..",
"KWLLLLKKKKLLLWK.",
".KWLLLKKKKLLMK..",
"..KWLLLKKLLMK...",
"...KWLLLLLMK....",
"....KWLLLMK.....",
".....KWLMK......",
"......KWK.......",
".......K........",
"................"
}
}
local function paletteFor()
local T = Library.Theme
local black = Color3.new(0, 0, 0)
return {
W = T.Text,
L = T.Text:Lerp(black, 0.14),
M = T.SubText,
D = T.SubText:Lerp(black, 0.42),
A = T.Accent,
B = T.Accent:Lerp(black, 0.42),
C = T.Accent:Lerp(Color3.new(1, 1, 1), 0.3),
K = DARK
}
end
local function drawIcon(parent, key, px)
local old = parent:FindFirstChild("Icon")
if old then
old:Destroy()
end
px = px or 2
local size = 16 * px
local holder = Instance.new("Frame")
holder.Name = "Icon"
holder.Size = UDim2.new(0, size, 0, size)
holder.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2)
holder.BackgroundTransparency = 1
holder.BorderSizePixel = 0
holder.Parent = parent
local palette = paletteFor()
local rows = ICONS[key] or ICONS.default
for y, row in ipairs(rows) do
local x = 1
while x <= 16 do
local ch = row:sub(x, x)
if ch == "." then
x += 1
else
local x2 = x
while x2 < 16 and row:sub(x2 + 1, x2 + 1) == ch do
x2 += 1
end
local piece = Instance.new("Frame")
piece.Size = UDim2.new(0, (x2 - x + 1) * px, 0, px)
piece.Position = UDim2.new(0, (x - 1) * px, 0, (y - 1) * px)
piece.BackgroundColor3 = palette[ch] or DARK
piece.BorderSizePixel = 0
piece.Parent = holder
x = x2 + 1
end
end
end
return holder
end
local function setIconPos(holder, left)
if not holder then
return
end
local size = holder.Size.X.Offset
if left then
holder.Position = UDim2.new(0, 6, 0.5, -size / 2)
else
holder.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2)
end
end
local function cleanName(text)
local stripped = tostring(text or ""):gsub("[\128-\255]", "")
return stripped:match("^%s*(.-)%s*$")
end
local function getViewport()
local camera = workspace.CurrentCamera
return camera and camera.ViewportSize or Vector2.new(1000, 700)
end
local function makeDraggable(handle, target, onBegin, canDrag)
local dragging = false
local dragStart, startPos, startAbs, moveConn
handle.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
if onBegin then
onBegin()
end
if canDrag and not canDrag() then
return
end
dragging = true
dragStart = input.Position
startPos = target.Position
startAbs = target.AbsolutePosition
if moveConn then
moveConn:Disconnect()
end
moveConn = UserInputService.InputChanged:Connect(function(move)
if not dragging then
return
end
if move.UserInputType == Enum.UserInputType.MouseMovement
or move.UserInputType == Enum.UserInputType.Touch then
local delta = move.Position - dragStart
local vp = getViewport()
local size = target.AbsoluteSize
local nx = math.clamp(startAbs.X + delta.X, 60 - size.X, vp.X - 60)
local ny = math.clamp(startAbs.Y + delta.Y, 0, vp.Y - 40)
target.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + (nx - startAbs.X),
startPos.Y.Scale,
startPos.Y.Offset + (ny - startAbs.Y)
)
end
end)
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
if moveConn then
moveConn:Disconnect()
moveConn = nil
end
end
end)
end)
end
local bar = Instance.new("Frame")
bar.Name = "GroupTopbar"
bar.AnchorPoint = Vector2.new(0, 0.5)
bar.Position = UDim2.new(0, 70, 0.5, 0)
bar.Size = UDim2.new(0, 54, 0, 150)
bar.BackgroundColor3 = Library.Theme.Secondary
bar.BackgroundTransparency = Library.Settings.Transparency
bar.BorderSizePixel = 0
bar.ZIndex = 5
bar.Visible = Library.Settings.Topbar == true
bar.Parent = gui
corner(bar, 18)
stroke(bar, Library.Theme.Border, 1)
surfaceGradient(bar)
local barScale = Instance.new("UIScale")
barScale.Scale = 1
barScale.Parent = bar
Window.Topbar = bar
local grip = Instance.new("Frame")
grip.Name = "Grip"
grip.Size = UDim2.new(1, 0, 0, 20)
grip.BackgroundTransparency = 1
grip.Active = true
grip.Parent = bar
local gripLine = Instance.new("Frame")
gripLine.AnchorPoint = Vector2.new(0.5, 0.5)
gripLine.BackgroundColor3 = Library.Theme.Border
gripLine.BorderSizePixel = 0
gripLine.Parent = grip
corner(gripLine, 2)
makeDraggable(grip, bar, nil, function()
return not TB.Locked
end)
local barList = Instance.new("ScrollingFrame")
barList.Name = "List"
barList.BackgroundTransparency = 1
barList.BorderSizePixel = 0
barList.ScrollBarThickness = 0
barList.CanvasSize = UDim2.new(0, 0, 0, 0)
barList.Parent = bar
local barLayout = Instance.new("UIListLayout")
barLayout.Padding = UDim.new(0, 6)
barLayout.SortOrder = Enum.SortOrder.LayoutOrder
barLayout.Parent = barList
local barPadding = Instance.new("UIPadding")
barPadding.Parent = barList
local tail = Instance.new("Frame")
tail.Name = "Tail"
tail.BackgroundTransparency = 1
tail.Parent = bar
local tailLayout = Instance.new("UIListLayout")
tailLayout.Padding = UDim.new(0, 6)
tailLayout.SortOrder = Enum.SortOrder.LayoutOrder
tailLayout.Parent = tail
local function tailButton(name, iconKey, order, tip)
local b = Instance.new("TextButton")
b.Name = name
b.Size = UDim2.new(0, 38, 0, 38)
b.BackgroundColor3 = Library.Theme.GroupBackground
b.Text = ""
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.LayoutOrder = order
b.Parent = tail
corner(b, 10)
stroke(b, Library.Theme.Border, 1)
surfaceGradient(b)
drawIcon(b, iconKey, 2)
b.MouseEnter:Connect(function()
if not b:GetAttribute("Sunk") then
Anim(b, {BackgroundColor3 = Library.Theme.ToggleOff}, 0.1)
end
end)
b.MouseLeave:Connect(function()
sinkPress(b, false, 0.1)
if not b:GetAttribute("Sunk") then
Anim(b, {BackgroundColor3 = Library.Theme.GroupBackground}, 0.12)
end
end)
b.MouseButton1Down:Connect(function()
sinkPress(b, true, 0.05)
end)
b.MouseButton1Up:Connect(function()
sinkPress(b, false, 0.1)
end)
addTooltip(b, tip)
return b
end
local settingsBtn = tailButton("Settings", "sliders", 1, "Bar settings")
local orientBtn = tailButton("Orientation", "layoutRow", 2, "Switch orientation")
local closeAll = tailButton("CloseAll", "close", 3, "Close all windows")
local function itemSize()
if TB.Names then
return TB.Horizontal and Vector2.new(112, 40) or Vector2.new(136, 40)
end
return Vector2.new(42, 42)
end
local function visibleCount()
local n = 0
for _, e in ipairs(groupEntries) do
if e.Button.Visible then
n += 1
end
end
return n
end
local function refreshBar()
local vp = getViewport()
local sc = barScale.Scale
local item = itemSize()
local n = visibleCount()
if TB.Horizontal then
local list = n * (item.X + 6) + 8
local wanted = list + 20 + TAIL + 6
bar.Size = UDim2.new(0, math.clamp(wanted, 170, math.floor(vp.X * 0.86 / sc)), 0, 54)
else
local list = n * (item.Y + 6) + 8
local wanted = list + 20 + TAIL + 6
local width = TB.Names and 156 or 54
bar.Size = UDim2.new(0, width, 0, math.clamp(wanted, 170, math.floor(vp.Y * 0.84 / sc)))
end
end
local function applyMetrics()
local item = itemSize()
for _, e in ipairs(groupEntries) do
e.Button.Size = UDim2.new(0, item.X, 0, item.Y)
e.Label.Visible = TB.Names
setIconPos(e.Button:FindFirstChild("Icon"), TB.Names)
end
refreshBar()
end
local function applyOrientation()
if TB.Horizontal then
grip.Size = UDim2.new(0, 20, 1, 0)
gripLine.Position = UDim2.new(0.5, 2, 0.5, 0)
gripLine.Size = UDim2.new(0, 4, 0, 22)
barList.Position = UDim2.new(0, 20, 0, 0)
barList.Size = UDim2.new(1, -(20 + TAIL + 6), 1, 0)
barList.ScrollingDirection = Enum.ScrollingDirection.X
barList.AutomaticCanvasSize = Enum.AutomaticSize.X
barLayout.FillDirection = Enum.FillDirection.Horizontal
barLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
barLayout.VerticalAlignment = Enum.VerticalAlignment.Center
barPadding.PaddingTop = UDim.new(0, 0)
barPadding.PaddingBottom = UDim.new(0, 0)
barPadding.PaddingLeft = UDim.new(0, 4)
barPadding.PaddingRight = UDim.new(0, 4)
tail.AnchorPoint = Vector2.new(1, 0.5)
tail.Position = UDim2.new(1, -6, 0.5, 0)
tail.Size = UDim2.new(0, TAIL, 0, 38)
tailLayout.FillDirection = Enum.FillDirection.Horizontal
tailLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tailLayout.VerticalAlignment = Enum.VerticalAlignment.Center
else
grip.Size = UDim2.new(1, 0, 0, 20)
gripLine.Position = UDim2.new(0.5, 0, 0.5, 2)
gripLine.Size = UDim2.new(0, 22, 0, 4)
barList.Position = UDim2.new(0, 0, 0, 20)
barList.Size = UDim2.new(1, 0, 1, -(20 + TAIL + 6))
barList.ScrollingDirection = Enum.ScrollingDirection.Y
barList.AutomaticCanvasSize = Enum.AutomaticSize.Y
barLayout.FillDirection = Enum.FillDirection.Vertical
barLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
barLayout.VerticalAlignment = Enum.VerticalAlignment.Top
barPadding.PaddingTop = UDim.new(0, 4)
barPadding.PaddingBottom = UDim.new(0, 4)
barPadding.PaddingLeft = UDim.new(0, 0)
barPadding.PaddingRight = UDim.new(0, 0)
tail.AnchorPoint = Vector2.new(0.5, 1)
tail.Position = UDim2.new(0.5, 0, 1, -6)
tail.Size = UDim2.new(0, 38, 0, TAIL)
tailLayout.FillDirection = Enum.FillDirection.Vertical
tailLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tailLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
end
barList.CanvasPosition = Vector2.new(0, 0)
drawIcon(orientBtn, TB.Horizontal and "layoutCol" or "layoutRow", 2)
applyMetrics()
end
local function dockBar(side)
TB.Dock = side
if side == "Left" then
TB.Horizontal = false
bar.AnchorPoint = Vector2.new(0, 0.5)
bar.Position = UDim2.new(0, 70, 0.5, 0)
elseif side == "Right" then
TB.Horizontal = false
bar.AnchorPoint = Vector2.new(1, 0.5)
bar.Position = UDim2.new(1, -14, 0.5, 0)
elseif side == "Top" then
TB.Horizontal = true
bar.AnchorPoint = Vector2.new(0.5, 0)
bar.Position = UDim2.new(0.5, 0, 0, 10)
else
TB.Horizontal = true
bar.AnchorPoint = Vector2.new(0.5, 1)
bar.Position = UDim2.new(0.5, 0, 1, -14)
end
applyOrientation()
end
barList.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseWheel and TB.Horizontal then
barList.CanvasPosition = Vector2.new(
math.max(0, barList.CanvasPosition.X - input.Position.Z * 48),
0
)
end
end)
orientBtn.MouseButton1Click:Connect(function()
buttonClickSound:Play()
TB.Horizontal = not TB.Horizontal
applyOrientation()
end)
local function fitPopup(entry)
local win = entry.Win
if not win or not win.Parent then
return
end
local height
if entry.Collapsed then
height = HEADER_H
else
local content = entry.Group.AbsoluteSize.Y + 16
height = math.clamp(HEADER_H + content, 90, math.floor(getViewport().Y * 0.72))
end
Anim(win, {Size = UDim2.new(0, POPUP_W, 0, height)}, 0.14)
end
local function bringToFront(entry)
popupZ += 1
if entry.Win then
entry.Win.ZIndex = popupZ
end
end
local function setButtonState(entry, open)
local btn = entry.Button
setSunk(btn, open, 0.1, 3)
Anim(btn, {
BackgroundColor3 = open and Library.Theme.GroupBackground or (entry.IdleColor or Library.Theme.Element)
}, 0.14)
if entry.Pip then
entry.Pip.Visible = open
end
if entry.Label then
Anim(entry.Label, {TextColor3 = open and Library.Theme.Text or Library.Theme.SubText}, 0.14)
end
end
local function headerButton(parent, iconKey, xOffset)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 24, 0, 24)
b.Position = UDim2.new(1, xOffset, 0.5, -12)
b.BackgroundColor3 = Library.Theme.Element
b.Text = ""
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.Parent = parent
corner(b, 8)
stroke(b, Library.Theme.Border, 1)
surfaceGradient(b)
drawIcon(b, iconKey, 1)
b.MouseEnter:Connect(function()
Anim(b, {BackgroundColor3 = Library.Theme.ToggleOff}, 0.1)
end)
b.MouseLeave:Connect(function()
Anim(b, {BackgroundColor3 = Library.Theme.Element}, 0.12)
end)
b.MouseButton1Down:Connect(function()
sinkPress(b, true, 0.05)
end)
b.MouseButton1Up:Connect(function()
sinkPress(b, false, 0.1)
end)
return b
end
local setOpen
local function buildPopup(entry)
local win = Instance.new("Frame")
win.Name = entry.Title .. "Popup"
win.Size = UDim2.new(0, POPUP_W, 0, 0)
win.BackgroundColor3 = Library.Theme.Background
win.BackgroundTransparency = 1
win.BorderSizePixel = 0
win.ClipsDescendants = true
win.Active = true
win.Visible = false
win.Parent = gui
corner(win, 14)
stroke(win, Library.Theme.Border, 2)
surfaceGradient(win)
entry.Win = win
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, HEADER_H)
header.BackgroundColor3 = Library.Theme.Secondary
header.BorderSizePixel = 0
header.Active = true
header.Parent = win
corner(header, 14)
surfaceGradient(header)
local headerFix = Instance.new("Frame")
headerFix.Size = UDim2.new(1, 0, 0, 12)
headerFix.Position = UDim2.new(0, 0, 1, -12)
headerFix.BackgroundColor3 = Library.Theme.Secondary
headerFix.BorderSizePixel = 0
headerFix.Parent = header
local iconHolder = Instance.new("Frame")
iconHolder.BackgroundTransparency = 1
iconHolder.Position = UDim2.new(0, 10, 0.5, -8)
iconHolder.Size = UDim2.new(0, 16, 0, 16)
iconHolder.Parent = header
drawIcon(iconHolder, entry.Icon, 1)
local titleLabel = Instance.new("TextLabel")
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 34, 0, 0)
titleLabel.Size = UDim2.new(1, -100, 1, 0)
titleLabel.Text = entry.Title
titleLabel.TextColor3 = Library.Theme.Text
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.Garamond
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
titleLabel.Parent = header
local closeBtn = headerButton(header, "close", -30)
local collapseBtn = headerButton(header, "minus", -58)
local body = Instance.new("ScrollingFrame")
body.Name = "Body"
body.Position = UDim2.new(0, 0, 0, HEADER_H)
body.Size = UDim2.new(1, 0, 1, -HEADER_H)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 3
body.ScrollBarImageColor3 = Library.Theme.Border
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.CanvasSize = UDim2.new(0, 0, 0, 0)
body.ScrollingDirection = Enum.ScrollingDirection.Y
body.Parent = win
local bodyPadding = Instance.new("UIPadding")
bodyPadding.PaddingTop = UDim.new(0, 6)
bodyPadding.PaddingBottom = UDim.new(0, 8)
bodyPadding.PaddingLeft = UDim.new(0, 6)
bodyPadding.PaddingRight = UDim.new(0, 9)
bodyPadding.Parent = body
entry.Body = body
makeDraggable(header, win, function()
bringToFront(entry)
end)
win.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
bringToFront(entry)
end
end)
closeBtn.MouseButton1Click:Connect(function()
buttonClickSound:Play()
setOpen(entry, false)
end)
collapseBtn.MouseButton1Click:Connect(function()
buttonClickSound:Play()
entry.Collapsed = not entry.Collapsed
drawIcon(collapseBtn, entry.Collapsed and "plus" or "minus", 1)
body.Visible = not entry.Collapsed
fitPopup(entry)
end)
end
local function placeFor(step)
local vp = getViewport()
local ap = bar.AbsolutePosition
local as = bar.AbsoluteSize
local x, y
if TB.Horizontal then
x = math.clamp(ap.X + step * 26, 10, math.max(10, vp.X - POPUP_W - 10))
if ap.Y < vp.Y / 2 then
y = ap.Y + as.Y + 14 + step * 26
else
y = math.max(10, ap.Y - 320 - step * 26)
end
else
y = math.clamp(ap.Y + step * 26, 10, math.max(10, vp.Y - 220))
if ap.X < vp.X / 2 then
x = ap.X + as.X + 14 + step * 26
else
x = math.max(10, ap.X - POPUP_W - 14 - step * 26)
end
end
return UDim2.new(0, x, 0, y)
end
setOpen = function(entry, state)
if state == entry.Open then
if state then
bringToFront(entry)
end
return
end
if state then
if not entry.Win then
buildPopup(entry)
end
local win = entry.Win
entry.Open = true
if not entry.Placed then
entry.Placed = true
win.Position = placeFor(openCounter % 6)
openCounter += 1
end
win.Size = UDim2.new(0, POPUP_W, 0, 0)
win.BackgroundTransparency = 1
win.Visible = true
entry.Body.Visible = not entry.Collapsed
entry.Group.Parent = entry.Body
bringToFront(entry)
Anim(win, {BackgroundTransparency = Library.Settings.Transparency}, 0.18)
if entry.SizeConn then
entry.SizeConn:Disconnect()
end
entry.SizeConn = entry.Group:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
fitPopup(entry)
end)
task.delay(0.05, function()
if entry.Open then
fitPopup(entry)
end
end)
setButtonState(entry, true)
else
entry.Open = false
if entry.SizeConn then
entry.SizeConn:Disconnect()
entry.SizeConn = nil
end
local win = entry.Win
Anim(win, {
Size = UDim2.new(0, POPUP_W, 0, 0),
BackgroundTransparency = 1
}, 0.18)
task.delay(0.2, function()
if not entry.Open then
win.Visible = false
entry.Group.Parent = entry.Column
end
end)
setButtonState(entry, false)
end
end
closeAll.MouseButton1Click:Connect(function()
buttonClickSound:Play()
for _, entry in ipairs(popupEntries) do
setOpen(entry, false)
end
end)
local function arrangeWindows()
local vp = getViewport()
local ap = bar.AbsolutePosition
local as = bar.AbsoluteSize
local startX = (ap.X < vp.X / 2) and (ap.X + as.X + 14) or 14
local startY = TB.Horizontal and ((ap.Y < vp.Y / 2) and (ap.Y + as.Y + 14) or 14) or 14
local x, y = startX, startY
local colW = POPUP_W + 12
local maxY = vp.Y - 40
for _, entry in ipairs(popupEntries) do
if entry.Open and entry.Win then
local h = entry.Win.AbsoluteSize.Y
if y + h > maxY and y > startY then
x += colW
y = startY
end
if x + POPUP_W > vp.X then
x = 14
end
Anim(entry.Win, {Position = UDim2.new(0, x, 0, y)}, 0.25)
bringToFront(entry)
y += h + 10
end
end
end
local settingsFrame = Instance.new("Frame")
settingsFrame.Name = "TopbarSettings"
settingsFrame.Size = UDim2.new(1, 0, 0, 0)
settingsFrame.AutomaticSize = Enum.AutomaticSize.Y
settingsFrame.BackgroundColor3 = Library.Theme.GroupBackground
settingsFrame.BorderSizePixel = 0
corner(settingsFrame, 12)
stroke(settingsFrame, Library.Theme.Border, 1)
surfaceGradient(settingsFrame)
local sfPad = Instance.new("UIPadding")
sfPad.PaddingTop = UDim.new(0, 8)
sfPad.PaddingBottom = UDim.new(0, 10)
sfPad.PaddingLeft = UDim.new(0, 10)
sfPad.PaddingRight = UDim.new(0, 10)
sfPad.Parent = settingsFrame
local sfLayout = Instance.new("UIListLayout")
sfLayout.Padding = UDim.new(0, 8)
sfLayout.SortOrder = Enum.SortOrder.LayoutOrder
sfLayout.Parent = settingsFrame
local sfOrder = 0
local function nextOrder()
sfOrder += 1
return sfOrder
end
local function sectionLabel(text)
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, 0, 0, 16)
l.BackgroundTransparency = 1
l.Text = string.upper(text)
l.TextColor3 = Library.Theme.SubText
l.TextSize = 11
l.Font = Enum.Font.Garamond
l.TextXAlignment = Enum.TextXAlignment.Left
l.LayoutOrder = nextOrder()
l.Parent = settingsFrame
return l
end
local function makeSlider(label, minV, maxV, startV, fmt, onChange)
local row = Instance.new("Frame")
row.Size = UDim2.new(1, 0, 0, 42)
row.BackgroundTransparency = 1
row.LayoutOrder = nextOrder()
row.Parent = settingsFrame
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0.6, 0, 0, 18)
lbl.BackgroundTransparency = 1
lbl.Text = label
lbl.TextColor3 = Library.Theme.Text
lbl.TextSize = 14
lbl.Font = Enum.Font.Garamond
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.Parent = row
local val = Instance.new("TextLabel")
val.Position = UDim2.new(0.6, 0, 0, 0)
val.Size = UDim2.new(0.4, 0, 0, 18)
val.BackgroundTransparency = 1
val.TextColor3 = Library.Theme.SubText
val.TextSize = 13
val.Font = Enum.Font.Garamond
val.TextXAlignment = Enum.TextXAlignment.Right
val.Parent = row
local hit = Instance.new("Frame")
hit.Position = UDim2.new(0, 0, 0, 18)
hit.Size = UDim2.new(1, 0, 0, 22)
hit.BackgroundTransparency = 1
hit.Active = true
hit.Parent = row
local track = Instance.new("Frame")
track.AnchorPoint = Vector2.new(0, 0.5)
track.Position = UDim2.new(0, 0, 0.5, 0)
track.Size = UDim2.new(1, 0, 0, 7)
track.BackgroundColor3 = Library.Theme.ToggleOff
track.BorderSizePixel = 0
track.Parent = hit
corner(track, 4)
local fill = Instance.new("Frame")
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Library.Theme.Accent
fill.BorderSizePixel = 0
fill.Parent = track
corner(fill, 4)
local knob = Instance.new("Frame")
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Size = UDim2.new(0, 15, 0, 15)
knob.BackgroundColor3 = Library.Theme.Text
knob.BorderSizePixel = 0
knob.Parent = track
corner(knob, 8)
stroke(knob, Library.Theme.Border, 0)
local current = startV
local object = {}
local function set(v, silent)
current = math.clamp(v, minV, maxV)
local a = (current - minV) / (maxV - minV)
fill.Size = UDim2.new(a, 0, 1, 0)
knob.Position = UDim2.new(a, 0, 0.5, 0)
val.Text = fmt(current)
if not silent then
onChange(current)
end
end
local dragging = false
local moveConn
local function fromX(x)
local a = math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
set(minV + a * (maxV - minV))
end
hit.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
dragging = true
fromX(input.Position.X)
if moveConn then
moveConn:Disconnect()
end
moveConn = UserInputService.InputChanged:Connect(function(move)
if dragging and (move.UserInputType == Enum.UserInputType.MouseMovement
or move.UserInputType == Enum.UserInputType.Touch) then
fromX(move.Position.X)
end
end)
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
if moveConn then
moveConn:Disconnect()
moveConn = nil
end
end
end)
end)
set(startV, true)
function object:Set(v)
set(v)
end
function object:Get()
return current
end
return object
end
local function makeSwitch(label, startState, onChange)
local row = Instance.new("Frame")
row.Size = UDim2.new(1, 0, 0, 26)
row.BackgroundTransparency = 1
row.LayoutOrder = nextOrder()
row.Parent = settingsFrame
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(1, -50, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = label
lbl.TextColor3 = Library.Theme.Text
lbl.TextSize = 14
lbl.Font = Enum.Font.Garamond
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.Parent = row
local sw = Instance.new("TextButton")
sw.AnchorPoint = Vector2.new(1, 0.5)
sw.Position = UDim2.new(1, 0, 0.5, 0)
sw.Size = UDim2.new(0, 40, 0, 20)
sw.Text = ""
sw.AutoButtonColor = false
sw.BackgroundColor3 = Library.Theme.ToggleOff
sw.BorderSizePixel = 0
sw.Parent = row
corner(sw, 10)
stroke(sw, Library.Theme.Border, 0)
local dot = Instance.new("Frame")
dot.AnchorPoint = Vector2.new(0, 0.5)
dot.Size = UDim2.new(0, 14, 0, 14)
dot.BackgroundColor3 = Library.Theme.Text
dot.BorderSizePixel = 0
dot.Parent = sw
corner(dot, 7)
local state = startState
local function render(animate)
local speed = animate and 0.14 or 0
Anim(sw, {BackgroundColor3 = state and Library.Theme.Accent or Library.Theme.ToggleOff}, speed)
Anim(dot, {Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)}, speed)
end
render(false)
sw.MouseButton1Click:Connect(function()
buttonClickSound:Play()
state = not state
render(true)
onChange(state)
end)
end
local function actionButton(text, iconKey, cb, order)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, 0, 0, 34)
b.BackgroundColor3 = Library.Theme.Element
b.Text = ""
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.LayoutOrder = order or nextOrder()
b.Parent = settingsFrame
corner(b, 10)
stroke(b, Library.Theme.Border, 1)
surfaceGradient(b)
innerBevel(b)
local ico = drawIcon(b, iconKey, 1)
ico.Position = UDim2.new(0, 10, 0.5, -8)
local label = Instance.new("TextLabel")
label.BackgroundTransparency = 1
label.Position = UDim2.new(0, 36, 0, 0)
label.Size = UDim2.new(1, -44, 1, 0)
label.Text = text
label.TextColor3 = Library.Theme.Text
label.TextSize = 14
label.Font = Enum.Font.Garamond
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = b
buttonAnimation(b, Library.Theme.Element, Library.Theme.AccentHover)
b.MouseButton1Click:Connect(function()
buttonClickSound:Play()
cb()
end)
return b
end
sectionLabel("Find group")
local searchRow = Instance.new("Frame")
searchRow.Size = UDim2.new(1, 0, 0, 32)
searchRow.BackgroundColor3 = Library.Theme.Element
searchRow.BorderSizePixel = 0
searchRow.LayoutOrder = nextOrder()
searchRow.Parent = settingsFrame
corner(searchRow, 10)
stroke(searchRow, Library.Theme.Border, 1)
local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -16, 1, 0)
searchBox.Position = UDim2.new(0, 8, 0, 0)
searchBox.BackgroundTransparency = 1
searchBox.Text = ""
searchBox.PlaceholderText = "Type to filter"
searchBox.PlaceholderColor3 = Library.Theme.SubText
searchBox.TextColor3 = Library.Theme.Text
searchBox.TextSize = 14
searchBox.Font = Enum.Font.Garamond
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.ClearTextOnFocus = false
searchBox.Parent = searchRow
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
local q = string.lower(searchBox.Text)
for _, e in ipairs(groupEntries) do
e.Button.Visible = q == "" or string.find(string.lower(e.Title), q, 1, true) ~= nil
end
refreshBar()
end)
sectionLabel("Appearance")
local scaleSlider = makeSlider("Size", 0.6, 1.5, 1, function(v)
return string.format("%d%%", math.floor(v * 100 + 0.5))
end, function(v)
TB.Scale = v
barScale.Scale = v
refreshBar()
end)
makeSlider("Opacity", 0.3, 1, 1, function(v)
return string.format("%d%%", math.floor(v * 100 + 0.5))
end, function(v)
TB.Opacity = v
bar.BackgroundTransparency = math.clamp(1 - v, Library.Settings.Transparency, 0.75)
end)
makeSwitch("Show names", false, function(state)
TB.Names = state
applyMetrics()
end)
makeSwitch("Lock position", false, function(state)
TB.Locked = state
end)
sectionLabel("Dock to")
local dockRow = Instance.new("Frame")
dockRow.Size = UDim2.new(1, 0, 0, 38)
dockRow.BackgroundTransparency = 1
dockRow.LayoutOrder = nextOrder()
dockRow.Parent = settingsFrame
local dockLayout = Instance.new("UIListLayout")
dockLayout.FillDirection = Enum.FillDirection.Horizontal
dockLayout.Padding = UDim.new(0, 8)
dockLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
dockLayout.Parent = dockRow
for _, d in ipairs({
{"Left", "dockLeft", "Left"},
{"Top", "dockTop", "Top"},
{"Bottom", "dockBottom", "Bottom"},
{"Right", "dockRight", "Right"}
}) do
local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 38, 0, 38)
b.BackgroundColor3 = Library.Theme.Element
b.Text = ""
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.Parent = dockRow
corner(b, 10)
stroke(b, Library.Theme.Border, 1)
surfaceGradient(b)
innerBevel(b)
drawIcon(b, d[2], 2)
b.MouseButton1Down:Connect(function()
sinkPress(b, true, 0.05)
end)
b.MouseButton1Up:Connect(function()
sinkPress(b, false, 0.1)
end)
b.MouseButton1Click:Connect(function()
buttonClickSound:Play()
dockBar(d[1])
end)
addTooltip(b, d[3])
end
sectionLabel("Windows")
actionButton("Arrange windows", "tile", arrangeWindows)
actionButton("Close all", "close", function()
for _, entry in ipairs(popupEntries) do
setOpen(entry, false)
end
end)
local settingsEntry = {
Title = "Bar settings",
TabName = "Bar",
Icon = "sliders",
Group = settingsFrame,
Column = nil,
Button = settingsBtn,
IdleColor = Library.Theme.GroupBackground,
Open = false,
Collapsed = false
}
table.insert(popupEntries, settingsEntry)
settingsBtn.MouseButton1Click:Connect(function()
buttonClickSound:Play()
setOpen(settingsEntry, not settingsEntry.Open)
end)
UserInputService.InputBegan:Connect(function(input, processed)
if processed then
return
end
local key = Library.Settings.TopbarKey
if TB.Enabled and key and input.KeyCode == key then
bar.Visible = not bar.Visible
end
end)
function Window:_RegisterGroup(tabName, groupFrame, column, config)
groupOrder += 1
groupFrame.LayoutOrder = groupOrder
local title = cleanName(config and config.Name)
if title == "" then
title = "Group"
end
local entry = {
Title = title,
TabName = cleanName(tabName),
Icon = GROUP_ICONS[string.lower(title)] or "default",
Group = groupFrame,
Column = column,
Open = false,
Collapsed = false
}
local item = itemSize()
local btn = Instance.new("TextButton")
btn.Name = title .. "Icon"
btn.Size = UDim2.new(0, item.X, 0, item.Y)
btn.BackgroundColor3 = Library.Theme.Element
btn.Text = ""
btn.AutoButtonColor = false
btn.BorderSizePixel = 0
btn.LayoutOrder = groupOrder
btn.Parent = barList
corner(btn, 12)
stroke(btn, Library.Theme.Border, 1)
surfaceGradient(btn)
innerBevel(btn)
drawIcon(btn, entry.Icon)
local label = Instance.new("TextLabel")
label.Name = "Label"
label.BackgroundTransparency = 1
label.Position = UDim2.new(0, 46, 0, 0)
label.Size = UDim2.new(1, -64, 1, 0)
label.Text = title
label.TextColor3 = Library.Theme.SubText
label.TextSize = 15
label.Font = Enum.Font.Garamond
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextTruncate = Enum.TextTruncate.AtEnd
label.Visible = TB.Names
label.Parent = btn
local pip = Instance.new("Frame")
pip.Name = "Pip"
pip.AnchorPoint = Vector2.new(0.5, 0.5)
pip.Position = UDim2.new(1, -8, 0, 8)
pip.Size = UDim2.new(0, 6, 0, 6)
pip.BackgroundColor3 = Library.Theme.Accent
pip.BorderSizePixel = 0
pip.Visible = false
pip.ZIndex = 3
pip.Parent = btn
corner(pip, 3)
entry.Button = btn
entry.Label = label
entry.Pip = pip
local holder = btn:FindFirstChild("Icon")
if TB.Names then
setIconPos(holder, true)
end
btn.MouseEnter:Connect(function()
if not entry.Open then
Anim(btn, {BackgroundColor3 = Library.Theme.ToggleOff}, 0.1)
end
end)
btn.MouseLeave:Connect(function()
sinkPress(btn, false, 0.12)
if not entry.Open then
Anim(btn, {BackgroundColor3 = Library.Theme.Element}, 0.12)
end
end)
btn.MouseButton1Down:Connect(function()
sinkPress(btn, true, 0.05)
end)
btn.MouseButton1Up:Connect(function()
sinkPress(btn, false, 0.12)
end)
btn.MouseButton1Click:Connect(function()
tabChangeSound:Play()
setOpen(entry, not entry.Open)
end)
addTooltip(btn, entry.Title .. "  ·  " .. entry.TabName)
table.insert(popupEntries, entry)
table.insert(groupEntries, entry)
refreshBar()
return entry
end
function Window:OpenGroup(name)
for _, entry in ipairs(groupEntries) do
if string.lower(entry.Title) == string.lower(cleanName(name)) then
setOpen(entry, true)
end
end
end
function Window:CloseAllGroups()
for _, entry in ipairs(popupEntries) do
setOpen(entry, false)
end
end
function Window:SetTopbarVisible(state)
TB.Enabled = state and true or false
bar.Visible = TB.Enabled
if not TB.Enabled then
for _, entry in ipairs(popupEntries) do
setOpen(entry, false)
end
end
end
function Window:SetTopbarScale(value)
scaleSlider:Set(value)
end
function Window:DockTopbar(side)
dockBar(side)
end
applyOrientation()
function Window:AddTab(name)
local tab = {}
tab.Name = name
tab.Elements = {}
tab.Groups = {}
tab.SideCounter = 0
local tabButton = Instance.new("TextButton")
tabButton.Name = name.."Tab"
tabButton.Size = UDim2.new(1,0,0,34)
tabButton.BackgroundColor3 = Library.Theme.Element
tabButton.BackgroundTransparency = 1
tabButton.Text = Lt(name)
LReg(tabButton, "Text", name)
tabButton.TextColor3 = Library.Theme.SubText
tabButton.TextSize = 14
tabButton.Font = Enum.Font.Garamond
tabButton.AutoButtonColor = false
tabButton.BorderSizePixel = 0
tabButton.Parent = tabs
corner(tabButton,10)
stroke(tabButton,Library.Theme.Border,0)
surfaceGradient(tabButton)
tabButton.MouseEnter:Connect(function()
if Window.CurrentTab ~= tab then
Anim(tabButton,{
BackgroundTransparency = 0.65,
BackgroundColor3 = Library.Theme.Element,
TextColor3 = Library.Theme.Text
},0.12)
end
end)
tabButton.MouseLeave:Connect(function()
if Window.CurrentTab ~= tab then
Anim(tabButton,{
BackgroundTransparency = 1,
TextColor3 = Library.Theme.SubText
},0.14)
end
end)
tabButton.MouseButton1Down:Connect(function()
sinkPress(tabButton,true,0.06)
Anim(tabButton,{
Size = UDim2.new(1,-6,0,32)
},0.07)
end)
tabButton.MouseButton1Up:Connect(function()
sinkPress(tabButton,false,0.12)
Anim(tabButton,{
Size = UDim2.new(1,0,0,34)
},0.1)
end)
local page = Instance.new("Frame")
page.Name = name.."Page"
page.Size = UDim2.new(1,0,1,0)
page.BackgroundTransparency = 1
page.Visible = false
page.Parent = pages
local columns = Instance.new("Frame")
columns.Name = "Columns"
columns.Size = UDim2.new(1,0,1,0)
columns.BackgroundTransparency = 1
columns.Parent = page
local left = Instance.new("ScrollingFrame")
left.Name = "LeftColumn"
left.Size = UDim2.new(0.5,-5,1,0)
left.Position = UDim2.new(0,3,0,0)
left.BackgroundTransparency = 1
left.BorderSizePixel = 0
left.ScrollBarThickness = 3
left.ScrollBarImageColor3 = Library.Theme.Border
left.AutomaticCanvasSize = Enum.AutomaticSize.Y
left.CanvasSize = UDim2.new(0,0,0,0)
left.ScrollingDirection = Enum.ScrollingDirection.Y
left.Parent = columns
local right = Instance.new("ScrollingFrame")
right.Name = "RightColumn"
right.Size = UDim2.new(0.5,-5,1,0)
right.Position = UDim2.new(0.5,2,0,0)
right.BackgroundTransparency = 1
right.BorderSizePixel = 0
right.ScrollBarThickness = 3
right.ScrollBarImageColor3 = Library.Theme.Border
right.AutomaticCanvasSize = Enum.AutomaticSize.Y
right.CanvasSize = UDim2.new(0,0,0,0)
right.ScrollingDirection = Enum.ScrollingDirection.Y
right.Parent = columns
local function setupColumn(column)
local layout = Instance.new("UIListLayout")
layout.Name = "Layout"
layout.Padding = UDim.new(0,7)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = column
local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0,5)
padding.PaddingBottom = UDim.new(0,8)
padding.PaddingLeft = UDim.new(0,3)
padding.PaddingRight = UDim.new(0,6)
padding.Parent = column
end
setupColumn(left)
setupColumn(right)
tab.Left = left
tab.Right = right
tab.Page = page
tab.Button = tabButton
local function getColumn(config)
config = config or {}
if config.Side then
if string.lower(config.Side) == "right" then
return right
end
return left
end
if tab.DefaultSide then
if string.lower(tab.DefaultSide) == "right" then
return right
end
return left
end
tab.SideCounter += 1
if tab.SideCounter % 2 == 0 then
return right
end
return left
end
function tab:SetSide(side)
self.DefaultSide = side
end
function tab:AddSection(config)
if typeof(config) == "string" then
config = {Name = config}
end
config = config or {}
local column = getColumn(config)
local section = Instance.new("Frame")
section.Size = UDim2.new(1,0,0,40)
section.BackgroundTransparency = 1
section.Parent = column
local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1,0,0,20)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = config.Name or "Section"
nameLabel.TextColor3 = Library.Theme.Text
nameLabel.TextSize = 16
nameLabel.Font = Enum.Font.Garamond
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.Parent = section
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1,0,0,18)
info.Position = UDim2.new(0,0,0,20)
info.BackgroundTransparency = 1
info.Text = config.Info or ""
info.TextColor3 = Library.Theme.SubText
info.TextSize = 12
info.Font = Enum.Font.Garamond
info.TextXAlignment = Enum.TextXAlignment.Left
info.Parent = section
addTooltip(section,config.Info)
return section
end
function tab:AddLabel(text,config)
if typeof(text) == "table" then
config = text
text = config.Name or config.Text or ""
end
config = config or {}
local column = getColumn(config)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,0,0,28)
label.BackgroundTransparency = 1
label.Text = text or ""
label.TextColor3 = Library.Theme.SubText
label.TextSize = 14
label.Font = Enum.Font.Garamond
label.TextWrapped = true
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = column
addTooltip(label,config.Info)
local object = {}
function object:Set(value)
label.Text = tostring(value)
end
function object:SetInfo(value)
addTooltip(label,value)
end
return object
end
function tab:AddButton(config)
config = config or {}
local column = getColumn(config)
local button = Instance.new("TextButton")
button.Size = UDim2.new(1,0,0,34)
button.BackgroundColor3 = Library.Theme.Element
button.Text = config.Name or "Button"
button.TextColor3 = Library.Theme.Text
button.TextSize = 14
button.Font = Enum.Font.Garamond
button.AutoButtonColor = false
button.BorderSizePixel = 0
button.Parent = column
corner(button,10)
stroke(button,Library.Theme.Border,1)
surfaceGradient(button)
innerBevel(button)
buttonAnimation(
button,
Library.Theme.Element,
Library.Theme.AccentHover
)
button.MouseButton1Click:Connect(function()
buttonClickSound:Play()
safeCallback(config.Callback)
end)
addTooltip(button,config.Info)
return button
end
function tab:AddToggle(config)
config = config or {}
local column = getColumn(config)
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,0,0,36)
holder.AutomaticSize = Enum.AutomaticSize.Y
holder.BackgroundColor3 = Library.Theme.Element
holder.BorderSizePixel = 0
holder.Parent = column
corner(holder,10)
stroke(holder,Library.Theme.Border,1)
surfaceGradient(holder)
innerBevel(holder)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,-55,1,0)
label.Position = UDim2.new(0,10,0,0)
label.BackgroundTransparency = 1
label.Text = config.Name or "Toggle"
label.TextColor3 = Library.Theme.Text
label.TextSize = 14
label.Font = Enum.Font.Garamond
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = holder
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0,38,0,20)
toggle.Position = UDim2.new(1,-46,0.5,-10)
toggle.BackgroundColor3 = Library.Theme.ToggleOff
toggle.Text = ""
toggle.AutoButtonColor = false
toggle.BorderSizePixel = 0
toggle.Parent = holder
corner(toggle,10)
surfaceGradient(toggle)
local knob = Instance.new("Frame")
knob.Size = UDim2.new(0,16,0,16)
knob.Position = UDim2.new(0,2,0.5,-8)
knob.BackgroundColor3 = Library.Theme.SubText
knob.BorderSizePixel = 0
knob.Parent = toggle
corner(knob,8)
surfaceGradient(knob)
local state = config.Default == true
local function update(value,callback)
state = value
setSunk(toggle,state,0.12,1)
if callback then
sinkPress(holder,true,0.05)
task.delay(0.1,function()
sinkPress(holder,false,0.14)
end)
end
if state then
Spring(toggle,{
BackgroundColor3 = Library.Theme.Accent,
Size = UDim2.new(0,40,0,21)
})
Spring(knob,{
Position = UDim2.new(1,-18,0.5,-8),
BackgroundColor3 = Library.Theme.Text
})
else
Anim(toggle,{
BackgroundColor3 = Library.Theme.ToggleOff,
Size = UDim2.new(0,38,0,20)
})
Anim(knob,{
Position = UDim2.new(0,2,0.5,-8),
BackgroundColor3 = Library.Theme.SubText
})
end
if config.Flag then
Library.Flags[config.Flag] = state
end
if callback then
safeCallback(config.Callback,state)
end
end
toggle.MouseButton1Click:Connect(function()
update(not state,true)
end)
update(state,false)
addTooltip(holder,config.Info)
local object = {}
function object:Set(value)
update(value,true)
end
function object:Get()
return state
end
return object
end
function tab:AddTextbox(config)
config = config or {}
local column = getColumn(config)
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,0,0,36)
holder.BackgroundColor3 = Library.Theme.Element
holder.BorderSizePixel = 0
holder.Parent = column
corner(holder,10)
stroke(holder,Library.Theme.Border,1)
surfaceGradient(holder)
innerBevel(holder)
local box = Instance.new("TextBox")
box.Size = UDim2.new(1,-12,1,-10)
box.Position = UDim2.new(0,6,0,5)
box.BackgroundColor3 = Library.Theme.Secondary
box.BorderSizePixel = 0
box.Text = config.Default or ""
box.PlaceholderText = config.Placeholder or "Text..."
box.PlaceholderColor3 = Library.Theme.SubText
box.TextColor3 = Library.Theme.Text
box.TextSize = 14
box.Font = Enum.Font.Garamond
box.ClearTextOnFocus = false
box.Parent = holder
corner(box,8)
stroke(box,Library.Theme.Border,1)
surfaceGradient(box)
innerBevel(box)
box.Focused:Connect(function()
Anim(box,{
BackgroundColor3 = Library.Theme.Element
},0.12)
end)
box.FocusLost:Connect(function()
Anim(box,{
BackgroundColor3 = Library.Theme.Secondary
},0.12)
safeCallback(config.Callback,box.Text)
end)
addTooltip(holder,config.Info)
local object = {}
function object:Set(value)
box.Text = tostring(value)
safeCallback(config.Callback,box.Text)
end
function object:Get()
return box.Text
end
return object
end
function tab:AddSlider(config)
config = config or {}
local column = getColumn(config)
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,0,0,48)
holder.BackgroundColor3 = Library.Theme.Element
holder.BorderSizePixel = 0
holder.Parent = column
corner(holder,10)
stroke(holder,Library.Theme.Border,1)
surfaceGradient(holder)
innerBevel(holder)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,-55,0,20)
label.Position = UDim2.new(0,8,0,3)
label.BackgroundTransparency = 1
label.Text = config.Name or "Slider"
label.TextColor3 = Library.Theme.Text
label.TextSize = 13
label.Font = Enum.Font.Garamond
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = holder
local valueLabel = Instance.new("TextLabel")
valueLabel.Size = UDim2.new(0,45,0,20)
valueLabel.Position = UDim2.new(1,-51,0,3)
valueLabel.BackgroundTransparency = 1
valueLabel.TextColor3 = Library.Theme.SubText
valueLabel.TextSize = 13
valueLabel.Font = Enum.Font.Garamond
valueLabel.TextXAlignment = Enum.TextXAlignment.Right
valueLabel.Parent = holder
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1,-16,0,5)
bar.Position = UDim2.new(0,8,0,32)
bar.BackgroundColor3 = Library.Theme.ToggleOff
bar.BorderSizePixel = 0
bar.Parent = holder
corner(bar,3)
surfaceGradient(bar)
local fill = Instance.new("Frame")
fill.Size = UDim2.new(0,0,1,0)
fill.BackgroundColor3 = Library.Theme.Accent
fill.BorderSizePixel = 0
fill.Parent = bar
corner(fill,3)
surfaceGradient(fill)
local min = config.Min or 0
local max = config.Max or 100
local value = config.Default or min
local dragging = false
local function setValue(v,callback)
value = math.clamp(v,min,max)
local percent = 0
if max ~= min then
percent = (value-min)/(max-min)
end
Anim(fill,{
Size = UDim2.new(percent,0,1,0)
},0.08)
valueLabel.Text = tostring(math.floor(value*100)/100)
if config.Flag then
Library.Flags[config.Flag] = value
end
if callback then
safeCallback(config.Callback,value)
end
end
local function updateFromPosition(x)
local percent = math.clamp(
(x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,
0,
1
)
setValue(min+(max-min)*percent,true)
end
bar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
updateFromPosition(input.Position.X)
end
end)
UserInputService.InputChanged:Connect(function(input)
if dragging and (
input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch
) then
updateFromPosition(input.Position.X)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
setValue(value,false)
addTooltip(holder,config.Info)
local object = {}
function object:Set(v)
setValue(v,true)
end
function object:Get()
return value
end
return object
end
function tab:AddGroup(config)
config = config or {}
local column = getColumn(config)
local group = Instance.new("Frame")
group.Name = config.Name or "Group"
group.Size = UDim2.new(1,0,0,0)
group.AutomaticSize = Enum.AutomaticSize.Y
group.BackgroundColor3 = Library.Theme.GroupBackground
group.BorderSizePixel = 0
group.Parent = column
corner(group,12)
stroke(group,Library.Theme.Border,1)
surfaceGradient(group)
local groupPadding = Instance.new("UIPadding")
groupPadding.PaddingTop = UDim.new(0,7)
groupPadding.PaddingBottom = UDim.new(0,8)
groupPadding.PaddingLeft = UDim.new(0,7)
groupPadding.PaddingRight = UDim.new(0,7)
groupPadding.Parent = group
local groupLayout = Instance.new("UIListLayout")
groupLayout.Padding = UDim.new(0,6)
groupLayout.SortOrder = Enum.SortOrder.LayoutOrder
groupLayout.Parent = group
local groupTitle
if config.Name and config.Name ~= "" then
groupTitle = Instance.new("TextLabel")
groupTitle.Name = "Title"
groupTitle.Size = UDim2.new(1,0,0,24)
groupTitle.BackgroundTransparency = 1
groupTitle.Text = Lt(config.Name)
LReg(groupTitle, "Text", config.Name, group)
LRegGroup(group, config.Name)
groupTitle.TextColor3 = Library.Theme.Text
groupTitle.TextSize = 15
groupTitle.Font = Enum.Font.Garamond
groupTitle.TextXAlignment = Enum.TextXAlignment.Left
groupTitle.LayoutOrder = -1000
groupTitle.Parent = group
if config.Info then
local groupInfo = Instance.new("TextLabel")
groupInfo.Name = "Info"
groupInfo.Size = UDim2.new(1,0,0,16)
groupInfo.BackgroundTransparency = 1
groupInfo.Text = Lt(config.Info)
LReg(groupInfo, "Text", config.Info, group)
groupInfo.TextColor3 = Library.Theme.SubText
groupInfo.TextSize = 11
groupInfo.Font = Enum.Font.Garamond
groupInfo.TextXAlignment = Enum.TextXAlignment.Left
groupInfo.LayoutOrder = -999
groupInfo.Parent = group
addTooltip(groupInfo,config.Info)
end
end
local groupObject = {}
function groupObject:SetTitle(text)
if groupTitle then
groupTitle.Text = tostring(text)
end
end
function groupObject:AddButton(buttonConfig)
buttonConfig = buttonConfig or {}
local button = Instance.new("TextButton")
button.Size = UDim2.new(1,0,0,34)
button.AutomaticSize = Enum.AutomaticSize.Y
button.TextWrapped = true
button.BackgroundColor3 = Library.Theme.Element
local buttonNameKey = buttonConfig.Name or "Button"
button.Text = Lt(buttonNameKey)
LReg(button, "Text", buttonNameKey, group)
button.TextColor3 = Library.Theme.Text
button.TextSize = 14
button.Font = Enum.Font.Garamond
button.AutoButtonColor = false
button.BorderSizePixel = 0
button.Parent = group
corner(button,10)
stroke(button,Library.Theme.Border,1)
surfaceGradient(button)
innerBevel(button)
buttonAnimation(
button,
Library.Theme.Element,
Library.Theme.AccentHover
)
button.MouseButton1Click:Connect(function()
buttonClickSound:Play()
safeCallback(buttonConfig.Callback)
end)
addTooltip(button,buttonConfig.Info)
return button
end
function groupObject:AddLabel(text)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,0,0,25)
label.BackgroundTransparency = 1
local labelTextKey = tostring(text or "")
label.Text = Lt(labelTextKey)
LReg(label, "Text", labelTextKey, group)
label.TextColor3 = Library.Theme.SubText
label.TextSize = 13
label.Font = Enum.Font.Garamond
label.TextWrapped = true
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = group
local object = {}
function object:Set(value)
label.Text = tostring(value)
end
return object
end
function groupObject:AddSection(text)
local section = Instance.new("TextLabel")
section.Size = UDim2.new(1,0,0,23)
section.BackgroundTransparency = 1
local sectionTextKey = tostring(text or "")
section.Text = Lt(sectionTextKey)
LReg(section, "Text", sectionTextKey, group)
section.TextColor3 = Library.Theme.Text
section.TextSize = 13
section.Font = Enum.Font.Garamond
section.TextXAlignment = Enum.TextXAlignment.Left
section.Parent = group
return section
end
function groupObject:AddToggle(toggleConfig)
toggleConfig = toggleConfig or {}
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,0,0,36)
holder.BackgroundColor3 = Library.Theme.Element
holder.BorderSizePixel = 0
holder.Parent = group
corner(holder,10)
stroke(holder,Library.Theme.Border,1)
surfaceGradient(holder)
innerBevel(holder)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,-55,1,0)
label.Position = UDim2.new(0,10,0,0)
label.BackgroundTransparency = 1
local toggleNameKey = toggleConfig.Name or "Toggle"
label.Text = Lt(toggleNameKey)
LReg(label, "Text", toggleNameKey, group)
label.TextColor3 = Library.Theme.Text
label.TextSize = 14
label.Font = Enum.Font.Garamond
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = holder
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0,38,0,20)
toggle.Position = UDim2.new(1,-46,0.5,-10)
toggle.BackgroundColor3 = Library.Theme.ToggleOff
toggle.Text = ""
toggle.AutoButtonColor = false
toggle.BorderSizePixel = 0
toggle.Parent = holder
corner(toggle,10)
surfaceGradient(toggle)
local knob = Instance.new("Frame")
knob.Size = UDim2.new(0,16,0,16)
knob.Position = UDim2.new(0,2,0.5,-8)
knob.BackgroundColor3 = Library.Theme.SubText
knob.BorderSizePixel = 0
knob.Parent = toggle
corner(knob,8)
surfaceGradient(knob)
local state = toggleConfig.Default == true
local function update(value,callback)
state = value
setSunk(toggle,state,0.12,1)
if callback then
sinkPress(holder,true,0.05)
task.delay(0.1,function()
sinkPress(holder,false,0.14)
end)
end
if state then
Spring(toggle,{
BackgroundColor3 = Library.Theme.Accent,
Size = UDim2.new(0,40,0,21)
})
Spring(knob,{
Position = UDim2.new(1,-18,0.5,-8),
BackgroundColor3 = Library.Theme.Text
})
else
Anim(toggle,{
BackgroundColor3 = Library.Theme.ToggleOff,
Size = UDim2.new(0,38,0,20)
})
Anim(knob,{
Position = UDim2.new(0,2,0.5,-8),
BackgroundColor3 = Library.Theme.SubText
})
end
if toggleConfig.Flag then
Library.Flags[toggleConfig.Flag] = state
end
if callback then
safeCallback(toggleConfig.Callback,state)
end
end
toggle.MouseButton1Click:Connect(function()
update(not state,true)
end)
update(state,false)
addTooltip(holder,toggleConfig.Info)
local object = {}
function object:Set(value)
update(value,true)
end
function object:Get()
return state
end
return object
end
function groupObject:AddTextbox(textboxConfig)
textboxConfig = textboxConfig or {}
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,0,0,36)
holder.BackgroundColor3 = Library.Theme.Element
holder.BorderSizePixel = 0
holder.Parent = group
corner(holder,10)
stroke(holder,Library.Theme.Border,1)
surfaceGradient(holder)
innerBevel(holder)
local box = Instance.new("TextBox")
box.Size = UDim2.new(1,-12,1,-10)
box.Position = UDim2.new(0,6,0,5)
box.BackgroundColor3 = Library.Theme.Secondary
box.BorderSizePixel = 0
box.Text = textboxConfig.Default or ""
local placeholderKey = textboxConfig.Placeholder or "Text..."
box.PlaceholderText = Lt(placeholderKey)
LReg(box, "PlaceholderText", placeholderKey, group)
box.PlaceholderColor3 = Library.Theme.SubText
box.TextColor3 = Library.Theme.Text
box.TextSize = 14
box.Font = Enum.Font.Garamond
box.ClearTextOnFocus = false
box.Parent = holder
corner(box,8)
stroke(box,Library.Theme.Border,1)
surfaceGradient(box)
innerBevel(box)
box.Focused:Connect(function()
Anim(box,{
BackgroundColor3 = Library.Theme.Element
},0.12)
end)
box.FocusLost:Connect(function()
Anim(box,{
BackgroundColor3 = Library.Theme.Secondary
},0.12)
safeCallback(textboxConfig.Callback,box.Text)
end)
addTooltip(holder,textboxConfig.Info)
local object = {}
function object:Set(value)
box.Text = tostring(value)
safeCallback(textboxConfig.Callback,box.Text)
end
function object:Get()
return box.Text
end
return object
end
function groupObject:AddSlider(sliderConfig)
sliderConfig = sliderConfig or {}
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,0,0,48)
holder.BackgroundColor3 = Library.Theme.Element
holder.BorderSizePixel = 0
holder.Parent = group
corner(holder,10)
stroke(holder,Library.Theme.Border,1)
surfaceGradient(holder)
innerBevel(holder)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,-55,0,20)
label.Position = UDim2.new(0,8,0,3)
label.BackgroundTransparency = 1
local sliderNameKey = sliderConfig.Name or "Slider"
label.Text = Lt(sliderNameKey)
LReg(label, "Text", sliderNameKey, group)
label.TextColor3 = Library.Theme.Text
label.TextSize = 13
label.Font = Enum.Font.Garamond
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = holder
local valueLabel = Instance.new("TextLabel")
valueLabel.Size = UDim2.new(0,45,0,20)
valueLabel.Position = UDim2.new(1,-51,0,3)
valueLabel.BackgroundTransparency = 1
valueLabel.TextColor3 = Library.Theme.SubText
valueLabel.TextSize = 13
valueLabel.Font = Enum.Font.Garamond
valueLabel.TextXAlignment = Enum.TextXAlignment.Right
valueLabel.Parent = holder
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1,-16,0,5)
bar.Position = UDim2.new(0,8,0,32)
bar.BackgroundColor3 = Library.Theme.ToggleOff
bar.BorderSizePixel = 0
bar.Parent = holder
corner(bar,3)
surfaceGradient(bar)
local fill = Instance.new("Frame")
fill.Size = UDim2.new(0,0,1,0)
fill.BackgroundColor3 = Library.Theme.Accent
fill.BorderSizePixel = 0
fill.Parent = bar
corner(fill,3)
surfaceGradient(fill)
local min = sliderConfig.Min or 0
local max = sliderConfig.Max or 100
local value = sliderConfig.Default or min
local dragging = false
local function setValue(v,callback)
value = math.clamp(v,min,max)
local percent = 0
if max ~= min then
percent = (value-min)/(max-min)
end
Anim(fill,{
Size = UDim2.new(percent,0,1,0)
},0.08)
valueLabel.Text = tostring(math.floor(value*100)/100)
if sliderConfig.Flag then
Library.Flags[sliderConfig.Flag] = value
end
if callback then
safeCallback(sliderConfig.Callback,value)
end
end
local function updateFromPosition(x)
local percent = math.clamp(
(x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,
0,
1
)
setValue(min+(max-min)*percent,true)
end
bar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
updateFromPosition(input.Position.X)
end
end)
UserInputService.InputChanged:Connect(function(input)
if dragging and (
input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch
) then
updateFromPosition(input.Position.X)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
setValue(value,false)
addTooltip(holder,sliderConfig.Info)
local object = {}
function object:Set(v)
setValue(v,true)
end
function object:Get()
return value
end
return object
end
function groupObject:AddElement(element)
element.Parent = group
return element
end
function groupObject:SetColumns(columns)
return
end
Window:_RegisterGroup(tab.Name,group,column,config)
table.insert(tab.Groups,groupObject)
table.insert(Window.Groups,groupObject)
return groupObject
end
function tab:Select()
for _,other in ipairs(Window.Tabs) do
other.Page.Visible = false
setSunk(other.Button,false,0.14)
Anim(other.Button,{
BackgroundTransparency = 1,
TextColor3 = Library.Theme.SubText,
Size = UDim2.new(1,0,0,34)
},0.14)
end
page.Visible = true
setSunk(tabButton,true,0.12)
tabButton.BackgroundTransparency = 1
tabButton.Size = UDim2.new(1,0,0,34)
Spring(tabButton,{
BackgroundTransparency = 0,
BackgroundColor3 = Library.Theme.Element,
TextColor3 = Library.Theme.Text,
Size = UDim2.new(1,0,0,36)
})
task.delay(0.12,function()
if Window.CurrentTab == tab then
Anim(tabButton,{
Size = UDim2.new(1,0,0,34)
},0.1)
end
end)
Window.CurrentTab = tab
end
tabButton.MouseButton1Click:Connect(function()
tabChangeSound:Play()
tab:Select()
end)
table.insert(Window.Tabs,tab)
if not Window.CurrentTab then
tab:Select()
end
return tab
end
Library._window = Window
return Window
end
end)
__x(function()
Library._style = {
stroke = stroke,
surfaceGradient = surfaceGradient,
innerBevel = innerBevel,
sinkPress = sinkPress,
setSunk = setSunk
}
end)
local Window
__x(function()
Window = Library:CreateWindow({
Name = "Legacy service SCRIPT",
Title = "Legacy Service",
Size = UDim2.new(0,500,0,340)
})
end)
local Players
__x(function()
Players = game:GetService("Players")
end)
local ReplicatedStorage
__x(function()
ReplicatedStorage = game:GetService("ReplicatedStorage")
end)
local currentState
local function getTime(player)
local leaderstats = player:FindFirstChild("leaderstats")
if not leaderstats then
return 0
end
local time = leaderstats:FindFirstChild("Time")
return time and time.Value or 0
end
local function countParts(player)
local function count(folderName, partName)
local folder = workspace:FindFirstChild(folderName)
if not folder then
return 0
end
local playerFolder = folder:FindFirstChild(player.Name)
if not playerFolder then
return 0
end
local amount = 0
for _, v in ipairs(playerFolder:GetDescendants()) do
if v:IsA("BasePart") and v.Name == partName then
amount += 1
end
end
return amount
end
local bricks = count("Bricks", "Brick")
if bricks > 0 then
return bricks
end
return count("Cubes", "Cube")
end
local function getNameColor(player)
if player.Team then
local teamName = player.Team.Name
if teamName == "Chosen" or teamName == "Admin" then
return Color3.fromRGB(210,170,60)
end
end
return Color3.fromRGB(110,125,145)
end
local function createBillboard(player, character)
end
local function onPlayer(player)
player.CharacterAdded:Connect(function(character)
createBillboard(player, character)
end)
if player.Character then
createBillboard(player, player.Character)
end
end
__x(function()
for _, player in ipairs(Players:GetPlayers()) do
onPlayer(player)
end
end)
__x(function()
Players.PlayerAdded:Connect(onPlayer)
end)
local StarterGui
__x(function()
StarterGui = game:GetService("StarterGui")
end)
local function notify(msg)
pcall(function()
StarterGui:SetCore("SendNotification", {
Title = "Brick Cube Detect",
Text = msg,
Duration = 5
})
end)
end
local GROUPS
__x(function()
GROUPS = {
{
Id = 66480509,
Text = "Cake Cult Member",
Color = Color3.fromRGB(80, 220, 255)
},
{
Id = 577101558,
Text = "ULTRAS OF ROBLOXIA (Raider Alert)",
Color = Color3.fromRGB(255, 60, 60)
}
}
end)
local function createTag(character, textValue, colorValue, name)
local head = character:FindFirstChild("Head")
if not head then
return
end
if head:FindFirstChild(name) then
return
end
local billboard = Instance.new("BillboardGui")
billboard.Name = name
billboard.ResetOnSpawn = false
billboard.Size = UDim2.new(1,0,1,0)
billboard.StudsOffset = Vector3.new(0,2.8,0)
billboard.AlwaysOnTop = true
billboard.MaxDistance = 150
billboard.Parent = head
local text = Instance.new("TextLabel")
text.BackgroundTransparency = 1
text.Size = UDim2.new(1,0,1,0)
text.Text = textValue
text.TextColor3 = colorValue
text.TextStrokeTransparency = 0
text.TextStrokeColor3 = Color3.new(0,0,0)
text.Font = Enum.Font.GothamBold
text.TextScaled = true
text.Parent = billboard
end
local function setupPlayer(player)
local playerGroups = {}
for _, info in ipairs(GROUPS) do
local success, result = pcall(function()
return player:IsInGroup(info.Id)
end)
if success and result then
table.insert(playerGroups, info)
end
end
if #playerGroups == 0 then
return
end
local function applyTags(character)
for _, info in ipairs(playerGroups) do
createTag(
character,
info.Text,
info.Color,
"GroupTag_"..info.Id
)
end
end
if player.Character then
applyTags(player.Character)
end
player.CharacterAdded:Connect(applyTags)
end
__x(function()
for _, player in ipairs(Players:GetPlayers()) do
setupPlayer(player)
end
end)
__x(function()
Players.PlayerAdded:Connect(setupPlayer)
end)
local Players
__x(function()
Players = game:GetService("Players")
end)
local RunService
__x(function()
RunService = game:GetService("RunService")
end)
local Stats
__x(function()
Stats = game:GetService("Stats")
end)
local player
__x(function()
player = Players.LocalPlayer
end)
local gui
__x(function()
gui = Instance.new("ScreenGui")
end)
__x(function()
gui:SetAttribute("LegacySkin", true)
end)
__x(function()
gui.Name = "PerfGui"
end)
__x(function()
gui:SetAttribute("LegacySkin", nil)
end)
__x(function()
gui.ResetOnSpawn = false
end)
__x(function()
gui.Parent = safeWait(player, "PlayerGui", 15)
end)
local infoLabel
__x(function()
infoLabel = Instance.new("TextLabel")
end)
__x(function()
infoLabel.Name = "Info"
end)
__x(function()
infoLabel.Size = UDim2.new(0, 420, 0, 22)
end)
__x(function()
infoLabel.Position = UDim2.new(0.5, -210, 1, -32)
end)
__x(function()
infoLabel.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
end)
__x(function()
infoLabel.BackgroundTransparency = 0.55
end)
__x(function()
infoLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
end)
__x(function()
infoLabel.TextStrokeTransparency = 0.65
end)
__x(function()
infoLabel.Font = Enum.Font.SourceSans
end)
__x(function()
infoLabel.TextSize = 15
end)
__x(function()
infoLabel.TextXAlignment = Enum.TextXAlignment.Center
end)
__x(function()
infoLabel.TextYAlignment = Enum.TextYAlignment.Center
end)
__x(function()
infoLabel.Parent = gui
end)
local corner
__x(function()
corner = Instance.new("UICorner")
end)
__x(function()
corner.CornerRadius = UDim.new(0, 5)
end)
__x(function()
corner.Parent = infoLabel
end)
local stroke
__x(function()
stroke = Instance.new("UIStroke")
end)
__x(function()
stroke.Thickness = 1
end)
__x(function()
stroke.Transparency = 0.8
end)
__x(function()
stroke.Parent = infoLabel
end)
local fps
__x(function()
fps = 0
end)
local frames
__x(function()
frames = 0
end)
local last
__x(function()
last = tick()
end)
__x(function()
RunService.RenderStepped:Connect(function()
frames += 1
local now = tick()
if now - last >= 1 then
fps = frames
frames = 0
last = now
end
local ping = 0
pcall(function()
ping = math.floor(
Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
)
end)
local dt = DateTime.now():ToLocalTime()
local time = string.format(
"%02d:%02d:%02d",
dt.Hour,
dt.Minute,
dt.Second
)
local timezone = os.date("%Z")
infoLabel.Text = string.format(
"Ping: %d ms  |  FPS: %d  |  %s (%s)  |  JobId: %s",
ping,
fps,
time,
timezone,
game.JobId
)
end)
end)
local TextChatService
__x(function()
TextChatService = game:GetService("TextChatService")
end)
local TweenService
__x(function()
TweenService = game:GetService("TweenService")
end)
local LocalPlayer = Players.LocalPlayer
local ADMIN_USERIDS
__x(function()
ADMIN_USERIDS = {
[7201591100] = true,
[4168972012] = true
}
end)
local adminGui
__x(function()
adminGui = Instance.new("ScreenGui")
end)
__x(function()
adminGui:SetAttribute("LegacySkin", true)
end)
__x(function()
adminGui.Name = "LegacyAdminUI"
end)
__x(function()
adminGui.ResetOnSpawn = false
end)
__x(function()
adminGui.Parent = LocalPlayer:WaitForChild("PlayerGui", 10)
end)
local function ShowWarn(reason)
local old = adminGui:FindFirstChild("WarnFrame")
if old then
old:Destroy()
end
local frame = Instance.new("Frame")
frame.Name = "WarnFrame"
frame.Size = UDim2.fromOffset(520,240)
frame.Position = UDim2.fromScale(0.5,0.5)
frame.AnchorPoint = Vector2.new(0.5,0.5)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BackgroundTransparency = 1
frame.BorderSizePixel = 0
frame.Parent = adminGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,16)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255,255,255)
stroke.Thickness = 2
stroke.Transparency = 1
stroke.Parent = frame
local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1,-20,0,80)
title.Position = UDim2.fromOffset(10,10)
title.Font = Enum.Font.SourceSansBold
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255,0,0)
title.TextTransparency = 1
title.Text = "U HAVE BEEN WARNED FOR:"
title.Parent = frame
local text = Instance.new("TextLabel")
text.BackgroundTransparency = 1
text.Size = UDim2.new(1,-20,1,-100)
text.Position = UDim2.fromOffset(10,90)
text.Font = Enum.Font.SourceSansBold
text.TextWrapped = true
text.TextScaled = true
text.TextColor3 = Color3.fromRGB(255,0,0)
text.TextTransparency = 1
text.Text = reason
text.Parent = frame
frame.Size = UDim2.fromOffset(200,90)
local popIn = TweenService:Create(
frame,
TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),
{
Size = UDim2.fromOffset(520,240),
BackgroundTransparency = 0.35
}
)
local fadeInTitle = TweenService:Create(
title,
TweenInfo.new(0.25),
{TextTransparency = 0}
)
local fadeInText = TweenService:Create(
text,
TweenInfo.new(0.25),
{TextTransparency = 0}
)
local fadeInStroke = TweenService:Create(
stroke,
TweenInfo.new(0.25),
{Transparency = 0}
)
popIn:Play()
fadeInTitle:Play()
fadeInText:Play()
fadeInStroke:Play()
task.delay(15,function()
if not frame.Parent then
return
end
local fadeOutFrame = TweenService:Create(
frame,
TweenInfo.new(0.35),
{BackgroundTransparency = 1}
)
local fadeOutTitle = TweenService:Create(
title,
TweenInfo.new(0.35),
{TextTransparency = 1}
)
local fadeOutText = TweenService:Create(
text,
TweenInfo.new(0.35),
{TextTransparency = 1}
)
local fadeOutStroke = TweenService:Create(
stroke,
TweenInfo.new(0.35),
{Transparency = 1}
)
fadeOutFrame:Play()
fadeOutTitle:Play()
fadeOutText:Play()
fadeOutStroke:Play()
fadeOutFrame.Completed:Wait()
if frame then
frame:Destroy()
end
end)
end
__x(function()
TextChatService.MessageReceived:Connect(function(message)
local source = message.TextSource
if not source or not ADMIN_USERIDS[source.UserId] then
return
end
local kickTarget = message.Text:match("^-Kick%s+(.+)$")
if kickTarget then
kickTarget = kickTarget:lower()
local name = LocalPlayer.Name:lower()
local display = LocalPlayer.DisplayName:lower()
if name:sub(1,#kickTarget) == kickTarget
or display:sub(1,#kickTarget) == kickTarget then
LocalPlayer:Kick("Kicked by Legacy Service Owner")
end
return
end
local warnTarget, reason = message.Text:match("^-Warn%s+(%S+)%s+(.+)$")
if warnTarget and reason then
warnTarget = warnTarget:lower()
local name = LocalPlayer.Name:lower()
local display = LocalPlayer.DisplayName:lower()
if name:sub(1,#warnTarget) == warnTarget
or display:sub(1,#warnTarget) == warnTarget then
ShowWarn(reason)
end
end
end)
end)
local channel
__x(function()
channel = TextChatService:FindFirstChild("TextChannels")
and TextChatService.TextChannels:FindFirstChild("RBXGeneral")
end)
local function getCurrentAdmin()
for _, player in ipairs(Players:GetPlayers()) do
if player.Team and player.Team.Name == "Chosen" then
return player
end
end
return nil
end
local function sendSystemMessages()
if not channel then
return
end
local admin = getCurrentAdmin()
local adminName = admin and admin.Name or "None"
channel:DisplaySystemMessage(
'<font color="rgb(0,255,0)">Thanks for using Legacy Service</font>'
)
channel:DisplaySystemMessage(
'<font color="rgb(0,255,0)">Current Admin: '..adminName..'</font>'
)
end
__x(function()
sendSystemMessages()
end)
local OWNER_USER_ID
__x(function()
OWNER_USER_ID = 7201591100
end)
local TESTER_USER_IDS
__x(function()
TESTER_USER_IDS = {
4168972012,
10489961730
}
end)
local COLLABORATOR_USER_ID
__x(function()
COLLABORATOR_USER_ID = 1874207784
end)
local function buildNameCard(head, name, title, subtitle, accent, height)
local TweenService = game:GetService("TweenService")
local gui = Instance.new("BillboardGui")
gui.Name = name
gui.Adornee = head
gui.Size = UDim2.fromOffset(224, 64)
gui.StudsOffset = Vector3.new(0, height or 3.2, 0)
gui.AlwaysOnTop = false
gui.MaxDistance = 650
gui.ResetOnSpawn = false
local card = Instance.new("Frame")
card.Name = "Card"
card.Size = UDim2.fromScale(1, 1)
card.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
card.BackgroundTransparency = 0.03
card.BorderSizePixel = 0
card.Parent = gui
local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 14)
cardCorner.Parent = card
local surface = Instance.new("UIGradient")
surface.Rotation = 90
surface.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 150, 158))
surface.Parent = card
local rim = Instance.new("UIStroke")
rim.Color = Color3.fromRGB(255, 255, 255)
rim.Thickness = 2
rim.Transparency = 0.1
rim.Parent = card
local rimGradient = Instance.new("UIGradient")
rimGradient.Rotation = 45
rimGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, accent),
ColorSequenceKeypoint.new(0.55, Color3.fromRGB(46, 36, 34)),
ColorSequenceKeypoint.new(1, Color3.new(accent.R * 0.7, accent.G * 0.7, accent.B * 0.7))
})
rimGradient.Parent = rim
TweenService:Create(
rim,
TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{Transparency = 0.6}
):Play()
local emblem = Instance.new("Frame")
emblem.Position = UDim2.fromOffset(10, 13)
emblem.Size = UDim2.fromOffset(38, 38)
emblem.BackgroundColor3 = accent
emblem.BorderSizePixel = 0
emblem.Parent = card
local emblemCorner = Instance.new("UICorner")
emblemCorner.CornerRadius = UDim.new(1, 0)
emblemCorner.Parent = emblem
local emblemGradient = Instance.new("UIGradient")
emblemGradient.Rotation = 90
emblemGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 110, 100))
emblemGradient.Parent = emblem
local emblemStroke = Instance.new("UIStroke")
emblemStroke.Color = Color3.fromRGB(12, 12, 14)
emblemStroke.Thickness = 2
emblemStroke.Parent = emblem
local letter = Instance.new("TextLabel")
letter.BackgroundTransparency = 1
letter.Size = UDim2.fromScale(1, 1)
letter.Font = Enum.Font.Garamond
letter.TextSize = 28
letter.TextColor3 = Color3.fromRGB(255, 247, 237)
letter.TextStrokeTransparency = 0.6
letter.TextStrokeColor3 = Color3.fromRGB(40, 20, 12)
letter.Text = "L"
letter.Parent = emblem
local titleLabel = Instance.new("TextLabel")
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.fromOffset(58, 9)
titleLabel.Size = UDim2.new(1, -66, 0, 22)
titleLabel.Font = Enum.Font.Garamond
titleLabel.TextScaled = true
titleLabel.TextColor3 = Color3.fromRGB(242, 236, 226)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextStrokeTransparency = 0.7
titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
titleLabel.Text = title
titleLabel.Parent = card
local titleLimit = Instance.new("UITextSizeConstraint")
titleLimit.MaxTextSize = 19
titleLimit.MinTextSize = 10
titleLimit.Parent = titleLabel
local subtitleLabel = Instance.new("TextLabel")
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Position = UDim2.fromOffset(58, 32)
subtitleLabel.Size = UDim2.new(1, -66, 0, 14)
subtitleLabel.Font = Enum.Font.Garamond
subtitleLabel.TextSize = 14
subtitleLabel.TextColor3 = Color3.fromRGB(172, 164, 155)
subtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
subtitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
subtitleLabel.TextStrokeTransparency = 0.7
subtitleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
subtitleLabel.Text = subtitle
subtitleLabel.Parent = card
local line = Instance.new("Frame")
line.Position = UDim2.fromOffset(58, 51)
line.Size = UDim2.fromOffset(46, 3)
line.BackgroundColor3 = accent
line.BorderSizePixel = 0
line.Parent = card
local lineCorner = Instance.new("UICorner")
lineCorner.CornerRadius = UDim.new(1, 0)
lineCorner.Parent = line
gui.Parent = head
if Library._onNewGui then
pcall(Library._onNewGui, gui)
end
return gui
end
__x(function()
Library._card = buildNameCard
end)
__x(function()
Library._fixedRole = function(player)
if player.UserId == OWNER_USER_ID then
return "Legacy Service Owner", Color3.fromRGB(232,190,92)
end
if table.find(TESTER_USER_IDS,player.UserId) then
return "Legacy Service Tester", Color3.fromRGB(90,200,210)
end
if player.UserId == COLLABORATOR_USER_ID then
return "Colaborator??", Color3.fromRGB(170,110,230)
end
return nil
end
end)
local function check()
local works =
ReplicatedStorage:FindFirstChild("Brick")
or ReplicatedStorage:FindFirstChild("Cube")
if works and currentState ~= true then
currentState = true
notify("Bkit Isnt breaked, It works Here")
elseif not works and currentState ~= false then
currentState = false
notify("Bkit is Breaked, Doesnt work here")
end
end
__x(function()
check()
end)
__x(function()
ReplicatedStorage.ChildAdded:Connect(check)
end)
__x(function()
ReplicatedStorage.ChildRemoved:Connect(check)
end)
__x(function()
task.spawn(function()
while task.wait(1) do
check()
end
end)
end)
local NS
__x(function()
NS = Window:AddTab("📂Normal Server")
end)
local OG
__x(function()
OG = Window:AddTab("💼OG Server")
end)
local Extra
__x(function()
Extra = Window:AddTab("🛒Extras")
end)
local Settings
__x(function()
Settings = Window:AddTab("⚙️Settings")
end)
local Main67
__x(function()
Main67 = NS:AddGroup({
Name = "Main🌐",
Info = "Main🌐",
Side = "Left"
})
end)
local Chat67
__x(function()
Chat67 = NS:AddGroup({
Name = "Chat💬",
Info = "Chat💬",
Side = "Right"
})
end)
local Raid67
__x(function()
Raid67 = NS:AddGroup({
Name = "Raid🧨",
Info = "Chat🧨",
Side = "Left"
})
end)
local Tool67
__x(function()
Tool67 = NS:AddGroup({
Name = "Tools⚒️",
Info = "Tools⚒️",
Side = "Right"
})
end)
local CM67
__x(function()
CM67 = NS:AddGroup({
Name = "Crash Machine💥",
Info = "Crash machines💥",
Side = "Left"
})
end)
local BT67
__x(function()
BT67 = NS:AddGroup({
Name = "Bypass Tools🔨",
Info = "Bypass Tools🔨",
Side = "Right"
})
end)
local Anti67
__x(function()
Anti67 = NS:AddGroup({
Name = "Antis🛡",
Info = "Antis🛡",
Side = "Left"
})
end)
local FlingState
__x(function()
FlingState = { on = false, speed = 750, cooldowns = {}, conn = nil }
end)
__x(function()
Anti67:AddSlider({
Name = "Fling Speed",
Info = "Speed in studs per second that counts as a fling",
Min = 300,
Max = 3000,
Step = 10,
Default = 750,
Callback = function(value)
FlingState.speed = value
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Fling Detector",
Info = "Reports players moving too fast by sending ;noclip with their name in the chat",
Default = false,
Callback = function(value)
FlingState.on = value
if FlingState.conn then
FlingState.conn:Disconnect()
FlingState.conn = nil
end
if not value then
return
end
local TextChatService = game:GetService("TextChatService")
FlingState.conn = game:GetService("RunService").Heartbeat:Connect(function()
local now = tick()
for _, plr in ipairs(game:GetService("Players"):GetPlayers()) do
local c = plr.Character
local hrp = c and c:FindFirstChild("HumanoidRootPart")
if hrp and hrp.AssemblyLinearVelocity.Magnitude > FlingState.speed then
local last = FlingState.cooldowns[plr.UserId]
if not last or now - last >= 5 then
FlingState.cooldowns[plr.UserId] = now
local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
if channel then
channel:SendAsync(";noclip " .. plr.Name)
end
end
end
end
end)
end
})
end)
local Nostalgia67
__x(function()
Nostalgia67 = NS:AddGroup({
Name = "Nostalgia🚬",
Info = "Nostalgia🚬",
Side = "Right"
})
end)
local ES67
__x(function()
ES67 = NS:AddGroup({
Name = "Enlighten Stash📥",
Info = "Enlighten Stash📥",
Side = "Left"
})
end)
local UA67
__x(function()
UA67 = NS:AddGroup({
Name = "Unanchor Abuse📀",
Info = "Unanchor Abuse📀",
Side = "Right"
})
end)
local LP67
__x(function()
LP67 = NS:AddGroup({
Name = "Local Player👤",
Info = "Local Player👤",
Side = "Left"
})
end)
local Canvas
__x(function()
Canvas = NS:AddGroup({
Name = "Canvas📜",
Info = "Canvas📜",
Side = "Right"
})
end)
local Building67
__x(function()
Building67 = NS:AddGroup({
Name = "Building🏗",
Info = "Building🏗",
Side = "Left"
})
end)
local Gears67
__x(function()
Gears67 = NS:AddGroup({
Name = "Gears🚧",
Info = "Gears🚧",
Side = "Left"
})
end)
local Utils67
__x(function()
Utils67 = NS:AddGroup({
Name = "Utils⛏️",
Info = "Utilidades⛏️",
Side = "Right"
})
end)
__x(function()
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local LP = game:GetService("Players").LocalPlayer
local DIR = "LegacyService/Addons"
local ENABLED_FILE = DIR .. "/enabled.json"
local M = {loaded = {}, enabled = {}, toggles = {}}
local function notify(title, text)
pcall(function() StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = 6}) end)
end
local function ensure(path)
pcall(function()
if makefolder and not (isfolder and isfolder(path)) then makefolder(path) end
end)
end
local function readText(path)
if not (isfile and readfile and isfile(path)) then return nil end
local ok, t = pcall(readfile, path)
return ok and t or nil
end
local function writeText(path, text)
if not writefile then return false end
return (pcall(writefile, path, text))
end
local function loadEnabled()
local t = readText(ENABLED_FILE)
if not t then return end
local ok, d = pcall(function() return HttpService:JSONDecode(t) end)
if ok and type(d) == "table" then M.enabled = d end
end
local function saveEnabled()
ensure("LegacyService")
ensure(DIR)
writeText(ENABLED_FILE, HttpService:JSONEncode(M.enabled))
end
-- what an addon receives: its own groups and helpers, never Legacy Service's source
local function makeApi(name)
local api = {}
api.name = name
api.Library = Library
api.LocalPlayer = LP
api.Group = function(groupName, info, side)
return NS:AddGroup({Name = groupName, Info = info or "", Side = side or "Right"})
end
api.Notify = function(title, text)
notify(title or name, text or "")
end
api.AutoBuild = function() return _G.LegacyAutoBuild end
api.Tab = function(tabName)
local win = Library._window
if not win then
notify(name, "this version of the UI has no window to add a tab to")
return nil
end
return win:AddTab(tabName)
end
api.Icon = function(config)
config = config or {}
local iconName = tostring(config.Name or name)
local gui = _G.LegacyAddonIconsGui
if not gui then
gui = Instance.new("ScreenGui")
gui.Name = "LegacyAddonIcons"
gui.ResetOnSpawn = false
gui.DisplayOrder = 900
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end
local row = Instance.new("Frame")
row.Name = "Row"
row.Size = UDim2.new(0, 56, 1, -120)
row.Position = UDim2.fromOffset(10, 90)
row.BackgroundTransparency = 1
row.Parent = gui
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = row
_G.LegacyAddonIconsGui = gui
end
local row = gui:FindFirstChild("Row")
local btn = Instance.new("ImageButton")
btn.Size = UDim2.fromOffset(48, 48)
btn.BackgroundColor3 = Color3.fromRGB(27, 40, 56)
btn.BorderSizePixel = 0
btn.AutoButtonColor = true
btn.Name = iconName
btn.LayoutOrder = #row:GetChildren()
btn.Parent = row
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = btn
local hasImage = config.ImageId ~= nil and tostring(config.ImageId) ~= ""
if hasImage then
btn.Image = "rbxassetid://" .. tostring(config.ImageId):gsub("[^%d]", "")
btn.ScaleType = Enum.ScaleType.Fit
else
local letter = Instance.new("TextLabel")
letter.Size = UDim2.new(1, 0, 1, 0)
letter.BackgroundTransparency = 1
letter.Text = string.upper(iconName:sub(1, 1))
letter.TextColor3 = Color3.fromRGB(102, 192, 244)
letter.Font = Enum.Font.GothamBold
letter.TextSize = 22
letter.Parent = btn
end
btn.MouseButton1Click:Connect(function()
if config.Callback then
local ok, err = pcall(config.Callback)
if not ok then notify(name, "icon error: " .. tostring(err)) end
end
end)
return btn
end
return api
end
local function parseAddon(code)
local fn, err = loadstring(code)
if not fn then return nil, "compile error: " .. tostring(err) end
local ok, result = pcall(fn)
if not ok then return nil, "runtime error: " .. tostring(result) end
if type(result) ~= "table" then return nil, "an addon must return a table" end
return result
end
local function startAddon(name, code)
local addon, err = parseAddon(code)
if not addon then
notify("Addon " .. name, err)
return false, err
end
local api = makeApi(name)
local okLoad, errLoad = pcall(function()
if addon.onLoad then addon.onLoad(api) end
end)
if not okLoad then
notify("Addon " .. name, "onLoad error: " .. tostring(errLoad))
return false, errLoad
end
M.loaded[name] = {addon = addon, api = api}
return true
end
local function stopAddon(name)
local e = M.loaded[name]
if e and e.addon.onUnload then
pcall(e.addon.onUnload, e.api)
end
M.loaded[name] = nil
end
local function safeName(name)
local s = tostring(name):gsub("[^%w%s%-_]", ""):sub(1, 40)
if s == "" then s = "addon" end
return s
end
local function listFiles()
local out = {}
if not (listfiles and isfolder and isfolder(DIR)) then return out end
local ok, paths = pcall(listfiles, DIR)
if not ok or type(paths) ~= "table" then return out end
for _, p in ipairs(paths) do
local fname = tostring(p):match("([^/\\]+)$")
if fname and fname:sub(-4) == ".lua" then
out[#out + 1] = fname:sub(1, -5)
end
end
table.sort(out)
return out
end
local function ensureToggle(name)
if M.toggles[name] then return end
M.toggles[name] = true
local group = NS:AddGroup({Name = "Addon: " .. name, Info = "Turn this addon on or off", Side = "Right"})
group:AddToggle({
Name = name,
Info = "On loads the addon, off unloads it. Its groups stay until you restart",
Default = M.enabled[name] ~= false,
Callback = function(v)
M.enabled[name] = v
saveEnabled()
if v then
local code = readText(DIR .. "/" .. name .. ".lua")
if code then startAddon(name, code) end
else
stopAddon(name)
end
end,
})
end
M.importCode = function(name, code)
ensure("LegacyService")
ensure(DIR)
local safe = safeName(name)
if not writeText(DIR .. "/" .. safe .. ".lua", code) then
return false, "this executor has no writefile"
end
M.enabled[safe] = true
saveEnabled()
ensureToggle(safe)
return startAddon(safe, code)
end
M.deleteFile = function(name)
local safe = safeName(name)
stopAddon(safe)
if delfile and isfile and isfile(DIR .. "/" .. safe .. ".lua") then
pcall(delfile, DIR .. "/" .. safe .. ".lua")
end
M.enabled[safe] = nil
saveEnabled()
end
M.list = listFiles
M.readCode = function(name)
return readText(DIR .. "/" .. safeName(name) .. ".lua")
end
-- tutorial text lives here and is translated through LT/Lt like the rest of the hub
local TUT_SECTIONS = {
{t = "What is an addon", p = "An addon is a Lua file that returns a table. Legacy Service loads it, calls its onLoad function and gives it an api table. Through that api the addon adds its own groups, buttons, toggles and tabs. You never need Legacy Service's source code, and an addon cannot see how the hub is built inside.", es = "Un addon es un archivo Lua que devuelve una tabla. Legacy Service lo carga, llama a su función onLoad y le da una tabla api. Con esa api el addon agrega sus propios groups, botones, toggles y secciones. Nunca necesitas el código fuente de Legacy Service, y un addon no ve cómo está construido el hub por dentro.", pt = "Um addon é um arquivo Lua que retorna uma tabela. O Legacy Service o carrega, chama sua função onLoad e entrega uma tabela api. Com essa api o addon adiciona seus próprios groups, botões, toggles e seções. Você nunca precisa do código-fonte do Legacy Service, e um addon não vê como o hub é construído por dentro.", code = nil},
{t = "Minimal addon", p = "This is the smallest addon that works. Copy it, change the names and publish or save it. onLoad runs once when the addon turns on. Everything you create there stays until you restart.", es = "Este es el addon más chico que funciona. Cópialo, cambia los nombres y publícalo o guárdalo. onLoad se ejecuta una vez cuando el addon se enciende. Todo lo que crees ahí se queda hasta reiniciar.", pt = "Este é o menor addon que funciona. Copie, troque os nomes e publique ou salve. onLoad roda uma vez quando o addon liga. Tudo que você criar ali fica até reiniciar.", code = [[
return {
	name = "My addon",
	onLoad = function(api)
		local g = api.Group("My addon", "Info", "Right")
		g:AddLabel("Hello!")
	end,
}]]},
{t = "api.Group", p = "api.Group(name, info, side) creates a group inside the NS tab. name is the title shown on the group, info is the small text under it, and side is \"Left\" or \"Right\" to choose the column. Everything you put in the group uses the normal group API (buttons, toggles, sliders, textboxes, labels, sections). If you want your own tab instead of NS, use api.Tab (see Custom tab).", es = "api.Group(nombre, info, lado) crea un group dentro de la pestaña NS. nombre es el título del group, info es el texto chiquito debajo, y lado es \"Left\" o \"Right\" para elegir la columna. Todo lo que pongas en el group usa la API normal de groups (botones, toggles, sliders, casillas, labels, secciones). Si quieres tu propia pestaña en vez de NS, usa api.Tab (ver Pestaña propia).", pt = "api.Group(nome, info, lado) cria um group dentro da aba NS. nome é o título do group, info é o texto pequeno embaixo, e lado é \"Left\" ou \"Right\" para escolher a coluna. Tudo que você colocar no group usa a API normal de groups (botões, toggles, sliders, caixas, labels, seções). Se quiser a sua própria aba em vez do NS, use api.Tab (veja Aba própria).", code = nil},
{t = "Button", p = "AddButton creates a button. Callback runs every time it is tapped. Info is the small text under the name. Buttons are the right choice for actions: publish, refresh, open a window, reset something.", es = "AddButton crea un botón. Callback se ejecuta cada vez que lo tocas. Info es el texto chiquito debajo del nombre. Los botones sirven para acciones: publicar, recargar, abrir una ventana, reiniciar algo.", pt = "AddButton cria um botão. Callback roda toda vez que você toca. Info é o texto pequeno embaixo do nome. Botões servem para ações: publicar, recarregar, abrir uma janela, reiniciar algo.", code = [[
g:AddButton({
	Name = "Click me",
	Info = "Text under the name",
	Callback = function()
		api.Notify("Hi", "clicked")
	end,
})]]},
{t = "Toggle", p = "AddToggle creates an on/off switch. Default is the starting state. Callback receives true when it is turned on and false when it is turned off. Use toggles for features that stay on until you turn them off.", es = "AddToggle crea un interruptor encendido/apagado. Default es el estado inicial. Callback recibe true cuando se enciende y false cuando se apaga. Usa toggles para funciones que se quedan activas hasta que las apagas.", pt = "AddToggle cria um interruptor ligado/desligado. Default é o estado inicial. Callback recebe true quando liga e false quando desliga. Use toggles para funções que ficam ativas até você desligar.", code = [[
g:AddToggle({
	Name = "Feature",
	Default = false,
	Callback = function(value)
		print("Feature is", value)
	end,
})]]},
{t = "Slider", p = "AddSlider creates a bar you drag to pick a number. Min and Max set the range, Default is the starting value. Callback receives the number each time it changes, already inside Min and Max.", es = "AddSlider crea una barra que arrastras para elegir un número. Min y Max definen el rango, Default es el valor inicial. Callback recibe el número cada vez que cambia, ya dentro de Min y Max.", pt = "AddSlider cria uma barra que você arrasta para escolher um número. Min e Max definem o intervalo, Default é o valor inicial. Callback recebe o número toda vez que muda, já dentro de Min e Max.", code = [[
g:AddSlider({
	Name = "Speed",
	Min = 0,
	Max = 100,
	Default = 50,
	Callback = function(value)
		print("speed", value)
	end,
})]]},
{t = "Textbox", p = "AddTextbox creates a text box. Placeholder is the gray hint shown when it is empty. Callback runs when you leave the box (not on every letter). box:Get() returns the current text at any time, and box:Set(text) writes new text into it.", es = "AddTextbox crea una casilla de texto. Placeholder es la pista gris que se ve cuando está vacía. Callback se ejecuta al salir de la casilla (no en cada letra). box:Get() devuelve el texto actual en cualquier momento, y box:Set(texto) escribe un texto nuevo.", pt = "AddTextbox cria uma caixa de texto. Placeholder é a dica cinza que aparece quando está vazia. Callback roda ao sair da caixa (não a cada letra). box:Get() devolve o texto atual a qualquer momento, e box:Set(texto) escreve um texto novo.", code = [[
local box = g:AddTextbox({
	Placeholder = "Type here",
	Callback = function(text)
		print("you wrote", text)
	end,
})
print(box:Get())
box:Set("new text")]]},
{t = "Label and Section", p = "AddLabel creates a line of text you can change later with label:Set(text), useful for status messages. AddSection adds a bold title line inside the group to split it into parts.", es = "AddLabel crea una línea de texto que puedes cambiar después con label:Set(texto), útil para estados. AddSection agrega una línea de título en negrita dentro del group para dividirlo en partes.", pt = "AddLabel cria uma linha de texto que você pode mudar depois com label:Set(texto), útil para status. AddSection adiciona uma linha de título em negrito dentro do group para dividi-lo em partes.", code = [[
local status = g:AddLabel("Ready")
status:Set("Working...")
g:AddSection("Settings")]]},
{t = "Custom tab", p = "api.Tab(name) adds a new tab to the main window, next to NS, so your addon does not have to put everything inside NS. Then you create groups on that tab with tab:AddGroup, exactly like NS. This is the way to make your own section. If the UI does not expose a window, api.Tab returns nil and shows a notification.", es = "api.Tab(nombre) agrega una pestaña nueva a la ventana principal, al lado de NS, para que tu addon no tenga que poner todo dentro de NS. Luego creas groups en esa pestaña con tab:AddGroup, igual que en NS. Así haces tu propia sección. Si la UI no expone una ventana, api.Tab devuelve nil y muestra un aviso.", pt = "api.Tab(nome) adiciona uma aba nova à janela principal, ao lado do NS, para que seu addon não precise colocar tudo dentro do NS. Depois você cria groups nessa aba com tab:AddGroup, igual ao NS. Assim você faz a sua própria seção. Se a UI não expuser uma janela, api.Tab devolve nil e mostra um aviso.", code = [[
local tab = api.Tab("My addon")
if tab then
	local g = tab:AddGroup({ Name = "Controls", Info = "Inside my own tab", Side = "Left" })
	g:AddButton({ Name = "Hello", Callback = function() end })
end]]},
{t = "Icon in the topbar", p = "api.Icon makes a square button on the left side of the screen. Pass ImageId with only the number of the image asset. If you leave it out, a square with the first letter of the name is used. The icon never shows any source code, only the image or the letter. Callback runs when it is tapped.", es = "api.Icon crea un botón cuadrado a la izquierda de la pantalla. Pasa ImageId con solo el número del asset de imagen. Si lo omites, se usa un cuadro con la primera letra del nombre. El icono nunca muestra código fuente, solo la imagen o la letra. Callback se ejecuta al tocarlo.", pt = "api.Icon cria um botão quadrado à esquerda da tela. Passe ImageId só com o número do asset de imagem. Se omitir, usa um quadrado com a primeira letra do nome. O ícone nunca mostra código-fonte, só a imagem ou a letra. Callback roda ao tocar.", code = [[
api.Icon({
	Name = "My addon",
	ImageId = "1234567890",
	Callback = function()
		print("icon tapped")
	end,
})]]},
{t = "Notify and Auto Build", p = "api.Notify(title, text) shows a message on screen. api.AutoBuild() gives you the Auto Build state, for example selectedBuild, which is the build you picked in its list. It returns nil when Auto Build is not loaded.", es = "api.Notify(título, texto) muestra un mensaje en pantalla. api.AutoBuild() te da el estado de Auto Build, por ejemplo selectedBuild, que es la build que elegiste en su lista. Devuelve nil si Auto Build no está cargado.", pt = "api.Notify(título, texto) mostra uma mensagem na tela. api.AutoBuild() dá o estado do Auto Build, por exemplo selectedBuild, que é a build que você escolheu na lista. Devolve nil se o Auto Build não estiver carregado.", code = [[
api.Notify("Title", "Text")
local ab = api.AutoBuild()
print(ab and ab.selectedBuild)]]},
{t = "Unloading", p = "When you turn the addon off in the Addons group, onUnload runs once. Disconnect every event you connected and stop every loop there, so nothing keeps running after the addon is off. The groups and tabs you already created stay visible until you restart, but they stop doing anything if you disconnected them.", es = "Cuando apagas el addon en el group Addons, se ejecuta onUnload una vez. Desconecta cada evento que conectaste y para cada loop ahí, para que nada siga corriendo con el addon apagado. Los groups y pestañas que ya creaste siguen visibles hasta reiniciar, pero dejan de hacer algo si los desconectaste.", pt = "Quando você desliga o addon no group Addons, onUnload roda uma vez. Desconecte cada evento que conectou e pare cada loop ali, para que nada continue rodando com o addon desligado. Os groups e abas que você já criou ficam visíveis até reiniciar, mas param de fazer algo se você os desconectou.", code = [[
local conn
onLoad = function(api)
	conn = game:GetService("RunService").Heartbeat:Connect(function() end)
end,
onUnload = function(api)
	if conn then conn:Disconnect() end
end]]},
{t = "Publishing", p = "Open the Workshop and go to the Addons tab. Write a name, a description, an optional image id for the card, and paste the code (or use FROM PASTE for large code). Then press PUBLISH ADDON. The code is checked to compile before uploading, so syntax errors are caught first.", es = "Abre el Workshop y ve a la pestaña Addons. Escribe un nombre, una descripción, un image id opcional para la tarjeta, y pega el código (o usa FROM PASTE si es largo). Luego presiona PUBLISH ADDON. El código se revisa que compile antes de subir, así que los errores de sintaxis se detectan primero.", pt = "Abra o Workshop e vá à aba Addons. Escreva um nome, uma descrição, um image id opcional para o cartão, e cole o código (ou use FROM PASTE se for grande). Depois aperte PUBLISH ADDON. O código é verificado para compilar antes de subir, então erros de sintaxe são pegos primeiro.", code = nil},
{t = "Safety", p = "An addon runs with the same permissions as your executor: it can read files, make web requests and do anything a script can. Install only addons from people you trust, and read the code before you turn one on.", es = "Un addon corre con los mismos permisos que tu ejecutor: puede leer archivos, hacer peticiones web y hacer todo lo que puede un script. Instala solo addons de gente de confianza, y lee el código antes de encenderlo.", pt = "Um addon roda com as mesmas permissões do seu executor: pode ler arquivos, fazer requisições web e fazer tudo que um script pode. Instale apenas addons de pessoas confiáveis, e leia o código antes de ligar.", code = nil},
}
for _, sec in ipairs(TUT_SECTIONS) do
LT(sec.t, sec.es, sec.pt)
LT(sec.p, sec.es, sec.pt)
end
LT("Addon tutorial", "Tutorial de addons", "Tutorial de addons")
LT("Open tutorial", "Abrir tutorial", "Abrir tutorial")
LT("Opens the addon tutorial with examples of every element", "Abre el tutorial de addons con ejemplos de cada elemento", "Abre o tutorial de addons com exemplos de cada elemento")
LT("Addon Tutorial", "Tutorial de addons", "Tutorial de addons")
LT("How to make addons and plugins", "Cómo crear addons y plugins", "Como criar addons e plugins")
LT("Addons", "Addons", "Addons")
LT("Turn this addon on or off", "Enciende o apaga este addon", "Liga ou desliga este addon")
LT("On loads the addon, off unloads it. Its groups stay until you restart", "Encendido lo carga, apagado lo descarga. Sus groups siguen hasta reiniciar", "Ligado carrega o addon, desligado descarrega. Seus groups ficam até reiniciar")
LT("COPY TEXT", "COPIAR TEXTO", "COPIAR TEXTO")
LT("Copied the code", "Código copiado", "Código copiado")
LT("This executor has no clipboard", "Este ejecutor no tiene portapapeles", "Este executor não tem área de transferência")

local function tutColor(key, fallback)
local ok, v = pcall(function() return Library.Theme[key] end)
if ok and typeof(v) == "Color3" then return v end
return fallback
end
local function tutButton(parent, text, size, pos, color)
local b = Instance.new("TextButton")
b.Size = size
b.Position = pos
b.BackgroundColor3 = color
b.Text = text
b.TextColor3 = Color3.new(1, 1, 1)
b.Font = Enum.Font.GothamBold
b.TextSize = 13
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.Parent = parent
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 6)
c.Parent = b
pcall(function()
Library._style.stroke(b, Library.Theme.Border, 1)
Library._style.surfaceGradient(b)
Library._style.innerBevel(b)
end)
local hover = color:Lerp(Color3.new(1, 1, 1), 0.15)
local TweenSvc = game:GetService("TweenService")
b.MouseEnter:Connect(function() TweenSvc:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = hover}):Play() end)
b.MouseLeave:Connect(function() TweenSvc:Create(b, TweenInfo.new(0.14), {BackgroundColor3 = color}):Play() end)
return b
end
local function copyCode(code)
local fn = setclipboard or toclipboard or set_clipboard
if fn then
pcall(fn, code)
notify("Tutorial", Lt("Copied the code"))
else
notify("Tutorial", Lt("This executor has no clipboard"))
end
end
local tutWin
local function openTutorial()
if tutWin then
tutWin:Destroy()
tutWin = nil
end
local UIS = game:GetService("UserInputService")
local vp = workspace.CurrentCamera.ViewportSize
local BASE_W, BASE_H = 640, 680
local fit = math.max(0.3, math.min(1, (vp.X - 16) / BASE_W, (vp.Y - 40) / BASE_H))
tutWin = Instance.new("ScreenGui")
tutWin.Name = "LegacyAddonTutorial"
tutWin.ResetOnSpawn = false
tutWin.DisplayOrder = 960
pcall(function() tutWin.Parent = game:GetService("CoreGui") end)
if not tutWin.Parent then tutWin.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(BASE_W, BASE_H)
main.Position = UDim2.fromOffset(math.floor((vp.X - BASE_W * fit) / 2), math.floor((vp.Y - BASE_H * fit) / 2))
main.BackgroundColor3 = tutColor("Background", Color3.fromRGB(28, 28, 31))
main.BorderSizePixel = 0
main.Parent = tutWin
local sc = Instance.new("UIScale")
sc.Scale = fit
sc.Parent = main
local mc = Instance.new("UICorner")
mc.CornerRadius = UDim.new(0, 10)
mc.Parent = main
pcall(function() Library._style.stroke(main, Library.Theme.Border, 1) end)
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 40)
top.BackgroundColor3 = tutColor("Secondary", Color3.fromRGB(34, 34, 37))
top.BorderSizePixel = 0
top.Active = true
top.Parent = main
local tc = Instance.new("UICorner")
tc.CornerRadius = UDim.new(0, 10)
tc.Parent = top
local head = Instance.new("TextLabel")
head.Size = UDim2.new(1, -60, 1, 0)
head.Position = UDim2.fromOffset(12, 0)
head.BackgroundTransparency = 1
head.Text = Lt("Addon tutorial")
head.TextColor3 = tutColor("Text", Color3.new(1, 1, 1))
head.Font = Enum.Font.GothamBold
head.TextSize = 17
head.TextXAlignment = Enum.TextXAlignment.Left
head.Parent = top
local close = tutButton(top, "X", UDim2.fromOffset(28, 26), UDim2.new(1, -36, 0, 7), Color3.fromRGB(190, 60, 60))
close.MouseButton1Click:Connect(function() tutWin.Enabled = false end)
local dragging, dragStart, startAbs = false, nil, nil
top.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startAbs = main.AbsolutePosition
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
UIS.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local d = input.Position - dragStart
local v = workspace.CurrentCamera.ViewportSize
main.Position = UDim2.fromOffset(math.clamp(startAbs.X + d.X, -main.AbsoluteSize.X + 80, v.X - 80), math.clamp(startAbs.Y + d.Y, 0, v.Y - 36))
end
end)
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 1, -52)
scroll.Position = UDim2.fromOffset(10, 46)
scroll.BackgroundColor3 = tutColor("GroupBackground", Color3.fromRGB(24, 24, 27))
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 6
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new()
scroll.Parent = main
local scc = Instance.new("UICorner")
scc.CornerRadius = UDim.new(0, 8)
scc.Parent = scroll
local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 10)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 10)
pad.PaddingLeft = UDim.new(0, 10)
pad.PaddingRight = UDim.new(0, 10)
pad.PaddingBottom = UDim.new(0, 10)
pad.Parent = scroll
for i, sec in ipairs(TUT_SECTIONS) do
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 0, 0)
card.AutomaticSize = Enum.AutomaticSize.Y
card.BackgroundColor3 = tutColor("Secondary", Color3.fromRGB(34, 34, 37))
card.BorderSizePixel = 0
card.LayoutOrder = i
card.Parent = scroll
local cc = Instance.new("UICorner")
cc.CornerRadius = UDim.new(0, 8)
cc.Parent = card
local cl = Instance.new("UIListLayout")
cl.Padding = UDim.new(0, 6)
cl.SortOrder = Enum.SortOrder.LayoutOrder
cl.Parent = card
local cp = Instance.new("UIPadding")
cp.PaddingTop = UDim.new(0, 10)
cp.PaddingBottom = UDim.new(0, 10)
cp.PaddingLeft = UDim.new(0, 12)
cp.PaddingRight = UDim.new(0, 12)
cp.Parent = card
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 0)
title.AutomaticSize = Enum.AutomaticSize.Y
title.BackgroundTransparency = 1
title.LayoutOrder = 1
title.TextWrapped = true
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextColor3 = tutColor("Text", Color3.new(1, 1, 1))
title.Text = Lt(sec.t)
title.Parent = card
local prose = Instance.new("TextLabel")
prose.Size = UDim2.new(1, 0, 0, 0)
prose.AutomaticSize = Enum.AutomaticSize.Y
prose.BackgroundTransparency = 1
prose.LayoutOrder = 2
prose.TextWrapped = true
prose.TextXAlignment = Enum.TextXAlignment.Left
prose.Font = Enum.Font.Gotham
prose.TextSize = 13
prose.TextColor3 = tutColor("SubText", Color3.fromRGB(196, 206, 214))
prose.Text = Lt(sec.p)
prose.Parent = card
if sec.code then
local codeBox = Instance.new("TextLabel")
codeBox.Size = UDim2.new(1, 0, 0, 0)
codeBox.AutomaticSize = Enum.AutomaticSize.Y
codeBox.BackgroundColor3 = Color3.fromRGB(14, 18, 24)
codeBox.BorderSizePixel = 0
codeBox.LayoutOrder = 3
codeBox.TextWrapped = false
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 12
codeBox.TextColor3 = Color3.fromRGB(190, 230, 255)
codeBox.Text = sec.code
codeBox.Parent = card
local kc = Instance.new("UICorner")
kc.CornerRadius = UDim.new(0, 6)
kc.Parent = codeBox
local kp = Instance.new("UIPadding")
kp.PaddingTop = UDim.new(0, 8)
kp.PaddingBottom = UDim.new(0, 8)
kp.PaddingLeft = UDim.new(0, 10)
kp.PaddingRight = UDim.new(0, 10)
kp.Parent = codeBox
local copyBtn = tutButton(card, Lt("COPY TEXT"), UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0, 0), Color3.fromRGB(26, 159, 255))
copyBtn.LayoutOrder = 4
copyBtn.MouseButton1Click:Connect(function() copyCode(sec.code) end)
end
end
end

local tutGroup = NS:AddGroup({Name = Lt("Addon Tutorial"), Info = Lt("How to make addons and plugins"), Side = "Right"})
tutGroup:AddButton({
Name = Lt("Open tutorial"),
Info = Lt("Opens the addon tutorial with examples of every element"),
Callback = function()
local ok, err = pcall(openTutorial)
if not ok then notify("Tutorial", "error: " .. tostring(err)) end
end,
})

-- startup: load what was enabled last time
loadEnabled()
for _, name in ipairs(listFiles()) do
ensureToggle(name)
if M.enabled[name] ~= false then
local code = readText(DIR .. "/" .. name .. ".lua")
if code then startAddon(name, code) end
end
end
_G.LegacyServiceAddons = M
end)
__x(function()
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local TweenSvc = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local WORKSHOP_URL = "https://workspacbuild.system-7372772.workers.dev"
local MAX_PREVIEW_PARTS = 350
local CARD_W, CARD_H = 200, 250
local GREEN = Color3.fromRGB(60, 170, 80)
local BLUE = Color3.fromRGB(26, 159, 255)
local RED = Color3.fromRGB(190, 60, 60)
local STEAM_BG = Color3.fromRGB(23, 26, 33)
local STEAM_TOP = Color3.fromRGB(27, 40, 56)
local STEAM_PANEL = Color3.fromRGB(42, 71, 94)
local STEAM_CARD = Color3.fromRGB(27, 40, 56)
local STEAM_TEXT = Color3.fromRGB(255, 255, 255)
local STEAM_SUB = Color3.fromRGB(143, 152, 160)
local STEAM_AUTHOR = Color3.fromRGB(102, 192, 244)
local SORTS = {"Newest", "Oldest", "Name A-Z"}
local cardList = {}
local sortIndex = 1
local tabMode = "browse"
local searchText = ""
local previewOn = true
local wsGui, wsList, wsSearch, wsStatus, wsName, wsJson, wsDesc, wsImg, previewBtn, tabBrowse, tabMine, tabAddons, sortBtn, countLbl, pubFrame, buildRow, addonRow
local pendingJson = nil
local CLIP_MARK = "[Clipboard JSON loaded]"

local function wsRequest(method, path, body)
local reqFn = request or http_request or (syn and syn.request)
local url = WORKSHOP_URL .. path
if reqFn then
local ok, res = pcall(reqFn, {Url = url, Method = method, Headers = {["Content-Type"] = "application/json"}, Body = body})
if not ok or not res then return nil, "request failed" end
return res.Body, res.StatusCode
end
if method == "GET" then
local ok, b = pcall(function() return game:HttpGet(url) end)
if ok then return b, 200 end
end
return nil, "this executor has no request function"
end
local function setStatus(t)
if wsStatus then wsStatus.Text = t end
end
local function mkCorner(p, r)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, r or 6)
c.Parent = p
return c
end
local function libButton(parent, text, size, pos, color)
local b = Instance.new("TextButton")
b.Size = size
b.Position = pos
b.BackgroundColor3 = color
b.Text = text
b.TextColor3 = Color3.new(1, 1, 1)
b.Font = Enum.Font.GothamBold
b.TextSize = 12
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.Parent = parent
mkCorner(b, 6)
pcall(function()
Library._style.stroke(b, Library.Theme.Border, 1)
Library._style.surfaceGradient(b)
Library._style.innerBevel(b)
end)
local hover = color:Lerp(Color3.new(1, 1, 1), 0.15)
b.MouseEnter:Connect(function() TweenSvc:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = hover}):Play() end)
b.MouseLeave:Connect(function() TweenSvc:Create(b, TweenInfo.new(0.14), {BackgroundColor3 = color}):Play() end)
return b
end
local function parseBlocks(json)
local ok, data = pcall(function() return HttpService:JSONDecode(json) end)
if not ok or type(data) ~= "table" then return nil end
if type(data.blocks) == "table" then data = data.blocks end
return data
end
local function colorOf(c)
if type(c) == "table" and #c >= 3 then return Color3.fromRGB(c[1], c[2], c[3]) end
return Color3.fromRGB(180, 180, 180)
end
local function buildPreview(parent, json)
local vp = Instance.new("ViewportFrame")
vp.Size = UDim2.new(1, 0, 1, 0)
vp.BackgroundColor3 = Color3.fromRGB(14, 18, 24)
vp.BorderSizePixel = 0
vp.Parent = parent
local wm = Instance.new("WorldModel")
wm.Parent = vp
local cam = Instance.new("Camera")
cam.Parent = vp
vp.CurrentCamera = cam
local blocks = parseBlocks(json)
if not blocks or #blocks == 0 then return vp end
local minV = Vector3.new(math.huge, math.huge, math.huge)
local maxV = Vector3.new(-math.huge, -math.huge, -math.huge)
local placed = 0
local step = math.max(1, math.ceil(#blocks / MAX_PREVIEW_PARTS))
for i = 1, #blocks, step do
local b = blocks[i]
local pos = b.p or b.pos
if type(pos) == "table" and #pos >= 3 then
local sz = b.s or b.size
local size = (type(sz) == "table" and #sz >= 3) and Vector3.new(sz[1], sz[2], sz[3]) or Vector3.new(4, 4, 4)
local p = Vector3.new(pos[1], pos[2], pos[3])
local part = Instance.new("Part")
part.Anchored = true
part.CanCollide = false
part.CastShadow = false
part.Size = size
part.Color = colorOf(b.c or b.color)
part.CFrame = CFrame.new(p)
part.Parent = wm
placed += 1
minV = minV:Min(p - size / 2)
maxV = maxV:Max(p + size / 2)
end
end
if placed == 0 then return vp end
local center = (minV + maxV) / 2
local span = math.max((maxV - minV).Magnitude, 8)
local a = 0
cam.CFrame = CFrame.new(center + Vector3.new(span * 0.7, span * 0.55, span * 0.9), center)
task.spawn(function()
while vp.Parent do
a = a + 0.03
cam.CFrame = CFrame.new(center + Vector3.new(math.cos(a) * span * 0.9, span * 0.55, math.sin(a) * span * 0.9), center)
task.wait(0.05)
end
end)
return vp
end
local function importBuild(name, json)
pcall(function()
if makefolder and not (isfolder and isfolder("TCOLSaves")) then makefolder("TCOLSaves") end
end)
if not writefile then setStatus("Import needs writefile, use COPY instead") return end
local safe = tostring(name):gsub("[^%w%s%-_]", ""):sub(1, 40)
if safe == "" then safe = "workshop" end
local ok = pcall(writefile, "TCOLSaves/" .. safe .. ".json", json)
setStatus(ok and ("Imported to Auto Build as " .. safe) or "Import failed")
end
local function copyText(text, label)
local fn = setclipboard or toclipboard or set_clipboard
if fn then
pcall(fn, text)
setStatus("Copied " .. label)
else
setStatus("This executor has no clipboard")
end
end
local function applyVisible()
local q = tostring(searchText or ""):lower()
local ordered = {}
for _, c in ipairs(cardList) do ordered[#ordered + 1] = c end
table.sort(ordered, function(a, b)
if sortIndex == 1 then return a.time > b.time end
if sortIndex == 2 then return a.time < b.time end
return a.name < b.name
end)
local shown = 0
for i, c in ipairs(ordered) do
c.frame.LayoutOrder = i
local matchTab = (tabMode == "mine" and c.mine) or (tabMode == "browse") or (tabMode == "addons")
local matchSearch = q == "" or c.name:find(q, 1, true) ~= nil or c.author:find(q, 1, true) ~= nil
c.frame.Visible = matchTab and matchSearch
if c.frame.Visible then shown += 1 end
end
if countLbl then countLbl.Text = shown .. " entries matching filters" end
if sortBtn then sortBtn.Text = "Sort: " .. SORTS[sortIndex] end
end
local function clearCards()
for _, c in ipairs(cardList) do pcall(function() c.frame:Destroy() end) end
cardList = {}
end
local function removeCard(id)
for i, c in ipairs(cardList) do
if c.id == id then
pcall(function() c.frame:Destroy() end)
table.remove(cardList, i)
break
end
end
end
local function deleteButton(card, it, onGone)
local armed = false
local delBtn = libButton(card, "DELETE", UDim2.new(1, -10, 0, 24), UDim2.new(0, 5, 1, -29), RED)
delBtn.MouseButton1Click:Connect(function()
if not armed then
armed = true
delBtn.Text = "CONFIRM DELETE"
task.delay(4, function()
if delBtn.Parent and armed then
armed = false
delBtn.Text = "DELETE"
end
end)
return
end
armed = false
task.spawn(function()
local res, code = wsRequest("DELETE", "/builds/" .. tostring(it.id) .. "?authorId=" .. tostring(LP.UserId))
if code == 200 then
removeCard(it.id)
if onGone then onGone(it) end
setStatus("Deleted " .. tostring(it.name))
else
delBtn.Text = "DELETE"
setStatus("Delete failed (" .. tostring(code or res) .. ")")
end
end)
end)
return delBtn
end
local function makeCard(it, kind)
local mine = (it.authorId ~= nil and tostring(it.authorId) == tostring(LP.UserId)) or (it.authorId == nil and tostring(it.author) == LP.Name)
local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(CARD_W, CARD_H)
card.BackgroundColor3 = STEAM_CARD
card.BorderSizePixel = 0
card.Parent = wsList
mkCorner(card, 8)
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1, -10, 0, 130)
holder.Position = UDim2.fromOffset(5, 5)
holder.BackgroundColor3 = Color3.fromRGB(14, 18, 24)
holder.BorderSizePixel = 0
holder.ClipsDescendants = true
holder.Parent = card
mkCorner(holder, 6)
local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, 0, 1, 0)
hint.BackgroundTransparency = 1
hint.Text = kind == "addon" and "addon" or "loading 3D..."
hint.TextColor3 = STEAM_SUB
hint.Font = Enum.Font.Gotham
hint.TextSize = 12
hint.Parent = holder
local nameLbl = Instance.new("TextLabel")
nameLbl.Size = UDim2.new(1, -10, 0, 18)
nameLbl.Position = UDim2.fromOffset(6, 140)
nameLbl.BackgroundTransparency = 1
nameLbl.Text = tostring(it.name)
nameLbl.TextColor3 = STEAM_TEXT
nameLbl.Font = Enum.Font.GothamBold
nameLbl.TextSize = 13
nameLbl.TextXAlignment = Enum.TextXAlignment.Left
nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
nameLbl.Parent = card
local authLbl = Instance.new("TextLabel")
authLbl.Size = UDim2.new(1, -10, 0, 14)
authLbl.Position = UDim2.fromOffset(6, 160)
authLbl.BackgroundTransparency = 1
authLbl.Text = "By " .. tostring(it.author)
authLbl.TextColor3 = STEAM_AUTHOR
authLbl.Font = Enum.Font.Gotham
authLbl.TextSize = 11
authLbl.TextXAlignment = Enum.TextXAlignment.Left
authLbl.TextTruncate = Enum.TextTruncate.AtEnd
authLbl.Parent = card
local descLbl = Instance.new("TextLabel")
descLbl.Size = UDim2.new(1, -10, 0, 14)
descLbl.Position = UDim2.fromOffset(6, 176)
descLbl.BackgroundTransparency = 1
descLbl.Text = tostring(it.description or "")
descLbl.TextColor3 = STEAM_SUB
descLbl.Font = Enum.Font.Gotham
descLbl.TextSize = 10
descLbl.TextXAlignment = Enum.TextXAlignment.Left
descLbl.TextTruncate = Enum.TextTruncate.AtEnd
descLbl.Parent = card
local hasImage = it.imageId ~= nil and tostring(it.imageId) ~= "" and tostring(it.imageId) ~= "0"
if hasImage then
hint:Destroy()
local img = Instance.new("ImageLabel")
img.Size = UDim2.new(1, 0, 1, 0)
img.BackgroundTransparency = 1
img.Image = "rbxassetid://" .. tostring(it.imageId)
img.ScaleType = Enum.ScaleType.Fit
img.Parent = holder
elseif kind == "build" and it.preview == false then
hint.Text = "No 3D preview"
end
local function fetchJson(cb)
task.spawn(function()
local res, code = wsRequest("GET", "/builds/" .. tostring(it.id))
if code == 200 and res then cb(res) else setStatus("Could not download " .. tostring(it.name)) end
end)
end
local entry = {frame = card, id = it.id, name = tostring(it.name):lower(), author = tostring(it.author):lower(), time = tonumber(it.date) or 0, mine = mine, kind = kind}
if kind == "addon" then
local installBtn = libButton(card, "INSTALL", UDim2.new(0.5, -8, 0, 24), UDim2.fromOffset(5, 200), GREEN)
local copyBtn = libButton(card, "COPY", UDim2.new(0.5, -8, 0, 24), UDim2.new(0.5, 3, 0, 200), BLUE)
installBtn.MouseButton1Click:Connect(function()
fetchJson(function(code)
local ok, err = _G.LegacyServiceAddons and _G.LegacyServiceAddons.importCode(it.name, code)
if ok then setStatus("Installed " .. tostring(it.name)) else setStatus("Install failed: " .. tostring(err or "addons not loaded")) end
end)
end)
copyBtn.MouseButton1Click:Connect(function() fetchJson(function(code) copyText(code, tostring(it.name)) end) end)
if mine then deleteButton(card, it, function(gone) if _G.LegacyServiceAddons then _G.LegacyServiceAddons.deleteFile(gone.name) end end) end
else
local importBtn = libButton(card, "IMPORT", UDim2.new(0.5, -8, 0, 24), UDim2.fromOffset(5, 200), GREEN)
local copyBtn = libButton(card, "COPY", UDim2.new(0.5, -8, 0, 24), UDim2.new(0.5, 3, 0, 200), BLUE)
importBtn.MouseButton1Click:Connect(function() fetchJson(function(json) importBuild(it.name, json) end) end)
copyBtn.MouseButton1Click:Connect(function() fetchJson(function(json) copyText(json, tostring(it.name)) end) end)
if mine then deleteButton(card, it) end
if not hasImage and it.preview ~= false then
task.spawn(function()
local res, code = wsRequest("GET", "/builds/" .. tostring(it.id))
if not card.Parent then return end
hint:Destroy()
if code == 200 and res then buildPreview(holder, res) end
end)
end
end
cardList[#cardList + 1] = entry
end
local function refreshList()
local kind = tabMode == "addons" and "addon" or "build"
setStatus("Loading " .. (kind == "addon" and "addons" or "builds") .. "...")
task.spawn(function()
local res, code = wsRequest("GET", kind == "addon" and "/builds?kind=addon" or "/builds")
if code ~= 200 or not res then
setStatus("Could not load the workshop (" .. tostring(code or res) .. ")")
return
end
local ok, items = pcall(function() return HttpService:JSONDecode(res) end)
if not ok or type(items) ~= "table" then setStatus("Bad list response") return end
clearCards()
for _, it in ipairs(items) do makeCard(it, kind) end
applyVisible()
setStatus(#items .. " " .. (kind == "addon" and "addons" or "builds") .. " on the workshop")
end)
end
local function postBody(name, kind, payload)
local data = {name = name, author = LP.Name, authorId = tostring(LP.UserId), kind = kind}
for k, v in pairs(payload) do data[k] = v end
return HttpService:JSONEncode(data)
end
local function postBuild(name, json, onOk)
local okJ = pcall(function() HttpService:JSONDecode(json) end)
if not okJ then setStatus("That JSON is not valid") return end
setStatus("Publishing " .. name .. "...")
task.spawn(function()
local body = postBody(name, "build", {build = json, imageId = wsImg.Text, preview = previewOn})
local res, code = wsRequest("POST", "/builds", body)
if code == 201 then
setStatus("Published " .. name)
if onOk then onOk() end
refreshList()
else
setStatus("Publish failed (" .. tostring(code or res) .. ")")
end
end)
end
local function publish()
local json = tostring(wsJson.Text or "")
if pendingJson and json == CLIP_MARK then json = pendingJson end
local name = tostring(wsName.Text or "")
if json == "" then setStatus("Paste the build JSON first") return end
if name == "" then name = "Untitled" end
postBuild(name, json, function() wsJson.Text = "" pendingJson = nil end)
end
local function publishSelected()
local ab = _G.LegacyAutoBuild
local sel = ab and ab.selectedBuild
if not sel or sel == "" then setStatus("Select a build in Auto Build first") return end
if not readfile then setStatus("This executor has no readfile") return end
local path = "TCOLSaves/" .. tostring(sel) .. ".json"
local okR, json = pcall(readfile, path)
if not okR or type(json) ~= "string" or json == "" then setStatus("Could not read " .. path) return end
postBuild(tostring(sel), json)
end
local function publishAddon()
local code = tostring(wsJson.Text or "")
if pendingJson and code == CLIP_MARK then code = pendingJson end
local name = tostring(wsName.Text or "")
if code == "" then setStatus("Paste the addon code first") return end
if name == "" then setStatus("Give your addon a name") return end
local okC = loadstring(code)
if not okC then setStatus("The code does not compile, check it before publishing") return end
setStatus("Publishing addon " .. name .. "...")
task.spawn(function()
local body = postBody(name, "addon", {build = code, description = wsDesc.Text, imageId = wsImg.Text})
local res, code2 = wsRequest("POST", "/builds", body)
if code2 == 201 then
setStatus("Published addon " .. name)
wsJson.Text = ""
pendingJson = nil
refreshList()
else
setStatus("Publish failed (" .. tostring(code2 or res) .. ")")
end
end)
end
local function readClipboard()
local env = (getgenv and getgenv()) or _G
for _, name in ipairs({"getclipboard", "get_clipboard", "getclip", "readclipboard", "clipboard_get"}) do
local f = env[name] or _G[name]
if type(f) == "function" then
local ok, txt = pcall(f)
if ok and type(txt) == "string" and txt ~= "" then return txt, name end
end
end
return nil, nil
end
local function styledBox(parent, pos, size, placeholder, mono)
local box = Instance.new("TextBox")
box.Size = size
box.Position = pos
box.BackgroundColor3 = Color3.fromRGB(14, 18, 24)
box.TextColor3 = STEAM_TEXT
box.PlaceholderText = placeholder
box.PlaceholderColor3 = STEAM_SUB
box.Font = Enum.Font.Gotham
box.TextSize = 13
box.ClearTextOnFocus = false
box.TextWrapped = mono or false
box.MultiLine = mono or false
box.TextXAlignment = Enum.TextXAlignment.Left
box.TextYAlignment = mono and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
box.Text = ""
box.BorderSizePixel = 0
box.Parent = parent
mkCorner(box, 6)
local pd = Instance.new("UIPadding")
pd.PaddingLeft = UDim.new(0, 8)
pd.PaddingRight = UDim.new(0, 8)
pd.PaddingTop = UDim.new(0, mono and 6 or 0)
pd.Parent = box
return box
end
local function setTab(mode)
tabMode = mode
tabBrowse.BackgroundColor3 = mode == "browse" and BLUE or STEAM_PANEL
tabMine.BackgroundColor3 = mode == "mine" and BLUE or STEAM_PANEL
tabAddons.BackgroundColor3 = mode == "addons" and BLUE or STEAM_PANEL
local isAddon = mode == "addons"
buildRow.Visible = not isAddon
addonRow.Visible = isAddon
if pubFrame then
pubFrame.Size = UDim2.new(1, -20, 0, 218)
end
refreshList()
end
local function buildWindow()
local vp = workspace.CurrentCamera.ViewportSize
local BASE_W, BASE_H = 780, 720
local w, h = BASE_W, BASE_H
local fit = math.max(0.3, math.min(1, (vp.X - 16) / BASE_W, (vp.Y - 40) / BASE_H))
wsGui = Instance.new("ScreenGui")
wsGui.Name = "LegacyWorkshop"
wsGui.ResetOnSpawn = false
wsGui.DisplayOrder = 950
pcall(function() wsGui.Parent = game:GetService("CoreGui") end)
if not wsGui.Parent then wsGui.Parent = LP:WaitForChild("PlayerGui") end
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(w, h)
main.AnchorPoint = Vector2.new(0, 0)
main.Position = UDim2.fromOffset(math.floor((vp.X - w * fit) / 2), math.floor((vp.Y - h * fit) / 2))
main.BackgroundColor3 = STEAM_BG
main.BorderSizePixel = 0
main.Parent = wsGui
local fitScale = Instance.new("UIScale")
fitScale.Scale = fit
fitScale.Parent = main
mkCorner(main, 10)
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = STEAM_TOP
top.BorderSizePixel = 0
top.Active = true
top.Parent = main
mkCorner(top, 10)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -170, 1, 0)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "Legacy Service"
title.TextColor3 = STEAM_TEXT
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top
libButton(top, "Store Page", UDim2.fromOffset(104, 28), UDim2.new(1, -150, 0, 10), BLUE)
local closeBtn = libButton(top, "X", UDim2.fromOffset(28, 24), UDim2.new(1, -36, 0, 12), RED)
closeBtn.MouseButton1Click:Connect(function() wsGui.Enabled = false end)
local dragging, dragStart, startAbs = false, nil, nil
top.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startAbs = main.AbsolutePosition
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
UIS.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local d = input.Position - dragStart
local v = workspace.CurrentCamera.ViewportSize
local nx = math.clamp(startAbs.X + d.X, -main.AbsoluteSize.X + 80, v.X - 80)
local ny = math.clamp(startAbs.Y + d.Y, 0, v.Y - 36)
main.Position = UDim2.fromOffset(nx, ny)
end
end)
local tabRow = Instance.new("Frame")
tabRow.Size = UDim2.new(1, -20, 0, 26)
tabRow.Position = UDim2.fromOffset(10, 54)
tabRow.BackgroundTransparency = 1
tabRow.Parent = main
tabBrowse = libButton(tabRow, "Builds", UDim2.fromOffset(74, 26), UDim2.fromOffset(0, 0), STEAM_PANEL)
tabMine = libButton(tabRow, "Your Items", UDim2.fromOffset(96, 26), UDim2.fromOffset(80, 0), STEAM_PANEL)
tabAddons = libButton(tabRow, "Addons", UDim2.fromOffset(74, 26), UDim2.fromOffset(182, 0), STEAM_PANEL)
tabBrowse.MouseButton1Click:Connect(function() setTab("browse") end)
tabMine.MouseButton1Click:Connect(function() setTab("mine") end)
tabAddons.MouseButton1Click:Connect(function() setTab("addons") end)
local banner = Instance.new("Frame")
banner.Size = UDim2.new(1, -20, 0, 74)
banner.Position = UDim2.fromOffset(10, 86)
banner.BackgroundColor3 = Color3.fromRGB(31, 58, 90)
banner.BorderSizePixel = 0
banner.Parent = main
mkCorner(banner, 8)
local bannerGrad = Instance.new("UIGradient")
bannerGrad.Color = ColorSequence.new(Color3.fromRGB(38, 74, 112), Color3.fromRGB(10, 18, 30))
bannerGrad.Parent = banner
local bannerTitle = Instance.new("TextLabel")
bannerTitle.Size = UDim2.new(1, -24, 0, 22)
bannerTitle.Position = UDim2.fromOffset(12, 8)
bannerTitle.BackgroundTransparency = 1
bannerTitle.Text = tabMode == "addons" and "Addons" or "Share your builds!"
bannerTitle.TextColor3 = STEAM_TEXT
bannerTitle.Font = Enum.Font.GothamBold
bannerTitle.TextSize = 16
bannerTitle.TextXAlignment = Enum.TextXAlignment.Left
bannerTitle.Parent = banner
local bannerBody = Instance.new("TextLabel")
bannerBody.Size = UDim2.new(1, -24, 0, 34)
bannerBody.Position = UDim2.fromOffset(12, 32)
bannerBody.BackgroundTransparency = 1
bannerBody.Text = "Publish Auto Build creations (with a 3D preview or an image), or share addons that add your own groups and buttons to Legacy Service."
bannerBody.TextColor3 = STEAM_SUB
bannerBody.Font = Enum.Font.Gotham
bannerBody.TextSize = 12
bannerBody.TextWrapped = true
bannerBody.TextXAlignment = Enum.TextXAlignment.Left
bannerBody.TextYAlignment = Enum.TextYAlignment.Top
bannerBody.Parent = banner
local nav = Instance.new("Frame")
nav.Size = UDim2.new(1, -20, 0, 34)
nav.Position = UDim2.fromOffset(10, 168)
nav.BackgroundColor3 = STEAM_TOP
nav.BorderSizePixel = 0
nav.Parent = main
mkCorner(nav, 8)
local navRefresh = libButton(nav, "Refresh", UDim2.fromOffset(74, 26), UDim2.fromOffset(6, 4), STEAM_PANEL)
navRefresh.MouseButton1Click:Connect(refreshList)
wsSearch = styledBox(nav, UDim2.new(1, -198, 0, 26), UDim2.new(0, 190, 0, 26), "Search", false)
wsSearch.Position = UDim2.new(1, -198, 0, 4)
wsSearch:GetPropertyChangedSignal("Text"):Connect(function()
searchText = wsSearch.Text
applyVisible()
end)
local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, -20, 0, 22)
heading.Position = UDim2.fromOffset(10, 210)
heading.BackgroundTransparency = 1
heading.RichText = true
heading.Text = "<b>Browsing: Builds and Addons</b>  <font color=\"#8f98a0\">(Import to Auto Build, install addons, or copy the code)</font>"
heading.TextColor3 = STEAM_TEXT
heading.Font = Enum.Font.Gotham
heading.TextSize = 15
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = main
countLbl = Instance.new("TextLabel")
countLbl.Size = UDim2.new(0.6, 0, 0, 18)
countLbl.Position = UDim2.fromOffset(10, 232)
countLbl.BackgroundTransparency = 1
countLbl.Text = "0 entries matching filters"
countLbl.TextColor3 = STEAM_SUB
countLbl.Font = Enum.Font.Gotham
countLbl.TextSize = 12
countLbl.TextXAlignment = Enum.TextXAlignment.Left
countLbl.Parent = main
sortBtn = libButton(main, "Sort: Newest", UDim2.fromOffset(168, 26), UDim2.new(1, -178, 0, 230), STEAM_PANEL)
sortBtn.MouseButton1Click:Connect(function()
sortIndex = sortIndex % #SORTS + 1
applyVisible()
end)
local PUB_H = 232
local listH = h - 256 - PUB_H - 14
wsList = Instance.new("ScrollingFrame")
wsList.Size = UDim2.new(1, -20, 0, listH)
wsList.Position = UDim2.fromOffset(10, 256)
wsList.BackgroundColor3 = Color3.fromRGB(18, 22, 28)
wsList.BorderSizePixel = 0
wsList.ScrollBarThickness = 6
wsList.AutomaticCanvasSize = Enum.AutomaticSize.Y
wsList.CanvasSize = UDim2.new()
wsList.Parent = main
mkCorner(wsList, 8)
local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromOffset(CARD_W, CARD_H)
grid.CellPadding = UDim2.fromOffset(8, 8)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
grid.Parent = wsList
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 6)
pad.PaddingBottom = UDim.new(0, 6)
pad.Parent = wsList
pubFrame = Instance.new("Frame")
pubFrame.Size = UDim2.new(1, -20, 0, PUB_H)
pubFrame.Position = UDim2.new(0, 10, 1, -(PUB_H + 8))
pubFrame.BackgroundColor3 = STEAM_TOP
pubFrame.BorderSizePixel = 0
pubFrame.Parent = main
mkCorner(pubFrame, 8)
wsName = styledBox(pubFrame, UDim2.fromOffset(10, 8), UDim2.new(1, -20, 0, 26), "Name", false)
wsImg = styledBox(pubFrame, UDim2.fromOffset(10, 40), UDim2.new(0.45, -10, 0, 24), "Image ID (optional)", false)
wsDesc = styledBox(pubFrame, UDim2.new(0.45, 6, 0, 40), UDim2.new(0.55, -16, 0, 24), "Description (addons)", false)
wsDesc.Visible = false
previewBtn = libButton(pubFrame, "3D PREVIEW: ON", UDim2.new(0.55, -16, 0, 24), UDim2.new(0.45, 6, 0, 40), STEAM_PANEL)
previewBtn.MouseButton1Click:Connect(function()
previewOn = not previewOn
previewBtn.Text = previewOn and "3D PREVIEW: ON" or "3D PREVIEW: OFF"
end)
wsJson = styledBox(pubFrame, UDim2.fromOffset(10, 70), UDim2.new(1, -20, 0, 52), "JSON of the build, or the addon code", true)
local lastJsonLen = 0
wsJson:GetPropertyChangedSignal("Text"):Connect(function()
local t = wsJson.Text
if t ~= CLIP_MARK then pendingJson = nil end
local n = #t
if n - lastJsonLen > 50 and t ~= CLIP_MARK then setStatus("Pasted " .. n .. " characters into the box") end
lastJsonLen = n
end)
local function fromPaste()
local txt, how = readClipboard()
if not txt then setStatus("No clipboard reader works on this executor") return end
pendingJson = txt
wsJson.Text = CLIP_MARK
setStatus("Loaded " .. #txt .. " characters from the clipboard (" .. how .. ")")
end
buildRow = Instance.new("Frame")
buildRow.Size = UDim2.new(1, 0, 0, 56)
buildRow.Position = UDim2.fromOffset(0, 126)
buildRow.BackgroundTransparency = 1
buildRow.Parent = pubFrame
libButton(buildRow, "FROM PASTE", UDim2.new(0.5, -14, 0, 28), UDim2.fromOffset(10, 0), BLUE).MouseButton1Click:Connect(fromPaste)
libButton(buildRow, "PUBLISH", UDim2.new(0.5, -14, 0, 28), UDim2.new(0.5, 4, 0, 0), GREEN).MouseButton1Click:Connect(publish)
libButton(buildRow, "PUBLISH SELECTED", UDim2.new(1, -20, 0, 24), UDim2.fromOffset(10, 32), GREEN).MouseButton1Click:Connect(publishSelected)
addonRow = Instance.new("Frame")
addonRow.Size = UDim2.new(1, 0, 0, 56)
addonRow.Position = UDim2.fromOffset(0, 126)
addonRow.BackgroundTransparency = 1
addonRow.Visible = false
addonRow.Parent = pubFrame
libButton(addonRow, "FROM PASTE", UDim2.new(0.5, -14, 0, 28), UDim2.fromOffset(10, 0), BLUE).MouseButton1Click:Connect(fromPaste)
libButton(addonRow, "PUBLISH ADDON", UDim2.new(0.5, -14, 0, 28), UDim2.new(0.5, 4, 0, 0), GREEN).MouseButton1Click:Connect(publishAddon)
wsStatus = Instance.new("TextLabel")
wsStatus.Size = UDim2.new(1, -20, 0, 16)
wsStatus.Position = UDim2.new(0, 10, 1, -20)
wsStatus.BackgroundTransparency = 1
wsStatus.Text = "Workshop: ready"
wsStatus.TextColor3 = STEAM_SUB
wsStatus.Font = Enum.Font.Gotham
wsStatus.TextSize = 12
wsStatus.TextXAlignment = Enum.TextXAlignment.Left
wsStatus.TextTruncate = Enum.TextTruncate.AtEnd
wsStatus.Parent = pubFrame
setTab("browse")
end
local function toggleWorkshop()
if not wsGui then
buildWindow()
return
end
wsGui.Enabled = not wsGui.Enabled
if wsGui.Enabled then refreshList() end
end
local WS = NS:AddGroup({Name = "Workshop", Info = "Builds and addons: browse, import, publish and delete your own", Side = "Right"})
WS:AddButton({
Name = "Open Workshop",
Info = "Opens the workshop: builds with 3D previews or images, addons, and publishing",
Callback = function()
local ok, err = pcall(toggleWorkshop)
if not ok then
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Workshop", Text = "Error: " .. tostring(err), Duration = 10})
end)
end
end,
})
end)
__x(function()
local TeleportService = game:GetService("TeleportService")
local autoRejoinConn = nil

local function setupAutoRejoin(value)
	if autoRejoinConn then
		autoRejoinConn:Disconnect()
		autoRejoinConn = nil
	end
	if value then
		autoRejoinConn = LocalPlayer.OnTeleport:Connect(function(state)
			if state == Enum.TeleportState.Failed then
				pcall(function()
					TeleportService:Teleport(game.PlaceId)
				end)
			end
		end)
	end
end

Utils67:AddToggle({
	Name = "Auto Rejoin",
	Info = "Rejoins this server if a teleport fails (kick, crash or connection loss)",
	Default = false,
	Callback = function(value)
		setupAutoRejoin(value)
	end
})
end)
__x(function()
pcall(function()
local Theme = Library.Theme
local Style = Library._style
local TweenSvc = game:GetService("TweenService")
local WHITE = Color3.new(1, 1, 1)
local BLACK = Color3.new(0, 0, 0)
local AXY = Enum.AutomaticSize.XY
local AX = Enum.AutomaticSize.X
local AY = Enum.AutomaticSize.Y
local FONT = Enum.Font.Garamond
local function mk(class, props, parent)
local o = Instance.new(class)
for k, v in pairs(props) do
o[k] = v
end
o.Parent = parent
return o
end
local function corner(p, r)
mk("UICorner", { CornerRadius = UDim.new(0, r or 8) }, p)
end
local function pad(p, n)
mk("UIPadding", {
PaddingTop = UDim.new(0, n),
PaddingBottom = UDim.new(0, n),
PaddingLeft = UDim.new(0, n),
PaddingRight = UDim.new(0, n),
}, p)
end
local function vlist(p, gap)
return mk("UIListLayout", {
FillDirection = Enum.FillDirection.Vertical,
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, gap),
}, p)
end
local function pixels(parent, rows, color, px, pos)
local f = mk("Frame", {
Size = UDim2.fromOffset(#rows[1] * px, #rows * px),
Position = pos or UDim2.new(),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, parent)
for y, row in ipairs(rows) do
local x = 1
while x <= #row do
if row:sub(x, x) == "#" then
local x2 = x
while x2 < #row and row:sub(x2 + 1, x2 + 1) == "#" do
x2 += 1
end
mk("Frame", {
Size = UDim2.fromOffset((x2 - x + 1) * px, px),
Position = UDim2.fromOffset((x - 1) * px, (y - 1) * px),
BackgroundColor3 = color,
BorderSizePixel = 0,
}, f)
x = x2 + 1
else
x += 1
end
end
end
return f
end
local ICONS = {
logo = { "####....", "#..#....", "####....", "..######", "..#....#", "..#....#", "..######", "........" },
close = { "#...#", ".#.#.", "..#..", ".#.#.", "#...#" },
up = { "..#..", ".###.", "#####" },
down = { "#####", ".###.", "..#.." },
grip = { "#####", ".....", "#####", ".....", "#####" },
resize = { ".....#", "....##", "...###", "..####", ".#####", "######" },
Variables = { "########", "#......#", "#.#..#.#", "#..##..#", "#..##..#", "#.#..#.#", "#......#", "########" },
Values = { "...##...", "..####..", ".######.", "########", "########", ".######.", "..####..", "...##..." },
Strings = { ".##..##.", ".##..##.", ".#...#..", "#...#...", "........", "........", "........", "........" },
Operators = { "...##...", "...##...", "...##...", "########", "########", "...##...", "...##...", "...##..." },
Control = { "##....##", ".##..##.", "..####..", "...##...", "...##...", "...##...", "...##...", "...##..." },
Loops = { "..####..", ".#....#.", "#......#", "#....###", "#.....#.", "#......#", ".#....#.", "..####.." },
Functions = { "...####.", "..##..##", "..##....", ".#####..", "..##....", "..##....", "..##....", ".###...." },
Events = { "....###.", "...###..", "..###...", ".######.", "...###..", "..##....", ".##.....", "##......" },
Objects = { "########", "#......#", "#.####.#", "#.#..#.#", "#.#..#.#", "#.####.#", "#......#", "########" },
Collections = { "##.#####", "........", "##.#####", "........", "##.#####", "........", "##.#####", "........" },
Output = { "########", "#......#", "#.#....#", "#..#...#", "#.#.##.#", "#......#", "########", "........" },
Comments = { "..#..#..", "..#..#..", "########", "..#..#..", "..#..#..", "########", "..#..#..", "..#..#.." },
Player = { "..####..", "..####..", "..####..", "...##...", ".######.", "########", "#.####.#", "..#..#.." },
World = { "..####..", ".#.##.#.", "#..##..#", "########", "#..##..#", "#..##..#", ".#.##.#.", "..####.." },
Parts = { "########", "#..#...#", "#..#...#", "########", "#...#..#", "#...#..#", "########", "........" },
Sound = { "....#...", "...##.#.", "####..#.", "####.#.#", "####.#.#", "...##.#.", "....#...", "........" },
Messages = { "########", "#......#", "#.#.#..#", "#......#", "########", "..##....", ".#......", "#......." },
}
local cats = {
{ "Player", Color3.fromRGB(90, 170, 220) },
{ "World", Color3.fromRGB(100, 150, 60) },
{ "Parts", Color3.fromRGB(170, 120, 70) },
{ "Sound", Color3.fromRGB(200, 110, 170) },
{ "Messages", Color3.fromRGB(60, 170, 190) },
{ "Variables", Color3.fromRGB(204, 112, 20) },
{ "Values", Color3.fromRGB(66, 110, 200) },
{ "Strings", Color3.fromRGB(210, 100, 120) },
{ "Operators", Color3.fromRGB(40, 150, 90) },
{ "Control", Color3.fromRGB(196, 130, 16) },
{ "Loops", Color3.fromRGB(240, 120, 60) },
{ "Functions", Color3.fromRGB(124, 70, 200) },
{ "Events", Color3.fromRGB(180, 50, 70) },
{ "Objects", Color3.fromRGB(30, 130, 170) },
{ "Collections", Color3.fromRGB(20, 140, 130) },
{ "Output", Color3.fromRGB(150, 80, 160) },
{ "Comments", Color3.fromRGB(110, 115, 125) },
}
local catColor = {}
for _, c in ipairs(cats) do
catColor[c[1]] = c[2]
end
local defs = {}
local function I(k, d, o)
return { k = k, d = d, o = o }
end
local function B(cat, parts, head, opt)
opt = opt or {}
defs[#defs + 1] = {
cat = cat,
parts = parts,
head = head,
slots = opt.slots or 0,
mid = opt.mid,
close = opt.close,
q = opt.q,
mode = opt.mode or "luau",
indent = opt.indent,
}
end
local function S(cat, parts, gen)
defs[#defs + 1] = {
cat = cat,
parts = parts,
gen = gen,
slots = 0,
mode = "simple",
}
end
local function qs(s)
return '"' .. (s:gsub("\\", "\\\\"):gsub('"', '\\"')) .. '"'
end
local L = {}
local lang = "en"
local function T(en, es, pt)
L[en] = { es = es, pt = pt }
end
local function tr(s)
if lang ~= "en" then
local e = L[s]
if e then
return e[lang]
end
end
return (s:gsub("|.*$", ""))
end
T("Script Block Editor", "Editor de Bloques de Script", "Editor de Blocos de Script")
T("Mode: Simple", "Modo: Simple", "Modo: Simples")
T("Mode: Luau", "Modo: Luau", "Modo: Luau")
T("Convert", "Convertir", "Converter")
T("Edit", "Editar", "Editar")
T("Copy", "Copiar", "Copiar")
T("Clear", "Limpiar", "Limpar")
T("Tap or drag a block here", "Toca o arrastra un bloque aquí", "Toque ou arraste um bloco aqui")
T("Player", "Jugador", "Jogador")
T("World", "Mundo", "Mundo")
T("Parts", "Partes", "Peças")
T("Sound", "Sonido", "Som")
T("Messages", "Mensajes", "Mensagens")
T("Variables", "Variables", "Variáveis")
T("Values", "Valores", "Valores")
T("Strings", "Textos", "Textos")
T("Operators", "Operadores", "Operadores")
T("Control", "Control", "Controle")
T("Loops", "Bucles", "Laços")
T("Functions", "Funciones", "Funções")
T("Events", "Eventos", "Eventos")
T("Objects", "Objetos", "Objetos")
T("Collections", "Colecciones", "Coleções")
T("Output", "Salida", "Saída")
T("Comments", "Comentarios", "Comentários")
T("me", "yo", "eu")
T("everyone", "todos", "todos")
T("others", "otros", "outros")
T("random", "aleatorio", "aleatório")
T("invisible", "invisible", "invisível")
T("visible", "visible", "visível")
T("kill", "matar", "matar")
T("heal", "curar", "curar")
T("set", "establecer", "definir")
T("health to", "salud a", "vida para")
T("walk speed to", "velocidad al caminar a", "velocidade de caminhada para")
T("jump power to", "fuerza de salto a", "força do pulo para")
T("make", "hacer", "fazer")
T("jump", "saltar", "pular")
T("sit", "sentarse", "sentar")
T("teleport", "teletransportar", "teletransportar")
T("to x", "a x", "para x")
T("to player", "a jugador", "para jogador")
T("freeze", "congelar", "congelar")
T("unfreeze", "descongelar", "descongelar")
T("give", "dar", "dar")
T("a forcefield", "un campo de fuerza", "um campo de força")
T("remove forcefield from", "quitar campo de fuerza de", "remover campo de força de")
T("set gravity to", "establecer gravedad a", "definir gravidade para")
T("set time of day to", "establecer hora del día a", "definir hora do dia para")
T("o'clock", "en punto", "horas")
T("set brightness to", "establecer brillo a", "definir brilho para")
T("set fog distance to", "establecer distancia de niebla a", "definir distância da névoa para")
T("set ambient color to", "establecer color ambiental a", "definir cor ambiente para")
T("set field of view to", "establecer campo de visión a", "definir campo de visão para")
T("set my max zoom to", "establecer mi zoom máximo a", "definir meu zoom máximo para")
T("remove", "quitar", "remover")
T("from workspace", "de workspace", "do workspace")
T("create part", "crear parte", "criar peça")
T("at x", "en x", "em x")
T("move", "mover", "mover")
T("set size of", "establecer tamaño de", "definir tamanho de")
T("to", "a", "para")
T("set color of", "establecer color de", "definir cor de")
T("set material of", "establecer material de", "definir material de")
T("set transparency of", "establecer transparencia de", "definir transparência de")
T("anchored to", "anclado a", "ancorado para")
T("collide to", "colisión a", "colisão para")
T("destroy", "destruir", "destruir")
T("spawn", "generar", "gerar")
T("random parts above the map", "partes aleatorias sobre el mapa", "peças aleatórias acima do mapa")
T("play sound id", "reproducir sonido id", "tocar som id")
T("volume", "volumen", "volume")
T("stop all sounds", "detener todos los sonidos", "parar todos os sons")
T("say", "decir", "dizer")
T("in chat", "en el chat", "no chat")
T("show notification", "mostrar notificación", "mostrar notificação")
T("when key", "cuando la tecla", "quando a tecla")
T("is pressed", "es presionada", "for pressionada")
T("every", "cada", "a cada")
T("seconds", "segundos", "segundos")
T("when my character spawns", "cuando mi personaje aparece", "quando meu personagem aparece")
T("when I die", "cuando yo muera", "quando eu morrer")
T("when part", "cuando la parte", "quando a peça")
T("is touched", "es tocada", "for tocada")
T("remember", "recordar", "lembrar")
T("as", "como", "como")
T("local", "local", "local")
T("change", "cambiar", "alterar")
T("by", "en", "em")
T("global", "global", "global")
T("multiply", "multiplicar", "multiplicar")
T("by|mul", "por", "por")
T("append", "añadir", "adicionar")
T("to|add", "a", "a")
T("number", "número", "número")
T("text", "texto", "texto")
T("boolean", "booleano", "booleano")
T("nil", "nulo", "nulo")
T("time", "tiempo", "tempo")
T("random generator", "generador aleatorio", "gerador aleatório")
T("now", "ahora", "agora")
T("join", "unir", "unir")
T("= upper", "= mayúsculas", "= maiúsculas")
T("= lower", "= minúsculas", "= minúsculas")
T("= length of", "= longitud de", "= comprimento de")
T("= sub", "= subtexto", "= subtexto")
T("= find", "= buscar", "= buscar")
T("in", "en", "em")
T("= replace", "= reemplazar", "= substituir")
T("with", "con", "com")
T("= split", "= dividir", "= dividir")
T("= format", "= formatear", "= formatar")
T("= tostring", "= a texto", "= para texto")
T("= tonumber", "= a número", "= para número")
T("= repeat", "= repetir", "= repetir")
T("times", "veces", "vezes")
T("= not", "= no", "= não")
T("= random", "= aleatorio", "= aleatório")
T("to|range", "hasta", "até")
T("= clamp", "= limitar", "= limitar")
T("between", "entre", "entre")
T("and", "y", "e")
T("of", "de", "de")
T("= lerp", "= interpolar", "= interpolar")
T("by|lerp", "factor", "fator")
T("= distance", "= distancia", "= distância")
T("if", "si", "se")
T("then", "entonces", "então")
T("then / else", "entonces / si no", "então / senão")
T("else", "si no", "senão")
T("wait", "esperar", "esperar")
T("return", "devolver", "retornar")
T("break", "romper", "interromper")
T("continue", "continuar", "continuar")
T("run in parallel", "ejecutar en paralelo", "executar em paralelo")
T("try (pcall)", "intentar (pcall)", "tentar (pcall)")
T("try", "intentar", "tentar")
T("after", "después de", "depois de")
T("run next frame", "ejecutar en el siguiente frame", "executar no próximo frame")
T("error", "error", "erro")
T("assert", "afirmar", "afirmar")
T("raw code", "código directo", "código direto")
T("raw block", "bloque directo", "bloco direto")
T("repeat", "repetir", "repetir")
T("while", "mientras", "enquanto")
T("forever", "por siempre", "para sempre")
T("while waiting", "mientras espera", "enquanto espera")
T("for", "para", "para")
T("from|range", "desde", "de")
T("step", "paso", "passo")
T("repeat until", "repetir hasta", "repetir até")
T("for each child of", "para cada hijo de", "para cada filho de")
T("for each descendant of", "para cada descendiente de", "para cada descendente de")
T("for each player as", "para cada jugador como", "para cada jogador como")
T("for each", "para cada", "para cada")
T("in list", "en lista", "em lista")
T("in dictionary", "en diccionario", "em dicionário")
T("function", "función", "função")
T("call", "llamar", "chamar")
T("= call", "= llamar", "= chamar")
T("call in parallel", "llamar en paralelo", "chamar em paralelo")
T("require", "requerir", "requerer")
T("type of", "tipo de", "tipo de")
T("wrap in coroutine", "envolver en corrutina", "envolver em corrotina")
T("on event", "al evento", "no evento")
T("when player joins", "cuando un jugador entra", "quando um jogador entra")
T("when player leaves", "cuando un jugador sale", "quando um jogador sai")
T("every frame", "cada frame", "a cada frame")
T("every render frame", "cada frame de render", "a cada frame de renderização")
T("when touched", "cuando es tocado", "quando for tocado")
T("when clicked", "cuando se hace clic", "quando for clicado")
T("when activated", "cuando se activa", "quando for ativado")
T("when key pressed", "cuando se presiona una tecla", "quando uma tecla for pressionada")
T("when key released", "cuando se suelta una tecla", "quando uma tecla for solta")
T("when", "cuando", "quando")
T("dies", "muere", "morre")
T("changes", "cambia", "mudar")
T("when character of", "cuando el personaje de", "quando o personagem de")
T("spawns", "aparece", "aparece")
T("when prompt triggered", "cuando se activa el prompt", "quando o prompt for ativado")
T("when detector clicked", "cuando se hace clic en el detector", "quando o detector for clicado")
T("fire server", "enviar al servidor", "enviar ao servidor")
T("on client event", "al evento del cliente", "no evento do cliente")
T("disconnect", "desconectar", "desconectar")
T("save connection", "guardar conexión", "salvar conexão")
T("= event", "= evento", "= evento")
T("create", "crear", "criar")
T("property", "propiedad", "propriedade")
T("parent of", "padre de", "pai de")
T("service", "servicio", "serviço")
T("find", "buscar", "buscar")
T("find descendant", "buscar descendiente", "buscar descendente")
T("wait for child", "esperar hijo", "esperar filho")
T("clone", "clonar", "clonar")
T("method", "método", "método")
T("set attribute", "establecer atributo", "definir atributo")
T("get attribute", "obtener atributo", "obter atributo")
T("is", "comprobar", "verificar")
T("a", "de tipo", "do tipo")
T("local player", "jugador local", "jogador local")
T("character of", "personaje de", "personagem de")
T("humanoid of", "humanoide de", "humanoide de")
T("root part of", "parte raíz de", "peça raiz de")
T("player named", "jugador llamado", "jogador chamado")
T("tween", "animar", "animar")
T("seconds to", "segundos a", "segundos para")
T("raycast", "trazar rayo", "lançar raio")
T("from", "de", "de")
T("direction", "dirección", "direção")
T("= local player mouse", "= mouse del jugador local", "= mouse do jogador local")
T("table", "tabla", "tabela")
T("table with", "tabla con", "tabela com")
T("insert", "insertar", "inserir")
T("into", "en", "em")
T("remove index", "quitar índice", "remover índice")
T("get", "obtener", "obter")
T("size", "tamaño", "tamanho")
T("sort", "ordenar", "ordenar")
T("clear", "vaciar", "esvaziar")
T("copy", "copiar", "copiar")
T("random item of", "elemento aleatorio de", "item aleatório de")
T("print text", "imprimir texto", "imprimir texto")
T("print value", "imprimir valor", "imprimir valor")
T("warn text", "advertir texto", "avisar texto")
T("warn value", "advertir valor", "avisar valor")
T("comment", "comentario", "comentário")
T("block comment", "comentario en bloque", "comentário em bloco")
T("section", "sección", "seção")
local WHO = { "me", "everyone", "others", "random" }
local function W()
return I("w", "me", WHO)
end
local function tabbed(x, t)
t = t or "\t"
if type(x) == "string" then
x = { x }
end
local r = {}
for _, l in ipairs(x) do
r[#r + 1] = t .. l
end
return r
end
local function append(out, ls)
for _, l in ipairs(ls) do
out[#out + 1] = l
end
end
local function forWho(w, body)
local out = {}
if w == "me" then
append(out, body("game.Players.LocalPlayer"))
elseif w == "everyone" then
out[#out + 1] = "for _, plr in ipairs(game.Players:GetPlayers()) do"
append(out, tabbed(body("plr")))
out[#out + 1] = "end"
elseif w == "others" then
out[#out + 1] = "for _, plr in ipairs(game.Players:GetPlayers()) do"
out[#out + 1] = "\tif plr ~= game.Players.LocalPlayer then"
append(out, tabbed(body("plr"), "\t\t"))
out[#out + 1] = "\tend"
out[#out + 1] = "end"
else
out[#out + 1] = "do"
out[#out + 1] = "\tlocal list = game.Players:GetPlayers()"
out[#out + 1] = "\tlocal plr = list[math.random(#list)]"
append(out, tabbed(body("plr")))
out[#out + 1] = "end"
end
return out
end
local function charBody(action)
return function(P)
local out = { "local char = " .. P .. ".Character", "if char then" }
append(out, tabbed(action))
out[#out + 1] = "end"
return out
end
end
local function humBody(action)
return function(P)
local out = {
"local char = " .. P .. ".Character",
'local hum = char and char:FindFirstChildOfClass("Humanoid")',
"if hum then",
}
append(out, tabbed(action))
out[#out + 1] = "end"
return out
end
end
local function rootBody(action)
return function(P)
local out = {
"local char = " .. P .. ".Character",
'local root = char and char:FindFirstChild("HumanoidRootPart")',
"if root then",
}
append(out, tabbed(action))
out[#out + 1] = "end"
return out
end
end
local function P(parts, fn)
S("Player", parts, function(v)
return forWho(v.w, fn(v))
end)
end
local function withPart(name, action)
local out = { "local part = workspace:FindFirstChild(" .. qs(name) .. ")", "if part then" }
append(out, tabbed(action))
out[#out + 1] = "end"
return out
end
local KEYS = { "E", "F", "G", "Q", "R", "X", "Z", "C", "V", "B", "T", "Y", "H", "J", "K", "L", "One", "Two", "Three", "Space", "LeftShift", "LeftControl", "Return" }
local MATS = { "Plastic", "Neon", "Wood", "Metal", "Glass", "Brick", "Grass", "Ice", "Concrete", "Sand" }
P({ "kill", W() }, function()
return humBody("hum.Health = 0")
end)
P({ "heal", W() }, function()
return humBody("hum.Health = hum.MaxHealth")
end)
P({ "set", W(), "health to", I("n", "100") }, function(v)
return humBody("hum.Health = " .. v.n)
end)
P({ "set", W(), "walk speed to", I("n", "32") }, function(v)
return humBody("hum.WalkSpeed = " .. v.n)
end)
P({ "set", W(), "jump power to", I("n", "100") }, function(v)
return humBody({ "hum.UseJumpPower = true", "hum.JumpPower = " .. v.n })
end)
P({ "make", W(), "jump" }, function()
return humBody("hum:ChangeState(Enum.HumanoidStateType.Jumping)")
end)
P({ "make", W(), "sit" }, function()
return humBody("hum.Sit = true")
end)
P({ "teleport", W(), "to x", I("x", "0"), "y", I("y", "50"), "z", I("z", "0") }, function(v)
return rootBody("root.CFrame = CFrame.new(" .. v.x .. ", " .. v.y .. ", " .. v.z .. ")")
end)
P({ "teleport", W(), "to player", I("t", "Name") }, function(v)
return rootBody({
"local target = game.Players:FindFirstChild(" .. qs(v.t) .. ")",
'local tRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")',
"if tRoot then",
"\troot.CFrame = tRoot.CFrame",
"end",
})
end)
P({ "freeze", W() }, function()
return rootBody("root.Anchored = true")
end)
P({ "unfreeze", W() }, function()
return rootBody("root.Anchored = false")
end)
P({ "make", W(), I("s", "invisible", { "invisible", "visible" }) }, function(v)
return charBody({
"for _, d in ipairs(char:GetDescendants()) do",
'\tif (d:IsA("BasePart") or d:IsA("Decal")) and d.Name ~= "HumanoidRootPart" then',
"\t\td.Transparency = " .. (v.s == "invisible" and "1" or "0"),
"\tend",
"end",
})
end)
P({ "give", W(), "a forcefield" }, function()
return charBody({ 'local ff = Instance.new("ForceField")', "ff.Parent = char" })
end)
P({ "remove forcefield from", W() }, function()
return charBody({
"for _, c in ipairs(char:GetChildren()) do",
'\tif c:IsA("ForceField") then',
"\t\tc:Destroy()",
"\tend",
"end",
})
end)
S("World", { "set gravity to", I("n", "196.2") }, function(v)
return { "workspace.Gravity = " .. v.n }
end)
S("World", { "set time of day to", I("n", "14"), "o'clock" }, function(v)
return { 'game:GetService("Lighting").ClockTime = ' .. v.n }
end)
S("World", { "set brightness to", I("n", "2") }, function(v)
return { 'game:GetService("Lighting").Brightness = ' .. v.n }
end)
S("World", { "set fog distance to", I("n", "500") }, function(v)
return { 'game:GetService("Lighting").FogEnd = ' .. v.n }
end)
S("World", { "set ambient color to", I("r", "255"), I("g", "255"), I("b", "255") }, function(v)
return { 'game:GetService("Lighting").Ambient = Color3.fromRGB(' .. v.r .. ", " .. v.g .. ", " .. v.b .. ")" }
end)
S("World", { "set field of view to", I("n", "90") }, function(v)
return { "workspace.CurrentCamera.FieldOfView = " .. v.n }
end)
S("World", { "set my max zoom to", I("n", "500") }, function(v)
return { "game.Players.LocalPlayer.CameraMaxZoomDistance = " .. v.n }
end)
S("World", { "remove", I("n", "Name"), "from workspace" }, function(v)
return withPart(v.n, "part:Destroy()")
end)
S("Parts", { "create part", I("n", "MyPart"), "at x", I("x", "0"), "y", I("y", "10"), "z", I("z", "0") }, function(v)
return {
'local part = Instance.new("Part")',
"part.Name = " .. qs(v.n),
"part.Anchored = true",
"part.Position = Vector3.new(" .. v.x .. ", " .. v.y .. ", " .. v.z .. ")",
"part.Parent = workspace",
}
end)
S("Parts", { "move", I("n", "MyPart"), "to x", I("x", "0"), "y", I("y", "10"), "z", I("z", "0") }, function(v)
return withPart(v.n, "part.Position = Vector3.new(" .. v.x .. ", " .. v.y .. ", " .. v.z .. ")")
end)
S("Parts", { "set size of", I("n", "MyPart"), "to", I("x", "4"), I("y", "1"), I("z", "4") }, function(v)
return withPart(v.n, "part.Size = Vector3.new(" .. v.x .. ", " .. v.y .. ", " .. v.z .. ")")
end)
S("Parts", { "set color of", I("n", "MyPart"), "to", I("r", "255"), I("g", "0"), I("b", "0") }, function(v)
return withPart(v.n, "part.Color = Color3.fromRGB(" .. v.r .. ", " .. v.g .. ", " .. v.b .. ")")
end)
S("Parts", { "set material of", I("n", "MyPart"), "to", I("m", "Neon", MATS) }, function(v)
return withPart(v.n, "part.Material = Enum.Material." .. v.m)
end)
S("Parts", { "set transparency of", I("n", "MyPart"), "to", I("t", "0.5") }, function(v)
return withPart(v.n, "part.Transparency = " .. v.t)
end)
S("Parts", { "set", I("n", "MyPart"), "anchored to", I("a", "true", { "true", "false" }) }, function(v)
return withPart(v.n, "part.Anchored = " .. v.a)
end)
S("Parts", { "set", I("n", "MyPart"), "collide to", I("a", "false", { "true", "false" }) }, function(v)
return withPart(v.n, "part.CanCollide = " .. v.a)
end)
S("Parts", { "destroy", I("n", "MyPart") }, function(v)
return withPart(v.n, "part:Destroy()")
end)
S("Parts", { "spawn", I("n", "10"), "random parts above the map" }, function(v)
return {
"for _ = 1, " .. v.n .. " do",
'\tlocal part = Instance.new("Part")',
"\tpart.Position = Vector3.new(math.random(-50, 50), 40, math.random(-50, 50))",
"\tpart.Parent = workspace",
"end",
}
end)
S("Sound", { "play sound id", I("i", "0"), "volume", I("n", "1") }, function(v)
return {
'local sound = Instance.new("Sound")',
"sound.SoundId = " .. qs("rbxassetid://" .. v.i),
"sound.Volume = " .. v.n,
"sound.Parent = workspace",
"sound:Play()",
"sound.Ended:Connect(function()",
"\tsound:Destroy()",
"end)",
}
end)
S("Sound", { "stop all sounds" }, function()
return {
"for _, obj in ipairs(workspace:GetDescendants()) do",
'\tif obj:IsA("Sound") then',
"\t\tobj:Stop()",
"\tend",
"end",
}
end)
S("Messages", { "say", I("t", "Hello"), "in chat" }, function(v)
return { 'game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(' .. qs(v.t) .. ")" }
end)
S("Messages", { "show notification", I("t", "Title"), I("m", "Message") }, function(v)
return {
'game:GetService("StarterGui"):SetCore("SendNotification", {',
"\tTitle = " .. qs(v.t) .. ",",
"\tText = " .. qs(v.m) .. ",",
"\tDuration = 5,",
"})",
}
end)
B("Events", { "when key", I("k", "E", KEYS), "is pressed" }, 'game:GetService("UserInputService").InputBegan:Connect(function(input, processed)\n\tif processed or input.KeyCode ~= Enum.KeyCode.{k} then return end', { slots = 1, close = "end)", mode = "simple" })
B("Events", { "every", I("n", "1"), "seconds" }, "task.spawn(function()\n\twhile true do\n\t\ttask.wait({n})", { slots = 1, indent = 2, close = "\tend\nend)", mode = "simple" })
B("Events", { "when my character spawns" }, "game.Players.LocalPlayer.CharacterAdded:Connect(function(char)", { slots = 1, close = "end)", mode = "simple" })
B("Events", { "when I die" }, 'local diedChar = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()\ndiedChar:WaitForChild("Humanoid").Died:Connect(function()', { slots = 1, close = "end)", mode = "simple" })
B("Events", { "when part", I("n", "MyPart"), "is touched" }, 'local touchPart = workspace:FindFirstChild({n})\nif touchPart then\n\ttouchPart.Touched:Connect(function(hit)', { slots = 1, indent = 2, close = "\tend)\nend", mode = "simple", q = { n = true } })
B("Variables", { "remember", I("n", "score"), "as", I("v", "0") }, "local {n} = {v}", { mode = "simple" })
B("Variables", { "local", I("n", "variable"), "=", I("v", "0") }, "local {n} = {v}")
B("Variables", { "set", I("n", "variable"), "=", I("v", "0") }, "{n} = {v}", { mode = "both" })
B("Variables", { "change", I("n", "variable"), "by", I("v", "1") }, "{n} += {v}", { mode = "both" })
B("Variables", { "local", I("a", "a"), ",", I("b", "b"), "=", I("x", "1"), ",", I("y", "2") }, "local {a}, {b} = {x}, {y}")
B("Variables", { "global", I("n", "variable"), "=", I("v", "0") }, 'getgenv()["{n}"] = {v}')
B("Variables", { "multiply", I("n", "variable"), "by|mul", I("v", "2") }, "{n} *= {v}")
B("Variables", { "append", I("v", "text"), "to|add", I("n", "variable") }, "{n} ..= {v}")
B("Values", { "number", I("n", "number"), "=", I("v", "10") }, "local {n} = {v}")
B("Values", { "text", I("n", "text"), "=", I("v", "Hello") }, "local {n} = {v}", { q = { v = true } })
B("Values", { "boolean", I("n", "enabled"), "=", I("v", "true", { "true", "false" }) }, "local {n} = {v}")
B("Values", { "nil", I("n", "empty") }, "local {n} = nil")
B("Values", { "Vector3", I("n", "pos"), I("x", "0"), I("y", "0"), I("z", "0") }, "local {n} = Vector3.new({x}, {y}, {z})")
B("Values", { "Vector2", I("n", "vec"), I("x", "0"), I("y", "0") }, "local {n} = Vector2.new({x}, {y})")
B("Values", { "Color3", I("n", "color"), I("r", "255"), I("g", "255"), I("b", "255") }, "local {n} = Color3.fromRGB({r}, {g}, {b})")
B("Values", { "CFrame", I("n", "cf"), I("x", "0"), I("y", "0"), I("z", "0") }, "local {n} = CFrame.new({x}, {y}, {z})")
B("Values", { "UDim2", I("n", "size"), I("a", "0"), I("b", "100"), I("c", "0"), I("d", "100") }, "local {n} = UDim2.new({a}, {b}, {c}, {d})")
B("Values", { "Enum", I("n", "value"), "=", I("e", "Material.Neon") }, "local {n} = Enum.{e}")
B("Values", { "TweenInfo", I("n", "info"), "time", I("t", "1") }, "local {n} = TweenInfo.new({t})")
B("Values", { "random generator", I("n", "rng") }, "local {n} = Random.new()")
B("Values", { "now", I("n", "start"), "= os.clock()" }, "local {n} = os.clock()")
B("Strings", { "join", I("n", "text"), "=", I("a", '"Hello"'), "..", I("b", '"World"') }, "local {n} = {a} .. {b}")
B("Strings", { I("n", "text"), "= upper", I("a", '"abc"') }, "local {n} = string.upper({a})")
B("Strings", { I("n", "text"), "= lower", I("a", '"ABC"') }, "local {n} = string.lower({a})")
B("Strings", { I("n", "len"), "= length of", I("a", '"abc"') }, "local {n} = #{a}")
B("Strings", { I("n", "part"), "= sub", I("a", '"abcdef"'), I("i", "1"), "to|range", I("j", "3") }, "local {n} = string.sub({a}, {i}, {j})")
B("Strings", { I("n", "pos"), "= find", I("p", '"b"'), "in", I("a", '"abc"') }, "local {n} = string.find({a}, {p})")
B("Strings", { I("n", "text"), "= replace", I("p", '"a"'), "with", I("r", '"b"'), "in", I("a", '"abc"') }, "local {n} = string.gsub({a}, {p}, {r})")
B("Strings", { I("n", "words"), "= split", I("a", '"a b c"'), "by", I("s", '" "') }, "local {n} = string.split({a}, {s})")
B("Strings", { I("n", "text"), "= format", I("f", '"%d items"'), I("a", "5") }, "local {n} = string.format({f}, {a})")
B("Strings", { I("n", "text"), "= tostring", I("a", "5") }, "local {n} = tostring({a})")
B("Strings", { I("n", "num"), "= tonumber", I("a", '"5"') }, "local {n} = tonumber({a})")
B("Strings", { I("n", "text"), "= repeat", I("a", '"ab"'), I("c", "3"), "times" }, "local {n} = string.rep({a}, {c})")
B("Operators", { I("n", "result"), "=", I("a", "1"), I("o", "+", { "+", "-", "*", "/", "//", "%", "^", ".." }), I("b", "1") }, "{n} = {a} {o} {b}")
B("Operators", { I("n", "result"), "=", I("a", "1"), I("o", "==", { "==", "~=", "<", ">", "<=", ">=", "and", "or" }), I("b", "1") }, "{n} = {a} {o} {b}")
B("Operators", { I("n", "result"), "= not", I("a", "true") }, "{n} = not {a}")
B("Operators", { I("n", "result"), "= math.", I("f", "floor", { "floor", "ceil", "round", "abs", "sqrt", "sin", "cos", "tan", "sign", "log", "exp", "rad", "deg" }), I("a", "1") }, "{n} = math.{f}({a})")
B("Operators", { I("n", "result"), "= random", I("a", "1"), "to|range", I("b", "10") }, "{n} = math.random({a}, {b})")
B("Operators", { I("n", "result"), "= clamp", I("a", "5"), "between", I("b", "0"), "and", I("c", "10") }, "{n} = math.clamp({a}, {b}, {c})")
B("Operators", { I("n", "result"), "=", I("f", "max", { "max", "min" }), "of", I("a", "1"), "and", I("b", "2") }, "{n} = math.{f}({a}, {b})")
B("Operators", { I("n", "result"), "= lerp", I("a", "0"), "to|range", I("b", "10"), "by|lerp", I("t", "0.5") }, "{n} = {a} + ({b} - {a}) * {t}")
B("Operators", { I("n", "dist"), "= distance", I("a", "posA"), "to|range", I("b", "posB") }, "local {n} = ({a} - {b}).Magnitude")
B("Operators", { I("n", "result"), "= bit", I("f", "band", { "band", "bor", "bxor", "lshift", "rshift" }), I("a", "1"), I("b", "2") }, "{n} = bit32.{f}({a}, {b})")
B("Control", { "if", I("c", "true"), "then" }, "if {c} then", { slots = 1, mode = "both" })
B("Control", { "if", I("c", "true"), "then / else" }, "if {c} then", { slots = 2, mid = "else", mode = "both" })
B("Control", { "wait", I("n", "1"), "seconds" }, "task.wait({n})", { mode = "both" })
B("Control", { "return", I("v", "") }, "return {v}")
B("Control", { "break" }, "break")
B("Control", { "continue" }, "continue")
B("Control", { "run in parallel" }, "task.spawn(function()", { slots = 1, close = "end)", mode = "both" })
B("Control", { "try (pcall)" }, "pcall(function()", { slots = 1, close = "end)" })
B("Control", { "try", I("o", "ok"), ",", I("e", "err"), "= pcall" }, "local {o}, {e} = pcall(function()", { slots = 1, close = "end)" })
B("Control", { "after", I("n", "1"), "seconds" }, "task.delay({n}, function()", { slots = 1, close = "end)", mode = "both" })
B("Control", { "run next frame" }, "task.defer(function()", { slots = 1, close = "end)" })
B("Control", { "error", I("m", "message") }, "error({m})", { q = { m = true } })
B("Control", { "assert", I("c", "true"), I("m", "message") }, "assert({c}, {m})", { q = { m = true } })
B("Control", { "raw code", I("c", "") }, "{c}")
B("Control", { "raw block", I("c", "do") }, "{c}", { slots = 1 })
B("Loops", { "repeat", I("n", "10"), "times" }, "for _ = 1, {n} do", { slots = 1, mode = "both" })
B("Loops", { "while", I("c", "true") }, "while {c} do", { slots = 1, mode = "both" })
B("Loops", { "forever" }, "while true do", { slots = 1, mode = "both" })
B("Loops", { "while waiting", I("n", "1"), "seconds" }, "while task.wait({n}) do", { slots = 1 })
B("Loops", { "for", I("i", "i"), "from|range", I("a", "1"), "to|range", I("b", "10"), "step", I("s", "1") }, "for {i} = {a}, {b}, {s} do", { slots = 1 })
B("Loops", { "repeat until", I("c", "true") }, "repeat", { slots = 1, close = "until {c}" })
B("Loops", { "for each child of", I("o", "workspace"), "as", I("v", "child") }, "for _, {v} in ipairs({o}:GetChildren()) do", { slots = 1 })
B("Loops", { "for each descendant of", I("o", "workspace"), "as", I("v", "item") }, "for _, {v} in ipairs({o}:GetDescendants()) do", { slots = 1 })
B("Loops", { "for each player as", I("v", "plr") }, "for _, {v} in ipairs(game.Players:GetPlayers()) do", { slots = 1 })
B("Functions", { "function", I("n", "myFunction"), "(", I("p", ""), ")" }, "local function {n}({p})", { slots = 1 })
B("Functions", { "call", I("n", "myFunction"), "(", I("a", ""), ")" }, "{n}({a})")
B("Functions", { "local", I("n", "result"), "= call", I("f", "myFunction"), "(", I("a", ""), ")" }, "local {n} = {f}({a})")
B("Functions", { "return", I("v", "") }, "return {v}")
B("Functions", { "call in parallel", I("n", "myFunction"), "(", I("a", ""), ")" }, "task.spawn({n}, {a})")
B("Functions", { "require", I("n", "module"), "=", I("m", "script.Parent.Module") }, "local {n} = require({m})")
B("Functions", { "type of", I("n", "kind"), "=", I("a", "value") }, "local {n} = typeof({a})")
B("Functions", { "wrap in coroutine", I("n", "co"), "(", I("f", "myFunction"), ")" }, "local {n} = coroutine.wrap({f})")
B("Events", { "on event", I("o", "workspace.ChildAdded"), "(", I("a", "child"), ")" }, "{o}:Connect(function({a})", { slots = 1, close = "end)" })
B("Events", { "when player joins" }, 'game:GetService("Players").PlayerAdded:Connect(function(player)', { slots = 1, close = "end)" })
B("Events", { "when player leaves" }, 'game:GetService("Players").PlayerRemoving:Connect(function(player)', { slots = 1, close = "end)" })
B("Events", { "every frame" }, 'game:GetService("RunService").Heartbeat:Connect(function(dt)', { slots = 1, close = "end)" })
B("Events", { "every render frame" }, 'game:GetService("RunService").RenderStepped:Connect(function(dt)', { slots = 1, close = "end)" })
B("Events", { "when touched", I("o", "script.Parent") }, "{o}.Touched:Connect(function(hit)", { slots = 1, close = "end)" })
B("Events", { "when clicked", I("o", "script.Parent") }, "{o}.MouseButton1Click:Connect(function()", { slots = 1, close = "end)" })
B("Events", { "when activated", I("o", "script.Parent") }, "{o}.Activated:Connect(function()", { slots = 1, close = "end)" })
B("Events", { "when key pressed" }, 'game:GetService("UserInputService").InputBegan:Connect(function(input, processed)', { slots = 1, close = "end)" })
B("Events", { "when key released" }, 'game:GetService("UserInputService").InputEnded:Connect(function(input, processed)', { slots = 1, close = "end)" })
B("Events", { "when", I("o", "humanoid"), "dies" }, "{o}.Died:Connect(function()", { slots = 1, close = "end)" })
B("Events", { "when", I("o", "object"), "changes", I("p", "Name") }, '{o}:GetPropertyChangedSignal("{p}"):Connect(function()', { slots = 1, close = "end)" })
B("Events", { "when character of", I("o", "player"), "spawns" }, "{o}.CharacterAdded:Connect(function(char)", { slots = 1, close = "end)" })
B("Events", { "when prompt triggered", I("o", "prompt") }, "{o}.Triggered:Connect(function(plr)", { slots = 1, close = "end)" })
B("Events", { "when detector clicked", I("o", "detector") }, "{o}.MouseClick:Connect(function(plr)", { slots = 1, close = "end)" })
B("Events", { "fire server", I("o", "remote"), "(", I("a", ""), ")" }, "{o}:FireServer({a})")
B("Events", { "on client event", I("o", "remote") }, "{o}.OnClientEvent:Connect(function(...)", { slots = 1, close = "end)" })
B("Events", { "disconnect", I("o", "connection") }, "{o}:Disconnect()")
B("Events", { "save connection", I("n", "conn"), "= event", I("o", "workspace.ChildAdded") }, "local {n} = {o}:Connect(function(...)", { slots = 1, close = "end)" })
B("Objects", { "create", I("n", "part"), "=", I("c", "Part") }, 'local {n} = Instance.new("{c}")')
B("Objects", { "property", I("o", "part"), ".", I("p", "Name"), "=", I("v", "1") }, "{o}.{p} = {v}")
B("Objects", { "parent of", I("o", "part"), "=", I("p", "workspace") }, "{o}.Parent = {p}")
B("Objects", { "service", I("n", "service"), "=", I("s", "Players") }, 'local {n} = game:GetService("{s}")')
B("Objects", { "find", I("n", "child"), "in", I("o", "workspace"), I("c", "Name") }, 'local {n} = {o}:FindFirstChild("{c}")')
B("Objects", { "find descendant", I("n", "item"), "in", I("o", "workspace"), I("c", "Name") }, 'local {n} = {o}:FindFirstChild("{c}", true)')
B("Objects", { "wait for child", I("n", "child"), "in", I("o", "workspace"), I("c", "Name") }, 'local {n} = {o}:WaitForChild("{c}")')
B("Objects", { "clone", I("n", "copy"), "of", I("o", "part") }, "local {n} = {o}:Clone()")
B("Objects", { "method", I("o", "part"), ":", I("m", "Destroy"), "(", I("a", ""), ")" }, "{o}:{m}({a})")
B("Objects", { "destroy", I("o", "part") }, "{o}:Destroy()")
B("Objects", { "destroy", I("o", "part"), "after", I("t", "5"), "seconds" }, 'game:GetService("Debris"):AddItem({o}, {t})')
B("Objects", { "set attribute", I("o", "part"), I("k", "Key"), "=", I("v", "1") }, '{o}:SetAttribute("{k}", {v})')
B("Objects", { "get attribute", I("n", "value"), "=", I("o", "part"), I("k", "Key") }, 'local {n} = {o}:GetAttribute("{k}")')
B("Objects", { "is", I("n", "result"), "=", I("o", "part"), "a", I("c", "BasePart") }, 'local {n} = {o}:IsA("{c}")')
B("Objects", { "local player", I("n", "lp") }, "local {n} = game.Players.LocalPlayer")
B("Objects", { "character of", I("p", "lp"), "as", I("n", "char") }, "local {n} = {p}.Character or {p}.CharacterAdded:Wait()")
B("Objects", { "humanoid of", I("c", "char"), "as", I("n", "hum") }, 'local {n} = {c}:WaitForChild("Humanoid")')
B("Objects", { "root part of", I("c", "char"), "as", I("n", "root") }, 'local {n} = {c}:WaitForChild("HumanoidRootPart")')
B("Objects", { "player named", I("n", "plr"), "=", I("s", "Name") }, 'local {n} = game.Players:FindFirstChild("{s}")')
B("Objects", { "tween", I("o", "part"), "in", I("t", "1"), "seconds to", I("p", "Position"), "=", I("v", "Vector3.new(0, 10, 0)") }, 'game:GetService("TweenService"):Create({o}, TweenInfo.new({t}), { {p} = {v} }):Play()')
B("Objects", { "raycast", I("n", "hit"), "from", I("a", "origin"), "direction", I("d", "direction") }, "local {n} = workspace:Raycast({a}, {d})")
B("Objects", { "mouse", I("n", "mouse"), "= local player mouse" }, "local {n} = game.Players.LocalPlayer:GetMouse()")
B("Collections", { "table", I("n", "list") }, "local {n} = {}")
B("Collections", { "table with", I("n", "list"), "=", I("v", "1, 2, 3") }, "local {n} = { {v} }")
B("Collections", { "insert", I("v", "1"), "into", I("t", "list") }, "table.insert({t}, {v})")
B("Collections", { "remove index", I("i", "1"), "from", I("t", "list") }, "table.remove({t}, {i})")
B("Collections", { "set", I("t", "list"), "[", I("k", "1"), "] =", I("v", "0") }, "{t}[{k}] = {v}")
B("Collections", { "get", I("n", "item"), "=", I("t", "list"), "[", I("k", "1"), "]" }, "local {n} = {t}[{k}]")
B("Collections", { "size", I("n", "total"), "= #", I("t", "list") }, "local {n} = #{t}")
B("Collections", { "find", I("v", "1"), "in", I("t", "list"), "as", I("n", "index") }, "local {n} = table.find({t}, {v})")
B("Collections", { "sort", I("t", "list") }, "table.sort({t})")
B("Collections", { "sort", I("t", "list"), "with", I("f", "function(a, b) return a < b end") }, "table.sort({t}, {f})")
B("Collections", { "join", I("t", "list"), "with", I("s", '", "'), "as", I("n", "text") }, "local {n} = table.concat({t}, {s})")
B("Collections", { "clear", I("t", "list") }, "table.clear({t})")
B("Collections", { "copy", I("t", "list"), "as", I("n", "copy") }, "local {n} = table.clone({t})")
B("Collections", { "random item of", I("t", "list"), "as", I("n", "item") }, "local {n} = {t}[math.random(#{t})]")
B("Collections", { "for each", I("i", "i"), ",", I("v", "v"), "in list", I("t", "list") }, "for {i}, {v} in ipairs({t}) do", { slots = 1 })
B("Collections", { "for each", I("i", "k"), ",", I("v", "v"), "in dictionary", I("t", "table") }, "for {i}, {v} in pairs({t}) do", { slots = 1 })
B("Output", { "print text", I("v", "Hello") }, "print({v})", { q = { v = true }, mode = "both" })
B("Output", { "print value", I("v", "variable") }, "print({v})", { mode = "both" })
B("Output", { "warn text", I("v", "Warning") }, "warn({v})", { q = { v = true }, mode = "both" })
B("Output", { "warn value", I("v", "variable") }, "warn({v})", { mode = "both" })
B("Comments", { "comment", I("t", "note") }, "-- {t}", { mode = "both" })
B("Comments", { "block comment", I("t", "note") }, "--[[ {t} ]]", { mode = "both" })
B("Comments", { "section", I("t", "SECTION") }, "-- ========== {t} ==========", { mode = "both" })
local UIS = game:GetService("UserInputService")
local drag
local built = false
local opened = false
local win
local toggleObj
local dropLine
local function v2(p)
return Vector2.new(p.X, p.Y)
end
local function isPress(input)
return input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch
end
UIS.InputChanged:Connect(function(input)
if drag and (input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch) then
drag.move(v2(input.Position))
end
end)
UIS.InputEnded:Connect(function(input)
if drag and isPress(input) then
local d = drag
drag = nil
d.finish(v2(input.Position))
end
end)
local function buildWindow()
local Players = game:GetService("Players")
local mode = "simple"
local refreshCats
local applyLang
local curCat
for _, parent in ipairs({ game:GetService("CoreGui"), Players.LocalPlayer:FindFirstChild("PlayerGui") }) do
pcall(function()
local old = parent:FindFirstChild("ScriptBlockEditorGui")
if old then
old:Destroy()
end
end)
end
local gui = mk("ScreenGui", {
Name = "ScriptBlockEditorGui",
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = 50,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, nil)
local placed = pcall(function()
gui.Parent = game:GetService("CoreGui")
end)
if not placed or not gui.Parent then
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(800, 500)
local W = math.clamp(vp.X - 24, 300, 620)
local H = math.clamp(vp.Y - 24, 260, 400)
local main = mk("Frame", {
Name = "Main",
Size = UDim2.fromOffset(W, H),
Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2),
BackgroundColor3 = Theme.Background,
BackgroundTransparency = Library.Settings.Transparency,
BorderSizePixel = 0,
Visible = false,
}, gui)
corner(main, 14)
Style.stroke(main, Theme.Border, 2)
local top = mk("Frame", {
Size = UDim2.new(1, 0, 0, 38),
BackgroundColor3 = Theme.Secondary,
BorderSizePixel = 0,
}, main)
corner(top, 14)
mk("Frame", {
Size = UDim2.new(1, 0, 0, 12),
Position = UDim2.new(0, 0, 1, -12),
BackgroundColor3 = Theme.Secondary,
BorderSizePixel = 0,
}, top)
pixels(top, ICONS.logo, Theme.Accent, 2, UDim2.fromOffset(12, 11))
local titleLabel = mk("TextLabel", {
Size = UDim2.new(1, -244, 1, 0),
Position = UDim2.fromOffset(36, 0),
BackgroundTransparency = 1,
Text = "Script Block Editor",
TextColor3 = Theme.Text,
TextSize = 18,
Font = FONT,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
}, top)
local closeBtn = mk("TextButton", {
Size = UDim2.fromOffset(28, 28),
Position = UDim2.new(1, -34, 0, 5),
BackgroundColor3 = Theme.Element,
Text = "",
TextColor3 = Theme.Text,
TextSize = 15,
Font = FONT,
AutoButtonColor = false,
BorderSizePixel = 0,
}, top)
corner(closeBtn, 8)
pixels(closeBtn, ICONS.close, Theme.Text, 2, UDim2.new(0.5, -5, 0.5, -5))
Style.stroke(closeBtn, Theme.Border, 1)
Style.surfaceGradient(closeBtn)
closeBtn.MouseEnter:Connect(function()
TweenSvc:Create(closeBtn, TweenInfo.new(0.12), { BackgroundColor3 = Color3.fromRGB(170, 60, 60) }):Play()
end)
closeBtn.MouseLeave:Connect(function()
TweenSvc:Create(closeBtn, TweenInfo.new(0.14), { BackgroundColor3 = Theme.Element }):Play()
end)
local modeBtn = mk("TextButton", {
Size = UDim2.fromOffset(108, 28),
Position = UDim2.new(1, -150, 0, 5),
BackgroundColor3 = Theme.Element,
Text = tr("Mode: Simple"),
TextColor3 = Theme.Text,
TextSize = 15,
Font = FONT,
AutoButtonColor = false,
BorderSizePixel = 0,
}, top)
corner(modeBtn, 8)
Style.stroke(modeBtn, Theme.Border, 1)
Style.surfaceGradient(modeBtn)
modeBtn.MouseEnter:Connect(function()
TweenSvc:Create(modeBtn, TweenInfo.new(0.12), { BackgroundColor3 = Theme.AccentHover }):Play()
end)
modeBtn.MouseLeave:Connect(function()
TweenSvc:Create(modeBtn, TweenInfo.new(0.14), { BackgroundColor3 = Theme.Element }):Play()
end)
modeBtn.MouseButton1Click:Connect(function()
mode = mode == "simple" and "luau" or "simple"
modeBtn.Text = mode == "simple" and tr("Mode: Simple") or tr("Mode: Luau")
refreshCats()
end)
local langBtn = mk("TextButton", {
Size = UDim2.fromOffset(42, 28),
Position = UDim2.new(1, -198, 0, 5),
BackgroundColor3 = Theme.Element,
Text = "EN",
TextColor3 = Theme.Text,
TextSize = 15,
Font = FONT,
AutoButtonColor = false,
BorderSizePixel = 0,
}, top)
corner(langBtn, 8)
Style.stroke(langBtn, Theme.Border, 1)
Style.surfaceGradient(langBtn)
langBtn.MouseEnter:Connect(function()
TweenSvc:Create(langBtn, TweenInfo.new(0.12), { BackgroundColor3 = Theme.AccentHover }):Play()
end)
langBtn.MouseLeave:Connect(function()
TweenSvc:Create(langBtn, TweenInfo.new(0.14), { BackgroundColor3 = Theme.Element }):Play()
end)
langBtn.MouseButton1Click:Connect(function()
lang = lang == "en" and "es" or (lang == "es" and "pt" or "en")
applyLang()
end)
top.InputBegan:Connect(function(input)
if drag or not isPress(input) then
return
end
local sp = v2(input.Position)
local sPos = main.Position
drag = {
move = function(p)
local d = p - sp
main.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y)
end,
finish = function() end,
}
end)
local body = mk("Frame", {
Size = UDim2.new(1, -16, 1, -54),
Position = UDim2.fromOffset(8, 46),
BackgroundTransparency = 1,
}, main)
local area = mk("Frame", {
Size = UDim2.new(1, 0, 1, -40),
BackgroundTransparency = 1,
}, body)
local catFrame = mk("ScrollingFrame", {
Size = UDim2.new(0, 108, 1, 0),
BackgroundColor3 = Theme.GroupBackground,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Border,
AutomaticCanvasSize = AY,
CanvasSize = UDim2.new(),
}, area)
corner(catFrame, 10)
Style.stroke(catFrame, Theme.Border, 1)
pad(catFrame, 4)
vlist(catFrame, 4)
local palette = mk("ScrollingFrame", {
Size = UDim2.new(0, 124, 1, 0),
Position = UDim2.fromOffset(114, 0),
BackgroundColor3 = Theme.Secondary,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Border,
AutomaticCanvasSize = AY,
CanvasSize = UDim2.new(),
}, area)
corner(palette, 10)
Style.stroke(palette, Theme.Border, 1)
pad(palette, 5)
vlist(palette, 5)
local ws = mk("ScrollingFrame", {
Size = UDim2.new(1, -244, 1, 0),
Position = UDim2.fromOffset(244, 0),
BackgroundColor3 = Theme.GroupBackground,
BorderSizePixel = 0,
ScrollBarThickness = 4,
ScrollBarImageColor3 = Theme.Border,
AutomaticCanvasSize = AXY,
CanvasSize = UDim2.new(),
ScrollingDirection = Enum.ScrollingDirection.XY,
}, area)
corner(ws, 10)
Style.stroke(ws, Theme.Border, 1)
local rootList = {}
local target = rootList
local slotsReg = {}
local blocksReg = {}
local rootBtn = mk("TextButton", {
Size = UDim2.fromOffset(200, 220),
AutomaticSize = AXY,
BackgroundTransparency = 1,
Text = "",
AutoButtonColor = false,
}, ws)
pad(rootBtn, 8)
vlist(rootBtn, 6)
local rootStroke = mk("UIStroke", {
Color = Theme.Accent,
Thickness = 2,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, rootBtn)
corner(rootBtn, 10)
dropLine = mk("Frame", {
Size = UDim2.fromOffset(60, 3),
BackgroundColor3 = Theme.Accent,
BorderSizePixel = 0,
Visible = false,
ZIndex = 150,
}, gui)
corner(dropLine, 2)
local build
local function contains(list, t)
if list == t then
return true
end
for _, b in ipairs(list) do
for _, k in ipairs(b.kids) do
if contains(k, t) then
return true
end
end
end
return false
end
local function render()
for _, c in ipairs(rootBtn:GetChildren()) do
if c:IsA("GuiObject") then
c:Destroy()
end
end
slotsReg = { { frame = rootBtn, list = rootList } }
blocksReg = {}
rootStroke.Enabled = target == rootList
build(rootList, rootBtn)
if #rootList == 0 then
mk("TextLabel", {
Size = UDim2.fromOffset(180, 0),
AutomaticSize = AY,
BackgroundTransparency = 1,
Text = tr("Tap or drag a block here"),
TextColor3 = Theme.SubText,
TextSize = 16,
Font = FONT,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
LayoutOrder = 1,
}, rootBtn)
end
end
local function label(text, parent, order)
return mk("TextLabel", {
BackgroundTransparency = 1,
AutomaticSize = AXY,
Size = UDim2.fromOffset(0, 24),
Text = tr(text),
TextColor3 = WHITE,
TextSize = 17,
Font = FONT,
LayoutOrder = order,
}, parent)
end
local function ctl(icon, parent, order, fn)
local b = mk("TextButton", {
Size = UDim2.fromOffset(22, 22),
BackgroundColor3 = BLACK,
BackgroundTransparency = 0.55,
Text = "",
AutoButtonColor = false,
LayoutOrder = order,
}, parent)
corner(b, 6)
pixels(b, icon, WHITE, 2, UDim2.new(0.5, -#icon[1], 0.5, -#icon))
b.MouseButton1Click:Connect(fn)
end
local function paletteLabel(def)
local t = {}
for _, part in ipairs(def.parts) do
if type(part) == "string" then
t[#t + 1] = tr(part)
elseif part.o then
t[#t + 1] = "[" .. tr(part.d) .. "]"
elseif part.d == "" then
t[#t + 1] = "[ ]"
elseif #part.d <= 9 then
t[#t + 1] = "[" .. part.d .. "]"
else
t[#t + 1] = "[...]"
end
end
return table.concat(t, " ")
end
local function makeGhost(text, col)
local g = mk("TextLabel", {
Size = UDim2.fromOffset(150, 0),
AutomaticSize = AY,
BackgroundColor3 = col,
BackgroundTransparency = 0.15,
BorderSizePixel = 0,
Text = text,
TextColor3 = WHITE,
TextSize = 16,
Font = FONT,
TextWrapped = true,
ZIndex = 200,
}, gui)
corner(g, 9)
pad(g, 6)
return g
end
local function moveGhost(g, p)
g.Position = UDim2.fromOffset(p.X + 10, p.Y + 10)
end
local function calcDrop(p, dragBlock)
local wp, wsz = ws.AbsolutePosition, ws.AbsoluteSize
if p.X < wp.X or p.X > wp.X + wsz.X or p.Y < wp.Y or p.Y > wp.Y + wsz.Y then
return nil
end
local best, bestArea
for _, e in ipairs(slotsReg) do
local ap, asz = e.frame.AbsolutePosition, e.frame.AbsoluteSize
if p.X >= ap.X and p.X <= ap.X + asz.X and p.Y >= ap.Y and p.Y <= ap.Y + asz.Y then
local blocked = false
if dragBlock then
for _, k in ipairs(dragBlock.kids) do
if contains(k, e.list) then
blocked = true
break
end
end
end
if not blocked then
local a = asz.X * asz.Y
if not bestArea or a < bestArea then
best, bestArea = e, a
end
end
end
end
best = best or slotsReg[1]
local frames = blocksReg[best.list] or {}
local n, lineY, last = 0, nil, nil
for i, b in ipairs(best.list) do
local f = frames[i]
if b ~= dragBlock and f then
local top0 = f.AbsolutePosition.Y
local h = f.AbsoluteSize.Y
if p.Y > top0 + h / 2 then
n += 1
last = top0 + h + 1
elseif not lineY then
lineY = top0 - 4
end
end
end
lineY = lineY or last or (best.frame.AbsolutePosition.Y + 6)
return best, n + 1, lineY, best.frame.AbsolutePosition.X + 6, math.max(30, best.frame.AbsoluteSize.X - 12)
end
local function showLine(p, dragBlock)
local e, _, y, x, w = calcDrop(p, dragBlock)
if e then
dropLine.Position = UDim2.fromOffset(x, y)
dropLine.Size = UDim2.fromOffset(w, 3)
dropLine.Visible = true
else
dropLine.Visible = false
end
end
local function makeBlock(list, i, b, parent)
local def = b.def
local col = catColor[def.cat]
local blk = mk("Frame", {
AutomaticSize = AXY,
Size = UDim2.fromOffset(0, 0),
BackgroundColor3 = col,
BorderSizePixel = 0,
LayoutOrder = i,
}, parent)
corner(blk, 9)
pad(blk, 6)
vlist(blk, 4)
blocksReg[list] = blocksReg[list] or {}
blocksReg[list][i] = blk
local row = mk("Frame", {
BackgroundTransparency = 1,
AutomaticSize = AXY,
Size = UDim2.fromOffset(0, 26),
LayoutOrder = 1,
}, blk)
mk("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
SortOrder = Enum.SortOrder.LayoutOrder,
VerticalAlignment = Enum.VerticalAlignment.Center,
Padding = UDim.new(0, 5),
}, row)
local grip = mk("TextButton", {
Size = UDim2.fromOffset(20, 24),
BackgroundColor3 = BLACK,
BackgroundTransparency = 0.6,
Text = "",
TextColor3 = WHITE,
TextSize = 18,
Font = FONT,
AutoButtonColor = false,
LayoutOrder = 0,
}, row)
corner(grip, 6)
pixels(grip, ICONS.grip, WHITE, 2, UDim2.new(0.5, -5, 0.5, -5))
grip.InputBegan:Connect(function(input)
if drag or not isPress(input) then
return
end
local sp = v2(input.Position)
local ghost
drag = {
move = function(p)
if not ghost and (p - sp).Magnitude > 6 then
ghost = makeGhost(paletteLabel(def), col)
ws.ScrollingEnabled = false
blk.BackgroundTransparency = 0.6
end
if ghost then
moveGhost(ghost, p)
showLine(p, b)
end
end,
finish = function(p)
ws.ScrollingEnabled = true
dropLine.Visible = false
blk.BackgroundTransparency = 0
if not ghost then
return
end
ghost:Destroy()
local e, idx = calcDrop(p, b)
if e then
local old = table.find(list, b)
if old then
table.remove(list, old)
end
table.insert(e.list, math.clamp(idx, 1, #e.list + 1), b)
if not contains(rootList, target) then
target = rootList
end
render()
end
end,
}
end)
local o = 0
for _, part in ipairs(def.parts) do
o += 1
if type(part) == "string" then
label(part, row, o)
elseif part.o then
local cb = mk("TextButton", {
AutomaticSize = AX,
Size = UDim2.fromOffset(30, 24),
BackgroundColor3 = Theme.Element,
Text = tr(b.v[part.k]),
TextColor3 = Theme.Text,
TextSize = 16,
Font = FONT,
AutoButtonColor = false,
LayoutOrder = o,
}, row)
corner(cb, 12)
mk("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, cb)
cb.MouseButton1Click:Connect(function()
local idx = table.find(part.o, b.v[part.k]) or 0
idx = idx % #part.o + 1
b.v[part.k] = part.o[idx]
cb.Text = tr(b.v[part.k])
end)
else
local tb = mk("TextBox", {
AutomaticSize = AX,
Size = UDim2.fromOffset(34, 24),
BackgroundColor3 = Theme.GroupBackground,
Text = b.v[part.k],
PlaceholderText = "...",
PlaceholderColor3 = Theme.SubText,
TextColor3 = Theme.Text,
TextSize = 16,
Font = FONT,
ClearTextOnFocus = false,
LayoutOrder = o,
}, row)
corner(tb, 12)
mk("UIStroke", { Color = Theme.Border, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tb)
mk("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }, tb)
tb:GetPropertyChangedSignal("Text"):Connect(function()
b.v[part.k] = tb.Text
end)
end
end
ctl(ICONS.up, row, 100, function()
if i > 1 then
list[i], list[i - 1] = list[i - 1], list[i]
render()
end
end)
ctl(ICONS.down, row, 101, function()
if i < #list then
list[i], list[i + 1] = list[i + 1], list[i]
render()
end
end)
ctl(ICONS.close, row, 102, function()
table.remove(list, i)
if not contains(rootList, target) then
target = rootList
end
render()
end)
for s = 1, def.slots do
if s > 1 then
label(def.mid, blk, 2 * s - 1)
end
local slot = mk("TextButton", {
AutomaticSize = AXY,
Size = UDim2.fromOffset(150, 32),
BackgroundColor3 = col:Lerp(BLACK, 0.4),
BorderSizePixel = 0,
Text = "",
AutoButtonColor = false,
LayoutOrder = 2 * s,
}, blk)
corner(slot, 7)
pad(slot, 5)
vlist(slot, 5)
local st = mk("UIStroke", {
Color = Theme.Accent,
Thickness = 2,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, slot)
st.Enabled = b.kids[s] == target
slotsReg[#slotsReg + 1] = { frame = slot, list = b.kids[s] }
slot.MouseButton1Click:Connect(function()
target = b.kids[s]
render()
end)
build(b.kids[s], slot)
end
end
build = function(list, parent)
for i, b in ipairs(list) do
makeBlock(list, i, b, parent)
end
end
rootBtn.MouseButton1Click:Connect(function()
target = rootList
render()
end)
local function newBlock(def)
local b = { def = def, v = {}, kids = {} }
for _, part in ipairs(def.parts) do
if type(part) == "table" then
b.v[part.k] = part.d
end
end
for s = 1, def.slots do
b.kids[s] = {}
end
return b
end
local function visible(def)
return def.mode == mode or def.mode == "both"
end
local catButtons = {}
local function showCat(name)
curCat = name
for _, c in ipairs(palette:GetChildren()) do
if c:IsA("GuiObject") then
c:Destroy()
end
end
for n, btn in pairs(catButtons) do
btn.BackgroundTransparency = n == name and 0 or 0.5
end
local k = 0
for _, def in ipairs(defs) do
if def.cat == name and visible(def) then
k += 1
local pb = mk("TextButton", {
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = AY,
BackgroundColor3 = catColor[name],
BorderSizePixel = 0,
Text = paletteLabel(def),
TextColor3 = WHITE,
TextSize = 16,
Font = FONT,
TextWrapped = true,
AutoButtonColor = false,
LayoutOrder = k,
}, palette)
corner(pb, 9)
pad(pb, 6)
pb.InputBegan:Connect(function(input)
if drag or not isPress(input) then
return
end
local sp = v2(input.Position)
local moved = false
local ghost
drag = {
move = function(p)
local d = p - sp
if d.Magnitude > 8 then
moved = true
end
if not ghost and math.abs(d.X) > 10 and math.abs(d.X) >= math.abs(d.Y) then
ghost = makeGhost(paletteLabel(def), catColor[name])
palette.ScrollingEnabled = false
end
if ghost then
moveGhost(ghost, p)
showLine(p, nil)
end
end,
finish = function(p)
palette.ScrollingEnabled = true
dropLine.Visible = false
if ghost then
ghost:Destroy()
local e, idx = calcDrop(p, nil)
if e then
local nb = newBlock(def)
table.insert(e.list, math.clamp(idx, 1, #e.list + 1), nb)
target = def.slots > 0 and nb.kids[1] or e.list
render()
end
elseif not moved then
local nb = newBlock(def)
table.insert(target, nb)
if def.slots > 0 then
target = nb.kids[1]
end
render()
end
end,
}
end)
end
end
end
for i, c in ipairs(cats) do
local btn = mk("TextButton", {
Size = UDim2.new(1, 0, 0, 30),
BackgroundColor3 = c[2],
BorderSizePixel = 0,
Text = tr(c[1]),
TextColor3 = WHITE,
TextSize = 17,
Font = FONT,
TextXAlignment = Enum.TextXAlignment.Left,
AutoButtonColor = false,
LayoutOrder = i,
}, catFrame)
corner(btn, 15)
mk("UIPadding", { PaddingLeft = UDim.new(0, 30) }, btn)
pixels(btn, ICONS[c[1]], WHITE, 2, UDim2.fromOffset(-22, 7))
catButtons[c[1]] = btn
btn.MouseButton1Click:Connect(function()
showCat(c[1])
end)
end
refreshCats = function()
local first
for _, c in ipairs(cats) do
local any = false
for _, def in ipairs(defs) do
if def.cat == c[1] and visible(def) then
any = true
break
end
end
catButtons[c[1]].Visible = any
if any and not first then
first = c[1]
end
end
if curCat and catButtons[curCat].Visible then
showCat(curCat)
else
showCat(first)
end
end
local function fill(tpl, def, v)
return (tpl:gsub("{(%w+)}", function(k)
local s = v[k] or ""
if def.q and def.q[k] then
s = '"' .. (s:gsub("\\", "\\\\"):gsub('"', '\\"')) .. '"'
end
return s
end))
end
local function linesOf(def, v)
if def.gen then
return def.gen(v)
end
return string.split(fill(def.head, def, v), "\n")
end
local function emit(list, depth, out)
local ind = string.rep("\t", depth)
for _, b in ipairs(list) do
local def = b.def
for _, l in ipairs(linesOf(def, b.v)) do
out[#out + 1] = ind .. l
end
if def.slots > 0 then
for s = 1, def.slots do
if s > 1 then
out[#out + 1] = ind .. "else"
end
emit(b.kids[s], depth + (def.indent or 1), out)
end
for _, l in ipairs(string.split(fill(def.close or "end", def, b.v), "\n")) do
out[#out + 1] = ind .. l
end
end
end
end
local outPanel = mk("Frame", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundColor3 = Theme.GroupBackground,
BorderSizePixel = 0,
Visible = false,
ZIndex = 10,
}, area)
corner(outPanel, 10)
Style.stroke(outPanel, Theme.Border, 1)
local outScroll = mk("ScrollingFrame", {
Size = UDim2.new(1, -12, 1, -12),
Position = UDim2.fromOffset(6, 6),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 4,
ScrollBarImageColor3 = Theme.Border,
AutomaticCanvasSize = AY,
CanvasSize = UDim2.new(),
ZIndex = 11,
}, outPanel)
local outBox = mk("TextBox", {
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = AY,
BackgroundTransparency = 1,
Text = "",
TextColor3 = Theme.Text,
TextSize = 15,
Font = Enum.Font.Code,
TextXAlignment = Enum.TextXAlignment.Left,
TextYAlignment = Enum.TextYAlignment.Top,
TextWrapped = true,
MultiLine = true,
ClearTextOnFocus = false,
TextEditable = true,
ZIndex = 12,
}, outScroll)
pad(outBox, 4)
local btnRow = mk("Frame", {
Size = UDim2.new(1, 0, 0, 34),
Position = UDim2.new(0, 0, 1, -34),
BackgroundTransparency = 1,
}, body)
mk("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 6),
}, btnRow)
local function libButton(text, order)
local b = mk("TextButton", {
Size = UDim2.new(1 / 3, -4, 1, 0),
BackgroundColor3 = Theme.Element,
Text = text,
TextColor3 = Theme.Text,
TextSize = 16,
Font = FONT,
AutoButtonColor = false,
BorderSizePixel = 0,
LayoutOrder = order,
}, btnRow)
corner(b, 10)
Style.stroke(b, Theme.Border, 1)
Style.surfaceGradient(b)
Style.innerBevel(b)
b.MouseEnter:Connect(function()
TweenSvc:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = Theme.AccentHover }):Play()
end)
b.MouseLeave:Connect(function()
TweenSvc:Create(b, TweenInfo.new(0.14), { BackgroundColor3 = Theme.Element }):Play()
end)
return b
end
local convertBtn = libButton(tr("Convert"), 1)
local copyBtn = libButton(tr("Copy"), 2)
local clearBtn = libButton(tr("Clear"), 3)
convertBtn.MouseButton1Click:Connect(function()
if outPanel.Visible then
outPanel.Visible = false
convertBtn.Text = tr("Convert")
return
end
local out = {}
emit(rootList, 0, out)
outBox.Text = table.concat(out, "\n")
outPanel.Visible = true
convertBtn.Text = tr("Edit")
end)
copyBtn.MouseButton1Click:Connect(function()
local out = {}
emit(rootList, 0, out)
local code = table.concat(out, "\n")
outBox.Text = code
local fn = setclipboard or toclipboard or set_clipboard
if fn then
pcall(fn, code)
end
outPanel.Visible = true
convertBtn.Text = tr("Edit")
outBox:CaptureFocus()
end)
clearBtn.MouseButton1Click:Connect(function()
for i = #rootList, 1, -1 do
rootList[i] = nil
end
target = rootList
outBox.Text = ""
render()
end)
local grip = mk("TextButton", {
Size = UDim2.fromOffset(22, 22),
Position = UDim2.new(1, -22, 1, -22),
BackgroundTransparency = 1,
Text = "",
TextColor3 = Theme.SubText,
TextSize = 16,
Font = FONT,
AutoButtonColor = false,
ZIndex = 20,
}, main)
pixels(grip, ICONS.resize, Theme.SubText, 2, UDim2.fromOffset(9, 9))
grip.InputBegan:Connect(function(input)
if drag or not isPress(input) then
return
end
local sp = v2(input.Position)
local sSize = main.AbsoluteSize
drag = {
move = function(p)
local d = p - sp
main.Size = UDim2.fromOffset(math.max(340, sSize.X + d.X), math.max(260, sSize.Y + d.Y))
end,
finish = function() end,
}
end)
closeBtn.MouseButton1Click:Connect(function()
if toggleObj then
toggleObj:Set(false)
end
end)
applyLang = function()
langBtn.Text = string.upper(lang)
titleLabel.Text = tr("Script Block Editor")
modeBtn.Text = mode == "simple" and tr("Mode: Simple") or tr("Mode: Luau")
convertBtn.Text = outPanel.Visible and tr("Edit") or tr("Convert")
copyBtn.Text = tr("Copy")
clearBtn.Text = tr("Clear")
for _, c in ipairs(cats) do
catButtons[c[1]].Text = tr(c[1])
end
refreshCats()
render()
end
applyLang()
win = main
built = true
end
local function openEditor()
if opened then
return
end
if not built then
buildWindow()
end
opened = true
win.Visible = true
end
local function closeEditor()
if not opened then
return
end
opened = false
drag = nil
if dropLine then
dropLine.Visible = false
end
if win then
win.Visible = false
end
end
local Group = NS:AddGroup({
Name = "Script Block Editor",
Info = "Script Block Editor",
Side = "Left",
})
toggleObj = Group:AddToggle({
Name = "Script Block Editor",
Info = "Open the draggable block editor window",
Default = false,
Callback = function(value)
if value then
openEditor()
else
closeEditor()
end
end,
})
end)
end)
__x(function()
pcall(function()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local GRID = 4
local MAX_BRICKS = 2500
local MAX_FIX_ROUNDS = 6
local GLYPH_W = 5
local GLYPH_H = 11
local SPACE_W = 3
local function E(top, rows)
local out = {}
for i = 1, GLYPH_H do
out[i] = "....."
end
for i, r in ipairs(rows) do
out[top + i - 1] = r
end
return out
end
local FONT = {}
local CAPS = {
["A"] = { ".###.", "#...#", "#...#", "#####", "#...#", "#...#", "#...#" },
["B"] = { "####.", "#...#", "#...#", "####.", "#...#", "#...#", "####." },
["C"] = { ".####", "#....", "#....", "#....", "#....", "#....", ".####" },
["D"] = { "####.", "#...#", "#...#", "#...#", "#...#", "#...#", "####." },
["E"] = { "#####", "#....", "#....", "####.", "#....", "#....", "#####" },
["F"] = { "#####", "#....", "#....", "####.", "#....", "#....", "#...." },
["G"] = { ".####", "#....", "#....", "#..##", "#...#", "#...#", ".####" },
["H"] = { "#...#", "#...#", "#...#", "#####", "#...#", "#...#", "#...#" },
["I"] = { "#####", "..#..", "..#..", "..#..", "..#..", "..#..", "#####" },
["J"] = { "..###", "...#.", "...#.", "...#.", "...#.", "#..#.", ".##.." },
["K"] = { "#...#", "#..#.", "#.#..", "##...", "#.#..", "#..#.", "#...#" },
["L"] = { "#....", "#....", "#....", "#....", "#....", "#....", "#####" },
["M"] = { "#...#", "##.##", "#.#.#", "#.#.#", "#...#", "#...#", "#...#" },
["N"] = { "#...#", "##..#", "#.#.#", "#..##", "#...#", "#...#", "#...#" },
["O"] = { ".###.", "#...#", "#...#", "#...#", "#...#", "#...#", ".###." },
["P"] = { "####.", "#...#", "#...#", "####.", "#....", "#....", "#...." },
["Q"] = { ".###.", "#...#", "#...#", "#...#", "#.#.#", "#..#.", ".##.#" },
["R"] = { "####.", "#...#", "#...#", "####.", "#.#..", "#..#.", "#...#" },
["S"] = { ".####", "#....", "#....", ".###.", "....#", "....#", "####." },
["T"] = { "#####", "..#..", "..#..", "..#..", "..#..", "..#..", "..#.." },
["U"] = { "#...#", "#...#", "#...#", "#...#", "#...#", "#...#", ".###." },
["V"] = { "#...#", "#...#", "#...#", "#...#", "#...#", ".#.#.", "..#.." },
["W"] = { "#...#", "#...#", "#...#", "#.#.#", "#.#.#", "##.##", "#...#" },
["X"] = { "#...#", "#...#", ".#.#.", "..#..", ".#.#.", "#...#", "#...#" },
["Y"] = { "#...#", "#...#", ".#.#.", "..#..", "..#..", "..#..", "..#.." },
["Z"] = { "#####", "....#", "...#.", "..#..", ".#...", "#....", "#####" },
["0"] = { ".###.", "#...#", "#..##", "#.#.#", "##..#", "#...#", ".###." },
["1"] = { "..#..", ".##..", "..#..", "..#..", "..#..", "..#..", ".###." },
["2"] = { ".###.", "#...#", "....#", "...#.", "..#..", ".#...", "#####" },
["3"] = { "####.", "....#", "....#", ".###.", "....#", "....#", "####." },
["4"] = { "#...#", "#...#", "#...#", "#####", "....#", "....#", "....#" },
["5"] = { "#####", "#....", "####.", "....#", "....#", "#...#", ".###." },
["6"] = { ".###.", "#....", "#....", "####.", "#...#", "#...#", ".###." },
["7"] = { "#####", "....#", "...#.", "..#..", ".#...", ".#...", ".#..." },
["8"] = { ".###.", "#...#", "#...#", ".###.", "#...#", "#...#", ".###." },
["9"] = { ".###.", "#...#", "#...#", ".####", "....#", "....#", ".###." },
["!"] = { "..#..", "..#..", "..#..", "..#..", "..#..", ".....", "..#.." },
["?"] = { ".###.", "#...#", "....#", "...#.", "..#..", ".....", "..#.." },
["."] = { ".....", ".....", ".....", ".....", ".....", ".....", "..#.." },
[","] = { ".....", ".....", ".....", ".....", "..#..", "..#..", ".#..." },
[";"] = { ".....", "..#..", ".....", ".....", "..#..", "..#..", ".#..." },
[":"] = { ".....", "..#..", ".....", ".....", ".....", "..#..", "....." },
["-"] = { ".....", ".....", ".....", "#####", ".....", ".....", "....." },
["+"] = { ".....", "..#..", "..#..", "#####", "..#..", "..#..", "....." },
["="] = { ".....", "#####", ".....", "#####", ".....", ".....", "....." },
["_"] = { ".....", ".....", ".....", ".....", ".....", ".....", "#####" },
["'"] = { "..#..", "..#..", ".....", ".....", ".....", ".....", "....." },
["\""] = { ".#.#.", ".#.#.", ".....", ".....", ".....", ".....", "....." },
["/"] = { "....#", "....#", "...#.", "..#..", ".#...", "#....", "#...." },
["\\"] = { "#....", "#....", ".#...", "..#..", "...#.", "....#", "....#" },
["("] = { "...#.", "..#..", ".#...", ".#...", ".#...", "..#..", "...#." },
[")"] = { ".#...", "..#..", "...#.", "...#.", "...#.", "..#..", ".#..." },
["["] = { "..###", "..#..", "..#..", "..#..", "..#..", "..#..", "..###" },
["]"] = { "###..", "..#..", "..#..", "..#..", "..#..", "..#..", "###.." },
["<"] = { "...#.", "..#..", ".#...", "#....", ".#...", "..#..", "...#." },
[">"] = { ".#...", "..#..", "...#.", "....#", "...#.", "..#..", ".#..." },
["*"] = { ".....", "#.#.#", ".###.", "#####", ".###.", "#.#.#", "....." },
["#"] = { ".#.#.", "#####", ".#.#.", ".#.#.", "#####", ".#.#.", ".#.#." },
["%"] = { "##..#", "##..#", "...#.", "..#..", ".#...", "#..##", "#..##" },
["¡"] = { "..#..", ".....", "..#..", "..#..", "..#..", "..#..", "..#.." },
["¿"] = { "..#..", ".....", "..#..", ".#...", "#....", "#...#", ".###." },
}
for ch, rows in pairs(CAPS) do
FONT[ch] = E(3, rows)
end
FONT["Ç"] = E(3, { ".####", "#....", "#....", "#....", "#....", "#....", ".####", "..#..", ".##.." })
local LOWER = {
a = { 5, { ".###.", "....#", ".####", "#...#", ".####" } },
b = { 3, { "#....", "#....", "####.", "#...#", "#...#", "#...#", "####." } },
c = { 5, { ".###.", "#...#", "#....", "#...#", ".###." } },
d = { 3, { "....#", "....#", ".####", "#...#", "#...#", "#...#", ".####" } },
e = { 5, { ".###.", "#...#", "#####", "#....", ".###." } },
f = { 3, { "..##.", ".#..#", ".#...", "####.", ".#...", ".#...", ".#..." } },
g = { 5, { ".####", "#...#", "#...#", "#...#", ".####", "....#", ".###." } },
h = { 3, { "#....", "#....", "#.##.", "##..#", "#...#", "#...#", "#...#" } },
i = { 3, { "..#..", ".....", ".##..", "..#..", "..#..", "..#..", ".###." } },
j = { 3, { "...#.", ".....", "..##.", "...#.", "...#.", "...#.", "...#.", "#..#.", ".##.." } },
k = { 3, { "#....", "#....", "#..#.", "#.#..", "##...", "#.#..", "#..#." } },
l = { 3, { ".##..", "..#..", "..#..", "..#..", "..#..", "..#..", ".###." } },
m = { 5, { "##.#.", "#.#.#", "#.#.#", "#.#.#", "#...#" } },
n = { 5, { "####.", "#...#", "#...#", "#...#", "#...#" } },
o = { 5, { ".###.", "#...#", "#...#", "#...#", ".###." } },
p = { 5, { "####.", "#...#", "#...#", "#...#", "####.", "#....", "#...." } },
q = { 5, { ".####", "#...#", "#...#", "#...#", ".####", "....#", "....#" } },
r = { 5, { "#.##.", "##..#", "#....", "#....", "#...." } },
s = { 5, { ".####", "#....", ".###.", "....#", "####." } },
t = { 3, { ".#...", ".#...", "####.", ".#...", ".#...", ".#..#", "..##." } },
u = { 5, { "#...#", "#...#", "#...#", "#..##", ".##.#" } },
v = { 5, { "#...#", "#...#", "#...#", ".#.#.", "..#.." } },
w = { 5, { "#...#", "#...#", "#.#.#", "#.#.#", ".#.#." } },
x = { 5, { "#...#", ".#.#.", "..#..", ".#.#.", "#...#" } },
y = { 5, { "#...#", "#...#", "#...#", ".####", "....#", "....#", ".###." } },
z = { 5, { "#####", "...#.", "..#..", ".#...", "#####" } },
}
for ch, d in pairs(LOWER) do
FONT[ch] = E(d[1], d[2])
end
FONT["ç"] = E(5, { ".###.", "#...#", "#....", "#...#", ".###.", "..#..", ".##.." })
local ACCENTS = {
acute = { "...#.", "..#.." },
grave = { ".#...", "..#.." },
circ = { "..#..", ".#.#." },
tilde = { ".##.#", "#.##." },
diaer = { ".#.#.", "....." },
}
local ACCENTED = {
acute = { "á", "a", "é", "e", "í", "i", "ó", "o", "ú", "u", "Á", "A", "É", "E", "Í", "I", "Ó", "O", "Ú", "U" },
grave = { "à", "a", "è", "e", "ì", "i", "ò", "o", "ù", "u", "À", "A", "È", "E", "Ì", "I", "Ò", "O", "Ù", "U" },
circ = { "â", "a", "ê", "e", "î", "i", "ô", "o", "û", "u", "Â", "A", "Ê", "E", "Î", "I", "Ô", "O", "Û", "U" },
tilde = { "ã", "a", "õ", "o", "ñ", "n", "Ã", "A", "Õ", "O", "Ñ", "N" },
diaer = { "ä", "a", "ë", "e", "ï", "i", "ö", "o", "ü", "u", "Ä", "A", "Ë", "E", "Ï", "I", "Ö", "O", "Ü", "U" },
}
for kind, list in pairs(ACCENTED) do
for i = 1, #list, 2 do
local base = FONT[list[i + 1]]
if base then
local g = table.clone(base)
local upper = list[i + 1]:match("%u") ~= nil
local at = upper and 0 or 2
g[at + 1] = ACCENTS[kind][1]
g[at + 2] = ACCENTS[kind][2]
FONT[list[i]] = g
end
end
end
local function charsOf(line)
local t = {}
local ok = pcall(function()
for _, c in utf8.codes(line) do
t[#t + 1] = utf8.char(c)
end
end)
if not ok then
t = {}
for i = 1, #line do
t[i] = line:sub(i, i)
end
end
return t
end
local function lineWidth(list)
local w = 0
for i, ch in ipairs(list) do
if i > 1 then
w += 1
end
w += ch == " " and SPACE_W or GLYPH_W
end
return w
end
local function makeCells(text, scale)
local lines = {}
for _, raw in ipairs(string.split(text, "|")) do
lines[#lines + 1] = charsOf(raw)
end
local widest = 0
for _, list in ipairs(lines) do
widest = math.max(widest, lineWidth(list))
end
local base = {}
for li, list in ipairs(lines) do
local x = math.floor((widest - lineWidth(list)) / 2)
local top = (li - 1) * GLYPH_H
for i, ch in ipairs(list) do
if i > 1 then
x += 1
end
if ch == " " then
x += SPACE_W
else
local glyph = FONT[ch] or FONT["?"]
for r = 1, GLYPH_H do
local row = glyph[r]
for c = 1, GLYPH_W do
if row:sub(c, c) == "#" then
base[#base + 1] = { col = x + c - 1, row = top + r - 1 }
end
end
end
x += GLYPH_W
end
end
end
if #base == 0 then
return nil
end
local minC, maxC, minR, maxR = math.huge, -math.huge, math.huge, -math.huge
for _, c in ipairs(base) do
minC = math.min(minC, c.col)
maxC = math.max(maxC, c.col)
minR = math.min(minR, c.row)
maxR = math.max(maxR, c.row)
end
local cells = {}
for _, c in ipairs(base) do
for i = 0, scale - 1 do
for j = 0, scale - 1 do
cells[#cells + 1] = {
col = (c.col - minC) * scale + i,
row = (c.row - minR) * scale + j,
}
end
end
end
table.sort(cells, function(a, b)
if a.col ~= b.col then
return a.col < b.col
end
return a.row < b.row
end)
return cells, (maxC - minC + 1) * scale, (maxR - minR + 1) * scale
end
local function snap(n)
return math.round((n - 2) / GRID) * GRID + 2
end
local function snapVec(v)
return Vector3.new(snap(v.X), snap(v.Y), snap(v.Z))
end
local function bucketKey(x, y, z)
return x .. "," .. y .. "," .. z
end
local function scanBricks(folder)
local buckets = {}
for _, obj in ipairs(folder:GetChildren()) do
if obj.Name == "Brick" and obj:IsA("BasePart") then
local p = obj.Position
local k = bucketKey(math.floor(p.X / GRID), math.floor(p.Y / GRID), math.floor(p.Z / GRID))
local list = buckets[k]
if not list then
list = {}
buckets[k] = list
end
list[#list + 1] = p
end
end
return buckets
end
local function hasBrick(buckets, pos)
local bx = math.floor(pos.X / GRID)
local by = math.floor(pos.Y / GRID)
local bz = math.floor(pos.Z / GRID)
for dx = -1, 1 do
for dy = -1, 1 do
for dz = -1, 1 do
local list = buckets[bucketKey(bx + dx, by + dy, bz + dz)]
if list then
for _, p in ipairs(list) do
if (p - pos).Magnitude < 1.6 then
return true
end
end
end
end
end
end
return false
end
local TB = NS:AddGroup({
Name = "Text to Build",
Info = "Text to Build",
Side = "Right",
})
local TextInput = TB:AddTextbox({
Placeholder = "Text here (use | for a new line)",
Info = "Respects uppercase and lowercase. Use | to start a new line",
})
local SizeSlider = TB:AddSlider({
Name = "Text Size",
Min = 1,
Max = 6,
Step = 1,
Default = 1,
})
local Status = TB:AddLabel("Text to Build: idle")
local function run()
if _G.TextBuildRunning then
return
end
if _G.CanvaRunning then
Status:Set("Text to Build: stop the canvas first")
return
end
local text = tostring(TextInput:Get() or "")
if text:gsub("[%s|]", "") == "" then
Status:Set("Text to Build: write something first")
return
end
local scale = math.clamp(math.floor(tonumber(SizeSlider:Get()) or 1), 1, 6)
local cells, cols, rows = makeCells(text, scale)
if not cells then
Status:Set("Text to Build: nothing to build")
return
end
if #cells > MAX_BRICKS then
Status:Set("Text to Build: too many bricks (" .. #cells .. "/" .. MAX_BRICKS .. "), lower the size")
return
end
_G.TextBuildRunning = true
task.spawn(function()
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local tool = character:FindFirstChild("Build") or player.Backpack:FindFirstChild("Build")
if not tool then
_G.TextBuildRunning = false
Status:Set("Text to Build: Build tool not found")
return
end
tool.Parent = character
task.wait(0.4)
local event = safeChain(tool, "Script", "Event")
local bricksFolder = safeChain(workspace, "Bricks", player.Name)
if not (event and bricksFolder) then
_G.TextBuildRunning = false
Status:Set("Text to Build: Build tool not ready")
return
end
local look = hrp.CFrame.LookVector
local forward
if math.abs(look.X) > math.abs(look.Z) then
forward = Vector3.new(look.X > 0 and 1 or -1, 0, 0)
else
forward = Vector3.new(0, 0, look.Z > 0 and 1 or -1)
end
local right = forward:Cross(Vector3.new(0, 1, 0))
local reach = GRID * (3 + math.ceil(scale / 2))
local anchor = snapVec(hrp.Position + forward * reach)
local baseY = snap(hrp.Position.Y)
local targets = {}
for i, cell in ipairs(cells) do
local across = (cell.col - (cols - 1) / 2) * GRID
local up = (rows - 1 - cell.row) * GRID
local p = anchor + right * across
targets[i] = snapVec(Vector3.new(p.X, baseY + up, p.Z))
end
local oldWalkSpeed = humanoid.WalkSpeed
local oldJumpPower = humanoid.JumpPower
local oldAutoRotate = humanoid.AutoRotate
local oldPlatformStand = humanoid.PlatformStand
humanoid.WalkSpeed = 0
humanoid.JumpPower = 0
humanoid.AutoRotate = false
humanoid.PlatformStand = true
local hold = RunService.Heartbeat:Connect(function()
if hrp.Parent then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
end)
local lastStand
local function alive()
return _G.TextBuildRunning and humanoid.Health > 0 and hrp.Parent ~= nil
end
local function placeAt(position)
local stand = position - forward * 7 + Vector3.new(0, 1, 0)
if not lastStand or (stand - lastStand).Magnitude > 14 then
hrp.CFrame = CFrame.lookAt(stand, stand + forward)
lastStand = stand
task.wait(0.08)
end
if not alive() then
return false
end
event:FireServer(workspace.Terrain, Enum.NormalId.Top, position, "normal")
task.wait(0.04)
return true
end
local total = #targets
local done = 0
local existing = scanBricks(bricksFolder)
for _, position in ipairs(targets) do
if not alive() then
break
end
if not hasBrick(existing, position) then
if not placeAt(position) then
break
end
end
done += 1
Status:Set("Text to Build: " .. done .. "/" .. total)
end
local missingCount = 0
if alive() then
for round = 1, MAX_FIX_ROUNDS do
task.wait(0.6)
if not alive() then
break
end
local current = scanBricks(bricksFolder)
local missing = {}
for _, position in ipairs(targets) do
if not hasBrick(current, position) then
missing[#missing + 1] = position
end
end
missingCount = #missing
if missingCount == 0 then
break
end
if round == MAX_FIX_ROUNDS then
break
end
Status:Set("Text to Build: fixing " .. missingCount .. " missing")
lastStand = nil
for _, position in ipairs(missing) do
if not placeAt(position) then
break
end
end
end
end
hold:Disconnect()
humanoid.WalkSpeed = oldWalkSpeed
humanoid.JumpPower = oldJumpPower
humanoid.AutoRotate = oldAutoRotate
humanoid.PlatformStand = oldPlatformStand
if hrp.Parent then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
local finished = done >= total
_G.TextBuildRunning = false
if not finished then
Status:Set("Text to Build: stopped")
elseif missingCount == 0 then
Status:Set("Text to Build: done")
else
Status:Set("Text to Build: done, " .. missingCount .. " missing")
end
end)
end
TB:AddButton({
Name = "Build Text",
Info = "Builds the text with normal bricks in front of you, using the same placement as Canvas. Missing bricks are checked and fixed",
Callback = run,
})
TB:AddButton({
Name = "Stop",
Info = "Stops the text build",
Callback = function()
if _G.TextBuildRunning then
_G.TextBuildRunning = false
end
end,
})
TB:AddButton({
Name = "Clear Text",
Info = "Clears the textbox",
Callback = function()
TextInput:Set("")
end,
})
end)
end)
local CCOG
__x(function()
CCOG = OG:AddGroup({
Name = "Customize🖌",
Info = "Customize🖌",
Side = "Left"
})
end)
local GriefingOG
__x(function()
GriefingOG = OG:AddGroup({
Name = "Griefing💣",
Info = "Griefing💣",
Side = "Right"
})
end)
local AntisOG
__x(function()
AntisOG = OG:AddGroup({
Name = "Antis🛡",
Info = "Antis🛡",
Side = "Left"
})
end)
local Extras
__x(function()
Extras = Extra:AddGroup({
Name = "Extras🛒",
Info = "Extras",
Side = "Left"
})
end)
local Themes67
__x(function()
Themes67 = Settings:AddGroup({
Name = "Themes📚",
Info = "Themes📚",
Side = "Left"
})
end)
local TopbarGroup
__x(function()
TopbarGroup = Settings:AddGroup({
Name = "Topbar",
Info = "Topbar",
Side = "Left"
})
end)
__x(function()
TopbarGroup:AddToggle({
Name = "Topbar",
Info = "Show a bar that opens each group as a draggable window",
Default = false,
Callback = function(value)
Window:SetTopbarVisible(value)
end
})
end)
local LanguageGroup
__x(function()
LanguageGroup = Settings:AddGroup({
Name = "Language",
Info = "Choose the language of Legacy Service. Changes apply immediately",
Side = "Left"
})
end)
local function miniFlag(parent, kind)
local holder = Instance.new("Frame")
holder.Name = "Flag"
holder.Size = UDim2.new(0, 22, 0, 16)
holder.Position = UDim2.new(0, 10, 0.5, -8)
holder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
holder.BorderSizePixel = 0
holder.ClipsDescendants = true
holder.Parent = parent
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 3)
c.Parent = holder
local function bar(x, y, w, h, color)
local f = Instance.new("Frame")
f.BorderSizePixel = 0
f.Position = UDim2.new(x, 0, y, 0)
f.Size = UDim2.new(w, 0, h, 0)
f.BackgroundColor3 = color
f.Parent = holder
return f
end
if kind == "en" then
local W, H = 22, 16
local function piece(w, h, color, rot)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.new(0, W / 2, 0, H / 2)
f.Size = UDim2.new(0, w, 0, h)
f.Rotation = rot or 0
f.BackgroundColor3 = color
f.BorderSizePixel = 0
f.Parent = holder
return f
end
local blue = Color3.fromRGB(1, 33, 105)
local white = Color3.fromRGB(255, 255, 255)
local red = Color3.fromRGB(200, 16, 46)
local diag = math.deg(math.atan2(H, W))
local len = math.sqrt(W * W + H * H)
piece(W, H, blue, 0)
piece(len, 4, white, diag)
piece(len, 4, white, -diag)
piece(len, 1.5, red, diag)
piece(len, 1.5, red, -diag)
piece(W, 6, white, 0)
piece(6, H, white, 0)
piece(W, 3, red, 0)
piece(3, H, red, 0)
elseif kind == "es" then
bar(0, 0, 1, 0.25, Color3.fromRGB(170, 20, 30))
bar(0, 0.25, 1, 0.5, Color3.fromRGB(240, 190, 60))
bar(0, 0.75, 1, 0.25, Color3.fromRGB(170, 20, 30))
elseif kind == "pt" then
bar(0, 0, 0.4, 1, Color3.fromRGB(30, 120, 60))
bar(0.4, 0, 0.6, 1, Color3.fromRGB(190, 30, 30))
local dot = Instance.new("Frame")
dot.AnchorPoint = Vector2.new(0.5, 0.5)
dot.Position = UDim2.new(0.4, 0, 0.5, 0)
dot.Size = UDim2.new(0, 7, 0, 7)
dot.BackgroundColor3 = Color3.fromRGB(240, 200, 40)
dot.BorderSizePixel = 0
dot.Parent = holder
local dc = Instance.new("UICorner")
dc.CornerRadius = UDim.new(1, 0)
dc.Parent = dot
end
return holder
end
local LanguageStatus
__x(function()
LanguageStatus = LanguageGroup:AddLabel("Current language: English")
end)
local function statusText()
if CurrentLang == "es" then
return "Idioma actual: English"
elseif CurrentLang == "pt" then
return "Idioma atual: English"
end
return "Current language: English"
end
local function refreshLanguageStatus()
if CurrentLang == "es" then
LanguageStatus:Set("Idioma actual: Español")
elseif CurrentLang == "pt" then
LanguageStatus:Set("Idioma atual: Português")
else
LanguageStatus:Set("Current language: English")
end
end
local function pickLanguage(code)
SaveLang(code)
refreshLanguageStatus()
end
local EnglishBtn
__x(function()
EnglishBtn = LanguageGroup:AddButton({
Name = "English",
Info = "Switch Legacy Service to English",
Callback = function()
pickLanguage("en")
end
})
end)
__x(function()
miniFlag(EnglishBtn, "en")
end)
local p1
__x(function()
p1 = Instance.new("UIPadding")
end)
__x(function()
p1.PaddingLeft = UDim.new(0, 34)
end)
__x(function()
p1.Parent = EnglishBtn
end)
local SpanishBtn
__x(function()
SpanishBtn = LanguageGroup:AddButton({
Name = "Español",
Info = "Cambiar Legacy Service a Español",
Callback = function()
pickLanguage("es")
end
})
end)
__x(function()
miniFlag(SpanishBtn, "es")
end)
local p2
__x(function()
p2 = Instance.new("UIPadding")
end)
__x(function()
p2.PaddingLeft = UDim.new(0, 34)
end)
__x(function()
p2.Parent = SpanishBtn
end)
local PortugueseBtn
__x(function()
PortugueseBtn = LanguageGroup:AddButton({
Name = "Português",
Info = "Mudar o Legacy Service para Português",
Callback = function()
pickLanguage("pt")
end
})
end)
__x(function()
miniFlag(PortugueseBtn, "pt")
end)
local p3
__x(function()
p3 = Instance.new("UIPadding")
end)
__x(function()
p3.PaddingLeft = UDim.new(0, 34)
end)
__x(function()
p3.Parent = PortugueseBtn
end)
__x(function()
refreshLanguageStatus()
end)
__x(function()
Main67:AddToggle({
Name = "Grief",
Info = "Grief in a radius of 200 studs using bkit",
Default = false,
Callback = function(value)
if value then
local Players = game:GetService("Players")
local localplr = Players.LocalPlayer
_G.StopGRIEFING = false
local isog = workspace:FindFirstChild("Cubes")
local cfolder = isog or workspace:FindFirstChild("Bricks")
local ws = 0.235
local dti = 0
local function findbtools(name)
local btools = {}
if not isog then
for _,v in pairs(localplr.Backpack:GetChildren()) do
if v:IsA("Tool") and v:FindFirstChild("Script") and v.Script:FindFirstChild("Event") and v.Name == name then
table.insert(btools,{bt=v,e=v.Script.Event})
end
end
end
if localplr.Character then
for _,v in pairs(localplr.Character:GetChildren()) do
if v:IsA("Tool") and v.Name == name then
if isog then
table.insert(btools,{bt=v,e=localplr.Backpack.Events})
elseif v:FindFirstChild("Script") and v.Script:FindFirstChild("Event") then
table.insert(btools,{bt=v,e=v.Script.Event})
end
end
end
end
return btools
end
local function getclosestcubes(pos)
local cubes = {}
if pos then
for _,v in pairs(cfolder:GetDescendants()) do
if v:IsA("BasePart") then
table.insert(cubes,{v,(v.Position-pos).Magnitude})
end
end
table.sort(cubes,function(a,b)
return a[2] < b[2]
end)
end
return cubes
end
local function checktool(t)
if t.Parent ~= localplr.Character then
t.Parent = localplr.Character
end
end
task.spawn(function()
while not _G.StopGRIEFING do
pcall(function()
local char = localplr.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp then
local dtools = findbtools("Delete")
if #dtools > 0 then
local gcc = getclosestcubes(hrp.Position)
for _,v in pairs(gcc) do
if _G.StopGRIEFING then
break
end
if v[1]:IsA("BasePart") then
dti += 1
local dt = dtools[(dti % #dtools) + 1]
if isog then
dt.e:FireServer(hrp.Position,Enum.NormalId.Top,v[1],Color3.new(),"Smooth")
else
checktool(dt.bt)
dt.e:FireServer(v[1],hrp.Position)
end
task.wait(ws / #dtools)
end
end
else
task.wait(1)
end
end
end)
task.wait()
end
end)
else
_G.StopGRIEFING = true
end
end
})
end)
__x(function()
Main67:AddButton({
Name = "Break Bkit using enlighten",
Info = "Breaks bkit using enlighten",
Callback = function()
local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function send(message)
TextChatService.TextChannels.RBXGeneral:SendAsync(message)
end
local function equipArken()
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChildOfClass("Humanoid")
if character:FindFirstChild("The Arkenstone") then
return true
end
local tool = player.Backpack:FindFirstChild("The Arkenstone")
if tool and humanoid then
humanoid:EquipTool(tool)
return true
end
return false
end
equipArken()
task.wait(1)
send(";gear others 82357079")
task.wait(1)
equipArken()
task.wait(1)
send(";reset others")
end
})
end)
__x(function()
Main67:AddButton({
Name = "Reset",
Info = "Resets urself",
Callback = function()
local player = game.Players.LocalPlayer
if player.Character and player.Character:FindFirstChild("Humanoid") then
player.Character.Humanoid.Health = 0
end
end
})
end)
__x(function()
Main67:AddButton({
Name = "Customize Blocks using enlighten",
Info = "Customize blocks using enlighten",
Callback = function()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local function send(msg)
TextChatService.TextChannels.RBXGeneral:SendAsync(msg)
end
local tool = character:FindFirstChild("The Arkenstone") or player.Backpack:FindFirstChild("The Arkenstone")
if tool then
humanoid:EquipTool(tool)
end
task.wait(0.5)
send(";gear me 18474459")
pcall(function()
StarterGui:SetCore("SendNotification", {
Title = "how to use?",
Text = 'use the paint tool that u got, when u finish press "Stop customize"',
Duration = 20
})
end)
local platform = workspace:FindFirstChild("FarPlatform")
if platform then
platform:Destroy()
end
platform = Instance.new("Part")
platform.Name = "FarPlatform"
platform.Anchored = true
platform.Size = Vector3.new(100, 100, 100)
platform.Position = Vector3.new(1000, 1000, 500)
platform.Parent = workspace
character:PivotTo(CFrame.new(platform.Position + Vector3.new(0, platform.Size.Y / 2 + 5, 0)))
local brick = ReplicatedStorage:WaitForChild("Brick")
brick.Parent = workspace
brick.Position = platform.Position + Vector3.new(0, platform.Size.Y / 2 + 10, 0)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Stop Customize Blocks",
Info = "Stop Customize Blocks",
Callback = function()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = game:GetService("Players").LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local platform = workspace:FindFirstChild("FarPlatform")
if platform then
platform:Destroy()
end
local brick = workspace:FindFirstChild("Brick")
if brick then
brick.Parent = ReplicatedStorage
end
root.CFrame = CFrame.new(0, 10, 0)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Fly",
Info = "Fly bro",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
player:SetAttribute("Flying", true)
player:GetAttributeChangedSignal("Flying"):Connect(function()
if player:GetAttribute("Flying") ~= true then
player:SetAttribute("Flying", true)
end
end)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Mute Boomboxes",
Info = "mute all boomboxes",
Callback = function()
_G.MUTE_ALL_BOOXBOXES = true
task.spawn(function()
while _G.MUTE_ALL_BOOXBOXES do
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Sound")
and obj.Name == "Sound"
and obj.Parent
and obj.Parent.Name == "Handle"
and obj.Parent.Parent
and obj.Parent.Parent.Name == "SuperFlyGoldBoombox" then
obj.Volume = 0
obj:Stop()
end
end
task.wait(0.1)
end
end)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Unmute Boomboxes",
Info = "unmute all boomboxes",
Callback = function()
_G.MUTE_ALL_BOOXBOXES = false
end
})
end)
__x(function()
Main67:AddButton({
Name = "Mute taco song",
Info = "Mute that annoying song",
Callback = function()
_G.STOP_MUTE = false
while not _G.STOP_MUTE do
for _, character in ipairs(workspace:GetChildren()) do
local tool = character:FindFirstChild("SuperFlyGoldBoombox")
if tool then
local handle = tool:FindFirstChild("Handle")
local sound = handle and handle:FindFirstChild("Sound")
if sound and sound.SoundId:match("%d+") == "142376088" then
sound:Stop()
end
end
end
task.wait(0.1)
end
end
})
end)
__x(function()
Main67:AddButton({
Name = "Unmute Taco Song",
Info = "unmute that annoying song",
Callback = function()
_G.STOP_MUTE = true
end
})
end)
__x(function()
Main67:AddButton({
Name = "Delete all unanchor blocks",
Info = "This deletes all unanchored blocks using CFrame, this can be buggy",
Callback = function()
local RunService = game:GetService("RunService")
local processed = {}
local SPEED = 1800
local DRAG = 0.15
local function throwThroughFloor(part)
if not part or not part:IsA("BasePart") then return end
if part.Name ~= "Brick" then return end
if part.Anchored then return end
if processed[part] then return end
processed[part] = true
task.spawn(function()
part.CanCollide = false
part.Massless = true
while part and part.Parent do
if part.Anchored then break end
part.AssemblyLinearVelocity =
part.AssemblyLinearVelocity:Lerp(Vector3.new(0, -SPEED, 0), 1 - DRAG)
part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
task.wait(0.03)
end
processed[part] = nil
end)
end
for _, v in ipairs(workspace:GetDescendants()) do
if v:IsA("BasePart") then
throwThroughFloor(v)
end
end
workspace.DescendantAdded:Connect(function(v)
if v:IsA("BasePart") then
task.wait()
throwThroughFloor(v)
end
end)
RunService.Heartbeat:Connect(function()
for _, v in ipairs(workspace:GetDescendants()) do
if v:IsA("BasePart") then
throwThroughFloor(v)
end
end
end)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Prevent fall with noclip",
Info = "This prevents u from falling with noclip",
Callback = function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
RunService.RenderStepped:Connect(function()
local char = player.Character
if not char then return end
local root = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if not root or not hum then return end
local hitboxCF = root.CFrame
local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Blacklist
overlapParams.FilterDescendantsInstances = {char}
local parts = workspace:GetPartBoundsInBox(hitboxCF, Vector3.new(1, 1, 1), overlapParams)
for _, part in ipairs(parts) do
if part:IsA("BasePart") and part.Name == "Brick" then
local targetY = part.Position.Y + (part.Size.Y / 2) + hum.HipHeight + (root.Size.Y / 2)
local vel = root.AssemblyLinearVelocity
root.AssemblyLinearVelocity = Vector3.new(vel.X, 0, vel.Z)
root.CFrame = CFrame.new(root.Position.X, targetY, root.Position.Z)
break
end
end
end)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Boombox Control interface",
Info = "open the boombox control interface",
Callback = function()
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.ResetOnSpawn = false
gui.Parent = safeWait(player, "PlayerGui", 15)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 180)
frame.Position = UDim2.new(0.5, -210, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = frame
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,28)
title.BackgroundTransparency = 1
title.Text = "Boombox Control"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.Code
title.TextSize = 16
title.Parent = frame
local function makeBox()
local t = Instance.new("TextBox")
t.Size = UDim2.new(1,-20,0,45)
t.Position = UDim2.new(0,10,0,45)
t.BackgroundColor3 = Color3.fromRGB(30,30,30)
t.TextColor3 = Color3.new(1,1,1)
t.PlaceholderText = "ID here"
t.Text = "142376088"
t.ClearTextOnFocus = false
t.Font = Enum.Font.Code
t.TextSize = 14
t.BorderSizePixel = 0
t.Parent = frame
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,6)
c.Parent = t
return t
end
local input = makeBox()
local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(1,-20,0,45)
playBtn.Position = UDim2.new(0,10,0,105)
playBtn.BackgroundColor3 = Color3.fromRGB(25,25,25)
playBtn.TextColor3 = Color3.new(1,1,1)
playBtn.Text = "Play On All Boomboxes (Echo)"
playBtn.Font = Enum.Font.Code
playBtn.TextSize = 14
playBtn.BorderSizePixel = 0
playBtn.Parent = frame
local c1 = Instance.new("UICorner")
c1.CornerRadius = UDim.new(0,6)
c1.Parent = playBtn
playBtn.MouseButton1Click:Connect(function()
local songId = tostring(input.Text or "")
if songId == "" then return end
local character = player.Character or player.CharacterAdded:Wait()
for _, tool in ipairs(player.Backpack:GetChildren()) do
if tool:IsA("Tool") and tool.Name:lower():find("boombox") then
tool.Parent = character
local remote = tool:FindFirstChild("Remote")
if remote then
remote:FireServer("PlaySong", songId)
end
task.wait(0.05)
end
end
end)
local dragging = false
local dragStart
local startPos
frame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = frame.Position
end
end)
frame.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if dragging then
local delta = input.Position - dragStart
frame.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging = false
end
end)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Open console",
Info = "open the console of roblox",
Callback = function()
local StarterGui = game:GetService("StarterGui")
task.wait(1)
pcall(function()
StarterGui:SetCore("DevConsoleVisible", true)
end)
end
})
end)
__x(function()
Main67:AddButton({
Name = "Anti client kick",
Info = "Anti client kick",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = Players.LocalPlayer
local allowKick = false
TextChatService.MessageReceived:Connect(function(message)
local source = message.TextSource
if not source then
return
end
local sender = Players:GetPlayerByUserId(source.UserId)
if not sender or sender.UserId ~= 7201591100 then
return
end
local text = message.Text
local args = string.split(text, " ")
if #args >= 2 and string.lower(args[1]) == "-kick" then
local target = string.lower(args[2])
if target == string.lower(LocalPlayer.Name) or target == string.lower(LocalPlayer.DisplayName) then
allowKick = true
end
end
end)
if getrawmetatable and setreadonly and newcclosure and getnamecallmethod then
local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
if self == LocalPlayer and getnamecallmethod() == "Kick" then
if allowKick then
allowKick = false
return oldNamecall(self, ...)
end
return
end
return oldNamecall(self, ...)
end)
setreadonly(mt, true)
elseif hookmetamethod and getnamecallmethod then
local oldHook
oldHook = hookmetamethod(game, "__namecall", function(self, ...)
if self == LocalPlayer and getnamecallmethod() == "Kick" then
if allowKick then
allowKick = false
return oldHook(self, ...)
end
return
end
return oldHook(self, ...)
end)
else
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "Legacy Service",
Text = "Anti client kick is not supported by this executor",
Duration = 6
})
end)
end
end
})
end)
__x(function()
Main67:AddButton({
Name = "ChatSpy",
Info = "Chatspy",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
TextChatService.OnIncomingMessage = function(mdata)
local source = mdata.TextSource
if not source then
return
end
local plr = Players:GetPlayerByUserId(source.UserId)
if not plr then
return
end
local props = Instance.new("TextChatMessageProperties")
local nameColor = "#966766"
if plr.Team and plr.Team.Name == "Chosen" then
nameColor = "#FFD84D"
end
if string.sub(mdata.Text, 1, 1) == ";" then
props.PrefixText = "<font color='#00FF00'>[Secret Chat]</font> <font color='" .. nameColor .. "'>[" .. plr.Name .. "]</font>"
props.Text = string.sub(mdata.Text, 2)
else
props.PrefixText = "<font color='" .. nameColor .. "'>[" .. plr.Name .. "]</font>"
end
return props
end
end
})
end)
__x(function()
Chat67:AddButton({
Name = "ChatSpy logger",
Info = "ChatSpy Logger",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
TextChatService.OnIncomingMessage = function(mdata)
local source = mdata.TextSource
if not source then
return
end
local plr = Players:GetPlayerByUserId(source.UserId)
if not plr then
return
end
local props = Instance.new("TextChatMessageProperties")
local nameColor = "#966766"
if plr.Team and plr.Team.Name == "Chosen" then
nameColor = "#FFD84D"
end
if string.sub(mdata.Text, 1, 1) == ";" then
props.PrefixText = "<font color='#00FF00'>[Secret Chat]</font> <font color='" .. nameColor .. "'>[" .. plr.Name .. "]</font>"
props.Text = string.sub(mdata.Text, 2)
else
props.PrefixText = "<font color='" .. nameColor .. "'>[" .. plr.Name .. "]</font>"
end
return props
end
end
})
end)
__x(function()
Chat67:AddButton({
Name = "Alert System",
Info = "alert System for protecting ur server",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local channel = safeChain(TextChatService, "TextChannels", "RBXGeneral")
local Bricks = workspace:WaitForChild("Bricks", 6)
if not (channel and Bricks) then return end
local GlitchedBrick = ReplicatedStorage:FindFirstChild("Brick")
local deleteLogs = {}
local sprayLogs = {}
local colorLogs = {}
local glitchLogs = {}
local DeleteHoldersBefore = {}
local gotBKIT = {}
local gotENLIGHTEN = {}
local function sendMessage(text)
channel:SendAsync(text)
end
local function getHRP(plr)
if not plr or not plr.Character then return nil end
return plr.Character:FindFirstChild("HumanoidRootPart")
end
local function registerLog(logTable, key)
local now = os.clock()
logTable[key] = logTable[key] or {}
table.insert(logTable[key], now)
for i = #logTable[key], 1, -1 do
if now - logTable[key][i] > 3 then
table.remove(logTable[key], i)
end
end
if #logTable[key] >= 5 then
logTable[key] = {}
return true
end
return false
end
local function hasAllTools(char)
return char:FindFirstChild("Build")
and char:FindFirstChild("Shovel")
and char:FindFirstChild("Delete")
and char:FindFirstChild("Paint")
end
local function checkBKIT(plr)
if gotBKIT[plr.UserId] then return end
local char = plr.Character
if not char then return end
if hasAllTools(char) then
gotBKIT[plr.UserId] = true
sendMessage("❗️ALERT: "..plr.Name.." GOT BKIT")
end
end
local function checkENLIGHTEN(plr)
if gotENLIGHTEN[plr.UserId] then return end
local char = plr.Character
if not char then return end
if char:FindFirstChild("The Arkenstone") then
gotENLIGHTEN[plr.UserId] = true
sendMessage("❗️ALERT: "..plr.Name.." GOT ENLIGHTEN")
end
end
local function hookPlayer(plr)
gotBKIT[plr.UserId] = false
gotENLIGHTEN[plr.UserId] = false
plr.CharacterAdded:Connect(function()
gotBKIT[plr.UserId] = false
gotENLIGHTEN[plr.UserId] = false
end)
task.spawn(function()
while plr.Parent do
checkBKIT(plr)
checkENLIGHTEN(plr)
task.wait(1)
end
end)
end
for _, plr in ipairs(Players:GetPlayers()) do
hookPlayer(plr)
end
Players.PlayerAdded:Connect(hookPlayer)
task.spawn(function()
while true do
local snapshot = {}
for _, plr in ipairs(Players:GetPlayers()) do
local char = plr.Character
if char and char:FindFirstChild("Delete") then
snapshot[plr.Name] = true
end
end
DeleteHoldersBefore = snapshot
task.wait(1)
end
end)
if GlitchedBrick then
GlitchedBrick.AncestryChanged:Connect(function(_, parent)
if parent then return end
local suspects = {}
for name in pairs(DeleteHoldersBefore) do
suspects[name] = true
end
task.delay(1, function()
for _, plr in ipairs(Players:GetPlayers()) do
local char = plr.Character
if char and char:FindFirstChild("Delete") then
suspects[plr.Name] = true
end
end
local names = {}
for name in pairs(suspects) do
table.insert(names, name)
end
table.sort(names)
local users = #names > 0 and table.concat(names, ", ") or "NONE"
sendMessage("❗️BKIT BROKEN, POSSIBLE EXPLOITERS: "..users)
end)
end)
end
local function findNearbyPlayerWithTool(ownerHRP, toolName, ownerName)
for _, plr in ipairs(Players:GetPlayers()) do
if plr.Character and plr.Name ~= ownerName then
local hrp = getHRP(plr)
local tool = plr.Character:FindFirstChild(toolName)
if hrp and tool and ownerHRP and (hrp.Position - ownerHRP.Position).Magnitude <= 25 then
return plr
end
end
end
return nil
end
local function watchBrick(ownerName, brick)
local lastColor = brick.Color
brick:GetPropertyChangedSignal("Color"):Connect(function()
if brick.Color == lastColor then return end
lastColor = brick.Color
if registerLog(colorLogs, ownerName) then
local owner = Players:FindFirstChild(ownerName)
local hrp = owner and getHRP(owner)
local plr = hrp and findNearbyPlayerWithTool(hrp, "Paint", ownerName)
if plr then
sendMessage("❗️ALERT: "..plr.Name.." : IS COLORING THE "..ownerName.." BUILD's")
end
end
end)
brick.DescendantAdded:Connect(function(obj)
if obj.Name ~= "Spray" then return end
if registerLog(sprayLogs, ownerName) then
local owner = Players:FindFirstChild(ownerName)
local hrp = owner and getHRP(owner)
local plr = hrp and findNearbyPlayerWithTool(hrp, "Paint", ownerName)
if plr then
sendMessage("❗️ALERT: "..plr.Name.." : IS SPRAYING THE "..ownerName.." BUILD's")
end
end
end)
end
local function watchContainer(container)
deleteLogs[container] = {}
for _, obj in ipairs(container:GetChildren()) do
if obj.Name == "Brick" and obj:IsA("BasePart") then
watchBrick(container.Name, obj)
end
end
container.ChildAdded:Connect(function(obj)
if obj.Name == "Brick" and obj:IsA("BasePart") then
watchBrick(container.Name, obj)
end
end)
container.ChildRemoved:Connect(function(obj)
if obj.Name ~= "Brick" then return end
local now = os.clock()
table.insert(deleteLogs[container], now)
for i = #deleteLogs[container], 1, -1 do
if now - deleteLogs[container][i] > 3 then
table.remove(deleteLogs[container], i)
end
end
if #deleteLogs[container] >= 5 then
deleteLogs[container] = {}
local owner = Players:FindFirstChild(container.Name)
local hrp = owner and getHRP(owner)
local plr = hrp and findNearbyPlayerWithTool(hrp, "Delete", container.Name)
if plr then
sendMessage("❗️ALERT: "..plr.Name.." : IS GRIEFING THE "..container.Name.." BUILD's")
end
end
end)
end
for _, container in ipairs(Bricks:GetChildren()) do
watchContainer(container)
end
Bricks.ChildAdded:Connect(function(container)
watchContainer(container)
end)
end
})
end)
__x(function()
Chat67:AddButton({
Name = "Chat spam Ad",
Info = "Spam our advertisement",
Callback = function()
local TextChatService = game:GetService("TextChatService")
local channel = TextChatService.TextChannels:WaitForChild("RBXGeneral")
local msgs = {
"🥚LEGACY SERVICE HELPED ME TO PROTECT MY SERVER",
"🥚LEGACY SERVICE BREAKS BKIT IN OG SERVERS AND SPAMS, ETC",
"🥚LEGACY SERVICE, THE BEST OF 2026"
}
_G.LegacySpam = true
task.spawn(function()
while _G.LegacySpam do
channel:SendAsync(msgs[math.random(1, #msgs)])
task.wait(0.5)
end
end)
end
})
end)
__x(function()
Chat67:AddButton({
Name = "Stop ad spam",
Info = "Stop spamming our advertisement",
Callback = function()
_G.LegacySpam = false
end
})
end)
__x(function()
Chat67:AddButton({
Name = "Send ad",
Info = "Send our advertisement",
Callback = function()
local TextChatService = game:GetService("TextChatService")
local channel = TextChatService.TextChannels:WaitForChild("RBXGeneral")
local msgs = {
"🥚LEGACY SERVICE HELPED ME TO PROTECT MY SERVER",
"🥚LEGACY SERVICE BREAKS BKIT IN OG SERVERS AND SPAMS, ETC",
"🥚LEGACY SERVICE, THE BEST OF 2026"
}
channel:SendAsync(msgs[math.random(1, #msgs)])
end
})
end)
__x(function()
Raid67:AddToggle({
Name = "Auto Abuse",
Info = "This starts abusing ur admin/enIighten, u need admin or enlighten",
Default = false,
Callback = function(value)
if value then
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local player = Players.LocalPlayer
_G.StopSpam = false
local mensajes = {
"Freeze all",
"Jail all",
"Blind all",
"Myopic all",
"Glitch all",
"Maptide 0",
"Mapsize 0",
"Seasize 0",
"Delcubes all",
"Mute all",
"Colorless all"
}
if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
local textChannel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
if textChannel then
while not _G.StopSpam do
for _, mensaje in ipairs(mensajes) do
if _G.StopSpam then
break
end
textChannel:SendAsync(mensaje)
task.wait(0.2)
end
end
end
end
else
_G.StopSpam = true
end
end
})
end)
__x(function()
Chat67:AddToggle({
Name = "Protect from gears",
Info = "Protects ur server from dangerous gears using admin[u need it]",
Default = false,
Callback = function(value)
if value then
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local localPlayer = Players.LocalPlayer
_G.gSTOPPROTECT = _G.gSTOPPROTECT or false
local BLACKLIST_IDS = {["94794847"]=true, ["48596324"]=true, ["11999247"]=true}
local BLACKLIST_NAMES = {["ForceStaff"]=true, ["VampireVanquisher"]=true, ["SubspaceTripmine"]=true}
local playerState = {}
local function sendChat(message)
if _G.gSTOPPROTECT then return end
if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
local textChannel = safeChain(TextChatService, "TextChannels", "RBXGeneral")
if textChannel then
textChannel:SendAsync(message)
end
end
end
local function isBlacklistedTool(tool)
if _G.gSTOPPROTECT then return false end
if not tool:IsA("Tool") then return false end
if BLACKLIST_NAMES[tool.Name] then return true end
if tool.TextureId then
for id,_ in pairs(BLACKLIST_IDS) do
if string.find(tool.TextureId, id) then return true end
end
end
if tool:FindFirstChild("ToolId") then
local toolIdValue = tostring(tool.ToolId.Value)
if BLACKLIST_IDS[toolIdValue] then return true end
end
return false
end
local function checkContainer(player, container)
if _G.gSTOPPROTECT then return end
for _, item in ipairs(container:GetChildren()) do
if isBlacklistedTool(item) then
if not playerState[player] then
playerState[player] = true
sendChat(";clearinv " .. player.Name)
end
end
end
end
local function monitorPlayer(player)
if not playerState[player] then
playerState[player] = false
end
local function onChildAdded(child)
if _G.gSTOPPROTECT then return end
if isBlacklistedTool(child) and not playerState[player] then
playerState[player] = true
sendChat(";clearinv " .. player.Name)
end
end
local function onChildRemoved(child)
if _G.gSTOPPROTECT then return end
local function hasAny(container)
for _, item in ipairs(container:GetChildren()) do
if isBlacklistedTool(item) then
return true
end
end
return false
end
if player.Backpack then
if not hasAny(player.Backpack) and (not player.Character or not hasAny(player.Character)) then
playerState[player] = false
end
end
end
if player:FindFirstChild("Backpack") then
player.Backpack.ChildAdded:Connect(onChildAdded)
player.Backpack.ChildRemoved:Connect(onChildRemoved)
checkContainer(player, player.Backpack)
end
local function onCharacterAdded(character)
character.ChildAdded:Connect(onChildAdded)
character.ChildRemoved:Connect(onChildRemoved)
checkContainer(player, character)
end
if player.Character then
onCharacterAdded(player.Character)
end
player.CharacterAdded:Connect(onCharacterAdded)
end
for _, plr in ipairs(Players:GetPlayers()) do
monitorPlayer(plr)
end
Players.PlayerAdded:Connect(function(plr)
monitorPlayer(plr)
end)
else
_G.gSTOPPROTECT = true
end
end
})
end)
__x(function()
Raid67:AddToggle({
Name = "Paint Raid",
Info = "This spams paint",
Default = false,
Callback = function(value)
if value then
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local paintEvent = localPlayer.Character:WaitForChild("Paint")
:WaitForChild("Script")
:WaitForChild("Event")
local bricksFolder = workspace:WaitForChild("Bricks")
_G.STOP_PAINT = false
task.spawn(function()
while true do
if _G.STOP_PAINT then
task.wait(0.1)
else
for _, brickParent in ipairs(bricksFolder:GetChildren()) do
for _, brick in ipairs(brickParent:GetChildren()) do
if brick:IsA("BasePart") then
local args = {
brick,
Enum.NormalId.Top,
Vector3.new(brick.Position.X, brick.Position.Y, brick.Position.Z),
"both 🤝",
Color3.new(0.250980406999588, 0.250980406999588, 0.250980406999588),
"spray",
"Got Raided by Syst3m"
}
paintEvent:FireServer(unpack(args))
task.wait(0.05)
end
end
end
task.wait(0.05)
end
end
end)
else
_G.STOP_PAINT = true
end
end
})
end)
__x(function()
Raid67:AddToggle({
Name = "Unanchor Raid",
Info = "Unanchor everything using bkit",
Default = false,
Callback = function(value)
if value then
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local paintEvent = localPlayer:WaitForChild("Backpack")
:WaitForChild("Paint")
:WaitForChild("Script")
:WaitForChild("Event")
local bricksFolder = workspace:WaitForChild("Bricks")
_G.STOP_ANCHOR_PAINT = false
task.spawn(function()
while true do
if _G.STOP_ANCHOR_PAINT then
task.wait(0.1)
else
for _, brickParent in ipairs(bricksFolder:GetChildren()) do
for _, brick in ipairs(brickParent:GetChildren()) do
if brick:IsA("BasePart") then
local args = {
brick,
Enum.NormalId.Top,
Vector3.new(brick.Position.X, brick.Position.Y, brick.Position.Z),
"both 🤝",
Color3.new(1, 1, 1),
"anchor",
""
}
paintEvent:FireServer(unpack(args))
task.wait(0.05)
end
end
end
task.wait(0.05)
end
end
end)
else
_G.STOP_ANCHOR_PAINT = true
end
end
})
end)
__x(function()
Tool67:AddToggle({
Name = "Build Aura spam",
Info = "Spams Build tool",
Default = false,
Callback = function(value)
if value then
_G.STOP_SPAM = false
task.spawn(function()
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local TARGET_INSTANCE = workspace:WaitForChild("Beach")
local NORMAL_ID = Enum.NormalId.Top
local MODE = "normal"
local buildEvent =
localPlayer.Character
:WaitForChild("Build")
:WaitForChild("Script")
:WaitForChild("Event")
local radius = 20
local step = 10
local fireWait = 0.02
local loopWait = 0.09
while not _G.STOP_SPAM do
local character = localPlayer.Character
if character then
local hrp = character:FindFirstChild("HumanoidRootPart")
if hrp then
local basePos = hrp.Position
for x = -radius, radius, step do
for y = -radius, radius, step do
for z = -radius, radius, step do
if _G.STOP_SPAM then break end
local offset = Vector3.new(x,y,z)
if offset.Magnitude <= radius then
local pos = basePos + offset
buildEvent:FireServer(
TARGET_INSTANCE,
NORMAL_ID,
vector.create(pos.X,pos.Y,pos.Z),
MODE
)
task.wait(fireWait)
end
end
end
end
end
end
task.wait(loopWait)
end
end)
else
_G.STOP_SPAM = true
end
end
})
end)
__x(function()
Tool67:AddToggle({
Name = "Spam Paint [Beach]",
Info = "Spams the paint tool in the beach part of the map",
Default = false,
Callback = function(value)
if value then
_G.STOP_COLOR_SPAM = false
task.spawn(function()
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local TARGET_INSTANCE = workspace:WaitForChild("Beach")
local NORMAL_ID = Enum.NormalId.Top
local paintEvent =
localPlayer.Character
:WaitForChild("Paint")
:WaitForChild("Script")
:WaitForChild("Event")
local radius = 20
local step = 10
local fireWait = 0.02
local loopWait = 0.09
while not _G.STOP_COLOR_SPAM do
local character = localPlayer.Character
if character then
local hrp = character:FindFirstChild("HumanoidRootPart")
if hrp then
local basePos = hrp.Position
for x = -radius, radius, step do
for y = -radius, radius, step do
for z = -radius, radius, step do
if _G.STOP_COLOR_SPAM then break end
local offset = Vector3.new(x,y,z)
if offset.Magnitude <= radius then
local pos = basePos + offset
local randomColor = Color3.new(
math.random(),
math.random(),
math.random()
)
local args = {
TARGET_INSTANCE,
NORMAL_ID,
vector.create(pos.X,pos.Y,pos.Z),
"both 🤝",
randomColor,
"plastic",
""
}
paintEvent:FireServer(unpack(args))
task.wait(fireWait)
end
end
end
end
end
end
task.wait(loopWait)
end
end)
else
_G.STOP_TERRAIN_SPAM = true
end
end
})
end)
__x(function()
Tool67:AddToggle({
Name = "Paint spam (terrain)",
Info = "Spams paint tool in the terrain part",
Default = false,
Callback = function(value)
if value then
_G.STOP_TERRAIN_SPAM = false
task.spawn(function()
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local TARGET_INSTANCE = workspace:WaitForChild("Terrain")
local NORMAL_ID = Enum.NormalId.Top
local paintEvent =
localPlayer.Character
:WaitForChild("Paint")
:WaitForChild("Script")
:WaitForChild("Event")
local radius = 20
local step = 10
local fireWait = 0.02
local loopWait = 0.09
while not _G.STOP_TERRAIN_SPAM do
local character = localPlayer.Character
if character then
local hrp = character:FindFirstChild("HumanoidRootPart")
if hrp then
local basePos = hrp.Position
for x = -radius, radius, step do
for z = -radius, radius, step do
if _G.STOP_TERRAIN_SPAM then break end
local pos = basePos + Vector3.new(x, 0, z)
local randomColor = Color3.new(
math.random(),
math.random(),
math.random()
)
local args = {
TARGET_INSTANCE,
NORMAL_ID,
vector.create(pos.X, pos.Y, pos.Z),
"both 🤝",
randomColor,
"plastic",
""
}
paintEvent:FireServer(unpack(args))
task.wait(fireWait)
end
end
end
end
task.wait(loopWait)
end
end)
else
_G.STOP_TERRAIN_SPAM = true
end
end
})
end)
__x(function()
Tool67:AddToggle({
Name = "Delete Aura",
Info = "Delete aura",
Default = false,
Callback = function(value)
if value then
_G.STOP_DELETE_BRICKS = false
task.spawn(function()
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local deleteEvent =
localPlayer.Character
:WaitForChild("Delete")
:WaitForChild("Script")
:WaitForChild("Event")
local radiusSize = Vector3.new(100,100,100)
local fireWait = 0.01
local loopWait = 0.1
while not _G.STOP_DELETE_BRICKS do
local character = localPlayer.Character
if character then
local hrp = character:FindFirstChild("HumanoidRootPart")
if hrp then
local cf = CFrame.new(hrp.Position)
local parts = workspace:GetPartBoundsInBox(cf, radiusSize)
for _, part in ipairs(parts) do
if _G.STOP_DELETE_BRICKS then break end
if part.Name == "Brick" then
local pos = part.Position
local args = {
part,
vector.create(pos.X,pos.Y,pos.Z)
}
deleteEvent:FireServer(unpack(args))
task.wait(fireWait)
end
end
end
end
task.wait(loopWait)
end
end)
else
_G.STOP_DELETE_BRICKS = true
end
end
})
end)
__x(function()
CM67:AddButton({
Name = "Create Area",
Info = "Create the area for the first method to crash",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function createPart(size, position)
local p = Instance.new("Part")
p.Anchored = true
p.Size = size
p.Position = position
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
p.Parent = workspace
return p
end
createPart(Vector3.new(20, 1, 20), Vector3.new(0, -15, 0))
createPart(Vector3.new(20, 10, 1), Vector3.new(0, -10, -10))
createPart(Vector3.new(20, 10, 1), Vector3.new(0, -10, 10))
createPart(Vector3.new(1, 10, 20), Vector3.new(-10, -10, 0))
createPart(Vector3.new(1, 10, 20), Vector3.new(10, -10, 0))
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
hrp.CFrame = CFrame.new(0, -12, 0)
end
})
end)
__x(function()
CM67:AddButton({
Name = "Start First Process",
Info = "Start first process for the method 1",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function createPart(size, position)
local p = Instance.new("Part")
p.Anchored = true
p.Size = size
p.Position = position
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
p.Parent = workspace
return p
end
createPart(Vector3.new(20, 1, 20), Vector3.new(0, -15, 0))
createPart(Vector3.new(20, 10, 1), Vector3.new(0, -10, -10))
createPart(Vector3.new(20, 10, 1), Vector3.new(0, -10, 10))
createPart(Vector3.new(1, 10, 20), Vector3.new(-10, -10, 0))
createPart(Vector3.new(1, 10, 20), Vector3.new(10, -10, 0))
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
hrp.CFrame = CFrame.new(0, -12, 0)
local humanoid = character:WaitForChild("Humanoid")
local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
local backpack = safeWait(player, "Backpack", 15)
local buildTool = backpack:WaitForChild("Build", 6)
local paintTool = backpack:WaitForChild("Paint", 6)
if not (buildTool and paintTool) then return end
for i = 1, 10 do
local torsoPos = torso.Position
humanoid:EquipTool(buildTool)
local buildEvent = safeChain(buildTool, "Script", "Event")
if not buildEvent then return end
local buildPos = torsoPos + Vector3.new(0, -3, 0)
local buildArgs = {
workspace:WaitForChild("Beach"),
Enum.NormalId.Top,
Vector3.new(buildPos.X, buildPos.Y, buildPos.Z),
"normal"
}
buildEvent:FireServer(unpack(buildArgs))
task.wait(1)
local targetBrick
local closest = math.huge
for _, v in ipairs(workspace:GetDescendants()) do
if v:IsA("Part") and v.Name == "Brick" then
local dist = (v.Position - Vector3.new(buildPos.X, buildPos.Y + 3, buildPos.Z)).Magnitude
if dist < closest then
closest = dist
targetBrick = v
end
end
end
if targetBrick then
humanoid:EquipTool(paintTool)
task.wait(0.2)
local paintEvent = safeChain(character, "Paint", "Script", "Event")
if not paintEvent then paintEvent = nil end
local paintPos = torso.Position
local paintArgs = {
targetBrick,
Enum.NormalId.Left,
Vector3.new(paintPos.X, paintPos.Y, paintPos.Z),
"both 🤝",
Color3.new(0.8784313797950745, 0.8784313797950745, 0.43921568989753723),
"anchor",
""
}
paintEvent:FireServer(unpack(paintArgs))
end
task.wait(0.1)
end
end
})
end)
__x(function()
CM67:AddButton({
Name = "Start Second Process",
Info = "Second Process of the method 1",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local player = Players.LocalPlayer
local running = true
local function chat(msg)
pcall(function()
TextChatService.TextChannels.RBXGeneral:SendAsync(msg)
end)
end
_G.StopSpam = function()
running = false
end
local function forceEquipArkenstone()
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChildOfClass("Humanoid")
local backpack = safeWait(player, "Backpack", 15)
local tool = character:FindFirstChild("The Arkenstone") or backpack:FindFirstChild("The Arkenstone")
if tool and humanoid then
pcall(function()
humanoid:EquipTool(tool)
end)
end
end
chat(";mute me")
task.wait(1)
while running do
forceEquipArkenstone()
chat(";gear me 48596324")
task.wait(1.5)
forceEquipArkenstone()
local character = player.Character or player.CharacterAdded:Wait()
local tool = character:FindFirstChildOfClass("Tool")
if tool then
pcall(function()
tool:Activate()
end)
end
task.wait(0.5)
end
end
})
end)
__x(function()
CM67:AddButton({
Name = "Cancel Second Process",
Info = "Stop the second process",
Callback = function()
if _G.StopSpam then
_G.StopSpam()
end
end
})
end)
__x(function()
BT67:AddToggle({
Name = "Delete Bypass",
Info = "Use delete tool without equiping it",
Default = false,
Callback = function(value)
if value then
_G.StopDelete = false
if _G.DeleteConnection then
_G.DeleteConnection:Disconnect()
_G.DeleteStopMonitor:Disconnect()
_G.DeleteAncestryConn:Disconnect()
end
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local lastClickTime = 0
local clickCount = 0
local AUTO_REFRESH_THRESHOLD = 5
local function hasDeleteTool()
return LocalPlayer.Backpack:FindFirstChild("Delete")
or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Delete"))
end
local function refreshDeleteTool()
if _G.StopDelete then return false end
local deleteTool = hasDeleteTool()
if not deleteTool then
return false
end
local previousTool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
if deleteTool.Parent == LocalPlayer.Character then
deleteTool.Parent = LocalPlayer.Backpack
task.wait()
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(deleteTool)
game:GetService("RunService").RenderStepped:Wait()
if _G.StopDelete then return false end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:UnequipTools()
end
if previousTool and previousTool.Parent == LocalPlayer.Backpack then
task.wait()
if not _G.StopDelete and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(previousTool)
end
end
return true
end
return false
end
if hasDeleteTool() then
refreshDeleteTool()
_G.DeleteConnection = mouse.Button1Down:Connect(function()
if _G.StopDelete then return end
local target = mouse.Target
if target and target.Name == "Brick" then
local currentTime = tick()
if currentTime - lastClickTime < 0.5 then
clickCount = clickCount + 1
else
clickCount = 1
end
lastClickTime = currentTime
if clickCount >= AUTO_REFRESH_THRESHOLD then
refreshDeleteTool()
clickCount = 0
end
local deleteTool = hasDeleteTool()
if deleteTool then
local deleteEvent = deleteTool:FindFirstChild("Script") and deleteTool.Script:FindFirstChild("Event")
if deleteEvent and not _G.StopDelete then
deleteEvent:FireServer(target, mouse.Hit.Position)
end
end
end
end)
_G.DeleteStopMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopDelete then
if _G.DeleteConnection then _G.DeleteConnection:Disconnect() end
if _G.DeleteStopMonitor then _G.DeleteStopMonitor:Disconnect() end
if _G.DeleteAncestryConn then _G.DeleteAncestryConn:Disconnect() end
end
end)
_G.DeleteAncestryConn = script.AncestryChanged:Connect(function()
if not script:IsDescendantOf(game) then
if _G.DeleteConnection then _G.DeleteConnection:Disconnect() end
if _G.DeleteStopMonitor then _G.DeleteStopMonitor:Disconnect() end
if _G.DeleteAncestryConn then _G.DeleteAncestryConn:Disconnect() end
end
end)
end
else
_G.StopDelete = true
end
end
})
end)
__x(function()
BT67:AddToggle({
Name = "Paint bypass",
Info = "use Paint tool without equiping it",
Default = false,
Callback = function(value)
if value then
_G.StopPaint = false
if _G.PaintConnection then
_G.PaintConnection:Disconnect()
_G.PaintStopMonitor:Disconnect()
_G.PaintAncestryConn:Disconnect()
end
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local lastClickTime = 0
local clickCount = 0
local AUTO_REFRESH_THRESHOLD = 5
local function hasPaintTool()
return LocalPlayer.Backpack:FindFirstChild("Paint")
or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Paint"))
end
local function refreshPaintTool()
if _G.StopPaint then return false end
local paintTool = hasPaintTool()
if not paintTool then
return false
end
local paintUI = LocalPlayer.PlayerGui:FindFirstChild("Paint")
if not paintUI then
return false
end
local previousTool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
if paintTool.Parent == LocalPlayer.Character then
paintTool.Parent = LocalPlayer.Backpack
task.wait()
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(paintTool)
game:GetService("RunService").RenderStepped:Wait()
if _G.StopPaint then return false end
paintUI.Enabled = true
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:UnequipTools()
end
task.wait(0.05)
if _G.StopPaint then return false end
paintUI.Enabled = true
if previousTool and previousTool.Parent == LocalPlayer.Backpack then
if not _G.StopPaint and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(previousTool)
end
end
return true
end
return false
end
if hasPaintTool() and LocalPlayer.PlayerGui:FindFirstChild("Paint") then
refreshPaintTool()
_G.PaintConnection = mouse.Button1Down:Connect(function()
if _G.StopPaint then return end
local target = mouse.Target
local paintUI = LocalPlayer.PlayerGui:FindFirstChild("Paint")
if target and paintUI and not paintUI.PickerUI.Visible then
local currentTime = tick()
if currentTime - lastClickTime < 0.5 then
clickCount = clickCount + 1
else
clickCount = 1
end
lastClickTime = currentTime
if clickCount >= AUTO_REFRESH_THRESHOLD then
refreshPaintTool()
clickCount = 0
end
local paintTool = hasPaintTool()
if paintTool then
local paintEvent = paintTool:FindFirstChild("Script") and paintTool.Script:FindFirstChild("Event")
if paintEvent and paintUI and not _G.StopPaint then
paintEvent:FireServer(
target,
mouse.TargetSurface,
mouse.Hit.Position,
paintUI.Button.Text,
paintUI.Color.Value.BackgroundColor3,
paintUI.Mater.Value.Text,
paintUI.MaterUI.Spray.Input.Text
)
end
end
end
end)
_G.PaintStopMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopPaint then
if _G.PaintConnection then _G.PaintConnection:Disconnect() end
if _G.PaintStopMonitor then _G.PaintStopMonitor:Disconnect() end
if _G.PaintAncestryConn then _G.PaintAncestryConn:Disconnect() end
end
end)
_G.PaintAncestryConn = script.AncestryChanged:Connect(function()
if not script:IsDescendantOf(game) then
if _G.PaintConnection then _G.PaintConnection:Disconnect() end
if _G.PaintStopMonitor then _G.PaintStopMonitor:Disconnect() end
if _G.PaintAncestryConn then _G.PaintAncestryConn:Disconnect() end
end
end)
end
else
_G.StopPaint = true
end
end
})
end)
__x(function()
BT67:AddToggle({
Name = "Shape Bypass",
Info = "use shape tool without equiping it",
Default = false,
Callback = function(value)
if value then
_G.StopShape = false
if _G.ShapeConnection then
_G.ShapeConnection:Disconnect()
_G.ShapeStopMonitor:Disconnect()
_G.ShapeAncestryConn:Disconnect()
end
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local lastClickTime = 0
local clickCount = 0
local AUTO_REFRESH_THRESHOLD = 5
local function hasShapeTool()
return LocalPlayer.Backpack:FindFirstChild("Shape")
or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Shape"))
end
local function refreshShapeTool()
if _G.StopShape then return false end
local shapeTool = hasShapeTool()
if not shapeTool then
return false
end
local shapeUI = LocalPlayer.PlayerGui:FindFirstChild("Shape")
if not shapeUI then
return false
end
local previousTool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
if shapeTool.Parent == LocalPlayer.Character then
shapeTool.Parent = LocalPlayer.Backpack
task.wait()
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(shapeTool)
game:GetService("RunService").RenderStepped:Wait()
if _G.StopShape then return false end
shapeUI.Enabled = true
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:UnequipTools()
end
task.wait(0.05)
if _G.StopShape then return false end
shapeUI.Enabled = true
if previousTool and previousTool.Parent == LocalPlayer.Backpack then
if not _G.StopShape and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(previousTool)
end
end
return true
end
return false
end
if hasShapeTool() and LocalPlayer.PlayerGui:FindFirstChild("Shape") then
refreshShapeTool()
_G.ShapeConnection = mouse.Button1Down:Connect(function()
if _G.StopShape then return end
local target = mouse.Target
local shapeUI = LocalPlayer.PlayerGui:FindFirstChild("Shape")
if target and target.Name == "Brick" and shapeUI then
local currentTime = tick()
if currentTime - lastClickTime < 0.5 then
clickCount = clickCount + 1
else
clickCount = 1
end
lastClickTime = currentTime
if clickCount >= AUTO_REFRESH_THRESHOLD then
refreshShapeTool()
clickCount = 0
end
local shapeTool = hasShapeTool()
if shapeTool then
local shapeEvent = shapeTool:FindFirstChild("Script") and shapeTool.Script:FindFirstChild("Event")
if shapeEvent and not _G.StopShape then
shapeEvent:FireServer(
target,
mouse.TargetSurface,
mouse.Hit.Position,
shapeUI.Button.Text
)
end
end
end
end)
_G.ShapeStopMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopShape then
if _G.ShapeConnection then _G.ShapeConnection:Disconnect() end
if _G.ShapeStopMonitor then _G.ShapeStopMonitor:Disconnect() end
if _G.ShapeAncestryConn then _G.ShapeAncestryConn:Disconnect() end
end
end)
_G.ShapeAncestryConn = script.AncestryChanged:Connect(function()
if not script:IsDescendantOf(game) then
if _G.ShapeConnection then _G.ShapeConnection:Disconnect() end
if _G.ShapeStopMonitor then _G.ShapeStopMonitor:Disconnect() end
if _G.ShapeAncestryConn then _G.ShapeAncestryConn:Disconnect() end
end
end)
end
else
_G.StopShape = true
end
end
})
end)
__x(function()
BT67:AddToggle({
Name = "Shovel Bypass",
Info = "use shovel tool without equiping it",
Default = false,
Callback = function(value)
if value then
_G.StopShovel = false
if _G.ShovelConnection then
_G.ShovelConnection:Disconnect()
_G.ShovelStopMonitor:Disconnect()
_G.ShovelAncestryConn:Disconnect()
end
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local lastClickTime = 0
local clickCount = 0
local AUTO_REFRESH_THRESHOLD = 5
local function hasShovelTool()
return LocalPlayer.Backpack:FindFirstChild("Shovel")
or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Shovel"))
end
local function refreshShovelTool()
if _G.StopShovel then return false end
local shovelTool = hasShovelTool()
if not shovelTool then
return false
end
local shovelUI = LocalPlayer.PlayerGui:FindFirstChild("Shovel")
if not shovelUI then
return false end
local previousTool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
if shovelTool.Parent == LocalPlayer.Character then
shovelTool.Parent = LocalPlayer.Backpack
task.wait()
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(shovelTool)
game:GetService("RunService").RenderStepped:Wait()
if _G.StopShovel then return false end
shovelUI.Enabled = true
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:UnequipTools()
end
task.wait(0.05)
if _G.StopShovel then return false end
shovelUI.Enabled = true
if previousTool and previousTool.Parent == LocalPlayer.Backpack then
if not _G.StopShovel and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character.Humanoid:EquipTool(previousTool)
end
end
return true
end
return false
end
if hasShovelTool() and LocalPlayer.PlayerGui:FindFirstChild("Shovel") then
refreshShovelTool()
_G.ShovelConnection = mouse.Button1Down:Connect(function()
if _G.StopShovel then return end
local target = mouse.Target
local shovelUI = LocalPlayer.PlayerGui:FindFirstChild("Shovel")
if target and shovelUI then
local currentTime = tick()
if currentTime - lastClickTime < 0.5 then
clickCount = clickCount + 1
else
clickCount = 1
end
lastClickTime = currentTime
if clickCount >= AUTO_REFRESH_THRESHOLD then
refreshShovelTool()
clickCount = 0
end
local shovelTool = hasShovelTool()
if shovelTool then
local shovelEvent = shovelTool:FindFirstChild("Script") and shovelTool.Script:FindFirstChild("Event")
if shovelEvent and shovelUI and not _G.StopShovel then
shovelEvent:FireServer(
target,
mouse.TargetSurface,
mouse.Hit.Position,
shovelUI.Button.Text
)
end
end
end
end)
_G.ShovelStopMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopShovel then
if _G.ShovelConnection then _G.ShovelConnection:Disconnect() end
if _G.ShovelStopMonitor then _G.ShovelStopMonitor:Disconnect() end
if _G.ShovelAncestryConn then _G.ShovelAncestryConn:Disconnect() end
end
end)
_G.ShovelAncestryConn = script.AncestryChanged:Connect(function()
if not script:IsDescendantOf(game) then
if _G.ShovelConnection then _G.ShovelConnection:Disconnect() end
if _G.ShovelStopMonitor then _G.ShovelStopMonitor:Disconnect() end
if _G.ShovelAncestryConn then _G.ShovelAncestryConn:Disconnect() end
end
end)
end
else
_G.StopShovel = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Maptide Nan",
Info = "Anti Maptide nan",
Default = false,
Callback = function(value)
if value then
_G.StopAntiMaptideNan = false
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local nanConnection = nil
local function isNaN(n)
return n ~= n
end
local function isSafe(cf)
local p = cf.Position
return not (isNaN(p.X) or isNaN(p.Y) or isNaN(p.Z) or
math.abs(p.X) == math.huge or
math.abs(p.Y) == math.huge or
math.abs(p.Z) == math.huge or
math.abs(p.Y) > 500000)
end
local function isVoided()
local spawn = workspace:FindFirstChild("Spawn")
if not spawn then return false end
local acm = spawn.AssemblyCenterOfMass
return acm.X == 0 and acm.Y == -1000000 and acm.Z == 0
end
local function onCharacterAdded(character)
if _G.StopAntiMaptideNan then return end
local hrp = character:WaitForChild("HumanoidRootPart")
if not isVoided() then return end
hrp.Anchored = true
task.wait(0.1)
hrp.CFrame = CFrame.new(0, 3, 0)
hrp.Anchored = false
end
local function enable()
nanConnection = LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
if LocalPlayer.Character then
onCharacterAdded(LocalPlayer.Character)
end
end
local function disable()
if nanConnection then
nanConnection:Disconnect()
nanConnection = nil
end
end
enable()
_G.AntiMaptideNanMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiMaptideNan then
disable()
if _G.AntiMaptideNanMonitor then _G.AntiMaptideNanMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiMaptideNan = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Jail",
Info = "Anti Jail",
Default = false,
Callback = function(value)
if value then
_G.StopAntiJail = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local jailConnection = nil
local function enable()
jailConnection = RunService.Heartbeat:Connect(function()
if _G.StopAntiJail then return end
local char = workspace:FindFirstChild(LocalPlayer.Name)
if not char then return end
local jail = char:FindFirstChild("Jail")
if not jail then return end
for _, part in pairs(jail:GetChildren()) do
if part:IsA("BasePart") and part.Name == "Part" then
part.CanCollide = false
part.Transparency = 1
end
end
end)
end
local function disable()
if jailConnection then
jailConnection:Disconnect()
jailConnection = nil
end
end
enable()
_G.AntiJailMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiJail then
disable()
if _G.AntiJailMonitor then _G.AntiJailMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiJail = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti KnockBack",
Info = "Anti KnockBack",
Default = false,
Callback = function(value)
if value then
_G.StopAntiKnockBack = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local kbConnection = nil
local function enable()
kbConnection = RunService.Heartbeat:Connect(function()
if _G.StopAntiKnockBack then return end
local character = LocalPlayer.Character
if not character then return end
local hrp = character:FindFirstChild("HumanoidRootPart")
if not hrp then return end
hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
hrp.AssemblyAngularVelocity = Vector3.zero
end)
end
local function disable()
if kbConnection then
kbConnection:Disconnect()
kbConnection = nil
end
end
enable()
_G.AntiKnockBackMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiKnockBack then
disable()
if _G.AntiKnockBackMonitor then _G.AntiKnockBackMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiKnockBack = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Ragdoll",
Info = "Anti RagDoll",
Default = false,
Callback = function(value)
if value then
_G.StopAntiRagdoll = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local ragdollConnection = nil
local function disableRagdoll()
if _G.StopAntiRagdoll then return end
local character = LocalPlayer.Character
if not character then return end
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then
humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
end
end
local function enable()
disableRagdoll()
ragdollConnection = RunService.Heartbeat:Connect(function()
if _G.StopAntiRagdoll then return end
local chr = LocalPlayer.Character
if not chr then return end
local hum = chr:FindFirstChildOfClass("Humanoid")
if not hum then return end
for _, part in pairs(chr:GetDescendants()) do
if part:IsA("BallSocketConstraint") or part:IsA("HingeConstraint") then
if part:FindFirstAncestorOfClass("Motor6D") == nil then
part.Enabled = false
end
end
end
if hum:GetState() == Enum.HumanoidStateType.Ragdoll or
hum:GetState() == Enum.HumanoidStateType.FallingDown then
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
end
local function disable()
if ragdollConnection then
ragdollConnection:Disconnect()
ragdollConnection = nil
end
local character = LocalPlayer.Character
if not character then return end
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then
humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
end
end
enable()
_G.AntiRagdollMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiRagdoll then
disable()
if _G.AntiRagdollMonitor then _G.AntiRagdollMonitor:Disconnect() end
end
end)
LocalPlayer.CharacterAdded:Connect(function()
if not _G.StopAntiRagdoll then
disableRagdoll()
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiRagdoll = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Teleport",
Info = "Anti Teleport",
Default = false,
Callback = function(value)
if value then
_G.StopAntiTeleport = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local tpConnection = nil
local lastPosition = nil
local function enable()
lastPosition = nil
tpConnection = RunService.Heartbeat:Connect(function()
if _G.StopAntiTeleport then return end
local character = LocalPlayer.Character
if not character then return end
local root = character:FindFirstChild("HumanoidRootPart")
if not root then return end
if lastPosition then
local distance = (root.Position - lastPosition).Magnitude
if distance > 15 then
root.CFrame = CFrame.new(lastPosition)
end
end
lastPosition = root.Position
end)
end
local function disable()
if tpConnection then
tpConnection:Disconnect()
tpConnection = nil
end
lastPosition = nil
end
enable()
_G.AntiTeleportMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiTeleport then
disable()
if _G.AntiTeleportMonitor then _G.AntiTeleportMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiTeleport = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Vampire",
Info = "Anti Vampire",
Default = false,
Callback = function(value)
if value then
_G.StopAntiVampire = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")
local vampireConnection = nil
local function enable()
vampireConnection = RunService.Heartbeat:Connect(function()
if _G.StopAntiVampire then return end
if LocalPlayer.Character then
local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
if humanoid and humanoid.Health > 0 then
pcall(function()
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
end)
workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
workspace.CurrentCamera.CameraSubject = humanoid
end
end
end)
end
local function disable()
if vampireConnection then
vampireConnection:Disconnect()
vampireConnection = nil
end
end
enable()
_G.AntiVampireMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiVampire then
disable()
if _G.AntiVampireMonitor then _G.AntiVampireMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiVampire = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Prevent Enlighten Drop",
Info = "Prevent enlighten Drop",
Default = false,
Callback = function(value)
if value then
_G.StopAntiEnlighten = false
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ENLIGHTEN_NAMES = {"arkenstone", "enlighten", "ark"}
local enliConnections = {}
local function isEnlighten(tool)
if not tool:IsA("Tool") then return false end
for _, name in ipairs(ENLIGHTEN_NAMES) do
if tool.Name:lower():find(name:lower()) then
return true
end
end
return false
end
local function monitorEnlighten(tool)
if not isEnlighten(tool) then return end
local conn = tool.AncestryChanged:Connect(function()
if _G.StopAntiEnlighten then return end
if tool.Parent == workspace then
task.wait(0.05)
local char = LocalPlayer.Character
local hum = char and char:FindFirstChildWhichIsA("Humanoid")
if hum and hum.Health > 0 then
pcall(function()
hum:EquipTool(tool)
end)
end
end
end)
table.insert(enliConnections, conn)
end
local function setupEnliCharacter(char)
for _, tool in ipairs(char:GetChildren()) do
monitorEnlighten(tool)
end
for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
monitorEnlighten(tool)
end
local charConn = char.ChildAdded:Connect(function(child)
if not _G.StopAntiEnlighten then
monitorEnlighten(child)
end
end)
table.insert(enliConnections, charConn)
local backpackConn = LocalPlayer.Backpack.ChildAdded:Connect(function(child)
if not _G.StopAntiEnlighten then
monitorEnlighten(child)
end
end)
table.insert(enliConnections, backpackConn)
end
local function enable()
if LocalPlayer.Character then
setupEnliCharacter(LocalPlayer.Character)
end
local charConn = LocalPlayer.CharacterAdded:Connect(function(char)
if not _G.StopAntiEnlighten then
setupEnliCharacter(char)
end
end)
table.insert(enliConnections, charConn)
end
local function disable()
for _, conn in ipairs(enliConnections) do
conn:Disconnect()
end
enliConnections = {}
end
enable()
_G.AntiEnlightenMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiEnlighten then
disable()
if _G.AntiEnlightenMonitor then _G.AntiEnlightenMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiEnlighten = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti AFK",
Info = "Anti AFK",
Default = false,
Callback = function(value)
if value then
_G.StopAntiAFK = false
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local afkTask = nil
local function enable()
afkTask = task.spawn(function()
while not _G.StopAntiAFK do
local virtualUser = game:GetService("VirtualUser")
virtualUser:CaptureController()
virtualUser:ClickButton2(Vector2.new())
task.wait(60)
end
end)
end
enable()
_G.AntiAFKMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiAFK then
if afkTask then
task.cancel(afkTask)
afkTask = nil
end
if _G.AntiAFKMonitor then _G.AntiAFKMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
if afkTask then
task.cancel(afkTask)
afkTask = nil
end
end
end)
else
_G.StopAntiAFK = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Fling",
Info = "Anti Fling",
Default = false,
Callback = function(value)
if value then
_G.StopAntiFling = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local antiFlingConnection = nil
local function enable()
for _, player in pairs(Players:GetPlayers()) do
if player ~= LocalPlayer and player.Character then
for _, part in pairs(player.Character:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = false
end
end
end
end
if antiFlingConnection then
antiFlingConnection:Disconnect()
end
antiFlingConnection = RunService.Stepped:Connect(function()
if _G.StopAntiFling then return end
for _, player in pairs(Players:GetPlayers()) do
if player ~= LocalPlayer and player.Character then
for _, part in pairs(player.Character:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = false
end
end
end
end
end)
end
local function disable()
if antiFlingConnection then
antiFlingConnection:Disconnect()
antiFlingConnection = nil
end
for _, player in pairs(Players:GetPlayers()) do
if player ~= LocalPlayer and player.Character then
for _, part in pairs(player.Character:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = true
end
end
end
end
end
enable()
_G.AntiFlingMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiFling then
disable()
if _G.AntiFlingMonitor then _G.AntiFlingMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiFling = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Freeze",
Info = "Protects u from freeze!",
Default = false,
Callback = function(value)
if value then
_G.StopAntiFreeze = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local function monitorCharacter(character)
if _G.StopAntiFreeze then return end
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
RunService.RenderStepped:Connect(function()
if _G.StopAntiFreeze then return end
if not character or not character.Parent then return end
local isFrozen = false
if humanoid.WalkSpeed <= 0 then
isFrozen = true
end
if humanoid.JumpPower <= 0 then
isFrozen = true
end
if root.Anchored then
isFrozen = true
end
if character:FindFirstChild("Freeze") or character:FindFirstChild("Ice") then
isFrozen = true
end
if isFrozen then
humanoid.Health = 0
end
end)
end
if player.Character then
monitorCharacter(player.Character)
end
player.CharacterAdded:Connect(function(character)
if not _G.StopAntiFreeze then
monitorCharacter(character)
end
end)
else
_G.StopAntiFreeze = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Void Fall",
Info = "Protects u from falling",
Default = false,
Callback = function(value)
if value then
_G.StopAntiVoidFall = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local FALL_LIMIT = -50
local function getSpawnLocation()
for _, obj in pairs(workspace:GetDescendants()) do
if obj:IsA("SpawnLocation") then
return obj
end
end
return nil
end
local function monitorCharacter(character)
if _G.StopAntiVoidFall then return end
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
RunService.RenderStepped:Connect(function()
if _G.StopAntiVoidFall then return end
if humanoidRootPart.Position.Y < FALL_LIMIT then
local spawn = getSpawnLocation()
if spawn then
humanoidRootPart.CFrame = spawn.CFrame + Vector3.new(0, 5, 0)
end
end
end)
end
if player.Character then
monitorCharacter(player.Character)
end
player.CharacterAdded:Connect(function(character)
if not _G.StopAntiVoidFall then
monitorCharacter(character)
end
end)
else
_G.StopAntiVoidFall = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Visuals",
Info = "Anti Visuals",
Default = false,
Callback = function(value)
if value then
_G.StopAntiVisuals = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Lighting = game:GetService("Lighting")
local visualConnection = nil
local function enable()
visualConnection = RunService.Heartbeat:Connect(function()
if _G.StopAntiVisuals then return end
local blur = Lighting:FindFirstChild("Blur")
if blur then blur.Enabled = false end
local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
if playerGui then
local blind = playerGui:FindFirstChild("Blind")
if blind then
local frame = blind:FindFirstChildOfClass("Frame")
if frame then
frame.BackgroundTransparency = 1
end
end
end
local fog = Lighting:FindFirstChild("Fog")
if fog then fog.Density = 0 end
local rgb = Lighting:FindFirstChild("RGB")
if rgb then rgb.Enabled = false end
end)
end
local function disable()
if visualConnection then
visualConnection:Disconnect()
visualConnection = nil
end
end
enable()
_G.AntiVisualsMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiVisuals then
disable()
if _G.AntiVisualsMonitor then _G.AntiVisualsMonitor:Disconnect() end
end
end)
LocalPlayer.Parent:GetPropertyChangedSignal("Parent"):Connect(function()
if not LocalPlayer.Parent then
disable()
end
end)
else
_G.StopAntiVisuals = true
end
end
})
end)
__x(function()
Anti67:AddToggle({
Name = "Anti Glitch",
Info = "Make u Unglitched Automatic",
Default = false,
Callback = function(value)
if value then
_G.StopAntiGlitch = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local targetPosition = Vector3.new(1234567, 1234567, 1234567)
local tolerance = 100
local function teleportToSpawn()
if _G.StopAntiGlitch then return end
local spawn = workspace:FindFirstChildOfClass("SpawnLocation")
if spawn then
hrp.CFrame = spawn.CFrame + Vector3.new(0, 5, 0)
else
hrp.CFrame = CFrame.new(0, 5, 0)
end
end
_G.AntiGlitchConnection = RunService.RenderStepped:Connect(function()
if _G.StopAntiGlitch then return end
local pos = hrp.Position
if (pos - targetPosition).Magnitude <= tolerance then
teleportToSpawn()
end
end)
_G.AntiGlitchMonitor = game:GetService("RunService").Heartbeat:Connect(function()
if _G.StopAntiGlitch then
if _G.AntiGlitchConnection then _G.AntiGlitchConnection:Disconnect() end
if _G.AntiGlitchMonitor then _G.AntiGlitchMonitor:Disconnect() end
end
end)
else
_G.StopAntiGlitch = true
end
end
})
end)
__x(function()
Anti67:AddButton({
Name = "Anti mute interface",
Info = "Opens the anti mute interface",
Callback = function()
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Name = "anti mute todo feo"
gui.ResetOnSpawn = false
gui.Parent = safeWait(player, "PlayerGui", 15)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 180)
frame.Position = UDim2.new(0.5, -210, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = frame
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,28)
title.BackgroundTransparency = 1
title.Text = "Antimute Gui"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.Code
title.TextSize = 16
title.Parent = frame
local textbox = Instance.new("TextBox")
textbox.Size = UDim2.new(1,-20,0,45)
textbox.Position = UDim2.new(0,10,0,45)
textbox.BackgroundColor3 = Color3.fromRGB(30,30,30)
textbox.TextColor3 = Color3.new(1,1,1)
textbox.PlaceholderText = "insert text"
textbox.Text = ""
textbox.ClearTextOnFocus = false
textbox.Font = Enum.Font.Code
textbox.TextSize = 14
textbox.BorderSizePixel = 0
textbox.Parent = frame
local textboxCorner = Instance.new("UICorner")
textboxCorner.CornerRadius = UDim.new(0,6)
textboxCorner.Parent = textbox
local button = Instance.new("TextButton")
button.Size = UDim2.new(1,-20,0,45)
button.Position = UDim2.new(0,10,0,105)
button.BackgroundColor3 = Color3.fromRGB(25,25,25)
button.TextColor3 = Color3.new(1,1,1)
button.Text = "Send"
button.Font = Enum.Font.Code
button.TextSize = 14
button.BorderSizePixel = 0
button.Parent = frame
local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0,6)
buttonCorner.Parent = button
button.MouseButton1Click:Connect(function()
local msg = textbox.Text
if msg ~= "" then
game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(";fuc "..msg)
end
end)
local dragging = false
local dragStart
local startPos
frame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = frame.Position
end
end)
frame.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if dragging then
local delta = input.Position - dragStart
frame.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
end
})
end)
__x(function()
Nostalgia67:AddButton({
Name = "Old time",
Info = "This gives u the old timer of tco",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function applyChanges()
local characterFolder = workspace:WaitForChild(player.Name)
local tiempo = characterFolder:WaitForChild("Tiempo")
local text2 = tiempo:WaitForChild("Text2")
local text1 = tiempo:FindFirstChild("Text1")
if text1 then
text1:Destroy()
end
local nombre = characterFolder:FindFirstChild("Nombre")
if nombre then
nombre:Destroy()
end
text2.Font = Enum.Font.PatrickHand
text2.TextStrokeTransparency = 0
text2.TextStrokeColor3 = Color3.new(0, 0, 0)
if player.Team then
if player.Team.Name == "Chosen" then
text2.TextColor3 = Color3.fromRGB(255, 221, 0)
elseif player.Team.Name == "Neutral" then
text2.TextColor3 = Color3.fromRGB(200, 200, 200)
end
end
tiempo.Size = UDim2.new(2, 0, 2, 0)
end
applyChanges()
end
})
end)
__x(function()
Nostalgia67:AddButton({
Name = "Old paint interface",
Info = "This mades ur paint tool have the old interface of tco",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local selectedColor = Color3.new(1,1,1)
local gui
local antiPaintConnection
local buttonSize = 18
local padding = 3
local baseX = 8
local baseY = -238
local function enableAntiPaint()
local playerGui = safeWait(player, "PlayerGui", 15)
local old = playerGui:FindFirstChild("Paint")
if old then
old:Destroy()
end
if not antiPaintConnection then
antiPaintConnection = playerGui.ChildAdded:Connect(function(child)
if child.Name == "Paint" then
child:Destroy()
end
end)
end
end
local function createGUI()
if gui then return end
enableAntiPaint()
gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Name = "MiniPalette230"
gui:SetAttribute("LegacySkin", nil)
gui.ResetOnSpawn = false
gui.Enabled = false
gui.Parent = safeWait(player, "PlayerGui", 15)
local topFrame = Instance.new("Frame")
topFrame.Size = UDim2.new(0,230,0,buttonSize)
topFrame.Position = UDim2.new(0,baseX,1,baseY)
topFrame.BackgroundTransparency = 1
topFrame.Parent = gui
local topColors = {
Color3.fromRGB(255,0,0),
Color3.fromRGB(188,122,55),
Color3.fromRGB(255,204,0),
Color3.fromRGB(75,151,75),
Color3.fromRGB(0,143,255),
Color3.fromRGB(0,85,175),
Color3.fromRGB(170,140,90),
Color3.fromRGB(120,85,60)
}
local function createButton(parent,color,x,y)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0,buttonSize,0,buttonSize)
b.Position = UDim2.new(0,x,0,y)
b.BackgroundColor3 = color
b.Text = ""
b.BorderSizePixel = 2
b.BorderColor3 = Color3.new(0,0,0)
b.AutoButtonColor = false
b.Parent = parent
b.MouseButton1Click:Connect(function()
selectedColor = color
end)
end
for i,color in ipairs(topColors) do
createButton(topFrame,color,(i-1)*(buttonSize+padding),0)
end
local gridBackground = Instance.new("Frame")
gridBackground.Size = UDim2.new(0,200,0,180)
gridBackground.Position = UDim2.new(0,baseX,1,baseY + 25)
gridBackground.BackgroundColor3 = Color3.fromRGB(0,0,0)
gridBackground.BackgroundTransparency = 0.3
gridBackground.BorderSizePixel = 3
gridBackground.BorderColor3 = Color3.new(0,0,0)
gridBackground.Parent = gui
for row = 0,7 do
for col = 0,7 do
if col ~= 3 then
local hue = col/8
local value = 1-(row*0.12)
local color = Color3.fromHSV(hue,1,value)
local adjustedCol = col
if col > 3 then
adjustedCol = col - 1
end
createButton(
gridBackground,
color,
5 + adjustedCol*(buttonSize+padding),
5 + row*(buttonSize+padding)
)
end
end
end
local grayFrame = Instance.new("Frame")
grayFrame.Size = UDim2.new(0,buttonSize,0,180)
grayFrame.Position = UDim2.new(0,baseX + 205,1,baseY + 25)
grayFrame.BackgroundTransparency = 1
grayFrame.Parent = gui
for i = 0,7 do
local v = 1-(i*0.12)
local gray = Color3.new(v,v,v)
createButton(
grayFrame,
gray,
0,
i*(buttonSize+padding)
)
end
end
local function paint(hitPart, hitPosition, surface)
local character = player.Character
if not character then return end
local tool = character:FindFirstChild("Paint")
if not tool then return end
local remote = safeChain(tool, "Script", "Event")
if not remote then return end
local args = {
hitPart,
surface,
Vector3.new(hitPosition.X, hitPosition.Y, hitPosition.Z),
"both 🤝",
selectedColor,
"plastic",
""
}
remote:FireServer(unpack(args))
end
local function setupTool(tool)
if tool.Name ~= "Paint" then return end
createGUI()
tool.Equipped:Connect(function()
gui.Enabled = true
end)
tool.Unequipped:Connect(function()
gui.Enabled = false
end)
end
local function onCharacter(character)
enableAntiPaint()
for _,v in pairs(character:GetChildren()) do
if v:IsA("Tool") then
setupTool(v)
end
end
character.ChildAdded:Connect(function(child)
if child:IsA("Tool") then
setupTool(child)
end
end)
end
if player.Character then
onCharacter(player.Character)
end
player.CharacterAdded:Connect(onCharacter)
mouse.Button1Down:Connect(function()
if not gui or not gui.Enabled then return end
local target = mouse.Target
if not target then return end
local surface = mouse.TargetSurface or Enum.NormalId.Top
local hitPos = mouse.Hit and mouse.Hit.Position
if not hitPos then return end
if target:IsA("Terrain") or target:IsDescendantOf(workspace) then
paint(target, hitPos, surface)
end
end)
end
})
end)
__x(function()
Nostalgia67:AddButton({
Name = "Polish tool",
Info = "The old way to paint blocks with material",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local backpack = safeWait(player, "Backpack", 15)
local tool = Instance.new("Tool")
tool.Name = "Polish"
tool.RequiresHandle = true
tool.CanBeDropped = false
tool.Parent = backpack
local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(1,1,1)
handle.Shape = Enum.PartType.Ball
handle.Material = Enum.Material.Metal
handle.Color = Color3.fromRGB(255, 204, 0)
handle.TopSurface = Enum.SurfaceType.Smooth
handle.BottomSurface = Enum.SurfaceType.Smooth
handle.Reflectance = 0.25
handle.Parent = tool
local screenGui = Instance.new("ScreenGui")
screenGui:SetAttribute("LegacySkin", true)
screenGui.Name = "MaterialGui"
screenGui:SetAttribute("LegacySkin", nil)
screenGui.ResetOnSpawn = false
screenGui.Parent = safeWait(player, "PlayerGui", 15)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 80)
frame.Position = UDim2.new(0.5, -150, 0.05, 0)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
frame.Parent = screenGui
local uicorner = Instance.new("UICorner")
uicorner.CornerRadius = UDim.new(0, 12)
uicorner.Parent = frame
local textButton = Instance.new("TextButton")
textButton.Size = UDim2.new(1,0,1,0)
textButton.Position = UDim2.new(0,0,0,0)
textButton.BackgroundTransparency = 1
textButton.BorderSizePixel = 0
textButton.TextColor3 = Color3.fromRGB(255,255,255)
textButton.TextScaled = true
textButton.Font = Enum.Font.PatrickHand
textButton.Parent = frame
local sections = {
"Neon",
"Wood",
"Smooth",
"Plastic",
"Brick",
"Toxic",
"Ghost",
"Concrete",
"Metal"
}
local currentIndex = 1
textButton.Text = sections[currentIndex]
textButton.MouseButton1Click:Connect(function()
currentIndex += 1
if currentIndex > #sections then
currentIndex = 1
end
textButton.Text = sections[currentIndex]
end)
frame.Visible = false
tool.Equipped:Connect(function()
frame.Visible = true
end)
tool.Unequipped:Connect(function()
frame.Visible = false
end)
local function paintBrick(brick, hitPos)
if not brick then return end
local section = string.lower(sections[currentIndex])
local color = brick.Color
local args = {
brick,
Enum.NormalId.Top,
Vector3.new(hitPos.X, hitPos.Y, hitPos.Z),
"both",
color,
section,
""
}
local paintEvent = safeWait(player, "Backpack", 15)
:WaitForChild("Paint")
:WaitForChild("Script")
:WaitForChild("Event")
paintEvent:FireServer(unpack(args))
end
mouse.Button1Down:Connect(function()
if player.Character and player.Character:FindFirstChildOfClass("Tool") == tool then
local target = mouse.Target
if target and target:IsDescendantOf(workspace:WaitForChild("Bricks")) then
local hitPos = mouse.Hit.Position
paintBrick(target, hitPos)
end
end
end)
end
})
end)
__x(function()
Nostalgia67:AddButton({
Name = "Old build and delete texture",
Info = "Old build and Delete texture of the og tco",
Callback = function()
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local function setPlastic(tool)
if tool and tool:FindFirstChild("Handle") then
if tool.Handle.Material ~= Enum.Material.Plastic then
tool.Handle.Material = Enum.Material.Plastic
end
end
end
local function checkTools()
local character = localPlayer.Character
if character then
setPlastic(character:FindFirstChild("Build"))
setPlastic(character:FindFirstChild("Delete"))
end
end
while true do
checkTools()
task.wait(0.5)
end
end
})
end)
__x(function()
ES67:AddButton({
Name = "Enlighten Stash",
Info = "Stash ur enlighten",
Callback = function()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local player = Players.LocalPlayer
local backpack = safeWait(player, "Backpack", 15)
local function sendMessage(msg)
if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
TextChatService.TextChannels.RBXGeneral:SendAsync(msg)
else
ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
:WaitForChild("SayMessageRequest"):FireServer(msg,"All")
end
end
local function getCharacter()
return player.Character or player.CharacterAdded:Wait()
end
local basePosition = Vector3.new(1470.9,38.8,526.7)
local base = Instance.new("Part")
base.Size = Vector3.new(100,1,100)
base.Anchored = true
base.Name = "Baseplate"
base.Position = basePosition
base.Transparency = 0.5
base.Color = Color3.fromRGB(60,60,60)
base.Parent = workspace
local function teleportRandomOnBase()
local char = getCharacter()
local hrp = char:WaitForChild("HumanoidRootPart")
local halfX = base.Size.X / 2
local halfZ = base.Size.Z / 2
local randomX = math.random(-halfX + 5, halfX - 5)
local randomZ = math.random(-halfZ + 5, halfZ - 5)
local pos = base.Position + Vector3.new(randomX, 5, randomZ)
hrp.CFrame = CFrame.new(pos)
end
teleportRandomOnBase()
task.wait(0.5)
local function waitForTools()
local blue
local arken
repeat
for _,v in pairs(backpack:GetChildren()) do
if v:IsA("Tool") then
if v.Name == "BlueBucket" then
blue = v
end
if v.Name == "The Arkenstone" then
arken = v
end
end
end
task.wait()
until arken
return blue, arken
end
local blueBucket, arkenstone = waitForTools()
local keepEquipped = true
task.spawn(function()
while keepEquipped do
local c = getCharacter()
if arkenstone and arkenstone.Parent ~= c then
arkenstone.Parent = c
end
task.wait()
end
end)
local char = getCharacter()
arkenstone.Parent = char
task.wait(0.5)
sendMessage(";gear me 25162389")
local humanoid = char:WaitForChild("Humanoid")
repeat
task.wait()
until char:FindFirstChildOfClass("Tool") or backpack:FindFirstChildOfClass("Tool")
task.wait(1)
humanoid:UnequipTools()
for _,v in pairs(char:GetChildren()) do
if v:IsA("Tool") then
v.Parent = backpack
end
end
if blueBucket then
blueBucket.Parent = char
end
task.wait(0.5)
sendMessage(";freeze me")
task.wait(0.4)
sendMessage(";clone me")
task.wait(0.4)
sendMessage(";r15")
task.wait(1)
keepEquipped = false
end
})
end)
__x(function()
ES67:AddButton({
Name = "TP to area",
Info = "TP to the stash area",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function getCharacter()
return player.Character or player.CharacterAdded:Wait()
end
local function tpToBase()
local base = workspace:FindFirstChild("Baseplate")
if not base then return end
local char = getCharacter()
local hrp = char:WaitForChild("HumanoidRootPart")
hrp.CFrame = CFrame.new(base.Position + Vector3.new(0,5,0))
end
tpToBase()
end
})
end)
__x(function()
UA67:AddButton({
Name = "Make a Nextbot interface",
Info = "Make a nextbot using unanchored blocks",
Callback = function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer
local jumpHeight = 70
local heightLimit = 8
local rayDistance = 15
local jumpPower = math.sqrt(2 * workspace.Gravity * jumpHeight)
local defaultJumpPower = jumpPower
local selected = {}
local outlines = {}
local connection
local selecting = false
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Name = "NextbotMaker"
gui.ResetOnSpawn = false
gui.Parent = safeWait(player, "PlayerGui", 15)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,420,0,180)
frame.Position = UDim2.new(0.5,-210,0.5,-90)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = frame
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,28)
title.BackgroundTransparency = 1
title.Text = "Nextbot Maker"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.Code
title.TextSize = 16
title.Parent = frame
local function makeButton(text,x,y,w,h)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0,w,0,h)
b.Position = UDim2.new(0,x,0,y)
b.BackgroundColor3 = Color3.fromRGB(25,25,25)
b.TextColor3 = Color3.new(1,1,1)
b.Text = text
b.Font = Enum.Font.Code
b.TextSize = 14
b.BorderSizePixel = 0
b.Parent = frame
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,6)
c.Parent = b
return b
end
local selectBtn = makeButton("Select",10,45,127,45)
local confirmBtn = makeButton("Confirm",146,45,127,45)
local cancelBtn = makeButton("Cancel",282,45,128,45)
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0,195,0,45)
speedBox.Position = UDim2.new(0,10,0,105)
speedBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.PlaceholderText = "Speed"
speedBox.Text = "30"
speedBox.ClearTextOnFocus = false
speedBox.Font = Enum.Font.Code
speedBox.TextSize = 14
speedBox.BorderSizePixel = 0
speedBox.Parent = frame
local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0,6)
speedCorner.Parent = speedBox
local jumpPowerBox = Instance.new("TextBox")
jumpPowerBox.Size = UDim2.new(0,195,0,45)
jumpPowerBox.Position = UDim2.new(0,215,0,105)
jumpPowerBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
jumpPowerBox.TextColor3 = Color3.new(1,1,1)
jumpPowerBox.PlaceholderText = "Jump Power"
jumpPowerBox.Text = tostring(math.floor(defaultJumpPower))
jumpPowerBox.ClearTextOnFocus = false
jumpPowerBox.Font = Enum.Font.Code
jumpPowerBox.TextSize = 14
jumpPowerBox.BorderSizePixel = 0
jumpPowerBox.Parent = frame
local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0,6)
jumpCorner.Parent = jumpPowerBox
local dragging = false
local dragStart
local startPos
frame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = frame.Position
end
end)
frame.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
if dragging then
local delta = input.Position - dragStart
frame.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
local mouse = player:GetMouse()
local function addOutline(part)
local box = Instance.new("SelectionBox")
box.Adornee = part
box.Color3 = Color3.fromRGB(255,140,0)
box.LineThickness = 0.08
box.Parent = workspace
outlines[part] = box
end
local function clearSelection()
for _,v in pairs(outlines) do
v:Destroy()
end
table.clear(outlines)
table.clear(selected)
end
local function errorNotify()
pcall(function()
StarterGui:SetCore("SendNotification", {
Title = "ERROR",
Text = "Only Unanchored Blocks",
Duration = 2
})
end)
end
selectBtn.MouseButton1Click:Connect(function()
selecting = true
end)
mouse.Button1Down:Connect(function()
if not selecting then
return
end
local target = mouse.Target
if target
and target:IsA("BasePart")
and target.Name == "Brick" then
if target.Anchored then
errorNotify()
return
end
if not selected[target] then
selected[target] = true
addOutline(target)
end
end
end)
local function findBestDirection(part,targetDir,rayDistance,params)
local right = Vector3.new(-targetDir.Z,0,targetDir.X)
local left = -right
local rayDirections = {
{dir = targetDir,weight = 1.0},
{dir = (targetDir + right).Unit,weight = 0.9},
{dir = (targetDir - right).Unit,weight = 0.9},
{dir = right,weight = 0.7},
{dir = left,weight = 0.7},
{dir = (targetDir * 0.3 + right).Unit,weight = 0.85},
{dir = (targetDir * 0.3 + left).Unit,weight = 0.85}
}
local bestDir = targetDir
local bestWeight = -1
local hitObstacle = false
for _,rayData in ipairs(rayDirections) do
local hit = workspace:Raycast(
part.Position,
rayData.dir * rayDistance,
params
)
if not hit then
if rayData.weight > bestWeight then
bestWeight = rayData.weight
bestDir = rayData.dir
end
else
hitObstacle = true
end
end
if hitObstacle and bestWeight < 0.5 then
bestDir = -targetDir
end
return bestDir,hitObstacle
end
local function startMovement()
if connection then
connection:Disconnect()
connection = nil
end
local controlled = {}
for part in pairs(selected) do
if part:IsA("BasePart") then
part.Anchored = false
local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(math.huge,0,math.huge)
bv.Parent = part
controlled[part] = {
BV = bv,
LastPos = part.Position,
Stuck = 0,
Side = 1,
ObstacleCounter = 0,
LastKnownGoodDir = Vector3.new(0,0,1)
}
end
end
for _,v in pairs(outlines) do
v:Destroy()
end
table.clear(outlines)
connection = RunService.Heartbeat:Connect(function(dt)
for part,data in pairs(controlled) do
if part.Parent then
local target
local closest = math.huge
for _,plr in ipairs(Players:GetPlayers()) do
local char = plr.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp then
local distance = (hrp.Position - part.Position).Magnitude
if distance < closest then
closest = distance
target = hrp
end
end
end
if target then
local dir = Vector3.new(
target.Position.X - part.Position.X,
0,
target.Position.Z - part.Position.Z
)
if dir.Magnitude > 0 then
dir = dir.Unit
end
data.LastKnownGoodDir = dir
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = {part}
local newDir,hitObstacle =
findBestDirection(
part,
dir,
rayDistance,
params
)
if hitObstacle then
data.ObstacleCounter += dt
else
data.ObstacleCounter = 0
end
dir = newDir
if (part.Position - data.LastPos).Magnitude < 0.2 then
data.Stuck += dt
else
data.Stuck = 0
end
data.LastPos = part.Position
if data.Stuck > 1 then
data.Side *= -1
dir = Vector3.new(
-dir.Z * data.Side,
0,
dir.X * data.Side
)
if data.Stuck > 2.5 then
dir = -data.LastKnownGoodDir
data.Stuck = 0
else
data.Stuck = 0
end
end
local currentSpeed = tonumber(speedBox.Text) or 30
local velocity = dir * currentSpeed
data.BV.Velocity = Vector3.new(
velocity.X,
0,
velocity.Z
)
if target.Position.Y - part.Position.Y > heightLimit then
local currentJumpPower =
tonumber(jumpPowerBox.Text)
or defaultJumpPower
part.AssemblyLinearVelocity = Vector3.new(
velocity.X,
currentJumpPower,
velocity.Z
)
end
part.CFrame = CFrame.lookAt(
part.Position,
part.Position + Vector3.new(
dir.X,
0,
dir.Z
)
)
end
end
end
end)
end
confirmBtn.MouseButton1Click:Connect(function()
selecting = false
startMovement()
end)
cancelBtn.MouseButton1Click:Connect(function()
selecting = false
if connection then
connection:Disconnect()
connection = nil
end
for part in pairs(selected) do
for _,v in ipairs(part:GetChildren()) do
if v:IsA("BodyVelocity") then
v:Destroy()
end
end
end
clearSelection()
end)
end
})
end)
__x(function()
LP67:AddButton({
Name = "Disable Delete Sound",
Info = "Disables the delete sound effect",
Callback = function()
local localplr = game.Players.LocalPlayer
local dtool = localplr.Character:FindFirstChild("Delete") or localplr.Backpack:FindFirstChild("Delete")
if dtool and dtool:FindFirstChild("Script") and dtool.Script:FindFirstChild("Event") then
for _, v in pairs(game.Players:GetPlayers()) do
if v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character.HumanoidRootPart:FindFirstChild("Brick") then
dtool.Script.Event:FireServer(v.Character.HumanoidRootPart.Brick, localplr.Character.HumanoidRootPart.Position)
end
end
end
end
})
end)
__x(function()
LP67:AddButton({
Name = "Fix B-Kit interfaces",
Info = "This fixes every interface bugged of bkit",
Callback = function()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TOOLS = {"Build","Paint","Shape","Shovel"}
local heartbeatConn
local lastUpdateTime = 0
local updateInterval = 0.1
local fixCount = 0
local function trackFix()
fixCount += 1
end
local function updateUI()
local currentTime = tick()
if currentTime - lastUpdateTime < updateInterval then
return
end
lastUpdateTime = currentTime
local character = LocalPlayer.Character or workspace:FindFirstChild(LocalPlayer.Name)
if not character then
return
end
local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
if not playerGui then
return
end
for _,toolName in ipairs(TOOLS) do
local gui = playerGui:FindFirstChild(toolName)
local equipped = character:FindFirstChild(toolName) ~= nil
if gui and gui.Enabled ~= equipped then
gui.Enabled = equipped
trackFix()
end
end
end
local function cleanup()
if heartbeatConn then
heartbeatConn:Disconnect()
heartbeatConn = nil
end
local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
if playerGui then
for _,toolName in ipairs(TOOLS) do
local gui = playerGui:FindFirstChild(toolName)
if gui then
gui.Enabled = false
end
end
end
end
if LocalPlayer.Character then
updateUI()
end
LocalPlayer.CharacterAdded:Connect(function()
task.wait(0.5)
updateUI()
end)
heartbeatConn = RunService.Heartbeat:Connect(updateUI)
LocalPlayer.AncestryChanged:Connect(function(_, parent)
if not parent then
cleanup()
end
end)
task.spawn(function()
while heartbeatConn do
task.wait(30)
end
end)
end
})
end)
__x(function()
CCOG:AddButton({
Name = "Customize brick",
Info = "Customize the brick of replicated storage",
Callback = function()
_G.StopCubeLock = false
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer
StarterGui:SetCore("SendNotification", {
Title = "How to customize?",
Text = "When u need Stop customizing the brick, press Stop custom",
Duration = 8
})
local targetPosition = Vector3.new(0, 1000, 1000)
local cube = ReplicatedStorage:WaitForChild("Cube")
cube.Parent = Workspace
cube.Anchored = true
cube.Position = targetPosition
local platform = Instance.new("Part")
platform.Name = "CubePlatform"
platform.Size = Vector3.new(30, 1, 30)
platform.Anchored = true
platform.CanCollide = true
platform.Position = targetPosition - Vector3.new(0, 4, 0)
platform.Parent = Workspace
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
hrp.CFrame = CFrame.new(platform.Position + Vector3.new(0, 5, 0))
task.spawn(function()
while not _G.StopCubeLock do
if cube.Parent ~= Workspace then
cube.Parent = Workspace
end
if cube.Position ~= targetPosition then
cube.Position = targetPosition
end
if not cube.Anchored then
cube.Anchored = true
end
if platform.Parent ~= Workspace then
platform.Parent = Workspace
end
local wantedPlatformPosition = targetPosition - Vector3.new(0, 4, 0)
if platform.Position ~= wantedPlatformPosition then
platform.Position = wantedPlatformPosition
end
task.wait()
end
end)
end
})
end)
__x(function()
CCOG:AddButton({
Name = "Stop brick customize",
Info = "Stop customizing",
Callback = function()
_G.StopCubeLock = true
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer
local cube = Workspace:FindFirstChild("Cube")
if cube then
cube.Parent = ReplicatedStorage
end
local platform = Workspace:FindFirstChild("CubePlatform")
if platform then
platform:Destroy()
end
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
hrp.CFrame = CFrame.new(0, 20, 0)
end
})
end)
__x(function()
GriefingOG:AddToggle({
Name = "Grief",
Info = "Griefs in a radius of 200 studs",
Default = false,
Callback = function(value)
if value then
local Players = game:GetService("Players")
local localplr = Players.LocalPlayer
_G.StopGriefing = false
local MaxBloquesPorCiclo = 20
local on = true
local isog = workspace:FindFirstChild("Cubes")
local cfolder = isog or workspace:FindFirstChild("Bricks")
local function gcp(p)
local c = localplr.Character
p = p:lower() == "hrp" and "HumanoidRootPart" or p
if c and c:FindFirstChild(p) then
return c:FindFirstChild(p)
end
return nil
end
local function findbtools(name)
local btools = {}
if not isog and localplr:FindFirstChild("Backpack") then
for _, v in ipairs(localplr.Backpack:GetChildren()) do
if v:IsA("Tool") and v.Name == name and v:FindFirstChild("Script") and v.Script:FindFirstChild("Event") then
table.insert(btools, {bt = v, e = v.Script.Event})
end
end
end
if localplr.Character then
for _, v2 in ipairs(localplr.Character:GetChildren()) do
if v2:IsA("Tool") and v2.Name == name then
if isog then
local bpEvents = localplr:FindFirstChild("Backpack") and localplr.Backpack:FindFirstChild("Events")
if bpEvents then
table.insert(btools, {bt = v2, e = bpEvents})
end
elseif v2:FindFirstChild("Script") and v2.Script:FindFirstChild("Event") then
table.insert(btools, {bt = v2, e = v2.Script.Event})
end
end
end
end
return btools
end
local function checktool(t)
if t.Parent ~= localplr.Character then
t.Parent = localplr.Character
end
if not isog and t.Parent ~= localplr.Backpack then
t.Parent = localplr.Backpack
end
end
local function getclosestcubes(pos)
local cubes = {}
if pos then
for _, v in ipairs(cfolder:GetDescendants()) do
if v:IsA("BasePart") then
table.insert(cubes, {v, (v.Position - pos).Magnitude})
end
end
table.sort(cubes, function(a, b)
return a[2] < b[2]
end)
end
return cubes
end
task.spawn(function()
local dti = 0
while on do
if _G.StopGriefing then
break
end
local hrp = gcp("hrp")
if hrp then
local dtools = findbtools("Delete")
if #dtools > 0 then
local gcc = getclosestcubes(hrp.Position)
local cuenta = 0
for _, v in ipairs(gcc) do
if _G.StopGriefing then
break
end
if cuenta >= MaxBloquesPorCiclo then
break
end
local parte = v[1]
if parte and parte:IsA("BasePart") and parte.Parent then
dti = dti + 1
local dt = dtools[(dti % #dtools) + 1]
if isog then
dt.e:FireServer(hrp.Position, Enum.NormalId.Top, parte, Color3.new(0, 0, 0), "Smooth")
else
checktool(dt.bt)
dt.e:FireServer(parte, hrp.Position)
end
cuenta = cuenta + 1
if cuenta % 5 == 0 then
task.wait()
end
end
end
else
task.wait(0.5)
end
end
task.wait(0.15)
end
end)
else
_G.StopGriefing = true
end
end
})
end)
__x(function()
GriefingOG:AddToggle({
Name = "Build Aura Spam",
Info = "Spams the build tool in a aura",
Default = false,
Callback = function(value)
if value then
_G.StopAuraSpam = false
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local radius = 30
task.spawn(function()
while not _G.StopAuraSpam do
local character = player.Character
if character then
local hrp = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
if hrp then
for i = 1, 10 do
if _G.StopAuraSpam then
break
end
local angle = math.rad(math.random(0, 360))
local distance = math.random() * radius
local x = math.cos(angle) * distance
local z = math.sin(angle) * distance
local pos = hrp.Position + Vector3.new(x, 0, z)
local terrainMesh = safeChain(workspace, "Trrain", "Chunk", "Mesh")
if not terrainMesh then
continue
end
local args = {
vector.create(pos.X, pos.Y, pos.Z),
Enum.NormalId.Top,
terrainMesh,
Color3.new(1, 1, 1),
"Smooth"
}
player.Backpack.Events:FireServer(unpack(args))
if i % 3 == 0 then
task.wait()
end
end
end
end
task.wait(0.1)
end
end)
else
_G.StopAuraSpam = true
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Blind",
Info = "Anti Blind UI",
Default = false,
Callback = function(value)
_G.StopAntiBlind = not value
if value then
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local function removeBlindGUI()
local playerGui = lp:WaitForChild("PlayerGui", 6)
local gui = playerGui and playerGui:FindFirstChild("BlindGUI")
if gui then
gui:Destroy()
end
end
removeBlindGUI()
lp.PlayerGui.ChildAdded:Connect(function(child)
if child.Name == "BlindGUI" and not _G.StopAntiBlind then
task.wait()
child:Destroy()
end
end)
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Bkit Breaker",
Info = "Anti Bkit Breaker",
Default = false,
Callback = function(value)
_G.StopAntiBkit = not value
local ReplicatedStorage = game:GetService("ReplicatedStorage")
if value then
task.spawn(function()
while not _G.StopAntiBkit do
if not ReplicatedStorage:FindFirstChild("Cube") then
local Cube = Instance.new("Part")
Cube.Name = "Cube"
Cube.Size = Vector3.new(3, 3, 3)
Cube.Anchored = true
Cube.Parent = ReplicatedStorage
end
task.wait()
end
end)
else
local Cube = ReplicatedStorage:FindFirstChild("Cube")
if Cube then
Cube:Destroy()
end
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Freeze",
Info = "Anti freeze",
Default = false,
Callback = function(value)
_G.StopAntiFreeze = not value
if value then
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local function monitorCharacter(character)
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
RunService.RenderStepped:Connect(function()
if _G.StopAntiFreeze or not character or not character.Parent then return end
local isFrozen = false
if humanoid.WalkSpeed <= 0 then
isFrozen = true
end
if humanoid.JumpPower <= 0 then
isFrozen = true
end
if root.Anchored then
isFrozen = true
end
if character:FindFirstChild("Freeze") or character:FindFirstChild("Ice") then
isFrozen = true
end
if isFrozen then
humanoid.Health = 0
end
end)
end
if player.Character then
monitorCharacter(player.Character)
end
player.CharacterAdded:Connect(function(character)
if not _G.StopAntiFreeze then
monitorCharacter(character)
end
end)
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Blur",
Info = "Anti blur",
Default = false,
Callback = function(value)
_G.StopAntiBlur = not value
if value then
local Lighting = game:GetService("Lighting")
local function removeBlur()
local blur = Lighting:FindFirstChildOfClass("BlurEffect")
if blur then
blur:Destroy()
end
end
removeBlur()
Lighting.ChildAdded:Connect(function(child)
if child:IsA("BlurEffect") and not _G.StopAntiBlur then
child:Destroy()
end
end)
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Colorless",
Info = "Anti Colorless",
Default = false,
Callback = function(value)
_G.StopAntiColorless = not value
if value then
local Lighting = game:GetService("Lighting")
local function fixColorCorrection()
local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")
if cc then
cc.Brightness = 0
cc.Contrast = 0
cc.Saturation = 0
cc.TintColor = Color3.new(1, 1, 1)
end
end
fixColorCorrection()
Lighting.ChildAdded:Connect(function(child)
if child:IsA("ColorCorrectionEffect") and not _G.StopAntiColorless then
task.wait()
fixColorCorrection()
end
end)
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Fog",
Info = "Anti Fog",
Default = false,
Callback = function(value)
_G.StopAntiFog = not value
if value then
local Lighting = game:GetService("Lighting")
local function fixFog()
local fog = Lighting:FindFirstChild("Fog")
if fog and fog:IsA("NumberValue") then
fog.Value = 0
end
end
fixFog()
Lighting.ChildAdded:Connect(function(child)
if child.Name == "Fog" and not _G.StopAntiFog then
task.wait()
fixFog()
end
end)
for _, v in pairs(Lighting:GetChildren()) do
if v.Name == "Fog" then
v:GetPropertyChangedSignal("Value"):Connect(function()
if not _G.StopAntiFog then
fixFog()
end
end)
end
end
end
end
})
end)
__x(function()
AntisOG:AddToggle({
Name = "Anti Toxify",
Info = "Anti Toxify",
Default = false,
Callback = function(value)
_G.StopAntiToxify = not value
if value then
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local function removeNeonObject()
local char = lp.Character
if not char then return end
local neonObj = char:FindFirstChild("Neon")
if neonObj then
neonObj:Destroy()
end
end
removeNeonObject()
lp.CharacterAdded:Connect(function(char)
if _G.StopAntiToxify then return end
task.wait(0.1)
local neonObj = char:FindFirstChild("Neon")
if neonObj then
neonObj:Destroy()
end
char.ChildAdded:Connect(function(obj)
if obj.Name == "Neon" and not _G.StopAntiToxify then
task.wait()
obj:Destroy()
end
end)
end)
end
end
})
end)
__x(function()
Extras:AddButton({
Name = "Scrxptdev",
Info = "Another script maded by a collaborator[friend] of me(is in spanish only, no english translation)",
Callback = function()
Library.SafeLoad("https://pastebin.com/raw/pi684yd4")
end
})
end)
__x(function()
Extras:AddButton({
Name = "Customize rich text interface",
Info = "Customize ur sign or spray texts using this interface",
Callback = function()
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local bypassOn = false
local italicOn = false
local underlineOn = false
local boldOn = false
local strokeOn = false
local colorDefaultOn = true
local hue, sat, val = 0, 0, 1
local selectedColor = Color3.fromHSV(hue, sat, val)
local dropdownOpen = false
local selectedFont = "Arial"
local availableFonts = {
"Arial",
"SourceSans",
"SourceSansLight",
"SourceSansSemibold",
"Bodoni",
"Garamond",
"Cartoon",
"Code",
"Highway",
"SciFi",
"Arcade",
"Fantasy",
"Antique",
"Gotham",
"GothamMedium",
"GothamBlack",
"AmaticSC",
"Bangers",
"Creepster",
"DenkOne",
"Fondamento",
"FredokaOne",
"GrenzeGotisch",
"IndieFlower",
"JosefinSans",
"Jura",
"Kalam",
"LuckiestGuy",
"Merriweather",
"Michroma",
"Nunito",
"Oswald",
"PatrickHand",
"PermanentMarker",
"Roboto",
"RobotoCondensed",
"RobotoMono",
"Sarpanch",
"SpecialElite",
"TitilliumWeb",
"Ubuntu",
"BuilderSans",
"BuilderSansMedium",
"BuilderSansExtraBold",
"Arimo"
}
local function wrapBold(text)
return "<b>" .. text .. "</b>"
end
local function wrapItalic(text)
return "<i>" .. text .. "</i>"
end
local function wrapUnderline(text)
return "<u>" .. text .. "</u>"
end
local function wrapFont(text)
local attrs = ""
if selectedFont ~= "Default" then
attrs = attrs .. " face='" .. selectedFont .. "'"
end
if not colorDefaultOn then
local r = math.floor(selectedColor.R * 255 + 0.5)
local g = math.floor(selectedColor.G * 255 + 0.5)
local b = math.floor(selectedColor.B * 255 + 0.5)
local hex = string.format("#%02X%02X%02X", r, g, b)
attrs = attrs .. " color='" .. hex .. "'"
end
if attrs ~= "" then
return "<font" .. attrs .. ">" .. text .. "</font>"
end
return text
end
local function letterTag(c, i, offset)
offset = offset or 0
local tags = {"c","t","w","y","r","g","b","m","a","d"}
local tag = tags[((i + offset) % #tags) + 1]
return "<" .. tag .. ">" .. c .. "</" .. tag .. ">"
end
local function makeTagged(text, offset)
offset = offset or 0
local out = ""
for i = 1, #text do
out ..= letterTag(text:sub(i,i), i, offset)
end
return out
end
local function applyStroke(text)
if not strokeOn then return text end
return "<stroke color='rgb(0,0,0)' thickness='1'>" .. text .. "</stroke>"
end
local function applyStyles(text)
if boldOn then text = wrapBold(text) end
if italicOn then text = wrapItalic(text) end
if underlineOn then text = wrapUnderline(text) end
text = wrapFont(text)
return text
end
local function generate(text, offset)
offset = offset or 0
if bypassOn then
text = makeTagged(text, offset)
end
text = applyStyles(text)
text = applyStroke(text)
return text
end
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.ResetOnSpawn = false
gui.Parent = safeWait(player, "PlayerGui", 15)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 600, 0, 560)
frame.Position = UDim2.new(0.5, -300, 0.5, -280)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = frame
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 80, 0, 40)
toggleBtn.Position = UDim2.new(0.5, -40, 0.5, -20)
toggleBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
toggleBtn.TextColor3 = Color3.new(1,1,1)
toggleBtn.Text = "Close"
toggleBtn.Font = Enum.Font.Code
toggleBtn.TextSize = 12
toggleBtn.BorderSizePixel = 0
toggleBtn.ZIndex = 50
toggleBtn.Parent = gui
local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0,8)
toggleCorner.Parent = toggleBtn
local toggleStroke = Instance.new("UIStroke")
toggleStroke.Thickness = 2
toggleStroke.Color = Color3.new(0,0,0)
toggleStroke.Transparency = 0.4
toggleStroke.Parent = toggleBtn
local isOpen = true
local draggingToggle = false
local dragToggleInput
local toggleStartPos
local toggleStartFrame
local moved = false
toggleBtn.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
draggingToggle = true
moved = false
toggleStartPos = input.Position
toggleStartFrame = toggleBtn.Position
end
end)
toggleBtn.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
dragToggleInput = input
end
end)
UserInputService.InputChanged:Connect(function(input)
if draggingToggle and input == dragToggleInput then
local delta = input.Position - toggleStartPos
if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
moved = true
end
toggleBtn.Position = UDim2.new(
toggleStartFrame.X.Scale,
toggleStartFrame.X.Offset + delta.X,
toggleStartFrame.Y.Scale,
toggleStartFrame.Y.Offset + delta.Y
)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
if draggingToggle then
draggingToggle = false
if not moved then
local goal
if isOpen then
goal = {Size = UDim2.new(0,600,0,30)}
toggleBtn.Text = "Open"
else
goal = {Size = UDim2.new(0,600,0,560)}
toggleBtn.Text = "Close"
end
isOpen = not isOpen
TweenService:Create(
frame,
TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
goal
):Play()
end
end
end
end)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "Rich Text Customize"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.Code
title.TextSize = 16
title.Parent = frame
local dragging, dragInput, startPos, startFrame
frame.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
startPos = i.Position
startFrame = frame.Position
end
end)
frame.InputChanged:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
dragInput = i
end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and i == dragInput then
local d = i.Position - startPos
frame.Position = UDim2.new(
startFrame.X.Scale,
startFrame.X.Offset + d.X,
startFrame.Y.Scale,
startFrame.Y.Offset + d.Y
)
end
end)
UserInputService.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
dragging = false
end
end)
local function makeBox(x,y,w,h,ph)
local t = Instance.new("TextBox")
t.Size = UDim2.new(0,w,0,h)
t.Position = UDim2.new(0,x,0,y)
t.BackgroundColor3 = Color3.fromRGB(30,30,30)
t.TextColor3 = Color3.new(1,1,1)
t.PlaceholderText = ph
t.Text = ""
t.ClearTextOnFocus = false
t.Font = Enum.Font.Code
t.TextSize = 14
t.TextWrapped = true
t.BorderSizePixel = 0
t.Parent = frame
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,6)
c.Parent = t
return t
end
local function makePreview(x,y,w,h,ph)
local t = Instance.new("TextLabel")
t.Size = UDim2.new(0,w,0,h)
t.Position = UDim2.new(0,x,0,y)
t.BackgroundColor3 = Color3.fromRGB(30,30,30)
t.TextColor3 = Color3.new(1,1,1)
t.Text = ph
t.Font = Enum.Font.Code
t.TextSize = 14
t.TextWrapped = true
t.TextScaled = false
t.BorderSizePixel = 0
t.RichText = true
t.Parent = frame
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,6)
c.Parent = t
return t
end
local function makeButton(text,x,y,w)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0,w,0,28)
b.Position = UDim2.new(0,x,0,y)
b.BackgroundColor3 = Color3.fromRGB(25,25,25)
b.TextColor3 = Color3.new(1,1,1)
b.Text = text
b.Font = Enum.Font.Code
b.TextSize = 14
b.BorderSizePixel = 0
b.Parent = frame
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,6)
c.Parent = b
return b
end
local textBox = makeBox(10, 40, 580, 80, "Text")
local dropdownBtn = makeButton("Font: " .. selectedFont, 10, 135, 140)
local dropdownMenu = Instance.new("ScrollingFrame")
dropdownMenu.Size = UDim2.new(0, 140, 0, 0)
dropdownMenu.Position = UDim2.new(0, 10, 0, 165)
dropdownMenu.BackgroundColor3 = Color3.fromRGB(30,30,30)
dropdownMenu.BorderSizePixel = 0
dropdownMenu.ClipsDescendants = true
dropdownMenu.ScrollBarThickness = 6
dropdownMenu.ZIndex = 100
dropdownMenu.Parent = frame
local dropdownCorner = Instance.new("UICorner")
dropdownCorner.CornerRadius = UDim.new(0,6)
dropdownCorner.Parent = dropdownMenu
local dropdownStroke = Instance.new("UIStroke")
dropdownStroke.Thickness = 1
dropdownStroke.Color = Color3.fromRGB(50,50,50)
dropdownStroke.Parent = dropdownMenu
local dropdownLayout = Instance.new("UIListLayout")
dropdownLayout.Padding = UDim.new(0, 0)
dropdownLayout.Parent = dropdownMenu
local fontButtons = {}
for i, fontName in ipairs(availableFonts) do
local fontBtn = Instance.new("TextButton")
fontBtn.Size = UDim2.new(1, -6, 0, 25)
fontBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)
fontBtn.TextColor3 = Color3.new(1,1,1)
fontBtn.Text = fontName
fontBtn.Font = Enum.Font.Code
fontBtn.TextSize = 12
fontBtn.BorderSizePixel = 0
fontBtn.ZIndex = 100
fontBtn.Parent = dropdownMenu
fontBtn.MouseEnter:Connect(function()
fontBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
end)
fontBtn.MouseLeave:Connect(function()
fontBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)
end)
fontBtn.MouseButton1Click:Connect(function()
selectedFont = fontName
dropdownBtn.Text = "Font: " .. selectedFont
local tweenInfo = TweenInfo.new(
0.2,
Enum.EasingStyle.Quad,
Enum.EasingDirection.Out
)
local tweenGoal = {Size = UDim2.new(0, 140, 0, 0)}
local tween = TweenService:Create(dropdownMenu, tweenInfo, tweenGoal)
tween:Play()
tween.Completed:Connect(function()
dropdownOpen = false
end)
end)
table.insert(fontButtons, fontBtn)
end
dropdownMenu.CanvasSize = UDim2.new(0, 0, 0, #availableFonts * 25)
local function toggleDropdown()
if dropdownOpen then
local tweenInfo = TweenInfo.new(
0.2,
Enum.EasingStyle.Quad,
Enum.EasingDirection.Out
)
local tweenGoal = {Size = UDim2.new(0, 140, 0, 0)}
local tween = TweenService:Create(dropdownMenu, tweenInfo, tweenGoal)
tween:Play()
tween.Completed:Connect(function()
dropdownOpen = false
end)
else
dropdownOpen = true
local tweenInfo = TweenInfo.new(
0.2,
Enum.EasingStyle.Quad,
Enum.EasingDirection.Out
)
local tweenGoal = {Size = UDim2.new(0, 140, 0, math.min(150, #availableFonts * 25))}
local tween = TweenService:Create(dropdownMenu, tweenInfo, tweenGoal)
tween:Play()
end
end
dropdownBtn.MouseButton1Click:Connect(toggleDropdown)
local bypassBtn = makeButton("RichText Bypass: OFF", 160, 135, 180)
local italicBtn = makeButton("Italic: OFF", 10, 175, 130)
local boldBtn = makeButton("Bold: OFF", 150, 175, 130)
local underlineBtn = makeButton("Underline: OFF", 300, 175, 130)
local strokeBtn = makeButton("Stroke: OFF", 450, 175, 130)
local generateBtn = makeButton("Generate", 10, 220, 130)
local rerollBtn = makeButton("Reroll", 150, 220, 130)
local copyBtn = makeButton("Copy", 300, 220, 130)
local output = makeBox(10, 260, 580, 80, "Result")
output.TextEditable = false
local preview = makePreview(10, 350, 580, 150, "Preview")
local colorPickerBtn = makeButton("Color Picker", 10, 510, 130)
local colorDefaultBtn = makeButton("Color Default: ON", 150, 510, 200)
local colorPickerFrame = Instance.new("Frame")
colorPickerFrame.Size = UDim2.new(0, 230, 0, 260)
colorPickerFrame.Position = UDim2.new(0.5, 310, 0.5, -130)
colorPickerFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
colorPickerFrame.BorderSizePixel = 0
colorPickerFrame.Visible = false
colorPickerFrame.ZIndex = 200
colorPickerFrame.Parent = gui
local cpCorner = Instance.new("UICorner")
cpCorner.CornerRadius = UDim.new(0,10)
cpCorner.Parent = colorPickerFrame
local cpStroke = Instance.new("UIStroke")
cpStroke.Thickness = 2
cpStroke.Color = Color3.new(0,0,0)
cpStroke.Transparency = 0.4
cpStroke.Parent = colorPickerFrame
local cpTitle = Instance.new("TextLabel")
cpTitle.Size = UDim2.new(1, -30, 0, 26)
cpTitle.Position = UDim2.new(0,0,0,0)
cpTitle.BackgroundTransparency = 1
cpTitle.Text = "Color Picker"
cpTitle.TextColor3 = Color3.new(1,1,1)
cpTitle.Font = Enum.Font.Code
cpTitle.TextSize = 14
cpTitle.Active = true
cpTitle.ZIndex = 201
cpTitle.Parent = colorPickerFrame
local cpCloseBtn = Instance.new("TextButton")
cpCloseBtn.Size = UDim2.new(0, 20, 0, 20)
cpCloseBtn.Position = UDim2.new(1, -26, 0, 4)
cpCloseBtn.BackgroundColor3 = Color3.fromRGB(25,25,25)
cpCloseBtn.TextColor3 = Color3.new(1,1,1)
cpCloseBtn.Text = "X"
cpCloseBtn.Font = Enum.Font.Code
cpCloseBtn.TextSize = 12
cpCloseBtn.BorderSizePixel = 0
cpCloseBtn.ZIndex = 202
cpCloseBtn.Parent = colorPickerFrame
local cpCloseCorner = Instance.new("UICorner")
cpCloseCorner.CornerRadius = UDim.new(0,4)
cpCloseCorner.Parent = cpCloseBtn
cpCloseBtn.MouseButton1Click:Connect(function()
colorPickerFrame.Visible = false
end)
local cpDragging, cpDragInput, cpStartPos, cpStartFrame
cpTitle.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
cpDragging = true
cpStartPos = i.Position
cpStartFrame = colorPickerFrame.Position
end
end)
cpTitle.InputChanged:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
cpDragInput = i
end
end)
UserInputService.InputChanged:Connect(function(i)
if cpDragging and i == cpDragInput then
local d = i.Position - cpStartPos
colorPickerFrame.Position = UDim2.new(
cpStartFrame.X.Scale,
cpStartFrame.X.Offset + d.X,
cpStartFrame.Y.Scale,
cpStartFrame.Y.Offset + d.Y
)
end
end)
UserInputService.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
cpDragging = false
end
end)
local svBox = Instance.new("Frame")
svBox.Size = UDim2.new(0, 170, 0, 150)
svBox.Position = UDim2.new(0, 15, 0, 34)
svBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
svBox.BorderSizePixel = 0
svBox.ClipsDescendants = true
svBox.ZIndex = 201
svBox.Parent = colorPickerFrame
svBox:SetAttribute("Skinned", true)
local svCorner = Instance.new("UICorner")
svCorner.CornerRadius = UDim.new(0,6)
svCorner.Parent = svBox
local whiteOverlay = Instance.new("Frame")
whiteOverlay.Size = UDim2.new(1,0,1,0)
whiteOverlay.BackgroundColor3 = Color3.new(1,1,1)
whiteOverlay.BorderSizePixel = 0
whiteOverlay.ZIndex = 201
whiteOverlay.Parent = svBox
whiteOverlay:SetAttribute("Skinned", true)
local whiteGradient = Instance.new("UIGradient")
whiteGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)
})
whiteGradient.Parent = whiteOverlay
local blackOverlay = Instance.new("Frame")
blackOverlay.Size = UDim2.new(1,0,1,0)
blackOverlay.BackgroundColor3 = Color3.new(0,0,0)
blackOverlay.BorderSizePixel = 0
blackOverlay.ZIndex = 202
blackOverlay.Parent = svBox
blackOverlay:SetAttribute("Skinned", true)
local blackGradient = Instance.new("UIGradient")
blackGradient.Rotation = 90
blackGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(1,0)
})
blackGradient.Parent = blackOverlay
local svCursor = Instance.new("Frame")
svCursor.Size = UDim2.new(0,10,0,10)
svCursor.AnchorPoint = Vector2.new(0.5,0.5)
svCursor.Position = UDim2.new(1,0,0,0)
svCursor.BackgroundColor3 = Color3.new(1,1,1)
svCursor.BorderSizePixel = 0
svCursor.ZIndex = 205
svCursor.Parent = svBox
svCursor:SetAttribute("Skinned", true)
local svCursorCorner = Instance.new("UICorner")
svCursorCorner.CornerRadius = UDim.new(1,0)
svCursorCorner.Parent = svCursor
local svCursorStroke = Instance.new("UIStroke")
svCursorStroke.Thickness = 2
svCursorStroke.Color = Color3.new(0,0,0)
svCursorStroke.Parent = svCursor
local hueStrip = Instance.new("Frame")
hueStrip.Size = UDim2.new(0, 20, 0, 150)
hueStrip.Position = UDim2.new(0, 195, 0, 34)
hueStrip.BorderSizePixel = 0
hueStrip.ZIndex = 201
hueStrip.Parent = colorPickerFrame
hueStrip:SetAttribute("Skinned", true)
local hueCorner = Instance.new("UICorner")
hueCorner.CornerRadius = UDim.new(0,6)
hueCorner.Parent = hueStrip
local hueGradient = Instance.new("UIGradient")
hueGradient.Rotation = 90
hueGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromHSV(0,1,1)),
ColorSequenceKeypoint.new(1/6, Color3.fromHSV(1/6,1,1)),
ColorSequenceKeypoint.new(2/6, Color3.fromHSV(2/6,1,1)),
ColorSequenceKeypoint.new(3/6, Color3.fromHSV(3/6,1,1)),
ColorSequenceKeypoint.new(4/6, Color3.fromHSV(4/6,1,1)),
ColorSequenceKeypoint.new(5/6, Color3.fromHSV(5/6,1,1)),
ColorSequenceKeypoint.new(1, Color3.fromHSV(1,1,1))
})
hueGradient.Parent = hueStrip
local hueCursor = Instance.new("Frame")
hueCursor.Size = UDim2.new(1, 4, 0, 4)
hueCursor.AnchorPoint = Vector2.new(0.5,0.5)
hueCursor.Position = UDim2.new(0.5,0,0,0)
hueCursor.BackgroundColor3 = Color3.new(1,1,1)
hueCursor.BorderSizePixel = 0
hueCursor.ZIndex = 205
hueCursor.Parent = hueStrip
hueCursor:SetAttribute("Skinned", true)
local hueCursorStroke = Instance.new("UIStroke")
hueCursorStroke.Thickness = 2
hueCursorStroke.Color = Color3.new(0,0,0)
hueCursorStroke.Parent = hueCursor
local previewSwatch = Instance.new("Frame")
previewSwatch.Size = UDim2.new(0, 40, 0, 40)
previewSwatch.Position = UDim2.new(0, 15, 0, 200)
previewSwatch.BackgroundColor3 = selectedColor
previewSwatch.BorderSizePixel = 0
previewSwatch.ZIndex = 201
previewSwatch.Parent = colorPickerFrame
previewSwatch:SetAttribute("Skinned", true)
local previewCorner = Instance.new("UICorner")
previewCorner.CornerRadius = UDim.new(0,6)
previewCorner.Parent = previewSwatch
local previewStroke = Instance.new("UIStroke")
previewStroke.Thickness = 1
previewStroke.Color = Color3.fromRGB(60,60,60)
previewStroke.Parent = previewSwatch
local hexLabel = Instance.new("TextLabel")
hexLabel.Size = UDim2.new(0, 150, 0, 40)
hexLabel.Position = UDim2.new(0, 65, 0, 200)
hexLabel.BackgroundTransparency = 1
hexLabel.TextColor3 = Color3.new(1,1,1)
hexLabel.Font = Enum.Font.Code
hexLabel.TextSize = 14
hexLabel.TextXAlignment = Enum.TextXAlignment.Left
hexLabel.Text = "#FFFFFF"
hexLabel.ZIndex = 201
hexLabel.Parent = colorPickerFrame
local function updateColorDisplay()
selectedColor = Color3.fromHSV(hue, sat, val)
previewSwatch.BackgroundColor3 = selectedColor
svBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
local r = math.floor(selectedColor.R * 255 + 0.5)
local g = math.floor(selectedColor.G * 255 + 0.5)
local b = math.floor(selectedColor.B * 255 + 0.5)
hexLabel.Text = string.format("#%02X%02X%02X", r, g, b)
end
svCursor.Position = UDim2.new(sat, 0, 1 - val, 0)
hueCursor.Position = UDim2.new(0.5, 0, hue, 0)
updateColorDisplay()
local svDragging = false
local hueDragging = false
local function updateSVFromInput(inputPos)
local absPos = svBox.AbsolutePosition
local absSize = svBox.AbsoluteSize
if absSize.X <= 0 or absSize.Y <= 0 then return end
local relX = math.clamp((inputPos.X - absPos.X) / absSize.X, 0, 1)
local relY = math.clamp((inputPos.Y - absPos.Y) / absSize.Y, 0, 1)
sat = relX
val = 1 - relY
svCursor.Position = UDim2.new(relX, 0, relY, 0)
updateColorDisplay()
end
local function updateHueFromInput(inputPos)
local absPos = hueStrip.AbsolutePosition
local absSize = hueStrip.AbsoluteSize
if absSize.Y <= 0 then return end
local relY = math.clamp((inputPos.Y - absPos.Y) / absSize.Y, 0, 1)
hue = relY
hueCursor.Position = UDim2.new(0.5, 0, relY, 0)
updateColorDisplay()
end
svBox.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
svDragging = true
updateSVFromInput(input.Position)
end
end)
hueStrip.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
hueDragging = true
updateHueFromInput(input.Position)
end
end)
UserInputService.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if svDragging then
updateSVFromInput(input.Position)
elseif hueDragging then
updateHueFromInput(input.Position)
end
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
svDragging = false
hueDragging = false
end
end)
colorPickerBtn.MouseButton1Click:Connect(function()
colorPickerFrame.Visible = not colorPickerFrame.Visible
end)
colorDefaultBtn.MouseButton1Click:Connect(function()
colorDefaultOn = not colorDefaultOn
colorDefaultBtn.Text = "Color Default: " .. (colorDefaultOn and "ON" or "OFF")
end)
local function updatePreview()
preview.Text = output.Text
end
local function rerollText()
local currentText = output.Text
if currentText == "" or currentText == "Result" then
return
end
local cleanText = currentText:gsub("<[^>]+>", "")
local randomOffset = math.random(0, 9)
output.Text = generate(cleanText, randomOffset)
updatePreview()
end
bypassBtn.MouseButton1Click:Connect(function()
bypassOn = not bypassOn
bypassBtn.Text = "RichText Bypass: " .. (bypassOn and "ON" or "OFF")
end)
italicBtn.MouseButton1Click:Connect(function()
italicOn = not italicOn
italicBtn.Text = "Italic: " .. (italicOn and "ON" or "OFF")
end)
boldBtn.MouseButton1Click:Connect(function()
boldOn = not boldOn
boldBtn.Text = "Bold: " .. (boldOn and "ON" or "OFF")
end)
underlineBtn.MouseButton1Click:Connect(function()
underlineOn = not underlineOn
underlineBtn.Text = "Underline: " .. (underlineOn and "ON" or "OFF")
end)
strokeBtn.MouseButton1Click:Connect(function()
strokeOn = not strokeOn
strokeBtn.Text = "Stroke: " .. (strokeOn and "ON" or "OFF")
end)
generateBtn.MouseButton1Click:Connect(function()
output.Text = generate(textBox.Text)
updatePreview()
end)
rerollBtn.MouseButton1Click:Connect(function()
rerollText()
end)
copyBtn.MouseButton1Click:Connect(function()
setclipboard(output.Text)
end)
end
})
end)
__x(function()
Extras:AddButton({
Name = "Tagify",
Info = "Bypass every text u want to spray or sign",
Callback = function()
Library.SafeLoad("https://yaso.su/tgify")
end
})
end)
__x(function()
Extras:AddButton({
Name = "Decal tool",
Info = "Spray every image u want, u need enlighten",
Callback = function()
local localplr = game.Players.LocalPlayer
local mouse = localplr:GetMouse()
local rs = game:GetService("RunService")
local tc = game.TextChatService.TextChannels
local isog = workspace:FindFirstChild("Cubes")
local cfolder = isog or workspace:FindFirstChild("Bricks")
local brickname = (isog and "Cube") or "Brick"
local adminteam = (isog and game.Teams.Admin) or game.Teams.Chosen
local tools = {}
local novel = false
local selection = nil
local currentdectool = nil
function getwc(plr1,plr2)
local ui1,ui2=tostring(plr1.UserId),tostring(plr2.UserId)
if not tc:FindFirstChild("RBXWhisper:"..ui1..""..ui2) then
local t=tick()
local a=0
repeat
if tick()>t then
t=tick()+1
a+=1
coroutine.wrap(function()
game.TextChatService.TextChannels.RBXGeneral:SendAsync("/w "..plr2.DisplayName)
end)()
end
task.wait()
until not plr1 or not plr2 or tc:FindFirstChild("RBXWhisper:"..ui1..""..ui2) or tc:FindFirstChild("RBXWhisper:"..ui2..""..ui1) or a>5
return tc:FindFirstChild("RBXWhisper:"..ui1..""..ui2) or tc:FindFirstChild("RBXWhisper:"..ui2..""..ui1)
else
return tc["RBXWhisper:"..ui1..""..ui2]
end
end
function hp()
if localplr.Character:FindFirstChild("The Arkenstone") then
return true
elseif localplr.Backpack:FindFirstChild("The Arkenstone") then
return true
end
return localplr.Team==adminteam
end
function henl()
if localplr.Character:FindFirstChild("The Arkenstone") then
return true
elseif localplr.Backpack:FindFirstChild("The Arkenstone") then
return true
end
return false
end
function eenl(unequipothers,equipenlighten)
if not equipenlighten and localplr.Team==adminteam then
return true
end
if unequipothers then
for _,v in ipairs(localplr.Character:GetChildren()) do
if v:IsA("Tool") and v.Name~="The Arkenstone" then
v.Parent=localplr.Backpack
end
end
end
if localplr.Character:FindFirstChild("The Arkenstone") then
return true,localplr.Character["The Arkenstone"]
elseif localplr.Backpack:FindFirstChild("The Arkenstone") then
localplr.Backpack["The Arkenstone"].Parent=localplr.Character
return true,localplr.Character["The Arkenstone"]
end
return false
end
function gcp(p,plr)
local c=(plr and plr.Character) or localplr.Character
p=p:lower()
if p=="hrp" then
p="HumanoidRootPart"
elseif p=="hum" then
p="Humanoid"
end
if c and c:FindFirstChild(p) then
return c[p]
end
return false
end
function teleportto(cf)
local hrp=gcp("hrp")
if hrp then
if typeof(cf)=="Vector3" then
cf=CFrame.new(cf)
end
hrp.AssemblyLinearVelocity=Vector3.zero
hrp.AssemblyAngularVelocity=Vector3.zero
hrp.CFrame=cf
end
end
function notify(text,color)
color=color or Color3.fromRGB(0,170,255)
game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(
string.format("<font color='#%s'>%s</font>",color:ToHex(),text)
)
end
function sayto(plr,text,color)
if not plr then
game.TextChatService.TextChannels.RBXGeneral:SendAsync(text)
elseif plr==localplr then
notify(text,color)
else
local wc=getwc(localplr,plr)
if wc then
wc:SendAsync(text)
end
end
end
function equiptool(toolname,unequipothers)
local rt
for _,v in ipairs(localplr.Character:GetChildren()) do
if v:IsA("Tool") then
if v.Name==toolname then
rt=v
elseif unequipothers then
v.Parent=localplr.Backpack
end
end
end
if not rt and localplr.Backpack:FindFirstChild(toolname) then
rt=localplr.Backpack[toolname]
rt.Parent=localplr.Character
end
return rt
end
function getplrpos(plr)
return (plr or localplr).Character.HumanoidRootPart.Position
end
function getplrcfr(plr)
return (plr or localplr).Character.HumanoidRootPart.CFrame
end
function isolatenumbers(str)
return str:gsub("%D+","")
end
function waitmemeify()
local c=localplr.Character or localplr.CharacterAdded:Wait()
return c:WaitForChild("Meme",10)
end
function getmemeify(returnblock)
if localplr.Character and localplr.Character:FindFirstChild("Meme") then
return returnblock and localplr.Character.Meme or isolatenumbers(localplr.Character.Meme.Front.Label.Image)
end
return false
end
function IsSelectable(part,hit)
if part and localplr.Character:FindFirstChild("HumanoidRootPart") then
return (hit-getplrpos()).Magnitude<30 and part:IsDescendantOf(cfolder)
end
return false
end
function getfixedthing(s)
local tb=s==Enum.NormalId.Top or s==Enum.NormalId.Bottom
return Vector3.new(0,tb and -1 or -0.25,tb and -0.76 or -0.01)
end
local dectool=Instance.new("Tool")
dectool.Name="Decal Tool"
local handle=Instance.new("Part")
handle.Name="Handle"
handle.Size=Vector3.one
handle.Shape=Enum.PartType.Block
handle.CanCollide=false
handle.Color=Color3.fromRGB(90,90,90)
handle.Material=Enum.Material.Slate
handle.TopSurface=Enum.SurfaceType.Studs
handle.BottomSurface=Enum.SurfaceType.Studs
handle.FrontSurface=Enum.SurfaceType.Studs
handle.BackSurface=Enum.SurfaceType.Studs
handle.LeftSurface=Enum.SurfaceType.Studs
handle.RightSurface=Enum.SurfaceType.Studs
handle.Parent=dectool
local memeifyid="11894923077"
local decalrotations={
[Enum.NormalId.Top]={math.rad(90),0,0},
[Enum.NormalId.Bottom]={math.rad(90),0,0},
[Enum.NormalId.Left]={0,math.rad(90),0},
[Enum.NormalId.Right]={0,math.rad(-90),0},
[Enum.NormalId.Back]={math.rad(180),0,math.rad(180)},
[Enum.NormalId.Front]={0,0,0}
}
local decalrotations2={
[Enum.NormalId.Top]={0,math.rad(1),0},
[Enum.NormalId.Bottom]={0,math.rad(1),0},
[Enum.NormalId.Left]={0,0,math.rad(1)},
[Enum.NormalId.Right]={0,0,math.rad(1)},
[Enum.NormalId.Back]={0,0,math.rad(1)},
[Enum.NormalId.Front]={0,0,math.rad(1)}
}
local idkwhattonamets={
[Enum.NormalId.Top]={"X","Z"},
[Enum.NormalId.Bottom]={"X","Z"},
[Enum.NormalId.Left]={"Z","Y"},
[Enum.NormalId.Right]={"Z","Y"},
[Enum.NormalId.Back]={"X","Y"},
[Enum.NormalId.Front]={"X","Y"}
}
local sui=Instance.new("ScreenGui")
sui:SetAttribute("LegacySkin", true)
sui.Parent=game.CoreGui
sui.ResetOnSpawn=false
sui.IgnoreGuiInset=true
sui.Enabled=false
local mainFrame=Instance.new("Frame")
mainFrame.Parent=sui
mainFrame.BackgroundColor3=Color3.fromRGB(8,10,15)
mainFrame.BackgroundTransparency=0.2
mainFrame.BorderColor3=Color3.fromRGB(18,18,18)
mainFrame.BorderSizePixel=2
mainFrame.Position=UDim2.new(.3,0,.2,0)
mainFrame.Size=UDim2.new(.4,0,.5,0)
mainFrame.Active=true
mainFrame.Draggable=true
local frameStroke=Instance.new("UIStroke")
frameStroke.Parent=mainFrame
frameStroke.Color=Color3.fromRGB(35,35,35)
frameStroke.Thickness=3
local corner=Instance.new("UICorner")
corner.CornerRadius=UDim.new(0,12)
corner.Parent=mainFrame
local headerLabel=Instance.new("TextLabel")
headerLabel.Parent=mainFrame
headerLabel.BackgroundColor3=Color3.fromRGB(12,15,22)
headerLabel.BackgroundTransparency=0.2
headerLabel.BorderSizePixel=0
headerLabel.Size=UDim2.new(1,0,.1,0)
headerLabel.Font=Enum.Font.FredokaOne
headerLabel.Text="DECAL TOOL"
headerLabel.TextColor3=Color3.fromRGB(190,220,255)
headerLabel.TextScaled=true
local headerStroke=Instance.new("UIStroke")
headerStroke.Parent=headerLabel
headerStroke.Color=Color3.fromRGB(35,35,35)
headerStroke.Thickness=2
local hc=Instance.new("UICorner")
hc.CornerRadius=UDim.new(0,12)
hc.Parent=headerLabel
local container=Instance.new("Frame")
container.Parent=mainFrame
container.BackgroundTransparency=1
container.Position=UDim2.new(.05,0,.15,0)
container.Size=UDim2.new(.9,0,.85,0)
local idLabel=Instance.new("TextLabel")
idLabel.Parent=container
idLabel.BackgroundTransparency=1
idLabel.Size=UDim2.new(1,0,.08,0)
idLabel.Font=Enum.Font.FredokaOne
idLabel.Text="Decal ID:"
idLabel.TextColor3=Color3.fromRGB(190,220,255)
idLabel.TextScaled=true
idLabel.TextXAlignment=Enum.TextXAlignment.Left
local setdecal=Instance.new("TextBox")
setdecal.Parent=container
setdecal.Position=UDim2.new(0,0,.1,0)
setdecal.Size=UDim2.new(1,0,.12,0)
setdecal.BackgroundColor3=Color3.fromRGB(14,18,24)
setdecal.BackgroundTransparency=0.2
setdecal.BorderSizePixel=0
setdecal.Font=Enum.Font.FredokaOne
setdecal.Text=""
setdecal.PlaceholderText="Enter ID here"
setdecal.PlaceholderColor3=Color3.fromRGB(80,90,100)
setdecal.TextColor3=Color3.fromRGB(255,255,255)
setdecal.TextScaled=true
setdecal.ClearTextOnFocus=false
local textboxStroke=Instance.new("UIStroke")
textboxStroke.Parent=setdecal
textboxStroke.Color=Color3.fromRGB(35,35,35)
textboxStroke.Thickness=2
local tcorner=Instance.new("UICorner")
tcorner.CornerRadius=UDim.new(0,8)
tcorner.Parent=setdecal
local previewLabel=Instance.new("TextLabel")
previewLabel.Parent=container
previewLabel.BackgroundTransparency=1
previewLabel.Position=UDim2.new(0,0,.25,0)
previewLabel.Size=UDim2.new(1,0,.08,0)
previewLabel.Font=Enum.Font.FredokaOne
previewLabel.Text="Preview:"
previewLabel.TextColor3=Color3.fromRGB(190,220,255)
previewLabel.TextScaled=true
previewLabel.TextXAlignment=Enum.TextXAlignment.Left
local imageindicator=Instance.new("ImageLabel")
imageindicator.Parent=container
imageindicator.Position=UDim2.new(0,0,.34,0)
imageindicator.Size=UDim2.new(1,0,.35,0)
imageindicator.BackgroundColor3=Color3.fromRGB(12,15,22)
imageindicator.BackgroundTransparency=0.2
imageindicator.BorderSizePixel=0
local imageStroke=Instance.new("UIStroke")
imageStroke.Parent=imageindicator
imageStroke.Color=Color3.fromRGB(35,35,35)
imageStroke.Thickness=2
local icorner=Instance.new("UICorner")
icorner.CornerRadius=UDim.new(0,8)
icorner.Parent=imageindicator
local rotatebutton=Instance.new("TextButton")
rotatebutton.Parent=container
rotatebutton.Position=UDim2.new(0,0,.72,0)
rotatebutton.Size=UDim2.new(1,0,.15,0)
rotatebutton.BackgroundColor3=Color3.fromRGB(20,30,45)
rotatebutton.BackgroundTransparency=0.2
rotatebutton.BorderSizePixel=0
rotatebutton.Font=Enum.Font.FredokaOne
rotatebutton.Text="ROTATE 90 DEGREES"
rotatebutton.TextColor3=Color3.new(1,1,1)
rotatebutton.TextScaled=true
local buttonStroke=Instance.new("UIStroke")
buttonStroke.Parent=rotatebutton
buttonStroke.Color=Color3.fromRGB(35,35,35)
buttonStroke.Thickness=2
local bcorner=Instance.new("UICorner")
bcorner.CornerRadius=UDim.new(0,8)
bcorner.Parent=rotatebutton
local oldcolor=rotatebutton.BackgroundColor3
rotatebutton.MouseEnter:Connect(function()
rotatebutton.BackgroundColor3=Color3.fromRGB(30,40,55)
end)
rotatebutton.MouseLeave:Connect(function()
rotatebutton.BackgroundColor3=oldcolor
end)
local ar=Instance.new("UIAspectRatioConstraint")
ar.AspectRatio=1
ar.Parent=imageindicator
local fakememe=Instance.new("Part")
fakememe.Anchored=true
fakememe.Transparency=1
fakememe.CanCollide=false
fakememe.CanTouch=false
fakememe.CanQuery=false
fakememe.Parent=workspace
local suui=Instance.new("SurfaceGui")
suui.Parent=game.CoreGui
suui.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud
suui.Adornee=fakememe
suui.Face=Enum.NormalId.Front
suui.Enabled=false
local imageindicator2=Instance.new("ImageLabel")
imageindicator2.Parent=suui
imageindicator2.BackgroundTransparency=1
imageindicator2.ImageTransparency=.3
imageindicator2.Size=UDim2.new(1,0,1,0)
function updatememeifydisplays()
local img="https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId="..memeifyid
imageindicator.Image=img
imageindicator2.Image=img
end
setdecal:GetPropertyChangedSignal("Text"):Connect(function()
memeifyid=isolatenumbers(setdecal.Text)
updatememeifydisplays()
end)
updatememeifydisplays()
local decalrotation=0
rotatebutton.MouseButton1Click:Connect(function()
decalrotation+=90
end)
function createdecaltool()
local connections={}
currentdectool=dectool:Clone()
local equipped=false
table.insert(connections,currentdectool.Equipped:Connect(function()
equipped=true
sui.Enabled=true
suui.Enabled=true
end))
table.insert(connections,currentdectool.Unequipped:Connect(function()
equipped=false
sui.Enabled=false
suui.Enabled=false
end))
table.insert(connections,currentdectool.Activated:Connect(function()
if not equipped then
return
end
if not hp() then
sayto(localplr,"You need enlighten to use Decal Tool!")
return
end
local issel=IsSelectable(mouse.Target,mouse.Hit.Position)
if issel and henl() then
local selectside=mouse.TargetSurface
selection=mouse.Target
local mid
if gcp("hum").RigType~=Enum.HumanoidRigType.R15 then
sayto(nil,";r15 me")
task.wait(3)
eenl()
end
if getmemeify() then
mid=getmemeify()
else
eenl()
sayto(nil,";memeify "..memeifyid)
mid=memeifyid
waitmemeify()
end
if mid~=memeifyid then
eenl()
sayto(nil,";memeify "..memeifyid)
waitmemeify()
end
local axes=idkwhattonamets[selectside]
local firstone,secondone=axes[1],axes[2]
if decalrotation%180==90 then
firstone,secondone=axes[2],axes[1]
end
local r1=decalrotations[selectside]
local r2=decalrotations2[selectside]
local lat=CFrame.Angles(
r1[1]+r2[1]*decalrotation,
r1[2]+r2[2]*decalrotation,
r1[3]+r2[3]*decalrotation
)
local surfacecfr=CFrame.new(
CFrame.new(
selection.Position+
Vector3.new(0,-1,0)+
(Vector3.FromNormalId(selectside)*selection.Size/2)
)*lat*getfixedthing(selectside)
)*lat
novel=true
local looping=true
pcall(function()
gcp("hum").PlatformStand=true
coroutine.wrap(function()
while looping do
teleportto(surfacecfr)
task.wait()
end
end)()
task.wait(1.5)
eenl()
sayto(nil,";width me "..tostring(selection.Size[firstone]/6))
task.wait(1.5)
sayto(nil,";height me "..tostring(selection.Size[secondone]/6))
task.wait(2.5)
if gcp("hrp").CollisionGroup~="NoClip" then
sayto(nil,";noclip me")
task.wait(3)
end
sayto(nil,";freeze me")
task.wait(1)
sayto(nil,";clone me")
task.wait(1)
sayto(nil,";unfreeze me")
gcp("hum").PlatformStand=false
task.wait(0.2)
if currentdectool and currentdectool.Parent==localplr.Character then
currentdectool.Parent=localplr.Backpack
end
end)
looping=false
novel=false
end
end))
table.insert(connections,rs.Heartbeat:Connect(function()
if equipped and mouse.Target and IsSelectable(mouse.Target,mouse.Hit.Position) and mouse.TargetSurface then
local selectside=mouse.TargetSurface
local selection=mouse.Target
local axes=idkwhattonamets[selectside]
local firstone,secondone=axes[1],axes[2]
if decalrotation%180==90 then
firstone,secondone=axes[2],axes[1]
end
fakememe.Size=Vector3.new(
selection.Size[firstone],
selection.Size[secondone],
0.001
)
local r1=decalrotations[selectside]
local r2=decalrotations2[selectside]
local lat=CFrame.Angles(
r1[1]+r2[1]*decalrotation,
r1[2]+r2[2]*decalrotation,
r1[3]+r2[3]*decalrotation
)
local surfacecfr=CFrame.new(
CFrame.new(
selection.Position+
(Vector3.FromNormalId(selectside)*selection.Size/2)
)*lat*getfixedthing(selectside)
)*lat
fakememe.CFrame=surfacecfr
suui.Adornee=fakememe
else
suui.Adornee=nil
end
end))
table.insert(connections,currentdectool.AncestryChanged:Connect(function()
if not currentdectool or not currentdectool.Parent or not currentdectool.Parent.Parent then
for _,v in ipairs(connections) do
v:Disconnect()
end
end
end))
table.insert(tools,{currentdectool})
currentdectool.Parent=localplr.Backpack
task.wait()
return currentdectool
end
createdecaltool()
end
})
end)
__x(function()
Extras:AddButton({
Name = "Command Brick interface",
Info = "Opens a interface to make a real functional button",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local playerGui = safeWait(player, "PlayerGui", 15)
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Name = "CustomGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui
local brickData = {}
local touchConnections = {}
local cooldowns = {}
local selecting = false
local selectedPart = nil
local function setOutline(part)
for _, v in ipairs(workspace:GetChildren()) do
if v:IsA("Highlight") and v.Name == "Sel" then
v:Destroy()
end
end
if not part then return end
local h = Instance.new("Highlight")
h.Name = "Sel"
h.FillTransparency = 1
h.OutlineTransparency = 0
h.OutlineColor = Color3.fromRGB(0,170,255)
h.Adornee = part
h.Parent = workspace
end
local function makeCorner(obj,r)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,r)
c.Parent = obj
end
local main = Instance.new("Frame")
main.Size = UDim2.new(0,540,0,340)
main.Position = UDim2.new(0.5,-270,0.5,-170)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
makeCorner(main,10)
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = main
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-20,0,35)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Command Button System"
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.Code
title.TextSize = 16
title.Parent = main
local container = Instance.new("Frame")
container.Size = UDim2.new(1,-20,1,-50)
container.Position = UDim2.new(0,10,0,45)
container.BackgroundTransparency = 1
container.Parent = main
local left = Instance.new("Frame")
left.Size = UDim2.new(0.42,0,1,0)
left.BackgroundColor3 = Color3.fromRGB(25,25,25)
left.BorderSizePixel = 0
left.Parent = container
makeCorner(left,6)
local leftStroke = Instance.new("UIStroke")
leftStroke.Thickness = 1
leftStroke.Color = Color3.new(0,0,0)
leftStroke.Transparency = 0.4
leftStroke.Parent = left
local right = Instance.new("Frame")
right.Size = UDim2.new(0.56,0,1,0)
right.Position = UDim2.new(0.44,0,0,0)
right.BackgroundColor3 = Color3.fromRGB(25,25,25)
right.BorderSizePixel = 0
right.Parent = container
makeCorner(right,6)
local rightStroke = Instance.new("UIStroke")
rightStroke.Thickness = 1
rightStroke.Color = Color3.new(0,0,0)
rightStroke.Transparency = 0.4
rightStroke.Parent = right
local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.9,0,0,40)
textBox.Position = UDim2.new(0.05,0,0.06,0)
textBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
textBox.BorderSizePixel = 0
textBox.TextColor3 = Color3.new(1,1,1)
textBox.PlaceholderText = ""
textBox.Text = ""
textBox.ClearTextOnFocus = false
textBox.Font = Enum.Font.Code
textBox.TextSize = 14
textBox.Parent = left
makeCorner(textBox,6)
local function button(txt,y)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0.9,0,0,38)
b.Position = UDim2.new(0.05,0,y,0)
b.BackgroundColor3 = Color3.fromRGB(25,25,25)
b.BorderSizePixel = 0
b.TextColor3 = Color3.new(1,1,1)
b.Text = txt
b.Font = Enum.Font.Code
b.TextSize = 14
b.Parent = left
makeCorner(b,6)
return b
end
local selectBtn = button("Select",0.28)
local finishBtn = button("Finish",0.42)
local cancelBtn = button("Cancel",0.56)
local addBtn = Instance.new("TextButton")
addBtn.Size = UDim2.new(0.9,0,0,38)
addBtn.Position = UDim2.new(0.05,0,0.05,0)
addBtn.BackgroundColor3 = Color3.fromRGB(25,25,25)
addBtn.BorderSizePixel = 0
addBtn.TextColor3 = Color3.new(1,1,1)
addBtn.Text = "Add"
addBtn.Font = Enum.Font.Code
addBtn.TextSize = 14
addBtn.Parent = right
makeCorner(addBtn,6)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(0.9,0,0,20)
label.Position = UDim2.new(0.05,0,0.18,0)
label.BackgroundTransparency = 1
label.Text = "Commands"
label.TextColor3 = Color3.fromRGB(200,200,200)
label.Font = Enum.Font.Code
label.TextSize = 13
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = right
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(0.9,0,0.75,0)
scroll.Position = UDim2.new(0.05,0,0.23,0)
scroll.BackgroundColor3 = Color3.fromRGB(30,30,30)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0,0,5,0)
scroll.Parent = right
makeCorner(scroll,6)
local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0,6)
list.Parent = scroll
local function clearScroll()
for _,v in ipairs(scroll:GetChildren()) do
if v:IsA("Frame") then
v:Destroy()
end
end
end
local function load(part)
clearScroll()
local cmds = brickData[part]
if not cmds then return end
for i,cmd in ipairs(cmds) do
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1,-8,0,34)
holder.BackgroundColor3 = Color3.fromRGB(25,25,25)
holder.BorderSizePixel = 0
holder.Parent = scroll
makeCorner(holder,6)
local t = Instance.new("TextLabel")
t.Size = UDim2.new(1,-40,1,0)
t.Position = UDim2.new(0,8,0,0)
t.BackgroundTransparency = 1
t.Text = cmd
t.TextColor3 = Color3.new(1,1,1)
t.Font = Enum.Font.Code
t.TextSize = 13
t.TextXAlignment = Enum.TextXAlignment.Left
t.Parent = holder
local del = Instance.new("TextButton")
del.Size = UDim2.new(0,26,0,26)
del.Position = UDim2.new(1,-30,0.5,-13)
del.BackgroundColor3 = Color3.fromRGB(60,60,60)
del.Text = "X"
del.TextColor3 = Color3.new(1,1,1)
del.Font = Enum.Font.Code
del.TextSize = 13
del.BorderSizePixel = 0
del.Parent = holder
makeCorner(del,6)
del.MouseButton1Click:Connect(function()
local current = brickData[part]
if current and current[i] then
table.remove(current,i)
end
load(part)
end)
end
end
local function sendCommands(part,playerName)
if cooldowns[part] then return end
cooldowns[part] = true
local cmds = brickData[part]
playerName = playerName:gsub("_",".")
if cmds then
for _,c in ipairs(cmds) do
pcall(function()
TextChatService.TextChannels.RBXGeneral:SendAsync(";"..c.." "..playerName)
end)
end
end
task.delay(10,function()
cooldowns[part] = nil
end)
end
local function attach(part)
if touchConnections[part] then return end
touchConnections[part] = part.Touched:Connect(function(hit)
local plr = Players:GetPlayerFromCharacter(hit.Parent)
if plr then
sendCommands(part,plr.Name)
end
end)
end
selectBtn.MouseButton1Click:Connect(function()
selecting = true
mouse.Button1Down:Connect(function()
if not selecting then return end
if mouse.Target and (mouse.Target.Name == "Brick" or mouse.Target.Name == "Cube") then
selectedPart = mouse.Target
setOutline(selectedPart)
load(selectedPart)
end
end)
end)
finishBtn.MouseButton1Click:Connect(function()
selecting = false
setOutline(nil)
if selectedPart then
attach(selectedPart)
end
end)
cancelBtn.MouseButton1Click:Connect(function()
selecting = false
selectedPart = nil
setOutline(nil)
clearScroll()
end)
addBtn.MouseButton1Click:Connect(function()
if not selectedPart then return end
if selectedPart.Name ~= "Brick" and selectedPart.Name ~= "Cube" then
return
end
if textBox.Text == "" then return end
brickData[selectedPart] = brickData[selectedPart] or {}
table.insert(brickData[selectedPart],textBox.Text)
load(selectedPart)
attach(selectedPart)
textBox.Text = ""
end)
end
})
end)
__x(function()
Extras:AddButton({
Name = "Unanchor tool control",
Info = "Control unanchored blocks with a tool",
Callback = function()
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local Tool = Instance.new("Tool")
Tool.Name = "Unanchor Control Tool"
Tool.RequiresHandle = true
Tool.Parent = player.Backpack
local Handle = Instance.new("Part")
Handle.Name = "Handle"
Handle.Size = Vector3.new(0.9,0.9,0.9)
Handle.Color = Color3.fromRGB(255,255,0)
Handle.Material = Enum.Material.Plastic
Handle.TopSurface = Enum.SurfaceType.Studs
Handle.BottomSurface = Enum.SurfaceType.Inlet
Handle.Parent = Tool
local equipped = false
local editMode = false
local selectedKeyframe = nil
local handles = nil
local keyframes = {}
local playing = false
local animationThread = nil
local speedMultiplier = 1
local separatedBricks = false
local freeBlockMovement = false
local followsPlayer = true
local animTrack = nil
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Name = "UnanchorGui"
gui.ResetOnSpawn = false
if not pcall(function()
gui.Parent = game:GetService("CoreGui")
end) then
pcall(function()
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 10)
end)
end
local function playCharAnim(on)
local char = player.Character
if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid")
if not hum then return end
if animTrack then
animTrack:Stop()
animTrack:Destroy()
animTrack = nil
end
if on then
local anim = Instance.new("Animation")
anim.AnimationId = "rbxassetid://17755760862"
animTrack = hum:LoadAnimation(anim)
animTrack:Play()
end
end
local sliderActive = false
local function makeDraggable(frame)
local dragging = false
local dragStart
local startPos
frame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if sliderActive then return end
dragging = true
dragStart = input.Position
startPos = frame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)
UIS.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and not sliderActive then
local delta = input.Position - dragStart
frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end)
end
local function createGui(name,pos)
local frame = Instance.new("Frame")
frame.Name = name
frame.Size = UDim2.new(0,210,0,256)
frame.Position = pos
frame.BackgroundColor3 = Color3.fromRGB(28,28,31)
frame.BackgroundTransparency = 0.05
frame.BorderSizePixel = 0
frame.Visible = false
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(30,30,33)
stroke.Thickness = 2
stroke.Parent = frame
makeDraggable(frame)
return frame
end
local function createButton(text,pos,parent)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0,180,0,34)
b.Position = pos
b.BackgroundColor3 = Color3.fromRGB(50,50,54)
b.BackgroundTransparency = 0.1
b.Text = text
b.TextScaled = true
b.TextColor3 = Color3.fromRGB(242,236,226)
b.Font = Enum.Font.Garamond
b.Parent = parent
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = b
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(30,30,33)
stroke.Thickness = 2
stroke.Parent = b
return b
end
local function hashObj(obj)
local s = tostring(obj:GetDebugId())
local h = 0
for i = 1, #s do
h = (h * 31 + string.byte(s, i)) % 100000
end
return h
end
local g1 = createGui("Gui1",UDim2.new(0.5,-90,0.5,-125))
local editButton = createButton("Edit",UDim2.new(0.5,-90,0,12),g1)
local sliderFrame = Instance.new("Frame")
sliderFrame.Size = UDim2.new(0,180,0,18)
sliderFrame.Position = UDim2.new(0.5,-90,0,56)
sliderFrame.BackgroundColor3 = Color3.fromRGB(58,58,62)
sliderFrame.BackgroundTransparency = 0
sliderFrame.BorderSizePixel = 0
sliderFrame.Parent = g1
local sliderCorner = Instance.new("UICorner")
sliderCorner.CornerRadius = UDim.new(0,8)
sliderCorner.Parent = sliderFrame
local sliderKnob = Instance.new("Frame")
sliderKnob.Size = UDim2.new(0,18,0,18)
sliderKnob.Position = UDim2.new(0.0526,-9,0,0)
sliderKnob.BackgroundColor3 = Color3.fromRGB(242,236,226)
sliderKnob.BorderSizePixel = 0
sliderKnob.Parent = sliderFrame
local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1,0)
knobCorner.Parent = sliderKnob
local toggleButton = createButton("Separated Bricks: OFF",UDim2.new(0.5,-90,0,88),g1)
local freeBlockButton = createButton("Free Block Movement: OFF",UDim2.new(0.5,-90,0,126),g1)
local addButton = createButton("Add keyframe",UDim2.new(0.5,-90,0,12),g1)
addButton.Visible = false
local deleteButton = createButton("Delete keyframe",UDim2.new(0.5,-90,0,52),g1)
deleteButton.Visible = false
local exitButton = createButton("Exit Edit Mode",UDim2.new(0.5,-90,0,92),g1)
exitButton.Visible = false
local followsButton = createButton("Follows Player: ON",UDim2.new(0.5,-90,0,202),g1)
local playButton = createButton("Play Unanchor Animation",UDim2.new(0.5,-90,0,164),g1)
followsButton.MouseButton1Click:Connect(function()
followsPlayer = not followsPlayer
followsButton.Text = "Follows Player: " .. (followsPlayer and "ON" or "OFF")
end)
local function setSliderFromX(x)
local alpha = math.clamp((x - sliderFrame.AbsolutePosition.X) / sliderFrame.AbsoluteSize.X, 0, 1)
sliderKnob.Position = UDim2.new(alpha, -9, 0, 0)
speedMultiplier = 0.5 + alpha * 9.5
end
sliderFrame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
sliderActive = true
UIS.ModalEnabled = true
setSliderFromX(input.Position.X)
end
end)
sliderFrame.InputEnded:Connect(function()
sliderActive = false
UIS.ModalEnabled = false
end)
UIS.InputChanged:Connect(function(input)
if sliderActive and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
setSliderFromX(input.Position.X)
end
end)
toggleButton.MouseButton1Click:Connect(function()
separatedBricks = not separatedBricks
toggleButton.Text = "Separated Bricks: " .. (separatedBricks and "ON" or "OFF")
end)
freeBlockButton.MouseButton1Click:Connect(function()
freeBlockMovement = not freeBlockMovement
freeBlockButton.Text = "Free Block Movement: " .. (freeBlockMovement and "ON" or "OFF")
end)
local function clearSelection()
for _,v in pairs(keyframes) do
local box = v:FindFirstChild("SelectionBox")
if box then box:Destroy() end
end
if handles then handles:Destroy() handles = nil end
end
local function refreshKeyframes()
for _,v in pairs(keyframes) do
v.LocalTransparencyModifier = (equipped and editMode) and 0.5 or 1
end
end
local function selectKeyframe(part)
if not equipped or not editMode then return end
selectedKeyframe = part
clearSelection()
local outline = Instance.new("SelectionBox")
outline.Adornee = part
outline.LineThickness = 0.05
outline.Color3 = Color3.fromRGB(0,255,0)
outline.Parent = part
handles = Instance.new("Handles")
handles.Style = Enum.HandlesStyle.Movement
handles.Color3 = Color3.fromRGB(0,255,0)
handles.Adornee = part
if not pcall(function()
handles.Parent = game:GetService("CoreGui")
end) then
pcall(function()
handles.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 10)
end)
end
handles.MouseDrag:Connect(function(face,distance)
UIS.ModalEnabled = true
local offset = part:GetAttribute("Offset") or Vector3.zero
local step = distance * 0.1
local target = offset
if face == Enum.NormalId.Right then target += Vector3.new(step,0,0)
elseif face == Enum.NormalId.Left then target -= Vector3.new(step,0,0)
elseif face == Enum.NormalId.Top then target += Vector3.new(0,step,0)
elseif face == Enum.NormalId.Bottom then target -= Vector3.new(0,step,0)
elseif face == Enum.NormalId.Front then target -= Vector3.new(0,0,step)
elseif face == Enum.NormalId.Back then target += Vector3.new(0,0,step)
end
local start = offset
local t0 = tick()
while tick()-t0 < 0.07 do
local a = (tick()-t0)/0.07
part:SetAttribute("Offset", start:Lerp(target,a))
RunService.Heartbeat:Wait()
end
UIS.ModalEnabled = false
end)
end
editButton.MouseButton1Click:Connect(function()
editMode = true
editButton.Visible = false
addButton.Visible = true
deleteButton.Visible = true
exitButton.Visible = true
toggleButton.Visible = false
sliderFrame.Visible = false
freeBlockButton.Visible = false
refreshKeyframes()
end)
exitButton.MouseButton1Click:Connect(function()
editMode = false
editButton.Visible = true
addButton.Visible = false
deleteButton.Visible = false
exitButton.Visible = false
toggleButton.Visible = true
sliderFrame.Visible = true
freeBlockButton.Visible = true
clearSelection()
refreshKeyframes()
end)
addButton.MouseButton1Click:Connect(function()
local c = player.Character
if not c then return end
local r = c:FindFirstChild("HumanoidRootPart")
if not r then return end
local p = Instance.new("Part")
p.Name = "Keyframe"
p.Size = Vector3.new(4,4,4)
p.Color = Color3.fromRGB(255,0,0)
p.Anchored = true
p.CanCollide = false
p.Parent = workspace
p:SetAttribute("Offset",Vector3.new(0,0,-8))
table.insert(keyframes,p)
selectKeyframe(p)
refreshKeyframes()
end)
deleteButton.MouseButton1Click:Connect(function()
if selectedKeyframe then
for i,v in pairs(keyframes) do
if v == selectedKeyframe then table.remove(keyframes,i) end
end
selectedKeyframe:Destroy()
selectedKeyframe = nil
clearSelection()
end
end)
playButton.MouseButton1Click:Connect(function()
playing = not playing
playButton.Text = playing and "Stop Animation" or "Play Unanchor Animation"
playCharAnim(playing)
if animationThread then task.cancel(animationThread) end
if not playing then return end
animationThread = task.spawn(function()
local frameIndex = 1
while playing do
if #keyframes == 0 then return end
local moving = {}
for _,obj in pairs(workspace:GetDescendants()) do
if obj:IsA("Part") and obj.Name == "Brick" and not obj.Anchored and not obj:IsDescendantOf(player.Character) then
local targetKF
if freeBlockMovement then
targetKF = math.random(1,#keyframes)
elseif separatedBricks then
local h = hashObj(obj)
targetKF = (h % #keyframes) + 1
else
targetKF = frameIndex
end
obj.CanCollide = false
table.insert(moving,{
part = obj,
start = obj.Position,
kf = targetKF
})
end
end
local duration = 1.2 / speedMultiplier
local startTime = tick()
while tick()-startTime < duration and playing do
local alpha = math.clamp((tick()-startTime)/duration,0,1)
alpha = alpha*alpha*(3-2*alpha)
for _,d in pairs(moving) do
local obj = d.part
local kf = keyframes[d.kf]
if obj and obj.Parent and kf then
if followsPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
local hrp = player.Character.HumanoidRootPart
local offset = kf:GetAttribute("Offset") or Vector3.zero
kf.Position = hrp.Position + offset
end
local targetPos = d.start:Lerp(kf.Position,alpha)
obj.AssemblyLinearVelocity = (targetPos-obj.Position)*8*speedMultiplier
end
end
RunService.Heartbeat:Wait()
end
frameIndex += 1
if frameIndex > #keyframes then
frameIndex = 1
end
task.wait(0.05)
end
end)
end)
mouse.Button1Down:Connect(function()
if not equipped or not editMode then return end
local t = mouse.Target
if t and t.Name=="Keyframe" then selectKeyframe(t) end
end)
UIS.TouchTap:Connect(function()
if not equipped or not editMode then return end
local t = mouse.Target
if t and t.Name=="Keyframe" then selectKeyframe(t) end
end)
RunService.RenderStepped:Connect(function()
local c = player.Character
if not c then return end
local r = c:FindFirstChild("HumanoidRootPart")
if not r then return end
for _,v in pairs(keyframes) do
if v and v.Parent then
if followsPlayer then
v.Position = r.Position + (v:GetAttribute("Offset") or Vector3.zero)
end
end
end
end)
Tool.Equipped:Connect(function()
equipped = true
g1.Visible = true
refreshKeyframes()
end)
Tool.Unequipped:Connect(function()
equipped = false
editMode = false
g1.Visible = false
editButton.Visible = true
addButton.Visible = false
deleteButton.Visible = false
exitButton.Visible = false
clearSelection()
refreshKeyframes()
end)
end
})
end)
__x(function()
Extras:AddButton({
Name = "Legacy service 2",
Info = "A complement for Legacy Service[this will get deleted soon, all his content will be stay in Legacy Service",
Callback = function()
Library.SafeLoad("https://raw.githubusercontent.com/system7372772-art/FUMAZDEVHUB/refs/heads/main/LEGACY%202")
end
})
end)
__x(function()
CM67:AddButton({
Name = "Crash Machine with bkit",
Info = "Crash machine using bkit",
Callback = function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
_G.Bkit_Stop = false
_G.Bkit_SelectedBrick = nil
_G.Bkit_Confirmed = false
local lastPosition = nil
local function notify(title, desc)
local n = Instance.new("ScreenGui")
n:SetAttribute("LegacySkin", true)
n.ResetOnSpawn = false
n.Parent = safeWait(player, "PlayerGui", 15)
local f = Instance.new("Frame")
f.Size = UDim2.new(0,280,0,90)
f.Position = UDim2.new(0.5,-140,0.18,0)
f.BackgroundColor3 = Color3.fromRGB(20,20,20)
f.BorderSizePixel = 0
f.Parent = n
local fc = Instance.new("UICorner")
fc.CornerRadius = UDim.new(0,6)
fc.Parent = f
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = f
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1,0,0,28)
topBar.BackgroundColor3 = Color3.fromRGB(25,25,25)
topBar.BorderSizePixel = 0
topBar.Parent = f
local tc = Instance.new("UICorner")
tc.CornerRadius = UDim.new(0,6)
tc.Parent = topBar
local t = Instance.new("TextLabel")
t.Size = UDim2.new(1,-20,1,0)
t.Position = UDim2.new(0,10,0,0)
t.BackgroundTransparency = 1
t.Text = title
t.TextColor3 = Color3.new(1,1,1)
t.Font = Enum.Font.Code
t.TextSize = 14
t.TextXAlignment = Enum.TextXAlignment.Left
t.Parent = topBar
local d = Instance.new("TextLabel")
d.Size = UDim2.new(1,-20,1,-28)
d.Position = UDim2.new(0,10,0,28)
d.BackgroundTransparency = 1
d.Text = desc
d.TextColor3 = Color3.fromRGB(180,180,180)
d.Font = Enum.Font.Code
d.TextSize = 13
d.TextXAlignment = Enum.TextXAlignment.Left
d.TextWrapped = true
d.Parent = f
task.delay(2.5,function()
n:Destroy()
end)
end
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Parent = safeWait(player, "PlayerGui", 15)
gui.ResetOnSpawn = false
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,260,0,170)
frame.Position = UDim2.new(0.5,-130,0.7,0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Parent = gui
local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0,10)
frameCorner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.new(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = frame
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,30)
header.BackgroundColor3 = Color3.fromRGB(25,25,25)
header.BorderSizePixel = 0
header.Parent = frame
local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0,6)
headerCorner.Parent = header
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-20,1,0)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Bkit Method"
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.Code
title.TextSize = 15
title.Parent = header
local dragging = false
local dragInput
local dragStart
local startPos
header.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = frame.Position
end
end)
header.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
UserInputService.InputChanged:Connect(function(input)
if dragging and input == dragInput then
local delta = input.Position - dragStart
frame.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
local body = Instance.new("Frame")
body.Size = UDim2.new(1,0,1,-30)
body.Position = UDim2.new(0,0,0,30)
body.BackgroundTransparency = 1
body.Parent = frame
local function button(text,y)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1,-24,0,34)
b.Position = UDim2.new(0,12,0,y)
b.BackgroundColor3 = Color3.fromRGB(25,25,25)
b.BorderSizePixel = 0
b.Text = text
b.TextColor3 = Color3.new(1,1,1)
b.Font = Enum.Font.Code
b.TextSize = 14
b.Parent = body
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0,6)
c.Parent = b
local s = Instance.new("UIStroke")
s.Thickness = 1
s.Color = Color3.new(0,0,0)
s.Transparency = 0.4
s.Parent = b
return b
end
local selectBtn = button("Select",8)
local confirmBtn = button("Confirm",48)
local cancelBtn = button("Cancel",88)
local outline = Instance.new("SelectionBox")
outline.Color3 = Color3.fromRGB(0,255,0)
outline.LineThickness = 0.06
outline.Parent = workspace
local selecting = false
selectBtn.MouseButton1Click:Connect(function()
selecting = true
end)
cancelBtn.MouseButton1Click:Connect(function()
selecting = false
_G.Bkit_SelectedBrick = nil
_G.Bkit_Confirmed = false
lastPosition = nil
outline.Adornee = nil
end)
confirmBtn.MouseButton1Click:Connect(function()
if _G.Bkit_SelectedBrick then
_G.Bkit_Confirmed = true
selecting = false
end
end)
local function notifyError()
notify("Error!","Only Unanchored Blocks can be used")
end
mouse.Button1Down:Connect(function()
if not selecting then return end
local target = mouse.Target
if target and target:IsA("BasePart") and target.Name == "Brick" then
if target.Anchored then
notifyError()
return
end
_G.Bkit_SelectedBrick = target
lastPosition = target.Position
outline.Adornee = target
end
end)
local function getEvent()
local character = player.Character or player.CharacterAdded:Wait()
local build = character:WaitForChild("Build")
local scriptFolder = build:WaitForChild("Script")
return scriptFolder:WaitForChild("Event")
end
local buildEvent = getEvent()
player.CharacterAdded:Connect(function()
buildEvent = getEvent()
end)
local function getClosestBrick(pos)
local folder = workspace:FindFirstChild("Bricks")
if not folder then return nil end
local closest
local dist = math.huge
for _,playerFolder in ipairs(folder:GetChildren()) do
for _,brick in ipairs(playerFolder:GetChildren()) do
if brick:IsA("BasePart")
and brick.Name == "Brick"
and not brick.Anchored then
local d = (brick.Position - pos).Magnitude
if d < dist then
dist = d
closest = brick
end
end
end
end
return closest
end
RunService.Heartbeat:Connect(function()
if _G.Bkit_Stop then return end
if not _G.Bkit_Confirmed then return end
local char = player.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not (hrp and buildEvent) then return end
local target = _G.Bkit_SelectedBrick
if target and target.Parent then
target.CFrame = hrp.CFrame * CFrame.new(0,5,0)
end
if not (target and target.Parent) then
if lastPosition then
target = getClosestBrick(lastPosition)
_G.Bkit_SelectedBrick = target
outline.Adornee = target
end
end
if target and target.Parent then
lastPosition = target.Position
buildEvent:FireServer(
target,
Enum.NormalId.Bottom,
hrp.Position,
"normal"
)
end
end)
end
})
end)
local WidthBox
__x(function()
WidthBox = Canvas:AddTextbox({
Default = "50",
Placeholder = "Width...",
Info = "Canvas width"
})
end)
local HeightBox
__x(function()
HeightBox = Canvas:AddTextbox({
Default = "50",
Placeholder = "Height...",
Info = "Canvas height"
})
end)
local ChunksToggle
__x(function()
ChunksToggle = Canvas:AddToggle({
Name = "Chunks",
Info = "Build the canvas in square chunks that adapt to the width and height",
Default = false
})
end)
local FastToggle
__x(function()
FastToggle = Canvas:AddToggle({
Name = "Fast Mode",
Info = "Always looks for the fastest route: stands in the middle of reach sized tiles and places every brick of the tile from one spot, shrinking the tiles on its own if bricks are missing. Works with or without Chunks",
Default = false
})
end)
__x(function()
local CanvasBuildMethodStatus = Canvas:AddLabel("Canvas build method: Normal")
Canvas:AddButton({
Name = "Canvas Build Method",
Info = "Normal teleports to every single brick while building. Aura stands in the middle of a reach sized area and builds everything there from one spot (same as turning Fast Mode on)",
Callback = function()
local goingAura = not FastToggle:Get()
FastToggle:Set(goingAura)
CanvasBuildMethodStatus:Set("Canvas build method: " .. (goingAura and "Aura (stand and build nearby)" or "Normal"))
end
})
end)
local DetailToggle
__x(function()
DetailToggle = Canvas:AddToggle({
Name = "Detail Bricks",
Info = "On: detail bricks (1 stud, finest canvas). Off: normal bricks (4 studs, bigger pixels)",
Default = true
})
end)
local CP
__x(function()
CP = {
bricks = {},
painted = {},
count = 0,
pixels = nil,
jw = 0,
jh = 0,
jsonText = nil,
W = 0,
H = 0,
axis = "Z",
mirror = false,
conn = nil,
painting = false
}
end)
__x(function()
_G.CanvasPaint = CP
end)
local PixelJson
__x(function()
PixelJson = Canvas:AddTextbox({
Placeholder = "JSON here",
Info = "Paste the JSON code from the pixel art website here",
Callback = function()
if CP.settingOverride then
CP.settingOverride = false
else
CP.overrideText = nil
end
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Clear Json",
Info = "Clears the JSON textbox",
Callback = function()
CP.overrideText = nil
PixelJson:Set("")
end
})
end)
local PaintStatus
__x(function()
PaintStatus = Canvas:AddLabel("Paint: no saved canvas")
end)
__x(function()
local function sameCol(a, b)
return math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B) < 0.02
end
local function fixCanvas()
local lp = game:GetService("Players").LocalPlayer
if not (CP.bricks and CP.center and CP.rotation) then
PaintStatus:Set("Fix Canvas: build a canvas first")
return
end
if CP.painting then
PaintStatus:Set("Fix Canvas: stop painting first")
return
end
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not (hrp and hum) then
PaintStatus:Set("Fix Canvas: no character")
return
end
local useTool = CP.method ~= "bucket"
local toolName = useTool and "Paint" or "PaintBucket"
local tool = char:FindFirstChild(toolName) or (lp.Backpack and lp.Backpack:FindFirstChild(toolName))
if not tool then
PaintStatus:Set("Fix Canvas: put the " .. toolName .. " tool in your backpack")
return
end
if tool.Parent ~= char then
hum:EquipTool(tool)
task.wait(0.4)
end
local remote
if useTool then
local sc = tool:WaitForChild("Script", 5)
remote = sc and sc:WaitForChild("Event", 5)
else
local rem = tool:WaitForChild("Remotes", 5)
remote = rem and rem:WaitForChild("ServerControls", 5)
end
if not remote then
PaintStatus:Set("Fix Canvas: could not reach the paint remote")
return
end
local GRAY = Color3.fromRGB(163, 162, 165)
local list = {}
for key, v in pairs(CP.bricks) do
local obj = (type(v) == "table" and v.obj) or v
local gx, gy = tostring(key):match("^(%-?%d+):(%-?%d+)$")
if obj and obj:IsA("BasePart") and gx then
local want = CPColorAt(tonumber(gx), tonumber(gy)) or GRAY
if not sameCol(obj.Color, want) then
list[#list + 1] = { brick = obj, color = want, k = key }
end
end
end
PaintStatus:Set("Fix Canvas: restoring " .. #list .. " colors")
if #list > 0 then
if useTool then
CP.painting = true
CP.paintFar(hrp, remote, list, "Fix Canvas")
CP.painting = false
else
for _, item in ipairs(list) do
pcall(function()
remote:InvokeServer("PaintPart", { Part = item.brick, Color = item.color, Position = hrp.Position, CFrame = hrp.CFrame })
end)
task.wait(0.03)
end
end
end
local mats = 0
for _, v in pairs(CP.bricks) do
local obj = (type(v) == "table" and v.obj) or v
if obj and obj:IsA("BasePart") and obj.Material ~= Enum.Material.Plastic then
pcall(function()
remote:FireServer(obj, Enum.NormalId.Top, obj.Position, "material", nil, "plastic", "")
end)
mats += 1
PaintStatus:Set("Fix Canvas: restoring material " .. mats)
task.wait(0.03)
end
end
PaintStatus:Set("Fix Canvas: done, " .. #list .. " colors and " .. mats .. " materials restored")
end
Canvas:AddButton({
Name = "FIX CANVAS",
Info = "Puts back the original color of every canvas brick (its pixel, or gray outside the image) and its plastic material",
Callback = function()
local ok, err = pcall(fixCanvas)
if not ok then
PaintStatus:Set("Fix Canvas error: " .. tostring(err))
end
end,
})
end)
__x(function()
Canvas:AddButton({
Name = "From Paste",
Info = "Uses the newest JSON copied to your clipboard directly, skipping the textbox so long JSON never gets cut off",
Callback = function()
if not getclipboard then
PaintStatus:Set("This executor has no getclipboard, paste manually")
return
end
local ok, clip = pcall(getclipboard)
if not ok or type(clip) ~= "string" then
PaintStatus:Set("Could not read the clipboard")
return
end
clip = clip:gsub("^%s+", ""):gsub("%s+$", "")
if clip == "" then
PaintStatus:Set("Clipboard is empty")
return
end
CP.overrideText = clip
CP.settingOverride = true
PixelJson:Set("[Clipboard JSON loaded - " .. #clip .. " characters]")
PaintStatus:Set("Loaded " .. #clip .. " characters from the clipboard")
end
})
end)
__x(function()
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local ChessGroup = NS:AddGroup({
Name = "Chess (Canvas)",
Info = "Play chess on an 8x8 Canvas using your body and chat commands",
Side = "Right",
})
local Chess = {
active = false,
board = {},
turn = "w",
white = nil,
black = nil,
selected = nil,
cellToBrick = {},
vsBot = false,
moved = {},
enPassant = nil,
}
_G.LegacyChess = Chess
local LIGHT = Color3.fromRGB(235, 210, 160)
local DARK = Color3.fromRGB(120, 80, 50)
local HILITE = Color3.fromRGB(80, 200, 120)
local WHITE_PIECE = Color3.fromRGB(255, 255, 255)
local BLACK_PIECE = Color3.fromRGB(0, 0, 0)
local PIECE_COLORS = setmetatable({}, {
__index = function(_, key)
return key:sub(1, 1) == "w" and WHITE_PIECE or BLACK_PIECE
end,
})
local function resetBoard()
local back = { "r", "n", "b", "q", "k", "b", "n", "r" }
Chess.board = {}
for row = 1, 8 do
Chess.board[row] = {}
end
for col = 1, 8 do
Chess.board[1][col] = "b" .. back[col]
Chess.board[2][col] = "bp"
Chess.board[7][col] = "wp"
Chess.board[8][col] = "w" .. back[col]
end
Chess.turn = "w"
Chess.selected = nil
Chess.moved = { wk = false, wra = false, wrh = false, bk = false, bra = false, brh = false }
Chess.pendingPromotion = nil
Chess.enPassant = nil
end
resetBoard()
local function cellColor(col, row)
local piece = Chess.board[row][col]
if piece then
return PIECE_COLORS[piece]
end
return (row + col) % 2 == 0 and LIGHT or DARK
end
local function notify(text)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Chess", Text = text, Duration = 5 })
end)
end
local function chatSay(text)
if Chess.chat == false then return end
pcall(function()
local tcs = game:GetService("TextChatService")
local ch = tcs.TextChannels:FindFirstChild("RBXGeneral")
if ch then
ch:SendAsync("[Chess] " .. text)
end
end)
end
local function announce(text)
notify(text)
chatSay(text)
end
local function squareSize()
return math.max(1, math.floor(CP.W / 8)), math.max(1, math.floor(CP.H / 8))
end
local PIECE_SPRITES = {
	p = { "...##...", "..####..", "...##...", "..####..", ".######.", "..####..", ".######.", "########" },
	r = { "#.##.##.", "########", ".######.", "..####..", "..####..", "..####..", ".######.", "########" },
	n = { "...###..", "..####..", ".##.##..", "####.##.", "##..####", "##...##.", ".######.", "########" },
	b = { "...##...", "..####..", "...##...", "..####..", "...##...", ".######.", "..####..", "########" },
	q = { "#.#.#.#.", ".#.#.#..", "..####..", ".######.", ".######.", ".######.", "..####..", "########" },
	k = { "...##...", "..####..", "...##...", ".######.", ".######.", ".######.", "..####..", "########" },
}
local function shapesEnabled()
	local sw, sh = squareSize()
	return sw >= 8 and sh >= 8
end
local function scanCells()
Chess.cellToBrick = {}
local lp = Players.LocalPlayer
local root = workspace:FindFirstChild("Bricks")
local folder = CP.folder or (root and root:FindFirstChild(lp.Name))
if not folder then
notify("workspace.Bricks." .. lp.Name .. " not found")
return false
end
local inv = CP.rotation:Inverse()
local g = CP.grid or 1
local ax = -(CP.W - 1) / 2
local ay = -(CP.H - 1) / 2
local sw, sh = squareSize()
local boardW, boardH = sw * 8, sh * 8
local parts
local okGather, got = pcall(CP.gather, folder, root)
if okGather and type(got) == "table" then
parts = got
else
parts = folder:GetDescendants()
end
local function attempt(depthLimit, tol)
local cells = {}
local found = {}
local scanned = 0
for _, obj in ipairs(parts) do
if obj:IsA("BasePart") then
scanned += 1
local rel = (inv * (obj.Position - CP.center)) / g
local gx = math.round(rel.X - ax)
local gy = math.round(rel.Y - ay)
if gx >= 0 and gx < boardW and gy >= 0 and gy < boardH
and math.abs(rel.X - ax - gx) < tol and math.abs(rel.Y - ay - gy) < tol
and math.abs(rel.Z) <= depthLimit then
local col = math.floor(gx / sw)
local row = math.floor(gy / sh)
local key = col .. ":" .. row
if not cells[key] then
cells[key] = {}
end
cells[key][#cells[key] + 1] = { obj = obj, lx = gx - col * sw, ly = gy - row * sh }
found[key] = true
end
end
end
local total = 0
for _ in pairs(found) do
total += 1
end
return total, cells, scanned
end
local total, cells, scanned = attempt(0.6, 0.5)
if total < 64 then
local t2, c2, s2 = attempt(3, 0.6)
if t2 > total then
total, cells, scanned = t2, c2, s2
end
end
Chess.cellToBrick = cells or {}
Chess.lastScan = { found = total, scanned = scanned }
if total < 64 then
notify("Chess: found " .. total .. "/64 squares from " .. scanned .. " parts. Start Canvas (8x8+) first, then Start Chess")
return false
end
return true
end
local function getPaintRemote()
local lp = Players.LocalPlayer
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not (char and hrp) then
return nil, nil, nil
end
local useTool = CP.method ~= "bucket"
local toolName = useTool and "Paint" or "PaintBucket"
local tool = char:FindFirstChild(toolName) or lp.Backpack:FindFirstChild(toolName)
if not tool then
return nil, nil, nil
end
if tool.Parent ~= char then
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then
hum:EquipTool(tool)
else
tool.Parent = char
end
task.wait(0.4)
end
local remote
if useTool then
local sc = tool:WaitForChild("Script", 5)
remote = sc and sc:WaitForChild("Event", 5)
else
local rem = tool:WaitForChild("Remotes", 5)
remote = rem and rem:WaitForChild("ServerControls", 5)
end
return remote, hrp, useTool
end
local function paintItemsBucket(root, remote, items)
local inflight = 0
for _, item in ipairs(items) do
if not root.Parent then
break
end
while inflight >= 20 do
task.wait()
end
inflight += 1
task.spawn(function()
pcall(function()
remote:InvokeServer("PaintPart", {
Part = item.brick,
Color = item.color,
Position = root.Position,
CFrame = root.CFrame,
})
end)
inflight -= 1
end)
end
while inflight > 0 do
task.wait()
end
end
local function paintCell(col, row, overrideColor)
local bricks = Chess.cellToBrick[(col - 1) .. ":" .. (row - 1)]
if not bricks or #bricks == 0 then
return
end
local remote, hrp, useTool = getPaintRemote()
if not (remote and hrp) then
return
end
local sw, sh = squareSize()
local piece = Chess.board[row][col]
local baseColor = (row + col) % 2 == 0 and LIGHT or DARK
local useSprite = overrideColor == nil and piece ~= nil and shapesEnabled()
local sprite = useSprite and PIECE_SPRITES[piece:sub(2, 2)]
local fgColor = useSprite and PIECE_COLORS[piece]
local items = {}
for i, entry in ipairs(bricks) do
if entry.obj.Parent then
local color
if overrideColor then
color = overrideColor
elseif useSprite and sprite then
local sx = math.clamp(math.floor(entry.lx / sw * 8) + 1, 1, 8)
local sy = math.clamp(8 - math.floor(entry.ly / sh * 8), 1, 8)
local on = sprite[sy]:sub(sx, sx) == "#"
color = on and fgColor or baseColor
else
color = piece and PIECE_COLORS[piece] or baseColor
end
items[#items + 1] = { brick = entry.obj, color = color, k = col .. ":" .. row .. ":" .. i }
end
end
if #items == 0 then
return
end
CP.painting = true
if useTool then
CP.paintFar(hrp, remote, items, "Chess")
else
paintItemsBucket(hrp, remote, items)
end
CP.painting = false
end
local function redrawBoard()
for row = 1, 8 do
for col = 1, 8 do
paintCell(col, row)
end
end
end
local function cellOfCharacter(character)
local hrp = character and character:FindFirstChild("HumanoidRootPart")
if not hrp then
return nil
end
local inv = CP.rotation:Inverse()
local g = CP.grid or 1
local ax = -(CP.W - 1) / 2
local ay = -(CP.H - 1) / 2
local sw, sh = squareSize()
local rel = (inv * (hrp.Position - CP.center)) / g
local gx = math.round(rel.X - ax)
local gy = math.round(rel.Y - ay)
if gx < 0 or gx >= sw * 8 or gy < 0 or gy >= sh * 8 then
return nil
end
local col = math.floor(gx / sw) + 1
local row = math.floor(gy / sh) + 1
return col, row
end
local function colorOf(name)
if Chess.white == name then
return "w"
elseif Chess.black == name then
return "b"
end
return nil
end
local function pathClear(c1, r1, c2, r2)
local dc = c2 > c1 and 1 or (c2 < c1 and -1 or 0)
local dr = r2 > r1 and 1 or (r2 < r1 and -1 or 0)
local c, r = c1 + dc, r1 + dr
while c ~= c2 or r ~= r2 do
if Chess.board[r][c] then
return false
end
c += dc
r += dr
end
return true
end
local function isEnPassant(piece, c1, r1, c2, r2)
if piece:sub(2, 2) ~= "p" then
return false
end
local ep = Chess.enPassant
if not ep or ep.col ~= c2 or ep.row ~= r2 then
return false
end
local dir = piece:sub(1, 1) == "w" and -1 or 1
if r2 - r1 ~= dir or math.abs(c2 - c1) ~= 1 then
return false
end
return ep.color ~= piece:sub(1, 1)
end
local function legalShape(piece, c1, r1, c2, r2, capture)
local kind = piece:sub(2, 2)
local dc, dr = c2 - c1, r2 - r1
local adc, adr = math.abs(dc), math.abs(dr)
if kind == "p" then
local dir = piece:sub(1, 1) == "w" and -1 or 1
local startRow = piece:sub(1, 1) == "w" and 7 or 2
if dc == 0 and not capture then
if dr == dir then
return true
end
if r1 == startRow and dr == dir * 2 and not Chess.board[r1 + dir][c1] then
return true
end
elseif adc == 1 and dr == dir and capture then
return true
end
return false
elseif kind == "n" then
return (adc == 1 and adr == 2) or (adc == 2 and adr == 1)
elseif kind == "b" then
return adc == adr and adc > 0 and pathClear(c1, r1, c2, r2)
elseif kind == "r" then
return (dc == 0 or dr == 0) and (adc + adr > 0) and pathClear(c1, r1, c2, r2)
elseif kind == "q" then
return ((dc == 0 or dr == 0) or adc == adr) and (adc + adr > 0) and pathClear(c1, r1, c2, r2)
elseif kind == "k" then
return adc <= 1 and adr <= 1 and (adc + adr > 0)
end
return false
end
local BOT_NAME = "BOT"
local function findKing(color)
for r = 1, 8 do
for c = 1, 8 do
if Chess.board[r][c] == color .. "k" then
return c, r
end
end
end
return nil
end
local function squareAttacked(col, row, byColor)
for r1 = 1, 8 do
for c1 = 1, 8 do
local piece = Chess.board[r1][c1]
if piece and piece:sub(1, 1) == byColor then
if legalShape(piece, c1, r1, col, row, true) then
return true
end
end
end
end
return false
end
local function inCheck(color)
local kc, kr = findKing(color)
if not kc then
return false
end
local enemy = color == "w" and "b" or "w"
return squareAttacked(kc, kr, enemy)
end
local function simulateLegal(color, c1, r1, c2, r2)
local piece = Chess.board[r1][c1]
local captured = Chess.board[r2][c2]
Chess.board[r1][c1] = nil
Chess.board[r2][c2] = piece
local stillInCheck = inCheck(color)
Chess.board[r1][c1] = piece
Chess.board[r2][c2] = captured
return not stillInCheck
end
local function isLegalMove(piece, c1, r1, c2, r2, color)
if c1 == c2 and r1 == r2 then
return false
end
local target = Chess.board[r2][c2]
if target and target:sub(1, 1) == color then
return false
end
if not legalShape(piece, c1, r1, c2, r2, target ~= nil or isEnPassant(piece, c1, r1, c2, r2)) then
return false
end
return simulateLegal(color, c1, r1, c2, r2)
end
local function hasAnyLegalMove(color)
for r1 = 1, 8 do
for c1 = 1, 8 do
local piece = Chess.board[r1][c1]
if piece and piece:sub(1, 1) == color then
for r2 = 1, 8 do
for c2 = 1, 8 do
if isLegalMove(piece, c1, r1, c2, r2, color) then
return true
end
end
end
end
end
end
return false
end
local function endOfTurnStatus(color)
local inChk = inCheck(color)
local anyMove = hasAnyLegalMove(color)
if anyMove then
if inChk then
return "check"
end
return "normal"
end
if inChk then
return "checkmate"
end
return "stalemate"
end
local function markMoved(piece, c1, r1)
if piece == "wk" then
Chess.moved.wk = true
elseif piece == "bk" then
Chess.moved.bk = true
elseif piece == "wr" and r1 == 8 and c1 == 1 then
Chess.moved.wra = true
elseif piece == "wr" and r1 == 8 and c1 == 8 then
Chess.moved.wrh = true
elseif piece == "br" and r1 == 1 and c1 == 1 then
Chess.moved.bra = true
elseif piece == "br" and r1 == 1 and c1 == 8 then
Chess.moved.brh = true
end
end
local function applyMove(c1, r1, c2, r2)
local piece = Chess.board[r1][c1]
local captured = Chess.board[r2][c2]
local epCaptureCol, epCaptureRow
if isEnPassant(piece, c1, r1, c2, r2) then
local ep = Chess.enPassant
epCaptureCol, epCaptureRow = ep.pawnCol, ep.pawnRow
captured = Chess.board[epCaptureRow][epCaptureCol]
Chess.board[epCaptureRow][epCaptureCol] = nil
end
Chess.board[r1][c1] = nil
Chess.board[r2][c2] = piece
Chess.selected = nil
markMoved(piece, c1, r1)
if captured then
markMoved(captured, epCaptureCol or c2, epCaptureRow or r2)
end
if piece:sub(2, 2) == "p" and math.abs(r2 - r1) == 2 then
Chess.enPassant = { col = c2, row = (r1 + r2) / 2, pawnCol = c2, pawnRow = r2, color = piece:sub(1, 1) }
else
Chess.enPassant = nil
end
Chess.turn = Chess.turn == "w" and "b" or "w"
paintCell(c1, r1)
paintCell(c2, r2)
if epCaptureCol then
paintCell(epCaptureCol, epCaptureRow)
end
return piece, captured
end
local function kingHomeRow(color)
return color == "w" and 8 or 1
end
local function canCastle(color, side)
local kkey = color .. "k"
if Chess.moved[kkey] then
return false
end
local rkey = color .. (side == "k" and "rh" or "ra")
if Chess.moved[rkey] then
return false
end
local row = kingHomeRow(color)
local rookCol = side == "k" and 8 or 1
local rookPiece = color .. "r"
if Chess.board[row][rookCol] ~= rookPiece then
return false
end
local emptyCols = side == "k" and { 6, 7 } or { 2, 3, 4 }
for _, c in ipairs(emptyCols) do
if Chess.board[row][c] then
return false
end
end
local enemy = color == "w" and "b" or "w"
local pathCols = side == "k" and { 5, 6, 7 } or { 5, 4, 3 }
for _, c in ipairs(pathCols) do
if squareAttacked(c, row, enemy) then
return false
end
end
return true
end
local function doCastle(color, side)
local row = kingHomeRow(color)
local kingPiece = color .. "k"
local rookPiece = color .. "r"
if side == "k" then
Chess.board[row][5] = nil
Chess.board[row][7] = kingPiece
Chess.board[row][8] = nil
Chess.board[row][6] = rookPiece
paintCell(5, row)
paintCell(7, row)
paintCell(8, row)
paintCell(6, row)
else
Chess.board[row][5] = nil
Chess.board[row][3] = kingPiece
Chess.board[row][1] = nil
Chess.board[row][4] = rookPiece
paintCell(5, row)
paintCell(3, row)
paintCell(1, row)
paintCell(4, row)
end
Chess.moved[color .. "k"] = true
Chess.moved[color .. (side == "k" and "rh" or "ra")] = true
Chess.selected = nil
Chess.enPassant = nil
Chess.turn = Chess.turn == "w" and "b" or "w"
end
local function tryCastle(color, c1, r1, c2, r2)
if Chess.board[r1][c1] ~= color .. "k" then
return false
end
local row = kingHomeRow(color)
if r1 ~= row or r2 ~= row or c1 ~= 5 then
return false
end
if c2 == 7 and canCastle(color, "k") then
doCastle(color, "k")
return true
elseif c2 == 3 and canCastle(color, "q") then
doCastle(color, "q")
return true
end
return false
end
local function checkWin(captured)
if captured == "wk" then
Chess.active = false
announce("Black wins! The white king was captured")
return true
elseif captured == "bk" then
Chess.active = false
announce("White wins! The black king was captured")
return true
end
return false
end
local function botMove()
if not Chess.active or not Chess.vsBot then
return
end
local botColor = Chess.turn
if Chess.white ~= BOT_NAME and Chess.black ~= BOT_NAME then
return
end
if (botColor == "w" and Chess.white ~= BOT_NAME) or (botColor == "b" and Chess.black ~= BOT_NAME) then
return
end
local moves = {}
local captures = {}
for r1 = 1, 8 do
for c1 = 1, 8 do
local piece = Chess.board[r1][c1]
if piece and piece:sub(1, 1) == botColor then
for r2 = 1, 8 do
for c2 = 1, 8 do
if not (r1 == r2 and c1 == c2) then
local target = Chess.board[r2][c2]
if not (target and target:sub(1, 1) == botColor) then
if isLegalMove(piece, c1, r1, c2, r2, botColor) then
local move = { c1 = c1, r1 = r1, c2 = c2, r2 = r2 }
moves[#moves + 1] = move
if target then
captures[#captures + 1] = move
end
end
end
end
end
end
end
end
end
if canCastle(botColor, "k") then
moves[#moves + 1] = { castle = "k" }
end
if canCastle(botColor, "q") then
moves[#moves + 1] = { castle = "q" }
end
local pool = #captures > 0 and captures or moves
if #pool == 0 then
local status = endOfTurnStatus(botColor)
Chess.active = false
if status == "stalemate" then
announce("Stalemate, it's a draw")
else
announce("Checkmate! " .. (botColor == "w" and "Black" or "White") .. " wins")
end
return
end
local pick = pool[math.random(1, #pool)]
local piece, captured, moveLabel
if pick.castle then
doCastle(botColor, pick.castle)
piece = botColor .. "k"
moveLabel = "castled " .. (pick.castle == "k" and "kingside" or "queenside")
else
piece, captured = applyMove(pick.c1, pick.r1, pick.c2, pick.r2)
if checkWin(captured) then
return
end
if (piece == "wp" and pick.r2 == 1) or (piece == "bp" and pick.r2 == 8) then
Chess.board[pick.r2][pick.c2] = botColor .. "q"
paintCell(pick.c2, pick.r2)
moveLabel = "moved " .. piece .. " to " .. pick.c2 .. "," .. pick.r2 .. " and promoted to queen"
else
moveLabel = "moved " .. piece .. " to " .. pick.c2 .. "," .. pick.r2
end
end
local status = endOfTurnStatus(Chess.turn)
local sideName = Chess.turn == "w" and "White" or "Black"
if status == "checkmate" then
Chess.active = false
announce(BOT_NAME .. " " .. moveLabel .. " - Checkmate! " .. (botColor == "w" and "White" or "Black") .. " wins")
return
elseif status == "stalemate" then
Chess.active = false
announce(BOT_NAME .. " " .. moveLabel .. " - Stalemate, it's a draw")
return
elseif status == "check" then
announce(BOT_NAME .. " " .. moveLabel .. " - Check! " .. sideName .. " to move")
else
if moveLabel:find("castled") or moveLabel:find("promoted") then
announce(BOT_NAME .. " " .. moveLabel .. " - " .. sideName .. " to move")
else
notify(BOT_NAME .. " " .. moveLabel .. " - " .. sideName .. " to move")
end
end
if Chess.active and Chess.vsBot then
local nextColor = Chess.turn
if (nextColor == "w" and Chess.white == BOT_NAME) or (nextColor == "b" and Chess.black == BOT_NAME) then
task.delay(1, botMove)
end
end
end
local function handleCommand(player, text)
if not Chess.active then
return
end
local color = colorOf(player.Name)
if not color then
return
end
local word = text:lower():gsub("^%s+", ""):gsub("%s+$", "")
if Chess.pendingPromotion then
local pend = Chess.pendingPromotion
if player.Name ~= pend.owner then
return
end
local letter = ({ queen = "q", rook = "r", bishop = "b", knight = "n", q = "q", r = "r", b = "b", n = "n" })[word]
if not letter then
notify("Promote to: queen, rook, bishop or knight")
return
end
Chess.pendingPromotion = nil
Chess.board[pend.row][pend.col] = pend.color .. letter
paintCell(pend.col, pend.row)
local status = endOfTurnStatus(Chess.turn)
local sideName = Chess.turn == "w" and "White" or "Black"
if status == "checkmate" then
Chess.active = false
announce(player.Name .. " promoted to " .. word .. " - Checkmate! " .. (pend.color == "w" and "White" or "Black") .. " wins")
return
elseif status == "stalemate" then
Chess.active = false
announce(player.Name .. " promoted to " .. word .. " - Stalemate, it's a draw")
return
elseif status == "check" then
announce(player.Name .. " promoted to " .. word .. " - Check! " .. sideName .. " to move")
else
announce(player.Name .. " promoted to " .. word .. " - " .. sideName .. " to move")
end
if Chess.vsBot then
local nextColor = Chess.turn
if (nextColor == "w" and Chess.white == BOT_NAME) or (nextColor == "b" and Chess.black == BOT_NAME) then
task.delay(1, botMove)
end
end
return
end
if word == "deselect" then
if Chess.selected then
paintCell(Chess.selected.col, Chess.selected.row)
Chess.selected = nil
end
notify(player.Name .. " deselected")
return
end
if word == "select" then
if color ~= Chess.turn then
notify("Not your turn")
return
end
local col, row = cellOfCharacter(player.Character)
if not col then
notify("Stand on the board first")
return
end
local piece = Chess.board[row][col]
if not piece or piece:sub(1, 1) ~= color then
notify("No piece of yours there")
return
end
Chess.selected = { col = col, row = row, piece = piece, owner = player.Name }
paintCell(col, row, HILITE)
notify(player.Name .. " selected " .. piece .. " at " .. col .. "," .. row)
return
end
if word == "move" then
if not Chess.selected or Chess.selected.owner ~= player.Name then
notify("Select a piece first")
return
end
local col, row = cellOfCharacter(player.Character)
if not col then
notify("Stand on the destination square")
return
end
local sel = Chess.selected
if col == sel.col and row == sel.row then
notify("Already there, walk to another square")
return
end
if sel.piece:sub(2, 2) == "k" and tryCastle(color, sel.col, sel.row, col, row) then
local status = endOfTurnStatus(Chess.turn)
local sideName = Chess.turn == "w" and "White" or "Black"
local side = col == 7 and "kingside" or "queenside"
if status == "checkmate" then
Chess.active = false
announce(player.Name .. " castled " .. side .. " - Checkmate! " .. (color == "w" and "White" or "Black") .. " wins")
elseif status == "stalemate" then
Chess.active = false
announce(player.Name .. " castled " .. side .. " - Stalemate, it's a draw")
elseif status == "check" then
announce(player.Name .. " castled " .. side .. " - Check! " .. sideName .. " to move")
else
announce(player.Name .. " castled " .. side .. " - " .. sideName .. " to move")
end
if Chess.active and Chess.vsBot then
local nextColor = Chess.turn
if (nextColor == "w" and Chess.white == BOT_NAME) or (nextColor == "b" and Chess.black == BOT_NAME) then
task.delay(1, botMove)
end
end
return
end
local target = Chess.board[row][col]
if target and target:sub(1, 1) == color then
notify("That square has your own piece")
return
end
if not legalShape(sel.piece, sel.col, sel.row, col, row, target ~= nil or isEnPassant(sel.piece, sel.col, sel.row, col, row)) then
notify("Illegal move for that piece")
return
end
if not simulateLegal(color, sel.col, sel.row, col, row) then
notify("That move would leave your king in check")
return
end
local movedPiece, captured = applyMove(sel.col, sel.row, col, row)
if checkWin(captured) then
return
end
if movedPiece == "wp" and row == 1 then
Chess.pendingPromotion = { col = col, row = row, color = "w", owner = player.Name }
announce(player.Name .. " - pawn reached the end! Say queen, rook, bishop or knight to promote")
return
elseif movedPiece == "bp" and row == 8 then
Chess.pendingPromotion = { col = col, row = row, color = "b", owner = player.Name }
announce(player.Name .. " - pawn reached the end! Say queen, rook, bishop or knight to promote")
return
end
local status = endOfTurnStatus(Chess.turn)
local sideName = Chess.turn == "w" and "White" or "Black"
if status == "checkmate" then
Chess.active = false
announce(player.Name .. " moved " .. sel.piece .. " to " .. col .. "," .. row .. " - Checkmate! " .. (color == "w" and "White" or "Black") .. " wins")
return
elseif status == "stalemate" then
Chess.active = false
announce(player.Name .. " moved " .. sel.piece .. " to " .. col .. "," .. row .. " - Stalemate, it's a draw")
return
elseif status == "check" then
announce(player.Name .. " moved " .. sel.piece .. " to " .. col .. "," .. row .. " - Check! " .. sideName .. " to move")
else
notify(player.Name .. " moved " .. sel.piece .. " to " .. col .. "," .. row .. " - " .. sideName .. " to move")
end
if Chess.vsBot then
local nextColor = Chess.turn
if (nextColor == "w" and Chess.white == BOT_NAME) or (nextColor == "b" and Chess.black == BOT_NAME) then
task.delay(1, botMove)
end
end
return
end
end
local chatConns = {}
local function hookPlayer(name)
local player = Players:FindFirstChild(name)
if not player then
return
end
if chatConns[name] then
chatConns[name]:Disconnect()
end
chatConns[name] = player.Chatted:Connect(function(msg)
handleCommand(player, msg)
end)
end
ChessGroup:AddButton({
Name = "Join as White",
Info = "Registers you as the White player",
Callback = function()
Chess.white = Players.LocalPlayer.Name
hookPlayer(Chess.white)
notify("You are White")
end,
})
ChessGroup:AddButton({
Name = "Join as Black",
Info = "Registers you as the Black player",
Callback = function()
Chess.black = Players.LocalPlayer.Name
hookPlayer(Chess.black)
notify("You are Black")
end,
})
local function replaceWithBot(color)
if color == "w" then
if chatConns[Chess.white] then
chatConns[Chess.white]:Disconnect()
chatConns[Chess.white] = nil
end
Chess.white = BOT_NAME
else
if chatConns[Chess.black] then
chatConns[Chess.black]:Disconnect()
chatConns[Chess.black] = nil
end
Chess.black = BOT_NAME
end
Chess.vsBot = true
if Chess.selected and Chess.selected.piece:sub(1, 1) == color then
paintCell(Chess.selected.col, Chess.selected.row)
Chess.selected = nil
end
announce((color == "w" and "White" or "Black") .. " was replaced with the bot")
if Chess.active and Chess.turn == color then
task.delay(1, botMove)
end
end
ChessGroup:AddButton({
Name = "Replace White with Bot",
Info = "Hands control of White over to the bot, mid-game or before starting",
Callback = function()
replaceWithBot("w")
end,
})
ChessGroup:AddButton({
Name = "Replace Black with Bot",
Info = "Hands control of Black over to the bot, mid-game or before starting",
Callback = function()
replaceWithBot("b")
end,
})
local WhiteBox = ChessGroup:AddTextbox({
Placeholder = "White player name (if controlling from another client)",
})
local BlackBox = ChessGroup:AddTextbox({
Placeholder = "Black player name (if controlling from another client)",
})
ChessGroup:AddButton({
Name = "Set Players From Boxes",
Info = "Use this on the host client to assign White/Black by username instead of joining yourself",
Callback = function()
local w = WhiteBox:Get()
local b = BlackBox:Get()
if w ~= "" then
Chess.white = w
hookPlayer(w)
end
if b ~= "" then
Chess.black = b
hookPlayer(b)
end
notify("White: " .. tostring(Chess.white) .. " | Black: " .. tostring(Chess.black))
end,
})
ChessGroup:AddButton({
Name = "Start Chess (needs an 8x8+ Canvas)",
Info = "Build and select a square canvas at least 8x8 first (Start Canvas, 30x30 or more makes the pieces much easier to see), then press this to turn it into a chessboard",
Callback = function()
if not (CP.center and CP.rotation) then
notify("Start a canvas first")
return
end
if CP.W < 8 or CP.H < 8 then
notify("The current canvas is too small (it is " .. tostring(CP.W) .. "x" .. tostring(CP.H) .. ", needs at least 8x8)")
return
end
if not scanCells() then
notify("Could not find all 64 bricks, rescan the canvas and try again")
return
end
if not Chess.white and not Chess.black then
notify("Join as White or Black first (or fill the name boxes)")
return
end
Chess.vsBot = false
if not Chess.white then
Chess.white = BOT_NAME
Chess.vsBot = true
elseif not Chess.black then
Chess.black = BOT_NAME
Chess.vsBot = true
end
resetBoard()
Chess.active = true
redrawBoard()
if Chess.vsBot then
announce("Chess started vs the bot - White to move. Say select / move / deselect in chat")
else
announce("Chess started - White to move. Say select / move / deselect in chat")
end
if Chess.vsBot and Chess.turn == "w" and Chess.white == BOT_NAME then
task.delay(1, botMove)
end
end,
})
ChessGroup:AddButton({
Name = "Reset Board",
Callback = function()
resetBoard()
if Chess.active then
redrawBoard()
if Chess.vsBot and Chess.white == BOT_NAME then
task.delay(1, botMove)
end
end
announce("Board reset")
end,
})
ChessGroup:AddButton({
Name = "Stop Chess",
Callback = function()
Chess.active = false
Chess.vsBot = false
for _, conn in pairs(chatConns) do
conn:Disconnect()
end
chatConns = {}
announce("Chess stopped")
end,
})
end)
__x(function()
local ChessState = _G.LegacyChess
ChessState.chat = true
ChessGroup:AddToggle({
Name = "Send chess messages to chat",
Info = "When on, check, checkmate, castling, promotion and game start/stop are also written to the public chat. Moves stay local",
Default = true,
Callback = function(v)
ChessState.chat = v
end,
})
end)
__x(function()
CP.raw = {}
end)
__x(function()
CP.tries = {}
end)
__x(function()
CP.list = {}
end)
__x(function()
CP.index = 0
end)
__x(function()
function CP.tag()
return "Canvas " .. CP.index .. "/" .. #CP.list .. " - "
end
end)
__x(function()
function CP.snapshot()
if CP.index == 0 then
return
end
CP.list[CP.index] = {
bricks = CP.bricks,
raw = CP.raw,
painted = CP.painted,
count = CP.count,
session = CP.session,
folder = CP.folder,
imported = CP.imported,
W = CP.W,
H = CP.H,
axis = CP.axis,
grid = CP.grid,
center = CP.center,
rotation = CP.rotation,
jsonText = CP.jsonText,
pixels = CP.pixels,
jw = CP.jw,
jh = CP.jh,
frames = CP.frames,
frame = CP.frame,
fps = CP.fps
}
end
end)
__x(function()
function CP.load(i)
local c = CP.list[i]
CP.index = i
CP.bricks = c.bricks
CP.raw = c.raw
CP.painted = c.painted
CP.count = c.count
CP.session = c.session
CP.folder = c.folder
CP.imported = c.imported
CP.W, CP.H, CP.axis = c.W, c.H, c.axis
CP.grid = c.grid
CP.center, CP.rotation = c.center, c.rotation
CP.jsonText = c.jsonText
CP.pixels, CP.jw, CP.jh = c.pixels, c.jw, c.jh
CP.frames, CP.frame, CP.fps = c.frames, c.frame, c.fps
end
end)
__x(function()
function CP.save(px, py, obj)
CP.raw[obj] = true
end
end)
__x(function()
function CP.gather(folder, root)
local list = folder:GetDescendants()
local C = _G.AltCoop
local names = C and C.extraFolders and C.extraFolders()
if names and root and folder ~= root then
local set = {}
for _, n in ipairs(names) do
set[tostring(n):lower()] = true
end
for _, f in ipairs(root:GetChildren()) do
if f ~= folder and set[f.Name:lower()] then
for _, d in ipairs(f:GetDescendants()) do
list[#list + 1] = d
end
end
end
end
return list
end
end)
__x(function()
function CP.rescan()
if not (CP.center and CP.rotation) then
return
end
local lp = game:GetService("Players").LocalPlayer
local root = workspace:FindFirstChild("Bricks")
local folder = CP.folder or (root and root:FindFirstChild(lp.Name))
if not folder and root and _G.AltCoop and _G.AltCoop.extraFolders and _G.AltCoop.extraFolders() then
folder = Instance.new("Folder")
end
if not folder then
PaintStatus:Set("workspace.Bricks." .. lp.Name .. " not found")
return
end
local inv = CP.rotation:Inverse()
local g = CP.grid or 1
local pts = {}
local total = 0
for _, obj in ipairs(CP.gather(folder, root)) do
if obj:IsA("BasePart") then
total += 1
local rel = (inv * (obj.Position - CP.center)) / g
if math.abs(rel.X) <= CP.W / 2 + 2 and math.abs(rel.Y) <= CP.H / 2 + 2 then
local sz = obj.Size
local unit = sz.X > 0.9 * g and sz.X < 1.1 * g and sz.Y > 0.9 * g and sz.Y < 1.1 * g and sz.Z > 0.9 * g and sz.Z < 1.1 * g
pts[#pts + 1] = {obj = obj, x = rel.X, y = rel.Y, z = rel.Z, unit = unit}
end
end
end
local units = {}
for _, p in ipairs(pts) do
if p.unit then
units[#units + 1] = p
end
end
if #units > 0 then
pts = units
end
local zs = {}
for _, p in ipairs(pts) do
if CP.raw[p.obj] then
zs[#zs + 1] = p.z
end
end
if #zs == 0 then
for _, p in ipairs(pts) do
zs[#zs + 1] = p.z
end
end
if #zs == 0 then
CP.bricks = {}
CP.count = 0
PaintStatus:Set(CP.tag() .. "Saved bricks: 0 (folder: " .. total .. ")")
return
end
table.sort(zs)
local zRef = zs[math.ceil(#zs / 2)]
local plane = {}
for _, p in ipairs(pts) do
if math.abs(p.z - zRef) <= 0.6 then
plane[#plane + 1] = p
end
end
local ax, ay = math.huge, math.huge
local anyRaw = false
for _, p in ipairs(plane) do
if CP.raw[p.obj] then
anyRaw = true
ax = math.min(ax, p.x)
ay = math.min(ay, p.y)
end
end
if not anyRaw then
for _, p in ipairs(plane) do
ax = math.min(ax, p.x)
ay = math.min(ay, p.y)
end
end
if CP.imported then
ax = -(CP.W - 1) / 2
ay = -(CP.H - 1) / 2
end
local bricks, count = {}, 0
for _, p in ipairs(plane) do
local gx = math.round(p.x - ax)
local gy = math.round(p.y - ay)
if gx >= 0 and gx < CP.W and gy >= 0 and gy < CP.H
and math.abs(p.x - ax - gx) < 0.3 and math.abs(p.y - ay - gy) < 0.3 then
local k = gx .. ":" .. gy
if not bricks[k] then
count += 1
end
bricks[k] = p.obj
end
end
CP.bricks = bricks
CP.count = count
PaintStatus:Set(CP.tag() .. "Saved bricks: " .. count .. " (folder: " .. total .. ")")
end
end)
local buildMode
__x(function()
buildMode = "SideToSide"
end)
local rotationAxis
__x(function()
rotationAxis = "Z"
end)
__x(function()
Canvas:AddButton({
Name = "Side to Side",
Callback = function()
buildMode = "SideToSide"
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Bottom to Top",
Callback = function()
buildMode = "BottomToTop"
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Rotate X 90°",
Callback = function()
rotationAxis = "X"
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Rotate Y 90°",
Callback = function()
rotationAxis = "Y"
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Rotate Z 90°",
Callback = function()
rotationAxis = "Z"
end
})
end)
local ImportState
__x(function()
ImportState = {
selecting = false,
first = nil,
second = nil,
boxFirst = nil,
boxSecond = nil,
conn = nil,
button = nil
}
end)
local function ImportClearBoxes()
if ImportState.boxFirst then
ImportState.boxFirst:Destroy()
ImportState.boxFirst = nil
end
if ImportState.boxSecond then
ImportState.boxSecond:Destroy()
ImportState.boxSecond = nil
end
ImportState.first = nil
ImportState.second = nil
end
local function ImportStop()
ImportState.selecting = false
if ImportState.conn then
ImportState.conn:Disconnect()
ImportState.conn = nil
end
if ImportState.button then
ImportState.button.Text = "Select Corners"
end
end
local function ImportBox(brick, color)
local box = Instance.new("SelectionBox")
box.Adornee = brick
box.Color3 = color
box.LineThickness = 0.08
box.SurfaceTransparency = 1
if not pcall(function()
box.Parent = game:GetService("CoreGui")
end) then
pcall(function()
box.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 10)
end)
end
return box
end
local function ImportPick(brick)
if ImportState.first and not ImportState.second then
if brick == ImportState.first then
return
end
ImportState.second = brick
ImportState.boxSecond = ImportBox(brick, Color3.fromRGB(60, 255, 90))
PaintStatus:Set("Import: corner 2 set (green). Press Confirm Import")
return
end
ImportClearBoxes()
ImportState.first = brick
ImportState.boxFirst = ImportBox(brick, Color3.fromRGB(255, 60, 60))
PaintStatus:Set("Import: corner 1 set (red). Pick the opposite corner")
end
local function ImportBrickAt(position)
local root = workspace:FindFirstChild("Bricks")
local camera = workspace.CurrentCamera
if not (root and camera) then
return nil
end
local ray = camera:ScreenPointToRay(position.X, position.Y)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Include
params.FilterDescendantsInstances = {root}
local hit = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
if hit and hit.Instance and hit.Instance:IsA("BasePart") then
return hit.Instance
end
return nil
end
local function ImportStart()
if _G.CanvaRunning or CP.painting or CP.conn then
PaintStatus:Set("Stop the canvas first")
return
end
ImportStop()
ImportClearBoxes()
ImportState.selecting = true
if ImportState.button then
ImportState.button.Text = "Selecting..."
end
local importUIS = game:GetService("UserInputService")
local importMouse = game:GetService("Players").LocalPlayer:GetMouse()
PaintStatus:Set("Import: tap the first corner brick (unequip your tools)")
ImportState.conn = importUIS.InputBegan:Connect(function(input, processed)
if processed or not ImportState.selecting then
return
end
if input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
local position = input.Position
task.defer(function()
local brick = ImportBrickAt(position)
if not brick then
local target = importMouse.Target
local root = workspace:FindFirstChild("Bricks")
if target and root and target:IsA("BasePart") and target:IsDescendantOf(root) then
brick = target
end
end
if brick then
ImportPick(brick)
end
end)
end)
end
local function ImportConfirm()
if _G.CanvaRunning or CP.painting or CP.conn then
PaintStatus:Set("Stop the canvas first")
return
end
local first = ImportState.first
local second = ImportState.second
if not (first and second and first.Parent and second.Parent) then
PaintStatus:Set("Import: select both corners first")
return
end
local root = workspace:FindFirstChild("Bricks")
local camera = workspace.CurrentCamera
if not (root and camera) then
PaintStatus:Set("Import: workspace.Bricks not found")
return
end
local origin = first.Position
local delta = second.Position - origin
local flat = {}
for _, axis in ipairs({"X", "Y", "Z"}) do
if math.abs(delta[axis]) < 0.75 then
flat[#flat + 1] = axis
end
end
if #flat == 0 then
PaintStatus:Set("Import: the corners are not on the same flat plane")
return
end
if #flat > 1 then
PaintStatus:Set("Import: pick two opposite corners, not a line")
return
end
local normalAxis = flat[1]
local axisVector = Vector3.new(
normalAxis == "X" and 1 or 0,
normalAxis == "Y" and 1 or 0,
normalAxis == "Z" and 1 or 0
)
local cameraPosition = camera.CFrame.Position
local side = (cameraPosition - origin):Dot(axisVector) >= 0 and 1 or -1
local normal = axisVector * side
local up
if normalAxis == "Y" then
local look = camera.CFrame.LookVector
if math.abs(look.X) > math.abs(look.Z) then
up = Vector3.new(look.X > 0 and 1 or -1, 0, 0)
else
up = Vector3.new(0, 0, look.Z > 0 and 1 or -1)
end
else
up = Vector3.new(0, 1, 0)
end
local right = up:Cross(normal)
local rotation = CFrame.fromMatrix(Vector3.zero, right, up, normal)
local u = delta:Dot(right)
local v = delta:Dot(up)
local importW = math.floor(math.abs(u) + 0.5) + 1
local importH = math.floor(math.abs(v) + 0.5) + 1
if importW > 500 or importH > 500 then
PaintStatus:Set("Import: canvas too big (max 500x500)")
return
end
local minU = math.min(0, u)
local minV = math.min(0, v)
local bottomLeft = origin + right * minU + up * minV
local center = bottomLeft + rotation * Vector3.new(
(importW - 1) / 2,
(importH - 1) / 2,
0
)
local inverse = rotation:Inverse()
local bricks, raw, count = {}, {}, 0
for _, obj in ipairs(root:GetDescendants()) do
if obj:IsA("BasePart") and obj.Name == "Brick" then
local rel = inverse * (obj.Position - center)
if math.abs(rel.X) <= (importW - 1) / 2 + 0.45
and math.abs(rel.Y) <= (importH - 1) / 2 + 0.45
and math.abs(rel.Z) <= 0.45 then
local fx = rel.X + (importW - 1) / 2
local fy = rel.Y + (importH - 1) / 2
local gx = math.round(fx)
local gy = math.round(fy)
if gx >= 0 and gx < importW and gy >= 0 and gy < importH
and math.abs(fx - gx) < 0.3 and math.abs(fy - gy) < 0.3 then
local k = gx .. ":" .. gy
if not bricks[k] then
count += 1
end
bricks[k] = obj
raw[obj] = true
end
end
end
end
if count == 0 then
PaintStatus:Set("Import: no bricks found between the corners")
return
end
CP.snapshot()
CP.index = #CP.list + 1
CP.list[CP.index] = {}
CP.jsonText = nil
CP.bricks = bricks
CP.raw = raw
CP.painted = {}
CP.count = count
CP.W, CP.H, CP.axis = importW, importH, "X"
CP.center, CP.rotation = center, rotation
CP.folder = root
CP.imported = true
CP.session = nil
ImportStop()
ImportClearBoxes()
PaintStatus:Set(
CP.tag() .. "Imported canvas " .. importW .. "x" .. importH
.. " (" .. count .. " bricks)"
)
end
__x(function()
ImportState.button = Canvas:AddButton({
Name = "Select Corners",
Info = "Tap two opposite corner bricks of a canvas that already exists. Corner 1 gets a red outline and corner 2 a green one",
Callback = function()
if ImportState.selecting then
ImportStop()
ImportClearBoxes()
PaintStatus:Set("Import: selection cancelled")
else
ImportStart()
end
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Confirm Import",
Info = "Imports every brick between the two selected corners as a canvas you can paint",
Callback = ImportConfirm
})
end)
local function StartCanvas(resume, coop)
if _G.CanvaRunning then
return
end
if resume and not CP.session then
PaintStatus:Set("Nothing to continue")
return
end
if _G.CanvaConnection then
_G.CanvaConnection:Disconnect()
_G.CanvaConnection = nil
end
local WIDTH = math.clamp(
math.floor(tonumber(WidthBox:Get()) or 50),
1,
500
)
local HEIGHT = math.clamp(
math.floor(tonumber(HeightBox:Get()) or 50),
1,
500
)
if resume then
WIDTH, HEIGHT = CP.session.W, CP.session.H
end
if coop then
WIDTH, HEIGHT = coop.W, coop.H
end
local useChunks = ChunksToggle:Get() == true
local useFast = FastToggle:Get() == true
if coop then
useChunks = coop.chunks == true
useFast = coop.fast == true
end
local detailMode = DetailToggle:Get() ~= false
if resume and CP.session and CP.session.detail ~= nil then
detailMode = CP.session.detail
end
if coop and coop.detail ~= nil then
detailMode = coop.detail
end
_G.CanvaRunning = true
task.spawn(function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local tool = character:FindFirstChild("Build")
or player.Backpack:FindFirstChild("Build")
if not tool then
_G.CanvaRunning = false
return
end
tool.Parent = character
task.wait(0.4)
local event = safeChain(tool, "Script", "Event")
local bricksFolder = safeChain(workspace, "Bricks", player.Name)
if not (event and bricksFolder) then
_G.CanvaRunning = false
return
end
local GRID = detailMode and 1 or 4
local BRICK_MODE = detailMode and "detail" or "normal"
local origin = hrp.Position
local center = Vector3.new(
origin.X,
origin.Y + ((HEIGHT - 1) * GRID) / 2,
origin.Z
)
if resume then
center = CP.session.center
end
local RX0, RX1 = 0, WIDTH - 1
if coop then
center = Vector3.new(coop.cx, coop.cy, coop.cz)
RX0, RX1 = coop.x0, coop.x1
end
local placed = {}
local oldWalkSpeed = humanoid.WalkSpeed
local oldJumpPower = humanoid.JumpPower
local oldAutoRotate = humanoid.AutoRotate
local oldPlatformStand = humanoid.PlatformStand
humanoid.WalkSpeed = 0
humanoid.JumpPower = 0
humanoid.AutoRotate = false
humanoid.PlatformStand = true
local stopped = false
local blocksSinceScan = 0
local function stop()
if stopped then
return
end
stopped = true
_G.CanvaRunning = false
local c = CP.conn
task.delay(1, function()
if c then c:Disconnect() end
if CP.conn == c then CP.conn = nil end
CP.rescan()
end)
humanoid.WalkSpeed = oldWalkSpeed
humanoid.JumpPower = oldJumpPower
humanoid.AutoRotate = oldAutoRotate
humanoid.PlatformStand = oldPlatformStand
if hrp.Parent then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
if _G.CanvaConnection then
_G.CanvaConnection:Disconnect()
_G.CanvaConnection = nil
end
end
_G.CanvaConnection = RunService.Heartbeat:Connect(function()
if not _G.CanvaRunning then
stop()
return
end
if humanoid.Health <= 0 or not hrp.Parent then
_G.CanvaRunning = false
stop()
return
end
if hrp.Parent then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
end)
local function running()
if not _G.CanvaRunning then
stop()
return false
end
return true
end
local function key(x,y)
return x .. ":" .. y
end
local function getRotation()
local axis = coop and coop.axis or rotationAxis
if axis == "X" then
return CFrame.Angles(math.rad(90),0,0)
elseif axis == "Y" then
return CFrame.Angles(0,math.rad(90),0)
end
return CFrame.Angles(0,0,math.rad(90))
end
local rotation = getRotation()
local mode = coop and coop.mode or buildMode
if resume then
rotation = CP.session.rotation
mode = CP.session.mode
end
if not resume and not coop and GRID ~= 1 then
local cornerOffset = rotation * Vector3.new(
-(WIDTH - 1) / 2 * GRID,
-(HEIGHT - 1) / 2 * GRID,
0
)
local corner = center + cornerOffset
local function snapAxis(n)
return math.round((n - 2) / GRID) * GRID + 2
end
corner = Vector3.new(
snapAxis(corner.X),
snapAxis(corner.Y),
snapAxis(corner.Z)
)
center = corner - cornerOffset
end
if CP.conn then
CP.conn:Disconnect()
CP.conn = nil
end
if not resume then
CP.snapshot()
CP.index = #CP.list + 1
CP.list[CP.index] = {}
CP.jsonText = nil
CP.bricks = {}
CP.raw = {}
CP.painted = {}
CP.count = 0
CP.W, CP.H, CP.axis = WIDTH, HEIGHT, rotationAxis
CP.grid = GRID
CP.folder = nil
CP.imported = nil
CP.center, CP.rotation = center, rotation
CP.session = {
W = WIDTH,
H = HEIGHT,
center = center,
rotation = rotation,
mode = mode,
detail = detailMode
}
PaintStatus:Set(CP.tag() .. "Saved bricks: 0")
end
local function positionFor(x,y)
local localX =
(x - ((WIDTH - 1) / 2)) * GRID
local localY =
(y - ((HEIGHT - 1) / 2)) * GRID
local offset = rotation * Vector3.new(
localX,
localY,
0
)
return center + offset
end
local function scanBricks()
table.clear(placed)
for _,obj in ipairs(bricksFolder:GetChildren()) do
if obj.Name == "Brick"
and obj:IsA("BasePart") then
local relative = obj.Position - center
local localPosition =
rotation:Inverse() * relative
local px = math.round(
localPosition.X / GRID
+ ((WIDTH - 1) / 2)
)
local py = math.round(
localPosition.Y / GRID
+ ((HEIGHT - 1) / 2)
)
if px >= 0
and px < WIDTH
and py >= 0
and py < HEIGHT then
local expected = positionFor(px,py)
if (obj.Position - expected).Magnitude < 0.35 then
placed[key(px,py)] = true
CP.save(px,py,obj)
end
end
end
end
if next(CP.raw) then
CP.rescan()
for k in pairs(CP.bricks) do
placed[k] = true
end
end
blocksSinceScan = 0
end
local function place(x,y)
if not running() then
return false
end
local k = key(x,y)
if placed[k] then
return true
end
local position = positionFor(x,y)
hrp.CFrame = CFrame.new(
position + Vector3.new(0,2,-3)
)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
task.wait(0.08)
if not running() then
return false
end
event:FireServer(
workspace.Terrain,
Enum.NormalId.Top,
position,
BRICK_MODE
)
placed[k] = true
blocksSinceScan += 1
if blocksSinceScan >= 25 then
task.wait(0.15)
if not running() then
return false
end
scanBricks()
end
return true
end
CP.conn = bricksFolder.ChildAdded:Connect(function(obj)
if not obj:IsA("BasePart") then
return
end
CP.raw[obj] = true
if not CP.pending then
CP.pending = true
task.delay(0.4, function()
CP.pending = false
CP.rescan()
end)
end
end)
scanBricks()
local built = 0
local function pickChunkSize()
local largest = math.max(WIDTH,HEIGHT)
if largest <= 16 then
return largest
end
local limit = math.min(WIDTH,HEIGHT)
local maxSize = math.min(16,limit)
local minSize = math.min(4,limit)
local best = maxSize
local bestBad = math.huge
for size = maxSize,minSize,-1 do
local remW = WIDTH % size
local remH = HEIGHT % size
local bad = 0
if remW > 0 and remW < size / 2 then
bad += 1
end
if remH > 0 and remH < size / 2 then
bad += 1
end
if bad < bestBad then
best = size
bestBad = bad
end
end
return best
end
local function gridOrder(x0,y0,x1,y1,size)
local list = {}
local countX = math.ceil((x1 - x0 + 1) / size)
local countY = math.ceil((y1 - y0 + 1) / size)
local function rect(i,j)
return {
x0 + i * size,
y0 + j * size,
math.min(x1,x0 + (i + 1) * size - 1),
math.min(y1,y0 + (j + 1) * size - 1)
}
end
if mode == "SideToSide" then
for j = 0,countY - 1 do
local first,last,step = 0,countX - 1,1
if j % 2 == 1 then
first,last,step = countX - 1,0,-1
end
for i = first,last,step do
list[#list + 1] = rect(i,j)
end
end
else
for i = 0,countX - 1 do
local first,last,step = 0,countY - 1,1
if i % 2 == 1 then
first,last,step = countY - 1,0,-1
end
for j = first,last,step do
list[#list + 1] = rect(i,j)
end
end
end
return list
end
local function buildChunk(x0,y0,x1,y1)
if mode == "SideToSide" then
for y = y0,y1 do
if not running() then
return
end
if (y - y0) % 2 == 0 then
for x = x0,x1 do
if not running() then
return
end
if place(x,y) then
built += 1
end
end
else
for x = x1,x0,-1 do
if not running() then
return
end
if place(x,y) then
built += 1
end
end
end
task.wait(0.15)
end
else
for x = x0,x1 do
if not running() then
return
end
if (x - x0) % 2 == 0 then
for y = y0,y1 do
if not running() then
return
end
if place(x,y) then
built += 1
end
end
else
for y = y1,y0,-1 do
if not running() then
return
end
if place(x,y) then
built += 1
end
end
end
task.wait(0.15)
end
end
end
local function placeFast(x,y)
if not running() then
return false
end
local k = key(x,y)
if placed[k] then
return true
end
event:FireServer(
workspace.Terrain,
Enum.NormalId.Top,
positionFor(x,y),
BRICK_MODE
)
placed[k] = true
blocksSinceScan += 1
return true
end
local function runStop(rect)
local x0,y0,x1,y1 = rect[1],rect[2],rect[3],rect[4]
local pending = {}
for y = y0,y1 do
for x = x0,x1 do
if not placed[key(x,y)] then
pending[#pending + 1] = {x,y}
end
end
end
if #pending == 0 then
return true
end
if not running() then
return false
end
local midX = math.floor((x0 + x1) / 2)
local midY = math.floor((y0 + y1) / 2)
hrp.CFrame = CFrame.new(
positionFor(midX,midY) + Vector3.new(0,2,-3)
)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
task.wait(0.1)
for index,cell in ipairs(pending) do
if not running() then
return false
end
if placeFast(cell[1],cell[2]) then
built += 1
end
if index % 6 == 0 then
task.wait()
end
end
if blocksSinceScan >= 200 then
task.wait(0.05)
if not running() then
return false
end
scanBricks()
end
return true
end
local function fastStops(tile)
local stops = {}
if useChunks then
for _,chunk in ipairs(gridOrder(RX0,0,RX1,HEIGHT - 1,pickChunkSize())) do
for _,rect in ipairs(gridOrder(chunk[1],chunk[2],chunk[3],chunk[4],tile)) do
stops[#stops + 1] = rect
end
end
else
stops = gridOrder(RX0,0,RX1,HEIGHT - 1,tile)
end
return stops
end
local function countMissing()
local missing = 0
for y = 0,HEIGHT - 1 do
for x = RX0,RX1 do
if not placed[key(x,y)] then
missing += 1
end
end
end
return missing
end
if useFast then
local tiles = GRID == 1 and {10,6,3} or {3,2,1}
local startIndex = 1
for index,value in ipairs(tiles) do
if value == CP.fastTile then
startIndex = index
end
end
for index = startIndex,#tiles do
if not running() then
break
end
local tile = tiles[index]
PaintStatus:Set(CP.tag() .. "Fast mode: tiles of " .. tile)
for _,rect in ipairs(fastStops(tile)) do
if not runStop(rect) then
break
end
end
if not running() then
break
end
task.wait(0.35)
scanBricks()
local missing = countMissing()
local allowed = math.max(3,math.floor(WIDTH * HEIGHT * 0.02))
if missing <= allowed or index == #tiles then
CP.fastTile = tile
break
end
end
elseif useChunks then
local size = pickChunkSize()
local order = gridOrder(RX0,0,RX1,HEIGHT - 1,size)
for index,chunk in ipairs(order) do
if not running() then
break
end
PaintStatus:Set(
CP.tag() .. "Chunk " .. index .. "/" .. #order
.. " (" .. size .. "x" .. size .. ")"
)
buildChunk(chunk[1],chunk[2],chunk[3],chunk[4])
task.wait(0.1)
end
elseif mode == "SideToSide" then
for y = 0,HEIGHT - 1 do
if not running() then
break
end
local direction =
(y % 2 == 0) and 1 or -1
if direction == 1 then
for x = RX0,RX1 do
if not running() then
break
end
if place(x,y) then
built += 1
end
end
else
for x = RX1,RX0,-1 do
if not running() then
break
end
if place(x,y) then
built += 1
end
end
end
task.wait(0.15)
end
else
for x = RX0,RX1 do
if not running() then
break
end
local direction =
(x % 2 == 0) and 1 or -1
if direction == 1 then
for y = 0,HEIGHT - 1 do
if not running() then
break
end
if place(x,y) then
built += 1
end
end
else
for y = HEIGHT - 1,0,-1 do
if not running() then
break
end
if place(x,y) then
built += 1
end
end
end
task.wait(0.15)
end
end
if running() then
scanBricks()
for cycle = 1,3 do
if not running() then
break
end
local missing = {}
for y = 0,HEIGHT - 1 do
for x = RX0,RX1 do
if not placed[key(x,y)] then
missing[#missing + 1] = {
x = x,
y = y
}
end
end
end
if #missing == 0 then
break
end
for _,block in ipairs(missing) do
if not running() then
break
end
place(
block.x,
block.y
)
end
task.wait(0.25)
if running() then
scanBricks()
end
end
end
stop()
end)
end
__x(function()
_G.AltCoop = _G.AltCoop or {}
end)
__x(function()
_G.AltCoop.canvasInfo = function()
return {
W = math.clamp(math.floor(tonumber(WidthBox:Get()) or 50), 1, 500),
H = math.clamp(math.floor(tonumber(HeightBox:Get()) or 50), 1, 500),
chunks = ChunksToggle:Get() == true,
fast = FastToggle:Get() == true,
axis = rotationAxis,
mode = buildMode,
detail = DetailToggle:Get() ~= false
}
end
end)
__x(function()
_G.AltCoop.canvasStart = function(coop)
StartCanvas(false, coop)
end
end)
__x(function()
_G.AltCoop.canvasStop = function()
_G.CanvaRunning = false
end
end)
__x(function()
_G.AltCoop.extraFolders = function()
if _G.AltCoop.useAlts then
return _G.AltCoop.altNames
end
end
end)
__x(function()
_G.AltCoop.canvasPrepare = function(coop)
local rot
if coop.axis == "X" then
rot = CFrame.Angles(math.rad(90),0,0)
elseif coop.axis == "Y" then
rot = CFrame.Angles(0,math.rad(90),0)
else
rot = CFrame.Angles(0,0,math.rad(90))
end
local center = Vector3.new(coop.cx, coop.cy, coop.cz)
CP.snapshot()
CP.index = #CP.list + 1
CP.list[CP.index] = {}
CP.jsonText = nil
CP.bricks = {}
CP.raw = {}
CP.painted = {}
CP.count = 0
CP.W, CP.H, CP.axis = coop.W, coop.H, coop.axis
CP.grid = coop.detail == false and 4 or 1
CP.folder = nil
CP.imported = nil
CP.center, CP.rotation = center, rot
CP.session = {
W = coop.W,
H = coop.H,
center = center,
rotation = rot,
mode = coop.mode,
detail = coop.detail ~= false
}
end
end)
__x(function()
Canvas:AddButton({
Name = "Start Canvas",
Info = "Start building the canvas",
Callback = function()
StartCanvas()
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Stop Canvas",
Info = "Stop building the canvas",
Callback = function()
_G.CanvaRunning = false
if _G.CanvaConnection then
_G.CanvaConnection:Disconnect()
_G.CanvaConnection = nil
end
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Continue Canvas",
Info = "Continues the last canvas from where it stopped after dying or pressing Stop",
Callback = function()
StartCanvas(true)
end
})
end)
local function CPSwitch(step)
if _G.CanvaRunning or CP.painting or CP.conn then
PaintStatus:Set("Stop the canvas first")
return
end
local n = #CP.list
if n < 2 then
PaintStatus:Set(CP.tag() .. "No other canvas saved")
return
end
CP.snapshot()
local i = CP.index + step
if i > n then
i = 1
elseif i < 1 then
i = n
end
CP.load(i)
CP.rescan()
end
__x(function()
Canvas:AddButton({
Name = "Next Canvas",
Info = "Switches to the next saved canvas",
Callback = function()
CPSwitch(1)
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Previous Canvas",
Info = "Switches to the previous saved canvas",
Callback = function()
CPSwitch(-1)
end
})
end)
local function CPColorAt(px, py)
if CP.white then
return Color3.fromRGB(255, 255, 255)
end
local u, v
if CP.axis == "Z" then
u = (CP.H - 1 - py + 0.5) / CP.H
v = (CP.W - 1 - px + 0.5) / CP.W
else
u = (px + 0.5) / CP.W
v = (CP.H - 1 - py + 0.5) / CP.H
end
if CP.mirror then
u = 1 - u
end
local col = math.clamp(math.floor(u * CP.jw) + 1, 1, CP.jw)
local row = math.clamp(math.floor(v * CP.jh) + 1, 1, CP.jh)
local hex = CP.pixels[row] and CP.pixels[row][col]
if type(hex) ~= "string" then
return nil
end
local r, g, b = hex:match("^#?(%x%x)(%x%x)(%x%x)$")
if not r then
return nil
end
return Color3.fromRGB(tonumber(r,16), tonumber(g,16), tonumber(b,16))
end
local function CPLoadJson(text)
local ok, data = pcall(function()
return game:GetService("HttpService"):JSONDecode(text)
end)
if not ok or type(data) ~= "table"
or not tonumber(data.width) or not tonumber(data.height) then
return false
end
local frames = data.pixels and {data.pixels}
if type(data.frames) == "table" and #data.frames > 0 then
frames = data.frames
end
if type(frames) ~= "table" or type(frames[1]) ~= "table" then
return false
end
CP.frames = frames
CP.frame = 1
CP.fps = math.clamp(tonumber(data.fps) or 8, 1, 30)
CP.pixels = frames[1]
CP.jw = tonumber(data.width)
CP.jh = tonumber(data.height)
return true
end
local function CPSetFrame(i)
CP.frame = i
CP.pixels = CP.frames[i]
end
local function CPFrameTag()
if CP.frames and #CP.frames > 1 then
return "Frame " .. CP.frame .. "/" .. #CP.frames .. " "
end
return ""
end
local function CPPrepare(skipJson)
if CP.painting then
return false
end
CP.rescan()
if CP.count == 0 then
PaintStatus:Set("Build the canvas first (Start Canvas)")
return false
end
if CP.textMode then
return CP.pixels ~= nil
end
if skipJson then
return true
end
local text = CP.overrideText or PixelJson:Get():gsub("^%s+", ""):gsub("%s+$", "")
if text:sub(1, 1) ~= "{" and text ~= "" and isfile and isfile(text) then
text = readfile(text)
end
if text ~= CP.jsonText then
if not CPLoadJson(text) then
PaintStatus:Set("Invalid JSON")
return false
end
CP.jsonText = text
CP.painted = {}
if CP.jw ~= CP.W or CP.jh ~= CP.H then
PaintStatus:Set("Warning: JSON " .. CP.jw .. "x" .. CP.jh .. " vs canvas " .. CP.W .. "x" .. CP.H .. " (will be fitted)")
task.wait(1.2)
end
end
if not CP.pixels then
PaintStatus:Set("Invalid JSON")
return false
end
return true
end
local function CPSame(a, b)
return math.abs(a.R - b.R) * 255 < 2
and math.abs(a.G - b.G) * 255 < 2
and math.abs(a.B - b.B) * 255 < 2
end
local function CPSortList(list)
table.sort(list, function(a, b)
if a.py ~= b.py then
return a.py < b.py
end
return a.px < b.px
end)
end
local function CPBuildListBucket()
local list = {}
for k, brick in pairs(CP.bricks) do
if brick.Parent then
local px, py = k:match("^(%-?%d+):(%-?%d+)$")
local color = CPColorAt(tonumber(px), tonumber(py))
if color and CP.painted[k] ~= color then
list[#list + 1] = {k = k, brick = brick, color = color, px = tonumber(px), py = tonumber(py)}
end
end
end
CPSortList(list)
return list
end
local function CPBuildList(ignoreTries)
local list = {}
for k, brick in pairs(CP.bricks) do
if brick.Parent then
local px, py = k:match("^(%-?%d+):(%-?%d+)$")
local color = CPColorAt(tonumber(px), tonumber(py))
if color and not CPSame(brick.Color, color)
and (ignoreTries or (CP.tries[k] or 0) < 4) then
list[#list + 1] = {k = k, brick = brick, color = color, px = tonumber(px), py = tonumber(py)}
end
end
end
CPSortList(list)
return list
end
local function CPPaintFast(root, remote)
local list = CPBuildListBucket()
local total = #list
local done = 0
local inflight = 0
for _, item in ipairs(list) do
if not CP.painting or not root.Parent then
break
end
while inflight >= 20 do
task.wait()
end
inflight += 1
task.spawn(function()
local ok = pcall(function()
remote:InvokeServer("PaintPart", {
Part = item.brick,
Color = item.color,
Position = root.Position,
CFrame = root.CFrame
})
end)
if ok then
CP.painted[item.k] = item.color
end
done += 1
inflight -= 1
end)
if done % 10 == 0 then
PaintStatus:Set(CPFrameTag() .. "Painting " .. done .. "/" .. total)
end
end
while inflight > 0 do
task.wait()
end
return done, total
end
__x(function()
CP.paintFar = function(root, event, list, label)
local total = #list
local done = 0
local MAX_ATTEMPTS = 4
for _, item in ipairs(list) do
if not CP.painting or not root.Parent or not item.brick.Parent then
break
end
local attempt = 0
local ok = false
repeat
attempt += 1
event:FireServer(item.brick, Enum.NormalId.Back, root.Position, "color", item.color, "smooth", "")
CP.tries[item.k] = (CP.tries[item.k] or 0) + 1
task.wait(0.05)
ok = item.brick.Parent and CPSame(item.brick.Color, item.color)
until ok or attempt >= MAX_ATTEMPTS or not CP.painting or not root.Parent or not item.brick.Parent
if ok then
CP.painted[item.k] = item.color
end
done += 1
if done % 5 == 0 then
PaintStatus:Set(CPFrameTag() .. label .. " " .. done .. "/" .. total)
end
end
end
end)
local function CPRun(white, play)
CP.white = false
if not CPPrepare(white) then
return
end
CP.painting = true
task.spawn(function()
local lp = game:GetService("Players").LocalPlayer
local char = lp.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local useTool = CP.method == "tool"
local toolName = useTool and "Paint" or "PaintBucket"
local tool = (char and char:FindFirstChild(toolName))
or lp.Backpack:FindFirstChild(toolName)
if not (root and tool) then
CP.painting = false
PaintStatus:Set((useTool and "Paint tool" or "PaintBucket") .. " not found")
return
end
if tool.Parent ~= char then
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then
hum:EquipTool(tool)
else
tool.Parent = char
end
task.wait(0.4)
end
local remote
if useTool then
local sc = tool:WaitForChild("Script", 5)
remote = sc and sc:WaitForChild("Event", 5)
else
local rem = tool:WaitForChild("Remotes", 5)
remote = rem and rem:WaitForChild("ServerControls", 5)
end
if not remote then
CP.painting = false
PaintStatus:Set("Remote not found")
return
end
CP.white = white == true
local function paintList(list, label)
CP.paintFar(root, remote, list, label)
end
local loop = play and CP.frames and #CP.frames > 1
local done, total, missing = 0, 0, 0
repeat
if useTool then
CP.tries = {}
local list = CPBuildList()
PaintStatus:Set(CPFrameTag() .. "Painting 0/" .. #list)
if #list > 0 then
paintList(list, "Painting")
end
local pass = 0
while CP.painting and root.Parent and pass < 8 do
task.wait(0.8)
list = CPBuildList()
if #list == 0 then
break
end
pass += 1
paintList(list, "Fix " .. pass)
end
missing = #CPBuildList(true)
else
done, total = CPPaintFast(root, remote)
end
if loop and CP.painting and root.Parent then
CPSetFrame(CP.frame % #CP.frames + 1)
task.wait(1 / CP.fps)
end
until not loop or not CP.painting or not root.Parent
local finished = CP.painting
CP.painting = false
CP.white = false
if white then
CP.painted = {}
end
if useTool then
PaintStatus:Set(CPFrameTag() .. (finished and "Painting done" or "Painting stopped") .. " - missing " .. missing)
else
PaintStatus:Set(CPFrameTag() .. (finished and "Painting done " or "Painting stopped ") .. done .. "/" .. total)
end
end)
end
__x(function()
Canvas:AddButton({
Name = "Paint Method",
Info = "Switches between the PaintBucket gear and the bkit Paint tool (paints from anywhere, verifying and repainting each block)",
Callback = function()
local nextMethod = { tool = "bucket", bucket = "tool" }
local names = {
tool = "Paint tool (bkit)",
bucket = "PaintBucket gear",
}
CP.method = nextMethod[CP.method] or "tool"
PaintStatus:Set(Lt("Paint method: ") .. Lt(names[CP.method]))
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Paint Canvas",
Info = "Paints the saved canvas bricks using the pasted JSON with the selected paint method",
Callback = function()
CPRun()
end
})
end)
__x(function()
do
local TEXT_FONT = {
A = {".###.", "#...#", "#...#", "#####", "#...#", "#...#", "#...#"},
B = {"####.", "#...#", "#...#", "####.", "#...#", "#...#", "####."},
C = {".###.", "#...#", "#....", "#....", "#....", "#...#", ".###."},
D = {"####.", "#...#", "#...#", "#...#", "#...#", "#...#", "####."},
E = {"#####", "#....", "#....", "####.", "#....", "#....", "#####"},
F = {"#####", "#....", "#....", "####.", "#....", "#....", "#...."},
G = {".###.", "#...#", "#....", "#.###", "#...#", "#...#", ".####"},
H = {"#...#", "#...#", "#...#", "#####", "#...#", "#...#", "#...#"},
I = {".###.", "..#..", "..#..", "..#..", "..#..", "..#..", ".###."},
J = {"..###", "...#.", "...#.", "...#.", "...#.", "#..#.", ".##.."},
K = {"#...#", "#..#.", "#.#..", "##...", "#.#..", "#..#.", "#...#"},
L = {"#....", "#....", "#....", "#....", "#....", "#....", "#####"},
M = {"#...#", "##.##", "#.#.#", "#.#.#", "#...#", "#...#", "#...#"},
N = {"#...#", "##..#", "#.#.#", "#..##", "#...#", "#...#", "#...#"},
O = {".###.", "#...#", "#...#", "#...#", "#...#", "#...#", ".###."},
P = {"####.", "#...#", "#...#", "####.", "#....", "#....", "#...."},
Q = {".###.", "#...#", "#...#", "#...#", "#.#.#", "#..#.", ".##.#"},
R = {"####.", "#...#", "#...#", "####.", "#.#..", "#..#.", "#...#"},
S = {".####", "#....", "#....", ".###.", "....#", "....#", "####."},
T = {"#####", "..#..", "..#..", "..#..", "..#..", "..#..", "..#.."},
U = {"#...#", "#...#", "#...#", "#...#", "#...#", "#...#", ".###."},
V = {"#...#", "#...#", "#...#", "#...#", "#...#", ".#.#.", "..#.."},
W = {"#...#", "#...#", "#...#", "#.#.#", "#.#.#", "##.##", "#...#"},
X = {"#...#", "#...#", ".#.#.", "..#..", ".#.#.", "#...#", "#...#"},
Y = {"#...#", "#...#", ".#.#.", "..#..", "..#..", "..#..", "..#.."},
Z = {"#####", "....#", "...#.", "..#..", ".#...", "#....", "#####"},
["0"] = {".###.", "#...#", "#..##", "#.#.#", "##..#", "#...#", ".###."},
["1"] = {"..#..", ".##..", "..#..", "..#..", "..#..", "..#..", ".###."},
["2"] = {".###.", "#...#", "....#", "...#.", "..#..", ".#...", "#####"},
["3"] = {"#####", "...#.", "..#..", "...#.", "....#", "#...#", ".###."},
["4"] = {"...#.", "..##.", ".#.#.", "#..#.", "#####", "...#.", "...#."},
["5"] = {"#####", "#....", "####.", "....#", "....#", "#...#", ".###."},
["6"] = {"..##.", ".#...", "#....", "####.", "#...#", "#...#", ".###."},
["7"] = {"#####", "....#", "...#.", "..#..", ".#...", ".#...", ".#..."},
["8"] = {".###.", "#...#", "#...#", ".###.", "#...#", "#...#", ".###."},
["9"] = {".###.", "#...#", "#...#", ".####", "....#", "...#.", ".##.."},
["?"] = {".###.", "#...#", "....#", "...#.", "..#..", ".....", "..#.."},
["!"] = {"..#..", "..#..", "..#..", "..#..", "..#..", ".....", "..#.."},
["."] = {".....", ".....", ".....", ".....", ".....", ".....", "..#.."},
[","] = {".....", ".....", ".....", ".....", "..#..", "..#..", ".#..."},
[":"] = {".....", "..#..", ".....", ".....", ".....", "..#..", "....."},
["-"] = {".....", ".....", ".....", "#####", ".....", ".....", "....."},
["+"] = {".....", "..#..", "..#..", "#####", "..#..", "..#..", "....."},
["/"] = {"....#", "...#.", "...#.", "..#..", ".#...", ".#...", "#...."},
["'"] = {"..#..", "..#..", ".....", ".....", ".....", ".....", "....."},
[" "] = {".....", ".....", ".....", ".....", ".....", ".....", "....."},
a = {".....", ".....", ".###.", "....#", ".####", "#...#", ".####"},
b = {"#....", "#....", "####.", "#...#", "#...#", "#...#", "####."},
c = {".....", ".....", ".###.", "#....", "#....", "#...#", ".###."},
d = {"....#", "....#", ".####", "#...#", "#...#", "#...#", ".####"},
e = {".....", ".....", ".###.", "#...#", "#####", "#....", ".###."},
f = {"..##.", ".#..#", ".#...", "####.", ".#...", ".#...", ".#..."},
g = {".....", ".####", "#...#", "#...#", ".####", "....#", ".###."},
h = {"#....", "#....", "####.", "#...#", "#...#", "#...#", "#...#"},
i = {"..#..", ".....", ".##..", "..#..", "..#..", "..#..", ".###."},
j = {"...#.", ".....", "..##.", "...#.", "...#.", "#..#.", ".##.."},
k = {"#....", "#....", "#..#.", "#.#..", "##...", "#.#..", "#..#."},
l = {".##..", "..#..", "..#..", "..#..", "..#..", "..#..", ".###."},
m = {".....", ".....", "##.#.", "#.#.#", "#.#.#", "#...#", "#...#"},
n = {".....", ".....", "####.", "#...#", "#...#", "#...#", "#...#"},
o = {".....", ".....", ".###.", "#...#", "#...#", "#...#", ".###."},
p = {".....", "####.", "#...#", "#...#", "####.", "#....", "#...."},
q = {".....", ".####", "#...#", "#...#", ".####", "....#", "....#"},
r = {".....", ".....", "#.##.", "##..#", "#....", "#....", "#...."},
s = {".....", ".....", ".####", "#....", ".###.", "....#", "####."},
t = {".#...", ".#...", "####.", ".#...", ".#...", ".#..#", "..##."},
u = {".....", ".....", "#...#", "#...#", "#...#", "#..##", ".##.#"},
v = {".....", ".....", "#...#", "#...#", "#...#", ".#.#.", "..#.."},
w = {".....", ".....", "#...#", "#...#", "#.#.#", "#.#.#", ".#.#."},
x = {".....", ".....", "#...#", ".#.#.", "..#..", ".#.#.", "#...#"},
y = {".....", "#...#", "#...#", ".####", "....#", "....#", ".###."},
z = {".....", ".....", "#####", "...#.", "..#..", ".#...", "#####"},
}
local SMALL_GLYPHS = {}
for key, rows in pairs(TEXT_FONT) do
local small = {}
for index, row in ipairs({1, 2, 4, 6, 7}) do
local bits = ""
for _, col in ipairs({1, 3, 5}) do
bits = bits .. rows[row]:sub(col, col)
end
small[index] = bits
end
SMALL_GLYPHS[key] = small
end
local FONTS = {
{glyphs = TEXT_FONT, w = 5, h = 7},
{glyphs = SMALL_GLYPHS, w = 3, h = 5},
}
local TextInput = Canvas:AddTextbox({
Placeholder = "Text to draw",
Info = "Text to paint as pixel art on the canvas. Keeps upper and lower case and shrinks the letters and uses several lines if it does not fit"
})
local function CPTextGrid(text, W, H)
local function wrap(font, scale)
local advance = font.w + 1
local maxChars = math.floor((W / scale + 1) / advance)
if maxChars < 1 then
return nil
end
local lines = {}
local cur = ""
for word in text:gmatch("%S+") do
local rest = word
while #rest > maxChars do
if cur ~= "" then
lines[#lines + 1] = cur
cur = ""
end
lines[#lines + 1] = rest:sub(1, maxChars)
rest = rest:sub(maxChars + 1)
end
if cur == "" then
cur = rest
elseif #cur + 1 + #rest <= maxChars then
cur = cur .. " " .. rest
else
lines[#lines + 1] = cur
cur = rest
end
end
if cur ~= "" then
lines[#lines + 1] = cur
end
return lines
end
local font = nil
local scale = 1
local best = nil
for _, candidate in ipairs(FONTS) do
for size = math.max(1, math.floor(H / candidate.h)), 1, -1 do
local lines = wrap(candidate, size)
if lines and #lines > 0 and (#lines * (candidate.h + 1) - 1) * size <= H then
font = candidate
scale = size
best = lines
break
end
end
if font then
break
end
end
local truncated = false
if not font then
font = FONTS[2]
scale = 1
best = wrap(font, 1) or {}
local maxLines = math.floor((H + 1) / (font.h + 1))
if #best > maxLines then
for index = #best, maxLines + 1, -1 do
best[index] = nil
end
truncated = true
end
end
local on = {}
local stride = (font.h + 1) * scale
local totalHeight = #best * stride - scale
local startY = math.floor((H - totalHeight) / 2)
for lineIndex, line in ipairs(best) do
local lineWidth = (#line * (font.w + 1) - 1) * scale
local startX = math.floor((W - lineWidth) / 2)
local top = startY + (lineIndex - 1) * stride
for index = 1, #line do
local ch = line:sub(index, index)
local rows = font.glyphs[ch] or font.glyphs["?"]
local originX = startX + (index - 1) * (font.w + 1) * scale
for row = 1, font.h do
local bits = rows[row]
for col = 1, font.w do
if bits:sub(col, col) == "#" then
for dy = 0, scale - 1 do
for dx = 0, scale - 1 do
local px = originX + (col - 1) * scale + dx
local py = top + (row - 1) * scale + dy
if px >= 0 and px < W and py >= 0 and py < H then
on[py] = on[py] or {}
on[py][px] = true
end
end
end
end
end
end
end
end
local pixels = {}
for row = 1, H do
local line = {}
local marks = on[row - 1]
for col = 1, W do
line[col] = (marks and marks[col - 1]) and "#000000" or "#ffffff"
end
pixels[row] = line
end
return pixels, scale, #best, truncated, font.w .. "x" .. font.h
end
local ACCENT_FOLD = {
["á"]="a", ["é"]="e", ["í"]="i", ["ó"]="o", ["ú"]="u", ["ü"]="u", ["ñ"]="n", ["ç"]="c",
["à"]="a", ["è"]="e", ["ì"]="i", ["ò"]="o", ["ù"]="u", ["â"]="a", ["ê"]="e", ["î"]="i", ["ô"]="o", ["û"]="u",
["ã"]="a", ["õ"]="o", ["ä"]="a", ["ë"]="e", ["ï"]="i", ["ö"]="o",
["Á"]="A", ["É"]="E", ["Í"]="I", ["Ó"]="O", ["Ú"]="U", ["Ü"]="U", ["Ñ"]="N", ["Ç"]="C",
["À"]="A", ["È"]="E", ["Ì"]="I", ["Ò"]="O", ["Ù"]="U", ["Â"]="A", ["Ê"]="E", ["Î"]="I", ["Ô"]="O", ["Û"]="U",
["Ã"]="A", ["Õ"]="O", ["Ä"]="A", ["Ë"]="E", ["Ï"]="I", ["Ö"]="O",
["¡"]="!", ["¿"]="?", ["´"]="'", ["“"]='"', ["”"]='"', ["’"]="'", ["‘"]="'",
}
local function foldText(s)
for from, to in pairs(ACCENT_FOLD) do
s = s:gsub(from, to)
end
return s
end
local function CPPaintText()
if CP.painting then
PaintStatus:Set("Stop painting first")
return
end
CP.rescan()
if CP.count == 0 then
PaintStatus:Set("Build the canvas first (Start Canvas)")
return
end
local text = foldText(TextInput:Get() or "")
text = text:gsub("^%s+", ""):gsub("%s+$", "")
if text == "" then
PaintStatus:Set("Write a text first")
return
end
local imageW, imageH = CP.W, CP.H
if CP.axis == "Z" then
imageW, imageH = CP.H, CP.W
end
local pixels, scale, lines, truncated, fontName = CPTextGrid(text, imageW, imageH)
CP.pixels = pixels
CP.jw = imageW
CP.jh = imageH
CP.frames = { pixels }
CP.frame = 1
CP.painted = {}
CP.textMode = true
CPRun()
CP.textMode = false
if not CP.painting then
return
end
PaintStatus:Set(string.format(
"Text: %d line(s), scale %d, font %s%s",
lines,
scale,
fontName,
truncated and " (cut, text too long for the canvas)" or ""
))
end
Canvas:AddButton({
Name = "Paint Text",
Info = "Draws the text above as pixel art fitted to the canvas, with smaller letters and several lines if needed, keeping upper and lower case, then paints it",
Callback = CPPaintText
})
end
end)
local function CPStep(step)
if CP.painting then
PaintStatus:Set("Stop painting first")
return
end
if not CPPrepare() then
return
end
local n = #CP.frames
if n < 2 then
PaintStatus:Set("The JSON has only one frame")
return
end
CPSetFrame((CP.frame - 1 + step) % n + 1)
CPRun(false)
end
__x(function()
Canvas:AddButton({
Name = "Next Frame",
Info = "Paints the next frame of the animation using the selected paint method",
Callback = function()
CPStep(1)
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Previous Frame",
Info = "Paints the previous frame of the animation using the selected paint method",
Callback = function()
CPStep(-1)
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Play Animation",
Info = "Paints every frame in a loop using the fps from the JSON until you press Stop Paint",
Callback = function()
CPRun(false, true)
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Clear Canvas",
Info = "Paints the whole saved canvas white using the selected paint method",
Callback = function()
CPRun(true)
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Stop Paint",
Info = "Stops painting and keeps the saved bricks and what is already painted",
Callback = function()
CP.painting = false
end
})
end)
__x(function()
Canvas:AddButton({
Name = "Mirror Image",
Info = "Flips the image horizontally if it comes out reversed",
Callback = function()
CP.mirror = not CP.mirror
CP.painted = {}
PaintStatus:Set("Mirror: " .. tostring(CP.mirror))
end
})
end)
local _AB
__x(function()
_AB = {}
_G.LegacyAutoBuild = _AB
end)
__x(function()
Building67:AddTextbox({
Name = "Save Name",
Placeholder = "Enter build name to save...",
Text = "",
Callback = function(text)
_AB.currentSaveName = text
end
})
end)
__x(function()
Building67:AddButton({
Name = "SAVE BUILD",
Info = "Saves current bricks with the name entered above",
Callback = function()
if _AB.doSave then _AB.doSave(_AB.currentSaveName or "") end
end
})
end)
__x(function()
local targetPlayer = ""
Building67:AddTextbox({
Placeholder = "Player name whose build to save",
Info = "Exact name of a player in this server. Their placed bricks get saved as a build",
Callback = function(t) targetPlayer = t or "" end,
})
Building67:AddButton({
Name = "SAVE PLAYER BUILD",
Info = "Saves the exact build that the named player has placed in this server, into TCOLSaves",
Callback = function()
local name = tostring(targetPlayer):gsub("^%s+", ""):gsub("%s+$", "")
if name == "" then
return
end
local folder = workspace:FindFirstChild("Bricks")
local src = folder and folder:FindFirstChild(name)
if not src then
local okP, plr = pcall(function() return game:GetService("Players"):FindFirstChild(name) end)
src = okP and plr and folder and folder:FindFirstChild(plr.Name)
end
if not src then
pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Player build", Text = "No bricks found for " .. name, Duration = 5}) end)
return
end
local builddata = {}
for _, v in ipairs(src:GetChildren()) do
if v:IsA("BasePart") then
table.insert(builddata, _AB.saveblock(v))
end
end
if #builddata == 0 then return end
local base = _AB.validate(name .. "_build")
if not _AB.savebuildnames[base] then _AB.savebuildnames[base] = 0 end
_AB.savebuildnames[base] = _AB.savebuildnames[base] + 1
local savename = base
if _AB.savebuildnames[base] > 1 then savename = base .. tostring(_AB.savebuildnames[base]) end
writefile("TCOLSaves/" .. savename .. ".json", HttpService:JSONEncode(builddata))
_AB.refreshBuilds()
end,
})
end)
__x(function()
local HttpService = game:GetService("HttpService")
local LP = game:GetService("Players").LocalPlayer
local AG = {
snapAuto = false,
detectAuto = false,
snapEvery = 300,
detectEvery = 30,
nextId = 0,
versions = {},
lastCount = {},
lastAlert = 0,
restoring = false,
mass = 20,
}
local targetOwner = LP.Name
local targetVersion = nil
local AGgroup = NS:AddGroup({Name = "Anti-Grief", Info = "One button per version: saves every builder's bricks in this server. Versions only last while you stay in this server", Side = "Right"})
local statusLbl = AGgroup:AddLabel("Anti-Grief: idle")
local function setStatus(t)
pcall(function() statusLbl:Set(t) end)
end
local function notifyAll(title, text)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {Title = title, Text = text, Duration = 8})
end)
end
local function keyOf(p)
return math.round(p.X * 2) .. ":" .. math.round(p.Y * 2) .. ":" .. math.round(p.Z * 2)
end
local function ownerFolder(name)
local root = workspace:FindFirstChild("Bricks")
return root and root:FindFirstChild(name)
end
local lastReadFails = 0
local function readBlocks(folder)
local out = {}
lastReadFails = 0
if not folder then return out end
for _, obj in ipairs(folder:GetDescendants()) do
if obj:IsA("BasePart") then
local ok, rec = pcall(_AB.saveblock, obj)
if ok and rec then
out[#out + 1] = rec
else
lastReadFails += 1
end
end
end
return out
end
local function recPos(rec)
local p = rec.p or rec.pos
if type(p) == "table" and #p >= 3 then
return Vector3.new(p[1], p[2], p[3])
end
return nil
end
local function keyMap(blocks)
local set = {}
for _, rec in ipairs(blocks) do
local pos = recPos(rec)
if pos then set[keyOf(pos)] = rec end
end
return set
end
local function addVersionButton(id)
AGgroup:AddButton({
Name = "Version " .. id,
Info = "Selects version " .. id .. " for CHECK / RESTORE. Created by a snapshot",
Callback = function()
if AG.versions[id] then
targetVersion = id
setStatus("Anti-Grief: version " .. id .. " selected (" .. AG.versions[id].bricks .. " bricks)")
end
end,
})
end
-- ===== per-server persistence on this device =====
-- LegacyService/Snapshots/<JobId>/index.json and v<id>.json
-- a server's versions are read back when you come to the same JobId again
local SNAP_ROOT = "LegacyService/Snapshots"
local function ensureFolder(path)
pcall(function()
if makefolder and not (isfolder and isfolder(path)) then
makefolder(path)
end
end)
end
local function serverDir(jobId)
return SNAP_ROOT .. "/" .. tostring(jobId)
end
local function saveVersionFile(id)
local v = AG.versions[id]
if not v or not writefile then return false end
ensureFolder("LegacyService")
ensureFolder(SNAP_ROOT)
local dir = serverDir(game.JobId)
ensureFolder(dir)
local ok = pcall(writefile, dir .. "/v" .. id .. ".json", HttpService:JSONEncode({
id = id, time = v.time, owners = v.owners, bricks = v.bricks, data = v.data,
}))
if not ok then return false end
local index = {}
for vid, ver in pairs(AG.versions) do
index[#index + 1] = {id = vid, time = ver.time, owners = ver.owners, bricks = ver.bricks}
end
table.sort(index, function(a, b) return a.id < b.id end)
pcall(writefile, dir .. "/index.json", HttpService:JSONEncode(index))
return true
end
local function readFileSafe(path)
if not (isfile and readfile and isfile(path)) then return nil end
local ok, txt = pcall(readfile, path)
return ok and txt or nil
end
local function loadSavedForThisServer()
local dir = serverDir(game.JobId)
local idxTxt = readFileSafe(dir .. "/index.json")
if not idxTxt then return 0 end
local okI, index = pcall(function() return HttpService:JSONDecode(idxTxt) end)
if not okI or type(index) ~= "table" then return 0 end
local loaded = 0
for _, entry in ipairs(index) do
local txt = readFileSafe(dir .. "/v" .. tostring(entry.id) .. ".json")
local okV, ver = pcall(function() return txt and HttpService:JSONDecode(txt) end)
if okV and type(ver) == "table" and type(ver.data) == "table" then
AG.versions[entry.id] = {time = ver.time, data = ver.data, owners = ver.owners, bricks = ver.bricks}
AG.nextId = math.max(AG.nextId, entry.id)
addVersionButton(entry.id)
targetVersion = entry.id
loaded += 1
end
end
return loaded
end
local function listSavedServers()
local out = {}
if not (listfiles and isfolder and isfolder(SNAP_ROOT)) then return out end
local ok, paths = pcall(listfiles, SNAP_ROOT)
if not ok or type(paths) ~= "table" then return out end
for _, p in ipairs(paths) do
local jobId = tostring(p):match("([^/\\]+)$")
local idxTxt = jobId and readFileSafe(serverDir(jobId) .. "/index.json")
if idxTxt then
local okI, index = pcall(function() return HttpService:JSONDecode(idxTxt) end)
if okI and type(index) == "table" then
out[#out + 1] = {jobId = jobId, versions = #index}
end
end
end
return out
end
-- every snapshot creates the next version (one button each)
local function captureVersion(n)
local root = workspace:FindFirstChild("Bricks")
if not root then return 0, 0 end
local data, owners, bricks, fails = {}, 0, 0, 0
local loose = {}
for _, f in ipairs(root:GetChildren()) do
if f:IsA("BasePart") then
local ok, rec = pcall(_AB.saveblock, f)
if ok and rec then loose[#loose + 1] = rec else fails += 1 end
else
local blocks = readBlocks(f)
fails += lastReadFails
if f:IsA("Model") and f.Name == "Brick" then
for _, rec in ipairs(blocks) do loose[#loose + 1] = rec end
elseif #blocks > 0 then
data[f.Name] = blocks
owners += 1
bricks += #blocks
AG.lastCount[f.Name] = #blocks
end
end
end
if #loose > 0 then
data["_loose"] = loose
owners += 1
bricks += #loose
AG.lastCount["_loose"] = #loose
end
for _, f in ipairs({}) do
local blocks = {}
if #blocks > 0 then
data[f.Name] = blocks
owners += 1
bricks += #blocks
AG.lastCount[f.Name] = #blocks
end
end
AG.nextId = AG.nextId + 1
local id = AG.nextId
AG.versions[id] = {time = os.time(), data = data, owners = owners, bricks = bricks}
targetVersion = id
addVersionButton(id)
pcall(saveVersionFile, id)
return owners, bricks, fails, id
end
local function getSnap(owner, n)
local v = AG.versions[n]
if not v or not v.data[owner] then return nil end
return {blocks = v.data[owner], time = v.time}
end
local function missingFor(owner, n)
local snap = getSnap(owner, n)
if not snap then return nil end
local present = keyMap(readBlocks(ownerFolder(owner)))
for k, v in pairs(keyMap(readBlocks(ownerFolder(LP.Name)))) do
present[k] = v
end
local miss, seen = {}, {}
for _, rec in ipairs(snap.blocks) do
local pos = recPos(rec)
local k = pos and keyOf(pos)
if k and not present[k] and not seen[k] then
seen[k] = true
miss[#miss + 1] = rec
end
end
return miss, #snap.blocks
end
local function collectServerMissing(n)
local v = AG.versions[n]
if not v then return {}, 0, 0 end
local all, owners, total = {}, 0, 0
for owner in pairs(v.data) do
owners += 1
local miss, count = missingFor(owner, n)
total += count
for _, rec in ipairs(miss or {}) do all[#all + 1] = rec end
end
return all, owners, total
end
local function getPaintRemote()
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not (char and hrp) then return nil end
local tool = char:FindFirstChild("Paint") or (LP.Backpack and LP.Backpack:FindFirstChild("Paint"))
if not tool then return nil end
if tool.Parent ~= char then
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then hum:EquipTool(tool) else tool.Parent = char end
task.wait(0.4)
end
local sc = tool:WaitForChild("Script", 5)
return sc and sc:WaitForChild("Event", 5), hrp
end
local function sameColor(a, b)
return math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B) < 0.02
end
local MAX_REPAINT_TRIES = 12
local function matchesMat(part, want)
return part.Material.Name:lower() == want:lower()
end
-- paint -> wait -> verify against the brick itself -> paint again, until it matches or we run out of tries
local function repaintUntilSame(remote, part, check, fire)
for try = 1, MAX_REPAINT_TRIES do
if check() then return try - 1 end
if AG.restoring or not part.Parent then return nil end
pcall(fire)
task.wait(0.12)
end
return check() and MAX_REPAINT_TRIES or nil
end
local function ownerParts(owner)
local root = workspace:FindFirstChild("Bricks")
if not root then return {} end
local out = {}
if owner == "_loose" then
for _, c in ipairs(root:GetChildren()) do
if c:IsA("BasePart") then
out[#out + 1] = c
elseif c:IsA("Model") and c.Name == "Brick" then
for _, d in ipairs(c:GetDescendants()) do out[#out + 1] = d end
end
end
return out
end
local f = root:FindFirstChild(owner)
if f then
for _, d in ipairs(f:GetDescendants()) do out[#out + 1] = d end
end
return out
end
-- repaints the given owners' bricks (any builder, not just yours) using the snapshot of version n.
-- every brick is verified against itself after each try, up to MAX_REPAINT_TRIES
local function repaintAppearance(ownerList, n)
local remote, hrp = getPaintRemote()
if not remote or not hrp then return 0, 0 end
local fixed, failed = 0, 0
for _, owner in ipairs(ownerList) do
local snap = getSnap(owner, n)
if snap then
local byKey = keyMap(snap.blocks)
for _, part in ipairs(ownerParts(owner)) do
if part:IsA("BasePart") and not AG.restoring then
local rec = byKey[keyOf(part.Position)]
if rec then
local wantMat = rec.m or rec.mat
local c = rec.c or rec.color
local wantColor = (type(c) == "table" and #c >= 3) and Color3.fromRGB(c[1], c[2], c[3]) or nil
if type(wantMat) == "string" and wantMat ~= "" and not matchesMat(part, wantMat) then
local tries = repaintUntilSame(remote, part,
function() return matchesMat(part, wantMat) end,
function() remote:FireServer(part, Enum.NormalId.Top, hrp.Position, "material", nil, wantMat:lower(), "") end)
if tries then fixed += 1 else failed += 1 end
setStatus("Anti-Grief: " .. fixed .. " fixed, " .. failed .. " failed")
end
if wantColor and not sameColor(part.Color, wantColor) then
local tries = repaintUntilSame(remote, part,
function() return sameColor(part.Color, wantColor) end,
function() remote:FireServer(part, Enum.NormalId.Top, hrp.Position, "color", wantColor, "smooth", "") end)
if tries then fixed += 1 else failed += 1 end
setStatus("Anti-Grief: " .. fixed .. " fixed, " .. failed .. " failed")
end
end
end
end
end
end
return fixed, failed
end
local function restoreBlocks(miss)
if AG.restoring then return end
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local tool = char and (char:FindFirstChild("Build") or (LP.Backpack and LP.Backpack:FindFirstChild("Build")))
if not hrp or not tool then
setStatus("Anti-Grief: equip the Build tool first")
return
end
if tool.Parent ~= char then tool.Parent = char end
AG.restoring = true
table.sort(miss, function(a, b)
local pa, pb = recPos(a), recPos(b)
if pa.Y ~= pb.Y then return pa.Y < pb.Y end
if pa.X ~= pb.X then return pa.X < pb.X end
return pa.Z < pb.Z
end)
local done = 0
for _, rec in ipairs(miss) do
if not AG.restoring or _AB.stopped then break end
local pos = recPos(rec)
local color = Color3.fromRGB(table.unpack(rec.c or rec.color or {255, 255, 255}))
local sz = rec.s or rec.size
local bsize = (type(sz) == "table" and #sz >= 3) and Vector3.new(sz[1], sz[2], sz[3]) or nil
local ok = pcall(_AB.buildblock, pos, rec.m or rec.mat, color, nil, bsize, nil, rec.o or rec.origmat, rec.sp or rec.sprayed, rec.a or rec.anchored, rec.cc or rec.collide)
if ok then done += 1 end
setStatus("Anti-Grief: rebuilding " .. done .. "/" .. #miss)
task.wait(_AB.buildSpeed or 0.05)
end
AG.restoring = false
setStatus("Anti-Grief: rebuilt " .. done .. " of " .. #miss .. " bricks")
end
local function checkAll()
local root = workspace:FindFirstChild("Bricks")
if not root then return end
for owner, last in pairs(AG.lastCount) do
local folder = root:FindFirstChild(owner)
local now = folder and #readBlocks(folder) or 0
local lost = last - now
if lost >= AG.mass and os.time() - AG.lastAlert > 60 then
AG.lastAlert = os.time()
local msg = tostring(lost) .. " bricks of " .. owner .. " disappeared"
notifyAll("Anti-Grief", msg)
pcall(function()
local ch = game:GetService("TextChatService").TextChannels:FindFirstChild("RBXGeneral")
if ch then ch:SendAsync("[Anti-Grief] " .. msg) end
end)
end
AG.lastCount[owner] = now
end
end
local function saveSlot()
local owners, bricks, fails, id = captureVersion()
local extra = fails > 0 and (" (" .. fails .. " unreadable)") or ""
setStatus("Anti-Grief: version " .. id .. " created, " .. bricks .. " bricks from " .. owners .. " builders" .. extra)
end
AGgroup:AddToggle({
Name = "Auto Snapshot (new version every 5 min)",
Info = "Creates a new version of the whole server every 5 minutes, with its own button",
Default = false,
Callback = function(v)
AG.snapAuto = v
if v then
task.spawn(function()
while AG.snapAuto do
saveSlot()
local t0 = os.time()
while AG.snapAuto and os.time() - t0 < AG.snapEvery do task.wait(1) end
end
end)
end
end,
})
AGgroup:AddToggle({
Name = "Auto Detect (griefing alerts)",
Info = "Checks every 30 seconds and alerts when a builder loses many bricks at once",
Default = false,
Callback = function(v)
AG.detectAuto = v
if v then
task.spawn(function()
while AG.detectAuto do
checkAll()
task.wait(AG.detectEvery)
end
end)
end
end,
})
AGgroup:AddButton({
Name = "SNAPSHOT NOW (new version)",
Info = "Creates a new version of the whole server, with its own button below. Lost when you leave this server",
Callback = function() saveSlot() end,
})
local ownerBox = AGgroup:AddTextbox({
Placeholder = "Owner to restore (empty = you)",
Info = "Whose saved version to use. Restores always land in YOUR bricks",
Callback = function(t)
local v = tostring(t or ""):gsub("^%s+", ""):gsub("%s+$", "")
targetOwner = v ~= "" and v or LP.Name
end,
})

AGgroup:AddButton({
Name = "CHECK VERSION",
Info = "Compares your current bricks with the chosen version and reports what is missing",
Callback = function()
if not targetVersion then setStatus("Anti-Grief: create a snapshot first") return end
local miss, total = missingFor(targetOwner, targetVersion)
if not miss then
setStatus("Anti-Grief: " .. (targetVersion and ("version " .. targetVersion) or "no version selected") .. " has no data for " .. targetOwner)
return
end
setStatus("Anti-Grief: " .. #miss .. " of " .. total .. " bricks missing in version " .. targetVersion)
end,
})
AGgroup:AddButton({
Name = "RESTORE VERSION",
Info = "Rebuilds the missing bricks of this owner's version and repaints their color and material",
Callback = function()
if not targetVersion then setStatus("Anti-Grief: create a snapshot first") return end
local miss = missingFor(targetOwner, targetVersion)
if not miss then
setStatus("Anti-Grief: " .. (targetVersion and ("version " .. targetVersion) or "no version selected") .. " has no data for " .. targetOwner)
return
end
task.spawn(function()
if #miss > 0 then restoreBlocks(miss) end
local fixed = repaintAppearance({targetOwner}, targetVersion)
setStatus("Anti-Grief: restore done, " .. fixed .. " color/material fixes")
end)
end,
})
AGgroup:AddButton({
Name = "RESTORE SERVER",
Info = "Rebuilds the missing bricks of EVERY builder in this version (into your bricks) and repaints your color and material",
Callback = function()
if not targetVersion then setStatus("Anti-Grief: create a snapshot first") return end
local all, owners = collectServerMissing(targetVersion)
if owners == 0 then
setStatus("Anti-Grief: version " .. targetVersion .. " is empty")
return
end
task.spawn(function()
if #all > 0 then
setStatus("Anti-Grief: " .. #all .. " missing bricks across " .. owners .. " builders")
restoreBlocks(all)
end
local owners = {}
for owner in pairs(AG.versions[targetVersion] and AG.versions[targetVersion].data or {}) do
owners[#owners + 1] = owner
end
local fixed, failed = repaintAppearance(owners, targetVersion)
setStatus("Anti-Grief: server restore done, " .. #all .. " bricks rebuilt, " .. fixed .. " fixed, " .. failed .. " could not be verified")
end)
end,
})
AGgroup:AddButton({
Name = "FIX APPEARANCE ONLY",
Info = "Repaints only the color and material of bricks that changed, without rebuilding anything",
Callback = function()
task.spawn(function()
if not targetVersion then setStatus("Anti-Grief: create a snapshot first") return end
local fixed, failed = repaintAppearance({targetOwner}, targetVersion)
setStatus("Anti-Grief: " .. fixed .. " fixed, " .. failed .. " could not be verified")
end)
end,
})
AGgroup:AddButton({
Name = "STOP RESTORE",
Info = "Stops a restore in progress",
Callback = function() AG.restoring = false end,
})
local restored = loadSavedForThisServer()
if restored > 0 then
setStatus("Anti-Grief: loaded " .. restored .. " saved versions of this server")
end
AGgroup:AddButton({
Name = "SHOW SAVED SERVERS",
Info = "Lists every server that has saved versions on this device (by JobId) and how many",
Callback = function()
local list = listSavedServers()
if #list == 0 then
setStatus("Anti-Grief: no saved servers on this device yet")
return
end
local parts = {}
for _, sv in ipairs(list) do
parts[#parts + 1] = string.sub(sv.jobId, 1, 8) .. " (" .. sv.versions .. ")"
end
setStatus("Anti-Grief saved servers: " .. table.concat(parts, ", "))
end,
})
end)
__x(function()
Building67:AddButton({
Name = "EXPORT SELECTED",
Info = "Copies selected build JSON to clipboard",
Callback = function()
if _AB.doExport then _AB.doExport() end
end
})
end)
__x(function()
Building67:AddButton({
Name = "IMPORT JSON",
Info = "Opens window to paste and import JSON",
Callback = function()
if _AB.doImport then _AB.doImport() end
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Server Mode Save",
Info = "ON: Scans all server models. OFF: Only your local bricks.",
Default = false,
Callback = function(value)
_AB.saveMode = value and "server" or "local"
end
})
end)
__x(function()
Building67:AddButton({
Name = "REFRESH BUILDS LIST",
Info = "Reloads saved builds creating dynamic buttons",
Callback = function()
if _AB.refreshBuilds then _AB.refreshBuilds() end
end
})
end)
__x(function()
Building67:AddButton({
Name = "LOAD SELECTED BUILD",
Info = "Starts building the last clicked build from list",
Callback = function()
if _AB.loadSelected then _AB.loadSelected() end
end
})
end)
__x(function()
Building67:AddButton({
Name = "STOP AUTOBUILD",
Info = "Stops current loading process immediately",
Callback = function()
_AB.stopped = true
end
})
end)
__x(function()
_AB.statusLabel = Building67:AddLabel("Auto Build: idle")
end)
__x(function()
_AB.bottomUp = true
end)
__x(function()
_AB.skipExisting = true
end)
__x(function()
_AB.verify = true
end)
__x(function()
_AB.sideStack = true
end)
__x(function()
_AB.shapeNear = true
end)
__x(function()
_AB.shapeReach = 9
end)
__x(function()
Building67:AddToggle({
Name = "Side Stacking",
Info = "When a block has the same size as an already built one and touches it, builds it on the side of that block so the size and properties are copied. Turns itself off if the server does not accept it",
Default = true,
Callback = function(value)
_AB.sideStack = value
_AB.sideBroken = false
_AB.sideFails = 0
_AB.sideBad = 0
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Approach Shape Faces",
Info = "Moves next to the face being shaped so long blocks never go out of reach",
Default = true,
Callback = function(value)
_AB.shapeNear = value
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Bottom-Up Order",
Info = "Builds the layers from the bottom up so every block has support",
Default = true,
Callback = function(value)
_AB.bottomUp = value
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Skip Existing Bricks",
Info = "Does not rebuild standard bricks that are already in place",
Default = true,
Callback = function(value)
_AB.skipExisting = value
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Verify and Repair",
Info = "After building, checks for missing standard bricks and places them again",
Default = true,
Callback = function(value)
_AB.verify = value
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Teleport While Building",
Default = true,
Callback = function(value)
_AB.tp = value
end
})
end)
__x(function()
_AB.buildMethod = "normal"
_AB.buildReach = 15
local BuildMethodStatus = Building67:AddLabel("Build method: Normal")
Building67:AddButton({
Name = "Build Method",
Info = "Normal teleports to every block. Aura stays put and builds any block already within reach, only moving when needed",
Callback = function()
_AB.buildMethod = _AB.buildMethod == "normal" and "aura" or "normal"
BuildMethodStatus:Set("Build method: " .. (_AB.buildMethod == "aura" and "Aura (stand and build nearby)" or "Normal"))
end
})
end)
__x(function()
Building67:AddToggle({
Name = "Apply Colors",
Default = true,
Callback = function(value)
_AB.colorbool = value
end
})
end)
__x(function()
Building67:AddSlider({
Name = "Build Speed",
Min = 0.01,
Max = 5,
Step = 0.01,
Default = 0.1,
Callback = function(value)
_AB.buildSpeed = value
end
})
end)
__x(function()
Building67:AddSlider({
Name = "Resize Wait",
Min = 0.01,
Max = 5,
Step = 0.01,
Default = 0.4,
Callback = function(value)
_AB.resizewait = value
end
})
end)
__x(function()
Building67:AddSlider({
Name = "History Max",
Min = 10,
Max = 1000,
Step = 10,
Default = 400,
Callback = function(value)
_AB.historymax = math.floor(value)
end
})
end)
__x(function()
Building67:AddButton({
Name = "SET OFFSET HERE",
Info = "Uses current position as origin for future loads",
Callback = function()
if _AB.setOffset then _AB.setOffset() end
end
})
end)
__x(function()
Building67:AddButton({
Name = "RESET OFFSET",
Info = "Resets origin to (0,0,0)",
Callback = function()
_AB.offset = Vector3.new(0,0,0)
end
})
end)
__x(function()
Building67:AddButton({
Name = "OPTIMIZE ALL SAVES",
Info = "Reduces size of all JSON files",
Callback = function()
if _AB.optimizeAll then _AB.optimizeAll() end
end
})
end)
__x(function()
Building67:AddButton({
Name = "DELETE SELECTED SAVE",
Info = "Deletes file of the last clicked build",
Callback = function()
if _AB.deleteSelected then _AB.deleteSelected() end
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: White",
Info = "Select white color",
Callback = function()
_G.PaintBucketColor = Color3.new(1, 1, 1)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Red",
Info = "Select red color",
Callback = function()
_G.PaintBucketColor = Color3.new(1, 0, 0)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Blue",
Info = "Select blue color",
Callback = function()
_G.PaintBucketColor = Color3.new(0, 0, 1)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Green",
Info = "Select green color",
Callback = function()
_G.PaintBucketColor = Color3.new(0, 1, 0)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Black",
Info = "Select black color",
Callback = function()
_G.PaintBucketColor = Color3.new(0, 0, 0)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Yellow",
Info = "Select yellow color",
Callback = function()
_G.PaintBucketColor = Color3.new(1, 1, 0)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Cyan",
Info = "Select cyan color",
Callback = function()
_G.PaintBucketColor = Color3.new(0, 1, 1)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Color: Purple",
Info = "Select purple color",
Callback = function()
_G.PaintBucketColor = Color3.new(0.5, 0, 0.5)
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Paint All Blocks",
Info = "Paint all blocks using PaintBucket",
Callback = function()
local Players = game:GetService("Players")
local plr = Players.LocalPlayer
local character = plr.Character
if not character then return end
local pb = character:FindFirstChild("PaintBucket") or plr.Backpack:FindFirstChild("PaintBucket")
if not pb then return end
if pb.Parent ~= character then
pb.Parent = character
task.wait(0.2)
end
local paintevent = pb:FindFirstChild("Remotes") and pb.Remotes:FindFirstChild("ServerControls")
if not paintevent then return end
local targetColor = _G.PaintBucketColor or Color3.new(1, 1, 1)
pcall(function()
paintevent:InvokeServer("PaintPart", {
Part = game.ReplicatedStorage:FindFirstChild("Brick"),
Color = targetColor
})
end)
local searchRoots = {workspace, game:GetService("ReplicatedStorage")}
for _, root in ipairs(searchRoots) do
for _, v in ipairs(root:GetDescendants()) do
local ok, col = pcall(function() return v.Color end)
if ok and typeof(col) == "Color3" then
pcall(function()
paintevent:InvokeServer("PaintPart", {
Part = v,
Color = targetColor
})
end)
end
end
end
end
})
end)
__x(function()
Gears67:AddToggle({
Name = "Random Paint Loop",
Default = false,
Callback = function(value)
_G.RandomPaintLoopEnabled = value
if value then
_G.StopRandomPaintColor = false
task.spawn(function()
while _G.RandomPaintLoopEnabled and not _G.StopRandomPaintColor do
local Players = game:GetService("Players")
local plr = Players.LocalPlayer
local character = plr.Character
if not character then task.wait(1) continue end
local pb = character:FindFirstChild("PaintBucket") or plr.Backpack:FindFirstChild("PaintBucket")
if not pb then task.wait(1) continue end
if pb.Parent ~= character then
pb.Parent = character
task.wait(0.2)
end
local paintevent = pb:FindFirstChild("Remotes") and pb.Remotes:FindFirstChild("ServerControls")
if not paintevent then task.wait(1) continue end
local targetColor = Color3.new(math.random(), math.random(), math.random())
pcall(function()
paintevent:InvokeServer("PaintPart", {
Part = game.ReplicatedStorage:FindFirstChild("Brick"),
Color = targetColor
})
end)
local searchRoots = {workspace, game:GetService("ReplicatedStorage")}
for _, root in ipairs(searchRoots) do
for _, v in ipairs(root:GetDescendants()) do
if _G.StopRandomPaintColor then break end
local ok, col = pcall(function() return v.Color end)
if ok and typeof(col) == "Color3" then
pcall(function()
paintevent:InvokeServer("PaintPart", {
Part = v,
Color = targetColor
})
end)
end
end
if _G.StopRandomPaintColor then break end
end
task.wait(0.5)
end
end)
else
_G.StopRandomPaintColor = true
end
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Get PaintBucket Gear",
Info = "Request PaintBucket gear via chat",
Callback = function()
pcall(function()
game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(";Gear me 18474459")
end)
end
})
end)
local GearStore
__x(function()
GearStore = {
folder = "LegacyService",
file = "LegacyService/Gears.json",
list = {}
}
end)
local function gearWrite()
local ok = false
pcall(function()
if not writefile then
return
end
if isfolder and not isfolder(GearStore.folder) and makefolder then
makefolder(GearStore.folder)
end
local out = {}
for _, g in ipairs(GearStore.list) do
out[#out + 1] = { name = g.name, id = g.id }
end
writefile(GearStore.file, game:GetService("HttpService"):JSONEncode(out))
ok = true
end)
return ok
end
local GearIdBox
__x(function()
GearIdBox = Gears67:AddTextbox({
Placeholder = "Gear ID (e.g. 18474459)",
Info = "The gear ID that gets requested with ;Gear me"
})
end)
local GearNameBox
__x(function()
GearNameBox = Gears67:AddTextbox({
Placeholder = "Gear name",
Info = "The name shown on the button of the saved gear"
})
end)
local GearStatus
__x(function()
GearStatus = Gears67:AddLabel("Gears: ready")
end)
local function gearAddButton(g)
g.btn = Gears67:AddButton({
Name = g.name,
Info = "Saved gear " .. g.id,
Callback = function()
pcall(function()
game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(";Gear me " .. g.id)
end)
end
})
end
local function gearFind(name)
for i, g in ipairs(GearStore.list) do
if string.lower(g.name) == string.lower(name) then
return g, i
end
end
return nil
end
__x(function()
Gears67:AddButton({
Name = "Save Gear",
Info = "Saves the gear permanently with that name. It stays after running the script again",
Callback = function()
local id = tostring(GearIdBox:Get() or ""):gsub("^%s+", ""):gsub("%s+$", "")
local name = tostring(GearNameBox:Get() or ""):gsub("^%s+", ""):gsub("%s+$", "")
if id == "" or name == "" then
GearStatus:Set("Gears: write the gear ID and the name first")
return
end
local existing = gearFind(name)
if existing then
existing.id = id
else
local g = { name = name, id = id }
GearStore.list[#GearStore.list + 1] = g
gearAddButton(g)
end
if gearWrite() then
GearStatus:Set("Gears: saved " .. name)
else
GearStatus:Set("Gears: saved only for this session, writefile is not available")
end
GearIdBox:Set("")
GearNameBox:Set("")
end
})
end)
__x(function()
Gears67:AddButton({
Name = "Delete Saved Gear",
Info = "Deletes the saved gear whose name is written in the name box",
Callback = function()
local name = tostring(GearNameBox:Get() or ""):gsub("^%s+", ""):gsub("%s+$", "")
local g, index = gearFind(name)
if not g then
GearStatus:Set("Gears: no saved gear with that name")
return
end
pcall(function()
if g.btn then
g.btn:Destroy()
end
end)
table.remove(GearStore.list, index)
gearWrite()
GearNameBox:Set("")
GearStatus:Set("Gears: deleted " .. name)
end
})
end)
__x(function()
Gears67:AddSection("Saved Gears")
end)
__x(function()
pcall(function()
if isfile and isfile(GearStore.file) then
local data = game:GetService("HttpService"):JSONDecode(readfile(GearStore.file))
for _, e in ipairs(data) do
if type(e) == "table" and e.name and e.id then
local g = { name = tostring(e.name), id = tostring(e.id) }
GearStore.list[#GearStore.list + 1] = g
gearAddButton(g)
end
end
end
end)
end)
__x(function()
Utils67:AddButton({
Name = "Copy Job ID",
Info = "Copies server Job ID to clipboard",
Callback = function()
if setclipboard then
setclipboard(game.JobId)
end
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Copy Place ID",
Info = "Copies game Place ID to clipboard",
Callback = function()
if setclipboard then
setclipboard(tostring(game.PlaceId))
end
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Rejoin Server",
Info = "Rejoin current server",
Callback = function()
local TeleportService = game:GetService("TeleportService")
TeleportService:Teleport(game.PlaceId)
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Del Clones",
Info = "Send delete clones command",
Callback = function()
pcall(function()
game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(";delclones all")
end)
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Get Server Stats",
Info = "Show current player count",
Callback = function()
local Players = game:GetService("Players")
local count = #Players:GetPlayers()
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Find Players",
Info = "Scan and list all players",
Callback = function()
local Players = game:GetService("Players")
local playerList = {}
for _, player in ipairs(Players:GetPlayers()) do
table.insert(playerList, player.Name)
end
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Teleport to Player",
Info = "Teleport to random player",
Callback = function()
local Players = game:GetService("Players")
local allPlayers = Players:GetPlayers()
if #allPlayers > 1 then
local randomPlayer = allPlayers[math.random(2, #allPlayers)]
if randomPlayer.Character and randomPlayer.Character:FindFirstChild("HumanoidRootPart") then
local plr = Players.LocalPlayer
if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
plr.Character.HumanoidRootPart.CFrame = randomPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
end
end
end
end
})
end)
__x(function()
Utils67:AddButton({
Name = "Get My Position",
Info = "Get current player position",
Callback = function()
local Players = game:GetService("Players")
local plr = Players.LocalPlayer
if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
local pos = plr.Character.HumanoidRootPart.Position
if setclipboard then
setclipboard(tostring(pos))
end
end
end
})
end)
__x(function()
Utils67:AddButton({
Name = "List All Players",
Info = "Get all player names",
Callback = function()
local Players = game:GetService("Players")
local names = {}
for _, player in ipairs(Players:GetPlayers()) do
table.insert(names, player.Name)
end
if setclipboard then
setclipboard(table.concat(names, ", "))
end
end
})
end)
local Players
__x(function()
Players = game:GetService("Players")
end)
local HttpService
__x(function()
HttpService = game:GetService("HttpService")
end)
local UserInputService
__x(function()
UserInputService = game:GetService("UserInputService")
end)
local LocalPlayer = Players.LocalPlayer
__x(function()
_AB.mult = 4
end)
__x(function()
_AB.built = false
end)
__x(function()
_AB.stopped = false
end)
__x(function()
_AB.skipblock = false
end)
__x(function()
_AB.on = true
end)
__x(function()
_AB.ors = true
end)
__x(function()
_AB.colorbool = true
end)
__x(function()
_AB.childcube = nil
end)
__x(function()
_AB.oldprt = nil
end)
__x(function()
_AB.tp = true
end)
__x(function()
_AB.blocks = {}
end)
__x(function()
_AB.cubehistory = {}
end)
__x(function()
_AB.historynum = 0
end)
__x(function()
_AB.historymax = 400
end)
__x(function()
_AB.cubechild = nil
end)
__x(function()
_AB.novel = false
end)
__x(function()
_AB.resizewait = 0.4
end)
__x(function()
_AB.wbs = false
end)
__x(function()
_AB.buildSpeed = 0.05
end)
__x(function()
_AB.offset = Vector3.new(0,0,0)
end)
__x(function()
_AB.selectedBuild = nil
end)
__x(function()
_AB.saveMode = "local"
end)
__x(function()
_AB.savebuildnames = {}
end)
__x(function()
_AB.currentSaveName = ""
end)
__x(function()
_AB.dynamicButtons = {}
end)
__x(function()
_AB.blockCache = {}
end)
__x(function()
_AB.lastPlacedBlock = nil
end)
__x(function()
_AB.lastBlockTime = 0
end)
__x(function()
_AB.maxParallel = 3
end)
__x(function()
_AB.batchSize = 5
end)
__x(function()
_AB.normalids = {}
end)
__x(function()
_AB.normalids[Enum.NormalId.Right] = {Vector3.new(1,0,0),"X"}
end)
__x(function()
_AB.normalids[Enum.NormalId.Top] = {Vector3.new(0,1,0),"Y"}
end)
__x(function()
_AB.normalids[Enum.NormalId.Back] = {Vector3.new(0,0,1),"Z"}
end)
__x(function()
_AB.normalids[Enum.NormalId.Left] = {Vector3.new(-1,0,0),"X"}
end)
__x(function()
_AB.normalids[Enum.NormalId.Bottom] = {Vector3.new(0,-1,0),"Y"}
end)
__x(function()
_AB.normalids[Enum.NormalId.Front] = {Vector3.new(0,0,-1),"Z"}
end)
__x(function()
_AB.colors = {}
end)
__x(function()
_AB.colors["tan"] = Color3.fromRGB(188,155,93)
end)
__x(function()
_AB.colors["pink"] = Color3.fromRGB(255,0,255)
end)
__x(function()
_AB.colors["dark pink"] = Color3.fromRGB(160,0,160)
end)
__x(function()
_AB.defaultcolor = Color3.fromRGB(192,192,192)
end)
__x(function()
_AB.highlight = Instance.new("Highlight")
end)
__x(function()
_AB.highlight.Parent = game.CoreGui
end)
__x(function()
_AB.highlight.FillTransparency = 1
end)
__x(function()
_AB.highlight.OutlineTransparency = 0
end)
__x(function()
_AB.materials = {}
end)
__x(function()
_AB.materials[Enum.Material.SmoothPlastic] = "smooth"
end)
__x(function()
_AB.materials[Enum.Material.Plastic] = "plastic"
end)
__x(function()
_AB.materials[Enum.Material.CeramicTiles] = "tiles"
end)
__x(function()
_AB.materials[Enum.Material.Brick] = "bricks"
end)
__x(function()
_AB.materials[Enum.Material.WoodPlanks] = "planks"
end)
__x(function()
_AB.materials[Enum.Material.Ice] = "ice"
end)
__x(function()
_AB.materials[Enum.Material.Grass] = "grass"
end)
__x(function()
_AB.materials[Enum.Material.Sand] = "sand"
end)
__x(function()
_AB.materials[Enum.Material.Snow] = "snow"
end)
__x(function()
_AB.materials[Enum.Material.Glass] = "glass"
end)
__x(function()
_AB.materials[Enum.Material.Wood] = "wood"
end)
__x(function()
_AB.materials[Enum.Material.Slate] = "stone"
end)
__x(function()
_AB.materials[Enum.Material.Pebble] = "pebble"
end)
__x(function()
_AB.materials[Enum.Material.Marble] = "marble"
end)
__x(function()
_AB.materials[Enum.Material.Granite] = "granite"
end)
__x(function()
_AB.materials[Enum.Material.DiamondPlate] = "steel"
end)
__x(function()
_AB.materials[Enum.Material.Metal] = "metal"
end)
__x(function()
_AB.materials[Enum.Material.Asphalt] = "asphalt"
end)
__x(function()
_AB.materials[Enum.Material.Concrete] = "concrete"
end)
__x(function()
_AB.materials[Enum.Material.Pavement] = "pavement"
end)
__x(function()
_AB.materials[Enum.Material.Neon] = "neon"
end)
__x(function()
_AB.swappedmaterials = {}
end)
__x(function()
for i,v in pairs(_AB.materials) do
_AB.swappedmaterials[v] = i
end
end)
local bricksRoot
__x(function()
bricksRoot = workspace:FindFirstChild("Cubes") or workspace:FindFirstChild("Bricks")
end)
local bricksPlayerFolder
__x(function()
bricksPlayerFolder = bricksRoot and bricksRoot:FindFirstChild(LocalPlayer.Name)
end)
__x(function()
if bricksPlayerFolder then
_AB.cubechild = bricksPlayerFolder.ChildAdded:Connect(function(child)
_AB.childcube = child
_AB.historynum = _AB.historynum + 1
if _AB.historynum > _AB.historymax then
_AB.historynum = 1
end
_AB.cubehistory[_AB.historynum] = child
_AB.built = true
end)
end
end)
__x(function()
function _AB.roundnum(num,m)
return math.round((num - 2) / m) * m + 2
end
end)
__x(function()
function _AB.round(pos,m)
return Vector3.new(_AB.roundnum(pos.X,m or _AB.mult),_AB.roundnum(pos.Y,m or _AB.mult),_AB.roundnum(pos.Z,m or _AB.mult))
end
end)
__x(function()
function _AB.snap(pos,m)
if m == nil then m = _AB.mult end
return pos
end
end)
__x(function()
function _AB.validate(name)
local bannedsymbols = {}
bannedsymbols['"'] = "''"
bannedsymbols["*"] = "\u{2605}"
bannedsymbols[":"] = ";"
bannedsymbols["<"] = "\u{2264}"
bannedsymbols[">"] = "\u{2265}"
bannedsymbols["?"] = "\u{00BF}"
bannedsymbols["\\"] = ""
bannedsymbols["|"] = "I"
bannedsymbols["/"] = "\u{2215}"
for i,v in pairs(bannedsymbols) do
name = name:gsub(i,v)
end
local s = string.find(name,"%.txt") or string.find(name,"%.json")
if s then
local addafter = string.sub(name,s)
name = string.sub(name,1,s-1)
name = name:gsub("%.","·")
name = name..addafter
else
name = name:gsub("%.","·")
end
return name
end
end)
__x(function()
function _AB.listfilesfixed(directory)
local s,lf = pcall(function()
return listfiles(directory)
end)
if s then
for i,v in pairs(lf) do
if typeof(v) == "string" and string.sub(v,1,2) == "./" then
lf[i] = string.sub(v,3)
end
end
end
return lf or {}
end
end)
__x(function()
function _AB.getfn(js,first)
local fn = _AB.listfilesfixed("TCOLSaves/")
if fn and typeof(fn) == "table" then
if not js then
for i,v in pairs(fn) do
if typeof(v) == "string" then
fn[i] = v:gsub(".json","")
end
end
end
if not first then
for i,v in pairs(fn) do
if typeof(v) == "string" then
fn[i] = v:gsub("TCOLSaves/","")
end
end
end
else
fn = {}
end
return fn
end
end)
__x(function()
function _AB.createpartrepl(pos,bsize,col,mat,transp,anch,collide,sprays)
if typeof(pos) == "Vector3" then
pos = CFrame.new(pos)
end
local p = Instance.new("Part")
_AB.oldprt = p
p.Anchored = anch or true
p.CanCollide = collide or false
p.CastShadow = false
p.CanQuery = false
p.Color = col
p.Transparency = transp or .5
p.Material = mat
if bsize ~= nil then
pos = CFrame.new((pos.X + (bsize.X/2))-.5,(pos.Y + (bsize.Y/2))-.5,(pos.Z + (bsize.Z/2))-.5) * pos.Rotation
end
p.Size = bsize or Vector3.new(_AB.mult,_AB.mult,_AB.mult)
p.CFrame = pos
p.Parent = workspace
return p
end
end)
__x(function()
function _AB.isAdjacentBlock(newPos, lastBlock)
if not lastBlock then return false end
local dist = (newPos - lastBlock.Position).Magnitude
local mult = _AB.mult
if dist <= mult * 2.5 then
if (lastBlock.Size - lastBlock.Size).Magnitude < 0.5 then
return true
end
end
return false
end
end)
__x(function()
function _AB.updateBlockCache(newBlock)
if newBlock and newBlock.Parent then
_AB.lastPlacedBlock = newBlock
_AB.lastBlockTime = tick()
local key = math.floor(newBlock.Position.X) .. "," .. math.floor(newBlock.Position.Y) .. "," .. math.floor(newBlock.Position.Z)
_AB.blockCache[key] = {
block = newBlock,
time = _AB.lastBlockTime,
size = newBlock.Size,
material = newBlock.Material,
color = newBlock.Color
}
end
end
end)
__x(function()
function _AB.getStackableBlock()
if not _AB.lastPlacedBlock or not _AB.lastPlacedBlock.Parent then
return nil
end
return _AB.lastPlacedBlock
end
end)
__x(function()
function _AB.isSimilarBlock(block1, block2, tolerance)
tolerance = tolerance or 0.1
if not block1 or not block2 then return false end
if not block1.Parent or not block2.Parent then return false end
local sizeDiff = (block1.Size - block2.Size).Magnitude
if sizeDiff > tolerance then return false end
if block1.Material ~= block2.Material then return false end
local colorDiff = math.abs(block1.Color.R - block2.Color.R) + math.abs(block1.Color.G - block2.Color.G) + math.abs(block1.Color.B - block2.Color.B)
if colorDiff > 0.05 then return false end
return true
end
end)
__x(function()
function _AB.sameProps(props, texture, color, origmaterial, sprays, anchored, collide, newSize)
if not props or not props.size or not newSize then return false end
if (props.size - newSize).Magnitude > 0.05 then return false end
if props.spray or (type(sprays) == "table" and #sprays > 0) then return false end
if props.texture ~= texture or props.orig ~= origmaterial then return false end
if props.anchored ~= anchored or props.collide ~= collide then return false end
if typeof(props.color) == "Color3" and typeof(color) == "Color3" then
return math.abs(props.color.R - color.R) + math.abs(props.color.G - color.G) + math.abs(props.color.B - color.B) < 0.01
end
return props.color == color
end
end)
__x(function()
function _AB.tryHistoryStack(pos, bsizev3, color, standardNew)
local m = _AB.mult
local size = standardNew and Vector3.new(m, m, m) or bsizev3
local center = standardNew and pos or (pos + size / 2 - Vector3.new(0.5, 0.5, 0.5))
local best, bestScore
for i, hist in pairs(_AB.cubehistory) do
if hist == nil or hist.Parent == nil then
_AB.cubehistory[i] = nil
elseif (hist.Size - size).Magnitude < 0.05 then
local cf = hist.CFrame
if (cf.RightVector - Vector3.new(1, 0, 0)).Magnitude < 0.01 and (cf.UpVector - Vector3.new(0, 1, 0)).Magnitude < 0.01 then
for face, v in pairs(_AB.normalids) do
local neighbor = hist.Position + v[1] * hist.Size[v[2]]
if (neighbor - center).Magnitude < 0.15 then
local score = 0
if typeof(color) == "Color3" then
local d = math.abs(hist.Color.R - color.R) + math.abs(hist.Color.G - color.G) + math.abs(hist.Color.B - color.B)
if d < 0.02 then score = 1 end
end
if not best or score > bestScore then
best = { face = face, part = hist, hit = hist.Position + v[1] * hist.Size[v[2]] / 2 }
bestScore = score
end
end
end
end
end
end
if not best then return false end
local function note(text)
pcall(function()
if _AB.statusLabel then
_AB.statusLabel:Set(text)
end
end)
end
local sideArgs = {best.part, best.face, best.hit, "normal"}
_AB.built = false
_AB.childcube = nil
for _ = 1, 5 do
if _AB.stopped or not best.part.Parent then break end
if _AB.tp and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(best.hit + Vector3.new(0, 6, 0))
end
if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("Build") and LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Build") then
LocalPlayer.Backpack.Build.Parent = LocalPlayer.Character
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Build") then
pcall(function()
local ev = LocalPlayer.Character.Build:FindFirstChild("origevent")
and LocalPlayer.Character.Build.origevent:Invoke(unpack(sideArgs))
or LocalPlayer.Character.Build.Script.Event:FireServer(unpack(sideArgs))
end)
end
local t0 = tick()
repeat
task.wait(0.02)
until (_AB.built and _AB.childcube) or _AB.stopped or tick() - t0 > 0.2
if _AB.childcube then break end
end
if _AB.childcube then
if (_AB.childcube.Position - center).Magnitude <= 0.8 and (_AB.childcube.Size - size).Magnitude <= 0.2 then
_AB.sideFails = 0
_AB.sideBad = 0
return true
end
_AB.sideBad = (_AB.sideBad or 0) + 1
if _AB.sideBad >= 2 then
_AB.sideBroken = true
note("Auto Build: side stacking off, the server placed the block elsewhere")
end
_AB.childcube = nil
_AB.built = false
return false
end
_AB.sideFails = (_AB.sideFails or 0) + 1
if _AB.sideFails >= 3 then
_AB.sideBroken = true
note("Auto Build: side stacking off, the server did not answer")
end
return false
end
end)
__x(function()
function _AB.nearFace(face)
if _AB.shapeNear == false or not _AB.tp then return end
local cube = _AB.childcube
local char = LocalPlayer.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not (cube and cube.Parent and hrp) then return end
local cf = cube.CFrame
local n = Vector3.FromNormalId(face)
local worldN = cf:VectorToWorldSpace(n)
local half = (n.X ~= 0 and cube.Size.X or (n.Y ~= 0 and cube.Size.Y or cube.Size.Z)) / 2
local faceCenter = cf.Position + worldN * half
if (hrp.Position - faceCenter).Magnitude > (_AB.shapeReach or 9) then
hrp.CFrame = CFrame.new(faceCenter + worldN * 4)
hrp.AssemblyLinearVelocity = Vector3.zero
end
end
end)
__x(function()
function _AB.buildblock(pos,texture,color,bsize,bsizev3,premadebuild,origmaterial,sprays,anchored,collide)
task.wait(0.001)
if anchored == nil then anchored = true end
if collide == nil then collide = true end
local stackBlock = _AB.getStackableBlock()
local standardNew = bsizev3 == nil or (bsizev3.X == _AB.mult and bsizev3.Y == _AB.mult and bsizev3.Z == _AB.mult)
local newSize = standardNew and Vector3.new(_AB.mult, _AB.mult, _AB.mult) or bsizev3
local isIdentical = stackBlock and _AB.sameProps(_AB.lastProps, texture, color, origmaterial, sprays, anchored, collide, newSize)
local isStackable = _AB.isAdjacentBlock(pos, stackBlock)
pcall(function()
if LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Build") then
LocalPlayer.Backpack.Build.Parent = LocalPlayer.Character
end
end)
_AB.childcube = nil
if bsize == nil then
bsize = "normal"
pcall(function()
if LocalPlayer.PlayerGui:FindFirstChild("Build") then
local buildGui = LocalPlayer.PlayerGui.Build
if buildGui and buildGui:FindFirstChild("Button") then
bsize = buildGui.Button.Text
end
end
end)
if bsizev3 ~= nil and (bsizev3.X ~= _AB.mult or bsizev3.Y ~= _AB.mult or bsizev3.Z ~= _AB.mult) then
bsize = "detailed"
end
end
local oldpos = pos
pos = _AB.snap(pos)
local args = {
[1] = workspace.Terrain,
[2] = Enum.NormalId.Top,
[3] = pos,
[4] = bsize or "normal"
}
local attempts = 0
local maxAttempts = isIdentical and 12 or (isStackable and 50 or 100)
local waitTime = isIdentical and 0.008 or (isStackable and 0.03 or 0.05)
local placedViaSide = false
if _AB.sideStack ~= false and not _AB.sideBroken then
placedViaSide = _AB.tryHistoryStack(pos, bsizev3, color, standardNew)
end
if not placedViaSide then
_AB.built = false
repeat
attempts = attempts + 1
if _AB.tp and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
local hrp = LocalPlayer.Character.HumanoidRootPart
local skipTp = _AB.buildMethod == "aura" and (hrp.Position - pos).Magnitude <= (_AB.buildReach or 15)
if not skipTp then
hrp.CFrame = CFrame.new(pos + Vector3.new(0, 6, 0))
end
end
if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("Build") and LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Build") then
LocalPlayer.Backpack.Build.Parent = LocalPlayer.Character
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Build") then
pcall(function()
local event = LocalPlayer.Character.Build:FindFirstChild("origevent")
and LocalPlayer.Character.Build.origevent:Invoke(unpack(args))
or LocalPlayer.Character.Build.Script.Event:FireServer(unpack(args))
end)
end
task.wait(waitTime)
until (_AB.built and _AB.childcube) or _AB.stopped or _AB.skipblock or attempts > maxAttempts
end
if _AB.childcube then
_AB.updateBlockCache(_AB.childcube)
end
_AB.built = false
if _AB.colorbool and _AB.childcube and typeof(color) == "Color3" then
local paintPos = (_AB.childcube and _AB.childcube.Position + _AB.childcube.Size/2) or pos
local paintExists = LocalPlayer.Backpack:FindFirstChild("Paint") or LocalPlayer.Character:FindFirstChild("Paint")
if paintExists and _AB.childcube.Color ~= color then
local paintArgs = {
[1] = _AB.childcube,
[2] = Enum.NormalId.Top,
[3] = paintPos,
[4] = "color",
[5] = color,
[6] = "tiles",
[7] = ""
}
task.wait(0.01)
pcall(function()
if LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Paint") then
LocalPlayer.Backpack.Paint.Parent = LocalPlayer.Character
end
end)
_AB.built = false
attempts = 0
local maxPaintAttempts = isIdentical and 8 or 25
repeat
attempts = attempts + 1
if _AB.tp and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(paintPos + Vector3.new(0, 6, 0))
end
if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("Paint") and LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Paint") then
LocalPlayer.Backpack.Paint.Parent = LocalPlayer.Character
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Paint") then
pcall(function()
local event = LocalPlayer.Character.Paint:FindFirstChild("origevent")
and LocalPlayer.Character.Paint.origevent:Invoke(unpack(paintArgs))
or LocalPlayer.Character.Paint.Script.Event:FireServer(unpack(paintArgs))
end)
end
task.wait(isIdentical and 0.04 or 0.08)
until not _AB.childcube or not _AB.childcube.Parent or _AB.childcube.Color == color or _AB.stopped or _AB.skipblock or attempts > maxPaintAttempts
end
end
if _AB.childcube and texture then
local paintPos = (_AB.childcube and _AB.childcube.Position + _AB.childcube.Size/2) or pos
local paintExists = LocalPlayer.Backpack:FindFirstChild("Paint") or LocalPlayer.Character:FindFirstChild("Paint")
local targetMat = nil
if origmaterial then
pcall(function()
targetMat = Enum.Material[origmaterial]
end)
end
if paintExists and not (targetMat and _AB.childcube.Material == targetMat) then
local textureArgs = {
[1] = _AB.childcube,
[2] = Enum.NormalId.Top,
[3] = paintPos,
[4] = "material",
[5] = nil,
[6] = texture,
[7] = ""
}
task.wait(0.01)
pcall(function()
if LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Paint") then
LocalPlayer.Backpack.Paint.Parent = LocalPlayer.Character
end
end)
_AB.built = false
attempts = 0
local maxMatAttempts = isIdentical and 8 or 15
repeat
attempts = attempts + 1
if _AB.tp and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(paintPos + Vector3.new(0, 6, 0))
end
if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("Paint") and LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Paint") then
LocalPlayer.Backpack.Paint.Parent = LocalPlayer.Character
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Paint") then
pcall(function()
local event = LocalPlayer.Character.Paint:FindFirstChild("origevent")
and LocalPlayer.Character.Paint.origevent:Invoke(unpack(textureArgs))
or LocalPlayer.Character.Paint.Script.Event:FireServer(unpack(textureArgs))
end)
end
task.wait(isIdentical and 0.04 or 0.08)
until not _AB.childcube or not _AB.childcube.Parent or _AB.stopped or _AB.skipblock or attempts > maxMatAttempts or (targetMat and _AB.childcube.Material == targetMat)
end
end
if _AB.childcube and bsizev3 and (bsizev3.X ~= _AB.mult or bsizev3.Y ~= _AB.mult or bsizev3.Z ~= _AB.mult) and (LocalPlayer.Character:FindFirstChild("Shape") or LocalPlayer.Backpack:FindFirstChild("Shape")) then
if not LocalPlayer.Character:FindFirstChild("Shape") and LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Shape") then
LocalPlayer.Backpack.Shape.Parent = LocalPlayer.Character
end
local args = {[1] = _AB.childcube, [2] = Enum.NormalId.Right, [3] = "", [4] = ""}
if _AB.childcube and _AB.childcube.Size.X ~= bsizev3.X then
local c = 0
repeat
c = c + 1
pos = (_AB.childcube and _AB.childcube.Position + _AB.childcube.Size/2) or pos
args[4] = nil
if _AB.childcube then
args[3] = pos
_AB.nearFace(Enum.NormalId.Right)
if _AB.childcube.Size.X > bsizev3.X then
args[4] = "decrease"
elseif _AB.childcube.Size.X < bsizev3.X then
args[4] = "increase"
end
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Shape") then
local event = (LocalPlayer.Character.Shape:FindFirstChild("origevent") and LocalPlayer.Character.Shape.origevent:Invoke(unpack(args))) or LocalPlayer.Character.Shape.Script.Event:FireServer(unpack(args))
end
task.wait(_AB.resizewait)
until args[4] == nil or (args[4] == "decrease" and _AB.childcube and _AB.childcube.Size.X <= 1) or (_AB.childcube and _AB.childcube.Size.X == bsizev3.X) or _AB.stopped == true or _AB.skipblock == true or not _AB.childcube or c > (bsizev3.X*3)/_AB.resizewait
end
if _AB.childcube and _AB.childcube.Size.Y ~= bsizev3.Y then
local c = 0
repeat
c = c + 1
pos = (_AB.childcube and _AB.childcube.Position + _AB.childcube.Size/2) or pos
args[4] = nil
if _AB.childcube then
args[2] = Enum.NormalId.Top
args[3] = pos
_AB.nearFace(Enum.NormalId.Top)
if _AB.childcube.Size.Y > bsizev3.Y then
args[4] = "decrease"
elseif _AB.childcube.Size.Y < bsizev3.Y then
args[4] = "increase"
end
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Shape") then
local event = (LocalPlayer.Character.Shape:FindFirstChild("origevent") and LocalPlayer.Character.Shape.origevent:Invoke(unpack(args))) or LocalPlayer.Character.Shape.Script.Event:FireServer(unpack(args))
end
task.wait(_AB.resizewait)
until args[4] == nil or (args[4] == "decrease" and _AB.childcube and _AB.childcube.Size.Y <= 1) or (_AB.childcube and _AB.childcube.Size.Y == bsizev3.Y) or _AB.stopped == true or _AB.skipblock == true or not _AB.childcube or c > (bsizev3.Y*3)/_AB.resizewait
end
if _AB.childcube and _AB.childcube.Size.Z ~= bsizev3.Z then
local c = 0
repeat
c = c + 1
pos = (_AB.childcube and _AB.childcube.Position + _AB.childcube.Size/2) or pos
args[4] = nil
if _AB.childcube then
args[2] = Enum.NormalId.Back
args[3] = pos
_AB.nearFace(Enum.NormalId.Back)
if _AB.childcube.Size.Z > bsizev3.Z then
args[4] = "decrease"
elseif _AB.childcube.Size.Z < bsizev3.Z then
args[4] = "increase"
end
end
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Shape") then
local event = (LocalPlayer.Character.Shape:FindFirstChild("origevent") and LocalPlayer.Character.Shape.origevent:Invoke(unpack(args))) or LocalPlayer.Character.Shape.Script.Event:FireServer(unpack(args))
end
task.wait(_AB.resizewait)
until args[4] == nil or (args[4] == "decrease" and _AB.childcube and _AB.childcube.Size.Z <= 1) or (_AB.childcube and _AB.childcube.Size.Z == bsizev3.Z) or _AB.stopped == true or _AB.skipblock == true or not _AB.childcube or c > (bsizev3.Z*3)/_AB.resizewait
end
end
if _AB.childcube and _AB.childcube.Parent and not _AB.skipblock then
_AB.lastProps = {
color = color,
texture = texture,
orig = origmaterial,
spray = type(sprays) == "table" and #sprays > 0,
anchored = anchored,
collide = collide,
size = newSize
}
else
_AB.lastProps = nil
end
_AB.highlight.Adornee = nil
_AB.skipblock = false
if _AB.oldprt then _AB.oldprt:Destroy() end
_AB.novel = false
_AB.childcube = nil
end
end)
__x(function()
function _AB.saveblock(bl)
local blockdata = {}
if bl:IsA("BasePart") then
local p = bl.Position
local pt = {bl.Position.X,bl.Position.Y,bl.Position.Z}
if (bl.CFrame - bl.Position) ~= CFrame.new() then
blockdata.p = {bl.CFrame:GetComponents()}
else
blockdata.p = pt
end
blockdata.c = {math.round(bl.Color.R*255),math.round(bl.Color.G*255),math.round(bl.Color.B*255)}
blockdata.a = bl.Anchored
blockdata.cc = bl.CanCollide
if bl.Size.X ~= _AB.mult or bl.Size.Y ~= _AB.mult or bl.Size.Z ~= _AB.mult then
blockdata.p[1] = (blockdata.p[1] - (bl.Size.X/2))+.5
blockdata.p[2] = (blockdata.p[2] - (bl.Size.Y/2))+.5
blockdata.p[3] = (blockdata.p[3] - (bl.Size.Z/2))+.5
blockdata.s = {bl.Size.X,bl.Size.Y,bl.Size.Z}
end
blockdata.m = _AB.materials[bl.Material]
blockdata.o = bl.Material.Name
blockdata.sp = {}
for i,v in pairs(bl:GetChildren()) do
if v.Name == "Spray" then
table.insert(blockdata.sp,{v.Face.Name,v.Image.Image,string.gsub(v.Label.Text,'"','\"')})
end
end
end
return blockdata
end
end)
__x(function()
pcall(function()
local files = _AB.listfilesfixed("")
if (not table.find(files,"TCOLSaves/") and not table.find(files,"TCOLSaves")) then
makefolder("TCOLSaves")
end
end)
end)
__x(function()
_AB.refreshBuilds = function()
for _, btn in ipairs(_AB.dynamicButtons) do
btn:Destroy()
end
_AB.dynamicButtons = {}
local builds = _AB.getfn()
table.sort(builds,function(a,b)
return a:lower() < b:lower()
end)
for _, name in ipairs(builds) do
local b = Building67:AddButton({
Name = name,
Info = "Click to select this build",
Callback = function()
_AB.selectedBuild = name
end
})
table.insert(_AB.dynamicButtons, b)
end
end
end)
__x(function()
_AB.doSave = function(text)
if text == "" then return end
local builddata = {}
if _AB.saveMode == "local" then
local folder = workspace:FindFirstChild("Bricks")
if not folder or not folder:FindFirstChild(LocalPlayer.Name) then
return
end
for i,v in ipairs(folder[LocalPlayer.Name]:GetChildren()) do
if v:IsA("BasePart") then
table.insert(builddata, _AB.saveblock(v))
end
end
else
local folder = workspace:FindFirstChild("Bricks")
if folder then
for i,v in pairs(folder:GetChildren()) do
if v:IsA("Model") then
for i2,v2 in pairs(v:GetChildren()) do
if v2:IsA("BasePart") then
table.insert(builddata, _AB.saveblock(v2))
end
end
end
end
end
end
if #builddata == 0 then return end
local name = _AB.validate(text)
if not _AB.savebuildnames[name] then _AB.savebuildnames[name] = 0 end
_AB.savebuildnames[name] = _AB.savebuildnames[name] + 1
local savename = name
if _AB.savebuildnames[name] > 1 then savename = name..tostring(_AB.savebuildnames[name]) end
writefile("TCOLSaves/" .. savename .. ".json", HttpService:JSONEncode(builddata))
_AB.refreshBuilds()
end
end)
__x(function()
_AB.doExport = function()
if not _AB.selectedBuild or _AB.selectedBuild == "" then return end
local fullPath = "TCOLSaves/" .. _AB.selectedBuild .. ".json"
if isfile(fullPath) then
local jsonContent = readfile(fullPath)
if jsonContent and jsonContent ~= "" then
if setclipboard then
pcall(function() setclipboard(jsonContent) end)
elseif toclipboard then
pcall(function() toclipboard(jsonContent) end)
elseif Clipboard and Clipboard.set then
pcall(function() Clipboard.set(jsonContent) end)
end
end
end
end
end)
__x(function()
_AB.doImport = function()
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local importGui = Instance.new("ScreenGui")
importGui:SetAttribute("LegacySkin", true)
importGui.Name = "ImportBuildGUI_"..tick()
importGui.Parent = playerGui
importGui.ResetOnSpawn = false
local importFrame = Instance.new("Frame")
importFrame.Size = UDim2.new(0, 500, 0, 600)
importFrame.Position = UDim2.new(0.5, -250, 0.5, -300)
importFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
importFrame.BorderSizePixel = 0
importFrame.Parent = importGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = importFrame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(0,0,0)
stroke.Transparency = 0.4
stroke.Parent = importFrame
local dragging2 = false
local dragStart2
local startPos2
importFrame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging2 = true
dragStart2 = input.Position
startPos2 = importFrame.Position
end
end)
UserInputService.InputChanged:Connect(function(input)
if dragging2 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - dragStart2
importFrame.Position = UDim2.new(startPos2.X.Scale, startPos2.X.Offset + delta.X, startPos2.Y.Scale, startPos2.Y.Offset + delta.Y)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging2 = false
end
end)
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1,0,0,50)
titleLabel.Text = "IMPORT BUILD"
titleLabel.TextSize = 20
titleLabel.Font = Enum.Font.GothamBold
titleLabel.BackgroundColor3 = Color3.fromRGB(18,18,18)
titleLabel.TextColor3 = Color3.fromRGB(255,255,255)
titleLabel.BorderSizePixel = 0
titleLabel.Parent = importFrame
local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1,-20,0,25)
nameLabel.Position = UDim2.new(0,10,0,60)
nameLabel.Text = "Build Name:"
nameLabel.TextSize = 12
nameLabel.Font = Enum.Font.Gotham
nameLabel.BackgroundTransparency = 1
nameLabel.TextColor3 = Color3.fromRGB(255,255,255)
nameLabel.Parent = importFrame
local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(1,-20,0,35)
nameBox.Position = UDim2.new(0,10,0,88)
nameBox.PlaceholderText = "Enter a name"
nameBox.Text = ""
nameBox.TextSize = 12
nameBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
nameBox.TextColor3 = Color3.fromRGB(255,255,255)
nameBox.Font = Enum.Font.Gotham
nameBox.BorderSizePixel = 0
nameBox.Parent = importFrame
local jsonLabel = Instance.new("TextLabel")
jsonLabel.Size = UDim2.new(1,-20,0,25)
jsonLabel.Position = UDim2.new(0,10,0,130)
jsonLabel.Text = "JSON Code:"
jsonLabel.TextSize = 12
jsonLabel.Font = Enum.Font.Gotham
jsonLabel.BackgroundTransparency = 1
jsonLabel.TextColor3 = Color3.fromRGB(255,255,255)
jsonLabel.Parent = importFrame
local jsonBox = Instance.new("TextBox")
jsonBox.Size = UDim2.new(1,-20,0,270)
jsonBox.Position = UDim2.new(0,10,0,158)
jsonBox.PlaceholderText = "Paste .Json code here"
jsonBox.Text = ""
jsonBox.TextSize = 11
jsonBox.TextWrapped = true
jsonBox.TextXAlignment = Enum.TextXAlignment.Left
jsonBox.TextYAlignment = Enum.TextYAlignment.Top
jsonBox.ClearTextOnFocus = false
jsonBox.MultiLine = true
jsonBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
jsonBox.TextColor3 = Color3.fromRGB(255,255,255)
jsonBox.Font = Enum.Font.Gotham
jsonBox.BorderSizePixel = 0
jsonBox.Parent = importFrame
local confirmBtn = Instance.new("TextButton")
confirmBtn.Size = UDim2.new(0.48,-12,0,40)
confirmBtn.Position = UDim2.new(0,10,0,440)
confirmBtn.Text = "CONFIRM"
confirmBtn.TextSize = 12
confirmBtn.Font = Enum.Font.GothamBold
confirmBtn.BackgroundColor3 = Color3.fromRGB(35,35,35)
confirmBtn.TextColor3 = Color3.fromRGB(255,255,255)
confirmBtn.BorderSizePixel = 0
confirmBtn.Parent = importFrame
confirmBtn.MouseButton1Click:Connect(function()
if nameBox.Text == "" then return end
if jsonBox.Text == "" then return end
local isJsonValid = false
pcall(function()
local decodedData = HttpService:JSONDecode(jsonBox.Text)
if decodedData and typeof(decodedData) == "table" then
isJsonValid = true
end
end)
if not isJsonValid then return end
local name = _AB.validate(nameBox.Text)
if not _AB.savebuildnames[name] then _AB.savebuildnames[name] = 0 end
_AB.savebuildnames[name] = _AB.savebuildnames[name] + 1
local savename = name
if _AB.savebuildnames[name] > 1 then savename = name..tostring(_AB.savebuildnames[name]) end
pcall(function()
writefile("TCOLSaves/" .. savename .. ".json", jsonBox.Text)
_AB.refreshBuilds()
end)
task.wait(0.3)
pcall(function() importGui:Destroy() end)
end)
local cancelBtn = Instance.new("TextButton")
cancelBtn.Size = UDim2.new(0.48,-12,0,40)
cancelBtn.Position = UDim2.new(0.52,10,0,440)
cancelBtn.Text = "CANCEL"
cancelBtn.TextSize = 12
cancelBtn.Font = Enum.Font.GothamBold
cancelBtn.BackgroundColor3 = Color3.fromRGB(35,35,35)
cancelBtn.TextColor3 = Color3.fromRGB(255,255,255)
cancelBtn.BorderSizePixel = 0
cancelBtn.Parent = importFrame
cancelBtn.MouseButton1Click:Connect(function()
importGui:Destroy()
end)
end
end)
__x(function()
_AB.loadSelected = function(sk, sn, direct)
if not direct and (not _AB.selectedBuild or _AB.selectedBuild == "") then return end
_AB.stopped = false
_AB.lastPlacedBlock = nil
_AB.lastProps = nil
_AB.sideBroken = false
_AB.sideFails = 0
_AB.sideBad = 0
task.spawn(function()
local data = direct
if not data then
local path = "TCOLSaves/" .. _AB.selectedBuild .. ".json"
if not isfile(path) then return end
data = HttpService:JSONDecode(readfile(path))
end
if not data then return end
local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local bp = LocalPlayer:WaitForChild("Backpack")
if bp:FindFirstChild("Build") then
bp:FindFirstChild("Build").Parent = char
end
local first, last = 1, #data
if not direct and sn and sn > 1 then
first = math.floor((sk - 1) * #data / sn) + 1
last = math.floor(sk * #data / sn)
end
local list = {}
for i = first, last do
list[#list + 1] = data[i]
end
if _AB.bottomUp ~= false then
table.sort(list, function(a, b)
local pa, pb = a.p or a.pos, b.p or b.pos
if pa[2] ~= pb[2] then
return pa[2] < pb[2]
end
if pa[1] ~= pb[1] then
return pa[1] < pb[1]
end
return pa[3] < pb[3]
end)
end
local bricksRoot = workspace:FindFirstChild("Bricks")
local bricksFolder = bricksRoot and bricksRoot:FindFirstChild(LocalPlayer.Name)
local function setStatus(text)
if _AB.statusLabel then
_AB.statusLabel:Set(text)
end
end
local function checkable(b)
return not (b.s or b.size)
end
local function centerOf(b)
local posses = b.p or b.pos
return Vector3.new(posses[1], posses[2], posses[3]) + _AB.offset
end
local function scan()
local buckets = {}
if bricksFolder then
for _, obj in ipairs(bricksFolder:GetChildren()) do
if obj:IsA("BasePart") then
local p = obj.Position
local k = math.floor(p.X / 4) .. "," .. math.floor(p.Y / 4) .. "," .. math.floor(p.Z / 4)
local l = buckets[k]
if not l then
l = {}
buckets[k] = l
end
l[#l + 1] = p
end
end
end
return buckets
end
local function exists(buckets, c)
local bx, by, bz = math.floor(c.X / 4), math.floor(c.Y / 4), math.floor(c.Z / 4)
for dx = -1, 1 do
for dy = -1, 1 do
for dz = -1, 1 do
local l = buckets[(bx + dx) .. "," .. (by + dy) .. "," .. (bz + dz)]
if l then
for _, p in ipairs(l) do
if (p - c).Magnitude < 0.6 then
return true
end
end
end
end
end
end
return false
end
local function ensureChar()
local waited = 0
while not _AB.stopped do
local c = LocalPlayer.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
if c and h and h.Health > 0 and c:FindFirstChild("HumanoidRootPart") then
char = c
local build = c:FindFirstChild("Build") or LocalPlayer.Backpack:FindFirstChild("Build")
if build and build.Parent ~= c then
build.Parent = c
end
return true
end
task.wait(0.5)
waited += 0.5
if waited > 30 then
return false
end
end
return false
end
local function place(b)
local pos = centerOf(b)
local color = Color3.fromRGB(table.unpack(b.c or b.color))
local bsize = nil
if b.s or b.size then
bsize = Vector3.new(table.unpack(b.s or b.size))
end
if char and char:FindFirstChild("HumanoidRootPart") then
char.HumanoidRootPart.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
end
_AB.buildblock(pos, b.m or b.mat, color, nil, bsize, nil, b.o or b.origmat, b.sp or b.sprayed, b.a or b.anchored, b.cc or b.collide)
task.wait(_AB.buildSpeed)
end
local total = #list
local done = 0
local existing = (_AB.skipExisting ~= false) and scan() or nil
for _, b in ipairs(list) do
if _AB.stopped then
break
end
if not ensureChar() then
break
end
if not (existing and checkable(b) and exists(existing, centerOf(b))) then
place(b)
end
done += 1
if done % 5 == 0 or done == total then
setStatus("Auto Build: " .. done .. "/" .. total)
end
end
local missingCount = 0
if not _AB.stopped and _AB.verify ~= false and bricksFolder then
for round = 1, 3 do
task.wait(0.8)
if _AB.stopped then
break
end
local current = scan()
local missing = {}
for _, b in ipairs(list) do
if checkable(b) and not exists(current, centerOf(b)) then
missing[#missing + 1] = b
end
end
missingCount = #missing
if missingCount == 0 or round == 3 then
break
end
setStatus("Auto Build: fixing " .. missingCount .. " missing")
for _, b in ipairs(missing) do
if _AB.stopped or not ensureChar() then
break
end
place(b)
end
end
end
if _AB.stopped then
setStatus("Auto Build: stopped")
elseif missingCount > 0 then
setStatus("Auto Build: done, " .. missingCount .. " missing")
else
setStatus("Auto Build: done")
end
end)
end
end)
__x(function()
_G.AltCoop = _G.AltCoop or {}
end)
__x(function()
_G.AltCoop.buildInfo = function()
return {
name = _AB.selectedBuild,
ox = _AB.offset.X,
oy = _AB.offset.Y,
oz = _AB.offset.Z,
speed = _AB.buildSpeed,
resize = _AB.resizewait,
color = _AB.colorbool,
tp = _AB.tp
}
end
end)
__x(function()
_AB.applyCoop = function(a)
_AB.offset = Vector3.new(a.ox or 0, a.oy or 0, a.oz or 0)
_AB.buildSpeed = a.speed or _AB.buildSpeed
_AB.resizewait = a.resize or _AB.resizewait
if a.color ~= nil then _AB.colorbool = a.color end
if a.tp ~= nil then _AB.tp = a.tp end
end
end)
__x(function()
_G.AltCoop.buildSlices = function(name, n)
local path = "TCOLSaves/" .. tostring(name) .. ".json"
if not isfile(path) then return nil end
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
if not ok or type(data) ~= "table" then return nil end
local slices = {}
for k = 1, n do
local first = math.floor((k - 1) * #data / n) + 1
local last = math.floor(k * #data / n)
local out = {}
for i = first, last do out[#out + 1] = data[i] end
slices[k] = out
end
return slices
end
end)
__x(function()
_G.AltCoop.buildData = function(settings, bricks)
_AB.applyCoop(settings or {})
_AB.loadSelected(1, 1, bricks)
end
end)
__x(function()
_G.AltCoop.buildStop = function()
_AB.stopped = true
end
end)
__x(function()
_AB.setOffset = function()
local char = LocalPlayer.Character
if char and char:FindFirstChild("HumanoidRootPart") then
local spawnPart = workspace:FindFirstChild("Spawn")
if spawnPart then
_AB.offset = _AB.round(spawnPart.Position + char.HumanoidRootPart.Position)
end
end
end
end)
__x(function()
_AB.optimizeAll = function()
for i,v in pairs(_AB.getfn()) do
local path = "TCOLSaves/" .. v .. ".json"
if isfile(path) then
local data = HttpService:JSONDecode(readfile(path))
for i,b in pairs(data) do
if b.pos then b.p = b.pos; b.pos = nil end
if b.size then b.s = b.size; b.size = nil end
if b.color then b.c = b.color; b.color = nil end
if b.material then b.m = b.material; b.material = nil end
if b.anchored then b.a = b.anchored; b.anchored = nil end
if b.collide then b.cc = b.collide; b.collide = nil end
end
writefile(path, HttpService:JSONEncode(data))
end
end
end
end)
__x(function()
_AB.deleteSelected = function()
if not _AB.selectedBuild or _AB.selectedBuild == "" then return end
local path = "TCOLSaves/" .. _AB.selectedBuild .. ".json"
if isfile(path) then
delfile(path)
_AB.selectedBuild = nil
_AB.refreshBuilds()
end
end
end)
__x(function()
_AB.refreshBuilds()
end)
__x(function()
pcall(function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local lp = Players.LocalPlayer
local connections = {}
local function stopLoop(key)
if connections[key] then
connections[key]:Disconnect()
connections[key] = nil
end
end
local function startLoop(key, interval, fn)
stopLoop(key)
local elapsed = 0
connections[key] = RunService.Heartbeat:Connect(function(dt)
elapsed = elapsed + dt
if elapsed < interval then
return
end
elapsed = 0
pcall(fn)
end)
end
local function makePrompt(text, cooldown, action)
local busy = false
local bind = Instance.new("BindableFunction")
function bind.OnInvoke(choice)
if choice == "Yes" then
pcall(action)
busy = false
end
end
return function()
if busy then
return
end
busy = true
pcall(function()
StarterGui:SetCore("SendNotification", {
Title = "Notification",
Text = text,
Callback = bind,
Button1 = "Yes",
Button2 = "No",
Duration = cooldown,
})
end)
task.delay(cooldown, function()
busy = false
end)
end
end
local function getHumanoid()
local char = lp.Character
return char and char:FindFirstChildOfClass("Humanoid")
end
local askReset = makePrompt("Reset your character?", 5, function()
local hum = getHumanoid()
if hum then
hum.Health = 0
end
end)
local askUnstun = makePrompt("UnTackle your character?", 20, function()
local hum = getHumanoid()
if hum then
hum.PlatformStand = false
hum.Sit = false
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
local function breakVelocity()
task.spawn(function()
local zero = Vector3.new(0, 0, 0)
local finish = tick() + 1
while tick() < finish do
local char = lp.Character
if char then
for _, part in ipairs(char:GetChildren()) do
if part:IsA("BasePart") then
part.AssemblyLinearVelocity = zero
part.AssemblyAngularVelocity = zero
end
end
end
RunService.Heartbeat:Wait()
end
end)
end
Anti67:AddToggle({
Name = "Anti Gravity",
Info = "Keeps the gravity at its normal value",
Default = false,
Callback = function(value)
if value then
startLoop("AntiGravity", 0.1, function()
if lp:GetAttribute("Flying") == true then
return
end
if workspace.Gravity ~= 196.2 then
workspace.Gravity = 196.2
end
end)
else
stopLoop("AntiGravity")
end
end,
})
Anti67:AddToggle({
Name = "Anti Drag",
Info = "Prevents other players from dragging you",
Default = false,
Callback = function(value)
if value then
startLoop("AntiDrag", 0.1, function()
local char = lp.Character
if not char then
return
end
local dragger = char:FindFirstChild("Dragger")
local hum = char:FindFirstChildOfClass("Humanoid")
if dragger and hum then
dragger.ResponseStyle = Enum.DragDetectorResponseStyle.Custom
if hum.PlatformStand then
hum.PlatformStand = false
hum.Sit = false
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end
end)
else
stopLoop("AntiDrag")
end
end,
})
Anti67:AddToggle({
Name = "Anti Invisible",
Info = "Asks to reset you when your body gets invisible",
Default = false,
Callback = function(value)
if value then
startLoop("AntiInvisible", 0.5, function()
local char = lp.Character
if not char then
return
end
local torso = char:FindFirstChild("Torso")
if torso and char:FindFirstChild("Humanoid") and torso.Transparency == 1 then
askReset()
end
end)
else
stopLoop("AntiInvisible")
end
end,
})
Anti67:AddToggle({
Name = "Anti Stun",
Info = "Asks to untackle you when you get stunned",
Default = false,
Callback = function(value)
if value then
startLoop("AntiStun", 0.5, function()
local hum = getHumanoid()
if hum and hum.PlatformStand == true then
askUnstun()
end
end)
else
stopLoop("AntiStun")
end
end,
})
Anti67:AddToggle({
Name = "Anti Farlands",
Info = "Brings you back to the map if you get flung too far away",
Default = false,
Callback = function(value)
if value then
startLoop("AntiFarlands", 0.1, function()
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not hrp then
return
end
local pos = hrp.Position
if math.abs(pos.X) > 10000 or math.abs(pos.Y) > 10000 or math.abs(pos.Z) > 10000 then
char:PivotTo(CFrame.new(0, 51, 0))
hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
breakVelocity()
end
end)
else
stopLoop("AntiFarlands")
end
end,
})
Anti67:AddToggle({
Name = "Anti Cursed",
Info = "Disables the cursed lighting effects",
Default = false,
Callback = function(value)
if value then
local lighting = game:GetService("Lighting")
startLoop("AntiCursed", 0.5, function()
local rgb = lighting:FindFirstChild("RGB")
if rgb then
rgb.Enabled = false
end
local cc = lighting:FindFirstChild("ColorCorrection")
if cc then
cc.Enabled = false
end
end)
else
stopLoop("AntiCursed")
end
end,
})
local walkSpeedValue = 16
local jumpPowerValue = 50
local walkSpeedTouched = false
local jumpPowerTouched = false
local function applyCharacterStats()
local hum = getHumanoid()
if not hum then
return
end
if walkSpeedTouched then
hum.WalkSpeed = walkSpeedValue
end
if jumpPowerTouched then
pcall(function()
hum.JumpPower = jumpPowerValue
end)
pcall(function()
hum.JumpHeight = jumpPowerValue * 0.56
end)
end
end
lp.CharacterAdded:Connect(function(char)
char:WaitForChild("Humanoid", 10)
task.wait(0.5)
applyCharacterStats()
end)
LP67:AddSlider({
Name = "Walk Speed",
Info = "Set your character walk speed",
Min = 16,
Max = 100,
Default = 16,
Callback = function(value)
walkSpeedValue = value
walkSpeedTouched = true
applyCharacterStats()
end,
})
LP67:AddSlider({
Name = "Jump Power",
Info = "Set your character jump power",
Min = 50,
Max = 100,
Default = 50,
Callback = function(value)
jumpPowerValue = value
jumpPowerTouched = true
applyCharacterStats()
end,
})
LP67:AddToggle({
Name = "Noclip",
Info = "Walk through blocks and walls",
Default = false,
Callback = function(value)
if value then
connections.Noclip = RunService.Stepped:Connect(function()
local char = lp.Character
if not char then
return
end
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = false
end
end
end)
else
stopLoop("Noclip")
local char = lp.Character
if char then
for _, name in ipairs({ "Head", "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart" }) do
local part = char:FindFirstChild(name)
if part and part:IsA("BasePart") then
part.CanCollide = true
end
end
end
end
end,
})
end)
end)
__x(function()
pcall(function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer
local Auras67 = NS:AddGroup({
Name = "Auras🌀",
Info = "Auras🌀",
Side = "Left",
})
local range = 150
local speed = 100
local rainbowTerrain = false
local auraConnections = {}
local toggles = {}
local recent = {}
local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Include
overlapParams.MaxParts = 20000
local function getFolder()
return workspace:FindFirstChild("Bricks") or workspace:FindFirstChild("Cubes")
end
local function scanBlocks(center, includeTerrain)
local folder = getFolder()
local found = {}
if folder then
overlapParams.FilterDescendantsInstances = { folder }
local size = Vector3.new(range * 2, range * 2, range * 2)
local ok, parts = pcall(workspace.GetPartBoundsInBox, workspace, CFrame.new(center), size, overlapParams)
if ok and type(parts) == "table" then
for _, part in ipairs(parts) do
found[#found + 1] = part
end
end
end
if includeTerrain then
for _, part in ipairs(workspace:GetChildren()) do
if part:IsA("BasePart") and part.Anchored and (part.Position - center).Magnitude <= range * 1.75 then
found[#found + 1] = part
end
end
end
local distances = {}
for _, part in ipairs(found) do
distances[part] = (part.Position - center).Magnitude
end
table.sort(found, function(a, b)
return distances[a] < distances[b]
end)
return found
end
local function equipTool(name)
local char = lp.Character
local backpack = lp:FindFirstChild("Backpack")
if not char then
return nil
end
local tool = char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
if tool and tool.Parent ~= char then
tool.Parent = char
end
return tool
end
local function getPaintEvent()
local tool = equipTool("Paint")
local toolScript = tool and tool:FindFirstChild("Script")
return toolScript and toolScript:FindFirstChild("Event")
end
local function getBucketRemote()
local tool = equipTool("PaintBucket")
local remotes = tool and tool:FindFirstChild("Remotes")
return remotes and remotes:FindFirstChild("ServerControls")
end
local function onCooldown(block, seconds)
local last = recent[block]
if last and tick() - last < seconds then
return true
end
recent[block] = tick()
return false
end
local auraDefinitions = {
Rainbow = {
includeTerrain = function()
return rainbowTerrain
end,
fire = function(block, hrp)
local color = Color3.fromHSV((tick() * 0.2 + block.Position.X * 0.01) % 1, 1, 1)
local bucket = getBucketRemote()
if bucket then
task.spawn(function()
pcall(bucket.InvokeServer, bucket, "PaintPart", { Part = block, Color = color })
end)
return
end
local event = getPaintEvent()
if event then
event:FireServer(block, Enum.NormalId.Top, hrp.Position, "color", color, "", "")
end
end,
},
Toxic = {
includeTerrain = function()
return false
end,
fire = function(block, hrp)
if onCooldown(block, 4) then
return
end
local event = getPaintEvent()
if event then
event:FireServer(block, Enum.NormalId.Top, hrp.Position, "material", Color3.new(0, 0, 0), "toxic", "")
end
end,
},
Anchor = {
includeTerrain = function()
return false
end,
fire = function(block, hrp)
if block.Anchored or onCooldown(block, 2) then
return
end
local event = getPaintEvent()
if event then
event:FireServer(block, Enum.NormalId.Top, hrp.Position, "material", nil, "anchor", "")
end
end,
},
Unanchor = {
includeTerrain = function()
return false
end,
fire = function(block, hrp)
if not block.Anchored or onCooldown(block, 2) then
return
end
local event = getPaintEvent()
if event then
event:FireServer(block, Enum.NormalId.Top, hrp.Position, "material", nil, "anchor", "")
end
end,
},
}
local function stopAura(name)
if auraConnections[name] then
auraConnections[name]:Disconnect()
auraConnections[name] = nil
end
end
local function startAura(name)
stopAura(name)
local definition = auraDefinitions[name]
local queue = {}
local index = 1
local allowance = 0
auraConnections[name] = RunService.Heartbeat:Connect(function(dt)
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not hrp then
return
end
allowance = math.min(allowance + dt * speed, math.max(speed, 20))
while allowance >= 1 do
if index > #queue then
queue = scanBlocks(hrp.Position, definition.includeTerrain())
index = 1
if next(recent) ~= nil and #queue == 0 then
recent = {}
end
if #queue == 0 then
allowance = 0
return
end
end
local block = queue[index]
index = index + 1
allowance = allowance - 1
if block and block.Parent then
pcall(definition.fire, block, hrp)
end
end
end)
end
local function addAura(name, info)
toggles[name] = Auras67:AddToggle({
Name = name .. " Aura",
Info = info,
Default = false,
Callback = function(value)
if value then
startAura(name)
else
stopAura(name)
end
end,
})
end
addAura("Rainbow", "Paints every block in range with rainbow colors, one after another")
Auras67:AddToggle({
Name = "Rainbow Terrain",
Info = "Rainbow Aura also paints the terrain and ground parts",
Default = false,
Callback = function(value)
rainbowTerrain = value
end,
})
addAura("Toxic", "Toxifies every block in range")
addAura("Anchor", "Anchors every unanchored block in range")
addAura("Unanchor", "Unanchors every anchored block in range")
Auras67:AddSlider({
Name = "Aura Range",
Info = "Cube radius around you affected by the auras",
Min = 5,
Max = 500,
Default = 150,
Callback = function(value)
range = math.floor(value)
end,
})
Auras67:AddSlider({
Name = "Aura Speed",
Info = "Blocks processed per second by each aura",
Min = 5,
Max = 200,
Default = 100,
Callback = function(value)
speed = math.floor(value)
end,
})
Auras67:AddButton({
Name = "Stop All Auras",
Info = "Turns off every aura of this group",
Callback = function()
for _, toggle in pairs(toggles) do
toggle:Set(false)
end
for name in pairs(auraConnections) do
stopAura(name)
end
end,
})
end)
end)
__x(function()
pcall(function()
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local World67 = NS:AddGroup({
Name = "World🌅",
Info = "World🌅",
Side = "Right",
})
local cycleSpeed = 0.5
local currentTime = Lighting.ClockTime
local settingTime = false
local cycleConnection = nil
local overrideConnection = nil
local function stopCycle()
if cycleConnection then
cycleConnection:Disconnect()
cycleConnection = nil
end
if overrideConnection then
overrideConnection:Disconnect()
overrideConnection = nil
end
end
World67:AddToggle({
Name = "Day/Night Cycle",
Info = "Smoothly cycles day and night overriding the game",
Default = false,
Callback = function(value)
stopCycle()
if not value then
return
end
currentTime = Lighting.ClockTime
overrideConnection = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
if not settingTime then
settingTime = true
Lighting.ClockTime = currentTime
settingTime = false
end
end)
cycleConnection = RunService.Heartbeat:Connect(function(dt)
currentTime = (currentTime + dt * cycleSpeed) % 24
settingTime = true
Lighting.ClockTime = currentTime
settingTime = false
end)
end,
})
World67:AddSlider({
Name = "Cycle Speed",
Info = "In game hours per real second",
Min = 0.1,
Max = 5,
Default = 0.5,
Callback = function(value)
cycleSpeed = value
end,
})
end)
end)
__x(function()
pcall(function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local lp = Players.LocalPlayer
local mouse = lp:GetMouse()
local FONT = Enum.Font.Garamond
local TEXT_COLOR = Color3.fromRGB(242, 236, 226)
local ALL_FACES = {
Enum.NormalId.Top,
Enum.NormalId.Bottom,
Enum.NormalId.Front,
Enum.NormalId.Back,
Enum.NormalId.Left,
Enum.NormalId.Right,
}
local function getFolder()
return workspace:FindFirstChild("Cubes") or workspace:FindFirstChild("Bricks")
end
local function isOG()
return workspace:FindFirstChild("Cubes") ~= nil
end
local function getHrp()
local char = lp.Character
return char and char:FindFirstChild("HumanoidRootPart")
end
local function getPos()
local hrp = getHrp()
return hrp and hrp.Position or Vector3.new(0, 0, 0)
end
local function say(text)
pcall(function()
TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(
string.format("<font color='#%s'>%s</font>", Color3.fromRGB(0, 170, 255):ToHex(), text)
)
end)
end
local function chat(msg)
pcall(function()
TextChatService.TextChannels.RBXGeneral:SendAsync(msg)
end)
end
local function sanitizeName(txt)
if string.sub(txt, 1, 3):lower() == "btc" then
txt = "bt"
end
if string.sub(txt, 1, 3):lower() == "fat" then
txt = "fa"
end
if not isOG() then
txt = string.gsub(txt, "_", ".")
end
return string.sub(txt, 1, 7)
end
local function resolvePlayer(part)
local current = part
while current and current ~= workspace and current ~= game do
local found = Players:GetPlayerFromCharacter(current)
if found then
return found
end
current = current.Parent
end
return nil
end
local function isSelectable(part, hit)
local folder = getFolder()
local hrp = getHrp()
if part and hit and folder and hrp then
return (hit - hrp.Position).Magnitude < 30 and part:IsDescendantOf(folder)
end
return false
end
local function equipTool(name)
local char = lp.Character
local backpack = lp:FindFirstChild("Backpack")
if not char then
return nil
end
local tool = char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
if tool and tool.Parent ~= char then
tool.Parent = char
task.wait()
end
return tool
end
local function paintFire(...)
local args = table.pack(...)
local tool = equipTool("Paint")
if not tool then
return false
end
local orig = tool:FindFirstChild("origevent")
if orig then
return pcall(function()
orig:Invoke(table.unpack(args, 1, args.n))
end)
end
local toolScript = tool:FindFirstChild("Script")
local event = toolScript and toolScript:FindFirstChild("Event")
if event then
return pcall(function()
event:FireServer(table.unpack(args, 1, args.n))
end)
end
return false
end
local function deleteBlock(block)
local hrp = getHrp()
if not hrp then
return false
end
local tool = equipTool("Delete")
if not tool then
return false
end
if isOG() then
local events = lp.Backpack:FindFirstChild("Events")
if events then
return pcall(function()
events:FireServer(hrp.Position, Enum.NormalId.Top, block)
end)
end
return false
end
local toolScript = tool:FindFirstChild("Script")
local event = toolScript and toolScript:FindFirstChild("Event")
if event then
return pcall(function()
event:FireServer(block, hrp.Position)
end)
end
return false
end
local function giveTool(tool)
tool.Parent = lp:WaitForChild("Backpack")
end
local function addPiece(tool, handle, shape, size, offset, color, material, transparency)
local piece
if shape == "Wedge" then
piece = Instance.new("WedgePart")
else
piece = Instance.new("Part")
if shape == "Ball" then
piece.Shape = Enum.PartType.Ball
elseif shape == "Cylinder" then
piece.Shape = Enum.PartType.Cylinder
end
end
piece.Size = size
piece.Color = color
piece.Material = material or Enum.Material.SmoothPlastic
piece.Transparency = transparency or 0
piece.CanCollide = false
piece.CanQuery = false
piece.CanTouch = false
piece.Massless = true
piece.CastShadow = false
piece.CFrame = handle.CFrame * offset
local weld = Instance.new("Weld")
weld.Part0 = handle
weld.Part1 = piece
weld.C0 = offset
weld.Parent = piece
piece.Parent = tool
return piece
end
local DARK = Color3.fromRGB(34, 37, 46)
local NEON = Enum.Material.Neon
local METAL = Enum.Material.Metal
local PLASTIC = Enum.Material.SmoothPlastic
local GLASS = Enum.Material.Glass
local ALONG_Z = CFrame.Angles(0, math.rad(90), 0)
local designs = {}
designs["Clone Tool"] = function(tool, handle, color)
addPiece(tool, handle, "Ball", Vector3.new(0.5, 0.5, 0.5), CFrame.new(0, 0, 1.15), color, NEON)
addPiece(tool, handle, "Block", Vector3.new(1, 0.16, 0.16), CFrame.new(0, 0, -0.95), DARK, METAL)
addPiece(tool, handle, "Block", Vector3.new(0.75, 0.75, 0.75), CFrame.new(0, 0, -1.5), color, NEON)
addPiece(
tool,
handle,
"Block",
Vector3.new(0.75, 0.75, 0.75),
CFrame.new(0.42, 0.42, -1.92),
color,
GLASS,
0.45
)
end
designs["Move Tool"] = function(tool, handle, color)
addPiece(tool, handle, "Ball", Vector3.new(0.6, 0.6, 0.6), CFrame.new(0, 0, -1.4), color, NEON)
addPiece(tool, handle, "Block", Vector3.new(1.3, 0.13, 0.13), CFrame.new(0, 0, -1.4), Color3.fromRGB(255, 80, 80), NEON)
addPiece(tool, handle, "Block", Vector3.new(0.13, 1.3, 0.13), CFrame.new(0, 0, -1.4), Color3.fromRGB(80, 255, 120), NEON)
addPiece(tool, handle, "Block", Vector3.new(0.13, 0.13, 1.3), CFrame.new(0, 0, -1.4), Color3.fromRGB(80, 160, 255), NEON)
for _, tip in ipairs({
Vector3.new(0.65, 0, 0),
Vector3.new(-0.65, 0, 0),
Vector3.new(0, 0.65, 0),
Vector3.new(0, -0.65, 0),
Vector3.new(0, 0, -0.65),
}) do
addPiece(tool, handle, "Ball", Vector3.new(0.2, 0.2, 0.2), CFrame.new(tip + Vector3.new(0, 0, -1.4)), Color3.new(1, 1, 1), NEON)
end
end
designs["Editor Tool"] = function(tool, handle, color)
addPiece(tool, handle, "Cylinder", Vector3.new(0.22, 1.05, 1.05), CFrame.new(0, 0, -1.45), color, NEON)
addPiece(tool, handle, "Cylinder", Vector3.new(0.3, 0.5, 0.5), CFrame.new(0, 0, -1.45), DARK, METAL)
for index = 0, 5 do
local angle = math.rad(index * 60)
addPiece(
tool,
handle,
"Block",
Vector3.new(0.22, 0.24, 0.24),
CFrame.new(0, math.sin(angle) * 0.58, -1.45 + math.cos(angle) * 0.58),
color,
NEON
)
end
addPiece(tool, handle, "Block", Vector3.new(0.45, 0.45, 0.2), CFrame.new(0, 0, 0.9), color, NEON)
end
designs["Replication Tool"] = function(tool, handle, color)
addPiece(tool, handle, "Ball", Vector3.new(0.7, 0.7, 0.7), CFrame.new(0, 0, -1.3), color, NEON)
addPiece(tool, handle, "Ball", Vector3.new(0.7, 0.7, 0.7), CFrame.new(0, 0, -2), color, GLASS, 0.5)
addPiece(tool, handle, "Cylinder", Vector3.new(0.08, 1.15, 1.15), CFrame.new(0, 0, -1.65) * ALONG_Z, Color3.new(1, 1, 1), NEON, 0.2)
addPiece(tool, handle, "Cylinder", Vector3.new(0.08, 0.8, 0.8), CFrame.new(0, 0, -0.9) * ALONG_Z, color, NEON, 0.1)
end
designs["Moderation Tool"] = function(tool, handle, color)
addPiece(tool, handle, "Cylinder", Vector3.new(1.3, 0.62, 0.62), CFrame.new(0, 0, -1.4), color, PLASTIC)
addPiece(tool, handle, "Block", Vector3.new(0.14, 0.78, 0.78), CFrame.new(0.68, 0, -1.4), DARK, METAL)
addPiece(tool, handle, "Block", Vector3.new(0.14, 0.78, 0.78), CFrame.new(-0.68, 0, -1.4), DARK, METAL)
addPiece(tool, handle, "Block", Vector3.new(0.3, 0.3, 0.3), CFrame.new(0, 0, -1.4), Color3.new(1, 1, 1), NEON)
addPiece(tool, handle, "Ball", Vector3.new(0.45, 0.45, 0.45), CFrame.new(0, 0, 1.15), color, NEON)
end
designs["Giver Tool"] = function(tool, handle, color)
addPiece(tool, handle, "Block", Vector3.new(0.85, 0.85, 0.85), CFrame.new(0, 0, -1.5), color, PLASTIC)
addPiece(tool, handle, "Block", Vector3.new(0.14, 0.92, 0.92), CFrame.new(0, 0, -1.5), Color3.fromRGB(255, 240, 120), NEON)
addPiece(tool, handle, "Block", Vector3.new(0.92, 0.14, 0.92), CFrame.new(0, 0, -1.5), Color3.fromRGB(255, 240, 120), NEON)
addPiece(tool, handle, "Ball", Vector3.new(0.34, 0.34, 0.34), CFrame.new(0.2, 0.5, -1.5), Color3.fromRGB(255, 240, 120), NEON)
addPiece(tool, handle, "Ball", Vector3.new(0.34, 0.34, 0.34), CFrame.new(-0.2, 0.5, -1.5), Color3.fromRGB(255, 240, 120), NEON)
end
designs["Trap Editor Tool"] = function(tool, handle, color)
addPiece(
tool,
handle,
"Block",
Vector3.new(0.65, 0.65, 0.65),
CFrame.new(0, 0, -1.5) * CFrame.Angles(math.rad(45), math.rad(45), 0),
color,
NEON
)
addPiece(tool, handle, "Cylinder", Vector3.new(0.08, 1.25, 1.25), CFrame.new(0, 0, -1.5) * ALONG_Z, Color3.new(1, 1, 1), NEON, 0.25)
for _, direction in ipairs({
Vector3.new(0.55, 0, 0),
Vector3.new(-0.55, 0, 0),
Vector3.new(0, 0.55, 0),
Vector3.new(0, -0.55, 0),
}) do
addPiece(tool, handle, "Wedge", Vector3.new(0.16, 0.34, 0.16), CFrame.new(direction + Vector3.new(0, 0, -1.5)), Color3.new(1, 1, 1), NEON)
end
end
designs["RoTool"] = function(tool, handle, color)
addPiece(tool, handle, "Cylinder", Vector3.new(0.12, 1.15, 1.15), CFrame.new(0, 0, -1.5) * ALONG_Z, color, NEON)
addPiece(tool, handle, "Cylinder", Vector3.new(0.16, 0.82, 0.82), CFrame.new(0, 0, -1.5) * ALONG_Z, DARK, METAL)
addPiece(tool, handle, "Ball", Vector3.new(0.3, 0.3, 0.3), CFrame.new(0, 0, -1.5), color, NEON)
addPiece(tool, handle, "Ball", Vector3.new(0.2, 0.2, 0.2), CFrame.new(0, 0.58, -1.5), Color3.new(1, 1, 1), NEON)
addPiece(tool, handle, "Wedge", Vector3.new(0.14, 0.3, 0.22), CFrame.new(0.58, 0, -1.5) * CFrame.Angles(0, 0, math.rad(90)), Color3.new(1, 1, 1), NEON)
addPiece(tool, handle, "Wedge", Vector3.new(0.14, 0.3, 0.22), CFrame.new(-0.58, 0, -1.5) * CFrame.Angles(0, 0, math.rad(-90)), Color3.new(1, 1, 1), NEON)
end
designs["RoTool Cframe"] = designs["RoTool"]
local function newTool(name, tip, color)
local tool = Instance.new("Tool")
tool.Name = name
tool.ToolTip = tip
tool.RequiresHandle = true
local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(0.34, 0.34, 2.3)
handle.Color = DARK
handle.Material = METAL
handle.CanCollide = false
handle.Parent = tool
addPiece(tool, handle, "Block", Vector3.new(0.4, 0.4, 0.28), CFrame.new(0, 0, 0.55), color, NEON)
addPiece(tool, handle, "Block", Vector3.new(0.4, 0.4, 0.28), CFrame.new(0, 0, 0.05), color, NEON)
local design = designs[name]
if design then
pcall(design, tool, handle, color)
end
return tool
end
local function bindCleanup(tool, connections, cleanup)
table.insert(
connections,
tool.AncestryChanged:Connect(function()
if tool.Parent and tool.Parent.Parent then
return
end
for _, connection in ipairs(connections) do
pcall(function()
connection:Disconnect()
end)
end
if cleanup then
pcall(cleanup)
end
end)
)
end
local TweenService = game:GetService("TweenService")
local function tweenTo(obj, props, duration)
TweenService:Create(obj, TweenInfo.new(duration or 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end
local function addStroke(parent, thickness)
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = thickness
stroke.Parent = parent
local metal = Instance.new("UIGradient")
metal.Rotation = 90
metal.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(84, 80, 78)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(26, 26, 29)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 4, 6)),
})
metal.Parent = stroke
return stroke
end
local function addCorner(parent, radius)
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, radius)
corner.Parent = parent
return corner
end
local function limitText(parent, size)
local constraint = Instance.new("UITextSizeConstraint")
constraint.MaxTextSize = size
constraint.Parent = parent
return constraint
end
local function addSurface(obj, rotation)
local gradient = Instance.new("UIGradient")
gradient.Rotation = rotation or 90
gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(138, 138, 146))
gradient.Parent = obj
return gradient
end
local function addBevel(obj)
local rim = Instance.new("Frame")
rim.Name = "Bevel"
rim.BackgroundTransparency = 1
rim.BorderSizePixel = 0
rim.Active = false
rim.Size = UDim2.new(1, -6, 1, -6)
rim.Position = UDim2.new(0, 3, 0, 3)
rim.ZIndex = obj.ZIndex
rim.Parent = obj
addCorner(rim, 7)
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 1
stroke.Transparency = 0.45
stroke.Parent = rim
local gradient = Instance.new("UIGradient")
gradient.Rotation = 90
gradient.Color = ColorSequence.new(Color3.fromRGB(92, 88, 86), Color3.fromRGB(10, 10, 12))
gradient.Parent = stroke
return rim
end
local function sinkApply(obj, sunk, duration)
duration = duration or 0.08
local depth = obj:GetAttribute("SinkDepth") or 3
local padding = obj:FindFirstChild("SinkPad")
if not padding then
padding = Instance.new("UIPadding")
padding.Name = "SinkPad"
padding.Parent = obj
end
tweenTo(padding, { PaddingTop = UDim.new(0, sunk and depth or 0) }, duration)
local surface = obj:FindFirstChildOfClass("UIGradient")
if surface then
tweenTo(surface, { Rotation = sunk and 270 or 90 }, duration)
end
local outline = obj:FindFirstChildOfClass("UIStroke")
local outlineGradient = outline and outline:FindFirstChildOfClass("UIGradient")
if outlineGradient then
tweenTo(outlineGradient, { Rotation = sunk and 270 or 90 }, duration)
end
local bevel = obj:FindFirstChild("Bevel")
local bevelStroke = bevel and bevel:FindFirstChildOfClass("UIStroke")
local bevelGradient = bevelStroke and bevelStroke:FindFirstChildOfClass("UIGradient")
if bevelGradient then
tweenTo(bevelGradient, { Rotation = sunk and 270 or 90 }, duration)
end
end
local function sinkPress(obj, pressed, duration)
sinkApply(obj, pressed or obj:GetAttribute("Sunk") == true, duration)
end
local function setSunk(obj, sunk, duration)
obj:SetAttribute("Sunk", sunk)
sinkApply(obj, sunk, duration)
end
local BUTTON_COLOR = Color3.fromRGB(50, 50, 54)
local function makeButton(parent, text, callback)
local button = Instance.new("TextButton")
button.BackgroundColor3 = BUTTON_COLOR
button.BackgroundTransparency = 0
button.BorderSizePixel = 0
button.Font = FONT
button.Text = text
button.TextColor3 = TEXT_COLOR
button.TextScaled = true
button.AutoButtonColor = false
button.Parent = parent
addStroke(button, 2)
addCorner(button, 10)
addSurface(button)
addBevel(button)
limitText(button, 17)
button:SetAttribute("SinkDepth", 4)
local pressedAt = 0
local function release()
local stamp = pressedAt
task.delay(math.max(0, 0.14 - (tick() - pressedAt)), function()
if pressedAt == stamp then
sinkPress(button, false, 0.14)
end
end)
end
button.MouseButton1Down:Connect(function()
pressedAt = tick()
sinkPress(button, true, 0.05)
end)
button.MouseButton1Up:Connect(release)
button.MouseLeave:Connect(release)
if callback then
button.MouseButton1Click:Connect(callback)
end
return button
end
local function setButtonState(button, on)
setSunk(button, on, 0.12)
end
local function createPanel(name, title, width)
local gui = Instance.new("ScreenGui")
gui.Name = name
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Enabled = false
gui:SetAttribute("ThemeRoot", true)
gui.Parent = CoreGui
local main = Instance.new("Frame")
main.Parent = gui
main.BackgroundColor3 = Color3.fromRGB(28, 28, 31)
main.BackgroundTransparency = 0.04
main.BorderSizePixel = 0
main.AnchorPoint = Vector2.new(1, 0)
main.Position = UDim2.new(1, -12, 0.2, 0)
main.Size = UDim2.new(0, width, 0, 0)
main.AutomaticSize = Enum.AutomaticSize.Y
main.Active = true
main.Draggable = true
addStroke(main, 3)
addCorner(main, 14)
addSurface(main)
local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 8)
padding.PaddingBottom = UDim.new(0, 8)
padding.PaddingLeft = UDim.new(0, 10)
padding.PaddingRight = UDim.new(0, 10)
padding.Parent = main
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = main
local header = Instance.new("TextLabel")
header.Parent = main
header.LayoutOrder = 0
header.BackgroundColor3 = Color3.fromRGB(50, 50, 54)
header.BackgroundTransparency = 0
header.BorderSizePixel = 0
header.Size = UDim2.new(1, 0, 0, 30)
header.Font = FONT
header.Text = string.upper(title)
header.TextColor3 = TEXT_COLOR
header.TextScaled = true
addStroke(header, 2)
addCorner(header, 10)
addSurface(header)
addBevel(header)
limitText(header, 22)
local panel = { gui = gui, frame = main, order = 1 }
local function nextOrder()
panel.order = panel.order + 1
return panel.order
end
function panel:label(text)
local label = Instance.new("TextLabel")
label.LayoutOrder = nextOrder()
label.BackgroundTransparency = 1
label.Size = UDim2.new(1, 0, 0, 20)
label.Font = FONT
label.Text = text
label.TextColor3 = TEXT_COLOR
label.TextScaled = true
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = main
limitText(label, 16)
return label
end
function panel:button(text, callback)
local button = makeButton(main, text, callback)
button.LayoutOrder = nextOrder()
button.Size = UDim2.new(1, 0, 0, 28)
return button
end
function panel:row(specs)
local holder = Instance.new("Frame")
holder.LayoutOrder = nextOrder()
holder.BackgroundTransparency = 1
holder.Size = UDim2.new(1, 0, 0, 28)
holder.Parent = main
local buttons = {}
local count = #specs
for index, spec in ipairs(specs) do
local button = makeButton(holder, spec[1], spec[2])
button.Size = UDim2.new(1 / count, -4, 1, 0)
button.Position = UDim2.new((index - 1) / count, 2, 0, 0)
buttons[index] = button
end
return buttons
end
function panel:input(placeholder, default)
local box = Instance.new("TextBox")
box.LayoutOrder = nextOrder()
box.Size = UDim2.new(1, 0, 0, 28)
box.BackgroundColor3 = Color3.fromRGB(34, 34, 38)
box.BackgroundTransparency = 0
box.BorderSizePixel = 0
box.Font = FONT
box.Text = default or ""
box.PlaceholderText = placeholder
box.PlaceholderColor3 = Color3.fromRGB(120, 112, 104)
box.TextColor3 = TEXT_COLOR
box.TextScaled = true
box.ClearTextOnFocus = false
box.Parent = main
addStroke(box, 2)
addCorner(box, 10)
addSurface(box, 270)
limitText(box, 17)
return box
end
local status = Instance.new("TextLabel")
status.LayoutOrder = 10000
status.BackgroundTransparency = 1
status.Size = UDim2.new(1, 0, 0, 34)
status.Font = FONT
status.Text = "Equip to start"
status.TextColor3 = Color3.fromRGB(172, 164, 155)
status.TextScaled = true
status.TextWrapped = true
status.Parent = main
limitText(status, 15)
panel.status = status
return panel
end
local function makeSelectionBox(color, thickness)
local box = Instance.new("SelectionBox")
box.Color3 = color
box.SurfaceColor3 = color
box.SurfaceTransparency = 0.8
box.LineThickness = thickness
box.Parent = CoreGui
return box
end
local function normalizeColorText(text)
local parts = string.split(text, ",")
if #parts < 3 then
return nil
end
local r, g, b = tonumber(parts[1]), tonumber(parts[2]), tonumber(parts[3])
if not r or not g or not b then
return nil
end
return Color3.fromRGB(r, g, b)
end
local createClone
local createMove
local createEditor
local createReplication
local createModeration
local createGiver
local createTrap
local createRoTool
local createRoToolCframe
pcall(function()
local panel = createPanel("CloneToolGui", "Clone Tool", 220)
local status = panel.status
local countLabel = panel:label("Selected: 0 block(s)")
local offsetLabel = panel:label("Offset: 0, 0, 0")
local radiusBox = panel:input("Nearby radius (default 30)", "30")
local MAX_BOXES = 150
local selected = {}
local boxes = {}
local boxCount = 0
local offset = Vector3.new(0, 0, 0)
local center = Vector3.new(0, 0, 0)
local snapOn = true
local building = false
local handles = nil
local handlePart = nil
local dragStart = nil
local lastHandleTime = 0
local snapButton
local function setSnap(value)
snapOn = value
snapButton.Text = snapOn and "Snap: ON  (G)" or "Snap: OFF (G)"
setButtonState(snapButton, snapOn)
end
snapButton = panel:button("Snap: ON  (G)", function()
setSnap(not snapOn)
end)
setButtonState(snapButton, true)
local function updateCount()
local total = 0
for _ in pairs(selected) do
total = total + 1
end
countLabel.Text = "Selected: " .. total .. " block(s)"
return total
end
local function updateOffsetLabel()
offsetLabel.Text = string.format("Offset: %.0f, %.0f, %.0f", offset.X, offset.Y, offset.Z)
end
local function computeCenter()
local sum = Vector3.new(0, 0, 0)
local total = 0
for part in pairs(selected) do
if part.Parent then
sum = sum + part.Position
total = total + 1
end
end
return total > 0 and (sum / total) or Vector3.new(0, 0, 0)
end
local function setHighlight(part, on)
if on then
if boxes[part] or boxCount >= MAX_BOXES then
return
end
local box = makeSelectionBox(Color3.fromRGB(255, 170, 0), 0.055)
box.Adornee = part
boxes[part] = box
boxCount = boxCount + 1
elseif boxes[part] then
boxes[part]:Destroy()
boxes[part] = nil
boxCount = boxCount - 1
end
end
local function clearHandles()
if handles then
handles:Destroy()
handles = nil
end
if handlePart then
handlePart:Destroy()
handlePart = nil
end
dragStart = nil
end
local function clearSelection()
for part in pairs(selected) do
setHighlight(part, false)
end
selected = {}
offset = Vector3.new(0, 0, 0)
center = Vector3.new(0, 0, 0)
clearHandles()
updateCount()
updateOffsetLabel()
end
local function buildHandles()
clearHandles()
center = computeCenter()
if updateCount() == 0 then
return
end
handlePart = Instance.new("Part")
handlePart.Anchored = true
handlePart.CanCollide = false
handlePart.CanQuery = false
handlePart.CastShadow = false
handlePart.Transparency = 1
handlePart.Size = Vector3.new(1, 1, 1)
handlePart.CFrame = CFrame.new(center + offset)
handlePart.Parent = workspace
handles = Instance.new("Handles")
handles.Adornee = handlePart
handles.Style = Enum.HandlesStyle.Movement
handles.Color3 = Color3.fromRGB(255, 200, 0)
handles.Parent = CoreGui
handles.MouseButton1Down:Connect(function()
dragStart = offset
lastHandleTime = tick()
end)
handles.MouseDrag:Connect(function(face, distance)
if not dragStart or not handlePart then
return
end
lastHandleTime = tick()
local step = snapOn and (math.round(distance / _AB.mult) * _AB.mult) or distance
offset = dragStart + Vector3.fromNormalId(face) * step
handlePart.CFrame = CFrame.new(center + offset)
updateOffsetLabel()
end)
end
local function toggleBlock(part)
if selected[part] then
selected[part] = nil
setHighlight(part, false)
else
selected[part] = true
setHighlight(part, true)
end
local total = updateCount()
if total > 0 then
buildHandles()
status.Text = total .. " selected. Move the handles, then Confirm"
else
clearHandles()
status.Text = "Tap blocks to select them"
end
end
local function selectNearby()
local folder = getFolder()
local hrp = getHrp()
if not folder or not hrp then
status.Text = "No blocks folder found"
return
end
local radius = math.clamp(tonumber(radiusBox.Text) or 30, 5, 300)
local origin = hrp.Position
for _, object in ipairs(folder:GetDescendants()) do
if object:IsA("BasePart") and (object.Position - origin).Magnitude <= radius then
if not selected[object] then
selected[object] = true
setHighlight(object, true)
end
end
end
local total = updateCount()
if total > 0 then
buildHandles()
status.Text = total .. " selected nearby. Move the handles, then Confirm"
else
status.Text = "No blocks in that radius"
end
end
local function doConfirm()
if building then
status.Text = "Already cloning"
return
end
local data = {}
for part in pairs(selected) do
if part.Parent then
local saved = _AB.saveblock(part)
if saved and saved.p then
table.insert(data, saved)
end
end
end
if #data == 0 then
status.Text = "Nothing selected. Tap blocks first"
return
end
table.sort(data, function(a, b)
if a.p[2] ~= b.p[2] then
return a.p[2] < b.p[2]
end
if a.p[1] ~= b.p[1] then
return a.p[1] < b.p[1]
end
return a.p[3] < b.p[3]
end)
local applied = offset
building = true
_AB.stopped = false
task.spawn(function()
for index, block in ipairs(data) do
if _AB.stopped then
break
end
local pos = Vector3.new(block.p[1], block.p[2], block.p[3]) + applied
local color = block.c and Color3.fromRGB(table.unpack(block.c)) or _AB.defaultcolor
local size = block.s and Vector3.new(table.unpack(block.s)) or nil
local hrp = getHrp()
if _AB.tp and hrp then
hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
end
pcall(_AB.buildblock, pos, block.m, color, nil, size, nil, block.o, block.sp, block.a, block.cc)
task.wait(_AB.buildSpeed)
status.Text = string.format("Cloning %d / %d", index, #data)
end
building = false
status.Text = _AB.stopped and "Clone stopped" or ("Done. " .. #data .. " block(s) cloned")
_AB.stopped = false
end)
end
local function doCancel()
clearSelection()
status.Text = "Cancelled. Tap blocks to select"
end
panel:button("Select Nearby", selectNearby)
panel:button("Confirm Clone", doConfirm)
panel:row({
{ "Cancel (R)", doCancel },
{
"Clear Sel.",
function()
clearSelection()
status.Text = "Selection cleared"
end,
},
})
panel:button("Stop Building", function()
_AB.stopped = true
status.Text = "Stopping the clone"
end)
panel:label("Tap a block to select or deselect")
createClone = function()
local connections = {}
local tool = newTool(
"Clone Tool",
"Tap blocks to select them, move the handles, then confirm to clone",
Color3.fromRGB(255, 170, 0),
Vector3.new(0.7, 0.7, 2.5),
Enum.Material.Neon
)
local equipped = false
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
panel.gui.Enabled = true
updateCount()
updateOffsetLabel()
status.Text = "Tap blocks to select them"
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
equipped = false
panel.gui.Enabled = false
end)
)
table.insert(
connections,
mouse.Button1Down:Connect(function()
if not equipped then
return
end
local target = mouse.Target
local folder = getFolder()
if not target or not folder or not target:IsDescendantOf(folder) then
return
end
task.delay(0.05, function()
if not equipped or tick() - lastHandleTime < 0.25 then
return
end
if target.Parent then
toggleBlock(target)
end
end)
end)
)
table.insert(
connections,
UserInputService.InputBegan:Connect(function(input, processed)
if processed or not equipped then
return
end
if input.KeyCode == Enum.KeyCode.G then
setSnap(not snapOn)
elseif input.KeyCode == Enum.KeyCode.R then
doCancel()
end
end)
)
bindCleanup(tool, connections, function()
panel.gui.Enabled = false
end)
return tool
end
end)
pcall(function()
local panel = createPanel("MoveToolGui", "Move Tool", 210)
local status = panel.status
local selection = nil
local originalCFrame = nil
local wasAnchored = false
local handles = nil
local dragStart = nil
local snapOn = true
local snapButton
local function toggleAnchor(part)
paintFire(part, Enum.NormalId.Top, getPos(), "material", nil, "anchor", "")
end
local function cleanHandles()
if handles then
handles:Destroy()
handles = nil
end
dragStart = nil
end
local function setSnap(value)
snapOn = value
snapButton.Text = snapOn and "Snap: ON  (G)" or "Snap: OFF (G)"
setButtonState(snapButton, snapOn)
end
snapButton = panel:button("Snap: ON  (G)", function()
setSnap(not snapOn)
end)
setButtonState(snapButton, true)
local function doConfirm()
if not selection or not selection.Parent then
cleanHandles()
selection = nil
status.Text = "Click a block to select"
return
end
local part = selection
local anchoredBefore = wasAnchored
local data = _AB.saveblock(part)
cleanHandles()
selection = nil
if not data or not data.p then
status.Text = "Could not read the block"
return
end
status.Text = "Moving server side"
task.spawn(function()
if not part.Anchored then
toggleAnchor(part)
task.wait(0.2)
end
deleteBlock(part)
task.wait(0.35)
local captured = nil
local originalUpdate = _AB.updateBlockCache
_AB.updateBlockCache = function(block, ...)
captured = block
return originalUpdate(block, ...)
end
local color = data.c and Color3.fromRGB(table.unpack(data.c)) or _AB.defaultcolor
local size = data.s and Vector3.new(table.unpack(data.s)) or nil
local pos = Vector3.new(data.p[1], data.p[2], data.p[3])
pcall(_AB.buildblock, pos, data.m, color, nil, size, true, data.o, data.sp, anchoredBefore, data.cc ~= false)
_AB.updateBlockCache = originalUpdate
_AB.stopped = false
if not captured or not captured.Parent then
local folder = getFolder()
local mine = folder and folder:FindFirstChild(lp.Name)
local expected = pos
if size then
expected = Vector3.new(pos.X + size.X / 2 - 0.5, pos.Y + size.Y / 2 - 0.5, pos.Z + size.Z / 2 - 0.5)
end
local closest = 3
for _, child in ipairs(mine and mine:GetChildren() or {}) do
if child:IsA("BasePart") then
local distance = (child.Position - expected).Magnitude
if distance < closest then
closest = distance
captured = child
end
end
end
end
if captured and captured.Parent then
for _ = 1, 4 do
task.wait(0.3)
if not captured.Parent or captured.Anchored == anchoredBefore then
break
end
paintFire(captured, Enum.NormalId.Top, captured.Position, "material", nil, "anchor", "")
end
if data.cc ~= nil and captured.Parent and captured.CanCollide ~= data.cc then
paintFire(captured, Enum.NormalId.Top, captured.Position, "material", nil, "collide", "")
end
end
status.Text = "Placed. Click a block to select"
end)
end
local function doCancel()
if selection and selection.Parent then
if originalCFrame then
selection.CFrame = originalCFrame
end
if wasAnchored and not selection.Anchored then
toggleAnchor(selection)
end
end
cleanHandles()
selection = nil
status.Text = "Cancelled. Click a block to select"
end
panel:row({ { "Confirm", doConfirm }, { "Cancel (R)", doCancel } })
panel:label("G = snap   R = cancel")
createMove = function()
local connections = {}
local tool = newTool(
"Move Tool",
"Click a block then drag the arrows to move it",
Color3.fromRGB(0, 180, 255),
Vector3.new(0.6, 0.6, 2.5),
Enum.Material.SmoothPlastic
)
local equipped = false
local box = makeSelectionBox(Color3.fromRGB(0, 200, 255), 0.05)
local function selectBlock(part)
doConfirm()
selection = part
originalCFrame = part.CFrame
wasAnchored = part.Anchored
box.Adornee = part
status.Text = "Unanchoring"
if part.Anchored then
toggleAnchor(part)
task.wait(0.2)
end
pcall(function()
lp.SimulationRadius = math.huge
end)
task.wait(0.1)
cleanHandles()
handles = Instance.new("Handles")
handles.Adornee = part
handles.Style = Enum.HandlesStyle.Movement
handles.Color3 = Color3.fromRGB(255, 210, 0)
handles.Parent = CoreGui
handles.MouseButton1Down:Connect(function()
dragStart = part.CFrame
end)
handles.MouseDrag:Connect(function(face, distance)
if not dragStart then
return
end
local step = snapOn and (math.round(distance / _AB.mult) * _AB.mult) or distance
part.CFrame = dragStart * CFrame.new(Vector3.fromNormalId(face) * step)
pcall(function()
lp.SimulationRadius = math.huge
end)
end)
status.Text = "Drag arrows to move. Confirm or Cancel"
end
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
panel.gui.Enabled = true
status.Text = "Click a block to select"
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
if not equipped then
return
end
equipped = false
doCancel()
panel.gui.Enabled = false
box.Adornee = nil
end)
)
table.insert(
connections,
mouse.Button1Down:Connect(function()
if not equipped then
return
end
local target = mouse.Target
if target and target ~= selection and isSelectable(target, mouse.Hit.Position) then
task.spawn(selectBlock, target)
end
end)
)
table.insert(
connections,
UserInputService.InputBegan:Connect(function(input, processed)
if processed or not equipped then
return
end
if input.KeyCode == Enum.KeyCode.G then
setSnap(not snapOn)
elseif input.KeyCode == Enum.KeyCode.R then
doCancel()
end
end)
)
bindCleanup(tool, connections, function()
cleanHandles()
box:Destroy()
panel.gui.Enabled = false
end)
return tool
end
end)
pcall(function()
local panel = createPanel("EditorToolGui", "Block Editor", 215)
local status = panel.status
local colorBox = panel:input("R,G,B (e.g. 255,0,0)")
local materialBox = panel:input("Material (e.g. Neon)")
local selection = nil
local function ready()
return selection and selection.Parent
end
panel:row({
{
"Color",
function()
if not ready() then
return
end
local color = normalizeColorText(colorBox.Text)
if color and paintFire(selection, Enum.NormalId.Top, getPos(), "color", color, "", "") then
status.Text = "Color applied"
end
end,
},
{
"Material",
function()
if not ready() then
return
end
if paintFire(selection, Enum.NormalId.Top, getPos(), "material", nil, materialBox.Text:lower(), "") then
status.Text = "Material applied"
end
end,
},
{
"All Sides",
function()
if not ready() then
return
end
local color = normalizeColorText(colorBox.Text)
if not color then
return
end
for _, face in ipairs(ALL_FACES) do
paintFire(selection, face, getPos(), "color", color, "", "")
end
status.Text = "All sides painted"
end,
},
})
panel:row({
{
"Anchor",
function()
if not ready() then
return
end
if paintFire(selection, Enum.NormalId.Top, getPos(), "material", nil, "anchor", "") then
status.Text = "Toggled anchor"
end
end,
},
{
"Toxify",
function()
if not ready() then
return
end
if paintFire(selection, Enum.NormalId.Top, getPos(), "material", Color3.new(0, 0, 0), "toxic", "") then
status.Text = "Toxified"
end
end,
},
{
"Delete",
function()
if not ready() then
return
end
deleteBlock(selection)
selection = nil
status.Text = "Deleted"
end,
},
})
local signBox = panel:input("Sign text")
panel:row({
{
"Sign",
function()
if not ready() or signBox.Text == "" then
return
end
if
paintFire(
selection,
Enum.NormalId.Front,
getPos(),
"both \u{1F91D}",
selection.Color,
"",
signBox.Text
)
then
status.Text = "Sign applied"
end
end,
},
{
"Clone",
function()
if not ready() then
return
end
local hrp = getHrp()
if not hrp then
return
end
local data = _AB.saveblock(selection)
if not data or not data.p then
return
end
local target = _AB.round(hrp.Position + hrp.CFrame.LookVector * 6)
local size = data.s and Vector3.new(table.unpack(data.s)) or nil
local pos = target
if size then
pos = Vector3.new(target.X - size.X / 2 + 0.5, target.Y - size.Y / 2 + 0.5, target.Z - size.Z / 2 + 0.5)
end
local color = data.c and Color3.fromRGB(table.unpack(data.c)) or _AB.defaultcolor
task.spawn(function()
pcall(_AB.buildblock, pos, data.m, color, nil, size, nil, data.o, data.sp, data.a, data.cc)
end)
status.Text = "Cloned in front of you"
end,
},
})
local infoLabel = panel:label("")
infoLabel.Size = UDim2.new(1, 0, 0, 34)
infoLabel.TextWrapped = true
infoLabel.TextXAlignment = Enum.TextXAlignment.Center
createEditor = function()
local connections = {}
local tool = newTool(
"Editor Tool",
"Click blocks to edit properties",
Color3.fromRGB(0, 85, 255),
Vector3.new(0.6, 0.6, 2.5),
Enum.Material.SmoothPlastic
)
local equipped = false
local box = makeSelectionBox(Color3.fromRGB(0, 85, 255), 0.07)
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
panel.gui.Enabled = true
status.Text = "Click a block to select"
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
if not equipped then
return
end
equipped = false
panel.gui.Enabled = false
box.Adornee = nil
selection = nil
end)
)
table.insert(
connections,
mouse.Button1Down:Connect(function()
if not equipped then
return
end
if not isSelectable(mouse.Target, mouse.Hit.Position) then
return
end
selection = mouse.Target
box.Adornee = selection
local color = selection.Color
colorBox.Text = math.floor(color.R * 255)
.. ","
.. math.floor(color.G * 255)
.. ","
.. math.floor(color.B * 255)
materialBox.Text = selection.Material.Name
status.Text = "Selected block"
infoLabel.Text = string.format(
"Pos %.0f,%.0f,%.0f | Size %.0f,%.0f,%.0f | %s",
selection.Position.X,
selection.Position.Y,
selection.Position.Z,
selection.Size.X,
selection.Size.Y,
selection.Size.Z,
selection.Anchored and "Anchored" or "Unanchored"
)
end)
)
bindCleanup(tool, connections, function()
box:Destroy()
panel.gui.Enabled = false
end)
return tool
end
end)
pcall(function()
local panel = createPanel("ReplicationToolGui", "Replication Tool", 215)
local status = panel.status
panel:label("Click a block to copy it")
panel:label("into ReplicatedStorage.Brick")
createReplication = function()
local connections = {}
local tool = newTool(
"Replication Tool",
"Click a block to replicate it to ReplicatedStorage.Brick",
Color3.fromRGB(255, 230, 0),
Vector3.new(0.8, 0.8, 2.5),
Enum.Material.SmoothPlastic,
Enum.PartType.Cylinder
)
local equipped = false
local processing = false
local box = makeSelectionBox(Color3.fromRGB(255, 230, 0), 0.07)
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
panel.gui.Enabled = true
status.Text = "Click a block to replicate"
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
equipped = false
panel.gui.Enabled = false
box.Adornee = nil
end)
)
table.insert(
connections,
tool.Activated:Connect(function()
if not equipped or processing then
return
end
if not (mouse.Target and isSelectable(mouse.Target, mouse.Hit.Position) and mouse.TargetSurface) then
return
end
local brick = ReplicatedStorage:FindFirstChild("Brick")
if not brick or (brick.HasTag and brick:HasTag("FAKE")) then
status.Text = "ReplicatedStorage.Brick is missing"
return
end
processing = true
box.Color3 = Color3.fromRGB(0, 200, 0)
box.SurfaceColor3 = Color3.fromRGB(0, 200, 0)
status.Text = "Replicating"
local source = mouse.Target
local ok = pcall(function()
local material = _AB.materials[source.Material] or "plastic"
if material == "neon" then
material = "toxic"
end
paintFire(brick, Enum.NormalId.Top, getPos(), "both \u{1F91D}", source.Color, material, "")
task.wait(0.25)
if source.Anchored ~= brick.Anchored then
paintFire(brick, Enum.NormalId.Top, getPos(), "material", Color3.new(), "anchor", "")
task.wait(0.25)
end
if source.CanCollide ~= brick.CanCollide then
paintFire(brick, Enum.NormalId.Top, getPos(), "material", Color3.new(), "collide", "")
task.wait(0.25)
end
local pending = { Back = true, Front = true, Left = true, Right = true, Top = true, Bottom = true }
for _, child in ipairs(source:GetChildren()) do
if child:IsA("SurfaceGui") then
local label = child:FindFirstChild("Label") or child:FindFirstChildWhichIsA("TextLabel")
if child.Face and label then
pending[child.Face.Name] = nil
paintFire(
brick,
child.Face,
getPos(),
"both \u{1F91D}",
label.TextColor3 or Color3.new(),
"spray",
label.Text or ""
)
task.wait(0.5)
end
end
end
for faceName in pairs(pending) do
paintFire(brick, Enum.NormalId[faceName], getPos(), "material", Color3.new(), "spray", "")
task.wait(0.35)
end
end)
processing = false
box.Color3 = Color3.fromRGB(255, 230, 0)
box.SurfaceColor3 = Color3.fromRGB(255, 230, 0)
status.Text = ok and "Block replicated" or "Replication failed"
end)
)
local elapsed = 0
table.insert(
connections,
RunService.Heartbeat:Connect(function(dt)
if processing then
return
end
elapsed = elapsed + dt
if elapsed < 0.05 then
return
end
elapsed = 0
if equipped and mouse.Target and isSelectable(mouse.Target, mouse.Hit.Position) then
box.Adornee = mouse.Target
else
box.Adornee = nil
end
end)
)
bindCleanup(tool, connections, function()
box:Destroy()
panel.gui.Enabled = false
end)
return tool
end
end)
pcall(function()
local panel = createPanel("ModerationToolGui", "Moderation Tool", 215)
local status = panel.status
local commandBox = panel:input("Command (default: reset)", "reset")
panel:label("Click any player to fire it")
createModeration = function()
local connections = {}
local tool = newTool(
"Moderation Tool",
"Click players to send a chat command targeting them",
Color3.fromRGB(220, 50, 60),
Vector3.new(0.8, 0.8, 2.5),
Enum.Material.SmoothPlastic,
Enum.PartType.Cylinder
)
local equipped = false
local highlightObject = Instance.new("Highlight")
highlightObject.FillColor = Color3.fromRGB(220, 50, 60)
highlightObject.OutlineColor = Color3.fromRGB(255, 255, 255)
highlightObject.FillTransparency = 0.6
highlightObject.Parent = CoreGui
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
panel.gui.Enabled = true
status.Text = "Click a player"
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
equipped = false
panel.gui.Enabled = false
highlightObject.Adornee = nil
end)
)
table.insert(
connections,
tool.Activated:Connect(function()
if not equipped or not (mouse.Target and mouse.Target.Parent) then
return
end
local target = resolvePlayer(mouse.Target)
if not target then
return
end
local command = (commandBox.Text or ""):match("^%s*(.-)%s*$") or ""
if command == "" then
command = "reset"
end
chat(";" .. command .. " " .. sanitizeName(target.Name))
status.Text = "Sent " .. command .. " to " .. target.Name
end)
)
local elapsed = 0
table.insert(
connections,
RunService.Heartbeat:Connect(function(dt)
if not equipped then
return
end
elapsed = elapsed + dt
if elapsed < 0.05 then
return
end
elapsed = 0
local target = mouse.Target and resolvePlayer(mouse.Target)
highlightObject.Adornee = target and target.Character or nil
end)
)
bindCleanup(tool, connections, function()
highlightObject:Destroy()
panel.gui.Enabled = false
end)
return tool
end
end)
local function createZoneTool(config)
local zone = {
blocks = {},
mode = config.modes[1],
selectMode = config.modes[1],
selecting = false,
}
for _, modeName in ipairs(config.modes) do
zone.blocks[modeName] = {}
end
local panel = createPanel(config.gui, config.title, 225)
local status = panel.status
local modeLabel = panel:label("Mode: " .. zone.mode)
local countLabel = panel:label("")
local input = config.inputPlaceholder and panel:input(config.inputPlaceholder) or nil
local function updateUI()
local total = 0
for _ in pairs(zone.blocks[zone.mode]) do
total = total + 1
end
modeLabel.Text = "Mode: " .. zone.mode
countLabel.Text = zone.mode .. " blocks: " .. total
end
local function dropBlock(modeName, block)
local data = zone.blocks[modeName][block]
if not data then
return
end
if data.OnTouched then
pcall(function()
data.OnTouched:Disconnect()
end)
end
if data.SelectionBox then
pcall(function()
data.SelectionBox:Destroy()
end)
end
zone.blocks[modeName][block] = nil
if config.onDrop then
config.onDrop(block)
end
end
local function setMode(modeName)
if zone.selecting then
return
end
zone.mode = modeName
updateUI()
status.Text = "Mode: " .. modeName
end
for index = 1, #config.modes, 2 do
local first = config.modes[index]
local second = config.modes[index + 1]
local specs = {
{
first,
function()
setMode(first)
end,
},
}
if second then
specs[2] = {
second,
function()
setMode(second)
end,
}
end
panel:row(specs)
end
panel:button("Select Blocks", function()
if zone.selecting then
return
end
zone.selecting = true
zone.selectMode = zone.mode
for _, data in pairs(zone.blocks[zone.selectMode]) do
if data.SelectionBox then
data.SelectionBox.LineThickness = 0.1
end
end
status.Text = "Click " .. zone.selectMode .. " blocks. Finish when done"
end)
local function finish()
if not zone.selecting then
status.Text = "Not in selection mode"
return
end
local modeName = zone.selectMode
local context = nil
if config.validate then
local ok, result = config.validate(modeName, input and input.Text or "")
if not ok then
status.Text = result
return
end
context = result
end
zone.selecting = false
local activeColor = config.colors[modeName] or Color3.fromRGB(255, 255, 255)
local total = 0
for block, data in pairs(zone.blocks[modeName]) do
if data.SelectionBox then
data.SelectionBox.LineThickness = -1
end
if not data.Active then
data.Active = true
if data.SelectionBox then
data.SelectionBox.Color3 = activeColor
data.SelectionBox.SurfaceColor3 = activeColor
end
local connect = true
if config.activate then
connect = config.activate(modeName, block, data, context)
end
if connect ~= false then
data.OnTouched = block.Touched:Connect(function(hit)
if not zone.blocks[modeName] or not zone.blocks[modeName][block] then
return
end
local touched = resolvePlayer(hit)
if not touched or not touched.Character then
return
end
if not touched.Character:FindFirstChildOfClass("Humanoid") then
return
end
task.spawn(config.onTouch, modeName, block, touched)
end)
end
end
total = total + 1
end
status.Text = modeName .. " active: " .. total .. " block(s)"
updateUI()
end
local function cancel()
if not zone.selecting then
return
end
zone.selecting = false
for block, data in pairs(zone.blocks[zone.selectMode]) do
if not data.Active then
dropBlock(zone.selectMode, block)
elseif data.SelectionBox then
data.SelectionBox.LineThickness = -1
end
end
status.Text = "Selection cancelled"
updateUI()
end
panel:row({ { "Finish", finish }, { "Cancel", cancel } })
panel:button("Remove Mode Blocks", function()
for block in pairs(zone.blocks[zone.mode]) do
dropBlock(zone.mode, block)
end
if zone.selecting and zone.selectMode == zone.mode then
zone.selecting = false
end
status.Text = zone.mode .. " blocks cleared"
updateUI()
end)
panel:button("Remove All Blocks", function()
for _, modeName in ipairs(config.modes) do
for block in pairs(zone.blocks[modeName]) do
dropBlock(modeName, block)
end
end
zone.selecting = false
if config.onClearAll then
config.onClearAll()
end
status.Text = "All blocks cleared"
updateUI()
end)
zone.create = function()
local connections = {}
local tool = newTool(
config.toolName,
config.tip,
config.handleColor,
Vector3.new(0.8, 0.8, 2.5),
config.handleMaterial or Enum.Material.SmoothPlastic
)
local equipped = false
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
panel.gui.Enabled = true
for _, modeBlocks in pairs(zone.blocks) do
for _, data in pairs(modeBlocks) do
if data.Active and data.SelectionBox then
data.SelectionBox.LineThickness = 0.05
end
end
end
updateUI()
status.Text = "Choose a mode and select blocks"
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
if not equipped then
return
end
equipped = false
panel.gui.Enabled = false
if zone.selecting then
cancel()
end
for _, modeBlocks in pairs(zone.blocks) do
for _, data in pairs(modeBlocks) do
if data.SelectionBox then
data.SelectionBox.LineThickness = -1
end
end
end
end)
)
table.insert(
connections,
mouse.Button1Down:Connect(function()
if not equipped or not zone.selecting then
return
end
local target = mouse.Target
local folder = getFolder()
if not target or not folder or not target:IsDescendantOf(folder) then
return
end
local modeName = zone.selectMode
if zone.blocks[modeName][target] then
dropBlock(modeName, target)
status.Text = "Block removed from " .. modeName
else
local box = Instance.new("SelectionBox")
box.Color3 = Color3.fromRGB(0, 170, 255)
box.LineThickness = 0.1
box.SurfaceColor3 = Color3.fromRGB(13, 105, 172)
box.SurfaceTransparency = 0.7
box.Adornee = target
box.Parent = CoreGui
zone.blocks[modeName][target] = { SelectionBox = box, Block = target, Active = false }
status.Text = "Added to " .. modeName .. ". Press Finish"
end
updateUI()
end)
)
bindCleanup(tool, connections, function()
panel.gui.Enabled = false
end)
return tool
end
return zone
end
pcall(function()
local tagged = {}
local commands = {
R6 = ";r6 %s",
Carpet = ";carpet %s",
Fly = ";fly %s",
Bkit = ";bkit %s",
Paint = ";paint %s",
}
local function isTagged(uid, block)
return tagged[uid] and tagged[uid][block] and tagged[uid][block] > tick()
end
local function setTag(uid, block, duration)
if not tagged[uid] then
tagged[uid] = {}
end
tagged[uid][block] = tick() + duration
end
local function equipEnlighten()
local arken = lp.Backpack:FindFirstChild("The Arkenstone")
if arken then
pcall(function()
arken.Parent = lp.Character
end)
end
end
local zone = createZoneTool({
gui = "GiverToolGui",
title = "Giver Tool",
toolName = "Giver Tool",
tip = "Select blocks to give R6, Carpet, Fly, Bkit or Paint on touch",
handleColor = Color3.fromRGB(0, 200, 100),
modes = { "R6", "Carpet", "Fly", "Bkit", "Paint" },
colors = {
R6 = Color3.fromRGB(255, 200, 0),
Carpet = Color3.fromRGB(139, 90, 43),
Fly = Color3.fromRGB(0, 180, 255),
Bkit = Color3.fromRGB(0, 210, 100),
Paint = Color3.fromRGB(230, 80, 200),
},
onTouch = function(modeName, block, player)
local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
if modeName == "R6" and humanoid.RigType == Enum.HumanoidRigType.R6 then
return
end
if modeName == "Carpet" and player.Character:FindFirstChild("RainbowMagicCarpet") then
return
end
if isTagged(player.UserId, block) then
return
end
setTag(player.UserId, block, 3)
local command = string.format(commands[modeName], sanitizeName(player.Name))
equipEnlighten()
task.wait(0.15)
chat(command)
end,
onClearAll = function()
tagged = {}
end,
})
createGiver = zone.create
end)
pcall(function()
local tags = {}
local disco = {}
local guessWords = {}
local zone
local chatConnection = nil
local function setTag(block, duration)
tags[block] = tick() + duration
end
local function isTagged(block)
return tags[block] and tags[block] > tick()
end
local function ensureChatHook()
if chatConnection then
return
end
local channels = TextChatService:FindFirstChild("TextChannels")
local channel = channels and channels:FindFirstChild("RBXGeneral")
if not channel then
return
end
chatConnection = channel.MessageReceived:Connect(function(message)
local text = string.lower(message and message.Text or "")
if text == "" then
return
end
for block, data in pairs(zone.blocks.Guess) do
if data.Active and block.Parent and not isTagged(block) then
local matched = false
for _, word in ipairs(guessWords[block] or {}) do
if word ~= "" and string.find(text, word, 1, true) then
matched = true
break
end
end
if matched then
setTag(block, 6)
local original = block.Color
paintFire(block, Enum.NormalId.Top, getPos(), "material", Color3.new(1, 0, 0), "glass", "")
task.wait(0.1)
paintFire(block, Enum.NormalId.Top, getPos(), "material", Color3.new(1, 0, 0), "collide", "")
task.delay(5, function()
paintFire(block, Enum.NormalId.Top, getPos(), "material", original, "plastic", "")
task.wait(0.1)
paintFire(block, Enum.NormalId.Top, getPos(), "material", original, "collide", "")
end)
end
end
end
end)
end
local actions = {
Spleef = function(block)
if not block.Parent or isTagged(block) or block.CanCollide ~= true then
return
end
setTag(block, 6)
local original = block.Color
paintFire(block, Enum.NormalId.Top, getPos(), "both \u{1F91D}", Color3.new(1, 0, 0), "collide", "")
task.delay(5, function()
paintFire(block, Enum.NormalId.Top, getPos(), "both \u{1F91D}", original, "collide", "")
end)
end,
Delete = function(block)
if not block.Parent or isTagged(block) or block.CanCollide ~= true then
return
end
setTag(block, 2)
deleteBlock(block)
end,
Toxify = function(block)
if not block.Parent or isTagged(block) or block.CanCollide ~= true then
return
end
setTag(block, 3)
paintFire(block, Enum.NormalId.Top, getPos(), "material", Color3.new(1, 0, 0), "toxic", "")
end,
Disco = function(block)
if not block.Parent or isTagged(block) then
return
end
setTag(block, 0.2)
disco[block] = (disco[block] or 0) + 1
local hue = ((disco[block] * 25) % 255) / 255
paintFire(block, Enum.NormalId.Top, getPos(), "both \u{1F91D}", Color3.fromHSV(hue, 1, 1), "neon", "")
end,
}
zone = createZoneTool({
gui = "TrapEditorGui",
title = "Trap Editor",
toolName = "Trap Editor Tool",
tip = "Select blocks, then players touching them trigger the chosen action",
handleColor = Color3.fromRGB(255, 100, 200),
handleMaterial = Enum.Material.Neon,
modes = { "Spleef", "Delete", "Toxify", "Disco", "Guess" },
inputPlaceholder = "Guess words (split with |, e.g. apple|red)",
colors = {
Spleef = Color3.fromRGB(255, 90, 90),
Delete = Color3.fromRGB(180, 0, 0),
Toxify = Color3.fromRGB(80, 255, 60),
Disco = Color3.fromRGB(255, 0, 255),
Guess = Color3.fromRGB(255, 200, 0),
},
validate = function(modeName, text)
if modeName ~= "Guess" then
return true, nil
end
local words = {}
for _, part in ipairs(string.split(text or "", "|")) do
local trimmed = string.lower(part:match("^%s*(.-)%s*$"))
if trimmed ~= "" then
table.insert(words, trimmed)
end
end
if #words == 0 then
return false, "No Guess words set. Type them above"
end
ensureChatHook()
return true, words
end,
activate = function(modeName, block, _, context)
if modeName == "Guess" then
guessWords[block] = context
return false
end
return true
end,
onTouch = function(modeName, block, player)
if player == lp then
return
end
local action = actions[modeName]
if action then
action(block)
end
end,
onDrop = function(block)
disco[block] = nil
guessWords[block] = nil
end,
onClearAll = function()
tags = {}
disco = {}
guessWords = {}
end,
})
createTrap = zone.create
end)
pcall(function()
local DAGGER = "DaggerOfShatteredDimensions"
local GEAR_ID = "71037101"
local snapSteps = { 90, 45, 15, 5, 0 }
local snapIndex = 3
local ABORT = "RoToolAbort"
local panel = createPanel("RoToolGui", "RoTool", 230)
local status = panel.status
panel:label("Tap a brick, spin the rings, Confirm")
local rotationLabel = panel:label("Rotation: 0, 0, 0")
local selection = nil
local originalCFrame = nil
local preview = nil
local gizmo = nil
local arcs = nil
local busy = false
local abortRequested = false
local active = 0
local lastHandleTime = 0
local lock = nil
local box = makeSelectionBox(Color3.fromRGB(255, 140, 60), 0.06)
local previewBox = makeSelectionBox(Color3.fromRGB(90, 255, 140), 0.05)
local function snapLabel()
local value = snapSteps[snapIndex]
return value > 0 and ("Snap: " .. value .. " deg") or "Snap: free"
end
local function updateReadout()
if preview and originalCFrame then
local rx, ry, rz = originalCFrame:ToObjectSpace(preview.CFrame):ToOrientation()
rotationLabel.Text = string.format(
"Rotation: %d, %d, %d",
math.round(math.deg(rx)),
math.round(math.deg(ry)),
math.round(math.deg(rz))
)
else
rotationLabel.Text = "Rotation: 0, 0, 0"
end
end
local function clearPreview()
if arcs then
arcs:Destroy()
arcs = nil
end
if gizmo then
gizmo:Destroy()
gizmo = nil
end
if preview then
preview:Destroy()
preview = nil
end
previewBox.Adornee = nil
updateReadout()
end
local function buildPreview(part)
clearPreview()
originalCFrame = part.CFrame
preview = Instance.new("Part")
preview.Name = "RoToolPreview"
preview.Anchored = true
preview.CanCollide = false
preview.CanQuery = false
preview.CanTouch = false
preview.CastShadow = false
preview.Size = part.Size
preview.Color = part.Color
preview.Material = part.Material
preview.Transparency = 0.45
preview.CFrame = originalCFrame
preview.Parent = workspace
previewBox.Adornee = preview
local side = math.max(part.Size.X, part.Size.Y, part.Size.Z)
local gizmoSize = math.clamp(side * 2.4, 4, 12)
gizmo = Instance.new("Part")
gizmo.Name = "RoToolGizmo"
gizmo.Anchored = true
gizmo.CanCollide = false
gizmo.CanQuery = false
gizmo.CanTouch = false
gizmo.CastShadow = false
gizmo.Transparency = 1
gizmo.Size = Vector3.new(gizmoSize, gizmoSize, gizmoSize)
gizmo.CFrame = originalCFrame
gizmo.Parent = workspace
arcs = Instance.new("ArcHandles")
arcs.Adornee = gizmo
arcs.Color3 = Color3.fromRGB(255, 140, 60)
arcs.Parent = CoreGui
local startCFrame = gizmo.CFrame
arcs.MouseButton1Down:Connect(function()
startCFrame = gizmo.CFrame
lastHandleTime = tick()
end)
arcs.MouseDrag:Connect(function(axis, relativeAngle)
if not gizmo or not preview then
return
end
lastHandleTime = tick()
local angle = relativeAngle
local snap = snapSteps[snapIndex]
if snap > 0 then
local step = math.rad(snap)
angle = math.round(angle / step) * step
end
local turned = startCFrame * CFrame.fromAxisAngle(Vector3.FromAxis(axis), angle)
gizmo.CFrame = turned
preview.CFrame = turned
updateReadout()
end)
updateReadout()
end
local function quarterTurn(axisName)
if busy or not (gizmo and preview) then
return
end
local turned = gizmo.CFrame * CFrame.fromAxisAngle(Vector3.FromAxis(Enum.Axis[axisName]), math.rad(90))
gizmo.CFrame = turned
preview.CFrame = turned
updateReadout()
end
local function findOwnedTool(name)
local char = lp.Character
local backpack = lp:FindFirstChild("Backpack")
return (char and char:FindFirstChild(name)) or (backpack and backpack:FindFirstChild(name))
end
local function findDagger()
return findOwnedTool(DAGGER)
end
local function waitFor(check, seconds)
local limit = tick() + seconds
while tick() < limit do
local result = check()
if result then
return result
end
task.wait(0.15)
end
return check()
end
local function holdTool(tool)
local char = lp.Character
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not (char and humanoid and tool) then
return false
end
if tool.Parent ~= char then
pcall(function()
humanoid:EquipTool(tool)
end)
if tool.Parent ~= char then
tool.Parent = char
end
end
return tool.Parent == char
end
local function holdEnlighten()
local char = lp.Character
if char and char:FindFirstChild("The Arkenstone") then
return true
end
local arken = findOwnedTool("The Arkenstone")
if arken then
return holdTool(arken)
end
return false
end
local function sleep(seconds)
local limit = tick() + seconds
repeat
if abortRequested then
error(ABORT)
end
local char = lp.Character
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <= 0 then
error(ABORT)
end
task.wait(0.05)
until tick() >= limit
end
local function countdown(seconds, label)
for remaining = seconds, 1, -1 do
status.Text = label .. " (" .. remaining .. "s)"
sleep(1)
end
end
local function releaseLock()
if not lock then
return
end
local state = lock
lock = nil
for _, connection in ipairs(state.connections) do
connection:Disconnect()
end
if state.part and state.part.Parent then
pcall(function()
state.part.AssemblyLinearVelocity = Vector3.zero
state.part.AssemblyAngularVelocity = Vector3.zero
state.part.CanCollide = state.canCollide
end)
end
end
local function startLock(part, target)
releaseLock()
local state = {
part = part,
target = target,
canCollide = part.CanCollide,
connections = {},
}
lock = state
local function hold()
if state ~= lock or not part.Parent or part.Anchored then
return
end
pcall(function()
part.CanCollide = false
part.CFrame = state.target
part.AssemblyLinearVelocity = Vector3.zero
part.AssemblyAngularVelocity = Vector3.zero
end)
end
table.insert(state.connections, RunService.Stepped:Connect(hold))
table.insert(state.connections, RunService.Heartbeat:Connect(hold))
return state
end
local function anchorOnce(part, wanted)
for _ = 1, 2 do
if not part.Parent then
return false
end
if part.Anchored == wanted then
return true
end
paintFire(part, Enum.NormalId.Top, getPos(), "material", nil, "anchor", "")
local limit = tick() + 1.2
while tick() < limit do
task.wait(0.1)
if part.Parent and part.Anchored == wanted then
return true
end
end
end
return part.Parent ~= nil and part.Anchored == wanted
end
local function placedCorrectly(part, target)
local _, angle = (part.CFrame.Rotation:Inverse() * target.Rotation):ToAxisAngle()
return math.abs(angle) < 0.05 and (part.Position - target.Position).Magnitude < 0.6
end
local function runSequence(part, target)
status.Text = "1/7 Checking the gear"
if not findOwnedTool("Paint") then
return false, "You need the Paint tool"
end
local dagger = findDagger()
if not dagger then
if not holdEnlighten() then
return false, "You need The Arkenstone to send commands"
end
sleep(0.4)
status.Text = "1/7 Getting the gear"
chat(";gear me " .. GEAR_ID)
dagger = waitFor(findDagger, 10)
if not dagger then
return false, "The gear did not arrive"
end
end
if not part.Parent then
return false, "The brick no longer exists"
end
pcall(function()
lp.SimulationRadius = math.huge
end)
if sethiddenproperty then
pcall(sethiddenproperty, lp, "SimulationRadius", math.huge)
end
startLock(part, target)
status.Text = "2/7 Anchor (unanchoring the brick)"
if not anchorOnce(part, false) then
return false, "Could not unanchor the brick"
end
status.Text = "3/7 Using the gear"
if not holdTool(dagger) then
return false, "Could not equip the dagger"
end
local remote = dagger:WaitForChild("Remote", 4)
if not remote then
return false, "The dagger has no Remote"
end
sleep(1)
remote:FireServer(Enum.KeyCode.Q)
countdown(7, "4/7 Holding the brick")
status.Text = "5/7 Collide, collide"
paintFire(part, Enum.NormalId.Top, getPos(), "material", Color3.new(), "collide", "")
sleep(0.2)
paintFire(part, Enum.NormalId.Top, getPos(), "material", Color3.new(), "collide", "")
countdown(3, "6/7 Final hold")
sleep(0.5)
for attempt = 1, 3 do
status.Text = attempt == 1 and "7/7 Anchor" or ("7/7 Anchor, retry " .. attempt .. "/3")
local anchored = anchorOnce(part, true)
sleep(0.4)
if anchored and placedCorrectly(part, target) then
return true, "Done. The brick has the preview rotation"
end
if attempt < 3 then
status.Text = "Rotation not confirmed, trying again"
if not anchorOnce(part, false) then
break
end
sleep(1.2)
end
end
if part.Anchored then
return true, "Done, but the rotation was not confirmed"
end
return false, "Finished, but the brick is not anchored"
end
local function restoreBrick(part, home)
if not part.Parent then
return
end
if part.Anchored then
return
end
if lock then
lock.target = home
else
startLock(part, home)
end
task.wait(0.3)
anchorOnce(part, true)
task.wait(0.3)
end
local function hideIfIdle()
if active == 0 and not busy then
panel.gui.Enabled = false
box.Adornee = nil
clearPreview()
end
end
panel:row({
{
"X 90",
function()
quarterTurn("X")
end,
},
{
"Y 90",
function()
quarterTurn("Y")
end,
},
{
"Z 90",
function()
quarterTurn("Z")
end,
},
})
local snapButton
snapButton = panel:button(snapLabel(), function()
snapIndex = snapIndex % #snapSteps + 1
snapButton.Text = snapLabel()
end)
panel:row({
{
"Reset",
function()
if busy or not (preview and gizmo and originalCFrame) then
return
end
gizmo.CFrame = originalCFrame
preview.CFrame = originalCFrame
updateReadout()
status.Text = "Rotation reset"
end,
},
{
"Cancel",
function()
if busy then
abortRequested = true
status.Text = "Stopping, the brick will be restored"
return
end
selection = nil
box.Adornee = nil
clearPreview()
status.Text = "Selection cleared"
end,
},
})
panel:button("Confirm", function()
if busy then
return
end
if not (selection and selection.Parent and preview) then
status.Text = "Tap a brick first"
return
end
busy = true
abortRequested = false
local part = selection
local target = preview.CFrame
local home = originalCFrame
if arcs then
arcs.Adornee = nil
end
task.spawn(function()
local ok, result, message = pcall(runSequence, part, target)
if ok then
if result == false then
local touched = lock ~= nil
pcall(restoreBrick, part, home)
status.Text = touched and (message .. ". Brick restored") or message
else
status.Text = message
end
else
pcall(restoreBrick, part, home)
if tostring(result):find(ABORT, 1, true) then
status.Text = "Stopped. The brick was restored"
else
status.Text = "Something failed. The brick was restored"
end
end
releaseLock()
busy = false
abortRequested = false
selection = nil
box.Adornee = nil
clearPreview()
task.delay(4, hideIfIdle)
end)
end)
createRoTool = function()
local connections = {}
local tool = newTool(
"RoTool",
"Tap a brick, spin the preview with the rings and rotate the block, too easy, u need enlighten",
Color3.fromRGB(255, 140, 60)
)
local equipped = false
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
active = active + 1
panel.gui.Enabled = true
if selection and selection.Parent and not busy then
box.Adornee = selection
buildPreview(selection)
end
if not busy then
status.Text = "Tap a brick, spin the rings, Confirm"
end
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
if not equipped then
return
end
equipped = false
active = math.max(0, active - 1)
hideIfIdle()
end)
)
table.insert(
connections,
mouse.Button1Down:Connect(function()
if not equipped or busy then
return
end
local target = mouse.Target
local hit = mouse.Hit.Position
task.delay(0.05, function()
if busy or tick() - lastHandleTime < 0.3 then
return
end
if target and target.Parent and isSelectable(target, hit) then
selection = target
box.Adornee = target
buildPreview(target)
status.Text = "Brick selected. Spin the rings, then Confirm"
end
end)
end)
)
bindCleanup(tool, connections, function()
if equipped then
active = math.max(0, active - 1)
end
hideIfIdle()
end)
return tool
end
end)
pcall(function()
local ABORT = "RoToolCframeAbort"
local snapSteps = { 90, 45, 15, 5, 0 }
local snapIndex = 3
local panel = createPanel("RoToolCframeGui", "RoTool Cframe", 230)
local status = panel.status
panel:label("Tap an unanchored brick, spin the rings")
local rotationLabel = panel:label("Rotation: 0, 0, 0")
local ownLabel = panel:label("Ownership: off")
local selection = nil
local originalCFrame = nil
local preview = nil
local gizmo = nil
local arcs = nil
local busy = false
local abortRequested = false
local active = 0
local lastHandleTime = 0
local stayClose = true
local near = nil
local holds = {}
local box = makeSelectionBox(Color3.fromRGB(170, 110, 255), 0.06)
local previewBox = makeSelectionBox(Color3.fromRGB(90, 255, 140), 0.05)
local function snapLabel()
local value = snapSteps[snapIndex]
return value > 0 and ("Snap: " .. value .. " deg") or "Snap: free"
end
local function updateReadout()
if preview and originalCFrame then
local rx, ry, rz = originalCFrame:ToObjectSpace(preview.CFrame):ToOrientation()
rotationLabel.Text = string.format(
"Rotation: %d, %d, %d",
math.round(math.deg(rx)),
math.round(math.deg(ry)),
math.round(math.deg(rz))
)
else
rotationLabel.Text = "Rotation: 0, 0, 0"
end
end
local function clearPreview()
if arcs then
arcs:Destroy()
arcs = nil
end
if gizmo then
gizmo:Destroy()
gizmo = nil
end
if preview then
preview:Destroy()
preview = nil
end
previewBox.Adornee = nil
updateReadout()
end
local function buildPreview(part)
clearPreview()
originalCFrame = part.CFrame
preview = Instance.new("Part")
preview.Name = "RoToolCframePreview"
preview.Anchored = true
preview.CanCollide = false
preview.CanQuery = false
preview.CanTouch = false
preview.CastShadow = false
preview.Size = part.Size
preview.Color = part.Color
preview.Material = part.Material
preview.Transparency = 0.45
preview.CFrame = originalCFrame
preview.Parent = workspace
previewBox.Adornee = preview
local side = math.max(part.Size.X, part.Size.Y, part.Size.Z)
local gizmoSize = math.clamp(side * 2.4, 4, 12)
gizmo = Instance.new("Part")
gizmo.Name = "RoToolCframeGizmo"
gizmo.Anchored = true
gizmo.CanCollide = false
gizmo.CanQuery = false
gizmo.CanTouch = false
gizmo.CastShadow = false
gizmo.Transparency = 1
gizmo.Size = Vector3.new(gizmoSize, gizmoSize, gizmoSize)
gizmo.CFrame = originalCFrame
gizmo.Parent = workspace
arcs = Instance.new("ArcHandles")
arcs.Adornee = gizmo
arcs.Color3 = Color3.fromRGB(170, 110, 255)
arcs.Parent = CoreGui
local startCFrame = gizmo.CFrame
arcs.MouseButton1Down:Connect(function()
startCFrame = gizmo.CFrame
lastHandleTime = tick()
end)
arcs.MouseDrag:Connect(function(axis, relativeAngle)
if not gizmo or not preview then
return
end
lastHandleTime = tick()
local angle = relativeAngle
local snap = snapSteps[snapIndex]
if snap > 0 then
local step = math.rad(snap)
angle = math.round(angle / step) * step
end
local turned = startCFrame * CFrame.fromAxisAngle(Vector3.FromAxis(axis), angle)
gizmo.CFrame = turned
preview.CFrame = turned
updateReadout()
end)
updateReadout()
end
local function quarterTurn(axisName)
if busy or not (gizmo and preview) then
return
end
local turned = gizmo.CFrame * CFrame.fromAxisAngle(Vector3.FromAxis(Enum.Axis[axisName]), math.rad(90))
gizmo.CFrame = turned
preview.CFrame = turned
updateReadout()
end
local function sleep(seconds)
local limit = tick() + seconds
repeat
if abortRequested then
error(ABORT)
end
local char = lp.Character
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <= 0 then
error(ABORT)
end
task.wait(0.05)
until tick() >= limit
end
local function pingSeconds()
local ok, value = pcall(function()
return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if ok and type(value) == "number" and value > 0 then
return value / 1000
end
local okPing, oneWay = pcall(function()
return lp:GetNetworkPing()
end)
if okPing and type(oneWay) == "number" then
return oneWay * 2
end
return 0.15
end
local function lag()
return math.clamp(pingSeconds() * 1.5 + 0.12, 0.2, 2)
end
local function boostSimulation()
for _, property in ipairs({ "SimulationRadius", "MaximumSimulationRadius" }) do
pcall(function()
lp[property] = math.huge
end)
if sethiddenproperty then
pcall(sethiddenproperty, lp, property, math.huge)
end
end
end
local function ownsPart(part)
if isnetworkowner then
local ok, result = pcall(isnetworkowner, part)
if ok then
return result == true
end
end
return nil
end
local function claimOwnership(part, seconds)
local limit = tick() + seconds
while tick() < limit do
boostSimulation()
local owned = ownsPart(part)
if owned == true then
return true
end
if owned == nil then
sleep(math.min(seconds, 1.5))
return nil
end
sleep(0.1)
end
return ownsPart(part)
end
local function stopNear(returnHome)
if not near then
return
end
local state = near
near = nil
for _, connection in ipairs(state.connections) do
connection:Disconnect()
end
if returnHome and state.home then
local char = lp.Character
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
local root = getHrp()
if root and char == state.character and humanoid and humanoid.Health > 0 then
pcall(function()
root.CFrame = state.home
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end)
end
end
end
local function startNear(position)
stopNear(false)
local root = getHrp()
if not root then
return
end
local state = {
home = root.CFrame,
character = lp.Character,
position = position,
connections = {},
}
near = state
local function pin()
if state ~= near then
return
end
local current = getHrp()
if not current then
return
end
pcall(function()
current.CFrame = CFrame.new(state.position) * current.CFrame.Rotation
current.AssemblyLinearVelocity = Vector3.zero
current.AssemblyAngularVelocity = Vector3.zero
end)
end
pin()
table.insert(state.connections, RunService.Stepped:Connect(pin))
table.insert(state.connections, RunService.Heartbeat:Connect(pin))
end
local keeper = nil
local function stopKeeper()
if keeper then
keeper.connection:Disconnect()
keeper = nil
end
ownLabel.Text = "Ownership: off"
end
local function startKeeper(part)
stopKeeper()
if stayClose and not near then
local side = math.max(part.Size.X, part.Size.Y, part.Size.Z)
startNear(part.Position + Vector3.new(0, side / 2 + 3.2, 0))
end
local state = { part = part, elapsed = 0, gained = 0, lost = 0, last = nil, nudges = 0 }
keeper = state
state.connection = RunService.Heartbeat:Connect(function(dt)
if keeper ~= state then
return
end
if not part.Parent then
stopKeeper()
ownLabel.Text = "Ownership: brick is gone"
return
end
state.elapsed = state.elapsed + dt
if state.elapsed < 0.2 then
return
end
state.elapsed = 0
boostSimulation()
local owned = ownsPart(part)
if owned ~= state.last then
if owned == true then
state.gained = state.gained + 1
elseif owned == false then
state.lost = state.lost + 1
end
state.last = owned
end
if owned == false and not part.Anchored then
state.nudges = state.nudges + 1
pcall(function()
part.AssemblyLinearVelocity = Vector3.new(0, 0.05, 0)
part.AssemblyAngularVelocity = Vector3.zero
end)
end
local stats = string.format("(gained %d, lost %d)", state.gained, state.lost)
if owned == true then
ownLabel.Text = "Ownership: YES " .. stats
elseif owned == false then
ownLabel.Text = string.format("Ownership: NO, reclaiming (%d) %s", state.nudges, stats)
else
ownLabel.Text = "Ownership: cannot verify (no isnetworkowner)"
end
end)
end
local function releaseHold(part)
local state = holds[part]
if not state then
return
end
holds[part] = nil
if state.connection then
state.connection:Disconnect()
end
for _, object in ipairs(state.objects) do
pcall(function()
object:Destroy()
end)
end
if part.Parent then
pcall(function()
part.CanCollide = state.canCollide
end)
end
end
local function releaseAll()
stopKeeper()
local parts = {}
for part in pairs(holds) do
parts[#parts + 1] = part
end
for _, part in ipairs(parts) do
releaseHold(part)
end
stopNear(true)
end
local function applyAlign(part, target)
releaseHold(part)
local attachment = Instance.new("Attachment")
attachment.Name = "RoToolCframeAttachment"
attachment.Parent = part
local holdPosition = part.Position
local position = Instance.new("AlignPosition")
position.Name = "RoToolCframePosition"
position.Mode = Enum.PositionAlignmentMode.OneAttachment
position.Attachment0 = attachment
position.Position = holdPosition
position.MaxForce = math.huge
position.MaxVelocity = math.huge
position.Responsiveness = 200
position.Parent = part
local orientation = Instance.new("AlignOrientation")
orientation.Name = "RoToolCframeOrientation"
orientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
orientation.Attachment0 = attachment
orientation.CFrame = target.Rotation
orientation.MaxTorque = math.huge
orientation.MaxAngularVelocity = math.huge
orientation.Responsiveness = 200
orientation.Parent = part
local state = {
objects = { attachment, position, orientation },
canCollide = part.CanCollide,
}
state.connection = RunService.Heartbeat:Connect(function()
if not part.Parent then
releaseHold(part)
return
end
pcall(function()
position.Position = holdPosition
end)
end)
holds[part] = state
end
local function rotationError(part, target)
local _, angle = (part.CFrame.Rotation:Inverse() * target.Rotation):ToAxisAngle()
return math.abs(angle)
end
local function runConfirm(part, target)
if not part.Parent then
return false, "The brick no longer exists"
end
if part.Anchored then
return false, "The brick is anchored. Only unanchored bricks can be rotated"
end
status.Text = string.format("1/4 Ping %d ms, timing the steps", math.floor(pingSeconds() * 1000 + 0.5))
boostSimulation()
if stayClose then
local side = math.max(part.Size.X, part.Size.Y, part.Size.Z)
startNear(part.Position + Vector3.new(0, side / 2 + 3.2, 0))
sleep(lag())
end
status.Text = "2/4 Taking network ownership"
local owned = claimOwnership(part, 6)
if owned == false then
return false, "Could not get network ownership of the brick"
end
sleep(lag())
status.Text = "3/4 Rotating with AlignOrientation"
applyAlign(part, target)
local limit = tick() + 4 + lag() * 2
while tick() < limit and rotationError(part, target) > 0.03 do
sleep(0.05)
end
sleep(lag() * 2)
status.Text = "4/4 Checking the result"
if part.Parent and rotationError(part, target) < 0.05 then
return true, "Done. The brick is rotated and held. Press Release to let it go"
end
releaseHold(part)
return false, "The rotation was not confirmed. Check the ownership of the brick"
end
local function hideIfIdle()
if active > 0 or busy then
return
end
panel.gui.Enabled = false
box.Adornee = nil
clearPreview()
if not keeper then
stopNear(true)
end
end
panel:row({
{
"X 90",
function()
quarterTurn("X")
end,
},
{
"Y 90",
function()
quarterTurn("Y")
end,
},
{
"Z 90",
function()
quarterTurn("Z")
end,
},
})
local snapButton
snapButton = panel:button(snapLabel(), function()
snapIndex = snapIndex % #snapSteps + 1
snapButton.Text = snapLabel()
end)
local closeButton
closeButton = panel:button("Stay close: ON", function()
stayClose = not stayClose
closeButton.Text = stayClose and "Stay close: ON" or "Stay close: OFF"
setButtonState(closeButton, stayClose)
end)
setButtonState(closeButton, true)
panel:row({
{
"Reset",
function()
if busy or not (preview and gizmo and originalCFrame) then
return
end
gizmo.CFrame = originalCFrame
preview.CFrame = originalCFrame
updateReadout()
status.Text = "Rotation reset"
end,
},
{
"Cancel",
function()
if busy then
abortRequested = true
status.Text = "Stopping"
return
end
selection = nil
box.Adornee = nil
clearPreview()
stopKeeper()
status.Text = "Selection cleared"
end,
},
})
panel:button("Confirm", function()
if busy then
return
end
if not (selection and selection.Parent and preview) then
status.Text = "Tap an unanchored brick first"
return
end
busy = true
abortRequested = false
local part = selection
local target = preview.CFrame
if arcs then
arcs.Adornee = nil
end
task.spawn(function()
local ok, result, message = pcall(runConfirm, part, target)
if ok then
status.Text = message
if result == false then
releaseHold(part)
stopNear(true)
end
else
releaseHold(part)
stopNear(true)
if tostring(result):find(ABORT, 1, true) then
status.Text = "Stopped"
else
status.Text = "Something failed"
end
end
busy = false
abortRequested = false
selection = nil
box.Adornee = nil
clearPreview()
task.delay(4, hideIfIdle)
end)
end)
panel:button("Release", function()
if busy then
status.Text = "Wait for the rotation to end"
return
end
releaseAll()
status.Text = "Released. Bricks are free again"
task.delay(2, hideIfIdle)
end)
createRoToolCframe = function()
local connections = {}
local tool = newTool(
"RoTool Cframe",
"Tap an unanchored brick, spin the preview with the rings and rotate it with AlignOrientation",
Color3.fromRGB(170, 110, 255)
)
local equipped = false
table.insert(
connections,
tool.Equipped:Connect(function()
equipped = true
active = active + 1
panel.gui.Enabled = true
if selection and selection.Parent and not busy then
box.Adornee = selection
buildPreview(selection)
end
if not busy then
status.Text = "Tap an unanchored brick, spin the rings"
end
end)
)
table.insert(
connections,
tool.Unequipped:Connect(function()
if not equipped then
return
end
equipped = false
active = math.max(0, active - 1)
hideIfIdle()
end)
)
table.insert(
connections,
mouse.Button1Down:Connect(function()
if not equipped or busy then
return
end
local target = mouse.Target
local hit = mouse.Hit.Position
task.delay(0.05, function()
if busy or tick() - lastHandleTime < 0.3 then
return
end
if target and target.Parent and isSelectable(target, hit) then
if target.Anchored then
status.Text = "That brick is anchored. Pick an unanchored one"
return
end
selection = target
box.Adornee = target
buildPreview(target)
startKeeper(target)
status.Text = "Brick selected. Spin the rings, then Confirm"
end
end)
end)
)
bindCleanup(tool, connections, function()
if equipped then
active = math.max(0, active - 1)
end
hideIfIdle()
end)
return tool
end
end)
local function addToolButton(name, info, creator)
Extras:AddButton({
Name = name,
Info = info,
Callback = function()
giveTool(creator())
end,
})
end
addToolButton("Clone tool (Ctool)", "Tap blocks to select them, move the handles and clone them", function()
return createClone()
end)
addToolButton("Move tool", "Click a block and drag the arrows to move it server side", function()
return createMove()
end)
addToolButton("Editor tool", "Click a block to edit its color, material, anchor, sign and more", function()
return createEditor()
end)
addToolButton("Replication tool", "Click a block to copy its look into ReplicatedStorage.Brick", function()
return createReplication()
end)
addToolButton("Moderation tool", "Click a player to send a chat command targeting them", function()
return createModeration()
end)
addToolButton("Giver tool", "Select blocks that give R6, Carpet, Fly, Bkit or Paint on touch", function()
return createGiver()
end)
addToolButton("Trap editor tool", "Spleef, Delete, Toxify, Disco and Guess traps on blocks", function()
return createTrap()
end)
addToolButton("RoTool", "Rotate ur blocks using this tool and enlighten!", function()
return createRoTool()
end)
addToolButton("RoTool [Cframe]", "Rotate blocks without bkit or enlighten", function()
return createRoToolCframe()
end)
end)
end)
__x(function()
pcall(function()
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local lp = Players.LocalPlayer
local RELAY_URL = "https://legacy-relay.system-7372772.workers.dev"
local RELAY_KEY = "THELEGACY18W7272771_7"
local BEAT_SECONDS = 20
local BB_NAME = "LegacyUserBB"
local showUsers = true
local shareMe = true
local active = {}
local poke = false
local started = false
local requestFunction = (syn and syn.request) or (http and http.request) or http_request or request
local Users67 = NS:AddGroup({
Name = "Users🌐",
Info = "Users🌐",
Side = "Right",
})
local function accentFor(role)
if role == "OWNER" then
return Color3.fromRGB(232, 190, 92)
end
return Color3.fromRGB(200, 128, 92)
end
local function titleFor(role)
if role == "USER" then
return "Legacy Service User"
end
return "Legacy Service " .. string.upper(string.sub(role, 1, 1)) .. string.lower(string.sub(role, 2))
end
local function removeCard(player)
local char = player.Character
local head = char and char:FindFirstChild("Head")
local card = head and head:FindFirstChild(BB_NAME)
if card then
card:Destroy()
end
end
local function makeCard(player, key, title, accent)
local char = player.Character
local head = char and char:FindFirstChild("Head")
if not head then
return
end
local existing = head:FindFirstChild(BB_NAME)
if existing then
if existing:GetAttribute("Role") == key then
return
end
existing:Destroy()
end
local subtitle = "@" .. player.Name .. "  |  " .. player.AccountAge .. "d"
local gui = Library._card(head, BB_NAME, title, subtitle, accent, 3.2)
gui:SetAttribute("Role", key)
end
local function syncPlayer(player)
local isSelf = player == lp
local char = player.Character
local head = char and char:FindFirstChild("Head")
local allowed = isSelf and shareMe or (not isSelf and showUsers)
local fixedTitle, fixedAccent = Library._fixedRole(player)
local role = active[player.UserId]
if allowed and head and (fixedTitle or role) then
if fixedTitle then
makeCard(player, fixedTitle, fixedTitle, fixedAccent)
else
makeCard(player, role, titleFor(role), accentFor(role))
end
else
removeCard(player)
end
end
local function syncAll()
for _, player in ipairs(Players:GetPlayers()) do
pcall(syncPlayer, player)
end
end
local function beat()
if not requestFunction or RELAY_URL == "" then
return
end
if not showUsers and not shareMe then
return
end
local url = string.gsub(RELAY_URL, "/+$", "") .. "/hb"
local payload = HttpService:JSONEncode({
userId = lp.UserId,
jobId = game.JobId,
key = RELAY_KEY,
share = shareMe,
})
local response = requestFunction({
Url = url,
Method = "POST",
Headers = { ["Content-Type"] = "application/json" },
Body = payload,
})
if not response or response.StatusCode ~= 200 then
return
end
local ok, data = pcall(function()
return HttpService:JSONDecode(response.Body)
end)
if not ok or type(data) ~= "table" or type(data.users) ~= "table" then
return
end
local fresh = {}
for _, entry in ipairs(data.users) do
local id = tonumber(entry.id)
if id then
fresh[id] = tostring(entry.role or "USER"):upper()
end
end
active = fresh
syncAll()
end
local function hookPlayer(player)
player.CharacterAdded:Connect(function()
task.wait(1.5)
pcall(syncPlayer, player)
end)
if player.Character then
task.defer(function()
pcall(syncPlayer, player)
end)
end
end
for _, player in ipairs(Players:GetPlayers()) do
hookPlayer(player)
end
Players.PlayerAdded:Connect(function(player)
hookPlayer(player)
task.wait(1)
poke = true
end)
Players.PlayerRemoving:Connect(function(player)
active[player.UserId] = nil
end)
lp.CharacterAdded:Connect(function()
task.wait(1)
poke = true
end)
local function startLoop()
if started then
return
end
started = true
task.spawn(function()
while true do
pcall(beat)
local waited = 0
while waited < BEAT_SECONDS and not poke do
task.wait(0.5)
waited = waited + 0.5
end
poke = false
end
end)
end
local function refreshAll()
for _, player in ipairs(Players:GetPlayers()) do
pcall(syncPlayer, player)
end
end
Users67:AddToggle({
Name = "Show Legacy Users",
Info = "Shows a card over players using Legacy Service in this server",
Default = true,
Callback = function(value)
showUsers = value
refreshAll()
poke = true
end,
})
Users67:AddToggle({
Name = "Show Me To Others",
Info = "Lets other Legacy Service users see the card over your head",
Default = true,
Callback = function(value)
shareMe = value
refreshAll()
poke = true
end,
})
startLoop()
task.defer(refreshAll)
end)
end)
__x(function()
pcall(function()
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer
local S = Library._style
local SKIN_FONT = Enum.Font.Garamond
local CREAM = Color3.fromRGB(242, 236, 226)
local SKIN_BG = Color3.fromRGB(28, 28, 31)
local SKIN_PANEL = Color3.fromRGB(38, 38, 42)
local SKIN_ELEMENT = Color3.fromRGB(50, 50, 54)
local SKIN_INPUT = Color3.fromRGB(34, 34, 38)
local function isNeutral(color)
local high = math.max(color.R, color.G, color.B)
local low = math.min(color.R, color.G, color.B)
return high < 0.36 or (high - low) < 0.2
end
local function tint(color, base)
if isNeutral(color) then
return base
end
return Color3.new(color.R * 0.6, color.G * 0.6, color.B * 0.6)
end
local function measure(obj)
local width = math.max(obj.AbsoluteSize.X, obj.Size.X.Offset)
local height = math.max(obj.AbsoluteSize.Y, obj.Size.Y.Offset)
return width, height
end
local function hasLayout(obj)
return obj:FindFirstChildOfClass("UIListLayout") ~= nil
or obj:FindFirstChildOfClass("UIGridLayout") ~= nil
or obj:FindFirstChildOfClass("UITableLayout") ~= nil
or obj:FindFirstChildOfClass("UIPageLayout") ~= nil
end
local function clearStrokes(obj)
for _, child in ipairs(obj:GetChildren()) do
if child:IsA("UIStroke") then
child:Destroy()
end
end
end
local function clearGradients(obj)
for _, child in ipairs(obj:GetChildren()) do
if child:IsA("UIGradient") then
child:Destroy()
end
end
end
local function ensureCorner(obj, radius)
local corner = obj:FindFirstChildOfClass("UICorner")
if not corner then
corner = Instance.new("UICorner")
corner.Parent = obj
end
if corner.CornerRadius.Scale == 0 and corner.CornerRadius.Offset < radius then
corner.CornerRadius = UDim.new(0, radius)
end
end
local function skinText(obj)
if obj.Font ~= SKIN_FONT then
obj.Font = SKIN_FONT
if not obj.TextScaled and obj.TextSize <= 18 then
obj.TextSize = obj.TextSize + 2
end
end
local color = obj.TextColor3
if math.min(color.R, color.G, color.B) > 0.7 and isNeutral(color) then
obj.TextColor3 = CREAM
end
end
local function raise(obj, base, radius, strokeWidth)
if obj.BackgroundTransparency > 0.1 then
obj.BackgroundTransparency = 0.05
end
obj.BackgroundColor3 = tint(obj.BackgroundColor3, base)
clearStrokes(obj)
clearGradients(obj)
S.stroke(obj, nil, strokeWidth)
ensureCorner(obj, radius)
S.surfaceGradient(obj)
end
local function skinButton(obj)
skinText(obj)
local width, height = measure(obj)
if obj.BackgroundTransparency >= 0.95 or width < 20 or height < 16 then
return
end
if obj.Text == "" and width < 40 then
return
end
raise(obj, SKIN_ELEMENT, 10, 1)
if not obj:FindFirstChild("Bevel") and width >= 40 and height >= 24 and not hasLayout(obj) then
S.innerBevel(obj)
end
obj:SetAttribute("SinkDepth", 3)
local pressedAt = 0
local function release()
local stamp = pressedAt
task.delay(math.max(0, 0.14 - (tick() - pressedAt)), function()
if pressedAt == stamp and obj.Parent then
S.sinkPress(obj, false, 0.14)
end
end)
end
obj.MouseButton1Down:Connect(function()
pressedAt = tick()
S.sinkPress(obj, true, 0.05)
end)
obj.MouseButton1Up:Connect(release)
obj.MouseLeave:Connect(release)
end
local function skinBox(obj)
skinText(obj)
local width, height = measure(obj)
if width < 28 or height < 18 then
return
end
obj.PlaceholderColor3 = Color3.fromRGB(120, 112, 104)
raise(obj, SKIN_INPUT, 10, 1)
local gradient = obj:FindFirstChildOfClass("UIGradient")
if gradient then
gradient.Rotation = 270
end
if not obj:FindFirstChild("Bevel") and width >= 40 and height >= 24 then
S.innerBevel(obj)
end
end
local function skinFrame(obj)
local width, height = measure(obj)
if obj.BackgroundTransparency >= 0.95 then
return
end
if width >= 40 and height >= 24 then
local topLevel = obj.Parent ~= nil and obj.Parent:IsA("ScreenGui")
raise(obj, topLevel and SKIN_BG or SKIN_PANEL, topLevel and 14 or 10, topLevel and 2 or 1)
if obj:IsA("ScrollingFrame") then
obj.ScrollBarImageColor3 = Color3.fromRGB(120, 110, 104)
elseif not hasLayout(obj) and width >= 60 and height >= 30 and not obj:FindFirstChild("Bevel") then
S.innerBevel(obj)
end
elseif height >= 8 and width >= 8 then
if not obj:FindFirstChildOfClass("UIGradient") then
S.surfaceGradient(obj)
end
end
end
local function skinObject(obj)
if obj:GetAttribute("Skinned") or obj.Name == "Bevel" then
return
end
if not obj:IsA("GuiObject") then
return
end
if obj:IsA("TextButton") or obj:IsA("TextBox") or obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
local width, height = measure(obj)
if (width == 0 or height == 0) and not obj:GetAttribute("SkinWaiting") then
obj:SetAttribute("SkinWaiting", true)
local connection
connection = obj:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if obj.AbsoluteSize.X > 0 and obj.AbsoluteSize.Y > 0 then
connection:Disconnect()
obj:SetAttribute("SkinWaiting", nil)
task.defer(function()
pcall(skinObject, obj)
end)
end
end)
return
end
end
obj:SetAttribute("Skinned", true)
if obj:IsA("TextButton") then
skinButton(obj)
elseif obj:IsA("TextBox") then
skinBox(obj)
elseif obj:IsA("TextLabel") then
skinText(obj)
elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
skinFrame(obj)
end
end
local function skinGui(gui)
if not gui:IsA("ScreenGui") or gui:GetAttribute("GuiSkinned") or not gui:GetAttribute("LegacySkin") then
return
end
gui:SetAttribute("GuiSkinned", true)
gui.DescendantAdded:Connect(function(descendant)
task.defer(function()
pcall(skinObject, descendant)
end)
end)
task.defer(function()
for _, descendant in ipairs(gui:GetDescendants()) do
pcall(skinObject, descendant)
end
end)
end
local function watch(container)
for _, child in ipairs(container:GetChildren()) do
pcall(skinGui, child)
end
container.ChildAdded:Connect(function(child)
task.defer(function()
pcall(skinGui, child)
end)
end)
end
watch(CoreGui)
local playerGui = lp:FindFirstChildOfClass("PlayerGui") or lp:WaitForChild("PlayerGui", 10)
if playerGui then
watch(playerGui)
end
end)
end)
__x(function()
pcall(function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer
local function rgb(r, g, b)
return Color3.fromRGB(r, g, b)
end
local themes = {
Medieval = {
font = Enum.Font.Garamond,
fontDelta = 0,
transparency = 0.04,
cornerScale = 1,
glass = false,
colors = {
Background = rgb(28, 28, 31),
GroupBackground = rgb(24, 24, 27),
Secondary = rgb(34, 34, 37),
Panel = rgb(38, 38, 42),
Input = rgb(34, 34, 38),
Element = rgb(50, 50, 54),
ToggleOff = rgb(58, 58, 62),
Border = rgb(70, 66, 64),
Text = rgb(242, 236, 226),
SubText = rgb(172, 164, 155),
Accent = rgb(176, 112, 84),
AccentHover = rgb(204, 136, 100),
CardBg = rgb(22, 22, 26),
CardRim = rgb(46, 36, 34),
EmblemRing = rgb(12, 12, 14),
Copper = rgb(200, 128, 92),
Letter = rgb(255, 247, 237),
MetalHi = rgb(84, 80, 78),
MetalMid = rgb(26, 26, 29),
MetalLo = rgb(4, 4, 6),
BevelHi = rgb(92, 88, 86),
BevelLo = rgb(10, 10, 12),
SurfaceLo = rgb(138, 138, 146),
SurfaceLo2 = rgb(168, 168, 174),
SurfaceLo3 = rgb(150, 150, 158),
EmblemLo = rgb(140, 110, 100),
Placeholder = rgb(120, 112, 104),
ScrollBar = rgb(120, 110, 104),
},
},
Aqua = {
font = Enum.Font.Nunito,
fontDelta = -2,
transparency = 0.2,
cornerScale = 1.4,
glass = true,
colors = {
Background = rgb(8, 38, 56),
GroupBackground = rgb(6, 30, 46),
Secondary = rgb(10, 48, 68),
Panel = rgb(12, 54, 76),
Input = rgb(6, 32, 48),
Element = rgb(16, 78, 104),
ToggleOff = rgb(20, 62, 84),
Border = rgb(90, 200, 220),
Text = rgb(226, 248, 255),
SubText = rgb(140, 196, 214),
Accent = rgb(0, 190, 210),
AccentHover = rgb(60, 225, 235),
CardBg = rgb(6, 34, 50),
CardRim = rgb(10, 70, 92),
EmblemRing = rgb(4, 24, 36),
Copper = rgb(40, 190, 220),
Letter = rgb(240, 255, 255),
MetalHi = rgb(120, 225, 238),
MetalMid = rgb(24, 110, 140),
MetalLo = rgb(6, 40, 58),
BevelHi = rgb(140, 235, 245),
BevelLo = rgb(6, 44, 62),
SurfaceLo = rgb(160, 205, 220),
SurfaceLo2 = rgb(185, 220, 235),
SurfaceLo3 = rgb(175, 212, 228),
EmblemLo = rgb(60, 150, 170),
Placeholder = rgb(96, 150, 170),
ScrollBar = rgb(90, 190, 210),
},
},
Retro = {
font = Enum.Font.Michroma,
fontDelta = -4,
transparency = 0.06,
cornerScale = 0.5,
glass = false,
textStroke = { color = rgb(0, 230, 255), transparency = 0.6 },
colors = {
Background = rgb(22, 10, 38),
GroupBackground = rgb(17, 8, 30),
Secondary = rgb(34, 14, 54),
Panel = rgb(40, 18, 62),
Input = rgb(14, 8, 26),
Element = rgb(58, 26, 86),
ToggleOff = rgb(46, 26, 68),
Border = rgb(255, 70, 190),
Text = rgb(255, 238, 248),
SubText = rgb(178, 150, 214),
Accent = rgb(255, 46, 166),
AccentHover = rgb(255, 150, 70),
CardBg = rgb(15, 8, 27),
CardRim = rgb(60, 20, 70),
EmblemRing = rgb(10, 4, 20),
Copper = rgb(0, 224, 255),
Letter = rgb(255, 252, 250),
MetalHi = rgb(255, 60, 190),
MetalMid = rgb(100, 52, 180),
MetalLo = rgb(0, 210, 255),
BevelHi = rgb(255, 120, 220),
BevelLo = rgb(0, 150, 200),
SurfaceLo = rgb(150, 130, 182),
SurfaceLo2 = rgb(172, 150, 204),
SurfaceLo3 = rgb(160, 140, 192),
EmblemLo = rgb(152, 60, 142),
Placeholder = rgb(140, 104, 170),
ScrollBar = rgb(255, 72, 192),
},
},
Wii = {
font = Enum.Font.Nunito,
fontDelta = -1,
transparency = 0.02,
cornerScale = 1.7,
glass = false,
textStroke = { color = rgb(255, 255, 255), transparency = 1 },
colors = {
Background = rgb(238, 242, 247),
GroupBackground = rgb(247, 249, 252),
Secondary = rgb(226, 233, 241),
Panel = rgb(250, 251, 254),
Input = rgb(230, 237, 244),
Element = rgb(251, 252, 254),
ToggleOff = rgb(196, 206, 218),
Border = rgb(150, 172, 194),
Text = rgb(70, 84, 104),
SubText = rgb(128, 143, 162),
Accent = rgb(0, 166, 226),
AccentHover = rgb(70, 198, 240),
CardBg = rgb(244, 248, 252),
CardRim = rgb(190, 214, 232),
EmblemRing = rgb(206, 224, 238),
Copper = rgb(0, 168, 228),
Letter = rgb(254, 254, 255),
MetalHi = rgb(253, 254, 255),
MetalMid = rgb(196, 212, 228),
MetalLo = rgb(122, 152, 180),
BevelHi = rgb(252, 253, 255),
BevelLo = rgb(172, 196, 216),
SurfaceLo = rgb(222, 230, 240),
SurfaceLo2 = rgb(230, 237, 246),
SurfaceLo3 = rgb(226, 234, 243),
EmblemLo = rgb(120, 190, 232),
Placeholder = rgb(150, 163, 178),
ScrollBar = rgb(120, 190, 226),
},
},
Relax = {
font = Enum.Font.Nunito,
fontDelta = -1,
transparency = 0.08,
cornerScale = 1.3,
glass = false,
colors = {
Background = rgb(22, 26, 38),
GroupBackground = rgb(18, 22, 32),
Secondary = rgb(28, 33, 48),
Panel = rgb(32, 38, 56),
Input = rgb(16, 20, 30),
Element = rgb(40, 47, 68),
ToggleOff = rgb(36, 42, 60),
Border = rgb(72, 84, 120),
Text = rgb(214, 222, 240),
SubText = rgb(134, 146, 178),
Accent = rgb(122, 140, 220),
AccentHover = rgb(156, 172, 240),
CardBg = rgb(15, 19, 29),
CardRim = rgb(40, 48, 78),
EmblemRing = rgb(10, 12, 20),
Copper = rgb(126, 150, 226),
Letter = rgb(236, 240, 252),
MetalHi = rgb(96, 110, 170),
MetalMid = rgb(30, 36, 56),
MetalLo = rgb(10, 12, 22),
BevelHi = rgb(92, 104, 150),
BevelLo = rgb(12, 14, 24),
SurfaceLo = rgb(136, 142, 170),
SurfaceLo2 = rgb(158, 164, 190),
SurfaceLo3 = rgb(146, 152, 180),
EmblemLo = rgb(80, 96, 150),
Placeholder = rgb(96, 108, 142),
ScrollBar = rgb(100, 114, 170),
},
},
Cafeteria = {
font = Enum.Font.PatrickHand,
fontDelta = 1,
transparency = 0.05,
cornerScale = 1.1,
glass = false,
colors = {
Background = rgb(44, 30, 24),
GroupBackground = rgb(36, 24, 19),
Secondary = rgb(56, 38, 30),
Panel = rgb(64, 44, 34),
Input = rgb(30, 20, 16),
Element = rgb(88, 62, 48),
ToggleOff = rgb(76, 54, 44),
Border = rgb(146, 104, 74),
Text = rgb(250, 238, 220),
SubText = rgb(200, 170, 140),
Accent = rgb(214, 142, 72),
AccentHover = rgb(238, 172, 98),
CardBg = rgb(29, 19, 15),
CardRim = rgb(80, 54, 40),
EmblemRing = rgb(18, 12, 9),
Copper = rgb(222, 152, 84),
Letter = rgb(255, 246, 230),
MetalHi = rgb(178, 126, 88),
MetalMid = rgb(62, 42, 32),
MetalLo = rgb(24, 16, 12),
BevelHi = rgb(170, 122, 88),
BevelLo = rgb(22, 15, 11),
SurfaceLo = rgb(150, 128, 112),
SurfaceLo2 = rgb(172, 150, 132),
SurfaceLo3 = rgb(160, 138, 122),
EmblemLo = rgb(150, 100, 70),
Placeholder = rgb(150, 118, 92),
ScrollBar = rgb(176, 128, 92),
},
},
Realistic = {
font = Enum.Font.Roboto,
fontDelta = -1,
transparency = 0.2,
cornerScale = 1.1,
glass = true,
colors = {
Background = rgb(30, 34, 40),
GroupBackground = rgb(24, 28, 33),
Secondary = rgb(38, 43, 50),
Panel = rgb(44, 50, 58),
Input = rgb(20, 24, 29),
Element = rgb(58, 65, 75),
ToggleOff = rgb(50, 56, 65),
Border = rgb(120, 132, 148),
Text = rgb(236, 240, 244),
SubText = rgb(154, 164, 178),
Accent = rgb(86, 148, 226),
AccentHover = rgb(120, 172, 240),
CardBg = rgb(19, 23, 28),
CardRim = rgb(52, 60, 72),
EmblemRing = rgb(12, 14, 18),
Copper = rgb(96, 156, 232),
Letter = rgb(244, 247, 250),
MetalHi = rgb(150, 160, 176),
MetalMid = rgb(46, 52, 60),
MetalLo = rgb(14, 16, 20),
BevelHi = rgb(140, 152, 168),
BevelLo = rgb(16, 18, 22),
SurfaceLo = rgb(140, 148, 160),
SurfaceLo2 = rgb(160, 168, 180),
SurfaceLo3 = rgb(150, 158, 170),
EmblemLo = rgb(90, 110, 140),
Placeholder = rgb(110, 122, 138),
ScrollBar = rgb(120, 134, 156),
},
},
}
local libraryKeys = {
"Background",
"Secondary",
"Element",
"Border",
"Text",
"SubText",
"Accent",
"ToggleOff",
"AccentHover",
"GroupBackground",
}
local panelNames = { "Background", "GroupBackground", "Secondary", "Panel" }
local currentName = "Medieval"
local rng = Random.new()
local function colorKey(color)
return math.floor(color.R * 255 + 0.5) * 65536
+ math.floor(color.G * 255 + 0.5) * 256
+ math.floor(color.B * 255 + 0.5)
end
local function buildMap(from, to)
local map = {}
for name, color in pairs(from.colors) do
local target = to.colors[name]
local key = colorKey(color)
if target and key ~= 16777215 and not map[key] then
map[key] = target
end
end
return map
end
local function panelKeySet(theme)
local set = {}
for _, name in ipairs(panelNames) do
set[colorKey(theme.colors[name])] = true
end
return set
end
local function recolor(inst, prop, map)
local ok, value = pcall(function()
return inst[prop]
end)
if not ok or typeof(value) ~= "Color3" then
return
end
local target = map[colorKey(value)]
if target then
inst[prop] = target
end
end
local function applyInstance(inst, map, from, to, panelKeys)
if inst:IsA("GuiObject") then
local oldKey = colorKey(inst.BackgroundColor3)
recolor(inst, "BackgroundColor3", map)
if inst:IsA("Frame") or inst:IsA("ScrollingFrame") then
local original = inst:GetAttribute("OrigTransp")
if to.glass then
local tooSmall = inst.AutomaticSize == Enum.AutomaticSize.None
and inst.Size.Y.Scale == 0
and inst.Size.Y.Offset > 0
and inst.Size.Y.Offset < 30
if panelKeys[oldKey] and not tooSmall and inst.BackgroundTransparency <= 0.12 and not original then
inst:SetAttribute("OrigTransp", inst.BackgroundTransparency)
inst.BackgroundTransparency = to.transparency
end
elseif original then
inst.BackgroundTransparency = original
inst:SetAttribute("OrigTransp", nil)
end
end
if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
recolor(inst, "TextColor3", map)
if inst:IsA("TextBox") then
recolor(inst, "PlaceholderColor3", map)
end
if inst.Font == from.font then
inst.Font = to.font
local delta = to.fontDelta - from.fontDelta
if delta ~= 0 and not inst.TextScaled then
inst.TextSize = math.max(8, inst.TextSize + delta)
end
end
if to.textStroke then
if inst:GetAttribute("OrigStrokeT") == nil then
inst:SetAttribute("OrigStrokeT", inst.TextStrokeTransparency)
inst:SetAttribute("OrigStrokeC", inst.TextStrokeColor3)
end
inst.TextStrokeColor3 = to.textStroke.color
inst.TextStrokeTransparency = to.textStroke.transparency
elseif inst:GetAttribute("OrigStrokeT") ~= nil then
inst.TextStrokeTransparency = inst:GetAttribute("OrigStrokeT")
inst.TextStrokeColor3 = inst:GetAttribute("OrigStrokeC")
inst:SetAttribute("OrigStrokeT", nil)
inst:SetAttribute("OrigStrokeC", nil)
end
end
if inst:IsA("ScrollingFrame") then
recolor(inst, "ScrollBarImageColor3", map)
end
if inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
recolor(inst, "ImageColor3", map)
end
elseif inst:IsA("UIStroke") then
recolor(inst, "Color", map)
elseif inst:IsA("UIGradient") then
local keypoints = inst.Color.Keypoints
local changed = false
local rebuilt = {}
for index, point in ipairs(keypoints) do
local target = map[colorKey(point.Value)]
if target then
changed = true
rebuilt[index] = ColorSequenceKeypoint.new(point.Time, target)
else
rebuilt[index] = point
end
end
if changed then
inst.Color = ColorSequence.new(rebuilt)
end
elseif inst:IsA("UICorner") then
local original = inst:GetAttribute("OrigCorner")
if inst.CornerRadius.Scale == 0 then
if original == nil and inst.CornerRadius.Offset >= 4 and inst.CornerRadius.Offset <= 20 then
original = inst.CornerRadius.Offset
inst:SetAttribute("OrigCorner", original)
end
if original then
local scaled = math.floor(original * to.cornerScale + 0.5)
if scaled < 2 then
scaled = 2
end
inst.CornerRadius = UDim.new(0, scaled)
end
end
end
end
local fx = nil
local fxAlive = false
local bubbleCount = 0
local fxConnections = {}
local function applyTree(root, map, from, to, panelKeys)
pcall(applyInstance, root, map, from, to, panelKeys)
local counter = 0
for _, descendant in ipairs(root:GetDescendants()) do
if not (fx and descendant:IsDescendantOf(fx)) then
pcall(applyInstance, descendant, map, from, to, panelKeys)
end
counter = counter + 1
if counter % 500 == 0 then
task.wait()
end
end
end
local function applyNew(inst)
if currentName == "Medieval" or not inst.Parent then
return
end
if fx and inst:IsDescendantOf(fx) then
return
end
local from = themes.Medieval
local to = themes[currentName]
pcall(applyInstance, inst, buildMap(from, to), from, to, panelKeySet(from))
end
local function applyNewTree(root)
if currentName == "Medieval" or not root.Parent then
return
end
local from = themes.Medieval
local to = themes[currentName]
applyTree(root, buildMap(from, to), from, to, panelKeySet(from))
end
local function hookRoot(root)
if root:GetAttribute("ThemeHooked") then
return
end
root:SetAttribute("ThemeHooked", true)
root.DescendantAdded:Connect(function(descendant)
if currentName == "Medieval" then
return
end
task.defer(applyNew, descendant)
task.delay(0.4, applyNew, descendant)
end)
end
local function isThemeRoot(gui)
return gui:IsA("ScreenGui") and (gui:GetAttribute("LegacySkin") or gui:GetAttribute("ThemeRoot"))
end
local function getRoots()
local roots = {}
local window = Library._window
if window and window.Gui then
table.insert(roots, window.Gui)
end
local playerGui = lp:FindFirstChildOfClass("PlayerGui")
for _, container in ipairs({ CoreGui, playerGui }) do
if container then
for _, child in ipairs(container:GetChildren()) do
if isThemeRoot(child) then
table.insert(roots, child)
end
end
end
end
return roots
end
local function getCards()
local cards = {}
for _, player in ipairs(Players:GetPlayers()) do
local char = player.Character
local head = char and char:FindFirstChild("Head")
local card = head and head:FindFirstChild("LegacyUserBB")
if card then
table.insert(cards, card)
end
end
return cards
end
local function newCircle(parent, size, color, transparency)
local frame = Instance.new("Frame")
frame.BackgroundColor3 = color
frame.BackgroundTransparency = transparency
frame.BorderSizePixel = 0
frame.Size = UDim2.fromOffset(size, size)
frame.Parent = parent
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = frame
return frame
end
local function makeFxContainer(name, radius)
local window = Library._window
local main = window and window.Main
if not main then
return nil
end
local container = Instance.new("Frame")
container.Name = name
container.BackgroundTransparency = 1
container.BorderSizePixel = 0
container.Size = UDim2.fromScale(1, 1)
container.ClipsDescendants = true
container.ZIndex = 60
container.Active = false
container.Parent = main
local containerCorner = Instance.new("UICorner")
containerCorner.CornerRadius = UDim.new(0, radius)
containerCorner.Parent = container
return container, main
end
local function solid(parent, color, transparency, size, position)
local frame = Instance.new("Frame")
frame.BackgroundColor3 = color
frame.BackgroundTransparency = transparency
frame.BorderSizePixel = 0
frame.Size = size
frame.Position = position or UDim2.new(0, 0, 0, 0)
frame.Parent = parent
return frame
end
local function fadeGradient(parent, rotation, points)
local gradient = Instance.new("UIGradient")
gradient.Rotation = rotation
local keypoints = {}
for index, point in ipairs(points) do
keypoints[index] = NumberSequenceKeypoint.new(point[1], point[2])
end
gradient.Transparency = NumberSequence.new(keypoints)
gradient.Parent = parent
return gradient
end
local function osdLabel(parent, text, anchor, position, align, color)
local label = Instance.new("TextLabel")
label.BackgroundTransparency = 1
label.AnchorPoint = anchor
label.Position = position
label.Size = UDim2.fromOffset(150, 18)
label.Font = Enum.Font.Michroma
label.TextSize = 11
label.TextColor3 = color
label.TextStrokeColor3 = Color3.fromRGB(0, 230, 255)
label.TextStrokeTransparency = 0.35
label.TextXAlignment = align
label.Text = text
label.Parent = parent
return label
end
local function toWindowSpace(main, position)
local window = Library._window
local gui = window and window.Gui
local inset = Vector2.new(0, 0)
if gui and not gui.IgnoreGuiInset then
inset = GuiService:GetGuiInset()
end
return Vector2.new(position.X, position.Y) - main.AbsolutePosition - inset
end
local function spawnRipple(parent, relative, color)
local ring = newCircle(parent, 8, color, 1)
ring.AnchorPoint = Vector2.new(0.5, 0.5)
ring.Position = UDim2.fromOffset(relative.X, relative.Y)
local outline = Instance.new("UIStroke")
outline.Color = color
outline.Thickness = 2
outline.Transparency = 0.2
outline.Parent = ring
TweenService:Create(
ring,
TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{ Size = UDim2.fromOffset(100, 100) }
):Play()
TweenService:Create(
outline,
TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{ Transparency = 1 }
):Play()
task.delay(0.85, function()
ring:Destroy()
end)
end
local function connectRipples(main, container, color)
table.insert(
fxConnections,
UserInputService.InputBegan:Connect(function(input)
if
input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch
then
return
end
local relative = toWindowSpace(main, input.Position)
if
relative.X >= 0
and relative.Y >= 0
and relative.X <= main.AbsoluteSize.X
and relative.Y <= main.AbsoluteSize.Y
then
spawnRipple(container, relative, color)
end
end)
)
end
local function makeWave(parent, width, color, transparency, period, seconds, direction, lift)
local strip = Instance.new("Frame")
strip.BackgroundTransparency = 1
strip.BorderSizePixel = 0
strip.Size = UDim2.new(0, width + period * 4, 0, period * 1.6)
local startX = direction > 0 and -period * 2 or 0
local endX = direction > 0 and 0 or -period * 2
strip.Position = UDim2.new(0, startX, 1, -lift)
strip.Parent = parent
local count = math.ceil((width + period * 4) / period) + 1
for index = 0, count do
local circle = newCircle(strip, period * 1.6, color, transparency)
circle.Position = UDim2.fromOffset(index * period, 0)
end
TweenService:Create(
strip,
TweenInfo.new(seconds, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false),
{ Position = UDim2.new(0, endX, 1, -lift) }
):Play()
end
local function makeRay(parent, xScale, widthPx, sway)
local ray = Instance.new("Frame")
ray.BackgroundColor3 = Color3.fromRGB(235, 252, 255)
ray.BackgroundTransparency = 0
ray.BorderSizePixel = 0
ray.Rotation = 16
ray.Size = UDim2.new(0, widthPx, 1.7, 0)
ray.Position = UDim2.new(xScale, 0, -0.25, 0)
ray.Parent = parent
local fade = Instance.new("UIGradient")
fade.Rotation = 90
fade.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.9),
NumberSequenceKeypoint.new(0.6, 0.96),
NumberSequenceKeypoint.new(1, 1),
})
fade.Parent = ray
TweenService:Create(
ray,
TweenInfo.new(rng:NextNumber(5, 8), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(xScale, sway, -0.25, 0) }
):Play()
end
local function spawnBubble(root)
if not root or not root.Parent then
return
end
local size = rng:NextInteger(6, 18)
local x = rng:NextNumber(0.03, 0.97)
local rise = rng:NextNumber(4.5, 8.5)
local wrapper = Instance.new("Frame")
wrapper.BackgroundTransparency = 1
wrapper.Size = UDim2.fromOffset(size, size)
wrapper.Position = UDim2.new(x, 0, 1, size)
wrapper.Parent = root
local swayHolder = Instance.new("Frame")
swayHolder.BackgroundTransparency = 1
swayHolder.Size = UDim2.fromScale(1, 1)
swayHolder.Parent = wrapper
local bubble = newCircle(swayHolder, size, Color3.fromRGB(210, 245, 255), 0.78)
bubble.Size = UDim2.fromScale(1, 1)
local rim = Instance.new("UIStroke")
rim.Color = Color3.fromRGB(235, 252, 255)
rim.Thickness = 1
rim.Transparency = 0.45
rim.Parent = bubble
local shine = newCircle(bubble, 4, Color3.fromRGB(255, 255, 255), 0.3)
shine.Size = UDim2.fromScale(0.28, 0.28)
shine.Position = UDim2.fromScale(0.2, 0.17)
bubbleCount = bubbleCount + 1
TweenService:Create(
swayHolder,
TweenInfo.new(rng:NextNumber(1, 1.8), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.fromOffset(rng:NextInteger(-12, 12), 0) }
):Play()
TweenService:Create(
bubble,
TweenInfo.new(rise * 0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, rise * 0.65),
{ BackgroundTransparency = 1 }
):Play()
TweenService:Create(
rim,
TweenInfo.new(rise * 0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, rise * 0.65),
{ Transparency = 1 }
):Play()
local rising = TweenService:Create(
wrapper,
TweenInfo.new(rise, Enum.EasingStyle.Linear),
{ Position = UDim2.new(x, 0, -0.1, -size) }
)
rising.Completed:Connect(function()
bubbleCount = math.max(0, bubbleCount - 1)
wrapper:Destroy()
end)
rising:Play()
end
local fxNames = {
AquaFX = true,
RetroFX = true,
WiiFX = true,
RelaxFX = true,
CafeFX = true,
RealisticFX = true,
}
local function purgeFx()
local window = Library._window
local main = window and window.Main
if not main then
return
end
for _, child in ipairs(main:GetChildren()) do
if fxNames[child.Name] then
child:Destroy()
end
end
end
local function stopFx()
fxAlive = false
for _, connection in ipairs(fxConnections) do
connection:Disconnect()
end
fxConnections = {}
if fx then
fx:Destroy()
fx = nil
end
purgeFx()
bubbleCount = 0
end
local function startAquaFx()
local window = Library._window
local main = window and window.Main
if not main then
return
end
fx = Instance.new("Frame")
local aquaRoot = fx
fx.Name = "AquaFX"
fx.BackgroundTransparency = 1
fx.BorderSizePixel = 0
fx.Size = UDim2.fromScale(1, 1)
fx.ClipsDescendants = true
fx.ZIndex = 60
fx.Active = false
fx.Parent = main
local fxCorner = Instance.new("UICorner")
fxCorner.CornerRadius = UDim.new(0, 20)
fxCorner.Parent = fx
local water = Instance.new("Frame")
water.BackgroundColor3 = Color3.fromRGB(30, 170, 210)
water.BackgroundTransparency = 0
water.BorderSizePixel = 0
water.Size = UDim2.fromScale(1, 1)
water.Parent = fx
local waterGradient = Instance.new("UIGradient")
waterGradient.Rotation = 90
waterGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.55, 0.96),
NumberSequenceKeypoint.new(1, 0.78),
})
waterGradient.Parent = water
TweenService:Create(
waterGradient,
TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Offset = Vector2.new(0, 0.12) }
):Play()
local width = math.max(main.AbsoluteSize.X, 520)
makeRay(fx, 0.12, 54, 26)
makeRay(fx, 0.44, 82, -30)
makeRay(fx, 0.74, 60, 22)
makeWave(fx, width, Color3.fromRGB(70, 180, 220), 0.8, 36, 4.6, -1, 22)
makeWave(fx, width, Color3.fromRGB(150, 230, 245), 0.84, 36, 3, 1, 14)
local fishCount = 0
local function spawnFish()
if not aquaRoot.Parent then
return
end
local size = rng:NextInteger(14, 26)
local direction = rng:NextInteger(1, 2) == 1 and 1 or -1
local y = rng:NextNumber(0.18, 0.7)
local travel = rng:NextNumber(10, 16)
local tint = rng:NextInteger(1, 2) == 1 and Color3.fromRGB(110, 230, 235) or Color3.fromRGB(255, 190, 120)
local holder = Instance.new("Frame")
holder.BackgroundTransparency = 1
holder.Size = UDim2.fromOffset(size * 2.4, size)
holder.Position = UDim2.new(direction > 0 and -0.15 or 1.1, 0, y, 0)
holder.Parent = aquaRoot
local bob = Instance.new("Frame")
bob.BackgroundTransparency = 1
bob.Size = UDim2.fromScale(1, 1)
bob.Parent = holder
local bodyX = direction > 0 and size * 0.6 or 0
local body = newCircle(bob, size, tint, 0.7)
body.Size = UDim2.fromOffset(size * 1.8, size)
body.Position = UDim2.fromOffset(bodyX, 0)
local tail = solid(bob, tint, 0.7, UDim2.fromOffset(size * 0.55, size * 0.55))
tail.Rotation = 45
tail.Position = direction > 0 and UDim2.fromOffset(size * 0.05, size * 0.225) or UDim2.fromOffset(size * 1.85, size * 0.225)
local eye = newCircle(bob, 3, Color3.fromRGB(10, 40, 60), 0.2)
eye.Position = UDim2.fromOffset(direction > 0 and bodyX + size * 1.35 or bodyX + size * 0.4, size * 0.28)
fishCount = fishCount + 1
TweenService:Create(
bob,
TweenInfo.new(rng:NextNumber(1.2, 2), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.fromOffset(0, rng:NextInteger(-7, 7)) }
):Play()
local swim = TweenService:Create(
holder,
TweenInfo.new(travel, Enum.EasingStyle.Linear),
{ Position = UDim2.new(direction > 0 and 1.1 or -0.15, 0, y, 0) }
)
swim.Completed:Connect(function()
fishCount = math.max(0, fishCount - 1)
holder:Destroy()
end)
swim:Play()
end
task.spawn(function()
while fxAlive and aquaRoot.Parent do
if fishCount < 3 then
pcall(spawnFish)
end
task.wait(rng:NextNumber(3, 6))
end
end)
connectRipples(main, fx, Color3.fromRGB(200, 245, 255))
fxAlive = true
task.spawn(function()
while fxAlive and aquaRoot.Parent do
if bubbleCount < 14 then
pcall(spawnBubble, aquaRoot)
end
task.wait(rng:NextNumber(0.35, 0.8))
end
end)
end
local function startRetroFx()
local container, main = makeFxContainer("RetroFX", 8)
if not container then
return
end
fx = container
local width = math.max(main.AbsoluteSize.X, 500)
local height = math.max(main.AbsoluteSize.Y, 340)
local horizon = math.floor(height * 0.6)
local floorHeight = height - horizon
local wash = solid(container, Color3.fromRGB(255, 255, 255), 0, UDim2.fromScale(1, 1))
local washGradient = Instance.new("UIGradient")
washGradient.Rotation = 90
washGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 40, 200)),
ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 60, 170)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 60)),
})
washGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.95),
NumberSequenceKeypoint.new(1, 0.86),
})
washGradient.Parent = wash
local sky = Instance.new("Frame")
sky.BackgroundTransparency = 1
sky.ClipsDescendants = true
sky.Size = UDim2.new(1, 0, 0, horizon)
sky.Parent = container
local sunSize = math.floor(height * 0.36)
local sun = Instance.new("Frame")
sun.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sun.BackgroundTransparency = 0
sun.BorderSizePixel = 0
sun.Size = UDim2.fromOffset(sunSize, sunSize)
sun.Position = UDim2.new(0.5, -sunSize / 2, 0, horizon - math.floor(sunSize * 0.66))
sun.Parent = sky
local sunCorner = Instance.new("UICorner")
sunCorner.CornerRadius = UDim.new(1, 0)
sunCorner.Parent = sun
local sunGradient = Instance.new("UIGradient")
sunGradient.Rotation = 90
sunGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 232, 90)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 130, 70)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 160)),
})
sunGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.8),
NumberSequenceKeypoint.new(0.55, 0.8),
NumberSequenceKeypoint.new(0.5501, 1),
NumberSequenceKeypoint.new(0.58, 1),
NumberSequenceKeypoint.new(0.5801, 0.8),
NumberSequenceKeypoint.new(0.66, 0.8),
NumberSequenceKeypoint.new(0.6601, 1),
NumberSequenceKeypoint.new(0.71, 1),
NumberSequenceKeypoint.new(0.7101, 0.8),
NumberSequenceKeypoint.new(0.79, 0.8),
NumberSequenceKeypoint.new(0.7901, 1),
NumberSequenceKeypoint.new(0.86, 1),
NumberSequenceKeypoint.new(0.8601, 0.8),
NumberSequenceKeypoint.new(1, 0.8),
})
sunGradient.Parent = sun
local grid = Instance.new("Frame")
grid.BackgroundTransparency = 1
grid.ClipsDescendants = true
grid.Size = UDim2.new(1, 0, 0, floorHeight)
grid.Position = UDim2.new(0, 0, 0, horizon)
grid.Parent = container
solid(grid, Color3.fromRGB(0, 230, 255), 0.5, UDim2.new(1, 0, 0, 2))
local lineLength = floorHeight * 1.7
for index = -9, 9 do
local angle = math.rad(index * 6.5)
local line = solid(grid, Color3.fromRGB(255, 70, 200), 0.72, UDim2.fromOffset(1, lineLength))
line.AnchorPoint = Vector2.new(0.5, 0.5)
line.Position = UDim2.new(0.5, -math.sin(angle) * lineLength / 2, 0, math.cos(angle) * lineLength / 2)
line.Rotation = index * 6.5
end
local rows = {}
for index = 1, 9 do
rows[index] = solid(grid, Color3.fromRGB(0, 220, 255), 0.7, UDim2.new(1, 0, 0, 1))
end
local scan = Instance.new("Frame")
scan.BackgroundTransparency = 1
scan.Size = UDim2.fromScale(1, 1)
scan.Parent = container
for y = 0, height, 5 do
solid(scan, Color3.fromRGB(0, 0, 0), 0.9, UDim2.new(1, 0, 0, 1), UDim2.new(0, 0, 0, y))
end
local shapeColors = {
Color3.fromRGB(255, 232, 90),
Color3.fromRGB(0, 224, 200),
Color3.fromRGB(255, 80, 170),
}
for index = 1, 7 do
local size = rng:NextInteger(16, 34)
local shape = Instance.new("Frame")
shape.BackgroundTransparency = 1
shape.BorderSizePixel = 0
shape.Size = UDim2.fromOffset(size, size)
local baseX = rng:NextNumber(0.04, 0.94)
local baseY = rng:NextNumber(0.06, 0.55)
shape.Position = UDim2.new(baseX, 0, baseY, 0)
shape.Rotation = rng:NextInteger(0, 90)
shape.Parent = container
if index % 2 == 0 then
local round = Instance.new("UICorner")
round.CornerRadius = UDim.new(1, 0)
round.Parent = shape
end
local outline = Instance.new("UIStroke")
outline.Color = shapeColors[(index - 1) % 3 + 1]
outline.Thickness = 2
outline.Transparency = 0.4
outline.Parent = shape
TweenService:Create(
shape,
TweenInfo.new(rng:NextNumber(5, 9), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{
Position = UDim2.new(baseX, rng:NextInteger(-18, 18), baseY, rng:NextInteger(-16, 16)),
Rotation = shape.Rotation + rng:NextInteger(-50, 50),
}
):Play()
end
local black = Color3.fromRGB(0, 0, 0)
local top = solid(container, black, 0, UDim2.new(1, 0, 0, 46))
fadeGradient(top, 90, { { 0, 0.5 }, { 1, 1 } })
local bottom = solid(container, black, 0, UDim2.new(1, 0, 0, 46), UDim2.new(0, 0, 1, -46))
fadeGradient(bottom, 90, { { 0, 1 }, { 1, 0.5 } })
local left = solid(container, black, 0, UDim2.new(0, 46, 1, 0))
fadeGradient(left, 0, { { 0, 0.5 }, { 1, 1 } })
local right = solid(container, black, 0, UDim2.new(0, 46, 1, 0), UDim2.new(1, -46, 0, 0))
fadeGradient(right, 0, { { 0, 1 }, { 1, 0.5 } })
local band = solid(container, Color3.fromRGB(255, 255, 255), 0, UDim2.new(1, 0, 0, 58), UDim2.new(0, 0, 0, -64))
fadeGradient(band, 90, { { 0, 1 }, { 0.42, 0.9 }, { 0.5, 0.8 }, { 0.58, 0.9 }, { 1, 1 } })
TweenService:Create(
band,
TweenInfo.new(5.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1, false),
{ Position = UDim2.new(0, 0, 1, 8) }
):Play()
local playLabel = osdLabel(container, "PLAY >", Vector2.new(0, 0), UDim2.new(0, 12, 0, 8), Enum.TextXAlignment.Left, Color3.fromRGB(255, 255, 255))
local recLabel = osdLabel(container, "REC *", Vector2.new(1, 0), UDim2.new(1, -12, 0, 8), Enum.TextXAlignment.Right, Color3.fromRGB(255, 70, 90))
local counter = osdLabel(container, "SP 00:00:00", Vector2.new(1, 1), UDim2.new(1, -12, 1, -8), Enum.TextXAlignment.Right, Color3.fromRGB(255, 255, 255))
fxAlive = true
task.spawn(function()
local started = tick()
local blink = true
while fxAlive and container.Parent do
local elapsed = math.floor(tick() - started)
counter.Text = string.format("SP %02d:%02d:%02d", math.floor(elapsed / 3600), math.floor(elapsed / 60) % 60, elapsed % 60)
blink = not blink
recLabel.TextTransparency = blink and 0 or 1
recLabel.TextStrokeTransparency = blink and 0.35 or 1
playLabel.TextTransparency = (elapsed % 7 == 0) and 0.6 or 0
task.wait(0.6)
end
end)
task.spawn(function()
local phase = 0
while fxAlive and container.Parent do
phase = (phase + 0.03) % 1
for index, row in ipairs(rows) do
local t = ((index - 1 + phase) % #rows) / #rows
row.Position = UDim2.new(0, 0, 0, math.floor(floorHeight * t ^ 2.2))
end
task.wait(0.05)
end
end)
task.spawn(function()
while fxAlive and container.Parent do
task.wait(rng:NextNumber(1.6, 4.2))
if not (fxAlive and container.Parent) then
break
end
for _ = 1, rng:NextInteger(2, 4) do
local tint = rng:NextInteger(1, 2) == 1 and Color3.fromRGB(255, 60, 200) or Color3.fromRGB(60, 230, 255)
local strip = solid(
container,
tint,
0.7,
UDim2.new(1, 0, 0, rng:NextInteger(4, 20)),
UDim2.new(rng:NextNumber(-0.04, 0.04), 0, rng:NextNumber(0, 0.95), 0)
)
TweenService:Create(
strip,
TweenInfo.new(0.14, Enum.EasingStyle.Linear),
{ Position = UDim2.new(rng:NextNumber(-0.08, 0.08), 0, strip.Position.Y.Scale, 0), BackgroundTransparency = 1 }
):Play()
task.delay(0.16, function()
strip:Destroy()
end)
end
end
end)
end
local function startWiiFx()
local container, main = makeFxContainer("WiiFX", 24)
if not container then
return
end
fx = container
local width = math.max(main.AbsoluteSize.X, 500)
local height = math.max(main.AbsoluteSize.Y, 340)
fxAlive = true
local gloss = solid(container, Color3.fromRGB(255, 255, 255), 0, UDim2.fromScale(1, 1))
fadeGradient(gloss, 90, { { 0, 0.55 }, { 0.46, 0.8 }, { 0.4601, 1 }, { 1, 1 } })
local hillBack = newCircle(container, 10, Color3.fromRGB(110, 205, 245), 0.84)
hillBack.Size = UDim2.fromOffset(width * 1.7, width * 1.7)
hillBack.Position = UDim2.new(0, -width * 0.35, 1, -height * 0.16)
local hillFront = newCircle(container, 10, Color3.fromRGB(255, 255, 255), 0.62)
hillFront.Size = UDim2.fromOffset(width * 1.9, width * 1.9)
hillFront.Position = UDim2.new(0, -width * 0.55, 1, -height * 0.07)
TweenService:Create(
hillBack,
TweenInfo.new(7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(0, -width * 0.2, 1, -height * 0.18) }
):Play()
TweenService:Create(
hillFront,
TweenInfo.new(9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(0, -width * 0.4, 1, -height * 0.09) }
):Play()
local function spawnOrb()
if not fx then
return
end
local size = rng:NextInteger(18, 56)
local x = rng:NextNumber(0.03, 0.97)
local life = rng:NextNumber(9, 15)
local orb = newCircle(container, size, Color3.fromRGB(170, 225, 250), 0.84)
orb.Position = UDim2.new(x, 0, 1, size)
local orbRim = Instance.new("UIStroke")
orbRim.Color = Color3.fromRGB(120, 200, 240)
orbRim.Thickness = 1
orbRim.Transparency = 0.55
orbRim.Parent = orb
TweenService:Create(
orbRim,
TweenInfo.new(life * 0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, life * 0.6),
{ Transparency = 1 }
):Play()
bubbleCount = bubbleCount + 1
TweenService:Create(
orb,
TweenInfo.new(life * 0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, life * 0.6),
{ BackgroundTransparency = 1 }
):Play()
local rising = TweenService:Create(
orb,
TweenInfo.new(life, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
{ Position = UDim2.new(x, rng:NextInteger(-24, 24), 0.05, 0) }
)
rising.Completed:Connect(function()
bubbleCount = math.max(0, bubbleCount - 1)
orb:Destroy()
end)
rising:Play()
end
local glowFrame = Instance.new("Frame")
glowFrame.BackgroundTransparency = 1
glowFrame.Size = UDim2.new(1, -10, 1, -10)
glowFrame.Position = UDim2.fromOffset(5, 5)
glowFrame.Parent = container
local glowCorner = Instance.new("UICorner")
glowCorner.CornerRadius = UDim.new(0, 20)
glowCorner.Parent = glowFrame
local glowStroke = Instance.new("UIStroke")
glowStroke.Color = Color3.fromRGB(110, 205, 245)
glowStroke.Thickness = 2
glowStroke.Transparency = 0.5
glowStroke.Parent = glowFrame
TweenService:Create(
glowStroke,
TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Transparency = 0.88 }
):Play()
local sweep = solid(container, Color3.fromRGB(255, 255, 255), 0, UDim2.new(0, 110, 1.8, 0), UDim2.new(-0.3, 0, -0.4, 0))
sweep.Rotation = 18
fadeGradient(sweep, 0, { { 0, 1 }, { 0.5, 0.7 }, { 1, 1 } })
task.spawn(function()
while fxAlive and container.Parent do
task.wait(rng:NextNumber(4, 7))
if not (fxAlive and container.Parent) then
break
end
TweenService:Create(
sweep,
TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
{ Position = UDim2.new(1.2, 0, -0.4, 0) }
):Play()
task.wait(1.7)
sweep.Position = UDim2.new(-0.3, 0, -0.4, 0)
end
end)
local function sparkle()
local holder = Instance.new("Frame")
holder.BackgroundTransparency = 1
holder.AnchorPoint = Vector2.new(0.5, 0.5)
holder.Size = UDim2.fromOffset(16, 16)
holder.Parent = container
local arms = {}
for index = 1, 2 do
local arm = solid(holder, Color3.fromRGB(90, 196, 242), 1, index == 1 and UDim2.new(1, 0, 0, 2) or UDim2.new(0, 2, 1, 0))
arm.AnchorPoint = Vector2.new(0.5, 0.5)
arm.Position = UDim2.fromScale(0.5, 0.5)
local armCorner = Instance.new("UICorner")
armCorner.CornerRadius = UDim.new(1, 0)
armCorner.Parent = arm
arms[index] = arm
end
task.spawn(function()
task.wait(rng:NextNumber(0, 3))
while fxAlive and container.Parent do
holder.Position = UDim2.new(rng:NextNumber(0.05, 0.95), 0, rng:NextNumber(0.06, 0.7), 0)
holder.Rotation = 0
for _, arm in ipairs(arms) do
TweenService:Create(arm, TweenInfo.new(0.5), { BackgroundTransparency = 0.1 }):Play()
end
TweenService:Create(holder, TweenInfo.new(1.3, Enum.EasingStyle.Sine), { Rotation = 90 }):Play()
task.wait(0.8)
for _, arm in ipairs(arms) do
TweenService:Create(arm, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
end
task.wait(rng:NextNumber(1.2, 3.8))
end
end)
end
for _ = 1, 6 do
sparkle()
end
connectRipples(main, container, Color3.fromRGB(0, 166, 226))
if UserInputService.MouseEnabled then
local pointer = Instance.new("Frame")
pointer.BackgroundTransparency = 1
pointer.AnchorPoint = Vector2.new(0.5, 0.5)
pointer.Size = UDim2.fromOffset(34, 34)
pointer.Visible = false
pointer.Parent = container
local pointerCorner = Instance.new("UICorner")
pointerCorner.CornerRadius = UDim.new(1, 0)
pointerCorner.Parent = pointer
local pointerRing = Instance.new("UIStroke")
pointerRing.Color = Color3.fromRGB(0, 166, 226)
pointerRing.Thickness = 2
pointerRing.Transparency = 0.3
pointerRing.Parent = pointer
local dot = newCircle(pointer, 6, Color3.fromRGB(0, 166, 226), 0.2)
dot.AnchorPoint = Vector2.new(0.5, 0.5)
dot.Position = UDim2.fromScale(0.5, 0.5)
local smooth = nil
table.insert(
fxConnections,
RunService.Heartbeat:Connect(function()
local relative = toWindowSpace(main, UserInputService:GetMouseLocation())
local inside = relative.X >= 0
and relative.Y >= 0
and relative.X <= main.AbsoluteSize.X
and relative.Y <= main.AbsoluteSize.Y
pointer.Visible = inside
if inside then
smooth = smooth and smooth:Lerp(relative, 0.35) or relative
pointer.Position = UDim2.fromOffset(smooth.X, smooth.Y)
end
end)
)
end
bubbleCount = 0
fxAlive = true
task.spawn(function()
while fxAlive and container.Parent do
if bubbleCount < 9 then
pcall(spawnOrb)
end
task.wait(rng:NextNumber(0.9, 1.8))
end
end)
end
local function startRelaxFx()
local container, main = makeFxContainer("RelaxFX", 18)
if not container then
return
end
fx = container
fxAlive = true
local tint = solid(container, Color3.fromRGB(70, 90, 190), 0, UDim2.fromScale(1, 1))
fadeGradient(tint, 90, { { 0, 0.94 }, { 1, 0.9 } })
local auroraColors = {
{ Color3.fromRGB(60, 220, 190), Color3.fromRGB(150, 110, 240) },
{ Color3.fromRGB(110, 140, 255), Color3.fromRGB(60, 220, 190) },
{ Color3.fromRGB(170, 110, 240), Color3.fromRGB(80, 190, 250) },
}
for index = 1, 3 do
local band = solid(
container,
Color3.fromRGB(255, 255, 255),
0,
UDim2.new(1.7, 0, 0, 56 + index * 10),
UDim2.new(-0.35, 0, 0.06 + index * 0.24, 0)
)
band.Rotation = -10
local gradient = Instance.new("UIGradient")
gradient.Rotation = 0
gradient.Color = ColorSequence.new(auroraColors[index][1], auroraColors[index][2])
gradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.3, 0.93),
NumberSequenceKeypoint.new(0.7, 0.93),
NumberSequenceKeypoint.new(1, 1),
})
gradient.Parent = band
TweenService:Create(
band,
TweenInfo.new(11 + index * 3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(-0.12, 0, 0.1 + index * 0.24, 0) }
):Play()
TweenService:Create(
gradient,
TweenInfo.new(7 + index, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Offset = Vector2.new(0.2, 0) }
):Play()
end
for _ = 1, 18 do
local star = newCircle(container, rng:NextInteger(2, 3), Color3.fromRGB(225, 232, 255), 0.85)
star.Position = UDim2.new(rng:NextNumber(0.02, 0.98), 0, rng:NextNumber(0.02, 0.9), 0)
TweenService:Create(
star,
TweenInfo.new(rng:NextNumber(1.6, 4.2), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ BackgroundTransparency = 0.25 }
):Play()
end
local halo = newCircle(container, 96, Color3.fromRGB(210, 220, 255), 0.95)
halo.Position = UDim2.new(1, -86, 0, -14)
TweenService:Create(
halo,
TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ BackgroundTransparency = 0.9 }
):Play()
local moon = newCircle(container, 40, Color3.fromRGB(236, 240, 255), 0.82)
moon.Position = UDim2.new(1, -58, 0, 14)
local moonRim = Instance.new("UIStroke")
moonRim.Color = Color3.fromRGB(200, 210, 255)
moonRim.Thickness = 1
moonRim.Transparency = 0.85
moonRim.Parent = moon
task.spawn(function()
while fxAlive and container.Parent do
task.wait(rng:NextNumber(9, 15))
if not (fxAlive and container.Parent) then
break
end
local startX = rng:NextNumber(0.1, 0.5)
local startY = rng:NextNumber(0.04, 0.3)
local streak = solid(container, Color3.fromRGB(255, 255, 255), 0, UDim2.fromOffset(70, 2), UDim2.new(startX, 0, startY, 0))
streak.Rotation = 25
fadeGradient(streak, 0, { { 0, 1 }, { 1, 0.1 } })
TweenService:Create(
streak,
TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{ Position = UDim2.new(startX + 0.28, 0, startY + 0.2, 0), BackgroundTransparency = 1 }
):Play()
task.delay(1, function()
streak:Destroy()
end)
end
end)
connectRipples(main, container, Color3.fromRGB(170, 185, 255))
end
local function startCafeFx()
local container, main = makeFxContainer("CafeFX", 14)
if not container then
return
end
fx = container
fxAlive = true
local width = math.max(main.AbsoluteSize.X, 500)
local height = math.max(main.AbsoluteSize.Y, 340)
local wash = solid(container, Color3.fromRGB(255, 170, 80), 0, UDim2.fromScale(1, 1))
fadeGradient(wash, 90, { { 0, 0.97 }, { 1, 0.9 } })
local lampSize = math.floor(width * 1.3)
local lamp = newCircle(container, lampSize, Color3.fromRGB(255, 196, 120), 0.93)
lamp.Position = UDim2.new(0.5, -lampSize / 2, 0, -math.floor(lampSize * 0.64))
TweenService:Create(
lamp,
TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ BackgroundTransparency = 0.89 }
):Play()
local steamCount = 0
local function spawnSteam()
if not fx then
return
end
local wisp = newCircle(container, 10, Color3.fromRGB(255, 246, 232), 0.8)
wisp.Size = UDim2.fromOffset(9, 24)
local baseX = rng:NextInteger(math.floor(width * 0.08), math.floor(width * 0.92))
wisp.Position = UDim2.fromOffset(baseX, height - 24)
steamCount = steamCount + 1
local lift = rng:NextNumber(2.6, 4)
TweenService:Create(
wisp,
TweenInfo.new(lift, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
{
Position = UDim2.fromOffset(baseX + rng:NextInteger(-14, 14), height - 130),
Size = UDim2.fromOffset(16, 40),
BackgroundTransparency = 1,
}
):Play()
task.delay(lift, function()
steamCount = math.max(0, steamCount - 1)
wisp:Destroy()
end)
end
task.spawn(function()
while fxAlive and container.Parent do
if steamCount < 7 then
pcall(spawnSteam)
end
task.wait(rng:NextNumber(0.5, 0.9))
end
end)
connectRipples(main, container, Color3.fromRGB(255, 214, 160))
end
local function startRealisticFx()
local container, main = makeFxContainer("RealisticFX", 16)
if not container then
return
end
fx = container
fxAlive = true
local width = math.max(main.AbsoluteSize.X, 500)
local height = math.max(main.AbsoluteSize.Y, 340)
local white = Color3.fromRGB(255, 255, 255)
local fog = solid(container, white, 0, UDim2.fromScale(1, 1))
fadeGradient(fog, 45, { { 0, 0.9 }, { 0.5, 0.96 }, { 1, 0.92 } })
local bokehColors = {
Color3.fromRGB(255, 214, 150),
Color3.fromRGB(150, 200, 255),
Color3.fromRGB(255, 180, 190),
}
for index = 1, 8 do
local color = bokehColors[(index - 1) % 3 + 1]
local size = rng:NextInteger(22, 56)
local bokeh = newCircle(container, size, color, 0.92)
local bx = rng:NextNumber(0.04, 0.94)
local by = rng:NextNumber(0.05, 0.9)
bokeh.Position = UDim2.new(bx, 0, by, 0)
local bokehRim = Instance.new("UIStroke")
bokehRim.Color = color
bokehRim.Thickness = 1
bokehRim.Transparency = 0.86
bokehRim.Parent = bokeh
TweenService:Create(
bokeh,
TweenInfo.new(rng:NextNumber(6, 10), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(bx, rng:NextInteger(-16, 16), by, rng:NextInteger(-12, 12)) }
):Play()
end
local beam = solid(container, Color3.fromRGB(255, 240, 210), 0, UDim2.new(0, 180, 1.9, 0), UDim2.new(0.04, 0, -0.45, 0))
beam.Rotation = -24
fadeGradient(beam, 90, { { 0, 0.9 }, { 0.7, 0.96 }, { 1, 1 } })
TweenService:Create(
beam,
TweenInfo.new(16, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(0.1, 0, -0.45, 0) }
):Play()
for _ = 1, 12 do
local size = rng:NextInteger(2, 3)
local mote = newCircle(container, size, Color3.fromRGB(255, 246, 226), 0.5)
local mx = rng:NextNumber(0.04, 0.4)
local my = rng:NextNumber(0.05, 0.85)
mote.Position = UDim2.new(mx, 0, my, 0)
TweenService:Create(
mote,
TweenInfo.new(rng:NextNumber(5, 9), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{
Position = UDim2.new(mx, rng:NextInteger(-22, 22), my, rng:NextInteger(-30, 30)),
BackgroundTransparency = 0.85,
}
):Play()
end
local glare = solid(container, white, 0, UDim2.new(0, 120, 1.9, 0), UDim2.new(0.08, 0, -0.4, 0))
glare.Rotation = 20
fadeGradient(glare, 0, { { 0, 1 }, { 0.45, 0.93 }, { 0.55, 0.93 }, { 1, 1 } })
TweenService:Create(
glare,
TweenInfo.new(14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{ Position = UDim2.new(0.55, 0, -0.4, 0) }
):Play()
local black = Color3.fromRGB(0, 0, 0)
local top = solid(container, black, 0, UDim2.new(1, 0, 0, 60))
fadeGradient(top, 90, { { 0, 0.62 }, { 1, 1 } })
local bottom = solid(container, black, 0, UDim2.new(1, 0, 0, 70), UDim2.new(0, 0, 1, -70))
fadeGradient(bottom, 90, { { 0, 1 }, { 1, 0.55 } })
local left = solid(container, black, 0, UDim2.new(0, 60, 1, 0))
fadeGradient(left, 0, { { 0, 0.66 }, { 1, 1 } })
local right = solid(container, black, 0, UDim2.new(0, 60, 1, 0), UDim2.new(1, -60, 0, 0))
fadeGradient(right, 0, { { 0, 1 }, { 1, 0.66 } })
local dropCount = 0
local function spawnDroplet()
if not container.Parent then
return
end
local size = rng:NextInteger(5, 13)
local x = rng:NextNumber(0.03, 0.97)
local y = rng:NextNumber(0.04, 0.8)
local slides = rng:NextInteger(1, 100) <= 45
local trail = nil
if slides then
trail = solid(container, Color3.fromRGB(205, 226, 244), 0, UDim2.fromOffset(2, 0), UDim2.new(x, math.floor(size / 2) - 1, y, size))
fadeGradient(trail, 90, { { 0, 1 }, { 1, 0.8 } })
end
local drop = newCircle(container, size, Color3.fromRGB(205, 226, 244), 1)
drop.Position = UDim2.new(x, 0, y, 0)
local dropGradient = Instance.new("UIGradient")
dropGradient.Rotation = 90
dropGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.88),
NumberSequenceKeypoint.new(0.55, 0.78),
NumberSequenceKeypoint.new(1, 0.5),
})
dropGradient.Parent = drop
local dropRim = Instance.new("UIStroke")
dropRim.Color = white
dropRim.Thickness = 1
dropRim.Transparency = 1
dropRim.Parent = drop
local shine = newCircle(drop, 3, white, 0.1)
shine.Size = UDim2.fromScale(0.3, 0.3)
shine.Position = UDim2.fromScale(0.2, 0.16)
dropCount = dropCount + 1
TweenService:Create(drop, TweenInfo.new(0.5), { BackgroundTransparency = 0 }):Play()
TweenService:Create(dropRim, TweenInfo.new(0.5), { Transparency = 0.55 }):Play()
local life
if slides then
task.wait(rng:NextNumber(1, 3.5))
if not container.Parent then
return
end
local dist = math.min(rng:NextInteger(40, 120), math.floor(height * (1 - y)) - size)
dist = math.max(dist, 20)
local travel = rng:NextNumber(0.9, 1.6)
TweenService:Create(
drop,
TweenInfo.new(travel, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
{ Position = UDim2.new(x, 0, y, dist) }
):Play()
TweenService:Create(
trail,
TweenInfo.new(travel, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
{ Size = UDim2.fromOffset(2, dist) }
):Play()
life = travel
else
life = rng:NextNumber(6, 12)
end
task.wait(life)
if not container.Parent then
return
end
TweenService:Create(drop, TweenInfo.new(0.6), { BackgroundTransparency = 1 }):Play()
TweenService:Create(dropRim, TweenInfo.new(0.6), { Transparency = 1 }):Play()
TweenService:Create(shine, TweenInfo.new(0.6), { BackgroundTransparency = 1 }):Play()
if trail then
TweenService:Create(trail, TweenInfo.new(0.6), { BackgroundTransparency = 1 }):Play()
end
task.wait(0.65)
dropCount = math.max(0, dropCount - 1)
drop:Destroy()
if trail then
trail:Destroy()
end
end
task.spawn(function()
while fxAlive and container.Parent do
if dropCount < 18 then
task.spawn(function()
pcall(spawnDroplet)
end)
end
task.wait(rng:NextNumber(0.5, 1.2))
end
end)
connectRipples(main, container, Color3.fromRGB(200, 222, 242))
end
local fxBuilders = {}
local function applyThemeNow(name)
local target = themes[name]
if not target or name == currentName then
return
end
local from = themes[currentName]
local map = buildMap(from, target)
local panelKeys = panelKeySet(from)
for _, key in ipairs(libraryKeys) do
Library.Theme[key] = target.colors[key]
end
Library.Settings.Transparency = target.transparency
for _, root in ipairs(getRoots()) do
hookRoot(root)
applyTree(root, map, from, target, panelKeys)
end
for _, card in ipairs(getCards()) do
applyTree(card, map, from, target, panelKeys)
end
currentName = name
stopFx()
local builder = fxBuilders[name]
if builder then
builder()
end
end
local switching = false
local pendingName = nil
local function setTheme(name)
if switching then
pendingName = name
return
end
switching = true
pcall(applyThemeNow, name)
switching = false
if pendingName then
local nextName = pendingName
pendingName = nil
setTheme(nextName)
end
end
Library._onNewGui = function(gui)
if currentName == "Medieval" then
return
end
task.defer(applyNewTree, gui)
task.delay(0.4, applyNewTree, gui)
end
for _, root in ipairs(getRoots()) do
hookRoot(root)
end
local function watchContainer(container)
container.ChildAdded:Connect(function(child)
task.defer(function()
if isThemeRoot(child) then
hookRoot(child)
if currentName ~= "Medieval" then
task.wait(0.1)
applyNewTree(child)
task.delay(0.5, applyNewTree, child)
end
end
end)
end)
end
pcall(function()
watchContainer(CoreGui)
local playerGui = lp:FindFirstChildOfClass("PlayerGui")
if playerGui then
watchContainer(playerGui)
end
end)
Themes67:AddButton({
Name = "Medieval[Default]",
Info = "Dark charcoal panels with dark metal borders and copper accents",
Callback = function()
setTheme("Medieval")
end,
})
Themes67:AddButton({
Name = "Dark Relax",
Info = "Calm deep blue night mode with a slow aurora, twinkling stars, a soft moon and shooting stars",
Callback = function()
setTheme("Relax")
end,
})
Themes67:AddButton({
Name = "Cafeteria",
Info = "Warm espresso and cream colors with a soft lamp glow and rising steam",
Callback = function()
setTheme("Cafeteria")
end,
})

end)
end)
local SkyboxOG
__x(function()
SkyboxOG = OG:AddGroup({
Name = "Skybox🌌",
Info = "Skybox🌌",
Side = "Right"
})
end)
__x(function()
pcall(function()
local AltGroup = NS:AddGroup({
Name = "Alt Manager🤖",
Info = "Control your alts (they must accept the request)",
Side = "Right"
})
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local StarterGui = game:GetService("StarterGui")
local lp = Players.LocalPlayer
local DIR = "LegacyAlts"
pcall(function() if makefolder and not isfolder(DIR) then makefolder(DIR) end end)
local function rd(n) local ok, r = pcall(readfile, DIR .. "/" .. n) return ok and r or nil end
local function wr(n, t) pcall(writefile, DIR .. "/" .. n, t) end
local cfg = {
url = "https://altmanager.system-7372772.workers.dev",
secret = rd("secret.txt"),
}
local httpReq = (syn and syn.request) or http_request or request
local function toast(t)
pcall(function()
StarterGui:SetCore("SendNotification", {Title = "Alt Manager", Text = tostring(t), Duration = 4})
end)
end
local function api(path, body)
if not httpReq then return nil, "your executor has no request function" end
local ok, res = pcall(httpReq, {
Url = cfg.url .. path, Method = "POST",
Headers = {["Content-Type"] = "application/json"},
Body = HttpService:JSONEncode(body or {}),
})
if not ok or not res then return nil, "no response" end
local data
pcall(function() data = HttpService:JSONDecode(res.Body) end)
if res.StatusCode >= 400 then return nil, (data and data.error) or tostring(res.StatusCode) end
return data
end
local function me(extra)
extra = extra or {}
extra.user = lp.Name
extra.from = extra.from or lp.Name
extra.secret = cfg.secret
return extra
end
local function hrp(plr)
local c = (plr or lp).Character
return c and c:FindFirstChild("HumanoidRootPart")
end
local function findPlayer(name)
name = tostring(name or ""):lower()
if name == "" then return nil end
for _, p in ipairs(Players:GetPlayers()) do
if p.Name:lower() == name or p.DisplayName:lower() == name then return p end
end
for _, p in ipairs(Players:GetPlayers()) do
if p.Name:lower():sub(1, #name) == name then return p end
end
end
local function findTime()
local ls = lp:FindFirstChild("leaderstats")
if not ls then return nil end
for _, v in ipairs(ls:GetChildren()) do
if v.Name:lower() == "time" and (v:IsA("IntValue") or v:IsA("NumberValue")) then
return v
end
end
end
local H = {}
local trailToken, donateToken = 0, 0
H.tp = function(a, from)
local t = findPlayer(a.target) or findPlayer(from)
local r, tr = hrp(), t and hrp(t)
if r and tr then r.CFrame = tr.CFrame * CFrame.new(0, 0, -3) end
end
H.bring = function(a, from)
local c = findPlayer(from)
local r, tr = hrp(), c and hrp(c)
if r and tr then
local ang = (tonumber(a.i) or 1) * 1.1
r.CFrame = tr.CFrame * CFrame.new(math.cos(ang) * 5, 0, math.sin(ang) * 5)
end
end
local DANCE_R15, DANCE_R6 = "rbxassetid://507776043", "rbxassetid://182436842"
local function slide(r, goal)
if (r.Position - goal.Position).Magnitude > 70 then
r.CFrame = goal
else
game:GetService("TweenService"):Create(r, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {CFrame = goal}):Play()
end
end
H.trail = function(a)
trailToken += 1
local tok = trailToken
if not a.on then return end
task.spawn(function()
while tok == trailToken do
local t = findPlayer(a.target)
local tr, r = t and hrp(t), hrp()
if tr and r then slide(r, tr.CFrame * CFrame.new(0, 0, 3.5)) end
task.wait(0.15)
end
end)
end
H.traildance = function(a)
trailToken += 1
local tok = trailToken
if not a.on then return end
task.spawn(function()
local track, char
while tok == trailToken do
local c = lp.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
if h and c ~= char then
char = c
if track then pcall(function() track:Stop() end) end
track = nil
pcall(function()
local an = h:FindFirstChildOfClass("Animator") or h:WaitForChild("Animator", 3)
local anim = Instance.new("Animation")
anim.AnimationId = h.RigType == Enum.HumanoidRigType.R15 and DANCE_R15 or DANCE_R6
track = an:LoadAnimation(anim)
track.Looped = true
track.Priority = Enum.AnimationPriority.Action
track:Play()
end)
if not track then
pcall(function() TextChatService.TextChannels.RBXGeneral:SendAsync("/e dance2") end)
end
end
if track and not track.IsPlaying then pcall(function() track:Play() end) end
local t = findPlayer(a.target)
local tr, r = t and hrp(t), hrp()
if tr and r then slide(r, tr.CFrame * CFrame.new(0, 0, 3.5)) end
task.wait(0.15)
end
if track then pcall(function() track:Stop() end) end
end)
end
H.donate = function(a)
donateToken += 1
local tok = donateToken
if not a.on then return end
task.spawn(function()
local amount = tonumber(a.amount) or 40
while tok == donateToken do
local tv = findTime()
if tv and tv.Value >= amount then
pcall(function()
TextChatService.TextChannels.RBXGeneral:SendAsync(";donate " .. (tostring(a.player):gsub("_", ".")) .. " " .. amount)
end)
task.wait(3)
else
task.wait(0.4)
end
end
end)
end
local OPT
local OPT_CLASSES = {
ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true,
Highlight = true, Decal = true, Texture = true, PointLight = true, SpotLight = true, SurfaceLight = true
}
local function optSkip(d)
local bk = workspace:FindFirstChild("Bricks")
if bk and d:IsDescendantOf(bk) then return true end
return lp.Character and d:IsDescendantOf(lp.Character)
end
local function optimizeOff()
local o = OPT
if not o then return end
OPT = nil
if o.conn then o.conn:Disconnect() end
pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(true) end)
if setfpscap then pcall(setfpscap, o.fps or 60) end
pcall(function() settings().Rendering.QualityLevel = o.quality end)
pcall(function() game:GetService("Lighting").GlobalShadows = o.shadows end)
for e, v in pairs(o.effects) do pcall(function() e.Enabled = v end) end
pcall(function()
local T = workspace.Terrain
T.Decoration, T.WaterWaveSize, T.WaterWaveSpeed = o.terrain[1], o.terrain[2], o.terrain[3]
end)
pcall(function() UserSettings():GetService("UserGameSettings").MasterVolume = o.vol end)
if o.gui then pcall(function() o.gui:Destroy() end) end
task.spawn(function()
for i = #o.removed, 1, -1 do
local r = o.removed[i]
pcall(function() r[1].Parent = r[2] end)
if i % 300 == 0 then task.wait() end
end
end)
end
H.optimize = function(a)
if not a.on then optimizeOff() return end
if OPT then return end
local o = {removed = {}, effects = {}, terrain = {true, 0, 0}, shadows = true, vol = 1}
OPT = o
local Lighting = game:GetService("Lighting")
pcall(function() o.quality = settings().Rendering.QualityLevel end)
o.fps = (getfpscap and getfpscap()) or 60
pcall(function()
local gui = Instance.new("ScreenGui")
gui.Name = "AltOptimize"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 1000000
gui.Parent = game:GetService("CoreGui")
local f = Instance.new("Frame")
f.Size = UDim2.new(1, 0, 1, 0)
f.BackgroundColor3 = Color3.new(0, 0, 0)
f.BorderSizePixel = 0
f.Parent = gui
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, 0, 0, 40)
l.Position = UDim2.new(0, 0, 0.5, -20)
l.BackgroundTransparency = 1
l.Text = "Alt optimized 💤"
l.TextColor3 = Color3.fromRGB(110, 110, 110)
l.Font = Enum.Font.Garamond
l.TextSize = 22
l.Parent = f
local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 70, 0, 26)
b.Position = UDim2.new(0, 8, 1, -34)
b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
b.TextColor3 = Color3.fromRGB(150, 150, 150)
b.Font = Enum.Font.Garamond
b.TextSize = 15
b.Text = "Restore"
b.BorderSizePixel = 0
b.Parent = f
b.MouseButton1Click:Connect(optimizeOff)
o.gui = gui
end)
pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(false) end)
if setfpscap then pcall(setfpscap, 15) end
pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
pcall(function()
o.shadows = Lighting.GlobalShadows
Lighting.GlobalShadows = false
for _, e in ipairs(Lighting:GetChildren()) do
if e:IsA("PostEffect") then
o.effects[e] = e.Enabled
e.Enabled = false
end
end
end)
pcall(function()
local T = workspace.Terrain
o.terrain = {T.Decoration, T.WaterWaveSize, T.WaterWaveSpeed}
T.Decoration, T.WaterWaveSize, T.WaterWaveSpeed = false, 0, 0
end)
pcall(function()
local g = UserSettings():GetService("UserGameSettings")
o.vol = g.MasterVolume
g.MasterVolume = 0
end)
o.conn = workspace.DescendantAdded:Connect(function(d)
if OPT_CLASSES[d.ClassName] then
task.defer(function()
if OPT == o and not optSkip(d) then
o.removed[#o.removed + 1] = {d, d.Parent}
pcall(function() d.Parent = nil end)
end
end)
end
end)
task.spawn(function()
local n = 0
for _, d in ipairs(workspace:GetDescendants()) do
if OPT ~= o then return end
if OPT_CLASSES[d.ClassName] and not optSkip(d) then
o.removed[#o.removed + 1] = {d, d.Parent}
pcall(function() d.Parent = nil end)
end
n += 1
if n % 400 == 0 then task.wait() end
end
end)
end
H.coopcanvas = function(a)
local C = _G.AltCoop
if C and C.canvasStart then C.canvasStart(a) end
end
local buildBuf = {}
H.coopbuilddata = function(a)
local buf = buildBuf[a.job]
if a.idx == 1 or not buf then
buf = {settings = a.settings, bricks = {}}
buildBuf[a.job] = buf
end
for _, b in ipairs(a.bricks or {}) do
buf.bricks[#buf.bricks + 1] = b
end
if a.idx == a.total then
buildBuf[a.job] = nil
local C = _G.AltCoop
if C and C.buildData then C.buildData(buf.settings or {}, buf.bricks) end
end
end
H.coopstop = function()
local C = _G.AltCoop
if C then
pcall(C.canvasStop)
pcall(C.buildStop)
end
end
H.joinme = function(a)
local placeId = tonumber(a.placeId)
local jobId = a.jobId
if not placeId or not jobId or jobId == "" then
return
end
if game.PlaceId == placeId and game.JobId == jobId then
toast("Already in that server")
return
end
toast("Joining the controller's server...")
pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(placeId, jobId, lp)
end)
end
H.stop = function()
trailToken += 1
donateToken += 1
H.coopstop()
end
local shown = {}
local TweenService = game:GetService("TweenService")
local handled = {}
local function prompt(from, id)
local key = tostring(id or from)
if shown[from] or handled[key] then return end
shown[from] = true
local T = Library.Theme
local S = Library._style
local gui = Instance.new("ScreenGui")
gui.Name = "AltRequest"
gui.ResetOnSpawn = false
gui.DisplayOrder = 50
gui:SetAttribute("LegacySkin", true)
gui.Parent = game:GetService("CoreGui")
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0)
f.Position = UDim2.new(0.5, 0, 0.15, 0)
f.Size = UDim2.new(0, 0, 0, 0)
f.BackgroundColor3 = T.Background
f.BackgroundTransparency = Library.Settings.Transparency
f.BorderSizePixel = 0
f.ClipsDescendants = true
f.Parent = gui
local fc = Instance.new("UICorner")
fc.CornerRadius = UDim.new(0, Library.Settings.CornerRadius)
fc.Parent = f
S.stroke(f, T.Border, 2)
S.surfaceGradient(f)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 24)
title.Position = UDim2.new(0, 10, 0, 8)
title.BackgroundTransparency = 1
title.Text = "Alt Manager🤖"
title.TextColor3 = T.Text
title.Font = Enum.Font.Garamond
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = f
local msg = Instance.new("TextLabel")
msg.Size = UDim2.new(1, -20, 0, 40)
msg.Position = UDim2.new(0, 10, 0, 36)
msg.BackgroundTransparency = 1
msg.TextWrapped = true
msg.Text = from .. " wants to control this account. Accept?"
msg.TextColor3 = T.SubText
msg.Font = Enum.Font.Garamond
msg.TextSize = 15
msg.TextXAlignment = Enum.TextXAlignment.Left
msg.TextYAlignment = Enum.TextYAlignment.Top
msg.Parent = f
local closing = false
local function close(acc)
if closing then return end
closing = true
handled[key] = true
local _, err = api("/respond", me({from = from, accept = acc}))
toast(err and ("Error: " .. tostring(err)) or (acc and ("Accepted: " .. from) or ("Declined: " .. from)))
shown[from] = nil
local tw = TweenService:Create(f, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
tw.Completed:Connect(function() gui:Destroy() end)
tw:Play()
end
local function btn(txt, x, color, acc)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0.5, -15, 0, 34)
b.Position = UDim2.new(x, x == 0 and 10 or 5, 1, -44)
b.BackgroundColor3 = color
b.AutoButtonColor = false
b.BorderSizePixel = 0
b.Text = txt
b.TextColor3 = T.Text
b.Font = Enum.Font.Garamond
b.TextSize = 16
b.Parent = f
local bc = Instance.new("UICorner")
bc.CornerRadius = UDim.new(0, 10)
bc.Parent = b
S.stroke(b, T.Border, 1)
S.surfaceGradient(b)
S.innerBevel(b)
b:SetAttribute("SinkDepth", 3)
b.MouseButton1Down:Connect(function() S.sinkPress(b, true, 0.05) end)
b.MouseButton1Up:Connect(function() S.sinkPress(b, false, 0.14) end)
b.MouseLeave:Connect(function() S.sinkPress(b, false, 0.14) end)
b.MouseButton1Click:Connect(function() close(acc) end)
end
btn("Accept", 0, T.Accent, true)
btn("Decline", 0.5, T.Element, false)
TweenService:Create(f, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 300, 0, 130)}):Play()
task.delay(120, function()
if not closing then
closing = true
handled[key] = true
shown[from] = nil
pcall(function() gui:Destroy() end)
end
end)
end
local connected = false
local alts = {}
local function connect()
if connected then return end
if not httpReq then toast("Your executor does not support request") return end
local ok, err = api("/register", {user = lp.Name, secret = cfg.secret})
if not ok then toast("Error: " .. tostring(err)) return false end
if ok.secret then cfg.secret = ok.secret wr("secret.txt", ok.secret) end
connected = true
toast("Connected as " .. lp.Name)
task.spawn(function()
while connected do
local d = api("/poll", me())
if d then
alts = d.alts or {}
_G.AltCoop.altNames = alts
if d.request then prompt(d.request.from, d.request.id) end
for _, c in ipairs(d.cmds or {}) do
local fn = H[c.action]
if fn then pcall(fn, c.args or {}, c.from) end
end
end
task.wait(1.2)
end
end)
return true
end
local function disconnect()
connected = false
H.stop()
H.optimize({on = false})
toast("Disconnected")
end
local function sendAll(action, argsFn)
if #alts == 0 then toast("You have no linked alts") return end
for i, name in ipairs(alts) do
task.spawn(function() api("/cmd", me({to = name, action = action, args = argsFn and argsFn(i, name) or {}})) end)
end
end
local targetAlt, tpTarget, donateAmount = "", "", "40"
local coopSelf = true
_G.AltCoop = _G.AltCoop or {}
_G.AltCoop.useAlts = true
_G.AltCoop.altNames = {}
AltGroup:AddToggle({
Name = "Connect (alt or controller)",
Info = "Turn it on in ALL accounts. Alts will see the accept popup.",
Callback = function(v) if v then connect() else disconnect() end end,
})
AltGroup:AddSection("Link")
AltGroup:AddTextbox({
Placeholder = "Alt username",
Callback = function(t) targetAlt = t end,
})
AltGroup:AddButton({
Name = "Send request to alt",
Callback = function()
if not connected then toast("Connect first") return end
local d, err = api("/request", me({to = targetAlt}))
if err then
toast("Error: " .. tostring(err))
elseif d and d.linked then
toast("Already linked to " .. targetAlt)
else
toast("Request sent to " .. targetAlt)
end
end,
})
AltGroup:AddButton({
Name = "View linked alts",
Callback = function()
toast(#alts > 0 and table.concat(alts, ", ") or "None yet")
end,
})
AltGroup:AddButton({
Name = "Unlink all",
Callback = function()
sendAll("stop")
api("/unlink", me({other = ""}))
alts = {}
_G.AltCoop.altNames = alts
toast("Links removed")
end,
})
AltGroup:AddSection("Controls")
AltGroup:AddTextbox({
Placeholder = "TP: target player (empty = me)",
Callback = function(t) tpTarget = t end,
})
AltGroup:AddButton({
Name = "TP alts",
Callback = function() sendAll("tp", function() return {target = tpTarget} end) end,
})
AltGroup:AddButton({
Name = "Join Me (bring alts into this server)",
Info = "Teleports every linked alt into the exact server you are in right now, no manual joining needed",
Callback = function()
sendAll("joinme", function()
return { placeId = game.PlaceId, jobId = game.JobId }
end)
end,
})
AltGroup:AddButton({
Name = "Copy Join Link (for mobile shortcuts)",
Info = "Copies a roblox:// link that opens this game directly from your phone's home screen or an automation app",
Callback = function()
local link = "roblox://experiences/start?placeId=" .. tostring(game.PlaceId)
pcall(function()
if setclipboard then
setclipboard(link)
end
end)
toast("Copied: " .. link)
end,
})
AltGroup:AddButton({
Name = "Bring (bring alts to me)",
Callback = function() sendAll("bring", function(i) return {i = i} end) end,
})
AltGroup:AddToggle({
Name = "Trail (alt train)",
Info = "Each alt follows the previous one; the first follows you",
Callback = function(v)
sendAll("trail", function(i)
return {on = v, target = i == 1 and lp.Name or alts[i - 1]}
end)
end,
})
AltGroup:AddToggle({
Name = "Trail Dance (/e dance2)",
Info = "Alts slide to you with a tween while playing the dance2 emote",
Callback = function(v)
sendAll("traildance", function(i)
return {on = v, target = i == 1 and lp.Name or alts[i - 1]}
end)
end,
})
AltGroup:AddSection("Auto Donate")
AltGroup:AddTextbox({
Placeholder = "Time amount (e.g. 40)",
Default = "40",
Callback = function(t) donateAmount = t end,
})
AltGroup:AddToggle({
Name = "Auto Donate (;donate to me)",
Info = "Each alt donates the amount to you when its leaderboard Time reaches that number",
Callback = function(v)
sendAll("donate", function()
return {on = v, player = lp.Name, amount = tonumber(donateAmount) or 40}
end)
end,
})
AltGroup:AddSection("Performance")
AltGroup:AddToggle({
Name = "Optimize alts",
Info = "Alts only: black screen, 3D rendering off, low FPS cap, decorations removed from workspace. Turn off to restore everything",
Callback = function(v)
sendAll("optimize", function() return {on = v} end)
end,
})
AltGroup:AddSection("Co-op Mode")
AltGroup:AddToggle({
Name = "Include me in co-op",
Info = "ON: you also build your own part. OFF: only the alts build",
Default = true,
Callback = function(v) coopSelf = v end,
})
local function participants()
local list = {}
if coopSelf then list[#list + 1] = "me" end
for _, n in ipairs(alts) do list[#list + 1] = n end
return list
end
AltGroup:AddToggle({
Name = "Use alts' bricks in canvas",
Info = "The canvas (paint, text, etc.) also takes the bricks your linked alts placed",
Default = true,
Callback = function(v)
_G.AltCoop.useAlts = v
local P = _G.CanvasPaint
if P and P.rescan and not P.painting then pcall(P.rescan) end
end,
})
AltGroup:AddButton({
Name = "Refresh canvas bricks",
Info = "Rescans the canvas including your alts' bricks",
Callback = function()
local P = _G.CanvasPaint
if P and P.rescan and not P.painting then pcall(P.rescan) end
end,
})
AltGroup:AddButton({
Name = "Co-op Canvas",
Info = "Splits the canvas into column strips and every account builds one. Set size and options in the Canvas group first",
Callback = function()
local C = _G.AltCoop
local info = C and C.canvasInfo and C.canvasInfo()
local r = hrp()
local list = participants()
if not info or not r then toast("Canvas not ready") return end
if #list == 0 then toast("No participants") return end
local o = r.Position
local cy = o.Y + (info.H - 1) / 2
local N = #list
if not coopSelf then
C.canvasPrepare({W = info.W, H = info.H, axis = info.axis, mode = info.mode, cx = o.X, cy = cy, cz = o.Z})
end
task.spawn(function()
for _ = 1, 45 do
task.wait(4)
local P = _G.CanvasPaint
if P and P.rescan and not P.painting then pcall(P.rescan) end
end
end)
for k, who in ipairs(list) do
local x0 = math.floor((k - 1) * info.W / N)
local x1 = math.floor(k * info.W / N) - 1
if x1 >= x0 then
local a = {
W = info.W, H = info.H, chunks = info.chunks, fast = info.fast,
axis = info.axis, mode = info.mode,
cx = o.X, cy = cy, cz = o.Z, x0 = x0, x1 = x1
}
if who == "me" then
C.canvasStart(a)
else
task.spawn(api, "/cmd", me({to = who, action = "coopcanvas", args = a}))
end
end
end
end,
})
AltGroup:AddButton({
Name = "Co-op Auto Build",
Info = "Splits the selected build between all accounts. Alts don't need the file: you send each one its part",
Callback = function()
local C = _G.AltCoop
local info = C and C.buildInfo and C.buildInfo()
local list = participants()
if not info or not info.name or info.name == "" then toast("Select a build first") return end
if #list == 0 then toast("No participants") return end
local slices = C.buildSlices(info.name, #list)
if not slices then toast("Build file not found: " .. info.name) return end
local job = lp.Name .. tostring(os.clock())
for k, who in ipairs(list) do
local slice = slices[k]
if who == "me" then
C.buildData(info, slice)
else
task.spawn(function()
local per = 800
local total = math.max(1, math.ceil(#slice / per))
for idx = 1, total do
local part = {}
for i = (idx - 1) * per + 1, math.min(idx * per, #slice) do
part[#part + 1] = slice[i]
end
local _, err = api("/cmd", me({
to = who,
action = "coopbuilddata",
args = {job = job, idx = idx, total = total, settings = idx == 1 and info or nil, bricks = part}
}))
if err then toast("Send failed to " .. who .. ": " .. tostring(err)) return end
task.wait(0.2)
end
end)
end
end
end,
})
AltGroup:AddButton({
Name = "Stop Co-op",
Callback = function()
sendAll("coopstop")
H.coopstop()
end,
})
AltGroup:AddButton({
Name = "Stop everything on alts",
Callback = function() sendAll("stop") end,
})
end)
end)
__x(function()
Main67:AddButton({
Name = "Spawn a Shadow block Bug Glitch",
Info = "Spawns a black shadow block that makes the brightness glitch for players on max graphics",
Callback = function()
Library.SafeLoad("https://pastebin.com/raw/Rp8uLNQi")
end
})
end)
__x(function()
Main67:AddButton({
Name = "/Kick command",
Info = "Kick people using the crash method, needs bkit and enlighten",
Callback = function()
local Players=game:GetService("Players")
local TextChatService=game:GetService("TextChatService")
local StarterGui=game:GetService("StarterGui")
local player=Players.LocalPlayer
local char=player.Character or player.CharacterAdded:Wait()
local humanoid=char:WaitForChild("Humanoid", 6)
local root=char:WaitForChild("HumanoidRootPart", 6)
if not (humanoid and root) then return end
local function equip(name)
local tool=player.Backpack:FindFirstChild(name)
if tool then
tool.Parent=char
task.wait(.2)
end
end
local function unequip()
humanoid:UnequipTools()
task.wait(.2)
end
local function chat(msg)
if TextChatService.ChatVersion==Enum.ChatVersion.TextChatService then
TextChatService.TextChannels.RBXGeneral:SendAsync(msg)
else
game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg,"All")
end
end
local function notify()
StarterGui:SetCore("SendNotification",{
Title="Completed!",
Text="process sucefully completed, now, use /Kick [username] to kick ppl",
Duration=3
})
end
equip("The Arkenstone")
task.wait(.3)
chat(";Freeze me")
task.wait(1)
chat(";Glitch me")
task.wait(1)
equip("Build")
local buildEvent=safeChain(char, "Build", "Script", "Event")
if not buildEvent then return end
local buildPos=root.Position+Vector3.new(0,-3,0)
buildEvent:FireServer(
workspace.Terrain,
Enum.NormalId.Top,
buildPos,
"normal"
)
task.wait(.5)
local brick
for i=1,50 do
local folder=workspace:FindFirstChild("Cubes") or workspace:FindFirstChild("Bricks")
if folder then
local myFolder=folder:FindFirstChild(player.Name)
if myFolder then
for _,v in ipairs(myFolder:GetChildren()) do
if v:IsA("BasePart") and (v.Position-buildPos).Magnitude<8 then
brick=v
break
end
end
end
end
if brick then
break
end
task.wait(.1)
end
if not brick then
return
end
unequip()
equip("Shape")
local shapeEvent=safeChain(char, "Shape", "Script", "Event")
if not shapeEvent then return end
local function grow(face)
for i=1,8 do
shapeEvent:FireServer(
brick,
face,
brick.Position,
"increase"
)
task.wait(.05)
end
end
grow(Enum.NormalId.Front)
task.wait(.3)
grow(Enum.NormalId.Left)
task.wait(.3)
grow(Enum.NormalId.Bottom)
task.wait(1)
unequip()
equip("Paint")
local paintEvent=safeChain(char, "Paint", "Script", "Event")
if not paintEvent then return end
local spam=string.rep("🥚",500)
for _,side in ipairs({
Enum.NormalId.Top,
Enum.NormalId.Bottom,
Enum.NormalId.Front,
Enum.NormalId.Back,
Enum.NormalId.Left,
Enum.NormalId.Right
}) do
paintEvent:FireServer(
brick,
side,
brick.Position,
"both",
nil,
"spray",
spam
)
task.wait(.5)
end
task.wait(1)
paintEvent:FireServer(
brick,
Enum.NormalId.Top,
brick.Position,
"both",
nil,
"collide",
""
)
task.wait(1)
unequip()
equip("Build")
local buildLoopEvent=safeChain(char, "Build", "Script", "Event")
if not buildLoopEvent then return end
local start=os.clock()
while os.clock()-start<30 and brick and brick.Parent do
buildLoopEvent:FireServer(
brick,
Enum.NormalId.Top,
brick.Position,
"normal"
)
task.wait(.05)
end
task.wait(1)
unequip()
equip("The Arkenstone")
task.wait(.3)
chat(";unfreeze me")
task.wait(1)
chat(";tospawn me")
task.wait(1)
notify()
player.Chatted:Connect(function(msg)
local args=msg:split(" ")
if args[1] and args[1]:lower()=="/kick" and args[2] then
equip("The Arkenstone")
task.wait(.3)
chat(";freeze "..args[2])
task.wait(1)
chat(";glitch "..args[2])
task.wait(1)
chat(";blind "..args[2])
task.wait(1)
chat(";mute "..args[2])
end
end)
end
})
end)
__x(function()
Anti67:AddButton({
Name = "Anti Crash Machine Lag",
Info = "Removes overlapping bricks to reduce crash machine lag",
Callback = function()
local folder = workspace:FindFirstChild("Cubes") or workspace:WaitForChild("Bricks", 6)
if not folder then return end
local isOgFolder = folder.Name == "Cubes"
local pieceName = isOgFolder and "Cube" or "Brick"
local function getOverlap(a, b)
local ap, as = a.Position, a.Size
local bp, bs = b.Position, b.Size
return math.abs(ap.X - bp.X) < (as.X + bs.X) / 2
and math.abs(ap.Y - bp.Y) < (as.Y + bs.Y) / 2
and math.abs(ap.Z - bp.Z) < (as.Z + bs.Z) / 2
end
while task.wait(0.5) do
local bricks = {}
for _, v in ipairs(folder:GetDescendants()) do
if v:IsA("BasePart") and v.Name == pieceName and not v.CanCollide then
table.insert(bricks, v)
end
end
local removed = {}
for i = 1, #bricks do
local a = bricks[i]
if a.Parent and not removed[a] then
for j = i + 1, #bricks do
local b = bricks[j]
if b.Parent and not removed[b] and getOverlap(a, b) then
removed[b] = true
b:Destroy()
end
end
end
end
end
end
})
end)
__x(function()
CM67:AddButton({
Name = "Crash machine with bkit v2",
Info = "Crash machine with bkit v2",
Callback = function()
local Players=game:GetService("Players")
local UserInputService=game:GetService("UserInputService")
local StarterGui=game:GetService("StarterGui")
local player=Players.LocalPlayer
local mouse=player:GetMouse()
_G.Stop=false
_G.SelectedBrick=nil
_G.Confirmed=false
_G.BrickCount=0
local function notify()
StarterGui:SetCore("SendNotification",{
Title="ERROR",
Text="The brick needs to have no collide",
Duration=3
})
end
local gui=Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.ResetOnSpawn=false
gui.Parent=player:WaitForChild("PlayerGui", 6)
local frame=Instance.new("Frame")
frame.Size=UDim2.new(0,420,0,220)
frame.Position=UDim2.new(0.5,-210,0.5,-110)
frame.BackgroundColor3=Color3.fromRGB(20,20,20)
frame.BorderSizePixel=0
frame.Parent=gui
local corner=Instance.new("UICorner")
corner.CornerRadius=UDim.new(0,10)
corner.Parent=frame
local stroke=Instance.new("UIStroke")
stroke.Thickness=2
stroke.Color=Color3.new(0,0,0)
stroke.Transparency=0.4
stroke.Parent=frame
local title=Instance.new("TextLabel")
title.Size=UDim2.new(0.7,0,0,28)
title.Position=UDim2.new(0,10,0,0)
title.BackgroundTransparency=1
title.Text="CRASH MACHINE BRICKS"
title.TextColor3=Color3.new(1,1,1)
title.Font=Enum.Font.Code
title.TextSize=16
title.TextXAlignment=Enum.TextXAlignment.Left
title.Parent=frame
local count=Instance.new("TextLabel")
count.Size=UDim2.new(0.3,-10,0,28)
count.Position=UDim2.new(0.7,0,0,0)
count.BackgroundTransparency=1
count.Text="Bricks: 0"
count.TextColor3=Color3.new(1,1,1)
count.Font=Enum.Font.Code
count.TextSize=14
count.TextXAlignment=Enum.TextXAlignment.Right
count.Parent=frame
local function button(t,y)
local b=Instance.new("TextButton")
b.Size=UDim2.new(1,-20,0,45)
b.Position=UDim2.new(0,10,0,y)
b.BackgroundColor3=Color3.fromRGB(25,25,25)
b.TextColor3=Color3.new(1,1,1)
b.Text=t
b.Font=Enum.Font.Code
b.TextSize=14
b.BorderSizePixel=0
b.Parent=frame
local c=Instance.new("UICorner")
c.CornerRadius=UDim.new(0,6)
c.Parent=b
return b
end
local selectBtn=button("Select",40)
local confirmBtn=button("Confirm",90)
local cancelBtn=button("Cancel",140)
local outline=Instance.new("SelectionBox")
outline.Color3=Color3.fromRGB(170,0,255)
outline.LineThickness=.05
outline.Parent=workspace
local selecting=false
selectBtn.MouseButton1Click:Connect(function()
selecting=true
end)
cancelBtn.MouseButton1Click:Connect(function()
selecting=false
_G.SelectedBrick=nil
_G.Confirmed=false
_G.Stop=true
_G.BrickCount=0
count.Text="Bricks: 0"
outline.Adornee=nil
end)
confirmBtn.MouseButton1Click:Connect(function()
if _G.SelectedBrick then
if _G.SelectedBrick.CanCollide then
notify()
return
end
_G.Confirmed=true
selecting=false
outline.Adornee=nil
end
end)
mouse.Button1Down:Connect(function()
if selecting then
local t=mouse.Target
if t and t:IsA("BasePart") and t.Name=="Brick" then
if t.CanCollide then
notify()
return
end
_G.SelectedBrick=t
outline.Adornee=t
end
end
end)
local function equip(name)
local char=player.Character or player.CharacterAdded:Wait()
local tool=player.Backpack:FindFirstChild(name)
if tool then
tool.Parent=char
end
end
local spam=string.rep("🥚",500)
local function paint(brick)
equip("Paint")
task.wait(.2)
local char=player.Character or player.CharacterAdded:Wait()
local event=safeChain(char, "Paint", "Script", "Event")
if not event then return end
for _,side in ipairs({
Enum.NormalId.Top,
Enum.NormalId.Bottom,
Enum.NormalId.Front,
Enum.NormalId.Back,
Enum.NormalId.Left,
Enum.NormalId.Right
}) do
event:FireServer(
brick,
side,
brick.Position,
"both",
nil,
"spray",
spam
)
task.wait(0.5)
end
end
local function build(brick)
_G.Stop=false
_G.BrickCount=0
count.Text="Bricks: 0"
equip("Build")
task.wait(.2)
local char=player.Character or player.CharacterAdded:Wait()
local event=safeChain(char, "Build", "Script", "Event")
if not event then return end
while not _G.Stop and brick and brick.Parent do
event:FireServer(
brick,
Enum.NormalId.Top,
brick.Position,
"normal"
)
_G.BrickCount+=1
count.Text="Bricks: ".._G.BrickCount
task.wait(.05)
end
end
local dragging=false
local dragStart
local startPos
frame.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
dragging=true
dragStart=input.Position
startPos=frame.Position
end
end)
frame.InputChanged:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
if dragging then
local delta=input.Position-dragStart
frame.Position=UDim2.new(
startPos.X.Scale,
startPos.X.Offset+delta.X,
startPos.Y.Scale,
startPos.Y.Offset+delta.Y
)
end
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
dragging=false
end
end)
task.spawn(function()
while task.wait() do
if _G.Confirmed and _G.SelectedBrick then
local brick=_G.SelectedBrick
_G.Confirmed=false
paint(brick)
task.wait(1)
build(brick)
end
end
end)
end
})
end)
__x(function()
GriefingOG:AddButton({
Name = "Paint Spam in Terrain",
Info = "Spams the paint in the terrain",
Callback = function()
G = G or {}
G.StopPaintLoopTrrain = false
local player = game:GetService("Players").LocalPlayer
local backpack = player:WaitForChild("Backpack", 6)
local events = backpack and backpack:WaitForChild("Events", 6)
local trrain = workspace:WaitForChild("Trrain", 6)
if not (events and trrain) then return end
local function getRandomColor()
return Color3.new(math.random(), math.random(), math.random())
end
while not G.StopPaintLoopTrrain do
local fired = 0
for _, chunk in ipairs(trrain:GetChildren()) do
if G.StopPaintLoopTrrain then
break
end
local mesh = chunk:FindFirstChild("Mesh")
if mesh then
events:FireServer(
chunk.Position,
Enum.NormalId.Top,
mesh,
getRandomColor(),
"Smooth"
)
fired = fired + 1
if fired % 8 == 0 then
task.wait()
end
end
end
task.wait(0.15)
end
end
})
end)
__x(function()
GriefingOG:AddButton({
Name = "Stop Paint Spam in terrain",
Info = "Stops the paint spam in the terrain",
Callback = function()
G.StopPaintLoopTrrain = true
end
})
end)
__x(function()
GriefingOG:AddButton({
Name = "Toxify Aura",
Info = "Toxify aura",
Callback = function()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Events = LocalPlayer.Backpack:WaitForChild("Events", 6)
local RADIUS = 25
local CHECK_INTERVAL = 0.3
if not G then
G = {}
end
G.StopToxifySpamOg = false
local function getDistance(pos1, pos2)
return (pos1 - pos2).Magnitude
end
local function getCubesInArea(centerPos)
local cubes = {}
local root = workspace:FindFirstChild("Cubes") or workspace:FindFirstChild("Bricks") or workspace
local function searchParts(parent)
for _, child in pairs(parent:GetChildren()) do
if child:IsA("BasePart") and child.Name == "Cube" then
if getDistance(child.Position, centerPos) <= RADIUS then
table.insert(cubes, child)
end
end
searchParts(child)
end
end
searchParts(root)
return cubes
end
local function spamToxify()
while not G.StopToxifySpamOg do
local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
if hrp then
for _, cube in pairs(getCubesInArea(hrp.Position)) do
if G.StopToxifySpamOg then
break
end
pcall(function()
Events:FireServer(
cube.Position,
Enum.NormalId.Left,
cube,
nil,
"Smooth"
)
end)
task.wait(0.05)
end
else
task.wait(1)
end
task.wait(CHECK_INTERVAL)
end
end
spamToxify()
end
})
end)
__x(function()
GriefingOG:AddButton({
Name = "Stop Toxify Aura",
Info = "Stops the toxify aura",
Callback = function()
G.StopToxifySpamOg = true
end
})
end)
__x(function()
CCOG:AddButton({
Name = "Advanced Paint",
Info = "Advanced paint interface",
Callback = function()
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local TOOL_NAME = "Paint"
local hue, sat, val = 0, 0, 1
local selectedColor = Color3.fromHSV(hue, sat, val)
local svDragging = false
local hueDragging = false
local gui = Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.Name = "AdvancedPaintGui"
gui.ResetOnSpawn = false
gui.Enabled = false
gui.Parent = player:WaitForChild("PlayerGui", 6)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 347)
frame.Position = UDim2.new(0.5, -130, 0.5, -173)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 1.5
stroke.Color = Color3.new(0, 0, 0)
stroke.Transparency = 0.5
stroke.Parent = frame
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 32)
title.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
title.Text = "Advanced Paint"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.Code
title.TextSize = 14
title.BorderSizePixel = 0
title.Active = true
title.Parent = frame
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = title
local titleFix = Instance.new("Frame")
titleFix.Size = UDim2.new(1, 0, 0, 10)
titleFix.Position = UDim2.new(0, 0, 1, -10)
titleFix.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
titleFix.BorderSizePixel = 0
titleFix.ZIndex = 0
titleFix.Parent = title
local dragging, dragInput, startPos, startFrame
title.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
startPos = i.Position
startFrame = frame.Position
end
end)
title.InputChanged:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
dragInput = i
end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and i == dragInput then
local d = i.Position - startPos
frame.Position = UDim2.new(
startFrame.X.Scale, startFrame.X.Offset + d.X,
startFrame.Y.Scale, startFrame.Y.Offset + d.Y
)
end
end)
local svBox = Instance.new("Frame")
svBox.Size = UDim2.new(0, 190, 0, 150)
svBox.Position = UDim2.new(0, 15, 0, 45)
svBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
svBox.BorderSizePixel = 0
svBox.ClipsDescendants = true
svBox.Parent = frame
svBox:SetAttribute("Skinned", true)
local svCorner = Instance.new("UICorner")
svCorner.CornerRadius = UDim.new(0, 8)
svCorner.Parent = svBox
local svStroke = Instance.new("UIStroke")
svStroke.Thickness = 1.5
svStroke.Color = Color3.new(0, 0, 0)
svStroke.Transparency = 0.5
svStroke.Parent = svBox
local whiteOverlay = Instance.new("Frame")
whiteOverlay.Size = UDim2.new(1, 0, 1, 0)
whiteOverlay.BackgroundColor3 = Color3.new(1, 1, 1)
whiteOverlay.BorderSizePixel = 0
whiteOverlay.Parent = svBox
whiteOverlay:SetAttribute("Skinned", true)
local whiteGradient = Instance.new("UIGradient")
whiteGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 1)
})
whiteGradient.Parent = whiteOverlay
local blackOverlay = Instance.new("Frame")
blackOverlay.Size = UDim2.new(1, 0, 1, 0)
blackOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
blackOverlay.BorderSizePixel = 0
blackOverlay.ZIndex = 2
blackOverlay.Parent = svBox
blackOverlay:SetAttribute("Skinned", true)
local blackGradient = Instance.new("UIGradient")
blackGradient.Rotation = 90
blackGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(1, 0)
})
blackGradient.Parent = blackOverlay
local svCursor = Instance.new("Frame")
svCursor.Size = UDim2.new(0, 10, 0, 10)
svCursor.AnchorPoint = Vector2.new(0.5, 0.5)
svCursor.Position = UDim2.new(1, 0, 0, 0)
svCursor.BackgroundColor3 = Color3.new(1, 1, 1)
svCursor.BorderSizePixel = 0
svCursor.ZIndex = 5
svCursor.Parent = svBox
svCursor:SetAttribute("Skinned", true)
local svCursorCorner = Instance.new("UICorner")
svCursorCorner.CornerRadius = UDim.new(1, 0)
svCursorCorner.Parent = svCursor
local svCursorStroke = Instance.new("UIStroke")
svCursorStroke.Thickness = 2
svCursorStroke.Color = Color3.new(0, 0, 0)
svCursorStroke.Parent = svCursor
local hueStrip = Instance.new("Frame")
hueStrip.Size = UDim2.new(0, 20, 0, 150)
hueStrip.Position = UDim2.new(0, 215, 0, 45)
hueStrip.BorderSizePixel = 0
hueStrip.Parent = frame
hueStrip:SetAttribute("Skinned", true)
local hueCorner = Instance.new("UICorner")
hueCorner.CornerRadius = UDim.new(0, 8)
hueCorner.Parent = hueStrip
local hueStroke = Instance.new("UIStroke")
hueStroke.Thickness = 1.5
hueStroke.Color = Color3.new(0, 0, 0)
hueStroke.Transparency = 0.5
hueStroke.Parent = hueStrip
local hueGradient = Instance.new("UIGradient")
hueGradient.Rotation = 90
hueGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
ColorSequenceKeypoint.new(1/6, Color3.fromHSV(1/6, 1, 1)),
ColorSequenceKeypoint.new(2/6, Color3.fromHSV(2/6, 1, 1)),
ColorSequenceKeypoint.new(3/6, Color3.fromHSV(3/6, 1, 1)),
ColorSequenceKeypoint.new(4/6, Color3.fromHSV(4/6, 1, 1)),
ColorSequenceKeypoint.new(5/6, Color3.fromHSV(5/6, 1, 1)),
ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1))
})
hueGradient.Parent = hueStrip
local hueCursor = Instance.new("Frame")
hueCursor.Size = UDim2.new(1, 4, 0, 4)
hueCursor.AnchorPoint = Vector2.new(0.5, 0.5)
hueCursor.Position = UDim2.new(0.5, 0, 0, 0)
hueCursor.BackgroundColor3 = Color3.new(1, 1, 1)
hueCursor.BorderSizePixel = 0
hueCursor.ZIndex = 5
hueCursor.Parent = hueStrip
hueCursor:SetAttribute("Skinned", true)
local hueCursorStroke = Instance.new("UIStroke")
hueCursorStroke.Thickness = 2
hueCursorStroke.Color = Color3.new(0, 0, 0)
hueCursorStroke.Parent = hueCursor
local previewSwatch = Instance.new("Frame")
previewSwatch.Size = UDim2.new(0, 40, 0, 40)
previewSwatch.Position = UDim2.new(0, 15, 0, 205)
previewSwatch.BackgroundColor3 = selectedColor
previewSwatch.BorderSizePixel = 0
previewSwatch.Parent = frame
previewSwatch:SetAttribute("Skinned", true)
local previewCorner = Instance.new("UICorner")
previewCorner.CornerRadius = UDim.new(0, 8)
previewCorner.Parent = previewSwatch
local previewStroke = Instance.new("UIStroke")
previewStroke.Thickness = 1.5
previewStroke.Color = Color3.new(0, 0, 0)
previewStroke.Transparency = 0.5
previewStroke.Parent = previewSwatch
local hexLabel = Instance.new("TextLabel")
hexLabel.Size = UDim2.new(0, 130, 0, 40)
hexLabel.Position = UDim2.new(0, 65, 0, 205)
hexLabel.BackgroundTransparency = 1
hexLabel.TextColor3 = Color3.new(1, 1, 1)
hexLabel.Font = Enum.Font.Code
hexLabel.TextSize = 14
hexLabel.TextXAlignment = Enum.TextXAlignment.Left
hexLabel.Text = "#FFFFFF"
hexLabel.Parent = frame
local TOGGLE_BG = Color3.fromRGB(35, 35, 35)
local enabled = true
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(1, -30, 0, 34)
toggleButton.Position = UDim2.new(0, 15, 0, 255)
toggleButton.BackgroundColor3 = TOGGLE_BG
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.Text = "Enable: ON"
toggleButton.Font = Enum.Font.Code
toggleButton.TextSize = 14
toggleButton.BorderSizePixel = 0
toggleButton.AutoButtonColor = false
toggleButton.Parent = frame
local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleButton
local toggleStroke = Instance.new("UIStroke")
toggleStroke.Thickness = 1.5
toggleStroke.Color = Color3.new(0, 0, 0)
toggleStroke.Transparency = 0.5
toggleStroke.Parent = toggleButton
local function updateToggleDisplay()
if enabled then
toggleButton.Text = "Enable: ON"
else
toggleButton.Text = "Enable: OFF"
end
end
toggleButton.MouseButton1Click:Connect(function()
enabled = not enabled
updateToggleDisplay()
end)
local pickColorArmed = false
local pickColorButton = Instance.new("TextButton")
pickColorButton.Size = UDim2.new(1, -30, 0, 34)
pickColorButton.Position = UDim2.new(0, 15, 0, 297)
pickColorButton.BackgroundColor3 = TOGGLE_BG
pickColorButton.TextColor3 = Color3.new(1, 1, 1)
pickColorButton.Text = "Pick Color"
pickColorButton.Font = Enum.Font.Code
pickColorButton.TextSize = 14
pickColorButton.BorderSizePixel = 0
pickColorButton.AutoButtonColor = false
pickColorButton.Parent = frame
local pickColorCorner = Instance.new("UICorner")
pickColorCorner.CornerRadius = UDim.new(0, 8)
pickColorCorner.Parent = pickColorButton
local pickColorStroke = Instance.new("UIStroke")
pickColorStroke.Thickness = 1.5
pickColorStroke.Color = Color3.new(0, 0, 0)
pickColorStroke.Transparency = 0.5
pickColorStroke.Parent = pickColorButton
local function setPickColorArmed(state)
pickColorArmed = state
if pickColorArmed then
pickColorButton.Text = "Pick Color: click a block"
else
pickColorButton.Text = "Pick Color"
end
end
pickColorButton.MouseButton1Click:Connect(function()
setPickColorArmed(not pickColorArmed)
end)
local function updateToolPreview()
local character = player.Character
if not character then return end
local tool = character:FindFirstChild(TOOL_NAME)
if not tool then return end
local preview = tool:FindFirstChild("Preview", true) or tool:FindFirstChild("Selection", true)
if preview and preview:IsA("BasePart") then
preview.Color = selectedColor
end
end
local function updateColorDisplay()
selectedColor = Color3.fromHSV(hue, sat, val)
previewSwatch.BackgroundColor3 = selectedColor
svBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
local r = math.floor(selectedColor.R * 255 + 0.5)
local g = math.floor(selectedColor.G * 255 + 0.5)
local b = math.floor(selectedColor.B * 255 + 0.5)
hexLabel.Text = string.format("#%02X%02X%02X", r, g, b)
updateToolPreview()
end
svCursor.Position = UDim2.new(sat, 0, 1 - val, 0)
hueCursor.Position = UDim2.new(0.5, 0, hue, 0)
updateColorDisplay()
local function updateSVFromInput(inputPos)
local absPos = svBox.AbsolutePosition
local absSize = svBox.AbsoluteSize
if absSize.X <= 0 or absSize.Y <= 0 then return end
local relX = math.clamp((inputPos.X - absPos.X) / absSize.X, 0, 1)
local relY = math.clamp((inputPos.Y - absPos.Y) / absSize.Y, 0, 1)
sat = relX
val = 1 - relY
svCursor.Position = UDim2.new(relX, 0, relY, 0)
updateColorDisplay()
end
local function updateHueFromInput(inputPos)
local absPos = hueStrip.AbsolutePosition
local absSize = hueStrip.AbsoluteSize
if absSize.Y <= 0 then return end
local relY = math.clamp((inputPos.Y - absPos.Y) / absSize.Y, 0, 1)
hue = relY
hueCursor.Position = UDim2.new(0.5, 0, relY, 0)
updateColorDisplay()
end
svBox.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
svDragging = true
updateSVFromInput(input.Position)
end
end)
hueStrip.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
hueDragging = true
updateHueFromInput(input.Position)
end
end)
UserInputService.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if svDragging then
updateSVFromInput(input.Position)
elseif hueDragging then
updateHueFromInput(input.Position)
end
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
svDragging = false
hueDragging = false
end
end)
local function isToolEquipped()
local character = player.Character
if not character then return false end
local tool = character:FindFirstChild(TOOL_NAME)
return tool ~= nil and tool:IsA("Tool")
end
UserInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if not isToolEquipped() then return end
if input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
local target = mouse.Target
if not target or not target:IsA("BasePart") then
return
end
if pickColorArmed then
hue, sat, val = target.Color:ToHSV()
svCursor.Position = UDim2.new(sat, 0, 1 - val, 0)
hueCursor.Position = UDim2.new(0.5, 0, hue, 0)
updateColorDisplay()
setPickColorArmed(false)
return
end
if not enabled then return end
local args = {
[1] = target.Position,
[2] = Enum.NormalId.Top,
[3] = target,
[4] = selectedColor,
[5] = "Smooth"
}
pcall(function()
local backpack = player:WaitForChild("Backpack", 2)
local events = backpack and backpack:WaitForChild("Events", 2)
events:FireServer(unpack(args))
end)
end)
local function onCharacterAdded(character)
local existingTool = character:FindFirstChild(TOOL_NAME)
if existingTool and existingTool:IsA("Tool") then
gui.Enabled = true
updateToolPreview()
end
character.ChildAdded:Connect(function(child)
if child:IsA("Tool") and child.Name == TOOL_NAME then
gui.Enabled = true
updateToolPreview()
end
end)
character.ChildRemoved:Connect(function(child)
if child:IsA("Tool") and child.Name == TOOL_NAME then
gui.Enabled = false
setPickColorArmed(false)
end
end)
end
player.CharacterAdded:Connect(onCharacterAdded)
if player.Character then
onCharacterAdded(player.Character)
end
end
})
end)
__x(function()
SkyboxOG:AddButton({
Name = "Alternate Day Skybox",
Info = "Needs enlighten",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local plr = Players.LocalPlayer
local backpack = plr:WaitForChild("Backpack", 6)
local function equipTool(name)
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid", 6)
local tool = backpack:FindFirstChild(name) or char:FindFirstChild(name)
if tool then
hum:EquipTool(tool)
return tool
end
end
local function chat(msg)
local ch = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
if ch then
ch:SendAsync(msg)
end
end
equipTool("The Arkenstone")
task.wait(0.5)
chat(";gear me 77443461")
task.wait(0.8)
chat("hour 24")
task.wait(1)
equipTool("SwordOfLight")
task.wait(0.3)
local args = {
[1] = Enum.KeyCode.Q
}
local lightSword = plr.Character:WaitForChild("SwordOfLight", 6)
if lightSword and lightSword:FindFirstChild("Remote") then
lightSword.Remote:FireServer(unpack(args))
end
end
})
end)
__x(function()
SkyboxOG:AddButton({
Name = "Alternate Night Skybox",
Info = "Needs enlighten",
Callback = function()
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local plr = Players.LocalPlayer
local backpack = plr:WaitForChild("Backpack", 6)
local function equipTool(name)
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid", 6)
local tool = backpack:FindFirstChild(name) or char:FindFirstChild(name)
if tool then
hum:EquipTool(tool)
end
end
local function chat(msg)
local ch = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
if ch then
ch:SendAsync(msg)
end
end
equipTool("The Arkenstone")
task.wait(0.5)
chat(";gear me 77443491")
task.wait(0.8)
chat("hour 12")
task.wait(1)
equipTool("SwordOfDarkness")
task.wait(0.3)
local args = {
[1] = Enum.KeyCode.Q
}
local darkSword = plr.Character:WaitForChild("SwordOfDarkness", 6)
if darkSword and darkSword:FindFirstChild("Remote") then
darkSword.Remote:FireServer(unpack(args))
end
end
})
end)
__x(function()
ES67:AddButton({
Name = "create platform",
Info = "Creates the stash platform",
Callback = function()
local plataforma = Instance.new("Part")
plataforma.Name = "ToolPlatform"
plataforma.Size = Vector3.new(50, 1, 50)
plataforma.Position = Vector3.new(500, 500, 500)
plataforma.Anchored = true
plataforma.Parent = workspace
end
})
end)
__x(function()
ES67:AddButton({
Name = "Stash ur bkit",
Info = "Stash your bkit",
Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local backpack = player:WaitForChild("Backpack", 6)
local TOOL_NAMES = {
Build = true,
Delete = true,
Paint = true,
Shape = true,
Shovel = true,
Sign = true
}
local function dropTool(tool)
local character = player.Character or player.CharacterAdded:Wait()
if tool.Parent ~= character then
tool.Parent = character
task.wait(0.1)
end
tool.Parent = workspace
end
for _, tool in ipairs(backpack:GetChildren()) do
if tool:IsA("Tool") and TOOL_NAMES[tool.Name] then
dropTool(tool)
end
end
local character = player.Character or player.CharacterAdded:Wait()
for _, tool in ipairs(character:GetChildren()) do
if tool:IsA("Tool") and TOOL_NAMES[tool.Name] then
dropTool(tool)
end
end
task.wait(0.5)
local plataforma = workspace:WaitForChild("ToolPlatform", 6)
if not plataforma then return end
local GROUP_OFFSETS = {
Build = Vector3.new(0, 0, 0),
Delete = Vector3.new(3, 0, 0),
Paint = Vector3.new(6, 0, 0),
Shape = Vector3.new(9, 0, 0),
Shovel = Vector3.new(12, 0, 0),
Sign = Vector3.new(15, 0, 0)
}
local active = {}
local groupPositions = {}
local function isLooseTool(tool)
return tool:IsA("Tool")
and TOOL_NAMES[tool.Name]
and tool.Parent == workspace
end
local function randomGroupPosition()
local sx = plataforma.Size.X / 2
local sz = plataforma.Size.Z / 2
return Vector3.new(
plataforma.Position.X + math.random(-sx * 100, sx * 100) / 100,
plataforma.Position.Y + 10,
plataforma.Position.Z + math.random(-sz * 100, sz * 100) / 100
)
end
local function getSetId()
local names = {}
for _, obj in ipairs(workspace:GetChildren()) do
if isLooseTool(obj) then
table.insert(names, obj.Name)
end
end
table.sort(names)
return table.concat(names, "|")
end
local function keepTool(tool)
if active[tool] then
return
end
active[tool] = true
task.spawn(function()
while active[tool] do
if tool.Parent ~= workspace then
local handle = tool:FindFirstChild("Handle")
if handle and handle:IsA("BasePart") then
handle.Anchored = false
end
break
end
local setId = getSetId()
if not groupPositions[setId] then
groupPositions[setId] = randomGroupPosition()
end
local pos = groupPositions[setId]
local offset = GROUP_OFFSETS[tool.Name] or Vector3.zero
local handle = tool:FindFirstChild("Handle")
if handle and handle:IsA("BasePart") then
handle.Anchored = true
handle.AssemblyLinearVelocity = Vector3.zero
handle.AssemblyAngularVelocity = Vector3.zero
handle.CFrame = CFrame.new(pos + offset)
end
task.wait()
end
active[tool] = nil
end)
end
for _, obj in ipairs(workspace:GetChildren()) do
if isLooseTool(obj) then
keepTool(obj)
end
end
workspace.ChildAdded:Connect(function(obj)
task.wait()
if isLooseTool(obj) then
keepTool(obj)
end
end)
workspace.DescendantRemoving:Connect(function(obj)
if obj:IsA("Tool") and active[obj] then
local handle = obj:FindFirstChild("Handle")
if handle and handle:IsA("BasePart") then
handle.Anchored = false
end
active[obj] = nil
end
end)
end
})
end)
__x(function()
ES67:AddButton({
Name = "Tp to stash",
Info = "Teleports to the stash",
Callback = function()
local player = game:GetService("Players").LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart", 6)
local plataforma = workspace:WaitForChild("ToolPlatform", 6)
if hrp and plataforma then
hrp.CFrame = plataforma.CFrame + Vector3.new(0, 5, 0)
end
end
})
end)
__x(function()
Extras:AddButton({
Name = "ItaScript V2(By itakito)",
Info = "Third party script by itakito, the key is not provided",
Callback = function()
Library.SafeLoad("https://pastebin.com/raw/1hDKiihZ")
end
})
end)
__x(function()
Extras:AddButton({
Name = "Copy Jobid",
Info = "Copies the job id",
Callback = function()
setclipboard(game.JobId)
end
})
end)
__x(function()
Extras:AddButton({
Name = "Copy placeid",
Info = "Copies the place id",
Callback = function()
setclipboard(tostring(game.PlaceId))
end
})
end)
__x(function()
Extras:AddButton({
Name = "SkyBox customize[Bkit needed]",
Info = "Skybox customize, needs bkit",
Callback = function()
local Players=game:GetService("Players")
local TextChatService=game:GetService("TextChatService")
local UserInputService=game:GetService("UserInputService")
local TweenService=game:GetService("TweenService")
local localplr=Players.LocalPlayer
local tc=TextChatService.TextChannels
local isog=workspace:FindFirstChild("Cubes")
local adminteam=(isog and game.Teams.Admin) or game.Teams.Chosen
local SelectedSide="Front"
local MemeId="11894923077"
local SideInfo={
Front=Enum.NormalId.Back,
Back=Enum.NormalId.Front,
Left=Enum.NormalId.Right,
Right=Enum.NormalId.Left,
Top=Enum.NormalId.Bottom,
Bottom=Enum.NormalId.Top
}
local SkyboxParts=workspace:FindFirstChild("Skybox")
if not SkyboxParts then
SkyboxParts=Instance.new("Folder")
SkyboxParts.Name="Skybox"
SkyboxParts.Parent=workspace
end
function getwc(plr1,plr2)
local ui1,ui2=tostring(plr1.UserId),tostring(plr2.UserId)
if not tc:FindFirstChild("RBXWhisper:"..ui1..ui2) then
local t=tick()
local a=0
repeat
if tick()>t then
t=tick()+1
a+=1
coroutine.wrap(function()
tc.RBXGeneral:SendAsync("/w "..plr2.DisplayName)
end)()
end
task.wait()
until tc:FindFirstChild("RBXWhisper:"..ui1..ui2)
or tc:FindFirstChild("RBXWhisper:"..ui2..ui1)
or a>5
return tc:FindFirstChild("RBXWhisper:"..ui1..ui2)
or tc:FindFirstChild("RBXWhisper:"..ui2..ui1)
end
return tc["RBXWhisper:"..ui1..ui2]
end
function hp()
if localplr.Character and localplr.Character:FindFirstChild("The Arkenstone") then
return true
end
if localplr.Backpack:FindFirstChild("The Arkenstone") then
return true
end
return localplr.Team==adminteam
end
function eenl(unequipothers,equipenlighten)
if not equipenlighten and localplr.Team==adminteam then
return true
end
if unequipothers and localplr.Character then
for _,v in ipairs(localplr.Character:GetChildren()) do
if v:IsA("Tool") and v.Name~="The Arkenstone" then
v.Parent=localplr.Backpack
end
end
end
if localplr.Character and localplr.Character:FindFirstChild("The Arkenstone") then
return true,localplr.Character["The Arkenstone"]
end
if localplr.Backpack:FindFirstChild("The Arkenstone") then
localplr.Backpack["The Arkenstone"].Parent=localplr.Character
return true,localplr.Character["The Arkenstone"]
end
return false
end
function gcp(p,plr)
local c=(plr and plr.Character) or localplr.Character
p=p:lower()
if p=="hrp" then
p="HumanoidRootPart"
elseif p=="hum" then
p="Humanoid"
end
if c and c:FindFirstChild(p) then
return c[p]
end
end
function teleportto(cf)
local hrp=gcp("hrp")
if hrp then
if typeof(cf)=="Vector3" then
cf=CFrame.new(cf)
end
hrp.AssemblyLinearVelocity=Vector3.zero
hrp.AssemblyAngularVelocity=Vector3.zero
hrp.CFrame=cf
end
end
function sayto(plr,text)
if not plr then
tc.RBXGeneral:SendAsync(text)
else
local wc=getwc(localplr,plr)
if wc then
wc:SendAsync(text)
end
end
end
function isolatenumbers(str)
return str:gsub("%D+","")
end
function waitmemeify()
local c=localplr.Character or localplr.CharacterAdded:Wait()
return c:WaitForChild("Meme",10)
end
function getmemeify(returnblock)
if localplr.Character and localplr.Character:FindFirstChild("Meme") then
return returnblock and localplr.Character.Meme or isolatenumbers(localplr.Character.Meme.Front.Label.Image)
end
return false
end
local decalrotations={
[Enum.NormalId.Top]={math.rad(90),0,0},
[Enum.NormalId.Bottom]={math.rad(90),0,0},
[Enum.NormalId.Left]={0,math.rad(90),0},
[Enum.NormalId.Right]={0,math.rad(-90),0},
[Enum.NormalId.Back]={math.rad(180),0,math.rad(180)},
[Enum.NormalId.Front]={0,0,0}
}
local idkwhattonamets={
[Enum.NormalId.Top]={"X","Z"},
[Enum.NormalId.Bottom]={"X","Z"},
[Enum.NormalId.Left]={"Z","Y"},
[Enum.NormalId.Right]={"Z","Y"},
[Enum.NormalId.Back]={"X","Y"},
[Enum.NormalId.Front]={"X","Y"}
}
local gui=Instance.new("ScreenGui")
gui:SetAttribute("LegacySkin", true)
gui.ResetOnSpawn=false
gui.Parent=game.CoreGui
local frame=Instance.new("Frame")
frame.Size=UDim2.new(0,420,0,300)
frame.Position=UDim2.new(.5,-210,.5,-150)
frame.BackgroundColor3=Color3.fromRGB(20,20,20)
frame.BorderSizePixel=0
frame.ClipsDescendants=true
frame.Parent=gui
local corner=Instance.new("UICorner")
corner.CornerRadius=UDim.new(0,10)
corner.Parent=frame
local stroke=Instance.new("UIStroke")
stroke.Color=Color3.fromRGB(0,0,0)
stroke.Transparency=0.5
stroke.Thickness=1.5
stroke.Parent=frame
local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,0,0,35)
title.BackgroundTransparency=1
title.Text="Skybox Customize"
title.TextColor3=Color3.new(1,1,1)
title.Font=Enum.Font.Code
title.TextSize=16
title.Parent=frame
local box=Instance.new("TextBox")
box.Size=UDim2.new(1,-30,0,40)
box.Position=UDim2.new(0,15,0,50)
box.BackgroundColor3=Color3.fromRGB(30,30,30)
box.TextColor3=Color3.new(1,1,1)
box.PlaceholderText="Skybox ID"
box.Text=MemeId
box.Font=Enum.Font.Code
box.TextSize=14
box.BorderSizePixel=0
box.Parent=frame
local boxCorner=Instance.new("UICorner")
boxCorner.CornerRadius=UDim.new(0,8)
boxCorner.Parent=box
local dropdown=Instance.new("TextButton")
dropdown.Size=UDim2.new(0,180,0,35)
dropdown.Position=UDim2.new(0,15,0,105)
dropdown.BackgroundColor3=Color3.fromRGB(30,30,30)
dropdown.TextColor3=Color3.new(1,1,1)
dropdown.Text="Side: Front"
dropdown.Font=Enum.Font.Code
dropdown.TextSize=14
dropdown.BorderSizePixel=0
dropdown.Parent=frame
local dropCorner=Instance.new("UICorner")
dropCorner.CornerRadius=UDim.new(0,8)
dropCorner.Parent=dropdown
local list=Instance.new("ScrollingFrame")
list.Size=UDim2.new(0,180,0,0)
list.Position=UDim2.new(0,15,0,145)
list.BackgroundColor3=Color3.fromRGB(25,25,25)
list.BorderSizePixel=0
list.Visible=true
list.ClipsDescendants=true
list.ScrollBarThickness=3
list.ZIndex=20
list.Parent=frame
local listCorner=Instance.new("UICorner")
listCorner.CornerRadius=UDim.new(0,8)
listCorner.Parent=list
local layout=Instance.new("UIListLayout")
layout.Parent=list
for _,v in ipairs({"Front","Back","Left","Right","Top","Bottom"}) do
local b=Instance.new("TextButton")
b.Size=UDim2.new(1,0,0,30)
b.BackgroundColor3=Color3.fromRGB(30,30,30)
b.Text=v
b.TextColor3=Color3.new(1,1,1)
b.Font=Enum.Font.Code
b.TextSize=13
b.BorderSizePixel=0
b.ZIndex=30
b.Parent=list
b.MouseButton1Click:Connect(function()
SelectedSide=v
dropdown.Text="Side: "..v
TweenService:Create(
list,
TweenInfo.new(.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
{Size=UDim2.new(0,180,0,0)}
):Play()
end)
end
local opened=false
dropdown.MouseButton1Click:Connect(function()
opened=not opened
local goal
if opened then
goal=UDim2.new(0,180,0,180)
else
goal=UDim2.new(0,180,0,0)
end
TweenService:Create(
list,
TweenInfo.new(.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
{Size=goal}
):Play()
end)
local confirm=Instance.new("TextButton")
confirm.Size=UDim2.new(1,-30,0,40)
confirm.Position=UDim2.new(0,15,1,-55)
confirm.BackgroundColor3=Color3.fromRGB(30,30,30)
confirm.Text="CONFIRM"
confirm.TextColor3=Color3.new(1,1,1)
confirm.Font=Enum.Font.Code
confirm.TextSize=14
confirm.BorderSizePixel=0
confirm.Parent=frame
local confirmCorner=Instance.new("UICorner")
confirmCorner.CornerRadius=UDim.new(0,8)
confirmCorner.Parent=confirm
local drag=false
local dragStart
local startPos
title.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1
or i.UserInputType==Enum.UserInputType.Touch then
drag=true
dragStart=i.Position
startPos=frame.Position
end
end)
UserInputService.InputChanged:Connect(function(i)
if drag and (i.UserInputType==Enum.UserInputType.MouseMovement
or i.UserInputType==Enum.UserInputType.Touch) then
local delta=i.Position-dragStart
frame.Position=UDim2.new(
startPos.X.Scale,
startPos.X.Offset+delta.X,
startPos.Y.Scale,
startPos.Y.Offset+delta.Y
)
end
end)
UserInputService.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1
or i.UserInputType==Enum.UserInputType.Touch then
drag=false
end
end)
function createSkyboxSide(side)
if not hp() then
return
end
local skyId=isolatenumbers(box.Text)
if skyId=="" then
return
end
local size=180
local half=size/2
local data={
Front={Vector3.new(0,0,-half),Vector3.new(size,size,1)},
Back={Vector3.new(0,0,half),Vector3.new(size,size,1)},
Left={Vector3.new(-half,0,0),Vector3.new(1,size,size)},
Right={Vector3.new(half,0,0),Vector3.new(1,size,size)},
Top={Vector3.new(0,half,0),Vector3.new(size,1,size)},
Bottom={Vector3.new(0,-half,0),Vector3.new(size,1,size)}
}
local info=data[side]
local old=SkyboxParts:FindFirstChild("Skybox_"..side)
if old then
old:Destroy()
end
local part=Instance.new("Part")
part.Name="Skybox_"..side
part.Anchored=true
part.CanCollide=false
part.CanTouch=false
part.CanQuery=false
part.Transparency=1
part.Size=info[2]
part.Position=info[1]
part.Parent=SkyboxParts
task.wait(.5)
local normalId=SideInfo[side]
pcall(function()
if gcp("hum").RigType~=Enum.HumanoidRigType.R15 then
sayto(nil,";r15 me")
task.wait(3)
end
if not getmemeify() then
eenl()
sayto(nil,";memeify "..skyId)
waitmemeify()
end
local axes=idkwhattonamets[normalId]
local r=decalrotations[normalId]
local surfaceCF=
CFrame.new(
part.Position+
Vector3.FromNormalId(normalId)*(part.Size/2)
)
*
CFrame.Angles(
r[1],
r[2],
r[3]
)
local looping=true
coroutine.wrap(function()
while looping do
teleportto(surfaceCF)
task.wait()
end
end)()
task.wait(2)
eenl()
sayto(nil,";width me "..tostring(size/6))
task.wait(2)
sayto(nil,";height me "..tostring(size/6))
task.wait(2)
sayto(nil,";noclip me")
task.wait(2)
sayto(nil,";freeze me")
task.wait(1)
sayto(nil,";clone me")
task.wait(1)
sayto(nil,";unfreeze me")
looping=false
end)
end
confirm.MouseButton1Click:Connect(function()
MemeId=isolatenumbers(box.Text)
createSkyboxSide(SelectedSide)
end)
end
})
end)
pcall(function() if getgenv then getgenv().legacyserviceloaded = true end end)
_G.legacyserviceloaded = true
return Library
