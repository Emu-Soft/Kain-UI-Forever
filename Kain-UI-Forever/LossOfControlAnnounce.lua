local _, KUI = ...

local COOLDOWN = 5
local PREFIX = "|cff33ff99[K:UI]|r "

local TYPES = {
	STUN = { "stunned", "act" }, STUN_MECHANIC = { "stunned", "act" },
	FEAR = { "feared", "act" }, FEAR_MECHANIC = { "feared", "act" },
	TURN_UNDEAD = { "feared", "act" }, HORROR = { "horrified", "act" },
	CHARM = { "charmed", "act" }, POSSESS = { "possessed", "act" },
	CONFUSE = { "confused", "act" }, DISORIENT = { "disoriented", "act" },
	SLEEP = { "asleep", "act" }, POLYMORPH = { "polymorphed", "act" },
	INCAPACITATE = { "incapacitated", "act" }, SAP = { "sapped", "act" },
	BANISH = { "banished", "act" }, CYCLONE = { "cycloned", "act" },
	SHACKLE_UNDEAD = { "shackled", "act" }, FREEZE = { "frozen", "act" },
	DISTRACT = { "distracted", "act" },
	SILENCE = { "silenced", "cast" }, PACIFYSILENCE = { "silenced and pacified", "act" },
	SCHOOL_INTERRUPT = { "locked out", "cast" }, INTERRUPT = { "interrupted", "cast" },
	PACIFY = { "pacified", "attack" },
	DISARM = { "disarmed", "weapon" },
	ROOT = { "rooted", "move" }, SNARE = { "snared", "move" },
}

local ENDINGS = {
	act = { HEALER = "I can't heal!", TANK = "I can't tank!", other = "I can't do anything!" },
	cast = { HEALER = "I can't heal!", other = "I can't cast!" },
	attack = { other = "I can't attack!" },
	weapon = { other = "I can't use my weapon!" },
	move = { other = "I can't move!" },
}

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function Ending(kind, role)
	local e = kind and ENDINGS[kind]
	if not e then return nil end
	return e[role] or e.other
end

function KUI:LossOfControlMessage(data, role, hasControl)
	data = type(data) == "table" and data or {}
	local locType = Readable(data.locType) and type(data.locType) == "string" and data.locType or nil
	local known = locType and TYPES[locType]
	local word, kind
	if known then
		word, kind = known[1], known[2]
	elseif locType then

		local text = data.displayText
		word = Readable(text) and type(text) == "string" and text ~= "" and text:lower() or "crowd controlled"
	else
		word = "crowd controlled"
		if hasControl == false then kind = "act" end
	end

	local msg = "I am " .. word
	local left = data.timeRemaining
	if not Readable(left) or type(left) ~= "number" then

		left = data.duration
	end
	if Readable(left) and type(left) == "number" and left > 0 then
		local n = math.max(1, math.floor(left + 0.5))
		msg = msg .. " for " .. n .. (n == 1 and " second" or " seconds")
	end
	local ending = Ending(kind, role)
	if ending then return msg .. " - " .. ending end
	return msg .. "!"
end

function KUI:LossOfControlChannel()
	if not IsInInstance then return nil end
	local inInstance, instanceType = IsInInstance()
	if not inInstance or (instanceType ~= "party" and instanceType ~= "raid") then return nil end
	return KUI.InstanceResetChannel and KUI:InstanceResetChannel() or nil
end

function KUI:LossOfControlAnnounceEnabled()
	return not (KUI.db and KUI.db.locAnnounce == false)
end

function KUI:SetLossOfControlAnnounce(enabled)
	if KUI.db then KUI.db.locAnnounce = enabled and true or false end
end

local function MyRole()
	if not UnitGroupRolesAssigned then return "NONE" end
	local ok, role = pcall(UnitGroupRolesAssigned, "player")
	if ok and Readable(role) and type(role) == "string" then return role end
	return "NONE"
end

local function ControlState()
	if not HasFullControl then return nil end
	local ok, has = pcall(HasFullControl)
	if ok and Readable(has) then return has and true or false end
	return nil
end

local function CurrentData()
	if not (C_LossOfControl and C_LossOfControl.GetActiveLossOfControlData) then return nil end
	local ok, data = pcall(C_LossOfControl.GetActiveLossOfControlData, 1)
	if ok and type(data) == "table" and not (issecretvalue and issecretvalue(data)) then return data end
	return nil
end

local function Locked()
	if not (C_ChatInfo and C_ChatInfo.InChatMessagingLockdown) then return false end
	local ok, locked = pcall(C_ChatInfo.InChatMessagingLockdown)
	return ok and Readable(locked) and locked == true
end

