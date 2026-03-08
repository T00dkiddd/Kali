local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")
gui.IgnoreGuiInset = true

local boot = Instance.new("Frame",gui)
boot.Size = UDim2.new(1,0,1,0)
boot.BackgroundColor3 = Color3.new(0,0,0)

local logo = Instance.new("ImageLabel",boot)
logo.BackgroundTransparency = 1
logo.Size = UDim2.new(0,120,0,120)
logo.Position = UDim2.new(0.5,-60,0.5,-60)
logo.Image = "rbxassetid://98315051932869"

task.wait(12)
boot:Destroy()

local wallpaper = Instance.new("ImageLabel",gui)
wallpaper.Size = UDim2.new(1,0,1,0)
wallpaper.BackgroundTransparency = 1
wallpaper.Image = "rbxassetid://76864172170392"
wallpaper.ScaleType = Enum.ScaleType.Crop

local bar = Instance.new("Frame",gui)
bar.Size = UDim2.new(1,0,0,32)
bar.Position = UDim2.new(0,0,0,0)
bar.BackgroundColor3 = Color3.fromRGB(30,30,30)
bar.BackgroundTransparency = 0.35

local clock = Instance.new("TextLabel",bar)
clock.Size = UDim2.new(0,120,0,32)
clock.Position = UDim2.new(0.5,-60,0,0)
clock.BackgroundTransparency = 1
clock.TextColor3 = Color3.new(1,1,1)
clock.Font = Enum.Font.Code
clock.TextScaled = true

task.spawn(function()
	while true do
		clock.Text = os.date("%H:%M")
		task.wait(1)
	end
end)

local termIcon = Instance.new("ImageButton",bar)
termIcon.Size = UDim2.new(0,24,0,24)
termIcon.Position = UDim2.new(0,10,0.5,-12)
termIcon.BackgroundTransparency = 1
termIcon.Image = "rbxassetid://91907355383375"

local term = Instance.new("Frame",gui)
term.Size = UDim2.new(0.65,0,0.65,0)
term.Position = UDim2.new(0.18,0,0.2,0)
term.BackgroundColor3 = Color3.new(0,0,0)
term.BackgroundTransparency = 0.15
term.Visible = false

local close = Instance.new("TextButton",term)
close.Size = UDim2.new(0,26,0,26)
close.Position = UDim2.new(1,-30,0,4)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(200,40,40)
close.TextColor3 = Color3.new(1,1,1)

local scroll = Instance.new("ScrollingFrame",term)
scroll.Size = UDim2.new(1,-10,1,-60)
scroll.Position = UDim2.new(0,5,0,30)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0,0,8,0)
scroll.ScrollBarThickness = 6

local output = Instance.new("TextLabel",scroll)
output.Size = UDim2.new(1,0,8,0)
output.BackgroundTransparency = 1
output.TextColor3 = Color3.new(1,1,1)
output.Font = Enum.Font.Code
output.TextXAlignment = Enum.TextXAlignment.Left
output.TextYAlignment = Enum.TextYAlignment.Top
output.Text = "Kali Linux Emulator\nroot@kali:~# "
output.TextWrapped = false

local input = Instance.new("TextBox",term)
input.Size = UDim2.new(1,-10,0,28)
input.Position = UDim2.new(0,5,1,-30)
input.BackgroundColor3 = Color3.new(0,0,0)
input.TextColor3 = Color3.new(1,1,1)
input.Font = Enum.Font.Code
input.PlaceholderText = "root@kali:~#"

termIcon.MouseButton1Click:Connect(function()
	term.Visible = true
end)

close.MouseButton1Click:Connect(function()
	term.Visible = false
end)

local history = {}

input.FocusLost:Connect(function(enter)
	if not enter then return end

	local cmd = input.Text
	table.insert(history,cmd)
	input.Text = ""

	if cmd == "help" then
		output.Text ..= "\nCommands: ls pwd whoami clear uname date echo cd cat history ifconfig ip nmap john aircrack metasploit cmatrix neofetch"

	elseif cmd == "ls" then
		output.Text ..= "\nDesktop Documents Downloads Tools"

	elseif cmd == "pwd" then
		output.Text ..= "\n/root"

	elseif cmd == "whoami" then
		output.Text ..= "\nroot"

	elseif cmd == "clear" then
		output.Text = ""

	elseif cmd == "uname" then
		output.Text ..= "\nLinux"

	elseif cmd == "uname -a" then
		output.Text ..= "\nLinux kali 6.1-amd64 #1 SMP x86_64 GNU/Linux"

	elseif cmd == "date" then
		output.Text ..= "\n"..os.date()

	elseif cmd:sub(1,4) == "echo" then
		output.Text ..= "\n"..cmd:sub(6)

	elseif cmd == "history" then
		for _,v in pairs(history) do
			output.Text ..= "\n"..v
		end

	elseif cmd == "ifconfig" or cmd == "ip a" then
		output.Text ..= "\neth0: inet 192.168.1.23"

	elseif cmd == "nmap" then
		output.Text ..=[[

Starting Nmap 7.94
Nmap scan report for 192.168.1.1
PORT     STATE SERVICE
22/tcp   open  ssh
80/tcp   open  http
443/tcp  open  https

Nmap done: 1 IP address scanned
]]

	elseif cmd == "neofetch" then
		output.Text ..=[[

        .--.
       |o_o |
       |:_/ |   Kali Linux
      //   \ \  OS: Kali GNU/Linux
     (|     | ) Kernel: 6.x
    /'\_   _/`\ Shell: bash
    \___)=(___/ 

■■■■■■■■■■■■■■■■
Color Test
]]

	elseif cmd == "cmatrix" then
		for i=1,50 do
			output.Text ..="\n"..string.rep(math.random(0,1),70)
			task.wait(0.05)
		end

	elseif cmd == "john" then
		output.Text ..="\nJohn the Ripper password cracking..."

	elseif cmd == "aircrack" then
		output.Text ..="\nAircrack-ng starting..."

	elseif cmd == "metasploit" then
		output.Text ..="\nLaunching Metasploit Framework..."

	else
		output.Text ..="\ncommand not found"
	end

	output.Text ..="\nroot@kali:~# "
end)
