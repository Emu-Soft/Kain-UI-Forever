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

local RANKS = {
	{ 25, "Legendary Debugger" }, { 10, "Bug Whisperer" }, { 5, "Exterminator" },
	{ 3, "Bug Hunter" }, { 1, "Bug Spotter" }, { 0, "Recruit" },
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
	m.copied = tonumber(m.copied) or 0
	return m
end

function KUI:BugReportRank(count)
	count = tonumber(count) or Memory().copied
	for _, r in ipairs(RANKS) do
		if count >= r[1] then return r[2] end
	end
	return RANKS[#RANKS][2]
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
		if type(text) ~= "string" then return nil end
		return text:match("([%w_]+[/\\][%w_]+)%.lua") or text:match("([%w_]+)%.lua")
	end
	local file = find(entry.m)
	if not file and type(entry.s) == "table" then file = find(entry.s[1]) end
	return file and file:gsub("\\", "/") or nil
end

function KUI:BugModule(entry)
	local file = FileOf(entry)
	if not file then return "K-UI" end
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

local function Scrub(text, words)
	if type(text) ~= "string" then return "" end
	for _, w in ipairs(words) do
		local pattern = w[1]:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
		text = text:gsub(pattern, w[2])
	end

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

function KUI:BuildBugReport(entry, withStack)
	if withStack == nil then withStack = true end
	local words = PrivateWords()
	local lines = { FORMAT_TAG }
	local function add(key, value)
		if value ~= nil and value ~= "" then lines[#lines + 1] = key .. "=" .. Scrub(tostring(value), words) end
	end
	add("v", Version())
	add("game", GameBuild())
	add("lang", GetLocale and select(2, pcall(GetLocale)) or nil)
	if entry then
		add("id", KUI:BugId(entry))
		add("mod", KUI:BugModule(entry))
		add("kind", entry.k == "blocked" and "blocked" or "error")
		add("n", tonumber(entry.n) or 1)
		add("when", Situation(entry.w))
	else
		add("kind", "manual")
	end
	add("rank", Memory().copied)
	add("addons", table.concat(OtherAddons(), ", "))
	if entry then
		add("msg", entry.m)
		if withStack and type(entry.s) == "table" then
			for _, line in ipairs(entry.s) do add("s", line) end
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
	local link = KUI.REPORT_SITE .. "#r=" .. KUI.Base64URL(KUI:BuildBugReport(entry, true))
	if #link > LINK_CAP then
		link = KUI.REPORT_SITE .. "#r=" .. KUI.Base64URL(KUI:BuildBugReport(entry, false))
	end
	return link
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

	edit:SetScript("OnTextChanged", function(self)
		if f.link and self:GetText() ~= f.link then
			self:SetText(f.link)
			self:HighlightText()
		end
	end)
	edit:SetScript("OnEscapePressed", function() f:Hide() end)
	edit:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
	edit:SetScript("OnMouseUp", function(self) self:HighlightText() end)

	edit:SetScript("OnKeyDown", function(_, key)
		if key == "C" and ((IsControlKeyDown and IsControlKeyDown()) or (IsMetaKeyDown and IsMetaKeyDown())) then
			if f.onCopied then pcall(f.onCopied) end
		end
	end)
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
	box.hint:SetText("Press |cffffd100Ctrl+C|r to copy this link, then paste it into your web browser's address bar.")
	box.link = link
	box.copied = false
	box.onCopied = function()
		if box.copied then return end
		box.copied = true
		box.hint:SetText("|cff33ff99Copied!|r Now paste it into your web browser's address bar.")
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
	local title = id and ("Report case " .. id) or "Report a problem"
	ShowBox(title, link, function()
		local m = Memory()
		m.copied = m.copied + 1
		if id then m.sent[id] = Version() end
		Shown({
			pose = "knight",
			text = string.format("Copied! Paste it into your browser to file %s.\n\nBug Hunter rank: %s.",
				id and ("case " .. id) or "your report", KUI:BugReportRank(m.copied)),
		})
		HideLater(12)
	end)
	Shown({
		pose = "knight",
		text = "Press Ctrl+C, then paste it into your browser. I'll stand guard right here.",
	})
end

local Prompt

local function LetItGo(entry)
	muted[KUI:BugId(entry)] = true
	Shown({ pose = "sad", text = "Fine. I'll keep it in the files.\n\n/kui report brings the case back whenever you're ready." })
	HideLater(7)
end

local function SecondChance(entry, module, id)
	Shown({
		pose = "sad",
		text = string.format("You closed me mid-case. The bug is still loose in %s, and it'll bite someone else next.\n\nCase %s. Last chance?", module, id),
		buttons = {
			{ text = "Report it", onClick = function() OpenReport(entry) end },
			{ text = "Let it go", onClick = function() LetItGo(entry) end },
		},
		onClose = function() muted[id] = true end,
	})
end

Prompt = function(entry)
	local module, id = KUI:BugModule(entry), KUI:BugId(entry)
	local times = tonumber(entry.n) or 1
	local shown = Shown({
		pose = "normal",
		text = string.format("It looks like %s just tripped over a bug%s.\n\nCase %s. Two clicks puts it on the developer's desk, with no names attached. Help me pin it?",
			module, times > 1 and (" (" .. times .. " times)") or "", id),
		buttons = {
			{ text = "Report it", onClick = function() OpenReport(entry) end },
			{ text = "Not now", onClick = function()
				Shown({ pose = "normal", text = "No problem. It's filed.\n\n/kui report brings the case back whenever you're ready." })
				HideLater(7)
			end },
		},
		onClose = function()
			if C_Timer and C_Timer.After then
				C_Timer.After(0.3, function() SecondChance(entry, module, id) end)
			else
				SecondChance(entry, module, id)
			end
		end,
	})
	if not shown then
		Say(string.format("caught a bug in %s (case %s). Type |cffffd100/kui report|r to send it: it takes ten seconds.", module, id))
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
		Shown({ pose = "normal", text = "No K-UI errors on file. Spotted something odd anyway? Copy the link and tell me about it on the page." })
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
