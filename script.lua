-- Victory-banner recolouring-script (100% Accurate Color Wheel + 5 Banners Edition)
-- OWNER👑🔱: @nightshift485 on tiktok

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Safe GUI parent resolver for all executors
local function GetSafeGuiParent()
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return PlayerGui
end

local GuiParent = GetSafeGuiParent()

-- Clean up previous execution
pcall(function()
    for _, parent in ipairs({GuiParent, CoreGui, PlayerGui}) do
        if parent then
            local old = parent:FindFirstChild("NightshiftVictoryRecolour")
            if old then old:Destroy() end
        end
    end
end)

-- 5 Separate Banner Categories
local Roles = {"Hero", "Murderer", "Innocent", "Sheriff", "TimesUp"}
local RoleDisplayNames = {
    Hero = "Hero",
    Murderer = "Murderer",
    Innocent = "Innocent",
    Sheriff = "Sheriff",
    TimesUp = "Time's Up"
}

local ActiveEditRole = "Hero"

-- Authentic default banner colors used as fallback when resetting
local DefaultRoleColors = {
    Hero = Color3.fromRGB(255, 200, 0),
    Murderer = Color3.fromRGB(220, 40, 40),
    Innocent = Color3.fromRGB(45, 200, 85),
    Sheriff = Color3.fromRGB(35, 130, 245),
    TimesUp = Color3.fromRGB(128, 132, 140)
}

local RoleConfigs = {
    Hero =     {Color = nil, Rainbow = false, H = 0.13, S = 0.95, V = 1.0, Label = "Default"},
    Murderer = {Color = nil, Rainbow = false, H = 0.00, S = 0.95, V = 1.0, Label = "Default"},
    Innocent = {Color = nil, Rainbow = false, H = 0.35, S = 0.90, V = 1.0, Label = "Default"},
    Sheriff =  {Color = nil, Rainbow = false, H = 0.58, S = 0.95, V = 1.0, Label = "Default"},
    TimesUp =  {Color = nil, Rainbow = false, H = 0.60, S = 0.10, V = 0.55, Label = "Default"}
}

-- General State
local IsRainbowMenu = false
local Hue = 0
local Connections = {}
local CachedBannerParts = {}

local DraggingWheel = false
local DraggingVal = false

local DefaultBlue = Color3.fromRGB(14, 58, 128)
local NeonAccent = Color3.fromRGB(56, 182, 255)

-- Menu Theme Color Palette
local MenuColors = {
    {Name = "Rainbow", Value = "RAINBOW"},
    {Name = "Red", Value = Color3.fromRGB(220, 40, 55)},
    {Name = "Orange", Value = Color3.fromRGB(235, 115, 20)},
    {Name = "Yellow", Value = Color3.fromRGB(235, 195, 35)},
    {Name = "Green", Value = Color3.fromRGB(28, 175, 95)},
    {Name = "Blue", Value = Color3.fromRGB(14, 58, 128)},
    {Name = "Purple", Value = Color3.fromRGB(125, 55, 195)},
    {Name = "Pink", Value = Color3.fromRGB(225, 70, 155)},
    {Name = "Brown", Value = Color3.fromRGB(115, 70, 35)},
    {Name = "White", Value = Color3.fromRGB(235, 240, 248)},
    {Name = "Black", Value = Color3.fromRGB(16, 18, 24)}
}

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NightshiftVictoryRecolour"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GuiParent

-- ==========================================
-- FUTURISTIC LUXURY MAIN FRAME
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 384, 0, 456)
MainFrame.Position = UDim2.new(0.5, -192, 0.5, -228)
MainFrame.BackgroundColor3 = DefaultBlue
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 18)
MainCorner.Parent = MainFrame

local MainGradient = Instance.new("UIGradient")
MainGradient.Rotation = 135
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(160, 185, 225)),
    ColorSequenceKeypoint.new(1.0, Color3.fromRGB(75, 95, 130))
})
MainGradient.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = NeonAccent
MainStroke.Thickness = 2
MainStroke.Transparency = 0.25
MainStroke.Parent = MainFrame

local InnerGlass = Instance.new("Frame")
InnerGlass.Size = UDim2.new(1, -12, 1, -12)
InnerGlass.Position = UDim2.new(0, 6, 0, 6)
InnerGlass.BackgroundColor3 = Color3.fromRGB(8, 12, 22)
InnerGlass.BackgroundTransparency = 0.35
InnerGlass.BorderSizePixel = 0
InnerGlass.Parent = MainFrame

local InnerCorner = Instance.new("UICorner")
InnerCorner.CornerRadius = UDim.new(0, 14)
InnerCorner.Parent = InnerGlass

local TopGlowBar = Instance.new("Frame")
TopGlowBar.Size = UDim2.new(0.45, 0, 0, 2)
TopGlowBar.Position = UDim2.new(0.275, 0, 0, 0)
TopGlowBar.BackgroundColor3 = NeonAccent
TopGlowBar.BorderSizePixel = 0
TopGlowBar.Parent = InnerGlass

-- Header Section
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, 0, 0, 60)
HeaderFrame.BackgroundTransparency = 1
HeaderFrame.Parent = InnerGlass

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -86, 0, 24)
TitleLabel.Position = UDim2.new(0, 14, 0, 9)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Victory-banner recolouring-script"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = 13.5
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = HeaderFrame

