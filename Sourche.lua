--[[
    KeinerHub Free — Duels Script
    Reconstructed from Luarmor/Genv execution log
    Script Key: 387a5df3b561f6821c25654316d0e352
    Target:     CoreGui.<fingerprint>.KeinerHub_Free
--]]

--[ Services ]--
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")

--[ Constants ]--
local LocalPlayer  = Players.LocalPlayer
local CoreGui      = game:GetService("CoreGui")

-- Identity / loader
local SCRIPT_KEY   = "387a5df3b561f6821c25654316d0e352"
local FINGERPRINT  = "d471feb1cd225a3add78c0fc8ad2cab8955a204cd004d79be0a06b84f468dc5d"
local DISCORD      = "https://discord.gg/jzNa87tX"
local PREMIUM_URL  = "https://discord.gg/jzNa87tX"  -- LinkButton target
local VERSION      = "KEINER DUELS FREE"

-- Colour palette (cyan/blue theme, extracted from log)
local C_BG_PANEL    = Color3.new(0.0392157, 0.0470588, 0.0705882)  -- #0A0C12 main panel
local C_BG_ROW      = Color3.new(0.0470588, 0.054902,  0.0784314)  -- #0C0E14 row bg
local C_BG_ELEM     = Color3.new(0.0980392, 0.117647,  0.156863)   -- #191E28 input track bg
local C_BG_TOGGLE   = Color3.new(0.137255,  0.156863,  0.196078)   -- #232832 toggle track
local C_BG_KNOB     = Color3.new(0.705882,  0.745098,  0.784314)   -- #B4BEC8 knob (off)
local C_ACCENT      = Color3.new(0,          0.784314,  1)          -- #00C8FF primary cyan
local C_ACCENT_DIM  = Color3.new(0,          0.54902,   0.784314)   -- #008CC8 dimmed border
local C_ACCENT_DARK = Color3.new(0,          0.627451,  0.862745)   -- #00A0DC stroke
local C_FILL        = Color3.new(0,          0.705882,  1)          -- #00B4FF progress fill
local C_TEXT_MAIN   = Color3.new(0.862745,   0.901961,  0.960784)   -- #DCE6F5 primary text
local C_TEXT_DIM    = Color3.new(0.313726,   0.470588,  0.627451)   -- #5078A0 muted text
local C_TEXT_LABEL  = Color3.new(0.313726,   0.666667,  0.862745)   -- #50AADC input label
local C_PREMIUM_BG  = Color3.new(0.0235294,  0.0313726, 0.0627451)  -- #060810 premium frame
local C_BTN_SAVE    = Color3.new(0.0392157,  0.0392157, 0.0588235)  -- #0A0A0F save btn text
local C_DIVIDER     = Color3.new(0,          0.54902,   0.784314)   -- divider line

-- UIStroke gradient for main panel border (cyan sweep)
local BORDER_GRADIENT = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.new(0, 0.784314, 1)),
    ColorSequenceKeypoint.new(0.3, Color3.new(0.313726, 1, 0)),       -- never reached; midpoint
    ColorSequenceKeypoint.new(0.7, Color3.new(0, 0.784314, 1)),
    ColorSequenceKeypoint.new(1,   Color3.new(0.313726, 1, 0)),
})

-- Decorative particle dots (initial positions + colours, extracted from first frame of log)
-- Each entry: { pos = UDim2, color = Color3, alpha = number, size = number (px) }
local PARTICLE_DOTS = {
    { pos = UDim2.new(0.935387015, 0, 0.828996539, 0), color = Color3.new(0, 0.980392, 1), alpha = 0.48, sz = 4 },
    { pos = UDim2.new(0.687979519, 0, 0.868947268, 0), color = Color3.new(0, 0.866667, 1), alpha = 0.34, sz = 2 },
    { pos = UDim2.new(0.938906848, 0, 0.470610648, 0), color = Color3.new(0, 0.807843, 1), alpha = 0.38, sz = 2 },
    { pos = UDim2.new(0.845128,    0, 0.175913364, 0), color = Color3.new(0, 0.745098, 1), alpha = 0.38, sz = 2 },
    { pos = UDim2.new(0.416404665, 0, 0.488712639, 0), color = Color3.new(0, 0.843137, 1), alpha = 0.35, sz = 3 },
    { pos = UDim2.new(0.463953137, 0, 0.0697143972, 0), color = Color3.new(0, 0.654902, 1), alpha = 0.29, sz = 3 },
    { pos = UDim2.new(0.63805145,  0, 0.65667206,  0), color = Color3.new(0, 0.654902, 1), alpha = 0.24, sz = 3 },
    { pos = UDim2.new(0.683812618, 0, 0.0369348004, 0), color = Color3.new(0, 0.937255, 1), alpha = 0.47, sz = 2 },
    { pos = UDim2.new(0.772787273, 0, 0.0748345628, 0), color = Color3.new(0, 0.65098,  1), alpha = 0.44, sz = 2 },
    { pos = UDim2.new(0.47224471,  0, 0.343063414, 0), color = Color3.new(0, 0.894118, 1), alpha = 0.20, sz = 2 },
    { pos = UDim2.new(0.766152918, 0, 0.424744964, 0), color = Color3.new(0, 0.92549,  1), alpha = 0.49, sz = 2 },
    { pos = UDim2.new(0.452158064, 0, 0.467610449, 0), color = Color3.new(0, 0.929412, 1), alpha = 0.26, sz = 2 },
    { pos = UDim2.new(0.474794418, 0, 0.498737276, 0), color = Color3.new(0, 0.784314, 1), alpha = 0.27, sz = 2 },
    { pos = UDim2.new(0.257184595, 0, 0.757384062, 0), color = Color3.new(0, 0.976471, 1), alpha = 0.51, sz = 2 },
    { pos = UDim2.new(0.515126526, 0, 0.557786167, 0), color = Color3.new(0, 0.976471, 1), alpha = 0.33, sz = 2 },
    { pos = UDim2.new(0.355997831, 0, 0.572488487, 0), color = Color3.new(0, 0.976471, 1), alpha = 0.33, sz = 2 },
    { pos = UDim2.new(0.960226059, 0, 0.0122859236, 0), color = Color3.new(0, 0.733333, 1), alpha = 0.33, sz = 2 },
    { pos = UDim2.new(0.124334991, 0, 0.895980775, 0), color = Color3.new(0, 0.823529, 1), alpha = 0.45, sz = 2 },
    { pos = UDim2.new(0.529584646, 0, 0.91095382,  0), color = Color3.new(0, 0.917647, 1), alpha = 0.45, sz = 2 },
    { pos = UDim2.new(0.901559412, 0, 0.312898159, 0), color = Color3.new(0, 0.701961, 1), alpha = 0.31, sz = 2 },
    { pos = UDim2.new(0.967166901, 0, 0.965758324, 0), color = Color3.new(0, 0.639216, 1), alpha = 0.31, sz = 2 },
    { pos = UDim2.new(0.686596692, 0, 0.19805868,  0), color = Color3.new(0, 0.721569, 1), alpha = 0.31, sz = 2 },
    { pos = UDim2.new(0.695360303, 0, 0.0755192563, 0), color = Color3.new(0, 0.737255, 1), alpha = 0.31, sz = 2 },
    { pos = UDim2.new(0.199073598, 0, 0.369404942, 0), color = Color3.new(0, 0.737255, 1), alpha = 0.31, sz = 2 },
    { pos = UDim2.new(0.456617326, 0, 0.229113325, 0), color = Color3.new(0, 0.737255, 1), alpha = 0.31, sz = 2 },
}

