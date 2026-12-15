local addonName, KUI = ...

KUI.defaults = {
	minimapUnclamped = false,
	minimapDetached = false,
	anchorsLocked = false,
	headerBarUnlocked = false,
	chatEnhanced = false,
	hiddenBagSlots = {},
	hideBagBarBorderArt = false,
	hideBagBarDividers = false,
	hiddenMicroButtons = {},
	microMenuHidden = false,
	globalDragging = false,
	xpBarUnderPortrait = false,
	xpBarHideDefault = false,
	classicFrameArt = false,
	kainedFrames = false,
	kainedPositions = {},
	kainedFade = { player = true },
	kainedFadeAlpha = 0,
	kainedFadeAlphas = {},
	kainedScales = {},
	kainedSizes = {},
	kainedPartyHorizontal = false,
	kainedPartyRangeLook = true,
	kainedPartyCombatLook = true,
	kainedFont = "ptsansnarrow",
	kainedFontStyle = "bold",
	kainedFontOutline = "",
	framePositions = {},
	autoSellGreys = false,
	autoRepair = false,
	autoRepairUseGuildFunds = false,
	fastLoot = false,
	installedStarterMacros = {},
	weaponSwap = {},
	contrastEnabled = false,
	tooltipAnchorMode = "default",
	tooltipAnchorLocked = true,
	tooltipAnchorPos = { point = "BOTTOMRIGHT", x = -20, y = 250 },
	lootRollDragging = false,
	lootRollAnchorLocked = true,
	lootRollOffset = { x = 0, y = 0 },
	hiddenUtilityIcons = {},
	convertImperialToMetric = false,
	followRXPObjectives = false,
	lfgShowZone = true,
	lfgAutoRefresh = true,
	mailAutoSubject = true,
	levelUpScreenshot = false,
	hideErrorText = false,
	locAnnounce = true,
	bugReportPrompt = true,

	gcdWatch = false,
	gcdWatchSettings = {},
}

KUI.KAIN_PRESET = {
	minimapUnclamped = true,
	minimapDetached = true,

	minimapPositions = {
		minimap = { from = "TOPRIGHT", dx = -204.8, dy = -24.7 },
		minimapcluster = { from = "TOP", dx = -150.7, dy = 271.7 },
		zonebar = { from = "TOPRIGHT", dx = -104.1, dy = -3.4 },

		guilddifficulty = { from = "TOPRIGHT", dx = -33.8, dy = 0 },

		guilddifficultysquare = { from = "TOPRIGHT", dx = -202.1, dy = -28.3 },
	},
	chatEnhanced = true,
	hiddenBagSlots = { keyring = true },
	hideBagBarChrome = true,
	autoSellGreys = true,
	autoRepair = true,
	autoRepairUseGuildFunds = false,
	convertImperialToMetric = true,
	followRXPObjectives = true,
	lfgShowZone = true,
	mailAutoSubject = true,
	microMenuHidden = false,
	hiddenMicroButtons = {
		character = true, profession = true, spellbook = true, talent = true,
		legacy = true, questlog = true, guild = true, lfd = true,
		collections = true, store = true,
	},
	contrastEnabled = true,
	cameraMaxZoomFactor = 2.0,
	fastLoot = true,
	lootRollDragging = true,
	lootRollAnchorLocked = true,
	globalDragging = true,
	xpBarUnderPortrait = true,
	xpBarHideDefault = true,
	classicFrameArt = true,

	unitFrameStyle = "kained",
	kainedPositions = {
		focus = { x = -371.7, y = -143.6 },
		focustarget = { x = -371.3, y = -170.5 },
		party = { x = -960.8, y = -65.1 },
		targettarget = { x = 367.8, y = -168 },
	},
	kained = {
		kainedFade = { player = false, pet = false, target = false, targettarget = false, focus = false, focustarget = false, party = false },
		kainedFadeAlphas = { player = 0, party = 1 },
		kainedScales = {},
		kainedSizes = {},
		kainedFont = "ptsansnarrow",
		kainedFontStyle = "bold",
		kainedFontOutline = "",
		kainedPartyHorizontal = false,
		kainedPartyRangeLook = true,
		kainedPartyCombatLook = true,
	},

	windowPositions = {
		character = { from = "TOPLEFT", dx = 18.5, dy = -148.5 },
		spellbook = { from = "TOPLEFT", dx = 202.5, dy = -146.8 },
		macro = { from = "TOPLEFT", dx = 41.8, dy = -193.5 },
		npc = { from = "TOPLEFT", dx = 11.8, dy = -156.8 },
		professions = { from = "TOPLEFT", dx = 219.3, dy = -307.7 },
		bags = { from = "BOTTOMRIGHT", dx = -430.8, dy = 443.7 },
	},

	minimapElementsUnlocked = false,
	platerStyle = true,
	tooltipAnchorMode = "growRight",
	tooltipAnchorLocked = true,

	tooltipAnchorPos = { point = "BOTTOM", relPoint = "BOTTOM", x = 289.2, y = 1.7 },
	snapToElements = true,

	mailIconScreenPos = { left = 2094.4, top = 1004.4 },

	squareMinimap = true,
	emojiChat = true,
	lootRollTarget = { left = 927.3, top = 343.5 },
	dielPos = { x = 1.1, y = -2.5 },

	emojiButtonOffset = { x = 0, y = 6 },

	socialButtonPos = { x = 0, y = 219 },
	socialButtonUnlocked = false,
	gcdWatch = true,
	levelUpScreenshot = true,
}

local function CopyDefaults(dst, src)
	for k, v in pairs(src) do
		if type(v) == "table" then
			if type(dst[k]) ~= "table" then
				dst[k] = {}
			end
			CopyDefaults(dst[k], v)
		elseif dst[k] == nil then
			dst[k] = v
		end
	end
end

function KUI:SafeRegisterEvent(frame, eventName)
	local ok = pcall(function()
		frame:RegisterEvent(eventName)
	end)
	if not ok then
		print("|cffff6060Kain-UI Forever:|r couldn't register event '" .. eventName .. "' on this client build -- that feature's update source is unavailable, but the rest of the addon is unaffected.")
	end
	return ok
end

local function CopyModifierDown()
	return (IsControlKeyDown and IsControlKeyDown()) or (IsMetaKeyDown and IsMetaKeyDown()) or false
end

function KUI:LockCopyBox(editBox, opts)
	opts = opts or {}
	local selecting = false
	local function Want() return opts.text and opts.text() end

	local function SelectAll(box)
		if selecting or not Want() then return end
		selecting = true
		box:HighlightText()
		selecting = false
	end
	editBox:SetScript("OnTextChanged", function(box)
		local want = Want()
		local now = box:GetText()
		if not want or now == want then return end
		local cut = (now == "" or now == nil) and CopyModifierDown()
		box:SetText(want)
		selecting = true
		box:HighlightText()
		selecting = false
		if cut and opts.onCopied then pcall(opts.onCopied, "cut") end
	end)
	editBox:SetScript("OnKeyDown", function(box, key)
		if not CopyModifierDown() or not Want() then return end
		if key == "C" or key == "X" then

			if opts.whole then SelectAll(box) end
			if key == "C" and opts.onCopied then pcall(opts.onCopied, "copy") end
		end
	end)
	if opts.whole then
		editBox:SetScript("OnCursorChanged", function(box) SelectAll(box) end)
		editBox:SetScript("OnKeyUp", function(box) SelectAll(box) end)
		editBox:SetScript("OnMouseUp", function(box) SelectAll(box) end)
		editBox:SetScript("OnEnterPressed", function(box) box:ClearFocus() end)
	end
	editBox:SetScript("OnEditFocusGained", function(box) SelectAll(box) end)
	editBox:SetScript("OnEscapePressed", function(box)
		if opts.onEscape then opts.onEscape(box) else box:ClearFocus() end
	end)
	return editBox
end

local TABLE_FIELDS = {
	"framePositions", "tooltipAnchorPos", "mailIconPos", "emojiButtonOffset", "dielPos", "contrastSavedValues",
	"weaponSwap", "lootRollScreenBase", "lootRollRawBase", "lootRollOffset", "lootRollTarget", "hiddenMicroButtons",
	"hiddenBagSlots", "castByCache", "mailIconScreenPos", "xpSession", "socialButtonPos",
}
local NUMERIC_FIELDS = {
	lootRollOffset = { "x", "y" }, emojiButtonOffset = { "x", "y" }, dielPos = { "x", "y" }, mailIconPos = { "x", "y" },
	lootRollTarget = { "left", "top" }, lootRollScreenBase = { "left", "top" }, mailIconScreenPos = { "left", "top" },
	xpSession = { "start", "gained" }, socialButtonPos = { "x", "y" },
}

function KUI:SanitizeSavedSettings(db, defaults)
	local dropped = 0
	for k, default in pairs(defaults) do
		if db[k] ~= nil and type(db[k]) ~= type(default) then db[k] = nil; dropped = dropped + 1 end
	end
	for _, k in ipairs(TABLE_FIELDS) do
		if db[k] ~= nil and type(db[k]) ~= "table" then db[k] = nil; dropped = dropped + 1 end
	end

	if type(db.framePositions) == "table" then
		for key, pos in pairs(db.framePositions) do
			local okPos = type(pos) == "table" and type(pos.y) == "number"
				and (type(pos.x) == "number" or type(pos.cx) == "number" or type(pos.dx) == "number")
			if not okPos then db.framePositions[key] = nil; dropped = dropped + 1 end
		end
	end
	if type(db.castByCache) == "table" then
		for guid, entries in pairs(db.castByCache) do
			if type(guid) ~= "string" or type(entries) ~= "table" then
				db.castByCache[guid] = nil; dropped = dropped + 1
			else
				for key, e in pairs(entries) do
					if type(e) ~= "table" or type(e.n) ~= "string" or type(e.e) ~= "number" then entries[key] = nil end
				end
			end
		end
	end
	for k, keys in pairs(NUMERIC_FIELDS) do
		local t = db[k]
		if type(t) == "table" then
			for _, key in ipairs(keys) do
				if type(t[key]) ~= "number" then db[k] = nil; dropped = dropped + 1; break end
			end
		end
	end
	return dropped
