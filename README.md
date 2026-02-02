# Welcome To Nexus A New Lib That Has Been Improved
**More Things Soon You Might Expect**

# Full Loader
```lua
local NexusLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Legitxwx/NexusMamen/refs/heads/main/sourcetrial.lua"))()

-- [[ 1. Create Window ]] --
local Window = NexusLib:CreateWindow("NEXUS ELITE V3")

-- [[ 2. Main Tab ]] --
local MainTab = Window:AddTab("Main")

MainTab:AddSection("Combat Modules")

MainTab:AddToggle("Silent Aim", true, function(state)
    print("Silent Aim:", state)
end)

MainTab:AddSlider("Hit Chance", 0, 100, 75, function(value)
    print("Hit Chance set to:", value)
end)

MainTab:AddDropdown("Target Bone", {"Head", "Torso", "Random"}, function(selected)
    print("Targeting:", selected)
end)

MainTab:AddDivider()

MainTab:AddSection("Environment")
MainTab:AddButton("Destroy Map", function()
    print("Executing map destruction...")
end)

-- [[ 3. Visuals Tab ]] --
local VisualsTab = Window:AddTab("Visuals")

VisualsTab:AddSection("ESP Settings")
VisualsTab:AddToggle("Box ESP", false, function(state)
    print("Boxes:", state)
end)

VisualsTab:AddSection("UI Customization")
VisualsTab:AddParagraph("Transparency", "Adjust the blur and opacity of the main interface below.")

VisualsTab:AddSlider("Blur Intensity", 0, 50, 20, function(v)
    game.Lighting.Blur.Size = v
end)

-- [[ 4. Configs Tab ]] --
local ConfigTab = Window:AddTab("Configs")

ConfigTab:AddSection("Create Profile")
local ConfigName = ""
ConfigTab:AddInput("Profile Name...", function(text)
    ConfigName = text
end)

ConfigTab:AddButton("Create New Config", function()
    if ConfigName ~= "" then
        ConfigTab:AddConfigCard(ConfigName, function()
            print("Loading config: " .. ConfigName)
        end, function()
            print("Deleted config: " .. ConfigName)
        end)
    end
end)

ConfigTab:AddSection("Saved Profiles")
-- Pre-loaded example
ConfigTab:AddConfigCard("Legit_Global", function()
    print("Loaded Legit_Global")
end, function()
    print("Deleted Legit_Global")
end)
```

-- [[ Finalize ]] --
-- The script will automatically trigger the cinematic loading screen 
-- and then reveal the UI via the draggable floating toggle.