-- Default values
local DEFAULT_SPEED     = 44
local DEFAULT_STEAL     = 29
local DEFAULT_INF_JUMP_POWER = 80
local DEFAULT_GRAB_CD   = 0.2
local DEFAULT_STEAL_RANGE = 66

--[ Loader phase ]--
loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/" .. SCRIPT_KEY .. ".lua"))()

--[ Pre-GUI cleanup ]--
-- Destroy previous map borders and old GUI if present
if workspace:FindFirstChild("Map") then
    local borders = workspace.Map:FindFirstChild("Borders")
    if borders then borders:Destroy() end
end
local existing = CoreGui:FindFirstChild("LemonHub_Free", true)
if existing then existing:Destroy() end

--[ State ]--
local toggleStates = {}   -- [featureName] = bool
local speedValue        = DEFAULT_SPEED
local stealSpeedValue   = DEFAULT_STEAL
local infJumpPower      = DEFAULT_INF_JUMP_POWER
local grabCooldown      = DEFAULT_GRAB_CD
local stealRange        = DEFAULT_STEAL_RANGE
local speedEnabled      = false
local guiOpen           = true

-- Runtime connections (populated in Logic section)
local speedConn, jumpConn, antiRagConn, stealConn

--[ UI Construction ]--

-- ── Root ScreenGui ─────────────────────────────────────────────────────────────
local ScreenGui               = Instance.new("ScreenGui")
ScreenGui.Name                = "KeinerHub_Free"
ScreenGui.ZIndexBehavior      = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn        = false
ScreenGui.Parent              = CoreGui

-- ── Minimise / toggle button (circular, top-left) ─────────────────────────────
local ToggleBtn               = Instance.new("TextButton", ScreenGui)
ToggleBtn.Text                = "LH"
ToggleBtn.Font                = Enum.Font.GothamBold
ToggleBtn.TextSize            = 14
ToggleBtn.TextColor3          = C_ACCENT
ToggleBtn.BackgroundColor3    = C_BG_ROW
ToggleBtn.Size                = UDim2.new(0, 44, 0, 44)
ToggleBtn.Position            = UDim2.new(0, 18, 0.300000012, 0)
ToggleBtn.ZIndex              = 999
ToggleBtn.BorderSizePixel     = 0

local ToggleBtnCorner         = Instance.new("UICorner", ToggleBtn)
ToggleBtnCorner.CornerRadius  = UDim.new(1, 0)

local ToggleBtnStroke         = Instance.new("UIStroke", ToggleBtn)
ToggleBtnStroke.Color         = C_ACCENT_DARK
ToggleBtnStroke.Thickness     = 1.5

-- Scale for mobile: UIScale applied on TouchEnabled devices
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    local sc        = Instance.new("UIScale", ToggleBtn)
    sc.Scale        = 0.6
end

-- ── Main Panel ─────────────────────────────────────────────────────────────────
local Main                    = Instance.new("Frame", ScreenGui)
Main.Name                     = "Main"
Main.BackgroundColor3         = C_BG_PANEL
Main.BorderSizePixel          = 0
Main.Size                     = UDim2.new(0, 380, 0, 480)
Main.Position                 = UDim2.new(0.5, -190, 0.5, -240)
Main.ClipsDescendants         = true
Main.Visible                  = true

local MainCorner              = Instance.new("UICorner", Main)
MainCorner.CornerRadius       = UDim.new(0, 14)

local MainStroke              = Instance.new("UIStroke", Main)
MainStroke.Thickness          = 2
MainStroke.ApplyStrokeMode    = Enum.ApplyStrokeMode.Border
MainStroke.LineJoinMode       = Enum.LineJoinMode.Round

local MainBorderGradient      = Instance.new("UIGradient", MainStroke)
MainBorderGradient.Color      = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.new(0, 0.784314, 1)),
    ColorSequenceKeypoint.new(0.3, Color3.new(0.313726, 1, 0)),
    ColorSequenceKeypoint.new(0.7, Color3.new(0, 0.784314, 1)),
    ColorSequenceKeypoint.new(1,   Color3.new(0.313726, 1, 0)),
})
MainBorderGradient.Rotation   = 0

