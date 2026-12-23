
-- NVB GALAXY | V.BAO
-- Delta Executor

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")

local old = pg:FindFirstChild("NVB_GALAXY")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NVB_GALAXY"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = pg

local function make(class,parent,props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local bg = make("Frame",gui,{
    Size = UDim2.fromScale(1,1),
    BackgroundColor3 = Color3.fromRGB(3,3,15),
    BorderSizePixel = 0
})

make("UIGradient",bg,{
    Rotation = 45,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(15,5,40)),
        ColorSequenceKeypoint.new(0.5,Color3.fromRGB(3,8,25)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(20,3,35))
    })
})

-- PLAYER AVATAR + NAME

local playerCard = make("Frame",bg,{
    Size = UDim2.new(0.46,0,0.13,0),
    Position = UDim2.new(0.025,0,0.035,0),
    BackgroundColor3 = Color3.fromRGB(20,22,55),
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0
})

make("UICorner",playerCard,{
    CornerRadius = UDim.new(0,14)
})

make("UIStroke",playerCard,{
    Color = Color3.fromRGB(120,140,255),
    Thickness = 1.5
})

local avatar = make("ImageLabel",playerCard,{
    Size = UDim2.new(0.25,0,0.82,0),
    Position = UDim2.new(0.05,0,0.09,0),
    BackgroundTransparency = 1,
    Image = ""
})

make("UICorner",avatar,{
    CornerRadius = UDim.new(0.5,0)
})

make("TextLabel",playerCard,{
    Size = UDim2.new(0.64,0,0.4,0),
    Position = UDim2.new(0.34,0,0.13,0),
    BackgroundTransparency = 1,
    Text = player.DisplayName,
    TextColor3 = Color3.fromRGB(255,255,255),
    Font = Enum.Font.GothamBold,
    TextScaled = true,
    TextXAlignment = Enum.TextXAlignment.Left
})

make("TextLabel",playerCard,{
    Size = UDim2.new(0.64,0,0.3,0),
    Position = UDim2.new(0.34,0,0.57,0),
    BackgroundTransparency = 1,
    Text = "@"..player.Name,
    TextColor3 = Color3.fromRGB(150,165,230),
    Font = Enum.Font.Gotham,
    TextScaled = true,
    TextXAlignment = Enum.TextXAlignment.Left
})

task.spawn(function()
    local success,image = pcall(function()
        return Players:GetUserThumbnailAsync(
            player.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )
    end)

    if success and avatar.Parent then
        avatar.Image = image
    end
end)

-- STARS

math.randomseed(os.clock()*100000)

for i = 1,100 do
    local s = make("Frame",bg,{
        Size = UDim2.fromOffset(2,2),
        Position = UDim2.fromScale(math.random(),math.random()),
        BackgroundColor3 = Color3.fromRGB(210,220,255),
        BorderSizePixel = 0
    })
    make("UICorner",s,{
        CornerRadius = UDim.new(1,0)
    })
end

-- METEORS

task.spawn(function()
    while gui.Parent do
        local m = make("Frame",bg,{
            Size = UDim2.fromOffset(110,2),
            Position = UDim2.fromScale(1,math.random()),
            Rotation = 25,
            BackgroundColor3 = Color3.fromRGB(120,160,255),
            BorderSizePixel = 0
        })

        TweenService:Create(m,TweenInfo.new(1),{
            Position = UDim2.new(-0.3,0,0.8,0),
            BackgroundTransparency = 1
        }):Play()

        task.delay(1.2,function()
            if m.Parent then m:Destroy() end
        end)

        task.wait(1.3)
    end
end)

-- NVB TITLE

local title = make("TextLabel",bg,{
    Size = UDim2.new(1,0,0.2,0),
    Position = UDim2.new(0,0,0.25,0),
    BackgroundTransparency = 1,
    Text = "NVB",
    TextColor3 = Color3.fromRGB(235,240,255),
    Font = Enum.Font.GothamBlack,
    TextScaled = true
})

make("UIStroke",title,{
    Color = Color3.fromRGB(100,110,255),
    Thickness = 2
})

make("TextLabel",bg,{
    Size = UDim2.new(1,0,0.05,0),
    Position = UDim2.new(0,0,0.46,0),
    BackgroundTransparency = 1,
    Text = "✦ GALAXY • METEOR • UNIVERSE ✦",
    TextColor3 = Color3.fromRGB(160,180,255),
    Font = Enum.Font.GothamBold,
    TextScaled = true
})

-- STATUS

local status = make("TextLabel",bg,{
    Size = UDim2.new(1,0,0.04,0),
    Position = UDim2.new(0,0,0.59,0),
    BackgroundTransparency = 1,
    Text = "READY TO START",
    TextColor3 = Color3.fromRGB(140,160,255),
    Font = Enum.Font.GothamBold,
    TextScaled = true
})

-- BUTTON

local button = make("TextButton",bg,{
    Size = UDim2.new(0.55,0,0.09,0),
    Position = UDim2.new(0.225,0,0.69,0),
    BackgroundColor3 = Color3.fromRGB(40,35,110),
    Text = "✦  BẬT SCRIPT  ✦",
    TextColor3 = Color3.fromRGB(255,255,255),
    Font = Enum.Font.GothamBold,
    TextScaled = true,
    AutoButtonColor = false
})

make("UICorner",button,{
    CornerRadius = UDim.new(0,14)
})

make("UIStroke",button,{
    Color = Color3.fromRGB(130,145,255),
    Thickness = 2
})

-- CREDIT

make("TextLabel",bg,{
    Size = UDim2.new(1,0,0.04,0),
    Position = UDim2.new(0,0,0.92,0),
    BackgroundTransparency = 1,
    Text = "Made by: V.bao",
    TextColor3 = Color3.fromRGB(160,170,220),
    Font = Enum.Font.GothamBold,
    TextScaled = true
})

-- YOUR SCRIPT

local function runMyScript()
    -- loadstring(game:HttpGet("https://raw.githubusercontent.com/hieuhieu989/hieuhieu-script/refs/heads/main/main.bld.txt"))()
    print("NVB SCRIPT STARTED")
end

-- ACTIVATION

local activated = false

button.MouseButton1Click:Connect(function()
    if activated then return end
    activated = true

    button.Text = "ACTIVATING..."
    status.Text = "PLEASE WAIT..."

    task.wait(0.5)

    TweenService:Create(bg,TweenInfo.new(0.7),{
        BackgroundTransparency = 1
    }):Play()

    task.wait(0.75)
    gui:Destroy()

    local success,err = pcall(runMyScript)

    if success then
        warn("NVB: Script executed")
    else
        warn("NVB ERROR: "..tostring(err))
    end
end)

print("NVB GALAXY READY")

