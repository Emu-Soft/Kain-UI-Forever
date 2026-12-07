local addonName, KUI = ...
addonName = addonName or "Kain-UI-Forever"

KUI.REPORT_SITE = "https://report.emusoft.com.au/"

local FORMAT_TAG = "KUIR1"
local MAX_PROMPTS = 3
local PROMPT_GAP = 120
local PROMPT_DELAY = 3
local LINK_CAP = 7000
local MAX_ADDONS = 40

local MODULUS = 2147483647
local FACTOR = 31

local MODULES = {
	{ "^KMarket", "K-Market" }, { "^KLift", "K-Lift" }, { "^GCDWatch", "GCD Watch" },
	{ "^KoS", "Kill List" }, { "^GuildMap", "Guild Map" }, { "^KTargeter", "K-Targeter" },
	{ "^KKey", "K-Key" }, { "^Kained", "Kained Frames" }, { "^Emoji", "Emoji" },
	{ "^Chat", "Chat" }, { "^ActionBars", "Action Bars" }, { "^BagBar", "Bag Bar" },
	{ "^XPBar", "XP Bar" }, { "^ZoneBar", "Zone Bar" }, { "Minimap", "Minimap" },
	{ "^LootRoll", "Loot Roll" }, { "^FastLoot", "Fast Loot" }, { "^CastBy", "Cast By" },
	{ "^NamePlates", "Nameplates" }, { "^Options", "Settings" }, { "^PatchNotes", "Patch Notes" },
	{ "^MailFix", "Mail" }, { "^Vendor", "Vendor" }, { "^Tooltip", "Tooltips" },
	{ "^Dragging", "Window Dragging" }, { "^FrameArt", "Frame Art" }, { "^MicroMenu", "Micro Menu" },
	{ "^WeaponSwap", "Weapon Swap" }, { "^StarterMacros", "Starter Macros" },
	{ "^RXPTweaks", "RestedXP Tweaks" }, { "^WowheadSearch", "Wowhead Search" },
	{ "^Snapshot", "Snapshot" }, { "^Core", "Core" },
}

local GAME_AREAS = {
	{ "LFG", "Group Finder" }, { "GroupFinder", "Group Finder" }, { "PVP", "PvP window" },
	{ "Communities", "Guild window" }, { "Guild", "Guild window" }, { "Auction", "Auction House" },
	{ "Profession", "Professions" }, { "TradeSkill", "Professions" }, { "Mail", "Mail" },
	{ "NamePlate", "Nameplates" }, { "UnitFrame", "Unit Frames" }, { "PartyFrame", "Unit Frames" },
	{ "TargetFrame", "Unit Frames" }, { "ActionBar", "Action Bars" }, { "Chat", "Chat" },
	{ "Map", "Map" }, { "Quest", "Quests" }, { "Bag", "Bags" }, { "Container", "Bags" },
	{ "Merchant", "Vendor" }, { "Loot", "Loot" }, { "Tooltip", "Tooltips" }, { "EditMode", "Edit Mode" },
	{ "Settings", "Game Settings" }, { "Macro", "Macros" }, { "Talent", "Talents" },
	{ "Spellbook", "Spellbook" }, { "Character", "Character window" }, { "Calendar", "Calendar" },
}

local function Plain(v) return v ~= nil and not (issecretvalue and issecretvalue(v)) end

local function Say(msg)
	print("|cff33ff99Kain-UI Forever|r " .. msg)
end

local function Memory()
	if type(_G.KainUIForeverAccountDB) ~= "table" then _G.KainUIForeverAccountDB = {} end
	local db = _G.KainUIForeverAccountDB
	if type(db.bugReports) ~= "table" then db.bugReports = {} end
	local m = db.bugReports
	if type(m.sent) ~= "table" then m.sent = {} end
	return m
end

local function Version()
	local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
	if not get then return "?" end
	local ok, v = pcall(get, addonName, "Version")
	return (ok and Plain(v) and v) or "?"
end