-- ── Decorative particle dots (static, animated in Logic section) ───────────────
local particleDotFrames = {}
for _, dot in ipairs(PARTICLE_DOTS) do
    local f                      = Instance.new("Frame", Main)
    f.Size                       = UDim2.new(0, dot.sz, 0, dot.sz)
    f.Position                   = dot.pos
    f.BackgroundColor3           = dot.color
    f.BackgroundTransparency     = dot.alpha
    f.BorderSizePixel            = 0
    f.ZIndex                     = 1
    local fc                     = Instance.new("UICorner", f)
    fc.CornerRadius              = UDim.new(1, 0)
    table.insert(particleDotFrames, f)
end

-- ── Title bar ──────────────────────────────────────────────────────────────────
local TitleBar                = Instance.new("Frame", Main)
TitleBar.BackgroundTransparency = 1
TitleBar.Size                 = UDim2.new(1, 0, 0, 48)
TitleBar.ZIndex               = 5

local TitleLabel              = Instance.new("TextLabel", TitleBar)
TitleLabel.Text               = VERSION
TitleLabel.Font               = Enum.Font.GothamBold
TitleLabel.TextSize           = 16
TitleLabel.TextColor3         = C_ACCENT
TitleLabel.BackgroundTransparency = 1
TitleLabel.Size               = UDim2.new(1, 0, 0, 22)
TitleLabel.Position           = UDim2.new(0, 0, 0, 5)
TitleLabel.TextXAlignment     = Enum.TextXAlignment.Center
TitleLabel.ZIndex             = 6

local DiscordLabel            = Instance.new("TextLabel", TitleBar)
DiscordLabel.Text             = DISCORD
DiscordLabel.Font             = Enum.Font.GothamMedium
DiscordLabel.TextSize         = 10
DiscordLabel.TextColor3       = Color3.new(0.313726, 0.627451, 0.784314)
DiscordLabel.BackgroundTransparency = 1
DiscordLabel.Size             = UDim2.new(1, 0, 0, 14)
DiscordLabel.Position         = UDim2.new(0, 0, 0, 28)
DiscordLabel.TextXAlignment   = Enum.TextXAlignment.Center

local CloseBtn                = Instance.new("TextButton", TitleBar)
CloseBtn.Text                 = "X"
CloseBtn.TextSize             = 16
CloseBtn.TextColor3           = Color3.new(1, 0.313726, 0.313726)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Size                 = UDim2.new(0, 48, 0, 48)
CloseBtn.Position             = UDim2.new(1, -48, 0, 0)
CloseBtn.ZIndex               = 7

-- Divider line below title
local TitleDivider            = Instance.new("Frame", Main)
TitleDivider.BackgroundColor3 = C_DIVIDER
TitleDivider.BackgroundTransparency = 0.6
TitleDivider.Size             = UDim2.new(0.920000017, 0, 0, 1)
TitleDivider.Position         = UDim2.new(0.0399999991, 0, 0, 48)
TitleDivider.BorderSizePixel  = 0

-- Drag handle (invisible frame over title bar for dragging)
local DragHandle              = Instance.new("Frame", Main)
DragHandle.BackgroundTransparency = 1
DragHandle.Size               = UDim2.new(1, 0, 0, 48)
DragHandle.ZIndex             = 5

-- ── Scrolling content area ─────────────────────────────────────────────────────
local ScrollFrame             = Instance.new("ScrollingFrame", Main)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel   = 0
ScrollFrame.Size              = UDim2.new(1, -20, 1, -60)
ScrollFrame.Position          = UDim2.new(0, 10, 0, 55)
ScrollFrame.CanvasSize        = UDim2.new(0, 0, 0, 0)
ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = C_FILL
ScrollFrame.ZIndex            = 4
ScrollFrame.ClipsDescendants  = true

local ScrollLayout            = Instance.new("UIListLayout", ScrollFrame)
ScrollLayout.Padding          = UDim.new(0, 6)
ScrollLayout.SortOrder        = Enum.SortOrder.LayoutOrder

--[ Helper: build a toggle row ]--
-- Returns the root Frame and the toggle button so click logic can be connected.
local function MakeToggleRow(labelText, layoutOrder)
    local Row                  = Instance.new("Frame", ScrollFrame)
    Row.Size                   = UDim2.new(1, 0, 0, 38)
    Row.BackgroundTransparency = 1
    Row.LayoutOrder            = layoutOrder
    Row.ZIndex                 = 4

    local Label                = Instance.new("TextLabel", Row)
    Label.Text                 = labelText
    Label.TextSize             = 13
    Label.Font                 = Enum.Font.GothamBold
    Label.TextColor3           = C_TEXT_MAIN
    Label.BackgroundTransparency = 1
    Label.Size                 = UDim2.new(1, -68, 1, 0)
    Label.Position             = UDim2.new(0, 10, 0, 0)
    Label.TextXAlignment       = Enum.TextXAlignment.Left
    Label.TextTruncate         = Enum.TextTruncate.AtEnd
    Label.ZIndex               = 5

    -- Status dot (small coloured indicator to the right of label)
    local StatusDot            = Instance.new("Frame", Row)
    StatusDot.Size             = UDim2.new(0, 5, 0, 5)
    StatusDot.Position         = UDim2.new(1, -56, 0.5, -2)
    StatusDot.BackgroundColor3 = Color3.new(0.313726, 0.470588, 0.627451)
    StatusDot.BackgroundTransparency = 0.5
    StatusDot.BorderSizePixel  = 0
    local StatusDotCorner      = Instance.new("UICorner", StatusDot)
    StatusDotCorner.CornerRadius = UDim.new(1, 0)

    -- Toggle track (pill-shaped background)
    local Track                = Instance.new("Frame", Row)
    Track.Size                 = UDim2.new(0, 38, 0, 20)
    Track.Position             = UDim2.new(1, -48, 0.5, -10)
    Track.BackgroundColor3     = C_BG_TOGGLE
    Track.BorderSizePixel      = 0
    local TrackCorner          = Instance.new("UICorner", Track)
    TrackCorner.CornerRadius   = UDim.new(1, 0)

    -- Knob
    local Knob                 = Instance.new("Frame", Track)
    Knob.Size                  = UDim2.new(0, 16, 0, 16)
    Knob.Position              = UDim2.new(0, 2, 0, 2)
    Knob.BackgroundColor3      = C_BG_KNOB
    Knob.BorderSizePixel       = 0
    Knob.ZIndex                = 6
    local KnobCorner           = Instance.new("UICorner", Knob)
    KnobCorner.CornerRadius    = UDim.new(1, 0)

    -- Invisible full-row click button on top
    local Btn                  = Instance.new("TextButton", Row)
    Btn.Text                   = ""
    Btn.Size                   = UDim2.new(1, 0, 1, 0)
    Btn.BackgroundTransparency = 1
    Btn.ZIndex                 = 7

    -- Return references needed for wiring
    return Row, Btn, Knob, Track, StatusDot