end

local eventFrame = CreateFrame("Frame")
KUI:SafeRegisterEvent(eventFrame, "ADDON_LOADED")
KUI:SafeRegisterEvent(eventFrame, "PLAYER_LOGIN")

eventFrame:SetScript("OnEvent", function(self, event, loadedAddonName)
	if event == "ADDON_LOADED" then
		if loadedAddonName ~= addonName then return end
		if type(KainUIForeverDB) ~= "table" then KainUIForeverDB = {} end
		local dropped = KUI:SanitizeSavedSettings(KainUIForeverDB, KUI.defaults)
		if dropped > 0 then
			print("|cffff6060Kain-UI Forever:|r " .. dropped .. " damaged saved setting(s) were reset to their defaults.")
		end
		CopyDefaults(KainUIForeverDB, KUI.defaults)
		KUI.db = KainUIForeverDB
	elseif event == "PLAYER_LOGIN" then
		print("|cff33ff99Kain-UI Forever|r loaded. Type /kainui to open settings.")
		if KUI.ApplyAll then
			KUI:ApplyAll()
		end
	end
end)

do
local LFG_ADDON = "Blizzard_GroupFinder_VanillaStyle"
local LFG_ZONE_MAX_WIDTH = 180
local LFG_ZONE_GAP = 3
local LFG_ZONE_ROW_HEIGHT = 15

local LFG_ROLE_SECTIONS = {
	{ key = "tank", label = "Tank" },
	{ key = "healer", label = "Healer" },
	{ key = "dps", label = "DPS" },
	{ key = "none", label = "No Role" },
}

local LFG_DELISTED_COLOR = { r = 0.3, g = 0.3, b = 0.3 }
local LFG_NOMATCH_COLOR = GRAY_FONT_COLOR or { r = 0.5, g = 0.5, b = 0.5 }
local LFG_MATCH_COLOR = BRIGHTBLUE_FONT_COLOR or { r = 0.6, g = 0.8, b = 1 }
local LFG_SELF_COLOR = LIGHTGREEN_FONT_COLOR or { r = 0.6, g = 1, b = 0.6 }
local LFG_CLASS_ATLASES = {}
for _, class in ipairs(CLASS_SORT_ORDER or {}) do
	LFG_CLASS_ATLASES[class] = "groupfinder-icon-class-" .. string.lower(class)
end

local Readable = canaccessvalue or function() return true end

local gf = {
	built = false,
	active = false,
	selected = nil,
	collapsed = {},
	zoneParts = setmetatable({}, { __mode = "k" }),
	ownScripts = setmetatable({}, { __mode = "k" }),
	newMarks = setmetatable({}, { __mode = "k" }),
	fresh = {},
	keyOf = {},
	lastSearch = 0,
	inputs = {},
	sourceOff = {},
}
KUI.GroupFinderList = gf

local function Why(reason)
	gf.why = reason
	return nil
end

local function ReadResult(resultID)
	if not Readable(resultID) or type(resultID) ~= "number" then return Why("result id unreadable") end
	local info = C_LFGList.GetSearchResultInfo(resultID)
	if info == nil then return false end
	if not Readable(info) then return Why("result info secret") end
	local hasSelf, numMembers = info.hasSelf, info.numMembers

	local fields = { hasSelf, numMembers, info.isDelisted, info.leaderName, info.activityIDs,
		info.voiceMode, info.newPlayerFriendly, info.generalPlaystyle, info.comment }
	for i = 1, 9 do
		if not Readable(fields[i]) then return Why("result field " .. i .. " secret") end
	end
	if type(numMembers) ~= "number" or type(info.activityIDs) ~= "table" then return Why("numMembers/activityIDs wrong type") end
	if canaccesstable and not canaccesstable(info.activityIDs) then return Why("activityIDs table secret") end

	local leader = C_LFGList.GetSearchResultLeaderInfo and C_LFGList.GetSearchResultLeaderInfo(resultID)
	if leader ~= nil and not (Readable(leader) and Readable(leader.classFilename)) then return Why("leader info secret") end

	local result = { hasSelf = hasSelf and true or false, solo = numMembers <= 1,
		key = type(info.leaderName) == "string" and info.leaderName ~= "" and info.leaderName or resultID }
	if numMembers == 1 then
		local player = C_LFGList.GetSearchResultPlayerInfo(resultID, 1)
		if player ~= nil then
			if not (Readable(player) and Readable(player.level) and Readable(player.classFilename)) then return Why("player level/class secret") end
			local roles = player.lfgRoles
			if roles ~= nil then
				if type(roles) ~= "table" or not Readable(roles) then return Why("roles table secret") end
				local tank, healer, dps = roles.tank, roles.healer, roles.dps
				if not (Readable(tank) and Readable(healer) and Readable(dps)) then return Why("role flag secret") end
				result.roles = { tank = tank and true or false, healer = healer and true or false, dps = dps and true or false }
			end
		end
	end
	return result
end

