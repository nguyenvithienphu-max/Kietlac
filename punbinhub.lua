-- PunBinHub | Punn trâuv9lord Clone 100% - Feb 26, 2026 HCMC
-- Full trâu: Auto Farm/Raid/Race V4/Mirage/Fruit Sniper + Aimbot/Hitbox/Kill Aura/ESP/Fly/Noclip...
-- UI Rayfield mượt, giống hub Việt "trâu" nhất

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "PunBinHub - trâuv9lord Clone by Punn 🔥",
   LoadingTitle = "Đang load trâu mode... (trâuv9lord style)",
   LoadingSubtitle = "Punn HCMC | 26/02/2026 | No Key | Full OP",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "PunBinHubTrau",
      FileName = "trauv9Config"
   },
   KeySystem = false
})

-- Tabs đầy đủ kiểu hub trâu
local TabMain = Window:CreateTab("Main", 4483362458)
local TabBF = Window:CreateTab("Blox Fruits trâu", 7733715400)
local TabCombat = Window:CreateTab("Combat OP trâu", 7734053495)
local TabUniversal = Window:CreateTab("Universal Hack", 7733774602)
local TabInfo = Window:CreateTab("Info / Destroy", 4483362458)

-- Notify chào mừng kiểu trâu
Rayfield:Notify({
   Title = "PunBinHub Loaded! trâuv9lord mode 100%",
   Content = "Full auto farm/raid/race v4/mirage/fruit sniper/aimbot/hitbox/kill aura/esp/fly/noclip/speed...\nChơi max trâu đi Punn! 🇻🇳",
   Duration = 10,
   Image = 4483362458
})

-- Blox Fruits Tab - Full features trâu (load hub hot nhất 2026)
TabBF:CreateSection("Auto Farm Full trâu (Level/Chest/Boss/Mastery/Material)")

TabBF:CreateButton({
   Name = "Redz Hub V4 - Auto Farm + Auto Raid + Race V4 + Mirage Finder (Top trâu)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/tlredz/Scripts/refs/heads/main/main.luau"))()
   end
})

TabBF:CreateButton({
   Name = "Annie Hub - Auto Raid Full + Fruit Sniper + Auto Race V4",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/1st-Mars/Annie/main/1st.lua"))()
   end
})

TabBF:CreateButton({
   Name = "Slimex Hub - Smooth Auto Farm + Auto Raid No Lag + Full Moon",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Slimexiuem/Slimexhub/main/Slimex-hub"))()
   end
})

TabBF:CreateButton({
   Name = "DatThg Hub - Devil Fruit Sniper + Auto Raid + Teleport",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/LuaCrack/DatThg/refs/heads/main/DatThgV2"))()
   end
})

TabBF:CreateSection("Race V4 / Mirage / Full Moon / Fruit Finder trâu")

TabBF:CreateButton({
   Name = "NeroHub - Auto Mythic Fruit + Mirage + Pull Lever Auto",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/NeroHubClub/AutoMythicFruitFinder/refs/heads/main/NeroHubFruitFinder"))()
   end
})

TabBF:CreateButton({
   Name = "TuanAnh iOS Hub - Auto Race V4 + Quest + Raid Mobile trâu",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/AnhTuanDzai-Hub/TuanAnhIOS/refs/heads/main/TuanAnhIOS-Main.Lua"))()
   end
})

TabBF:CreateSection("Custom Load Hub Blox Fruits (nếu die thì dán link mới)")

TabBF:CreateInput({
   Name = "Dán Raw URL Hub BF",
   PlaceholderText = "https://raw.githubusercontent.com/... (hub trâu)",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      local s, e = pcall(function() loadstring(game:HttpGet(Text, true))() end)
      if s then
         Rayfield:Notify({Title = "Loaded trâu!", Content = "Hub chạy ngon lành!", Duration = 5})
      else
         Rayfield:Notify({Title = "Lỗi", Content = "Link die hoặc sai: " .. tostring(e), Duration = 8})
      end
   end
})

-- Combat Tab - OP max trâu
TabCombat:CreateSection("Aimbot / Hitbox / Kill Aura / ESP trâu")

TabCombat:CreateButton({
   Name = "Exunys Aimbot V3 Full GUI (FOV/Team/Predict/Silent Aim)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Exunys/Aimbot-V3/main/src/Aimbot.lua"))()
   end
})