end

--[ Helper: build a slider/input row ]--
local function MakeInputRow(labelText, subLabel, defaultVal, layoutOrder)
    local Row                  = Instance.new("Frame", ScrollFrame)
    Row.Size                   = UDim2.new(1, 0, 0, 32)
    Row.BackgroundTransparency = 1
    Row.LayoutOrder            = layoutOrder
    Row.ZIndex                 = 4

    local LabelTop             = Instance.new("TextLabel", Row)
    LabelTop.Text              = labelText
    LabelTop.TextColor3        = C_TEXT_DIM
    LabelTop.Font              = Enum.Font.GothamBold
    LabelTop.TextSize          = 13
    LabelTop.BackgroundTransparency = 1
    LabelTop.Size              = UDim2.new(1, -68, 1, 0)
    LabelTop.Position          = UDim2.new(0, 10, 0, 0)
    LabelTop.TextXAlignment    = Enum.TextXAlignment.Left
    LabelTop.ZIndex            = 4

    local SubLabelEl           = Instance.new("TextLabel", Row)
    SubLabelEl.Text            = subLabel
    SubLabelEl.TextColor3      = C_TEXT_LABEL
    SubLabelEl.Font            = Enum.Font.GothamBold
    SubLabelEl.TextSize        = 11
    SubLabelEl.BackgroundTransparency = 1
    SubLabelEl.Size            = UDim2.new(0.550000012, 0, 0, 12)
    SubLabelEl.Position        = UDim2.new(0, 10, 0, 2)
    SubLabelEl.ZIndex          = 5

    -- Value TextBox
    local ValueBox             = Instance.new("TextBox", Row)
    ValueBox.Font              = Enum.Font.GothamBold
    ValueBox.TextSize          = 11
    ValueBox.TextColor3        = C_TEXT_MAIN
    ValueBox.BackgroundTransparency = 1
    ValueBox.Size              = UDim2.new(0, 48, 0, 14)
    ValueBox.ClearTextOnFocus  = false
    ValueBox.Position          = UDim2.new(1, -56, 0, 1)
    ValueBox.TextXAlignment    = Enum.TextXAlignment.Right
    ValueBox.Text              = tostring(defaultVal)
    ValueBox.ZIndex            = 8

    -- Track bar background
    local TrackBg              = Instance.new("Frame", Row)
    TrackBg.Size               = UDim2.new(1, -20, 0, 4)
    TrackBg.Position           = UDim2.new(0, 10, 0, 19)
    TrackBg.BackgroundColor3   = C_BG_ELEM
    TrackBg.BorderSizePixel    = 0
    local TBCorner             = Instance.new("UICorner", TrackBg)
    TBCorner.CornerRadius      = UDim.new(1, 0)

    -- Track fill
    local TrackFill            = Instance.new("Frame", TrackBg)
    TrackFill.Size             = UDim2.new(0, 0, 1, 0)
    TrackFill.BackgroundColor3 = C_FILL
    TrackFill.BorderSizePixel  = 0
    local TFCorner             = Instance.new("UICorner", TrackFill)
    TFCorner.CornerRadius      = UDim.new(1, 0)

    -- Drag thumb
    local Thumb                = Instance.new("Frame", TrackBg)
    Thumb.Size                 = UDim2.new(0, 10, 0, 10)
    Thumb.AnchorPoint          = Vector2.new(0.5, 0.5)
    Thumb.Position             = UDim2.new(0, 0, 0.5, 0)
    Thumb.BackgroundColor3     = C_ACCENT
    Thumb.BorderSizePixel      = 0
    local ThumbCorner          = Instance.new("UICorner", Thumb)
    ThumbCorner.CornerRadius   = UDim.new(1, 0)

    -- Invisible drag button over track
    local DragBtn              = Instance.new("TextButton", TrackBg)
    DragBtn.Size               = UDim2.new(1, 0, 0, 20)
    DragBtn.Position           = UDim2.new(0, 0, 0.5, -10)
    DragBtn.BackgroundTransparency = 1
    DragBtn.Text               = ""
    DragBtn.ZIndex             = 8

    return Row, ValueBox, TrackFill, Thumb, DragBtn
end

--[ Helper: keybind row (labelled badge + name) ]--
local function MakeKeybindRow(badge, labelText, layoutOrder)
    local Row                  = Instance.new("Frame", ScrollFrame)
    Row.Size                   = UDim2.new(1, 0, 0, 38)
    Row.BackgroundTransparency = 1
    Row.LayoutOrder            = layoutOrder
    Row.ZIndex                 = 4

    local Badge                = Instance.new("TextLabel", Row)
    Badge.Text                 = badge
    Badge.TextColor3           = Color3.new(0.0392157, 0.0392157, 0.0588235)
    Badge.BackgroundColor3     = C_ACCENT
    Badge.Size                 = UDim2.new(0, 20, 0, 20)
    Badge.Position             = UDim2.new(0, 8, 0, 9)
    Badge.TextXAlignment       = Enum.TextXAlignment.Center
    Badge.TextSize             = 11
    Badge.Font                 = Enum.Font.GothamBold
    Badge.ZIndex               = 5
    local BadgeCorner          = Instance.new("UICorner", Badge)
    BadgeCorner.CornerRadius   = UDim.new(0, 5)

    local Lbl                  = Instance.new("TextLabel", Row)
    Lbl.Text                   = labelText
    Lbl.TextColor3             = C_TEXT_MAIN
    Lbl.BackgroundTransparency = 1
    Lbl.Size                   = UDim2.new(1, -92, 1, 0)
    Lbl.Position               = UDim2.new(0, 34, 0, 0)
    Lbl.TextXAlignment         = Enum.TextXAlignment.Left
    Lbl.TextSize               = 13
    Lbl.Font                   = Enum.Font.GothamBold
    Lbl.ZIndex                 = 5

    return Row
