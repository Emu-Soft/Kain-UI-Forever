local _, KUI = ...

local Hermes = {}
KUI.Hermes = Hermes

local MAX_BYTES = 210
local PREFIX = "|cff33ff99Hermes|r "

local HORDE_BY_RACE = {
	Scourge = "UNDEAD",
	Troll = "ZANDALI",
	Tauren = "TAURAHE",
	BloodElf = "THALASSIAN",
}

function Hermes.ChooseDictionary()
	local langs = KUI.HermesLanguages or {}
	local faction = UnitFactionGroup("player")
	if faction == "Alliance" then return langs.COMMON end
	if faction == "Horde" then
		local _, raceFile = UnitRace("player")
		return langs[HORDE_BY_RACE[raceFile] or "ORCISH"] or langs.ORCISH
	end
	return nil
end

function Hermes.Translate(msg, dictionary)
	local youSay, theySee = "", ""
	local raw = string.upper(msg or "")

	while #raw > 0 do
		local found = false

		for _, pair in ipairs(dictionary.ALPHABET) do
			local key, val = pair[1], pair[2]
			if string.match(raw, "^" .. key) then
				youSay = youSay .. val .. " "
				theySee = theySee .. key .. " "
				raw = string.gsub(raw, key, "", 1)
				found = true
				break
			end
		end

		if not found then

			for key, val in pairs(dictionary.SUBSTITUTES) do
				if string.match(raw, "^" .. key) then
					raw = string.gsub(raw, key, val, 1)
					found = true
					break
				end
			end
		end

		if not found then

			if string.match(raw, "^%s") then
				youSay = youSay .. dictionary.SEPARATOR.INPUT .. " "
				theySee = theySee .. dictionary.SEPARATOR.OUTPUT .. " "
			end

			raw = string.gsub(raw, "^.", "")
		end
	end

	return { youSay, theySee }
end

local function Usage(tone)
	local cmd = tone == "YELL" and "/ycf" or "/cf"
	print(PREFIX .. "Type " .. cmd .. " and your message, e.g. |cffffff00" .. cmd .. " hello friend|r. Letters and spaces only.")
end

function Hermes.Say(msg, tone)
	local dictionary = Hermes.ChooseDictionary()
	if not dictionary then
		print(PREFIX .. "Not supported for your character yet.")
		return
	end

	if not string.find(msg or "", "%a") then
		Usage(tone)
		return
	end
	local translation = Hermes.Translate(msg, dictionary)
	if #translation[1] > MAX_BYTES then
		print(PREFIX .. "That's too long for one line. Try a shorter message.")
		return
	end
	if KUI.IsChatLockedDown and KUI:IsChatLockedDown() then
		print(PREFIX .. "The game doesn't let addons send chat during this fight. Try again after it.")
		return
	end
	print("They see: |cFFFF0000" .. translation[2])

	if C_ChatInfo and C_ChatInfo.SendChatMessage then
		C_ChatInfo.SendChatMessage(translation[1], tone, dictionary.LanguageID)
	else
		SendChatMessage(translation[1], tone, dictionary.LanguageID)
	end
end

local function StandaloneLoaded()
	local isLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
	if not isLoaded then return false end
	local ok, loaded = pcall(isLoaded, "Hermes")
	return ok and loaded and true or false
end

function Hermes.Register()
	if Hermes.registered or Hermes.yielded then return end
	if StandaloneLoaded() then
		Hermes.yielded = true
		return
	end
	Hermes.registered = true
	_G.SLASH_KUIHERMES1 = "/common"
	_G.SLASH_KUIHERMES2 = "/hermes"
	_G.SLASH_KUIHERMES3 = "/orcish"
	_G.SLASH_KUIHERMES4 = "/crossfaction"
	_G.SLASH_KUIHERMES5 = "/cf"
	SlashCmdList["KUIHERMES"] = function(msg) Hermes.Say(msg, "SAY") end
	_G.SLASH_KUIHERMESYELL1 = "/ycommon"
	_G.SLASH_KUIHERMESYELL2 = "/yorcish"
	_G.SLASH_KUIHERMESYELL3 = "/yhermes"
	_G.SLASH_KUIHERMESYELL4 = "/ycrossfaction"
	_G.SLASH_KUIHERMESYELL5 = "/ycf"
	SlashCmdList["KUIHERMESYELL"] = function(msg) Hermes.Say(msg, "YELL") end
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function(self)
	self:UnregisterAllEvents()
	Hermes.Register()
end)