local OwnerLabel = Instance.new("TextLabel")
OwnerLabel.Size = UDim2.new(1, -86, 0, 18)
OwnerLabel.Position = UDim2.new(0, 14, 0, 34)
OwnerLabel.BackgroundTransparency = 1
OwnerLabel.Text = "OWNER👑🔱: @nightshift485 on tiktok"
OwnerLabel.TextColor3 = Color3.fromRGB(145, 215, 255)
OwnerLabel.Font = Enum.Font.GothamSemibold
OwnerLabel.TextSize = 11
OwnerLabel.TextXAlignment = Enum.TextXAlignment.Left
OwnerLabel.Parent = HeaderFrame

local function StyleTopButton(btn, bgColor, strokeColor)
    btn.BackgroundColor3 = bgColor
    btn.BackgroundTransparency = 0.2
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.AutoButtonColor = false
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 9)
    c.Parent = btn
    local s = Instance.new("UIStroke")
    s.Color = strokeColor
    s.Transparency = 0.35
    s.Thickness = 1.2
    s.Parent = btn
end

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -72, 0.5, -15)
MinBtn.Text = "-"
MinBtn.TextSize = 18
MinBtn.Parent = HeaderFrame
StyleTopButton(MinBtn, Color3.fromRGB(25, 110, 210), NeonAccent)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -15)
CloseBtn.Text = "X"
CloseBtn.TextSize = 14
CloseBtn.Parent = HeaderFrame
StyleTopButton(CloseBtn, Color3.fromRGB(210, 45, 65), Color3.fromRGB(255, 110, 125))

-- ==========================================
-- MAIN NAVIGATION TABS
-- ==========================================
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -24, 0, 34)
TabBar.Position = UDim2.new(0, 12, 0, 64)
TabBar.BackgroundColor3 = Color3.fromRGB(12, 18, 32)
TabBar.BackgroundTransparency = 0.25
TabBar.Parent = InnerGlass

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 10)
TabCorner.Parent = TabBar

local TabStroke = Instance.new("UIStroke")
TabStroke.Color = NeonAccent
TabStroke.Transparency = 0.7
TabStroke.Thickness = 1
TabStroke.Parent = TabBar

local BannerTabBtn = Instance.new("TextButton")
BannerTabBtn.Size = UDim2.new(0.5, -4, 1, -6)
BannerTabBtn.Position = UDim2.new(0, 3, 0, 3)
BannerTabBtn.BackgroundColor3 = Color3.fromRGB(30, 130, 235)
BannerTabBtn.BackgroundTransparency = 0.25
BannerTabBtn.Text = "💠 Banner Wheel"
BannerTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BannerTabBtn.Font = Enum.Font.GothamBold
BannerTabBtn.TextSize = 12
BannerTabBtn.Parent = TabBar

local BTabCorner = Instance.new("UICorner")
BTabCorner.CornerRadius = UDim.new(0, 8)
BTabCorner.Parent = BannerTabBtn

local SettingsTabBtn = Instance.new("TextButton")
SettingsTabBtn.Size = UDim2.new(0.5, -4, 1, -6)
SettingsTabBtn.Position = UDim2.new(0.5, 1, 0, 3)
SettingsTabBtn.BackgroundColor3 = Color3.fromRGB(30, 130, 235)
SettingsTabBtn.BackgroundTransparency = 1
SettingsTabBtn.Text = "⚙️ Menu Settings"
SettingsTabBtn.TextColor3 = Color3.fromRGB(175, 200, 235)
SettingsTabBtn.Font = Enum.Font.GothamBold
SettingsTabBtn.TextSize = 12
SettingsTabBtn.Parent = TabBar

local STabCorner = Instance.new("UICorner")
STabCorner.CornerRadius = UDim.new(0, 8)
STabCorner.Parent = SettingsTabBtn

-- ==========================================
-- PAGE 1: 5-BANNER SELECTOR + COLOR WHEEL
-- ==========================================
local BannerPage = Instance.new("Frame")
BannerPage.Size = UDim2.new(1, -24, 0, 298)
BannerPage.Position = UDim2.new(0, 12, 0, 104)
BannerPage.BackgroundTransparency = 1
BannerPage.Visible = true
BannerPage.Parent = InnerGlass

local RoleBar = Instance.new("Frame")
RoleBar.Size = UDim2.new(1, 0, 0, 34)
RoleBar.Position = UDim2.new(0, 0, 0, 2)
RoleBar.BackgroundColor3 = Color3.fromRGB(12, 18, 32)
RoleBar.BackgroundTransparency = 0.3
RoleBar.Parent = BannerPage

local RoleBarCorner = Instance.new("UICorner")
RoleBarCorner.CornerRadius = UDim.new(0, 9)
RoleBarCorner.Parent = RoleBar

local RoleBarStroke = Instance.new("UIStroke")
RoleBarStroke.Color = NeonAccent
RoleBarStroke.Transparency = 0.75
RoleBarStroke.Thickness = 1
RoleBarStroke.Parent = RoleBar