end

-- ── Build all rows in order ────────────────────────────────────────────────────

-- Toggle rows (order 1, 3, 5, 7, 9, 11, 13)
local _, SpeedBtn,       SpeedKnob,      SpeedTrack,    _  = MakeToggleRow("Speed Boost",      1)
local _, StealBtn,       StealKnob,      StealTrack,    _  = MakeToggleRow("Speed While Stealing", 3)
local _, AntiRagBtn,     AntiRagKnob,    AntiRagTrack,  _  = MakeToggleRow("Anti Ragdoll",      5)
local _, InfJumpBtn,     InfJumpKnob,    InfJumpTrack,  _  = MakeToggleRow("Inf Jump",           7)
local _, InstaGrabBtn,   InstaGrabKnob,  InstaGrabTrack,_ = MakeToggleRow("Insta Grab",          9)
local _, AutoStealOldBtn,AutoStealOldKnob,AutoStealOldTrack,_ = MakeToggleRow("Auto Steal Old",  11)

-- Keybind rows (order 13, 15)
MakeKeybindRow("Z", "Auto Left",  13)
MakeKeybindRow("C", "Auto Right", 15)

-- Slider/input rows (order 2, 4, 6, 8, 10, 12)
local _, SpeedBox,      SpeedFill,      SpeedThumb,      SpeedDragBtn
    = MakeInputRow("Speed Boost",          "Boost Speed",    DEFAULT_SPEED,        2)
local _, StealSpeedBox, StealFill,      StealThumb,      StealDragBtn
    = MakeInputRow("Speed While Stealing", "Steal Speed",    DEFAULT_STEAL,        4)
local _, InfJumpBox,    InfJumpFill,    InfJumpThumb,    InfJumpDragBtn
    = MakeInputRow("Inf Jump",             "Inf Jump Power", DEFAULT_INF_JUMP_POWER, 8)
local _, GrabCdBox,     GrabCdFill,     GrabCdThumb,     GrabCdDragBtn
    = MakeInputRow("Insta Grab",           "Grab Cooldown",  DEFAULT_GRAB_CD,      10)
local _, StealRangeBox, StealRangeFill, StealRangeThumb, StealRangeDragBtn
    = MakeInputRow("Auto Steal Old",       "Steal Range",    DEFAULT_STEAL_RANGE,  12)

-- Save config button (order 14)
local SaveBtn                 = Instance.new("TextButton", ScrollFrame)
SaveBtn.Text                  = "SAVE CONFIG"
SaveBtn.TextSize              = 12
SaveBtn.Font                  = Enum.Font.GothamBold
SaveBtn.TextColor3            = C_BTN_SAVE
SaveBtn.BackgroundColor3      = C_FILL
SaveBtn.Size                  = UDim2.new(1, 0, 0, 32)
SaveBtn.LayoutOrder           = 14
SaveBtn.ZIndex                = 5
SaveBtn.BorderSizePixel       = 0
local SaveCorner              = Instance.new("UICorner", SaveBtn)
SaveCorner.CornerRadius       = UDim.new(0, 8)

-- ── StealBar (bottom HUD, hidden until Auto Steal is running) ─────────────────
local StealBar                = Instance.new("Frame", Main)
StealBar.Name                 = "StealBar"
StealBar.BackgroundColor3     = C_BG_ROW
StealBar.BackgroundTransparency = 0.05
StealBar.Size                 = UDim2.new(0, 300, 0, 50)
StealBar.Position             = UDim2.new(0.5, -150, 1, -60)
StealBar.ZIndex               = 900
StealBar.Visible              = false
StealBar.BorderSizePixel      = 0

local StealBarCorner          = Instance.new("UICorner", StealBar)
StealBarCorner.CornerRadius   = UDim.new(0, 10)

local StealBarStroke          = Instance.new("UIStroke", StealBar)
StealBarStroke.Transparency   = 0.3
StealBarStroke.Thickness      = 1
StealBarStroke.Color          = C_ACCENT

local ScanLabel               = Instance.new("TextLabel", StealBar)
ScanLabel.Text                = "scanning..."
ScanLabel.TextSize            = 11
ScanLabel.Font                = Enum.Font.GothamBold
ScanLabel.TextColor3          = C_TEXT_MAIN
ScanLabel.BackgroundTransparency = 1
ScanLabel.Size                = UDim2.new(0.600000024, 0, 0, 16)
ScanLabel.Position            = UDim2.new(0, 10, 0, 4)
ScanLabel.ZIndex              = 902

local PctLabel                = Instance.new("TextLabel", StealBar)
PctLabel.Text                 = "0%"
PctLabel.TextSize             = 11
PctLabel.Font                 = Enum.Font.GothamBold
PctLabel.TextColor3           = C_TEXT_MAIN
PctLabel.BackgroundTransparency = 1
PctLabel.Size                 = UDim2.new(0, 50, 0, 16)
PctLabel.Position             = UDim2.new(1, -58, 0, 4)
PctLabel.TextXAlignment       = Enum.TextXAlignment.Right
PctLabel.ZIndex               = 902

