local addonName, KUI = ...
addonName = addonName or "Kain-UI-Forever"

function KUI.CutText(s, maxBytes)
	if type(s) ~= "string" or #s <= maxBytes then return s end
	local cut = maxBytes
	while cut > 0 do
		local b = s:byte(cut + 1)
		if not b or b < 128 or b >= 192 then break end
		cut = cut - 1
	end
	return s:sub(1, cut)
end

local function ExtendedCapital(cp)
	if cp >= 0x100 and cp <= 0x137 then return cp % 2 == 0 and cp ~= 0x130 end
	if cp >= 0x139 and cp <= 0x148 then return cp % 2 == 1 end
	if cp >= 0x14A and cp <= 0x177 then return cp % 2 == 0 end
	if cp >= 0x179 and cp <= 0x17E then return cp % 2 == 1 end
	return false
end

function KUI.LowerText(s)
	if type(s) ~= "string" then return s end

	local times = s:find("\195\151", 1, true)
	if times then s = s:gsub("\195\151", "\1") end
	s = s:lower()
	if times then s = s:gsub("\1", "\195\151") end
	if not s:find("[\195-\197]") then return s end
	s = s:gsub("\195([\128-\158])", function(c)
		if c == "\151" then return "\195\151" end
		return "\195" .. string.char(c:byte() + 32)
	end)
	s = s:gsub("([\196\197])([\128-\191])", function(a, b)
		local cp = (a:byte() - 192) * 64 + (b:byte() - 128)
		if cp == 0x178 then return "\195\191" end
		if not ExtendedCapital(cp) then return nil end
		cp = cp + 1
		return string.char(192 + math.floor(cp / 64), 128 + cp % 64)
	end)
	return s
end

KUI.ErrorLogSessionStart = time and time() or 0

local MAX_ENTRIES = 15
local MAX_AGE_DAYS = 14
local MAX_MESSAGE = 400
local MAX_STACK_LINES = 6
local MAX_TRACE_LINES = 10
local MAX_LOCAL_LINES = 30
local MAX_LOCALS_NESTED = 8
local MAX_LOCAL_LINE = 160
local MAX_LOCAL_TEXT = 80

local pending = {}
local loaded = false
local busy = false
local lastMsg, lastAt
local stats = { caught = 0, ignored = 0, blocked = 0, quiet = 0 }

local function Plain(v) return v ~= nil and not (issecretvalue and issecretvalue(v)) end

local FOLDER_PATTERN = addonName:gsub("%-", "%%-")

local function Store()
	if not loaded then return pending end
	if type(_G.KainUIForeverAccountDB) ~= "table" then _G.KainUIForeverAccountDB = {} end
	local db = _G.KainUIForeverAccountDB
	if type(db.errorLog) ~= "table" then db.errorLog = {} end
	return db.errorLog
end

local function Version()
	local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
	local ok, v = pcall(get, addonName, "Version")
	return (ok and Plain(v) and v) or "?"
end

local function Who()

	local ok, name = false, nil
	if GetUnitName then ok, name = pcall(GetUnitName, "player", true) end
	if not (ok and Plain(name) and name ~= "") then ok, name = pcall(UnitName, "player") end
	local okR, realm = pcall(GetRealmName)
	name = (ok and Plain(name) and name) or "?"
	realm = (okR and Plain(realm) and realm) or "?"
	return name .. "-" .. realm
end