local RoleButtons = {}
local RoleAccents = {
    Hero = Color3.fromRGB(245, 185, 35),
    Murderer = Color3.fromRGB(230, 50, 65),
Innocent = Color3.fromRGB(45, 205, 110),
Sheriff = Color3.fromRGB(40, 145, 255),
TimesUp = Color3.fromRGB(145, 155, 170)
}
for idx, roleKey in ipairs(Roles) do
local rBtn = Instance.new("TextButton")
rBtn.Size = UDim2.new(0.2, -3, 1, -6)
rBtn.Position = UDim2.new((idx - 1) * 0.2, 1.5, 0, 3)
rBtn.BackgroundColor3 = RoleAccents[roleKey]
rBtn.BackgroundTransparency = (roleKey == ActiveEditRole) and 0.2 or 1
rBtn.Text = RoleDisplayNames[roleKey]
rBtn.TextColor3 = (roleKey == ActiveEditRole) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(175, 200, 230)
rBtn.Font = Enum.Font.GothamBold
rBtn.TextSize = 10
rBtn.Parent = RoleBar
local rc = Instance.new("UICorner")
rc.CornerRadius = UDim.new(0, 7)
rc.Parent = rBtn
RoleButtons[roleKey] = rBtn
end
-- Color Wheel Container
local WheelHolder = Instance.new("Frame")
WheelHolder.Size = UDim2.new(0, 175, 0, 175)
WheelHolder.Position = UDim2.new(0, 10, 0, 46)
WheelHolder.BackgroundColor3 = Color3.fromRGB(15, 22, 38)
WheelHolder.BackgroundTransparency = 0.3
WheelHolder.Parent = BannerPage
local WheelHolderCorner = Instance.new("UICorner")
WheelHolderCorner.CornerRadius = UDim.new(1, 0)
WheelHolderCorner.Parent = WheelHolder
local WheelHolderStroke = Instance.new("UIStroke")
WheelHolderStroke.Color = NeonAccent
WheelHolderStroke.Thickness = 1.5
WheelHolderStroke.Transparency = 0.45
WheelHolderStroke.Parent = WheelHolder
local ColorWheelImg = Instance.new("ImageLabel")
ColorWheelImg.Name = "ColorWheel"
ColorWheelImg.Size = UDim2.new(1, -12, 1, -12)
ColorWheelImg.Position = UDim2.new(0, 6, 0, 6)
ColorWheelImg.BackgroundTransparency = 1
ColorWheelImg.Image = "rbxassetid://6020299385"
ColorWheelImg.Parent = WheelHolder
local WheelCorner = Instance.new("UICorner")
WheelCorner.CornerRadius = UDim.new(1, 0)
WheelCorner.Parent = ColorWheelImg
local WheelCursor = Instance.new("Frame")
WheelCursor.Size = UDim2.new(0, 14, 0, 14)
WheelCursor.AnchorPoint = Vector2.new(0.5, 0.5)
WheelCursor.Position = UDim2.new(0.5, 0, 0.5, 0)
WheelCursor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
WheelCursor.BackgroundTransparency = 0.2
WheelCursor.Parent = ColorWheelImg
local CursorCorner = Instance.new("UICorner")
CursorCorner.CornerRadius = UDim.new(1, 0)
CursorCorner.Parent = WheelCursor
local CursorStroke = Instance.new("UIStroke")
CursorStroke.Color = Color3.fromRGB(0, 0, 0)
CursorStroke.Thickness = 2
CursorStroke.Parent = WheelCursor
-- Brightness Slider
local ValSlider = Instance.new("Frame")
ValSlider.Name = "BrightnessSlider"
ValSlider.Size = UDim2.new(0, 22, 0, 165)
ValSlider.Position = UDim2.new(0, 204, 0, 51)
ValSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ValSlider.Parent = BannerPage
local ValCorner = Instance.new("UICorner")
ValCorner.CornerRadius = UDim.new(0, 8)
ValCorner.Parent = ValSlider
local ValStroke = Instance.new("UIStroke")
ValStroke.Color = NeonAccent
ValStroke.Thickness = 1.2
ValStroke.Transparency = 0.5
ValStroke.Parent = ValSlider
local ValGrad = Instance.new("UIGradient")
ValGrad.Rotation = 90
ValGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromHSV(RoleConfigs.Hero.H, RoleConfigs.Hero.S, 1)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
})
ValGrad.Parent = ValSlider
local ValKnob = Instance.new("Frame")
ValKnob.Size = UDim2.new(1, 6, 0, 8)
ValKnob.AnchorPoint = Vector2.new(0.5, 0.5)
ValKnob.Position = UDim2.new(0.5, 0, 0, 0)
ValKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ValKnob.Parent = ValSlider
local KnobCorner = Instance.new("UICorner")
KnobCorner.CornerRadius = UDim.new(0, 4)
KnobCorner.Parent = ValKnob
local KnobStroke = Instance.new("UIStroke")
KnobStroke.Color = Color3.fromRGB(0, 0, 0)
KnobStroke.Thickness = 1.5
KnobStroke.Parent = ValKnob
-- Right Side Preview Card
local PreviewCard = Instance.new("Frame")
PreviewCard.Size = UDim2.new(0, 108, 0, 165)
PreviewCard.Position = UDim2.new(1, -112, 0, 51)
PreviewCard.BackgroundColor3 = Color3.fromRGB(14, 20, 35)
PreviewCard.BackgroundTransparency = 0.25
PreviewCard.Parent = BannerPage
local PrevCorner = Instance.new("UICorner")
PrevCorner.CornerRadius = UDim.new(0, 12)
PrevCorner.Parent = PreviewCard
local PrevStroke = Instance.new("UIStroke")
PrevStroke.Color = NeonAccent
PrevStroke.Transparency = 0.65
PrevStroke.Thickness = 1
PrevStroke.Parent = PreviewCard
local PrevTitle = Instance.new("TextLabel")
PrevTitle.Size = UDim2.new(1, 0, 0, 22)
PrevTitle.Position = UDim2.new(0, 0, 0, 6)
PrevTitle.BackgroundTransparency = 1
PrevTitle.Text = "HERO"
PrevTitle.TextColor3 = Color3.fromRGB(150, 210, 255)
PrevTitle.Font = Enum.Font.GothamBlack
PrevTitle.TextSize = 9.5
PrevTitle.Parent = PreviewCard
local ColorSwatch = Instance.new("Frame")
ColorSwatch.Size = UDim2.new(0, 68, 0, 68)
ColorSwatch.Position = UDim2.new(0.5, -34, 0, 30)
ColorSwatch.BackgroundColor3 = DefaultRoleColors.Hero
ColorSwatch.Parent = PreviewCard
local SwatchCorner = Instance.new("UICorner")
SwatchCorner.CornerRadius = UDim.new(0, 12)
SwatchCorner.Parent = ColorSwatch
local SwatchStroke = Instance.new("UIStroke")
SwatchStroke.Color = Color3.fromRGB(255, 255, 255)
SwatchStroke.Thickness = 1.5
SwatchStroke.Transparency = 0.35
SwatchStroke.Parent = ColorSwatch
local HexLabel = Instance.new("TextLabel")
HexLabel.Size = UDim2.new(1, 0, 0, 20)
HexLabel.Position = UDim2.new(0, 0, 0, 104)
HexLabel.BackgroundTransparency = 1
HexLabel.Text = "DEFAULT"
HexLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
HexLabel.Font = Enum.Font.Code
HexLabel.TextSize = 11.5
HexLabel.Parent = PreviewCard
local RGBLabel = Instance.new("TextLabel")
RGBLabel.Size = UDim2.new(1, -8, 0, 28)
RGBLabel.Position = UDim2.new(0, 4, 0, 126)
RGBLabel.BackgroundTransparency = 1
RGBLabel.Text = "Normal Banner"
RGBLabel.TextColor3 = Color3.fromRGB(175, 205, 235)
RGBLabel.Font = Enum.Font.GothamSemibold
RGBLabel.TextSize = 10
RGBLabel.TextWrapped = true
RGBLabel.Parent = PreviewCard
-- Bottom Action Buttons
local RainbowToggleBtn = Instance.new("TextButton")
RainbowToggleBtn.Size = UDim2.new(0.64, -4, 0, 38)
RainbowToggleBtn.Position = UDim2.new(0, 4, 1, -44)
RainbowToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
RainbowToggleBtn.Text = "🌈 RAINBOW HERO"
RainbowToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RainbowToggleBtn.Font = Enum.Font.GothamBlack
RainbowToggleBtn.TextSize = 11
RainbowToggleBtn.Parent = BannerPage
local RBtnCorner = Instance.new("UICorner")
RBtnCorner.CornerRadius = UDim.new(0, 10)
RBtnCorner.Parent = RainbowToggleBtn
local RBtnTextStroke = Instance.new("UIStroke")
RBtnTextStroke.Thickness = 1.4
RBtnTextStroke.Parent = RainbowToggleBtn
local RBtnGrad = Instance.new("UIGradient")
RBtnGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 45, 55)),
ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 185, 25)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 225, 110)),
ColorSequenceKeypoint.new(0.75, Color3.fromRGB(35, 155, 255)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(175, 65, 255))
})
RBtnGrad.Parent = RainbowToggleBtn
local ResetBannerBtn = Instance.new("TextButton")
ResetBannerBtn.Size = UDim2.new(0.36, -6, 0, 38)
ResetBannerBtn.Position = UDim2.new(0.64, 2, 1, -44)
ResetBannerBtn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
ResetBannerBtn.Text = "↺ Reset"
ResetBannerBtn.TextColor3 = Color3.fromRGB(220, 235, 255)
ResetBannerBtn.Font = Enum.Font.GothamBold
ResetBannerBtn.TextSize = 12
ResetBannerBtn.Parent = BannerPage
local ResetCorner = Instance.new("UICorner")
ResetCorner.CornerRadius = UDim.new(0, 10)
ResetCorner.Parent = ResetBannerBtn
local ResetStroke = Instance.new("UIStroke")
ResetStroke.Color = NeonAccent
ResetStroke.Transparency = 0.55
ResetStroke.Thickness = 1.2
ResetStroke.Parent = ResetBannerBtn
-- ==========================================
-- PAGE 2: MENU SETTINGS (MENU THEME)
-- ==========================================
local SettingsPage = Instance.new("Frame")
SettingsPage.Size = UDim2.new(1, -24, 0, 298)
SettingsPage.Position = UDim2.new(0, 12, 0, 104)
SettingsPage.BackgroundTransparency = 1
SettingsPage.Visible = false
SettingsPage.Parent = InnerGlass
local SettingsTitle = Instance.new("TextLabel")
SettingsTitle.Size = UDim2.new(1, 0, 0, 22)
SettingsTitle.BackgroundTransparency = 1
SettingsTitle.Text = "🎨 SELECT FUTURISTIC MENU CORE COLOUR:"
SettingsTitle.TextColor3 = Color3.fromRGB(165, 220, 255)
SettingsTitle.Font = Enum.Font.GothamBold
SettingsTitle.TextSize = 11.5
SettingsTitle.TextXAlignment = Enum.TextXAlignment.Left
SettingsTitle.Parent = SettingsPage
local SettingsGridHolder = Instance.new("Frame")
SettingsGridHolder.Size = UDim2.new(1, 0, 1, -28)
SettingsGridHolder.Position = UDim2.new(0, 0, 0, 26)
SettingsGridHolder.BackgroundTransparency = 1
SettingsGridHolder.Parent = SettingsPage
local SettingsGrid = Instance.new("UIGridLayout")
SettingsGrid.CellSize = UDim2.new(0, 106, 0, 52)
SettingsGrid.CellPadding = UDim2.new(0, 10, 0, 10)
SettingsGrid.SortOrder = Enum.SortOrder.LayoutOrder
SettingsGrid.Parent = SettingsGridHolder
-- ==========================================
-- FOOTER STATUS BAR
-- ==========================================
local StatusPill = Instance.new("Frame")
StatusPill.Size = UDim2.new(1, -24, 0, 26)
StatusPill.Position = UDim2.new(0, 12, 1, -34)
StatusPill.BackgroundColor3 = Color3.fromRGB(12, 18, 32)
StatusPill.BackgroundTransparency = 0.25
StatusPill.Parent = InnerGlass
local PillCorner = Instance.new("UICorner")
PillCorner.CornerRadius = UDim.new(0, 8)
PillCorner.Parent = StatusPill
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -16, 1, 0)
StatusLabel.Position = UDim2.new(0, 8, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Hero: Default • Menu: Blue"
StatusLabel.TextColor3 = Color3.fromRGB(215, 240, 255)
StatusLabel.Font = Enum.Font.GothamSemibold
StatusLabel.TextSize = 11
StatusLabel.Parent = StatusPill
-- ==========================================
-- MINIMIZED FUTURISTIC BLUE RECTANGLE
-- ==========================================
local MiniBar = Instance.new("Frame")
MiniBar.Name = "MiniBar"
MiniBar.Size = UDim2.new(0, 395, 0, 48)
MiniBar.Position = UDim2.new(0.5, -197, 0.06, 0)
MiniBar.BackgroundColor3 = DefaultBlue
MiniBar.BorderSizePixel = 0
MiniBar.Visible = false
MiniBar.Active = true
MiniBar.Draggable = true
MiniBar.Parent = ScreenGui
local MiniCorner = Instance.new("UICorner")
MiniCorner.CornerRadius = UDim.new(0, 14)
MiniCorner.Parent = MiniBar
local MiniGrad = MainGradient:Clone()
MiniGrad.Parent = MiniBar
local MiniStroke = Instance.new("UIStroke")
MiniStroke.Color = NeonAccent
MiniStroke.Thickness = 1.8
MiniStroke.Transparency = 0.25
MiniStroke.Parent = MiniBar
local MiniInner = Instance.new("Frame")
MiniInner.Size = UDim2.new(1, -8, 1, -8)
MiniInner.Position = UDim2.new(0, 4, 0, 4)
MiniInner.BackgroundColor3 = Color3.fromRGB(8, 12, 22)
MiniInner.BackgroundTransparency = 0.35
MiniInner.Parent = MiniBar
local MiniInnerCorner = Instance.new("UICorner")
MiniInnerCorner.CornerRadius = UDim.new(0, 10)
MiniInnerCorner.Parent = MiniInner
local MiniText = Instance.new("TextLabel")
MiniText.Size = UDim2.new(1, -80, 1, 0)
MiniText.Position = UDim2.new(0, 10, 0, 0)
MiniText.BackgroundTransparency = 1
MiniText.Text = "VICTORY-BANNER—RECOLOUR, Made by @nightshift485 on tiktok💖"
MiniText.TextColor3 = Color3.fromRGB(255, 255, 255)
MiniText.Font = Enum.Font.GothamBold
MiniText.TextSize = 10.5
MiniText.TextXAlignment = Enum.TextXAlignment.Left
MiniText.TextWrapped = true
MiniText.Parent = MiniInner
local PlusBtn = Instance.new("TextButton")
PlusBtn.Size = UDim2.new(0, 30, 0, 30)
PlusBtn.Position = UDim2.new(1, -68, 0.5, -15)
PlusBtn.Text = "+"
PlusBtn.TextSize = 18
PlusBtn.Parent = MiniInner
StyleTopButton(PlusBtn, Color3.fromRGB(30, 185, 105), Color3.fromRGB(100, 255, 175))
local MiniCloseBtn = Instance.new("TextButton")
MiniCloseBtn.Size = UDim2.new(0, 30, 0, 30)
MiniCloseBtn.Position = UDim2.new(1, -34, 0.5, -15)
MiniCloseBtn.Text = "X"
MiniCloseBtn.TextSize = 14
MiniCloseBtn.Parent = MiniInner
StyleTopButton(MiniCloseBtn, Color3.fromRGB(210, 45, 65), Color3.fromRGB(255, 110, 125))
-- ==========================================
-- ORIGINAL COLOR SNAPSHOT & TRUE RESET ENGINE
-- ==========================================
local CurrentMenuLabel = "Blue"
local function UpdateStatus()
local cfg = RoleConfigs[ActiveEditRole]
local dispName = RoleDisplayNames[ActiveEditRole] or ActiveEditRole
StatusLabel.Text = dispName .. ": " .. cfg.Label .. " • Menu: " .. CurrentMenuLabel
end
local function SaveOriginalProperties(obj)
if CachedBannerParts[obj] and CachedBannerParts[obj].Orig then
return
end
local orig = {}
if obj:IsA("Frame") or obj:IsA("ImageLabel") or obj:IsA("CanvasGroup") then
orig.BackgroundColor3 = obj.BackgroundColor3
if obj:IsA("ImageLabel") then
orig.ImageColor3 = obj.ImageColor3
end
elseif obj:IsA("UIGradient") then
orig.Color = obj.Color
elseif obj:IsA("UIStroke") then
orig.Color = obj.Color
end
CachedBannerParts[obj] = {Role = "Innocent", Orig = orig}
end
local function ApplyColorToSingleObject(obj, col)
if obj:IsA("Frame") or obj:IsA("ImageLabel") or obj:IsA("CanvasGroup") then
if obj.BackgroundTransparency < 1 then
obj.BackgroundColor3 = col
end
if obj:IsA("ImageLabel") and obj.Image ~= "" then
obj.ImageColor3 = col
end
elseif obj:IsA("UIGradient") then
obj.Color = ColorSequence.new(col)
elseif obj:IsA("UIStroke") then
obj.Color = col
end
end
local function RestoreBannerToNormal(targetRole)
for obj, data in pairs(CachedBannerParts) do
if obj and obj.Parent then
if not targetRole or data.Role == targetRole then
local orig = data.Orig
local fallbackCol = DefaultRoleColors[data.Role] or DefaultRoleColors.Innocent
if orig then
if (obj:IsA("Frame") or obj:IsA("ImageLabel") or obj:IsA("CanvasGroup")) and orig.BackgroundColor3 then
obj.BackgroundColor3 = orig.BackgroundColor3
if obj:IsA("ImageLabel") and orig.ImageColor3 then
obj.ImageColor3 = orig.ImageColor3
end
elseif obj:IsA("UIGradient") and orig.Color then
obj.Color = orig.Color
elseif obj:IsA("UIStroke") and orig.Color then
obj.Color = orig.Color
end
else
ApplyColorToSingleObject(obj, fallbackCol)
end
end
end
end
end
local function ApplyColorToRoleParts(targetRole, col)
for obj, data in pairs(CachedBannerParts) do
if obj and obj.Parent and data.Role == targetRole then
ApplyColorToSingleObject(obj, col)
end
end
end
-- ==========================================
-- ROLE SWITCHING & ACCURATE COLOR WHEEL SYNC
-- ==========================================
local function RefreshWheelUIForActiveRole()
local cfg = RoleConfigs[ActiveEditRole]
local dispName = RoleDisplayNames[ActiveEditRole] or ActiveEditRole
PrevTitle.Text = string.upper(dispName)
RainbowToggleBtn.Text = "🌈 RAINBOW " .. string.upper(dispName)
-- Exact inverse mapping for rbxassetid://6020299385 (0 = Top Red, counter-clockwise)
local angle = cfg.H * 2 * math.pi
local dist = cfg.S * 0.5
local normX = 0.5 - math.sin(angle) * dist
local normY = 0.5 - math.cos(angle) * dist
WheelCursor.Position = UDim2.new(normX, 0, normY, 0)
ValKnob.Position = UDim2.new(0.5, 0, 1 - cfg.V, 0)
ValGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromHSV(cfg.H, cfg.S, 1)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
})
if cfg.Rainbow then
HexLabel.Text = "RAINBOW"
RGBLabel.Text = "Dynamic Cycle"
elseif cfg.Color then
ColorSwatch.BackgroundColor3 = cfg.Color
local r = math.floor(cfg.Color.R * 255 + 0.5)
local g = math.floor(cfg.Color.G * 255 + 0.5)
local b = math.floor(cfg.Color.B * 255 + 0.5)
HexLabel.Text = string.format("#%02X%02X%02X", r, g, b)
RGBLabel.Text = string.format("%d, %d, %d", r, g, b)
else
ColorSwatch.BackgroundColor3 = DefaultRoleColors[ActiveEditRole]
HexLabel.Text = "DEFAULT"
RGBLabel.Text = (ActiveEditRole == "TimesUp") and "Normal Gray" or "Normal Banner"
end
for rKey, btn in pairs(RoleButtons) do
if rKey == ActiveEditRole then
btn.BackgroundTransparency = 0.2
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
else
btn.BackgroundTransparency = 1
btn.TextColor3 = Color3.fromRGB(175, 200, 230)
end
end
UpdateStatus()
end
for roleKey, btn in pairs(RoleButtons) do
btn.MouseButton1Click:Connect(function()
ActiveEditRole = roleKey
RefreshWheelUIForActiveRole()
end)
end
local function UpdateFromWheel()
local cfg = RoleConfigs[ActiveEditRole]
cfg.Rainbow = false
local chosen = Color3.fromHSV(cfg.H, cfg.S, cfg.V)
cfg.Color = chosen
ColorSwatch.BackgroundColor3 = chosen
ValGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromHSV(cfg.H, cfg.S, 1)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
})
local r = math.floor(chosen.R * 255 + 0.5)
local g = math.floor(chosen.G * 255 + 0.5)
local b = math.floor(chosen.B * 255 + 0.5)
local hex = string.format("#%02X%02X%02X", r, g, b)
HexLabel.Text = hex
RGBLabel.Text = string.format("%d, %d, %d", r, g, b)
cfg.Label = hex
UpdateStatus()
ApplyColorToRoleParts(ActiveEditRole, chosen)
end
local function ProcessWheelInput(inputPos)
local cfg = RoleConfigs[ActiveEditRole]
local absPos = ColorWheelImg.AbsolutePosition
local absSize = ColorWheelImg.AbsoluteSize
local center = absPos + (absSize / 2)
local radius = absSize.X / 2
local delta = inputPos - center
local dist = delta.Magnitude
if dist > radius then
delta = delta.Unit * radius
dist = radius
end
-- Calibrated for rbxassetid://6020299385 (Top = Red 0.0, Left = Green, Bottom = Blue/Cyan, Right = Magenta)
local angle = math.atan2(-delta.X, -delta.Y)
cfg.H = ((angle / (2 * math.pi)) + 1) % 1
cfg.S = math.clamp(dist / radius, 0, 1)
local normX = 0.5 + (delta.X / absSize.X)
local normY = 0.5 + (delta.Y / absSize.Y)
WheelCursor.Position = UDim2.new(normX, 0, normY, 0)
UpdateFromWheel()
end
local function ProcessValInput(inputPos)
local cfg = RoleConfigs[ActiveEditRole]
local absPos = ValSlider.AbsolutePosition
local absSize = ValSlider.AbsoluteSize
local relY = math.clamp((inputPos.Y - absPos.Y) / absSize.Y, 0, 1)
cfg.V = 1 - relY
ValKnob.Position = UDim2.new(0.5, 0, relY, 0)
UpdateFromWheel()
end
ColorWheelImg.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
DraggingWheel = true
MainFrame.Draggable = false
ProcessWheelInput(Vector2.new(input.Position.X, input.Position.Y))
end
end)
ValSlider.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
DraggingVal = true
MainFrame.Draggable = false
ProcessValInput(Vector2.new(input.Position.X, input.Position.Y))
end
end)
table.insert(Connections, UserInputService.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if DraggingWheel then
ProcessWheelInput(Vector2.new(input.Position.X, input.Position.Y))
elseif DraggingVal then
ProcessValInput(Vector2.new(input.Position.X, input.Position.Y))
end
end
end))
table.insert(Connections, UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if DraggingWheel or DraggingVal then
DraggingWheel = false
DraggingVal = false
MainFrame.Draggable = true
end
end
end))
RainbowToggleBtn.MouseButton1Click:Connect(function()
local cfg = RoleConfigs[ActiveEditRole]
cfg.Rainbow = true
cfg.Color = nil
cfg.Label = "Rainbow 🌈"
RefreshWheelUIForActiveRole()
end)
ResetBannerBtn.MouseButton1Click:Connect(function()
local cfg = RoleConfigs[ActiveEditRole]
cfg.Rainbow = false
cfg.Color = nil
cfg.Label = "Default"
RestoreBannerToNormal(ActiveEditRole)
RefreshWheelUIForActiveRole()
end)
-- ==========================================
-- POPULATE SETTINGS TAB (MENU THEME)
-- ==========================================
for i, colData in ipairs(MenuColors) do
local Btn = Instance.new("TextButton")
Btn.Name = colData.Name .. "MenuBtn"
Btn.LayoutOrder = i
Btn.Text = colData.Name
Btn.Font = Enum.Font.GothamBold
Btn.TextSize = 12
Btn.AutoButtonColor = false
Btn.Parent = SettingsGridHolder
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Btn
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(255, 255, 255)
Stroke.Thickness = 1.2
Stroke.Transparency = 0.55
Stroke.Parent = Btn
if colData.Value == "RAINBOW" then
Btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
local TxtStroke = Instance.new("UIStroke")
TxtStroke.Thickness = 1.4
TxtStroke.Parent = Btn
local Grad = Instance.new("UIGradient")
Grad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 45, 45)),
ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 195, 25)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(45, 225, 95)),
ColorSequenceKeypoint.new(0.75, Color3.fromRGB(35, 145, 255)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(165, 55, 255))
})
Grad.Parent = Btn
else
Btn.BackgroundColor3 = colData.Value
Btn.TextColor3 = (colData.Name == "White" or colData.Name == "Yellow") and Color3.fromRGB(18, 20, 26) or Color3.fromRGB(255, 255, 255)
end
Btn.MouseEnter:Connect(function()
TweenService:Create(Stroke, TweenInfo.new(0.15), {Transparency = 0.1, Thickness = 1.8}):Play()
end)
Btn.MouseLeave:Connect(function()
TweenService:Create(Stroke, TweenInfo.new(0.15), {Transparency = 0.55, Thickness = 1.2}):Play()
end)
Btn.MouseButton1Click:Connect(function()
if colData.Value == "RAINBOW" then
IsRainbowMenu = true
CurrentMenuLabel = "Rainbow 🌈"
else
IsRainbowMenu = false
MainFrame.BackgroundColor3 = colData.Value
MiniBar.BackgroundColor3 = colData.Value
local accent = colData.Name == "Blue" and NeonAccent or colData.Value
MainStroke.Color = accent
MiniStroke.Color = accent
TopGlowBar.BackgroundColor3 = accent
CurrentMenuLabel = colData.Name
end
UpdateStatus()
end)
end
-- ==========================================
-- TAB & WINDOW CONTROLS
-- ==========================================
BannerTabBtn.MouseButton1Click:Connect(function()
BannerPage.Visible = true
SettingsPage.Visible = false
BannerTabBtn.BackgroundTransparency = 0.25
BannerTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SettingsTabBtn.BackgroundTransparency = 1
SettingsTabBtn.TextColor3 = Color3.fromRGB(175, 200, 235)
end)
SettingsTabBtn.MouseButton1Click:Connect(function()
BannerPage.Visible = false
SettingsPage.Visible = true
SettingsTabBtn.BackgroundTransparency = 0.25
SettingsTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BannerTabBtn.BackgroundTransparency = 1
BannerTabBtn.TextColor3 = Color3.fromRGB(175, 200, 235)
end)
MinBtn.MouseButton1Click:Connect(function()
MainFrame.Visible = false
MiniBar.Visible = true
end)
PlusBtn.MouseButton1Click:Connect(function()
MiniBar.Visible = false
MainFrame.Visible = true
end)
local function DestroyAll()
RestoreBannerToNormal(nil)
for _, conn in ipairs(Connections) do
if conn.Connected then conn:Disconnect() end
end
table.clear(CachedBannerParts)
ScreenGui:Destroy()
end
CloseBtn.MouseButton1Click:Connect(DestroyAll)
MiniCloseBtn.MouseButton1Click:Connect(DestroyAll)
-- ==========================================
-- STRICT VICTORY + TIME'S UP BANNER DETECTOR
-- ==========================================
local function NormalizeString(str)
local s = string.lower(tostring(str or ""))
s = string.gsub(s, "%p", "")
return s
end
local IgnoreKeywords = {
"vs", "saved the day", "default knife", "default gun", "weapon", "killed"
}
local function ShouldIgnoreContainer(container)
if not container or container:IsA("ScreenGui") then return true end
local nameNorm = NormalizeString(container.Name)
for _, bad in ipairs(IgnoreKeywords) do
if string.find(nameNorm, bad, 1, true) then
return true
end
end
for _, desc in ipairs(container:GetDescendants()) do
if desc:IsA("TextLabel") or desc:IsA("TextButton") then
local txt = NormalizeString(desc.Text)
if txt == "vs" or string.find(txt, "saved the day", 1, true) or string.find(txt, "default knife", 1, true) then
return true
end
end
end
return false
end
local function IsTimesUpMatch(normStr)
return string.find(normStr, "times up", 1, true) ~= nil
or string.find(normStr, "timesup", 1, true) ~= nil
or string.find(normStr, "time up", 1, true) ~= nil
or string.find(normStr, "timeup", 1, true) ~= nil
or string.find(normStr, "out of time", 1, true) ~= nil
end
local function DetectBannerCategory(container)
local combined = NormalizeString(container.Name)
for _, desc in ipairs(container:GetDescendants()) do
if desc:IsA("TextLabel") or desc:IsA("TextButton") then
combined = combined .. " " .. NormalizeString(desc.Text)
end
end
if IsTimesUpMatch(combined) then
return "TimesUp"
elseif string.find(combined, "hero", 1, true) then
return "Hero"
elseif string.find(combined, "murderer", 1, true) then
return "Murderer"
elseif string.find(combined, "sheriff", 1, true) then
return "Sheriff"
else
return "Innocent"
end
end
local function IsTargetBannerLabel(obj)
if obj:IsDescendantOf(ScreenGui) then return false end
local nameNorm = NormalizeString(obj.Name)
if string.find(nameNorm, "victory", 1, true)
or string.find(nameNorm, "victors", 1, true)
or IsTimesUpMatch(nameNorm) then
return true
end
if obj:IsA("TextLabel") or obj:IsA("TextButton") then
local txtNorm = NormalizeString(obj.Text)
if string.find(txtNorm, "victory", 1, true)
or string.find(txtNorm, "victors", 1, true)
or IsTimesUpMatch(txtNorm) then
return true
end
end
return false
end
local function RegisterTargetBanner(labelObj)
if not labelObj or labelObj:IsDescendantOf(ScreenGui) then return end
local bannerContainer = labelObj.Parent
if bannerContainer and not bannerContainer:IsA("ScreenGui") and not ShouldIgnoreContainer(bannerContainer) then
local detectedCategory = DetectBannerCategory(bannerContainer)
local candidates = {labelObj, bannerContainer}
for _, child in ipairs(bannerContainer:GetChildren()) do
if not ShouldIgnoreContainer(child) then
table.insert(candidates, child)
for _, sub in ipairs(child:GetChildren()) do
table.insert(candidates, sub)
end
end
end
for _, item in ipairs(candidates) do
if item:IsA("Frame") or item:IsA("ImageLabel") or item:IsA("CanvasGroup") or item:IsA("UIGradient") or item:IsA("UIStroke") then
SaveOriginalProperties(item)
CachedBannerParts[item].Role = detectedCategory
end
end
end
end
local function ScanObject(obj)
if IsTargetBannerLabel(obj) then
RegisterTargetBanner(obj)
end
end
for _, obj in ipairs(PlayerGui:GetDescendants()) do
ScanObject(obj)
end
table.insert(Connections, PlayerGui.DescendantAdded:Connect(function(obj)
task.defer(function()
if obj and obj.Parent then
ScanObject(obj)
if obj:IsA("TextLabel") or obj:IsA("TextButton") then
table.insert(Connections, obj:GetPropertyChangedSignal("Text"):Connect(function()
if obj and obj.Parent then
ScanObject(obj)
end
end))
end
end
end)
end))
table.insert(Connections, PlayerGui.DescendantRemoving:Connect(function(obj)
CachedBannerParts[obj] = nil
end))
-- Initialize default wheel cursor positions
RefreshWheelUIForActiveRole()
-- Zero-Lag Render Loop
table.insert(Connections, RunService.Heartbeat:Connect(function(dt)
Hue = (Hue + dt * 0.35) % 1
local rainbowCol = Color3.fromHSV(Hue, 0.9, 1)
if IsRainbowMenu then
MainFrame.BackgroundColor3 = rainbowCol
MiniBar.BackgroundColor3 = rainbowCol
MainStroke.Color = rainbowCol
MiniStroke.Color = rainbowCol
TopGlowBar.BackgroundColor3 = rainbowCol
end
if RoleConfigs[ActiveEditRole].Rainbow then
ColorSwatch.BackgroundColor3 = rainbowCol
end
for obj, data in pairs(CachedBannerParts) do
if obj and obj.Parent then
local cfg = RoleConfigs[data.Role]
local targetCol = cfg and (cfg.Rainbow and rainbowCol or cfg.Color) or nil
if targetCol then
ApplyColorToSingleObject(obj, targetCol)
end
else
CachedBannerParts[obj] = nil
end
end
end))