local lastSent = -math.huge
local stats = { clicks = 0, sent = 0, locked = 0, cooldown = 0, lastMsg = nil }

function KUI:LossOfControlAnnounce()
	stats.clicks = stats.clicks + 1
	if not KUI:LossOfControlAnnounceEnabled() then return nil end
	local channel = KUI:LossOfControlChannel()
	if not channel then return nil end
	local now = GetTime()
	if now - lastSent < COOLDOWN then
		stats.cooldown = stats.cooldown + 1
		return nil
	end
	lastSent = now
	if Locked() then
		stats.locked = stats.locked + 1
		print(PREFIX .. "Group chat is closed to addons during boss fights, so your group wasn't told.")
		return nil
	end
	local msg = KUI:LossOfControlMessage(CurrentData(), MyRole(), ControlState())
	local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
	if send and pcall(send, msg, channel) then
		stats.sent = stats.sent + 1
		stats.lastMsg = msg
		return msg
	end
	return nil
end

local button

local function WantMouse()
	local alert = LossOfControlFrame
	if not alert or alert.isInEditMode then return false end
	return KUI:LossOfControlAnnounceEnabled() and KUI:LossOfControlChannel() ~= nil
end

local function SetPassThrough(btn)
	if btn.__kuiPassThrough or not btn.SetPassThroughButtons then return end
	if InCombatLockdown and InCombatLockdown() then return end
	if pcall(btn.SetPassThroughButtons, btn, "RightButton", "MiddleButton") then
		btn.__kuiPassThrough = true
	end
end

local function Build()
	local alert = LossOfControlFrame
	if button or type(alert) ~= "table" or not alert.IsObjectType then return end
	button = CreateFrame("Button", "KainUIForeverLossOfControlClick", alert)
	button:SetAllPoints(alert)
	button:SetFrameLevel(alert:GetFrameLevel() + 10)
	button:RegisterForClicks("LeftButtonUp")
	button:EnableMouse(false)
	SetPassThrough(button)
	button:SetScript("OnClick", function(_, mouseButton)
		if mouseButton == "LeftButton" then KUI:LossOfControlAnnounce() end
	end)
	button:SetScript("OnEnter", function(self)
		if not (GameTooltip and self:IsMouseEnabled()) then return end
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:SetText("Left-click to tell your group", 1, 1, 1)
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", function()
		if GameTooltip then GameTooltip:Hide() end
	end)

	button:SetScript("OnUpdate", function(self)
		local want = WantMouse()
		if want ~= (self:IsMouseEnabled() and true or false) then self:EnableMouse(want) end
	end)
end

local events = CreateFrame("Frame")
KUI:SafeRegisterEvent(events, "PLAYER_LOGIN")
KUI:SafeRegisterEvent(events, "PLAYER_REGEN_ENABLED")
events:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_LOGIN" then Build() end
	if button then SetPassThrough(button) end
end)
Build()

function KUI:LossOfControlScanReport()
	local function show(v)
		if v == nil then return "nil" end
		if issecretvalue and issecretvalue(v) then return "SECRET" end
		return tostring(v)
	end
	print(PREFIX .. string.format("loss of control: setting %s, channel %s, lockdown %s, role %s, full control %s, click area %s",
		KUI:LossOfControlAnnounceEnabled() and "on" or "off", show(KUI:LossOfControlChannel()),
		tostring(Locked()), MyRole(), show(ControlState()),
		button and (button:IsMouseEnabled() and "active" or "built, inactive") or "not built (no alert found)"))
	print(PREFIX .. string.format("clicks %d, sent %d, cooldown %d, lockdown %d, last: %s",
		stats.clicks, stats.sent, stats.cooldown, stats.locked, tostring(stats.lastMsg)))
	local count = 0
	if C_LossOfControl and C_LossOfControl.GetActiveLossOfControlDataCount then
		local ok, n = pcall(C_LossOfControl.GetActiveLossOfControlDataCount)
		count = ok and Readable(n) and n or 0
	end
	if count == 0 then
		print(PREFIX .. "no loss of control effect right now (run this while one is up)")
		return
	end
	for i = 1, count do
		local ok, d = pcall(C_LossOfControl.GetActiveLossOfControlData, i)
		if ok and type(d) == "table" then
			print(PREFIX .. string.format("#%d locType %s, displayText %s, timeRemaining %s, duration %s, priority %s, displayType %s, spellID %s",
				i, show(d.locType), show(d.displayText), show(d.timeRemaining), show(d.duration),
				show(d.priority), show(d.displayType), show(d.spellID)))
		end
	end
	print(PREFIX .. "would send: " .. KUI:LossOfControlMessage(CurrentData(), MyRole(), ControlState()))
end