local BarTrack                = Instance.new("Frame", StealBar)
BarTrack.BackgroundColor3     = Color3.new(0.117647, 0.137255, 0.176471)
BarTrack.Size                 = UDim2.new(1, -20, 0, 6)
BarTrack.Position             = UDim2.new(0, 10, 0, 24)
BarTrack.ZIndex               = 902
BarTrack.BorderSizePixel      = 0
local BarTrackCorner          = Instance.new("UICorner", BarTrack)
BarTrackCorner.CornerRadius   = UDim.new(1, 0)

local BarFill                 = Instance.new("Frame", BarTrack)
BarFill.Size                  = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3      = C_FILL
BarFill.BorderSizePixel       = 0
local BarFillCorner           = Instance.new("UICorner", BarFill)
BarFillCorner.CornerRadius    = UDim.new(1, 0)

local StealBarFooter          = Instance.new("TextLabel", StealBar)
StealBarFooter.Font           = Enum.Font.Gotham
StealBarFooter.TextSize       = 8
StealBarFooter.TextColor3     = C_TEXT_DIM
StealBarFooter.BackgroundTransparency = 1
StealBarFooter.Size           = UDim2.new(1, -20, 0, 12)
StealBarFooter.Position       = UDim2.new(0, 10, 0, 34)
StealBarFooter.ZIndex         = 902

-- ── Premium upsell banner ──────────────────────────────────────────────────────
local PremiumFrame            = Instance.new("Frame", ScreenGui)
PremiumFrame.BackgroundColor3 = C_PREMIUM_BG
PremiumFrame.BackgroundTransparency = 0.02
PremiumFrame.Size             = UDim2.new(0, 280, 0, 90)
PremiumFrame.Position         = UDim2.new(0, -290, 0.200000003, 0)
PremiumFrame.ZIndex           = 950
PremiumFrame.BorderSizePixel  = 0

local PremiumGradient         = Instance.new("UIGradient", PremiumFrame)
PremiumGradient.Color         = ColorSequence.new({
    ColorSequenceKeypoint.new(0,    Color3.new(0.0470588, 0.054902, 0.109804)),
    ColorSequenceKeypoint.new(1,    Color3.new(0.0235294, 0.0313726, 0.0627451)),
})
PremiumGradient.Rotation      = 135

local PremiumAccentBar        = Instance.new("Frame", PremiumFrame)
PremiumAccentBar.Size         = UDim2.new(0, 3, 0.600000024, 0)
PremiumAccentBar.Position     = UDim2.new(0, 0, 0.200000003, 0)
PremiumAccentBar.ZIndex       = 951
PremiumAccentBar.BorderSizePixel = 0

local PremiumAccentGrad       = Instance.new("UIGradient", PremiumAccentBar)
PremiumAccentGrad.Color       = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(0, 0.862745, 1)),
    ColorSequenceKeypoint.new(1, Color3.new(0.392157, 0.235294, 1)),
})
PremiumAccentGrad.Rotation    = 90

local CrownLabel              = Instance.new("TextLabel", PremiumFrame)
CrownLabel.Text               = "👑"
CrownLabel.TextSize           = 20
CrownLabel.BackgroundTransparency = 1
CrownLabel.Size               = UDim2.new(0, 30, 0, 30)
CrownLabel.Position           = UDim2.new(0, 14, 0, 10)
CrownLabel.ZIndex             = 952

local UpgradeLabel            = Instance.new("TextLabel", PremiumFrame)
UpgradeLabel.Text             = "UPGRADE TO PREMIUM"
UpgradeLabel.Font             = Enum.Font.GothamBlack
UpgradeLabel.TextSize         = 12
UpgradeLabel.TextColor3       = Color3.new(1, 1, 1)
UpgradeLabel.BackgroundTransparency = 1
UpgradeLabel.Size             = UDim2.new(1, -52, 0, 14)
UpgradeLabel.Position         = UDim2.new(0, 48, 0, 12)
UpgradeLabel.ZIndex           = 952

local UpgradeSubLabel         = Instance.new("TextLabel", PremiumFrame)
UpgradeSubLabel.Text          = "Fastest duel script ⚡ Best features"
UpgradeSubLabel.TextColor3    = Color3.new(0.54902, 0.627451, 0.784314)
UpgradeSubLabel.Font          = Enum.Font.Gotham
UpgradeSubLabel.TextSize      = 10
UpgradeSubLabel.BackgroundTransparency = 1
UpgradeSubLabel.Size          = UDim2.new(1, -52, 0, 14)
UpgradeSubLabel.Position      = UDim2.new(0, 48, 0, 28)
UpgradeSubLabel.ZIndex        = 952

local LinkButton              = Instance.new("TextButton", PremiumFrame)
LinkButton.Name               = "LinkButton"
LinkButton.BackgroundColor3   = Color3.new(0.0627451, 0.0705882, 0.137255)
LinkButton.Size               = UDim2.new(1, -24, 0, 26)
LinkButton.Position           = UDim2.new(0, 12, 0, 52)
LinkButton.ZIndex             = 951
LinkButton.Text               = "Get Premium →"
LinkButton.TextColor3         = C_ACCENT
LinkButton.TextSize           = 11
LinkButton.Font               = Enum.Font.GothamBold
LinkButton.BorderSizePixel    = 0
local LinkCorner              = Instance.new("UICorner", LinkButton)
LinkCorner.CornerRadius       = UDim.new(0, 6)
local LinkStroke              = Instance.new("UIStroke", LinkButton)
LinkStroke.Color              = C_FILL
LinkStroke.Transparency       = 0.4
LinkStroke.Thickness          = 1

local PremiumDivider          = Instance.new("Frame", PremiumFrame)
PremiumDivider.Size           = UDim2.new(1, -20, 0, 2)
PremiumDivider.Position       = UDim2.new(0, 10, 1, -6)
PremiumDivider.BorderSizePixel = 0

local PremiumDividerGrad      = Instance.new("UIGradient", PremiumDivider)
PremiumDividerGrad.Color      = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.new(0, 0.862745, 1)),
    ColorSequenceKeypoint.new(0.5, Color3.new(0.313726, 1, 0)),
    ColorSequenceKeypoint.new(1,   Color3.new(0, 0.705882, 1)),
})