local function Where()
	local parts = {}
	local okZ, zone = pcall(GetRealZoneText)
	parts[#parts + 1] = (okZ and Plain(zone) and zone ~= "" and zone) or "unknown zone"
	local okI, inInstance, kind = pcall(IsInInstance)
	if okI and Plain(inInstance) and inInstance then
		parts[#parts + 1] = "in a " .. ((Plain(kind) and kind) or "instance")
	end
	local okC, combat = pcall(InCombatLockdown)
	if okC and Plain(combat) and combat then parts[#parts + 1] = "in combat" end
	return table.concat(parts, ", ")
end

local function ShortPath(text)
	text = text:gsub("^.-" .. FOLDER_PATTERN .. "[/\\]", "")

	text = text:gsub('^([^%]:"]+%.lua)"?%]', "%1")
	return text
end

local function OurLines(stack)
	local lines = {}
	if type(stack) ~= "string" then return lines end
	for line in stack:gmatch("[^\n]+") do

		if line:find(FOLDER_PATTERN) and not line:find("ErrorLog%.lua") then

			line = ShortPath(line)
			lines[#lines + 1] = KUI.CutText(line, 200)
			if #lines >= MAX_STACK_LINES then break end
		end
	end
	return lines
end

local function CleanLine(line)
	line = line:gsub('%[string "=%[C%]"%]', "[C]")
	line = line:gsub('%[string "@([^"]*)"%]', "%1")
	line = line:gsub('%[string "[^"]*"%]', "[string]")

	line = line:gsub("%a?:?[^<>:'\"`%[]*[Ii]nterface[/\\][Aa]dd[Oo]ns[/\\]", "")
	line = line:gsub("\\", "/")

	line = line:gsub("%[([^%[%]]-%.lua)%]:", "%1:")
	return KUI.CutText(line, 200)
end

local function CleanLocalLine(line)

	local head, text = line:match('^(%s*[^="]+=")(.*)"$')
	if head and #text > MAX_LOCAL_TEXT then line = head .. KUI.CutText(text, MAX_LOCAL_TEXT) .. '..."' end
	line = CleanLine(line)
	return KUI.CutText(line, MAX_LOCAL_LINE)
end

local function CleanLocals(raw)
	if not Plain(raw) or type(raw) ~= "string" or raw == "" then return nil end

	raw = raw:gsub("|K.-|k", "<hidden>"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|[kKT]", "")
	local out, members, left = {}, 0, 0
	for line in raw:gmatch("[^\r\n]+") do
		if #out >= MAX_LOCAL_LINES then out[#out] = "..." break end
		if line:find("^%s*}%s*$") then
			if left > 0 then out[#out + 1] = " ... " .. left .. " more" end
			out[#out + 1] = "}"
			members, left = 0, 0
		elseif line:find("^%s") then
			members = members + 1
			if members <= MAX_LOCALS_NESTED then out[#out + 1] = CleanLocalLine(line) else left = left + 1 end
		else
			members, left = 0, 0
			out[#out + 1] = CleanLocalLine(line)
		end
	end
	if #out > MAX_LOCAL_LINES then
		for i = #out, MAX_LOCAL_LINES + 1, -1 do out[i] = nil end
		out[MAX_LOCAL_LINES] = "..."
	end
	return #out > 0 and out or nil
end
KUI.ErrorLogCleanLocals = CleanLocals

local function LocalsHere(atError)
	if not debuglocals then return nil end
	local level
	if atError and GetCallstackHeight and GetErrorCallstackHeight then
		local here, failed = GetCallstackHeight(), GetErrorCallstackHeight()
		if Plain(here) and Plain(failed) and type(here) == "number" and type(failed) == "number" and failed > 0 then
			level = here - (failed - 1)
		end
	end
	if not level and debugstack then
		local stack = debugstack(1, 25, 0)
		if Plain(stack) and type(stack) == "string" then
			local lines, lastOurs = {}, nil
			for line in stack:gmatch("[^\n]+") do
				lines[#lines + 1] = line
				if line:find("ErrorLog%.lua") then lastOurs = #lines end
			end
			for i = (lastOurs or 0) + 1, lastOurs and #lines or 0 do
				local l = lines[i]
				if not (l:find("^%[C%]") or l:find('^%[string "=%[C%]"%]') or l:find("BugGrabber")) then level = i break end
			end
		end
	end
	if not level or level < 1 then return nil end
	local raw = debuglocals(level)
	if not Plain(raw) or type(raw) ~= "string" then return nil end
	return raw
end

local TRACE_TAIL = 2
local function Trace(stack)
	local all = {}
	if type(stack) ~= "string" then return all end
	for line in stack:gmatch("[^\n]+") do all[#all + 1] = line end
	local first = 1
	for i = #all, 1, -1 do
		if all[i]:find("ErrorLog%.lua") then first = i + 1 break end
	end
	local lines = {}
	for i = first, #all do
		if not all[i]:find("BugGrabber") then lines[#lines + 1] = CleanLine(all[i]) end
	end
	local n = #lines
	if n <= MAX_TRACE_LINES then return lines end

	local headSize = MAX_TRACE_LINES - TRACE_TAIL - 1
	local ours
	for i = 1, n do
		if lines[i]:find(FOLDER_PATTERN) then
			if i > headSize and i <= n - TRACE_TAIL then ours = lines[i] end
			break
		end
	end
	if ours then headSize = headSize - 2 end
	local kept = {}
	for i = 1, headSize do kept[#kept + 1] = lines[i] end
	kept[#kept + 1] = "..."
	if ours then kept[#kept + 1] = ours; kept[#kept + 1] = "..." end
	for i = n - TRACE_TAIL + 1, n do kept[#kept + 1] = lines[i] end
	return kept
end

local function TaintedBy(msg)
	return type(msg) == "string" and msg:match("tainted by '([^']+)'") or nil
end

local function ShortMessage(msg)
	msg = ShortPath(msg)
	if #msg > MAX_MESSAGE then msg = KUI.CutText(msg, MAX_MESSAGE) .. "..." end
	return msg
end

local QUIET_ERRORS = {
	"ChatFrameEditBox%.lua:%d+: attempt to perform arithmetic on a secret number value",
}
local function IsQuiet(msg)
	if not (Plain(msg) and type(msg) == "string") then return false end
	if not msg:find("tainted by '" .. addonName .. "'", 1, true) then return false end
	for _, pattern in ipairs(QUIET_ERRORS) do
		if msg:find(pattern) then return true end
	end
	return false
end
KUI.IsQuietError = IsQuiet

local function IsQuietEntry(e)
	if type(e) ~= "table" or type(e.m) ~= "string" or e.b ~= addonName then return false end
	for _, pattern in ipairs(QUIET_ERRORS) do
		if e.m:find(pattern) then return true end
	end
	return false
end

local function Prune(log)
	local now = time and time() or 0
	for i = #log, 1, -1 do
		local e = log[i]
		if type(e) ~= "table" or (now - (e.l or 0)) > MAX_AGE_DAYS * 86400 or IsQuietEntry(e) then table.remove(log, i) end
	end
	while #log > MAX_ENTRIES do
		local oldest, oldestAt = 1, math.huge
		for i, e in ipairs(log) do
			if (e.l or 0) < oldestAt then oldest, oldestAt = i, e.l or 0 end
		end
		table.remove(log, oldest)
	end
end

local function Note(kind, msg, stackLines, times, trace, blame, locals, freshLocals)
	times = tonumber(times) or 1
	if type(trace) == "table" and #trace == 0 then trace = nil end
	if type(locals) == "table" and #locals == 0 then locals = nil end
	local log = Store()
	local now = time and time() or 0
	for _, e in ipairs(log) do
		if e.m == msg and e.k == kind then
			e.n = (e.n or 1) + times
			e.l = now
			e.v = Version()
			if trace and not (type(e.t) == "table" and #e.t > 0) then e.t = trace end
			if locals and (freshLocals or not (type(e.o) == "table" and #e.o > 0)) then e.o = locals end
			e.b = e.b or blame

			if KUI.OnErrorNoted then pcall(KUI.OnErrorNoted, KUI, e) end
			return
		end
	end
	local entry = { k = kind, m = msg, s = stackLines, n = times, f = now, l = now, v = Version(), w = Where(), c = Who(), t = trace, b = blame, o = locals }
	log[#log + 1] = entry
	if loaded then Prune(log) end
	if KUI.OnErrorNoted then pcall(KUI.OnErrorNoted, KUI, entry) end
end

local function Capture(msg, givenStack, rawLocals)
	if busy then return end
	busy = true
	pcall(function()
		if not Plain(msg) then stats.ignored = stats.ignored + 1 return end
		msg = tostring(msg)
		local okGT, now = pcall(GetTime)
		if msg == lastMsg and okGT and now == lastAt then return end
		lastMsg, lastAt = msg, okGT and now or nil
		local stack = ""
		if type(givenStack) == "string" and Plain(givenStack) then
			stack = givenStack
		elseif debugstack then
			local okS, s = pcall(debugstack, 1, 30, 10)
			if okS and Plain(s) and type(s) == "string" then stack = s end
		end
		local ours = OurLines(stack)
		if not msg:find(FOLDER_PATTERN) and #ours == 0 then
			stats.ignored = stats.ignored + 1
			return
		end
		stats.caught = stats.caught + 1
		Note("error", ShortMessage(msg), ours, 1, Trace(stack), TaintedBy(msg), CleanLocals(rawLocals))
	end)
	busy = false
end

local ourHandlers = {}
local function Wrap()
	if not (geterrorhandler and seterrorhandler) then return false end
	local okG, current = pcall(geterrorhandler)
	if not okG or ourHandlers[current] then return false end
	local previous = current
	local handler = function(msg, ...)

		if IsQuiet(msg) then stats.quiet = stats.quiet + 1 return end
		local rawLocals
		if not busy then
			local okL, l = pcall(LocalsHere, true)
			if okL then rawLocals = l end
		end
		Capture(msg, nil, rawLocals)
		if previous then return previous(msg, ...) end
	end
	ourHandlers[handler] = true
	pcall(seterrorhandler, handler)

	local okC, now = pcall(geterrorhandler)
	return okC and now == handler
end
local wrappedAtLoad = Wrap()

local bugRoute = "none"
local bugNoted = 0

local function FromBugObject(errorObject, times)
	if type(errorObject) ~= "table" then return end
	local msg = errorObject.message
	if not (Plain(msg) and type(msg) == "string") then return end
	if msg:find("^%[ADDON_ACTION_") then return end
	if IsQuiet(msg) then stats.quiet = stats.quiet + 1 return end
	local stack = (Plain(errorObject.stack) and type(errorObject.stack) == "string") and errorObject.stack or ""
	if not msg:find(FOLDER_PATTERN) and #OurLines(stack) == 0 then
		stats.ignored = stats.ignored + 1
		return
	end
	bugNoted = bugNoted + 1
	stats.caught = stats.caught + 1
	busy = true
	local locals = Plain(errorObject.locals) and CleanLocals(errorObject.locals) or nil
	pcall(Note, "error", ShortMessage(msg), OurLines(stack), times, Trace(stack), TaintedBy(msg), locals)
	busy = false
end

if EventRegistry and EventRegistry.RegisterCallback then
	local owner = {}
	local okReg = pcall(EventRegistry.RegisterCallback, EventRegistry, "BugGrabber.BugGrabbed", function(_, tableID)
		pcall(function()
			local bg = _G.BugGrabber
			if type(bg) ~= "table" or not Plain(tableID) then return end
			local okE, errorObject = pcall(bg.GetErrorByID, bg, tableID)
			if okE then FromBugObject(errorObject, 1) end
		end)
	end, owner)
	if okReg then bugRoute = "event" end
end

local POLL_SECONDS = 1
local pollCounts = setmetatable({}, { __mode = "k" })
local function PollBugGrabber()
	local bg = _G.BugGrabber
	if type(bg) ~= "table" then return end
	local okD, db = pcall(bg.GetDB, bg)
	local okS, session = pcall(bg.GetSessionId, bg)
	if not (okD and type(db) == "table" and okS) then return end

	for i = #db, 1, -1 do
		local e = db[i]
		if type(e) ~= "table" or e.session ~= session then break end
		local count = tonumber(e.counter) or 1
		local seen = pollCounts[e]
		if seen == nil then
			FromBugObject(e, count)
			pollCounts[e] = count
		elseif count > seen then
			FromBugObject(e, count - seen)
			pollCounts[e] = count
		end
	end
end

local function StartBugGrabberPoll()
	if bugRoute ~= "none" then return end
	if type(_G.BugGrabber) ~= "table" or not (C_Timer and C_Timer.NewTicker) then return end
	local okG, current = pcall(geterrorhandler)
	if okG and ourHandlers[current] then return end
	bugRoute = "poll"
	C_Timer.NewTicker(POLL_SECONDS, function() pcall(PollBugGrabber) end)
end

local GUILD_CONTROL_CALLS = { UpdateGuildLobby = true, UpdateDiscordServers = true,
	IsUserOAuthed = true, GetGuildLinkStatus = true }
local GUILD_CONTROL_GLOBALS = { "GuildControlUI_OnEvent", "GuildControlUI_OnShow", "GuildControlUI_Setup",
	"GuildControlUI_SetupSelected", "GuildControlUI_Discord_Update", "ResetDiscordSettings",
	"StaticPopup_Hide", "IsGuildLeader", "GuildControlUI", "C_Discord", "ipairs_reverse" }
local GUILD_CONTROL_FIELDS = { "selectedTab", "rankUpdate", "currFrame", "discordFrame", "numSkipUpdates" }
local guildControlLoad = {}

local function Taint(tbl, key)
	if not issecurevariable then return nil end
	local ok, secure, by
	if tbl then ok, secure, by = pcall(issecurevariable, tbl, key)
	else ok, secure, by = pcall(issecurevariable, key) end
	if not ok or secure then return nil end
	return Plain(by) and tostring(by) or "?"
end

local function NoteGuildControlLoad(name)
	if name ~= "Blizzard_GuildControlUI" and name ~= "Blizzard_Communities" then return end
	local by = Taint(nil, name == "Blizzard_Communities" and "CommunitiesFrame_OnLoad" or "GuildControlUI_Setup")

	local from
	if debugstack then
		local ok, s = pcall(debugstack, 1, 16, 0)
		if ok and Plain(s) and type(s) == "string" then
			local ours = OurLines(s)
			if #ours > 0 then from = table.concat(ours, " < ", 1, math.min(#ours, 2))
			else
				local lines = Trace(s)
				from = table.concat(lines, " < ", 1, math.min(#lines, 2))
			end
		end
	end
	guildControlLoad[#guildControlLoad + 1] = "load: " .. name .. (by and (" tainted by " .. by) or " clean")
		.. ((from and from ~= "") and (" from " .. from) or "")
end

local function GuildControlProbe(what)
	local fn = type(what) == "string" and what:match("([%w_]+)%(%)$")
	if not (fn and GUILD_CONTROL_CALLS[fn]) then return nil end
	local out = {}
	for _, name in ipairs(GUILD_CONTROL_GLOBALS) do
		local by = Taint(nil, name)
		if by then out[#out + 1] = "taint: " .. name .. " by " .. by end
	end
	local ui = _G.GuildControlUI
	if type(ui) == "table" then
		for _, key in ipairs(GUILD_CONTROL_FIELDS) do
			local by = Taint(ui, key)
			if by then out[#out + 1] = "taint: GuildControlUI." .. key .. " by " .. by end
		end
	end
	if StaticPopup_ForEachShownDialog then
		pcall(StaticPopup_ForEachShownDialog, function(d)
			local which = Plain(d.which) and tostring(d.which) or "?"
			local by = Taint(d, "which")
			out[#out + 1] = "popup open: " .. which .. (by and (" (shown by " .. by .. ")") or " (clean)")
		end)
	end
	if #out == 0 then out[1] = "taint: nothing on the checked list" end
	if #guildControlLoad == 0 then out[#out + 1] = "load: not seen (loaded before K-UI)" end
	for _, line in ipairs(guildControlLoad) do out[#out + 1] = line end
	for i, line in ipairs(out) do out[i] = KUI.CutText(line, MAX_LOCAL_LINE) end
	return out
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")
pcall(events.RegisterEvent, events, "ADDON_ACTION_BLOCKED")
pcall(events.RegisterEvent, events, "ADDON_ACTION_FORBIDDEN")
local wrappedAtLogin = false
events:SetScript("OnEvent", function(_, event, a1, a2)
	if event == "ADDON_LOADED" and a1 ~= addonName then
		pcall(NoteGuildControlLoad, a1)
	elseif event == "ADDON_LOADED" and a1 == addonName then
		loaded = true

		local db = _G.KainUIForeverAccountDB
		if type(db) == "table" then
			local v = Version()
			if db.errorLogVersion ~= v or type(db.errorLogSince) ~= "number" then
				db.errorLogVersion, db.errorLogSince = v, time and time() or 0
			end
		end
		local log = Store()
		for _, e in ipairs(pending) do log[#log + 1] = e end
		pending = {}
		Prune(log)
	elseif event == "PLAYER_LOGIN" then
		wrappedAtLogin = Wrap()
		StartBugGrabberPoll()
	elseif (event == "ADDON_ACTION_BLOCKED" or event == "ADDON_ACTION_FORBIDDEN") and a1 == addonName then

		if event == "ADDON_ACTION_BLOCKED" and KUI and KUI.expectBlock and Plain(a2) and type(a2) == "string"
			and a2:find(KUI.expectBlock, 1, true) then return end
		busy = true
		pcall(function()
			stats.blocked = stats.blocked + 1
			local what = Plain(a2) and tostring(a2) or "?"
			local label = event == "ADDON_ACTION_FORBIDDEN" and "The game forbade " or "The game blocked "

			local trace
			if debugstack then
				local okS, s = pcall(debugstack, 1, 30, 10)
				if okS and Plain(s) and type(s) == "string" then trace = Trace(s) end
			end

			local okL, rawLocals = pcall(LocalsHere, false)
			local locals = okL and CleanLocals(rawLocals) or nil

			local okP, probe = pcall(GuildControlProbe, what)
			if okP and probe then
				for _, line in ipairs(locals or {}) do
					if #probe >= MAX_LOCAL_LINES then break end
					probe[#probe + 1] = line
				end
				locals = probe
			end
			Note("blocked", label .. what, {}, 1, trace, addonName, locals, okP and probe and true)
		end)
		busy = false
	end
end)

local function BugTime(t)
	if not Plain(t) then return nil end
	if type(t) == "number" then return t end
	if type(t) == "string" and time then
		local y, mo, d, h, mi, se = t:match("(%d+)[/%-](%d+)[/%-](%d+)%s+(%d+):(%d+):?(%d*)")
		if y then
			local ok, v = pcall(time, { year = tonumber(y), month = tonumber(mo), day = tonumber(d),
				hour = tonumber(h), min = tonumber(mi), sec = tonumber(se) or 0 })
			if ok then return v end
		end
	end
end

local function FromBugGrabber()
	local list = {}
	local bg = _G.BugGrabber
	if type(bg) ~= "table" or type(bg.GetDB) ~= "function" then return list end
	local ok, db = pcall(bg.GetDB, bg)
	if not ok or type(db) ~= "table" then return list end
	local acct = _G.KainUIForeverAccountDB
	local since = type(acct) == "table" and tonumber(acct.errorLogSince) or nil
	if not since then return list end
	for _, e in ipairs(db) do
		if type(e) == "table" and Plain(e.message) and type(e.message) == "string" then
			local at = BugTime(e.time)
			local ours = OurLines(Plain(e.stack) and e.stack or nil)
			if at and at >= since and (e.message:find(FOLDER_PATTERN) or #ours > 0) and not IsQuiet(e.message) then
				list[#list + 1] = { k = "error", m = ShortMessage(e.message), s = ours, n = tonumber(e.counter) or 1,
					l = at, v = Version(), from = "BugSack", t = Trace(Plain(e.stack) and e.stack or nil),
					b = TaintedBy(e.message), o = Plain(e.locals) and CleanLocals(e.locals) or nil }
			end
		end
	end
	return list
end

function KUI:GetErrorLog()
	local all = {}
	local seen = {}
	for _, e in ipairs(Store()) do
		all[#all + 1] = e
		seen[e.m] = true
	end
	for _, e in ipairs(FromBugGrabber()) do
		if not seen[e.m] then all[#all + 1] = e seen[e.m] = true end
	end
	return all
end

function KUI:ClearErrorLog()
	local log = Store()
	for i = #log, 1, -1 do log[i] = nil end
	print("|cff33ff99Kain-UI Forever|r cleared the saved errors.")
end

function KUI:ErrorLogScanReport()
	local okG, current = pcall(geterrorhandler)
	print(string.format("|cff33ff99Kain-UI Forever|r error log: %d kept, this session %d caught, %d other addons' ignored, %d blocked actions, %d kept quiet",
		#Store(), stats.caught, stats.ignored, stats.blocked, stats.quiet))
	print("  handler: " .. ((okG and ourHandlers[current]) and "ours is on top" or "another addon's is on top (ours may be underneath)")
		.. "; wrapped at load " .. tostring(wrappedAtLoad) .. ", at login " .. tostring(wrappedAtLogin)
		.. "; BugGrabber " .. (type(_G.BugGrabber) == "table" and "installed" or "not installed"))
	if type(_G.BugGrabber) == "table" then
		local route = (bugRoute == "event" and "listening to BugSack's error announcements")
			or (bugRoute == "poll" and "checking BugSack's list every second")
			or "no route to BugSack's errors"
		local bg = _G.BugGrabber
		local has = {}
		for _, name in ipairs({ "GetDB", "GetErrorByID", "GetSessionId" }) do
			local okF, fn = pcall(function() return bg[name] end)
			has[#has + 1] = name .. ((okF and type(fn) == "function") and " yes" or " no")
		end
		print("  BugSack: " .. route .. " (" .. bugNoted .. " noted); offers " .. table.concat(has, ", "))
	end
end