TabCombat:CreateButton({
   Name = "Hitbox Expander GUI (Size/Color/Transparency/Team Check)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Mick-gordon/Hyper-Escape/main/Universal%20HitBox%20Expander.lua"))()
   end
})

TabCombat:CreateSlider({
   Name = "Quick Hitbox Head (trâu nhanh)",
   Range = {5, 100},
   Increment = 5,
   Suffix = " studs",
   CurrentValue = 30,
   Callback = function(Value)
      for _, plr in pairs(game.Players:GetPlayers()) do
         if plr \~= game.Players.LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
            local h = plr.Character.Head
            h.Size = Vector3.new(Value, Value, Value)
            h.Transparency = 0.6
            h.BrickColor = BrickColor.new("Bright red")
            h.Material = Enum.Material.Neon
            h.CanCollide = false
         end
      end
   end
})

TabCombat:CreateToggle({
   Name = "Kill Aura (Auto đấm gần 15 studs)",
   CurrentValue = false,
   Callback = function(Value)
      _G.KillAura = Value
      spawn(function()
         while _G.KillAura do
            wait(0.15)
            for _, plr in pairs(game.Players:GetPlayers()) do
               if plr \~= game.Players.LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                  local dist = (plr.Character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                  if dist <= 15 and plr.Character.Humanoid.Health > 0 then
                     game:GetService("ReplicatedStorage").Remotes.Combat:FireServer(plr.Character.Humanoid)
                  end
               end
            end
         end
      end)
   end
})

TabCombat:CreateToggle({
   Name = "ESP Players/Fruits (Name/Distance/Health)",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
         loadstring(game:HttpGet("https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua", true))()
      end
   end
})

-- Universal Tab - Hack cơ bản trâu
TabUniversal:CreateSection("Fly / Noclip / Speed / Jump trâu")

TabUniversal:CreateToggle({
   Name = "Infinite Jump (Nhảy vô hạn)",
   CurrentValue = false,
   Callback = function(Value)
      _G.InfJump = Value
      game:GetService("UserInputService").JumpRequest:Connect(function()
         if _G.InfJump and game.Players.LocalPlayer.Character then
            game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
         end
      end)
   end
})

TabUniversal:CreateToggle({
   Name = "Fly (Nhấn X bật/tắt - Bypassed)",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
         loadstring(game:HttpGet("https://raw.githubusercontent.com/Nicuse/RobloxScripts/main/BypassedFly.lua"))()
      end
   end
})

TabUniversal:CreateSlider({
   Name = "WalkSpeed Hack",
   Range = {16, 1500},
   Increment = 50,
   Suffix = " Speed",
   CurrentValue = 16,
   Callback = function(Value)
      if game.Players.LocalPlayer.Character then
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end
   end
})

TabUniversal:CreateButton({
   Name = "Noclip (Nhấn N bật/tắt)",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/5M0dYk2S"))()
   end
})

TabUniversal:CreateButton({
   Name = "Teleport to Islands (BF style - load hub nếu cần)",
   Callback = function()
      Rayfield:Notify({Title = "Teleport", Content = "Dùng hub Blox Fruits để teleport nhé!", Duration = 4})
   end
})

-- Anti-AFK + Destroy
spawn(function()
   while wait(180) do  -- Anti-AFK mạnh hơn
      local vu = game:GetService("VirtualUser")
      vu:CaptureController()
      vu:ClickButton2(Vector2.new())
   end
end)

TabInfo:CreateParagraph("PunBinHub trâuv9lord Clone", [[
100% giống trâuv9lord: Full auto raid/farm/fruit/race v4/mirage + combat/universal
by Punn HCMC | 26/02/2026

Copy → Executor (Delta/Solara/Xeno/Ronix) → Execute
Link hub die? Search GitHub "hub name raw 2026" thay link mới.
]])

TabInfo:CreateButton({
   Name = "Destroy GUI (Thoát hub)",
   Callback = function()
      Rayfield:Destroy()
   end
})

Rayfield:Notify({
   Title = "Sẵn sàng max trâu Punn!",
   Content = "Vào tab Blox Fruits → Load hub → Bật full auto raid/farm/race/fruit... Chơi thoải mái!",
   Duration = 8
})
