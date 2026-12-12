
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function detectExecutor()
    local methods = {
        identifyexecutor,
        getexecutorname,
        getexecutor,
        get_exec_name
    }

    for _, method in ipairs(methods) do
        if type(method) == "function" then
            local success, name = pcall(method)

            if success and name and tostring(name) ~= "" then
                return tostring(name)
            end
        end
    end

    return "Unknown Executor"
end

local descriptions = {
    madium = "Madium is a Roblox scripting executor. Developer and owner: Olemad. It is known for its script execution environment and ongoing compatibility updates.",
    
    xeno = "Xeno is a Roblox executor project. Public credits identify Rizve as its owner. It is known for its Windows scripting interface and community contributions.",
    
    solara = "Solara is a Windows Roblox scripting utility developed under CMD Softworks. It is known for its lightweight design and external execution approach.",
    
    wave = "Wave is a Roblox scripting executor associated with the Spdmteam and Codex team. It offers a Luau environment and script development features.",
    
    delta = "Delta is a Roblox scripting executor maintained by a development team. It is known for its mobile support and script execution features. Individual owner not independently verified.",
    
    fluxus = "Fluxus is a Roblox scripting executor known for its script execution environment and support across different platforms. Current individual ownership not verified.",
    
    codex = "Codex is a Roblox scripting executor known for its mobile-focused scripting tools and execution features. Current individual owner not verified.",
    
    ["arceus x"] = "Arceus X is a Roblox executor primarily known for mobile scripting. It has been associated with the Arceus X development team. Individual ownership not verified.",
    
    hydrogen = "Hydrogen is a Roblox scripting executor associated with mobile platforms. It provides an environment for executing Luau scripts. Current individual ownership not verified.",
    
    macsploit = "MacSploit is a Roblox scripting executor designed for macOS. It provides script execution features for Mac users. Current individual ownership not verified."
}

local function normalize(name)
    return string.lower(name):gsub("%s+", "")
end

local function sendChat(message)
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local channels = TextChatService:WaitForChild("TextChannels")
        local channel = channels:FindFirstChild("RBXGeneral")
            or channels:FindFirstChildWhichIsA("TextChannel")

        if channel then
            channel:SendAsync(message)
        end
    else
        local events = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
        events:WaitForChild("SayMessageRequest"):FireServer(message, "All")
    end
end

local executor = detectExecutor()
local description = descriptions[normalize(executor)]

if not description then
    description = executor ..
        " is the executor currently running this script. " ..
        "Its developer and ownership information have not been verified."
end

task.wait(2)
pcall(sendChat, executor)

task.wait(2)
pcall(sendChat, description)