--[ Logic / Connections ]--

-- ── Utility: toggle visual feedback ───────────────────────────────────────────
local function SetToggleOn(knob, track, statusDot)
    TweenService:Create(knob,   TweenInfo.new(0.18), { Position = UDim2.new(1, -18, 0, 2), BackgroundColor3 = C_ACCENT }):Play()
    TweenService:Create(track,  TweenInfo.new(0.18), { BackgroundColor3 = Color3.new(0, 0.3, 0.5) }):Play()
    if statusDot then
        TweenService:Create(statusDot, TweenInfo.new(0.18), { BackgroundColor3 = C_ACCENT, BackgroundTransparency = 0 }):Play()
    end
end

local function SetToggleOff(knob, track, statusDot)
    TweenService:Create(knob,   TweenInfo.new(0.18), { Position = UDim2.new(0, 2, 0, 2), BackgroundColor3 = C_BG_KNOB }):Play()
    TweenService:Create(track,  TweenInfo.new(0.18), { BackgroundColor3 = C_BG_TOGGLE }):Play()
    if statusDot then
        TweenService:Create(statusDot, TweenInfo.new(0.18), { BackgroundColor3 = Color3.new(0.313726, 0.470588, 0.627451), BackgroundTransparency = 0.5 }):Play()
    end
end

-- ── Utility: player-related helpers ───────────────────────────────────────────
local function GetHRP(player)
    local char = player and player.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid(player)
    local char = player and player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

-- ── Border gradient rotation ───────────────────────────────────────────────────
RunService.RenderStepped:Connect(function()
    MainBorderGradient.Rotation = (MainBorderGradient.Rotation + 1) % 360
end)

-- ── Particle dot drift animation ───────────────────────────────────────────────
-- The log shows each dot drifts ~0.0009 per frame on Y and slightly on X.
-- Reconstruct as a single RenderStepped loop incrementing all dot positions.
do
    local driftX = {}
    local driftY = {}
    for i, dot in ipairs(PARTICLE_DOTS) do
        -- Randomise per-dot drift direction so they move naturally
        driftX[i] = (math.random() - 0.5) * 0.00015
        driftY[i] = (math.random() > 0.5 and 1 or -1) * 0.0009
    end

    RunService.RenderStepped:Connect(function()
        for i, frame in ipairs(particleDotFrames) do
            if not frame.Parent then return end
            local p = frame.Position
            local nx = p.X.Scale + driftX[i]
            local ny = p.Y.Scale + driftY[i]
            -- Wrap around when out of bounds
            if nx < -0.05 then nx = 1.05 elseif nx > 1.05 then nx = -0.05 end
            if ny < -0.05 then ny = 1.05 elseif ny > 1.05 then ny = -0.05 end
            frame.Position = UDim2.new(nx, 0, ny, 0)
        end
    end)
end

-- ── Premium banner slide-in tween ─────────────────────────────────────────────
task.delay(0.5, function()
    TweenService:Create(
        PremiumFrame,
        TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        { Position = UDim2.new(0, 10, 0.200000003, 0) }
    ):Play()
end)

-- ── Show/hide main panel ───────────────────────────────────────────────────────
ToggleBtn.MouseButton1Click:Connect(function()
    guiOpen = not guiOpen
    if guiOpen then
        Main.Visible = true
        TweenService:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, -190, 0.5, -240) }):Play()
    else
        TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(0.5, -190, 1.1, 0) }):Play()
        task.delay(0.25, function() Main.Visible = false end)
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    guiOpen = false
    TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(0.5, -190, 1.1, 0) }):Play()
    task.delay(0.25, function() Main.Visible = false end)
end)

-- ── Drag logic ────────────────────────────────────────────────────────────────
do
    local dragging, dragStart, startPos
    DragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = input.Position
            startPos  = Main.Position
        end
    end)
    DragHandle.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- ── Speed Boost toggle ─────────────────────────────────────────────────────────
SpeedBtn.MouseButton1Click:Connect(function()
    toggleStates["speed"] = not toggleStates["speed"]
    local on = toggleStates["speed"]
    SetToggleOn(SpeedKnob, SpeedTrack, nil)
    if not on then SetToggleOff(SpeedKnob, SpeedTrack, nil) end

    if on then
        speedConn = RunService.Heartbeat:Connect(function()
            local hum = GetHumanoid(LocalPlayer)
            if hum then hum.WalkSpeed = speedValue end
        end)
    else
        if speedConn then speedConn:Disconnect(); speedConn = nil end
        local hum = GetHumanoid(LocalPlayer)
        if hum then hum.WalkSpeed = 16 end
    end
end)

SpeedBox.FocusLost:Connect(function()
    local v = tonumber(SpeedBox.Text)
    if v then speedValue = v else SpeedBox.Text = tostring(speedValue) end
end)

-- ── Steal Speed toggle ────────────────────────────────────────────────────────
StealBtn.MouseButton1Click:Connect(function()
    toggleStates["steal"] = not toggleStates["steal"]
    local on = toggleStates["steal"]
    if on then SetToggleOn(StealKnob, StealTrack, nil)
    else      SetToggleOff(StealKnob, StealTrack, nil) end
end)

StealSpeedBox.FocusLost:Connect(function()
    local v = tonumber(StealSpeedBox.Text)
    if v then stealSpeedValue = v else StealSpeedBox.Text = tostring(stealSpeedValue) end
end)

-- ── Anti Ragdoll toggle ───────────────────────────────────────────────────────
AntiRagBtn.MouseButton1Click:Connect(function()
    toggleStates["antirag"] = not toggleStates["antirag"]
    local on = toggleStates["antirag"]
    if on then
        SetToggleOn(AntiRagKnob, AntiRagTrack, nil)
        antiRagConn = RunService.Heartbeat:Connect(function()
            local hum = GetHumanoid(LocalPlayer)
            if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
        end)
    else
        SetToggleOff(AntiRagKnob, AntiRagTrack, nil)
        if antiRagConn then antiRagConn:Disconnect(); antiRagConn = nil end
    end
end)

