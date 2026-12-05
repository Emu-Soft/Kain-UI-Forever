local _, KUI = ...

local PREFIX = "|cff33ff99[K:UI]|r "
local WINDOW = 5

local ANSWERS = {
	{ key = "INSTANCE_RESET_SUCCESS", text = "The instance has been reset." },
	{ key = "INSTANCE_RESET_FAILED", text = "Couldn't reset the instance - players are still inside." },
	{ key = "INSTANCE_RESET_FAILED_OFFLINE", text = "Couldn't reset the instance - someone in your party is offline." },
	{ key = "INSTANCE_RESET_FAILED_ZONING", text = "Couldn't reset the instance - someone in your party is still zoning in." },
}
local NOTHING = "There was no instance to reset."

local pressId = 0
local listeningUntil = 0
local said = {}

function KUI:InstanceResetPattern(fmt)
	if type(fmt) ~= "string" or fmt == "" then return nil end
	local p = fmt:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
	p = p:gsub("%%%%s", "(.+)"):gsub("%%%%%d%%%$s", "(.+)")
	return "^" .. p .. "$"
end

local function Say(text)
	print(PREFIX .. text)
end

local function OnPress()
	pressId = pressId + 1
	local id = pressId
	listeningUntil = GetTime() + WINDOW
	said = {}
	C_Timer.After(WINDOW, function()
		if id == pressId and next(said) == nil then Say(NOTHING) end
	end)
end

local function OnSystemMessage(msg)
	if GetTime() > listeningUntil then return end
	if type(msg) ~= "string" or (issecretvalue and issecretvalue(msg)) then return end
	for _, answer in ipairs(ANSWERS) do
		local pattern = KUI:InstanceResetPattern(_G[answer.key])
		if pattern and msg:match(pattern) then
			if not said[answer.key] then
				said[answer.key] = true
				Say(answer.text)
			end
			return
		end
	end
end

if type(ResetInstances) == "function" and hooksecurefunc then
	hooksecurefunc("ResetInstances", OnPress)
	local f = CreateFrame("Frame")
	if KUI:SafeRegisterEvent(f, "CHAT_MSG_SYSTEM") then
		f:SetScript("OnEvent", function(_, _, msg) OnSystemMessage(msg) end)
	end
end