function KUI.BugChecksum(text)
	if type(text) ~= "string" then return 0 end
	local sum = #text % MODULUS
	for i = 1, #text do
		sum = (sum * FACTOR + text:byte(i)) % MODULUS
	end
	return sum
end

local function FileOf(entry)
	local function find(text)
		if type(text) ~= "string" or text:find("Blizzard_") then return nil end
		return text:match("^([%w_]+[/\\][%w_]+)%.lua") or text:match("^([%w_]+)%.lua")
	end
	local file = find(entry.m)
	if not file and type(entry.s) == "table" then file = find(entry.s[1]) end
	return file and file:gsub("\\", "/") or nil
end

local function GameArea(entry)
	local texts = { entry.m }
	if type(entry.t) == "table" then for _, l in ipairs(entry.t) do texts[#texts + 1] = l end end
	for _, text in ipairs(texts) do
		local name = type(text) == "string" and text:match("Blizzard_[%w_]+")
		if name then
			for _, a in ipairs(GAME_AREAS) do
				if name:find(a[1]) then return a[2] end
			end
			return "Game UI"
		end
	end
end

function KUI:BugModule(entry)
	local file = FileOf(entry)
	if not file then return GameArea(entry) or "K-UI" end
	for _, m in ipairs(MODULES) do
		if file:find(m[1]) then return m[2] end
	end
	return (file:gsub("^.*/", ""))
end

function KUI:BugId(entry)
	local msg = tostring(entry.m or "")
	msg = msg:gsub(":%d+:", ":"):gsub("0x%x+", ""):gsub("%d+", "#")
	local top = type(entry.s) == "table" and entry.s[1] or ""
	top = type(top) == "string" and (top:match("^([^:]+%.lua)") or "") or ""
	local key = tostring(entry.k or "error") .. "|" .. top .. "|" .. msg
	return string.format("KUI-%06X", KUI.BugChecksum(key) % 16777216)
end

local function PrivateWords()
	local words = {}
	local function add(word, token)
		if Plain(word) and type(word) == "string" and #word >= 3 then
			words[#words + 1] = { word, token }
		end
	end
	local okN, name = pcall(UnitName, "player")
	if okN then add(name, "<you>") end
	if GetUnitName then
		local okF, full = pcall(GetUnitName, "player", true)
		if okF and Plain(full) and type(full) == "string" then
			add(full, "<you>")
			for part in full:gmatch("[^%s%-]+") do add(part, "<you>") end
		end
	end
	if GetRealmName then
		local okR, realm = pcall(GetRealmName)
		if okR then add(realm, "<realm>") end
	end
	if GetGuildInfo then
		local okG, guild = pcall(GetGuildInfo, "player")
		if okG then add(guild, "<guild>") end
	end
	table.sort(words, function(a, b) return #a[1] > #b[1] end)
	return words
end

local function PlayerName()
	if GetUnitName then
		local ok, full = pcall(GetUnitName, "player", true)
		if ok and Plain(full) and type(full) == "string" and full ~= "" then return full end
	end
	local ok, name = pcall(UnitName, "player")
	if ok and Plain(name) and type(name) == "string" and name ~= "" then return name end
end

local function Escaped(word)
	return (word:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0"))
end

local OWN_NAMES = { addonName, (addonName:gsub("%-", "")) }

local function Scrub(text, words)
	if type(text) ~= "string" then return "" end
	for i, own in ipairs(OWN_NAMES) do
		text = text:gsub(Escaped(own), "\001" .. i .. "\002")
	end
	for _, w in ipairs(words) do
		text = text:gsub(Escaped(w[1]), w[2])
	end
	text = text:gsub("\001(%d)\002", function(i) return OWN_NAMES[tonumber(i)] end)

	return (text:gsub("[\r\n]+", " "))
end

local function OtherAddons()
	local list = {}
	local count = (C_AddOns and C_AddOns.GetNumAddOns) or GetNumAddOns
	local info = (C_AddOns and C_AddOns.GetAddOnInfo) or GetAddOnInfo
	local loaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
	if not (count and info and loaded) then return list end
	local okC, n = pcall(count)
	if not okC or type(n) ~= "number" then return list end
	for i = 1, n do
		local okI, name = pcall(info, i)
		if okI and Plain(name) and type(name) == "string" and name ~= addonName and not name:find("^Blizzard_") then
			local okL, isLoaded = pcall(loaded, name)
			if okL and isLoaded then list[#list + 1] = name end
		end
		if #list >= MAX_ADDONS then break end
	end
	table.sort(list)
	return list
end

local function Situation(w)
	if type(w) ~= "string" then return nil end
	local rest = w:match("^[^,]*,%s*(.+)$")
	return rest
end

local function GameBuild()
	local ok, version, build = pcall(GetBuildInfo)
	if not ok then return "?" end
	return tostring(version) .. " (" .. tostring(build) .. ")"
end

local function UTC(t)
	t = tonumber(t)
	if not t or t <= 0 or not date then return nil end
	local ok, v = pcall(date, "!%Y-%m-%d %H:%M", t)
	return ok and v or nil
end

function KUI:BuildBugReport(entry, withStack, maxLocals)
	if withStack == nil then withStack = true end
	local words = PrivateWords()
	local lines = { FORMAT_TAG }
	local function add(key, value)
		if value ~= nil and value ~= "" then lines[#lines + 1] = key .. "=" .. Scrub(tostring(value), words) end
	end
	add("v", Version())
	add("game", GameBuild())
	add("lang", GetLocale and select(2, pcall(GetLocale)) or nil)

	local who = PlayerName()
	if who then lines[#lines + 1] = "who=" .. who:gsub("[\r\n]+", " ") end
	if entry then
		add("id", KUI:BugId(entry))
		add("mod", KUI:BugModule(entry))
		add("kind", entry.k == "blocked" and "blocked" or "error")
		add("n", tonumber(entry.n) or 1)
		add("when", Situation(entry.w))
	else
		add("kind", "manual")
	end
	add("addons", table.concat(OtherAddons(), ", "))
	if entry then
		add("blame", entry.b)
		add("msg", entry.m)
		local trace = type(entry.t) == "table" and #entry.t > 0
		local stack = trace and entry.t or entry.s
		if withStack and type(stack) == "table" then
			if trace then add("trace", 1) end
			for _, line in ipairs(stack) do add("s", line) end
		end

		add("first", UTC(entry.f))
		add("last", UTC(entry.l))
		local locals = type(entry.o) == "table" and entry.o or {}
		local keep = math.min(#locals, maxLocals or #locals)
		if withStack then
			for i = 1, keep do add("l", locals[i]) end
			if keep < #locals then add("l", "... " .. (#locals - keep) .. " more lines left out") end
		end
	end
	local body = table.concat(lines, "\n") .. "\n"
	return body .. "sum=" .. KUI.BugChecksum(body) .. "\n"
end

local ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
local CHARS = {}
for i = 1, #ALPHABET do CHARS[i - 1] = ALPHABET:sub(i, i) end

function KUI.Base64URL(data)
	local out, n, i = {}, #data, 1
	local floor = math.floor
	while i <= n do
		local b1, b2, b3 = data:byte(i), data:byte(i + 1), data:byte(i + 2)
		local group = b1 * 65536 + (b2 or 0) * 256 + (b3 or 0)
		out[#out + 1] = CHARS[floor(group / 262144) % 64]
		out[#out + 1] = CHARS[floor(group / 4096) % 64]
		if b2 then out[#out + 1] = CHARS[floor(group / 64) % 64] end
		if b3 then out[#out + 1] = CHARS[group % 64] end
		i = i + 3
	end
	return table.concat(out)
end

function KUI:BugReportLink(entry)
	local function link(withStack, maxLocals)
		return KUI.REPORT_SITE .. "#r=" .. KUI.Base64URL(KUI:BuildBugReport(entry, withStack, maxLocals))
	end
	local locals = entry and type(entry.o) == "table" and #entry.o or 0
	for keep = locals, 0, -1 do
		local l = link(true, keep)
		if #l <= LINK_CAP then return l end
	end
	return link(false)
end

local box

local function BuildBox()
	local f = CreateFrame("Frame", "KainUIForeverBugReportBox", UIParent, "BackdropTemplate")
	f:SetSize(500, 132)
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
	f:SetFrameStrata("DIALOG")
	f:SetToplevel(true)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	if f.SetBackdrop then
		f:SetBackdrop({
			bgFile = "Interface\\Buttons\\WHITE8X8",
			edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
			edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 },
		})
		f:SetBackdropColor(0.05, 0.05, 0.07, 0.95)
		f:SetBackdropBorderColor(0.5, 0.5, 0.5, 1)
	end
	if UISpecialFrames then table.insert(UISpecialFrames, "KainUIForeverBugReportBox") end
	f:Hide()

	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetPoint("TOP", f, "TOP", 0, -12)

	f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.hint:SetPoint("TOP", f.title, "BOTTOM", 0, -8)
	f.hint:SetWidth(460)

	local edit = CreateFrame("EditBox", "KainUIForeverBugReportBoxEdit", f, "InputBoxTemplate")
	edit:SetSize(440, 24)
	edit:SetPoint("TOP", f.hint, "BOTTOM", 0, -10)
	edit:SetAutoFocus(false)
	if edit.SetMaxBytes then edit:SetMaxBytes(0) end
	if edit.SetMaxLetters then edit:SetMaxLetters(0) end

	KUI:LockCopyBox(edit, {
		text = function() return f.link end,
		whole = true,
		onCopied = function() if f.onCopied then f.onCopied() end end,
		onEscape = function() f:Hide() end,
	})
	f.edit = edit

	local close = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	close:SetSize(90, 22)
	close:SetPoint("BOTTOM", f, "BOTTOM", 0, 12)
	close:SetText(CLOSE or "Close")
	close:SetScript("OnClick", function() f:Hide() end)
	return f
end

local function ShowBox(title, link, onCopied)
	box = box or BuildBox()
	box.title:SetText(title)
	box.hint:SetText("Press |cffffd100Ctrl+C|r to copy the link, then paste it into your web browser.")
	box.link = link
	box.copied = false
	box.onCopied = function()
		if box.copied then return end
		box.copied = true
		box.hint:SetText("|cff33ff99Copied.|r Paste it into your web browser to send the report.")
		if onCopied then onCopied() end
	end
	box:Show()
	box.edit:SetText(link)
	box.edit:SetFocus()
	box.edit:HighlightText()
	box.edit:SetCursorPosition(0)
	box.edit:HighlightText()
	return box
end
KUI.BugReportBox = function() return box end

local Helper = function(opts) return KUI.ShowHelper and KUI.ShowHelper(opts) or false end
local helperToken = 0

local function HideLater(seconds)
	helperToken = helperToken + 1
	local token = helperToken
	if C_Timer and C_Timer.After then
		C_Timer.After(seconds, function()
			if token == helperToken and KUI.HideHelper then KUI.HideHelper() end
		end)
	end
end

local function Shown(opts)
	helperToken = helperToken + 1
	return Helper(opts)
end

local muted = {}

local function OpenReport(entry)
	local id = entry and KUI:BugId(entry) or nil
	local link = KUI:BugReportLink(entry)
	local title = id and ("Report " .. id) or "Report a problem"
	ShowBox(title, link, function()
		if id then Memory().sent[id] = Version() end
		Shown({ pose = "normal", text = "Copied. Paste it into your web browser to send the report." })
		HideLater(8)
	end)
	Shown({ pose = "normal", text = "Copy the link with Ctrl+C, then open it in your web browser." })
end

local Prompt = function(entry)
	local module, id = KUI:BugModule(entry), KUI:BugId(entry)
	local shown = Shown({
		pose = "normal",
		text = string.format("K-UI hit a problem in %s.\n\nSend a report so it can be fixed?", module),
		buttons = {
			{ text = "Send report", onClick = function() OpenReport(entry) end },
			{ text = "Not now", onClick = function()
				muted[id] = true
				Shown({ pose = "normal", text = "You can send it later with /kui report." })
				HideLater(6)
			end },
		},
		onClose = function() muted[id] = true end,
	})
	if not shown then
		Say(string.format("hit a problem in %s. Type |cffffd100/kui report|r to send a report.", module))
	end
end

local prompted = {}
local promptCount = 0
local lastPromptAt = -math.huge
local waiting
local waiter = CreateFrame("Frame")

function KUI:BugPromptEnabled()
	return not (KUI.db and KUI.db.bugReportPrompt == false)
end

function KUI:SetBugPromptEnabled(on)
	if KUI.db then KUI.db.bugReportPrompt = on and true or false end
end

local function InCombat()
	local ok, combat = pcall(InCombatLockdown)
	return ok and Plain(combat) and combat
end

local function Now()
	local ok, t = pcall(GetTime)
	return ok and t or 0
end

local function TryPrompt(entry)
	if not KUI:BugPromptEnabled() then return end
	local id = KUI:BugId(entry)
	if prompted[id] or muted[id] or promptCount >= MAX_PROMPTS then return end
	if Now() - lastPromptAt < PROMPT_GAP then return end
	if InCombat() then
		waiting = entry
		waiter:RegisterEvent("PLAYER_REGEN_ENABLED")
		return
	end
	prompted[id] = true
	promptCount = promptCount + 1
	lastPromptAt = Now()
	Prompt(entry)
end

waiter:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_REGEN_ENABLED")
	local entry = waiting
	waiting = nil
	if entry and C_Timer and C_Timer.After then
		C_Timer.After(PROMPT_DELAY, function() pcall(TryPrompt, entry) end)
	end
end)

function KUI:OnErrorNoted(entry)
	if type(entry) ~= "table" or not KUI:BugPromptEnabled() then return end
	local id = KUI:BugId(entry)
	if prompted[id] or muted[id] then return end
	local reportedOn = Memory().sent[id]
	if reportedOn and reportedOn == Version() then return end
	if C_Timer and C_Timer.After then
		C_Timer.After(PROMPT_DELAY, function() pcall(TryPrompt, entry) end)
	end
end

function KUI:OpenBugReport()
	local log = KUI.GetErrorLog and KUI:GetErrorLog() or {}
	local newest
	for _, e in ipairs(log) do
		if type(e) == "table" and (not newest or (e.l or 0) >= (newest.l or 0)) then newest = e end
	end
	if newest then
		OpenReport(newest)
	else
		OpenReport(nil)
		Shown({ pose = "normal", text = "No K-UI errors recorded. You can still use the link to describe a problem." })
	end
end

local login = CreateFrame("Frame")
login:RegisterEvent("PLAYER_ENTERING_WORLD")
login:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_ENTERING_WORLD")
	local start = tonumber(KUI.ErrorLogSessionStart) or 0
	local log = KUI.GetErrorLog and KUI:GetErrorLog() or {}
	for _, e in ipairs(log) do
		if type(e) == "table" and (tonumber(e.l) or 0) >= start then
			pcall(KUI.OnErrorNoted, KUI, e)
		end
	end
end)

function KUI:BugReportTest()
	local entry = { k = "error", m = "BugReport.lua:1: test report from /kui bugtest (not a real bug)",
		s = { "BugReport.lua:1: in function 'BugReportTest'" }, n = 1, l = time and time() or 0 }
	if not KUI.ShowHelper then
		Say("bug test: the helper isn't loaded (TooltipAnchorCache.lua missing or failed), so you get this chat line instead.")
	end
	local ok, err = pcall(Prompt, entry)
	if ok then
		Say("bug test: case " .. KUI:BugId(entry) .. " sent to the helper" .. (KUI.ShowHelper and "." or " (chat line only)."))
	else
		Say("bug test failed: " .. tostring(err))
	end
end