-- ── Inf Jump toggle ───────────────────────────────────────────────────────────
InfJumpBtn.MouseButton1Click:Connect(function()
    toggleStates["infjump"] = not toggleStates["infjump"]
    local on = toggleStates["infjump"]
    if on then
        SetToggleOn(InfJumpKnob, InfJumpTrack, nil)
        jumpConn = UserInputService.JumpRequest:Connect(function()
            local hum = GetHumanoid(LocalPlayer)
            if hum then
                hum.JumpPower = infJumpPower
                hum.Jump = true
            end
        end)
    else
        SetToggleOff(InfJumpKnob, InfJumpTrack, nil)
        if jumpConn then jumpConn:Disconnect(); jumpConn = nil end
        local hum = GetHumanoid(LocalPlayer)
        if hum then hum.JumpPower = 50 end
    end
end)

InfJumpBox.FocusLost:Connect(function()
    local v = tonumber(InfJumpBox.Text)
    if v then infJumpPower = v else InfJumpBox.Text = tostring(infJumpPower) end
end)

-- ── Insta Grab toggle ─────────────────────────────────────────────────────────
InstaGrabBtn.MouseButton1Click:Connect(function()
    toggleStates["instagrab"] = not toggleStates["instagrab"]
    local on = toggleStates["instagrab"]
    if on then SetToggleOn(InstaGrabKnob, InstaGrabTrack, nil)
    else      SetToggleOff(InstaGrabKnob, InstaGrabTrack, nil) end
    -- Game-specific: grab cooldown applied to remote/game state using grabCooldown value
end)

GrabCdBox.FocusLost:Connect(function()
    local v = tonumber(GrabCdBox.Text)
    if v then grabCooldown = v else GrabCdBox.Text = tostring(grabCooldown) end
end)

-- ── Auto Steal Old toggle ─────────────────────────────────────────────────────
AutoStealOldBtn.MouseButton1Click:Connect(function()
    toggleStates["autosteal"] = not toggleStates["autosteal"]
    local on = toggleStates["autosteal"]
    if on then
        SetToggleOn(AutoStealOldKnob, AutoStealOldTrack, nil)
        StealBar.Visible = true
        -- Auto steal loop: scan nearby players within stealRange and attempt grab
        stealConn = RunService.Heartbeat:Connect(function()
            local hrp = GetHRP(LocalPlayer)
            if not hrp then return end

            local best, bestDist = nil, stealRange
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer then
                    local ohrp = GetHRP(plr)
                    if ohrp then
                        local dist = (ohrp.Position - hrp.Position).Magnitude
                        if dist < bestDist then
                            bestDist = dist
                            best = plr
                        end
                    end
                end
            end

            if best then
                local pct = math.clamp(1 - (bestDist / stealRange), 0, 1)
                ScanLabel.Text = best.Name
                PctLabel.Text  = math.floor(pct * 100) .. "%"
                TweenService:Create(BarFill, TweenInfo.new(0.1), { Size = UDim2.new(pct, 0, 1, 0) }):Play()
            else
                ScanLabel.Text = "scanning..."
                PctLabel.Text  = "0%"
                TweenService:Create(BarFill, TweenInfo.new(0.1), { Size = UDim2.new(0, 0, 1, 0) }):Play()
            end
        end)
    else
        SetToggleOff(AutoStealOldKnob, AutoStealOldTrack, nil)
        StealBar.Visible = false
        if stealConn then stealConn:Disconnect(); stealConn = nil end
    end
end)

StealRangeBox.FocusLost:Connect(function()
    local v = tonumber(StealRangeBox.Text)
    if v then stealRange = v else StealRangeBox.Text = tostring(stealRange) end
end)

-- ── Z / C keybind listeners (Auto Left / Auto Right) ─────────────────────────
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.Z and toggleStates["autoleft"] then
        -- Auto Left logic: fire game-specific remote or walk character left
        local hrp = GetHRP(LocalPlayer)
        if hrp then
            hrp.CFrame = hrp.CFrame * CFrame.new(-stealRange * 0.5, 0, 0)
        end
    elseif input.KeyCode == Enum.KeyCode.C and toggleStates["autoright"] then
        local hrp = GetHRP(LocalPlayer)
        if hrp then
            hrp.CFrame = hrp.CFrame * CFrame.new(stealRange * 0.5, 0, 0)
        end
    end
end)

-- ── Save config ───────────────────────────────────────────────────────────────
SaveBtn.MouseButton1Click:Connect(function()
    local cfg = {
        speed       = speedValue,
        steal       = stealSpeedValue,
        infJump     = infJumpPower,
        grabCd      = grabCooldown,
        stealRange  = stealRange,
        toggles     = toggleStates,
    }
    -- writefile("lemonhub_cfg.json", HttpService:JSONEncode(cfg))
    warn("[LemonHub] Config: " .. HttpService:JSONEncode(cfg))

    -- Visual flash on save button
    local orig = SaveBtn.BackgroundColor3
    SaveBtn.BackgroundColor3 = Color3.new(0, 1, 0.4)
    task.delay(0.4, function()
        TweenService:Create(SaveBtn, TweenInfo.new(0.3), { BackgroundColor3 = orig }):Play()
    end)
end)

-- ── Link button opens premium page ────────────────────────────────────────────
LinkButton.MouseButton1Click:Connect(function()
    -- In executor: setclipboard("https://" .. PREMIUM_URL)
    warn("[LemonHub] Premium link: https://" .. PREMIUM_URL)
end)

-- ── Steal speed applied when steal toggle + speed toggle both on ──────────────
RunService.Heartbeat:Connect(function()
    if toggleStates["steal"] then
        local hum = GetHumanoid(LocalPlayer)
        if hum then hum.WalkSpeed = stealSpeedValue end
    end
end)

print("[KeinerHub Free] Loaded successfully.")