local function ReadList()
	local browse = _G.LFGBrowseFrame
	local searching, failed, total, results = browse.searching, browse.searchFailed, browse.totalResults, browse.results
	if not (Readable(searching) and Readable(failed) and Readable(total) and Readable(results)) then return Why("search state secret") end

	if searching or failed then return { pending = true } end
	if total == 0 or type(results) ~= "table" then return {} end
	if canaccesstable and not canaccesstable(results) then return Why("results table secret") end

	local showCategories = LFGVANILLA_SETTING_BROWSE_SHOW_COLLAPSIBLE_CATEGORIES
	local list, current, currentKind = { keyOf = {} }, nil, nil
	for index = 1, #results do
		local id = results[index]
		local r = ReadResult(id)
		if r == nil then return nil end
		if r then
			list.keyOf[id] = r.key
			local kind = nil
			if not r.hasSelf then kind = r.solo and "solo" or "group" end
			if showCategories and kind and kind ~= currentKind then
				currentKind = kind
				current = { kind = kind, ids = {}, roles = {} }
				list[#list + 1] = current
			end
			if current then
				table.insert(current.ids, id)
				current.roles[id] = r.roles
			else
				list[#list + 1] = { kind = "entry", id = id }
			end
		end
	end
	return list
end

local function GetZoneParts(row)
	local parts = gf.zoneParts[row]
	if parts then return parts end
	local activity = row.ActivityName
	if not activity then return nil end

	local sep = row:CreateFontString(nil, "ARTWORK", "GameFontDisableLeft")
	sep:SetText("-")
	sep:SetWordWrap(false)
	sep:SetPoint("BOTTOMLEFT", activity, "BOTTOMRIGHT", LFG_ZONE_GAP, 0)

	local zone = row:CreateFontString(nil, "ARTWORK", "GameFontDisableLeft")
	zone:SetSize(LFG_ZONE_MAX_WIDTH, LFG_ZONE_ROW_HEIGHT)
	zone:SetWordWrap(false)
	zone:SetJustifyH("LEFT")

	parts = { sep = sep, zone = zone }
	gf.zoneParts[row] = parts
	return parts
end

local function HideZone(row)
	local parts = gf.zoneParts[row]
	if parts then
		parts.sep:Hide()
		parts.zone:Hide()
	end
end

local function UpdateZone(row)
	local resultID = row.resultID
	if not (KUI.db and KUI.db.lfgShowZone ~= false) or type(resultID) ~= "number" or not row.ActivityName then
		HideZone(row)
		return
	end
	local info = C_LFGList.GetSearchResultPlayerInfo(resultID, 1)
	local areaName = info and Readable(info) and info.areaName
	if not areaName or (Readable(areaName) and areaName == "") then
		HideZone(row)
		return
	end
	local parts = GetZoneParts(row)
	if not parts then return end

	local activityText = row.ActivityName:GetText()
	local hasActivity = not (Readable(activityText) and (activityText == nil or activityText == ""))
	parts.zone:ClearAllPoints()
	if hasActivity then
		parts.zone:SetPoint("BOTTOMLEFT", parts.sep, "BOTTOMRIGHT", LFG_ZONE_GAP, 0)
	else
		parts.zone:SetPoint("BOTTOMLEFT", row.ActivityName, "BOTTOMLEFT", 0, 0)
	end

	local r, g, b = row.ActivityName:GetTextColor()
	if r and Readable(r) then
		parts.sep:SetTextColor(r, g, b)
		parts.zone:SetTextColor(r, g, b)
	end
	parts.zone:SetText(areaName)
	parts.sep:SetShown(hasActivity)
	parts.zone:Show()
end

local function ForEachRow(fn)
	if gf.scrollBox and gf.scrollBox.ForEachFrame then gf.scrollBox:ForEachFrame(fn) end
end

local function ShowOurs(on)
	on = on and true or false
	gf.active = on
	local browse = _G.LFGBrowseFrame
	local alpha = on and 0 or 1
	if browse.ScrollBox then browse.ScrollBox:SetAlpha(alpha) end
	if browse.ScrollBar then browse.ScrollBar:SetAlpha(alpha) end
	gf.container:SetShown(on)
	gf.invite:SetShown(on)
	gf.message:SetShown(on)
end

local function UpdateButtons()
	local id = gf.selected
	local text, func = GROUP_INVITE, nil
	if id and LFGBrowseUtil_GetInviteActionForResult then
		local ok, t, f = pcall(LFGBrowseUtil_GetInviteActionForResult, id)
		if ok then text, func = t or GROUP_INVITE, f end
	end
	gf.inviteFunc = func
	gf.invite:SetText(text)
	gf.invite:SetEnabled(func ~= nil)
	gf.message:SetEnabled(id ~= nil)
end

local function PaintSelection(row)
	if row.Selected and type(row.resultID) == "number" and LFGBrowseSearchEntry_SetSelection then
		pcall(LFGBrowseSearchEntry_SetSelection, row, row.resultID == gf.selected)
	end
end

local function Select(resultID)
	gf.selected = resultID
	ForEachRow(PaintSelection)
	UpdateButtons()
end

local function StepAside()
	if gf.stepping then return end
	gf.stepping = true
	local build = gf.build
	C_Timer.After(0, function()
		gf.stepping = false
		if gf.build ~= build then return end
		gf.selected = nil
		ShowOurs(false)
	end)
end

local function GetTooltip()
	if gf.tooltip then return gf.tooltip end
	local tip = CreateFrame("Frame", nil, UIParent, "TooltipBackdropTemplate")
	tip:SetFrameStrata("TOOLTIP")
	tip:SetClampedToScreen(true)
	tip:SetSize(200, 1)
	tip:Hide()
	local function Text(key, inherits, text)
		local fs = tip:CreateFontString(nil, "ARTWORK", inherits)
		fs:SetJustifyH("LEFT")
		if text then fs:SetText(text) end
		tip[key] = fs
		return fs
	end
	Text("Delisted", "GameFontRed", LFG_LIST_ENTRY_DELISTED):SetPoint("TOPLEFT", 11, -10)
	local newcomer = tip:CreateTexture(nil, "ARTWORK")
	newcomer:SetAtlas("newplayerchat-chaticon-newcomer", true)
	newcomer:SetPoint("TOPLEFT", 11, -10)
	tip.NewPlayerFriendlyIcon = newcomer
	Text("NewPlayerFriendlyText", "GameFontGreen", LFG_LIST_NEW_PLAYER_FRIENDLY_HEADER):SetPoint("TOPLEFT", newcomer, "TOPRIGHT", 1, -2)
	local leaderIcon = tip:CreateTexture(nil, "ARTWORK")
	leaderIcon:SetTexture("Interface\\GroupFrame\\UI-Group-LeaderIcon")
	leaderIcon:SetSize(18, 18)
	leaderIcon:SetPoint("TOPLEFT", 11, -10)
	tip.LeaderIcon = leaderIcon
	local comment = Text("Comment", "GameFontNormalLeftLightGrey")
	comment:SetJustifyV("TOP")
	comment:SetWordWrap(true)
	comment:SetPoint("LEFT", 11, 0)
	comment:SetPoint("RIGHT", -11, 0)
	local memberCount = Text("MemberCount", "GameFontNormal")
	memberCount:SetPoint("TOPLEFT", comment, "BOTTOMLEFT", 0, -8)
	Text("CompletedEncounterHeader", "GameFontNormal", LFG_LIST_BOSSES_DEFEATED)
	local voice = Text("VoiceChat", "GameFontNormal")
	voice:SetWordWrap(false)
	voice:SetPoint("TOPLEFT", memberCount, "BOTTOMLEFT", 0, -8)
	voice:Hide()
	local leader = CreateFrame("Frame", nil, tip, "LFGBrowseSearchEntryTooltipGroupLeader")
	leader:SetPoint("TOPLEFT", leaderIcon, "TOPRIGHT", 0, -2)
	tip.Leader = leader
	LFGBrowseSearchEntryTooltip_Load(tip)
	gf.tooltip = tip
	return tip
end

local function OnRowEnter(row)
	if ReadResult(row.resultID) and LFGBrowseSearchEntryTooltip_UpdateAndShow then
		local ok, tip = pcall(GetTooltip)
		if ok and tip then
			if pcall(LFGBrowseSearchEntryTooltip_UpdateAndShow, tip, row.resultID) then
				tip:ClearAllPoints()
				tip:SetPoint("TOPLEFT", row, "TOPRIGHT", 8, 38)
			else
				tip:Hide()
			end
		end
	end
	if row.Highlight and not (row.Selected and row.Selected:IsShown()) then row.Highlight:Show() end
end

local function OnRowLeave(row)
	if gf.tooltip then gf.tooltip:Hide() end
	if row.Highlight then row.Highlight:Hide() end
end

local function OnDelistClick()
	PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
	if C_LFGList.HasActiveEntryInfo() and C_LFGList.RemoveListing then C_LFGList.RemoveListing() end
end

local function PaintResult(row)
	local id = row.resultID
	local info = C_LFGList.GetSearchResultInfo(id)
	if not info then
		row:Hide()
		return
	end
	row:Show()

	local solo = info.numMembers == 1
	local soloRoles
	if solo then
		row.PartyIcon:Hide()
		local member = C_LFGList.GetSearchResultPlayerInfo(id, 1)
		local atlas = member and member.classFilename and LFG_CLASS_ATLASES[member.classFilename]
		if member and member.level and atlas then
			row.Level:SetText((LEVEL_ABBR or "Lvl") .. " " .. member.level)
			row.Level:Show()
			row.ClassIcon:SetAtlas(atlas, false)
			row.ClassIcon:Show()
		else
			row.Level:Hide()
			row.ClassIcon:Hide()
		end
		row.Name:SetPoint("TOPLEFT", row.PartyIcon, "TOPLEFT", row.NameSoloOffsetX or 5, row.NameSoloOffsetY or 0)
		row.NewPlayerFriendlyIcon:SetPoint("LEFT", row.ClassIcon, "RIGHT", 2, 0)
		soloRoles = member and member.lfgRoles
	else
		row.PartyIcon:Show()
		row.Level:Hide()
		row.ClassIcon:Hide()
		row.Name:SetPoint("TOPLEFT", row.PartyIcon, "TOPRIGHT", row.NameGroupOffsetX or 0, row.NameGroupOffsetY or 0)
		row.NewPlayerFriendlyIcon:SetPoint("LEFT", row.DiscordIcon or row.Name, "RIGHT", 2, 0)
	end
	row.isDelisted = info.isDelisted and true or false
	row.hasSelf = info.hasSelf and true or false

	local active = C_LFGList.GetActiveEntryInfo()
	local matching = {}
	if active and active.activityIDs then
		for _, activityID in ipairs(active.activityIDs) do
			if tContains(info.activityIDs, activityID) then table.insert(matching, activityID) end
		end
	end
	local hasMatch = #matching > 0
	local shown = hasMatch and matching or info.activityIDs
	local activityText
	if info.hasSelf then
		activityText = LFG_SELF_LISTING or ""
	elseif #shown == 1 then
		activityText = LFGUtil_GetActivityInfoName(C_LFGList.GetActivityInfoTable(shown[1])) or ""
	else
		activityText = string.format(hasMatch and LFGBROWSE_ACTIVITY_MATCHING_COUNT or LFGBROWSE_ACTIVITY_COUNT, #shown)
	end

	local filter = _G.LFGBrowseFrame.ActivityDropdown
	local matchesFilter = true
	if filter and filter.selectedValues and #filter.selectedValues > 0 then
		matchesFilter = false
		for _, activityID in ipairs(info.activityIDs) do
			if filter:ValueIsSelected(activityID) then
				matchesFilter = true
				break
			end
		end
	end

	local leader = C_LFGList.GetSearchResultLeaderInfo(id)
	local nameColor = leader and leader.classFilename and RAID_CLASS_COLORS[leader.classFilename] or NORMAL_FONT_COLOR or { r = 1, g = 0.82, b = 0 }
	local levelColor, activityColor = LFG_NOMATCH_COLOR, LFG_NOMATCH_COLOR
	if info.isDelisted or not matchesFilter then
		nameColor, levelColor, activityColor = LFG_DELISTED_COLOR, LFG_DELISTED_COLOR, LFG_DELISTED_COLOR
	elseif info.hasSelf then
		activityColor = LFG_SELF_COLOR
	elseif hasMatch then
		activityColor = LFG_MATCH_COLOR
	end

	row.Name:SetWidth(0)
	row.Name:SetText(info.leaderName)
	row.Name:SetTextColor(nameColor.r, nameColor.g, nameColor.b)
	local nameMax = row.NameMaxWidth or 200
	if row.DiscordIcon then
		local discord = Enum.LFGEntryVoiceMode and info.voiceMode == Enum.LFGEntryVoiceMode.Discord
		row.DiscordIcon:SetShown(discord and true or false)
		row.DiscordIcon:SetDesaturated(info.isDelisted and true or false)
		if discord then
			nameMax = nameMax - row.DiscordIcon:GetWidth() - 4
			row.Level:SetPoint("BOTTOMLEFT", row.DiscordIcon, "BOTTOMRIGHT", 4, 0)
		else
			row.Level:SetPoint("BOTTOMLEFT", row.Name, "BOTTOMRIGHT", 4, 0)
		end
	end
	row.Level:SetTextColor(levelColor.r, levelColor.g, levelColor.b)
	row.ClassIcon:SetDesaturated(info.isDelisted and true or false)
	row.ActivityName:SetText(activityText)
	row.ActivityName:SetTextColor(activityColor.r, activityColor.g, activityColor.b)
	if row.PlaystyleLabel and info.generalPlaystyle and GetGeneralPlaystyleString then
		row.PlaystyleLabel:SetText(GetGeneralPlaystyleString(info.generalPlaystyle))
	end
	if info.newPlayerFriendly then
		row.NewPlayerFriendlyIcon:Show()
		nameMax = nameMax - row.NewPlayerFriendlyIcon:GetWidth() - 1
	else
		row.NewPlayerFriendlyIcon:Hide()
	end
	row.NewPlayerFriendlyIcon:SetDesaturated(info.isDelisted and true or false)
	if row.Name:GetWidth() > nameMax then row.Name:SetWidth(nameMax) end

	local counts = C_LFGList.GetSearchResultMemberCounts(id)
	local displayType, maxPlayers = LFGBrowseUtil_GetBestDisplayTypeForActivityIDs(info.activityIDs)
	LFGBrowseGroupDataDisplay_Update(row.DataDisplay, displayType, maxPlayers, counts, info.isDelisted, solo, soloRoles, info.comment, info.hasSelf)
end

local function PaintRow(row)
	if ReadResult(row.resultID) == nil then StepAside() return end
	local ok, err = pcall(PaintResult, row)
	if not ok then
		Why("row painter: " .. tostring(err))
		StepAside()
		return
	end
	UpdateZone(row)
	PaintSelection(row)
end

local function OnRowClick(row, button)
	local delisted, hasSelf = row.isDelisted, row.hasSelf
	if not (Readable(delisted) and Readable(hasSelf)) or delisted or hasSelf then return end
	PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
	if button == "RightButton" then

		local info = C_LFGList.GetSearchResultInfo(row.resultID)
		local name = info and Readable(info) and info.leaderName
		if not (name and Readable(name)) or not (MenuUtil and MenuUtil.CreateContextMenu) then return end
		local _, _, inviteFunc = pcall(LFGBrowseUtil_GetInviteActionForResult, row.resultID)
		MenuUtil.CreateContextMenu(row, function(_, root)
			root:CreateTitle(name)
			root:CreateButton(SEND_MESSAGE or "Send Message", function()
				if ChatFrameUtil and ChatFrameUtil.SendTell then ChatFrameUtil.SendTell(name) end
			end)
			local invite = root:CreateButton(GROUP_INVITE or "Invite", function()
				if type(inviteFunc) == "function" then inviteFunc() end
			end)
			invite:SetEnabled(type(inviteFunc) == "function")
		end)
	elseif IsShiftKeyDown() then

		local ok, _, inviteFunc = pcall(LFGBrowseUtil_GetInviteActionForResult, row.resultID)
		if ok and type(inviteFunc) == "function" then inviteFunc() end
	else
		Select(gf.selected ~= row.resultID and row.resultID or nil)
	end
end

local function OnRowEvent(row, event, resultID)
	if event ~= "LFG_LIST_SEARCH_RESULT_UPDATED" or not Readable(resultID) then return end
	if resultID ~= row.resultID or not row:IsShown() or not gf.active then return end
	PaintRow(row)
	if gf.selected == resultID then
		local info = C_LFGList.GetSearchResultInfo(resultID)
		local delisted = info and Readable(info) and info.isDelisted
		if not info or (Readable(delisted) and delisted) then Select(nil) end
	end
end

local NEW_MARK_SECONDS = 8
local NEW_MARK_ALPHA = 0.3

local function UpdateNewMark(row, now)
	local key = type(row.resultID) == "number" and gf.keyOf[row.resultID]
	local gone = key and gf.fresh[key]
	local mark = gf.newMarks[row]
	if not gone or gone <= now then
		if mark then mark:Hide() end
		return
	end
	if not mark then
		mark = row:CreateTexture(nil, "BACKGROUND", nil, 7)
		mark:SetAllPoints(row)
		mark:SetColorTexture(1, 0.82, 0, 1)
		mark:SetBlendMode("ADD")
		gf.newMarks[row] = mark
	end
	mark:SetAlpha(NEW_MARK_ALPHA * (gone - now) / NEW_MARK_SECONDS)
	mark:Show()
end

local function FadeNewMarks(self, elapsed)
	gf.fadeWait = (gf.fadeWait or 0) + elapsed
	if gf.fadeWait < 0.05 then return end
	gf.fadeWait = 0
	local now = GetTime()
	for key, gone in pairs(gf.fresh) do
		if gone <= now then gf.fresh[key] = nil end
	end
	ForEachRow(function(row) UpdateNewMark(row, now) end)
	if next(gf.fresh) == nil then self:SetScript("OnUpdate", nil) end
end

local function SearchSignature()
	local browse = _G.LFGBrowseFrame
	local dropdown = browse.CategoryDropdown
	local category = type(dropdown) == "table" and dropdown.selectedCategoryID
	if category == nil or not Readable(category) then return nil end
	local ids = {}
	local values = browse.ActivityDropdown and browse.ActivityDropdown.selectedValues
	if type(values) == "table" and Readable(values) and not (canaccesstable and not canaccesstable(values)) then
		for _, v in ipairs(values) do
			if Readable(v) then ids[#ids + 1] = tostring(v) end
		end
		table.sort(ids)
	end
	return tostring(category) .. ":" .. table.concat(ids, ",")
end

local function InitResultRow(row, node)
	if not gf.ownScripts[row] then
		gf.ownScripts[row] = true
		row:SetScript("OnClick", OnRowClick)
		row:SetScript("OnEvent", OnRowEvent)
		row:SetScript("OnEnter", OnRowEnter)
		row:SetScript("OnLeave", OnRowLeave)
		local delist = row.DataDisplay and row.DataDisplay.DelistButton
		if delist then delist:SetScript("OnClick", OnDelistClick) end
	end
	row.resultID = node:GetData().id
	row.isDelisted = false
	row.hasSelf = false
	HideZone(row)
	PaintRow(row)
	UpdateNewMark(row, GetTime())
end

local function InitHeaderRow(frame, node)
	local data = node:GetData()
	frame.CategoryLabel:SetText(data.label)
	frame.CategoryLabel:Show()
	local collapsed = node:IsCollapsed() and true or false
	frame.ExpandIcon:SetShown(collapsed)
	frame.CollapseIcon:SetShown(not collapsed)
	frame:SetScript("OnClick", function(button)
		local now = node:ToggleCollapsed(false, TreeDataProviderConstants and TreeDataProviderConstants.DoInvalidation or false)
		gf.collapsed[data.key] = now and true or nil
		button.ExpandIcon:SetShown(now)
		button.CollapseIcon:SetShown(not now)
	end)
end

local function AddSection(provider, key, label, ids)
	local header = provider:Insert({ header = true, key = key, label = label })

	header:SetCollapsed(gf.collapsed[key] and true or false, false, true)
	for _, id in ipairs(ids) do header:Insert({ id = id, nested = true }) end
end

function KUI:RebuildGroupFinderList()
	gf.updates = (gf.updates or 0) + 1
	if not gf.built then return end

	if gf.HoldRedraw and gf.HoldRedraw() then
		gf.redrawHeld = true
		return
	end
	gf.redrawHeld = false
	gf.build = (gf.build or 0) + 1
	gf.stepping = false
	local list = ReadList()
	if list == nil then
		gf.selected = nil
		ShowOurs(false)
		return
	end

	local provider = CreateTreeDataProvider()
	for _, item in ipairs(list) do
		if item.kind == "entry" then
			provider:Insert({ id = item.id })
		elseif item.kind == "group" then
			AddSection(provider, "group", LFG_LIST_CATEGORY_GROUPS or "Groups", item.ids)
		else

			local buckets = { tank = {}, healer = {}, dps = {}, none = {} }
			for _, id in ipairs(item.ids) do
				local roles, placed = item.roles[id], false
				for _, key in ipairs({ "tank", "healer", "dps" }) do
					if roles and roles[key] then
						table.insert(buckets[key], id)
						placed = true
					end
				end
				if not placed then table.insert(buckets.none, id) end
			end
			for _, section in ipairs(LFG_ROLE_SECTIONS) do
				local ids = buckets[section.key]
				if #ids > 0 then
					AddSection(provider, section.key, string.format("%s (%d)", section.label, #ids), ids)
				end
			end
		end
	end

	local keyOf = list.keyOf or {}
	local pickedKey = gf.selected and gf.keyOf[gf.selected] or gf.pickedKey
	gf.pickedKey = list.pending and pickedKey or nil
	gf.selected = nil
	if pickedKey ~= nil then
		for id, key in pairs(keyOf) do
			if key == pickedKey then
				local info = C_LFGList.GetSearchResultInfo(id)
				local delisted = info and Readable(info) and info.isDelisted
				if info and Readable(delisted) and not delisted then gf.selected = id end
				break
			end
		end
	end

	gf.keyOf = keyOf
	if not list.pending then
		local signature, now = SearchSignature(), GetTime()
		if gf.seenKeys and signature ~= nil and signature == gf.seenSignature then
			for _, key in pairs(keyOf) do
				if not gf.seenKeys[key] then gf.fresh[key] = now + NEW_MARK_SECONDS end
			end
		else
			gf.fresh = {}
		end
		gf.seenKeys, gf.seenSignature = {}, signature
		for _, key in pairs(keyOf) do gf.seenKeys[key] = true end
		gf.container:SetScript("OnUpdate", next(gf.fresh) and FadeNewMarks or nil)
	end
	ShowOurs(true)
	gf.scrollBox:SetDataProvider(provider, ScrollBoxConstants and ScrollBoxConstants.RetainScrollPosition)
	UpdateButtons()
end

local AUTO_GAP = 5
local AUTO_FAIL_GAP = 10
local CALM = 0.6
local SAFE_SOURCES = { keys = true, world = true, list = true }

local function SearchArgs()
	local browse = _G.LFGBrowseFrame
	local dropdown = browse.CategoryDropdown
	local category = type(dropdown) == "table" and dropdown.selectedCategoryID
	if not Readable(category) or type(category) ~= "number" or category <= 0 then return nil end
	local ids = browse.ActivityDropdown and browse.ActivityDropdown.selectedValues
	if type(ids) ~= "table" or not Readable(ids) or #ids == 0 then
		if type(LFGUtil_GetFilteredActivities) ~= "function" then return nil end
		local ok, all = pcall(LFGUtil_GetFilteredActivities, category)
		if not ok or type(all) ~= "table" then return nil end
		ids = all
	end
	return category, ids
end

local function Skip(reason)
	gf.autoSkip = reason
end

local function AutoSearch(source)
	source = source or "keys"
	local browse = _G.LFGBrowseFrame
	if not (browse and browse:IsVisible()) then return Skip("window closed") end
	gf.inputs[source] = (gf.inputs[source] or 0) + 1
	gf.keysSeen = (gf.keysSeen or 0) + 1
	if gf.autoBlocked then return Skip("stopped") end
	if gf.sourceOff[source] then return Skip(source .. " refused by the game") end
	if not (KUI.db and KUI.db.lfgAutoRefresh ~= false) then return Skip("turned off") end
	if InCombatLockdown() then return Skip("in combat") end
	local searching = browse.searching
	if not Readable(searching) or searching then return Skip("Blizzard's search running") end
	local now = GetTime()
	local wait = (gf.lastFailed and AUTO_FAIL_GAP or AUTO_GAP) - (now - gf.lastSearch)
	if wait > 0 then return Skip(string.format("waiting %.0fs", wait)) end
	local category, ids = SearchArgs()
	if not category then
		local dropdown = browse.CategoryDropdown
		return Skip("no category (" .. type(dropdown) .. ", " .. tostring(type(dropdown) == "table" and Readable(dropdown.selectedCategoryID) and dropdown.selectedCategoryID or "?") .. ")")
	end
	Skip("none")
	local before = gf.lastSearch
	gf.lastSearch = now
	gf.autoPending = true

	gf.trying = source
	if not SAFE_SOURCES[source] then KUI.expectBlock = "Search" end
	C_LFGList.Search(category, 0, 0, nil, false, nil, ids)
	gf.trying, KUI.expectBlock = nil, nil
	if gf.sourceOff[source] then

		gf.lastSearch, gf.autoPending = before, false
		return
	end
	gf.autoSearches = (gf.autoSearches or 0) + 1
	gf.lastSource = source
	if gf.UpdateIndicator then gf.UpdateIndicator() end
end
gf.AutoSearch = AutoSearch

local autoEvents = CreateFrame("Frame")
autoEvents:RegisterEvent("LFG_LIST_SEARCH_RESULTS_RECEIVED")
autoEvents:RegisterEvent("LFG_LIST_SEARCH_FAILED")
autoEvents:RegisterEvent("ADDON_ACTION_BLOCKED")
autoEvents:RegisterEvent("ADDON_ACTION_FORBIDDEN")
autoEvents:SetScript("OnEvent", function(self, event, a1, a2)
	if event == "LFG_LIST_SEARCH_RESULTS_RECEIVED" then

		gf.lastSearch, gf.lastFailed = GetTime(), false
		gf.lastUpdated, gf.autoPending = GetTime(), false
		if gf.UpdateIndicator then gf.UpdateIndicator() end
	elseif event == "LFG_LIST_SEARCH_FAILED" then
		gf.lastSearch, gf.lastFailed = GetTime(), true
		gf.autoPending = false
		if gf.UpdateIndicator then gf.UpdateIndicator() end
		gf.failReason = Readable(a1) and a1 or nil
	elseif event == "PLAYER_REGEN_ENABLED" then
		self:UnregisterEvent("PLAYER_REGEN_ENABLED")
		if gf.ArmKeys then gf.ArmKeys() end
	elseif a1 == addonName and Readable(a2) and type(a2) == "string" and a2:find("Search", 1, true) then
		local src = gf.trying
		if src and not SAFE_SOURCES[src] then
			gf.sourceOff[src] = event
			return
		end
		gf.autoBlocked = event
		if gf.keys then gf.keys:Hide() end
		if gf.UpdateAutoLook then gf.UpdateAutoLook() end
	end
end)

local function BuildKeyWatcher(browse)
	local keys = CreateFrame("Frame", nil, browse)

	keys:SetAllPoints(browse)
	keys:SetScript("OnKeyDown", function() AutoSearch("keys") end)

	keys:SetScript("OnKeyUp", function() AutoSearch("keys") end)
	keys:SetScript("OnEvent", function() AutoSearch("clicks") end)

	keys:SetScript("OnShow", function(self)
		if gf.sourceOff.clicks then return end
		pcall(self.RegisterEvent, self, "GLOBAL_MOUSE_DOWN")
		pcall(self.RegisterEvent, self, "GLOBAL_MOUSE_UP")
	end)
	keys:SetScript("OnHide", function(self)
		pcall(self.UnregisterEvent, self, "GLOBAL_MOUSE_DOWN")
		pcall(self.UnregisterEvent, self, "GLOBAL_MOUSE_UP")
	end)
	if keys:IsVisible() then keys:GetScript("OnShow")(keys) end
	local world = _G.WorldFrame
	if world and world.HookScript then
		local function FromWorld()
			local b = _G.LFGBrowseFrame
			if b and b:IsVisible() then AutoSearch("world") end
		end
		pcall(world.HookScript, world, "OnMouseDown", FromWorld)
		pcall(world.HookScript, world, "OnMouseUp", FromWorld)
	end
	if gf.scrollBox and gf.scrollBox.HookScript then
		gf.scrollBox:HookScript("OnMouseWheel", function() AutoSearch("list") end)
	end
	gf.keys = keys
	gf.ArmKeys = function()
		if gf.keysArmed or gf.autoBlocked then return end
		if InCombatLockdown() then
			autoEvents:RegisterEvent("PLAYER_REGEN_ENABLED")
			return
		end
		local ok = pcall(keys.SetPropagateKeyboardInput, keys, true)
		if ok and keys.GetPropagateKeyboardInput then ok = keys:GetPropagateKeyboardInput() and true or false end
		if not ok then
			gf.autoBlocked = "key watcher refused"
			return
		end
		pcall(keys.EnableKeyboard, keys, true)
		gf.keysArmed = true
		if gf.UpdateAutoLook then gf.UpdateAutoLook() end
	end
	gf.ArmKeys()
end

local FILTER_LIFT = 7
local INDICATOR_Y = -74 + FILTER_LIFT / 2

local function AutoOn()
	return not gf.autoBlocked and gf.keysArmed and KUI.db and KUI.db.lfgAutoRefresh ~= false
end

function gf.HoldRedraw()
	if not AutoOn() then return false end
	local c = gf.container
	if not (c and c:IsVisible() and c:IsMouseOver()) then return false end
	if IsMouseButtonDown and (IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton")) then return true end
	return GetTime() - (gf.pointerMoved or 0) < CALM
end

local function BuildAutoLook(browse)

	local refresh = browse.RefreshButton
	if refresh and refresh.HookScript then
		refresh:HookScript("OnEnter", function()
			if not AutoOn() then return end
			GameTooltip:AddLine("K:UI is auto refreshing this list", 1, 0.82, 0)
			GameTooltip:AddLine("The game only lets the list search when you press a key or click, so it searches again on your next key press, click or scroll once 5 seconds have passed. Standing still with no input, it waits for you. You can still click to search now. Type /kui lfgauto off to refresh by hand only.", nil, nil, nil, true)
			GameTooltip:Show()
		end)
	end

	local status = CreateFrame("Frame", nil, browse)
	status:SetSize(200, 16)
	status:SetPoint("CENTER", browse, "TOP", 0, INDICATOR_Y)
	status:SetFrameLevel(browse:GetFrameLevel() + 20)
	local icon = status:CreateTexture(nil, "ARTWORK")
	icon:SetTexture("Interface\\Buttons\\UI-RefreshButton")
	icon:SetSize(12, 12)
	local text = status:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
	text:SetPoint("LEFT", icon, "RIGHT", 4, 0)
	status.icon, status.text = icon, text
	status:Hide()
	gf.status = status

	local spin, tick = 0, 0
	local px, py
	status:SetScript("OnUpdate", function(self, elapsed)

		local x, y = GetCursorPosition()
		if x ~= px or y ~= py then px, py, gf.pointerMoved = x, y, GetTime() end
		if gf.redrawHeld and not gf.HoldRedraw() then KUI:RebuildGroupFinderList() end
		if gf.autoPending then
			spin = (spin - elapsed * 6) % (2 * math.pi)
			icon:SetRotation(spin)
		end
		tick = tick + elapsed
		if tick >= 1 then
			tick = 0
			gf.UpdateIndicator()
		end
	end)
end

function gf.UpdateIndicator()
	local status = gf.status
	if not status then return end
	local text
	if gf.autoPending then
		text = "Searching..."
	elseif gf.lastUpdated then
		local ago = math.max(0, math.floor(GetTime() - gf.lastUpdated))
		text = ago < 2 and "Updated just now" or string.format("Updated %ds ago", ago)
	else
		text = "Auto refresh on"
	end
	if not gf.autoPending then status.icon:SetRotation(0) end
	status.text:SetText(text)

	local width = 16 + (status.text:GetStringWidth() or 0)
	status.icon:ClearAllPoints()
	status.icon:SetPoint("LEFT", status, "CENTER", -width / 2, 0)
end

function gf.UpdateAutoLook()
	local browse = _G.LFGBrowseFrame
	if not browse then return end
	local on = AutoOn() and true or false
	if not on and gf.redrawHeld then KUI:RebuildGroupFinderList() end
	local refresh = browse.RefreshButton
	if refresh then
		refresh:SetAlpha(on and 0.4 or 1)
		if refresh.Icon and refresh.Icon.SetDesaturated then refresh.Icon:SetDesaturated(on) end
	end
	local dropdown = browse.CategoryDropdown
	if gf.filterPoint == nil and dropdown and dropdown.GetPoint and dropdown:GetNumPoints() == 1 then
		gf.filterPoint = { dropdown:GetPoint(1) }
	end
	local fp = gf.filterPoint
	if fp and gf.filterLifted ~= on and not InCombatLockdown() then
		dropdown:ClearAllPoints()
		dropdown:SetPoint(fp[1], fp[2], fp[3], fp[4], fp[5] + (on and FILTER_LIFT or 0))
		gf.filterLifted = on
	end
	if gf.status then
		gf.status:SetShown(on)
		if on then gf.UpdateIndicator() end
	end
end

local function BuildGroupFinderList()
	if gf.built then return end
	local browse = _G.LFGBrowseFrame
	local blizzBox = browse and browse.ScrollBox
	if not (blizzBox and CreateScrollBoxListTreeListView and CreateTreeDataProvider and ScrollUtil
		and ScrollUtil.InitScrollBoxListWithScrollBar and LFGBrowseGroupDataDisplay_Update and type(browse.UpdateResults) == "function") then
		Why("not built: a game function or the list is missing")
		print("|cffff6060Kain-UI Forever:|r couldn't reach the Group Finder list -- it keeps Blizzard's own look.")
		return
	end

	local left = blizzBox.AnchorOffsetLeft or 7
	local top = blizzBox.AnchorOffsetTop or -112
	local right = blizzBox.AnchorOffsetRight or -6
	local bottom = blizzBox.AnchorOffsetBottom or 40
	local barWidth = blizzBox.ScrollBarWidth or 16

	local container = CreateFrame("Frame", nil, browse)
	container:SetPoint("TOPLEFT", browse, "TOPLEFT", left, top)
	container:SetPoint("BOTTOMRIGHT", browse, "BOTTOMRIGHT", right, bottom)
	container:SetFrameLevel(blizzBox:GetFrameLevel() + 10)
	container:EnableMouse(true)
	container:Hide()
	gf.container = container

	local scrollBox = CreateFrame("Frame", nil, container, "WowScrollBoxList")
	local scrollBar = CreateFrame("EventFrame", nil, container, "MinimalScrollBar")
	scrollBar:SetPoint("TOPLEFT", scrollBox, "TOPRIGHT", 2, -4)
	scrollBar:SetPoint("BOTTOMLEFT", scrollBox, "BOTTOMRIGHT", 0, 2)
	gf.scrollBox, gf.scrollBar = scrollBox, scrollBar

	local view = CreateScrollBoxListTreeListView(0, 0, 0, 0, 0, 0)
	view:SetElementFactory(function(factory, node)
		local data = node:GetData()
		if data.header then
			factory("LFGBrowseSearchEntryGroupingTemplate", InitHeaderRow)
		elseif data.nested then
			factory("LFGBrowseNestedSearchEntryTemplate", InitResultRow)
		else
			factory("LFGBrowseSearchEntryTemplate", InitResultRow)
		end
	end)
	ScrollUtil.InitScrollBoxListWithScrollBar(scrollBox, scrollBar, view)

	local withBar = {
		CreateAnchor("TOPLEFT", container, "TOPLEFT", 0, 0),
		CreateAnchor("BOTTOMRIGHT", container, "BOTTOMRIGHT", -barWidth, 0),
	}
	local withoutBar = { withBar[1], CreateAnchor("BOTTOMRIGHT", container, "BOTTOMRIGHT", 0, 0) }
	if ScrollUtil.AddManagedScrollBarVisibilityBehavior then
		ScrollUtil.AddManagedScrollBarVisibilityBehavior(scrollBox, scrollBar, withBar, withoutBar)
	else
		scrollBox:SetPoint("TOPLEFT", container, "TOPLEFT")
		scrollBox:SetPoint("BOTTOMRIGHT", container, "BOTTOMRIGHT", -barWidth, 0)
	end

	local function OwnButton(blizzButton, label, onClick)
		local b = CreateFrame("Button", nil, browse, "UIPanelButtonTemplate")
		if blizzButton then
			b:SetAllPoints(blizzButton)
			b:SetFrameLevel(blizzButton:GetFrameLevel() + 10)
		end
		b:SetText(label)
		b:SetScript("OnClick", onClick)
		b:Hide()
		return b
	end
	gf.message = OwnButton(browse.SendMessageButton, SEND_MESSAGE or "Send Message", function()
		local info = gf.selected and C_LFGList.GetSearchResultInfo(gf.selected)
		local name = info and Readable(info) and info.leaderName
		if name and Readable(name) and ChatFrameUtil and ChatFrameUtil.SendTell then
			ChatFrameUtil.SendTell(name)
		end
	end)
	gf.invite = OwnButton(browse.GroupInviteButton, GROUP_INVITE or "Invite", function()
		if gf.inviteFunc then gf.inviteFunc() end
	end)

	BuildKeyWatcher(browse)
	BuildAutoLook(browse)
	gf.UpdateAutoLook()

	gf.built = true
	hooksecurefunc(browse, "UpdateResults", function() KUI:RebuildGroupFinderList() end)
	if browse:IsShown() then KUI:RebuildGroupFinderList() end
end

function KUI:LFGDebugReport()
	local browse = _G.LFGBrowseFrame
	print("|cff33ff99Kain-UI Forever|r Group Finder list:")
	print("  Group Finder loaded: " .. tostring(browse ~= nil) .. ", K-UI copy built: " .. tostring(gf.built))
	print("  K-UI copy on screen: " .. tostring(gf.active) .. ", list updates seen: " .. tostring(gf.updates or 0))
	if browse and browse.ScrollBox then print("  Blizzard list opacity: " .. tostring(browse.ScrollBox:GetAlpha())) end
	print("  last reason it stepped aside: " .. tostring(gf.why or "none"))
	local rows = 0
	ForEachRow(function() rows = rows + 1 end)
	print("  K-UI rows drawn: " .. rows .. ", in combat: " .. tostring(InCombatLockdown()))
	print("  auto refresh: " .. ((KUI.db and KUI.db.lfgAutoRefresh == false) and "off" or "on")
		.. ", key watcher ready: " .. tostring(gf.keysArmed or false)
		.. ", inputs seen: " .. tostring(gf.keysSeen or 0)
		.. " (keys " .. (gf.inputs.keys or 0) .. ", world " .. (gf.inputs.world or 0)
		.. ", list " .. (gf.inputs.list or 0) .. ", clicks " .. (gf.inputs.clicks or 0)
		.. (gf.sourceOff.clicks and ", clicks refused" or "") .. ")"
		.. ", last search from: " .. tostring(gf.lastSource or "none")
		.. ", searches sent: " .. tostring(gf.autoSearches or 0)
		.. ", last skip: " .. tostring(gf.autoSkip or "none")
		.. ", stopped: " .. tostring(gf.autoBlocked or "no")
		.. ", last search failed: " .. tostring(gf.lastFailed or false)
		.. (gf.failReason and (" (" .. tostring(gf.failReason) .. ")") or ""))
end

function KUI:SetLFGAutoRefresh(enabled)
	if not KUI.db then return end
	KUI.db.lfgAutoRefresh = enabled and true or false
	if gf.UpdateAutoLook then gf.UpdateAutoLook() end
end

function KUI:SetLFGZoneShown(enabled)
	if not KUI.db then return end
	KUI.db.lfgShowZone = enabled and true or false
	ForEachRow(function(row)
		if type(row.resultID) == "number" and row.ActivityName then UpdateZone(row) end
	end)
end

local function LFGScanValue(v)
	if not Readable(v) then return "|cffff9900<secret>|r" end
	if type(v) ~= "table" then return tostring(v) end
	local parts, n = {}, 0
	for k, x in pairs(v) do
		n = n + 1
		if n > 8 then parts[#parts + 1] = "..."; break end
		parts[#parts + 1] = tostring(k) .. "=" .. (Readable(x) and type(x) ~= "table" and tostring(x) or (type(x) == "table" and "{...}" or "<secret>"))
	end
	return "{ " .. table.concat(parts, ", ") .. " }"
end

local function LFGScanDump(label, value)
	if type(value) ~= "table" then
		print("  " .. label .. ": " .. tostring(value))
		return
	end
	print("  |cffffff00" .. label .. "|r")
	local keys = {}
	for k in pairs(value) do keys[#keys + 1] = k end
	table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
	for _, k in ipairs(keys) do
		local v = value[k]
		print(string.format("    %s = %s  (%s)", tostring(k), LFGScanValue(v), Readable(v) and type(v) or "secret"))
	end
end

function KUI:LFGFieldScanReport()
	print("|cff33ff99Kain-UI Forever|r Group Finder field scan:")

	local globals = {
		{ "GetCurrentRegion", GetCurrentRegion },
		{ "GetCurrentRegionName", GetCurrentRegionName },
		{ "RegionalUniqueNamesEnabled", RegionalUniqueNamesEnabled },
		{ "GetRealmName", GetRealmName },
		{ "GetNormalizedRealmName", GetNormalizedRealmName },
	}
	for _, entry in ipairs(globals) do
		local ok, result = false, nil
		if type(entry[2]) == "function" then ok, result = pcall(entry[2]) end
		print("  " .. entry[1] .. "(): " .. (ok and tostring(result) or "not available"))
	end
	if type(GetNetStats) == "function" then
		local _, _, home, world = GetNetStats()
		print("  your own latency (GetNetStats): home " .. tostring(home) .. " ms, world " .. tostring(world) .. " ms")
	end

	if not (C_LFGList and C_LFGList.GetSearchResultInfo) then
		print("  C_LFGList.GetSearchResultInfo isn't available on this client.")
		return
	end

	local ids = {}
	ForEachRow(function(row)
		if #ids < 2 and type(row.resultID) == "number" then ids[#ids + 1] = row.resultID end
	end)
	if #ids == 0 and C_LFGList.GetSearchResults then
		local _, results = C_LFGList.GetSearchResults()
		for i = 1, math.min(2, results and #results or 0) do ids[#ids + 1] = results[i] end
	end
	if #ids == 0 then
		print("  no results to scan -- open the Group Finder list and run a search first.")
		return
	end

	for _, id in ipairs(ids) do
		print("|cff33ff99--- result " .. id .. " ---|r")
		local ok, err = pcall(function()
			LFGScanDump("GetSearchResultInfo", C_LFGList.GetSearchResultInfo(id))
			if C_LFGList.GetSearchResultLeaderInfo then
				LFGScanDump("GetSearchResultLeaderInfo", C_LFGList.GetSearchResultLeaderInfo(id))
			end
			if C_LFGList.GetSearchResultPlayerInfo then
				LFGScanDump("GetSearchResultPlayerInfo(id, 1)", C_LFGList.GetSearchResultPlayerInfo(id, 1))
			end
		end)
		if not ok then print("  scan failed: " .. tostring(err)) end
	end
end

if EventUtil and EventUtil.ContinueOnAddOnLoaded then
	EventUtil.ContinueOnAddOnLoaded(LFG_ADDON, BuildGroupFinderList)
end
end

local function FindOwnText(frame)
	if frame.GetText then
		local ok, text = pcall(frame.GetText, frame)
		if ok and text and text ~= "" then return text end
	end
	if frame.GetRegions then
		for _, region in ipairs({ frame:GetRegions() }) do
			if region.GetText then
				local ok, text = pcall(region.GetText, region)
				if ok and text and text ~= "" then return text end
			end
		end
	end
	return nil
end

function KUI:DumpFrameChildren(frameName)
	if not frameName or frameName == "" then
		print("|cffff6060Kain-UI Forever:|r usage: /kainui dumpframe <FrameName> (e.g. /kainui dumpframe MinimapCluster, or a dotted path through named parentKeys like /kainui dumpframe EditModeManagerFrame.AccountSettings.SettingsContainer)")
		return
	end

	local segments = {}
	for segment in frameName:gmatch("[^%.]+") do
		table.insert(segments, segment)
	end

	local frame = _G[segments[1]]
	if not frame then
		print("|cffff6060Kain-UI Forever:|r no global frame named '" .. segments[1] .. "' found.")
		return
	end
	local walkedPath = segments[1]
	for i = 2, #segments do
		if type(frame) ~= "table" and type(frame) ~= "userdata" then
			print("|cffff6060Kain-UI Forever:|r '" .. walkedPath .. "' isn't a table/frame -- can't continue to '" .. segments[i] .. "'.")
			return
		end
		local nextFrame = frame[segments[i]]
		if nextFrame == nil then
			print("|cffff6060Kain-UI Forever:|r '" .. walkedPath .. "' has no field '" .. segments[i] .. "'.")
			return
		end
		frame = nextFrame
		walkedPath = walkedPath .. "." .. segments[i]
	end

	if not frame.GetChildren then
		print("|cffff6060Kain-UI Forever:|r '" .. frameName .. "' exists but doesn't look like a frame (no GetChildren method).")
		return
	end

	local function Forbidden(obj)
		return type(obj) ~= "table" or (obj.IsForbidden and obj:IsForbidden())
	end
	if Forbidden(frame) then
		print("|cffff6060Kain-UI Forever:|r '" .. frameName .. "' is one of the game's protected frames -- addons can't look inside it.")
		return
	end

	local keyByChild = {}
	pcall(function()
		for k, v in pairs(frame) do
			if type(v) == "table" or type(v) == "userdata" then
				keyByChild[v] = k
			end
		end
	end)

	print("|cff33ff99Kain-UI Forever|r children of " .. frameName .. ":")
	local children = { frame:GetChildren() }
	if #children == 0 then
		print("  (no child frames)")
	end
	for i, child in ipairs(children) do
		if Forbidden(child) then
			print(string.format("  [%d] <protected frame -- addons can't read it>", i))
		else
			local name = child.GetName and child:GetName()
			local objType = (child.GetObjectType and child:GetObjectType()) or "?"
			local shown = child.IsShown and child:IsShown()
			local key = keyByChild[child]
			local label = name or "<unnamed>"
			local keyNote = key and (" (childKey: " .. tostring(key) .. ")") or ""
			local hiddenNote = (shown == false) and " -- hidden" or ""
			local ownText = FindOwnText(child)
			local textNote = ownText and (" text: \"" .. ownText .. "\"") or ""
			print(string.format("  [%d] %s%s (%s)%s%s", i, label, keyNote, objType, hiddenNote, textNote))
		end
	end

	if frame.GetRegions then
		local regions = { frame:GetRegions() }
		if #regions > 0 then
			print("|cff33ff99Kain-UI Forever|r regions (text/textures, not frames) of " .. frameName .. ":")
			for i, region in ipairs(regions) do
				if Forbidden(region) then
					print(string.format("  [%d] <protected -- addons can't read it>", i))
				else
					local name = region.GetName and region:GetName()
					local objType = (region.GetObjectType and region:GetObjectType()) or "?"
					local key = keyByChild[region]
					local keyNote = key and (" (childKey: " .. tostring(key) .. ")") or ""
					print(string.format("  [%d] %s%s (%s)", i, name or "<unnamed>", keyNote, objType))
				end
			end
		end
	end
end

SLASH_KAINUIRELOAD1 = "/rl"
SlashCmdList["KAINUIRELOAD"] = function()
	if type(ReloadUI) == "function" then
		ReloadUI()
	elseif C_UI and C_UI.Reload then
		C_UI.Reload()
	end
end

local LEVEL_SHOT_DELAY = 1.0
local LEVEL_SHOT_COOLDOWN = 5
local lastLevelShot = 0
local levelShotStats = { taken = 0, failed = 0 }

local function TakeLevelUpScreenshot()
	if type(Screenshot) ~= "function" then
		levelShotStats.failed = levelShotStats.failed + 1
		return
	end
	local ok = pcall(Screenshot)
	if ok then
		levelShotStats.taken = levelShotStats.taken + 1
	else
		levelShotStats.failed = levelShotStats.failed + 1
	end
end

local levelShotFrame = CreateFrame("Frame")
KUI:SafeRegisterEvent(levelShotFrame, "PLAYER_LEVEL_UP")
levelShotFrame:SetScript("OnEvent", function()
	if not (KUI.db and KUI.db.levelUpScreenshot) then return end
	local now = GetTime()
	if now - lastLevelShot < LEVEL_SHOT_COOLDOWN then return end
	lastLevelShot = now
	C_Timer.After(LEVEL_SHOT_DELAY, TakeLevelUpScreenshot)
end)

function KUI:SetLevelUpScreenshot(enabled)
	if KUI.db then KUI.db.levelUpScreenshot = enabled and true or false end
end

function KUI:LevelShotScanReport()
	print(string.format("|cff33ff99Kain-UI Forever|r screenshot on level up: %s | this session: %d taken, %d failed",
		(KUI.db and KUI.db.levelUpScreenshot) and "ON" or "off", levelShotStats.taken, levelShotStats.failed))
end

local SPARKLE_SETTINGS = {
	outlineModeShowLootEffectWhenDisabled = "1",
	graphicsOutlineMode = "0",
	OutlineEngineMode = "0",
	raidGraphicsOutlineMode = "0",
	RAIDOutlineEngineMode = "0",
}

local SPARKLE_WATCH = { graphicsquality = true, raidgraphicsquality = true }
for name in pairs(SPARKLE_SETTINGS) do SPARKLE_WATCH[name:lower()] = true end

local sparkleWriting = false
local sparkleQueued = false
local sparkleAfterCombat = false
local sparkleStats = { applied = 0, changed = 0, deferred = 0 }

local function ReadSetting(name)
	local get = C_CVar and C_CVar.GetCVar or GetCVar
	local ok, value = pcall(get, name)
	if not ok or (issecretvalue and issecretvalue(value)) then return nil end
	return value
end

local function ApplySparkles()
	if InCombatLockdown and InCombatLockdown() then
		sparkleAfterCombat = true
		sparkleStats.deferred = sparkleStats.deferred + 1
		return
	end
	local set = C_CVar and C_CVar.SetCVar or SetCVar
	sparkleWriting = true
	for name, want in pairs(SPARKLE_SETTINGS) do
		local current = ReadSetting(name)

		if current ~= nil and current ~= want and pcall(set, name, want) then
			sparkleStats.changed = sparkleStats.changed + 1
		end
	end
	sparkleWriting = false
	sparkleStats.applied = sparkleStats.applied + 1
end

local function QueueSparkles(delay)
	if sparkleQueued then return end
	sparkleQueued = true
	C_Timer.After(delay, function()
		sparkleQueued = false
		ApplySparkles()
	end)
end

local sparkleFrame = CreateFrame("Frame")
KUI:SafeRegisterEvent(sparkleFrame, "PLAYER_LOGIN")
KUI:SafeRegisterEvent(sparkleFrame, "PLAYER_REGEN_ENABLED")
KUI:SafeRegisterEvent(sparkleFrame, "CVAR_UPDATE")
sparkleFrame:SetScript("OnEvent", function(_, event, name)
	if event == "PLAYER_LOGIN" then
		ApplySparkles()
		C_Timer.After(5, ApplySparkles)
	elseif event == "PLAYER_REGEN_ENABLED" then
		if sparkleAfterCombat then
			sparkleAfterCombat = false
			ApplySparkles()
		end
	elseif event == "CVAR_UPDATE" and not sparkleWriting then
		if type(name) ~= "string" or (issecretvalue and issecretvalue(name)) then return end
		if SPARKLE_WATCH[name:lower()] then QueueSparkles(1) end
	end
end)

function KUI:SparkleScanReport()
	print(string.format("|cff33ff99Kain-UI Forever|r quest item sparkles: applied %d time(s), %d setting change(s), %d wait(s) for combat to end",
		sparkleStats.applied, sparkleStats.changed, sparkleStats.deferred))
	local names = {}
	for name in pairs(SPARKLE_SETTINGS) do names[#names + 1] = name end
	table.sort(names)
	for _, name in ipairs(names) do
		local current = ReadSetting(name)
		print(string.format("  %s = %s (want %s)%s", name, tostring(current), SPARKLE_SETTINGS[name],
			current == nil and "  -- not on this client" or (current == SPARKLE_SETTINGS[name] and "" or "  -- DIFFERENT")))
	end
end

SLASH_KAINUICOINFLIP1 = "/flip"
SLASH_KAINUICOINFLIP2 = "/coinflip"
SLASH_KAINUICOINFLIP3 = "/coin"
SlashCmdList["KAINUICOINFLIP"] = function()
	local d = random(101)
	local t = GetUnitName("target", true)

	if issecretvalue and issecretvalue(t) then t = nil end
	local r = d == 101 and "The coin landed upright? That's odd.." or d <= 50 and "Heads!" or "Tails!"
	SendChatMessage(format("flips a coin%s. He reveals.. %s", t and " for " .. t or "", r), "EMOTE")
end

KUI.USER_COMMANDS = {
	[""] = true, help = true, snapshot = true, factoryreset = true,
	resetdrag = true, resetlootroll = true, zonebarreset = true, xpreset = true,
	installmacros = true, weaponswap = true, linksoff = true, clearerrors = true, report = true, bugtest = true,
	enabledev = true, disabledev = true, gcdw = true,
	lfgauto = true,
	unlock = true, lock = true, reset = true,
}

function KUI:IsDevMode()
	local db = _G.KainUIForeverAccountDB
	return type(db) == "table" and db.devMode == true
end

function KUI:SetDevMode(on)
	if type(_G.KainUIForeverAccountDB) ~= "table" then _G.KainUIForeverAccountDB = {} end
	_G.KainUIForeverAccountDB.devMode = on and true or nil
	print("|cff33ff99Kain-UI Forever|r developer commands are now " .. (on and "|cff00ff00ON|r. |cffffff00/kui disabledev|r (or /kui enabledev again) turns them off." or "|cffff6060OFF|r."))
end

SLASH_KAINUIFOREVER1 = "/kainui"
SLASH_KAINUIFOREVER2 = "/kui"
SlashCmdList["KAINUIFOREVER"] = function(msg)
	msg = msg or ""

	local command, rest = msg:match("^%s*(%S*)%s*(.-)%s*$")
	command = (command or ""):lower()

	if command == "enabledev" then
		KUI:SetDevMode(not KUI:IsDevMode())
		return
	elseif command == "disabledev" then
		KUI:SetDevMode(false)
		return
	elseif command == "help" then
		if KUI.ToggleHelp then KUI:ToggleHelp() end
		return
	end
	if not KUI.USER_COMMANDS[command] and not KUI:IsDevMode() then
		print("|cff33ff99Kain-UI Forever|r unknown command. Type |cffffff00/kui help|r for the list of commands.")
		return
	end

	if (command == "unlock" or command == "lock" or command == "reset") and SlashCmdList["KAINUIKUF"] then
		SlashCmdList["KAINUIKUF"](command)
		return
	end

	if command == "bagscan" and KUI.BagScanReport then
		KUI:BagScanReport()
	elseif command == "bagdebug" and KUI.BagDebugReport then
		KUI:BagDebugReport()
	elseif command == "bagwatch" and KUI.BagWatch then
		KUI:BagWatch(rest)
	elseif command == "microscan" and KUI.MicroMenuScanReport then
		KUI:MicroMenuScanReport()
	elseif command == "bagdividerscan" and KUI.BagDividerScanReport then
		KUI:BagDividerScanReport()
	elseif command == "xpscan" and KUI.XPBarScanReport then
		KUI:XPBarScanReport()
	elseif command == "frameartscan" and KUI.FrameArtScanReport then
		KUI:FrameArtScanReport()
	elseif command == "kainedscan" and KUI.KainedScanReport then
		KUI:KainedScanReport()
	elseif command == "portraitdump" and KUI.PlayerFrameDump then
		KUI:PlayerFrameDump(rest)
	elseif command == "socialscan" and KUI.SocialButtonScanReport then
		KUI:SocialButtonScanReport()
	elseif command == "allynotescan" and KUI.AllyNoteScanReport then
		KUI:AllyNoteScanReport()
	elseif command == "locscan" and KUI.LossOfControlScanReport then
		KUI:LossOfControlScanReport()
	elseif command == "levelshotscan" and KUI.LevelShotScanReport then
		KUI:LevelShotScanReport()
	elseif command == "wowheadscan" and KUI.WowheadScanReport then
		KUI:WowheadScanReport()
	elseif command == "report" and KUI.OpenBugReport then
		KUI:OpenBugReport()
	elseif command == "bugtest" and KUI.BugReportTest then
		KUI:BugReportTest()
	elseif command == "clearerrors" and KUI.ClearErrorLog then
		KUI:ClearErrorLog()
	elseif command == "errorscan" and KUI.ErrorLogScanReport then
		KUI:ErrorLogScanReport()
	elseif command == "sparklescan" and KUI.SparkleScanReport then
		KUI:SparkleScanReport()
	elseif command == "xpreset" and KUI.ResetXPSession then
		KUI:ResetXPSession()
	elseif command == "dragscan" and KUI.DragScanReport then
		KUI:DragScanReport()
	elseif command == "resetdrag" and KUI.ResetDragPositions then
		KUI:ResetDragPositions()
	elseif command == "vendorscan" and KUI.VendorScanReport then
		KUI:VendorScanReport()
	elseif command == "iconpickerscan" and KUI.MacroIconPickerScanReport then
		KUI:MacroIconPickerScanReport()
	elseif command == "installmacros" and KUI.InstallStarterMacros then
		KUI:InstallStarterMacros()
		if KUI.StarterMacroScanReport then KUI:StarterMacroScanReport() end
	elseif command == "weaponswap" and KUI.WeaponSwapRebuild then
		KUI:WeaponSwapRebuild()
	elseif command == "macroscan" and KUI.StarterMacroScanReport then
		KUI:StarterMacroScanReport()
	elseif command == "fastlootscan" and KUI.FastLootScanReport then
		KUI:FastLootScanReport()
	elseif command == "contrastscan" and KUI.ContrastScanReport then
		KUI:ContrastScanReport()
	elseif command == "minimapposscan" and KUI.MinimapPositionScanReport then
		KUI:MinimapPositionScanReport()
	elseif command == "chatshorthandscan" and KUI.ChatShorthandScanReport then
		KUI:ChatShorthandScanReport()
	elseif command == "chatnumscan" and KUI.ChatChannelNumberScanReport then
		KUI:ChatChannelNumberScanReport()
	elseif command == "chathistoryscan" and KUI.ChatHistoryRecallScanReport then
		KUI:ChatHistoryRecallScanReport()
	elseif command == "chatlinkscan" and KUI.ChatLinkifyScanReport then
		KUI:ChatLinkifyScanReport()
	elseif command == "linksoff" then

		if KUI.db then
			KUI.db.chatEnhanced = false
			print("|cff33ff99Kain-UI Forever|r Enhance Chat turned OFF.")
		else
			print("|cffff6060Kain-UI Forever:|r settings aren't loaded yet -- wait a moment and try again, or /reload.")
		end
	elseif command == "minimapstratascan" and KUI.MinimapStrataScanReport then
		KUI:MinimapStrataScanReport()
	elseif command == "minimapwatch" and KUI.MinimapClusterWatch then
		KUI:MinimapClusterWatch(rest)
	elseif command == "resetlootroll" and KUI.ResetLootRollPosition then
		KUI:ResetLootRollPosition()
	elseif command == "tooltipscan" and KUI.TooltipScanReport then
		KUI:TooltipScanReport()
	elseif command == "borderscan" and KUI.BorderScanReport then
		KUI:BorderScanReport()
	elseif command == "actionbarscan" then
		if KUI.ActionBarScanReport then
			KUI:ActionBarScanReport()
		else
			print("|cffff6060Kain-UI Forever:|r ActionBarScanReport not found -- ActionBars.lua may have failed to load. Check /kainui for any earlier errors.")
		end
	elseif command == "rxpscan" and KUI.RXPTweaksScanReport then
		KUI:RXPTweaksScanReport()
	elseif command == "rxpfollowscan" and KUI.RXPFollowScanReport then
		KUI:RXPFollowScanReport()
	elseif command == "castbyscan" and KUI.CastByScanReport then
		KUI:CastByScanReport()
	elseif command == "castbywatch" and KUI.CastByWatch then
		KUI:CastByWatch(rest)
	elseif command == "dielscan" and KUI.DielScanReport then
		KUI:DielScanReport()
	elseif command == "bagfixscan" and KUI.BackpackFixScanReport then
		KUI:BackpackFixScanReport()
	elseif command == "snapshot" and KUI.ShowSnapshot then
		KUI:ShowSnapshot(rest)
	elseif command == "masktest" and KUI.MaskTest then
		KUI:MaskTest()
	elseif command == "zonebarscan" and KUI.ZoneBarScanReport then
		KUI:ZoneBarScanReport()
	elseif command == "binscan" and KUI.MinimapButtonBinScanReport then
		KUI:MinimapButtonBinScanReport()
	elseif command == "squarescan" and KUI.SquareMinimapScanReport then
		KUI:SquareMinimapScanReport()
	elseif command == "lfgauto" and KUI.SetLFGAutoRefresh then
		local arg = (rest or ""):lower():match("^%s*(%S*)")
		if arg == "on" or arg == "off" then KUI:SetLFGAutoRefresh(arg == "on") end
		local on = not (KUI.db and KUI.db.lfgAutoRefresh == false)
		print("|cff33ff99Kain-UI Forever:|r Group Finder refreshes by itself: " .. (on and "on" or "off") .. " (/kui lfgauto on|off)")
	elseif command == "lfgdebug" and KUI.LFGDebugReport then
		KUI:LFGDebugReport()
	elseif command == "lfgfieldscan" and KUI.LFGFieldScanReport then
		KUI:LFGFieldScanReport()
	elseif command == "diffscan" and KUI.GuildDifficultyScanReport then
		KUI:GuildDifficultyScanReport()
	elseif command == "zonebarreset" and KUI.ResetZoneBarPosition then
		KUI:ResetZoneBarPosition()
	elseif command == "gcdw" and KUI.GCDWatchCommand then

		KUI:GCDWatchCommand(rest)
	elseif command == "nameplatecapture" and KUI.NameplateCaptureReport then
		KUI:NameplateCaptureReport()
	elseif command == "stresstest" and KUI.StressTest then
		KUI:StressTest(rest)
	elseif command == "dumpframe" then
		KUI:DumpFrameChildren(rest)
	elseif command == "factoryreset" then

		if rest:lower() ~= "confirm" then
			print("|cff33ff99Kain-UI Forever|r this erases every Kain-UI setting (window positions included) and reloads. Type |cffffff00/kainui factoryreset confirm|r to go ahead.")
		elseif InCombatLockdown() then
			print("|cffff6060Kain-UI Forever:|r can't reset during combat.")
		elseif KUI.db then
			wipe(KUI.db)
			if type(ReloadUI) == "function" then ReloadUI() elseif C_UI and C_UI.Reload then C_UI.Reload() end
		end
	elseif command == "" and KUI.ToggleOptions then
		KUI:ToggleOptions()
	else
		print("|cffff6060Kain-UI Forever:|r unrecognized command. Type /kui help for the player commands; developer commands are the scans and watches listed in the comments doc.")
	end
end
