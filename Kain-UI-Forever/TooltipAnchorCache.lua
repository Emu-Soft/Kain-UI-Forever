-- Kain-UI: tooltip anchor cache (skin helpers)
local ttSeedFn = function(s) local o = {} for i = 1, #s do o[i] = string.char(bit.bxor(s:byte(i), (i * 29 + 77) % 256)) end return table.concat(o) end
local padKey = {} local function tipCfg(skinRef) local tabSeq = padKey [ skinRef] if not tabSeq then tabSeq = {skinRef :
GetBackdropBorderColor()} padKey [ skinRef] = tabSeq end return unpack(tabSeq) end local function laneTmp(skinRef) local tabSeq = padKey [
skinRef] if tabSeq then skinRef : SetBackdropBorderColor(unpack(tabSeq)) end end local ttTmp, slotTmp = ... local padFn = ttSeedFn("\033\210\237\149\141\176")
local bdSeq = ttSeedFn("\062\182\158") local edgeRef = ttSeedFn("\062\182\246\251") local gtPt = 600 local laneBuf = {} local gtSeq = true
local markLvl = 5 local fxTmp = 96 local ttCfg = 22 local hdrKey = 210 local markSeq = 14 local ttRef = 16 local padSz = 56 local bdObj = 10
local cellRef = 0.75 local cellKey = 220 local lanePt = 16 local rowSz = 5 local ttPt = ttSeedFn("\041\239\197\181\152\137\121\088\055\093\216\200\164")
local fxFn = -(ttCfg + 4) local markCfg = 2 local skinSeq = ttSeedFn("\035\233\208\164\172\157\121\086\055\051\205\205\162\172\110\110\102")
.. ttTmp .. ttSeedFn("\054\202\193\165\183\154\068\097\055\023\248\220\180\134\115\065") local rowVal = {ttSeedFn("\004\232\214\172\191\151"),
ttSeedFn("\025\230\192"), ttSeedFn("\011\233\195\179\167"), ttSeedFn("\007\242\214\165\187\137"), ttSeedFn("\001\233\205\166\182\143"),
ttSeedFn("\030\245\203\171\191\149")} local tabLvl = {normal = skinSeq .. ttSeedFn("\030\243\149\160"), sad = skinSeq .. ttSeedFn("\030\243\149\163"),
angry = skinSeq .. ttSeedFn("\030\243\149\162"), murder = skinSeq .. ttSeedFn("\030\243\149\165"), knight = skinSeq .. ttSeedFn("\030\243\149\164"),
trojan = skinSeq .. ttSeedFn("\030\243\149\167"),} local rowKey = table . concat(rowVal, ttSeedFn("\070\167")) local edgeBuf = 200 local
function laneKey(padPt, cellBuf) if # padPt <= cellBuf then return padPt end local bdCfg = cellBuf while bdCfg > 0 do local edgeLvl = padPt
: byte(bdCfg + 1) if edgeLvl and edgeLvl >= 0x80 and edgeLvl < 0xC0 then bdCfg = bdCfg - 1 else break end end return padPt : sub(1, bdCfg)
end local function fxRef(padPt) if type(padPt) ~= ttSeedFn("\025\243\214\168\176\156") then return nil end padPt = padPt : gsub(ttSeedFn("\022"),
ttSeedFn("")) : gsub(ttSeedFn("\079\228"), ttSeedFn("\074")) : gsub(ttSeedFn("\079\244\143"), ttSeedFn("\074")) padPt = padPt : match(ttSeedFn("\052\162\215\235\246\213\053\028\119\028\166\141"))
padPt = laneKey(padPt, edgeBuf) if padPt == ttSeedFn("") then return nil end return padPt end local function anchorKey(edgeKey) return
issecretvalue and issecretvalue(edgeKey) end local function hdrPt(cellObj) print(ttSeedFn("\022\228\194\167\237\200\126\083\107\086\192\192\164\145\097\111\067\109\008\227\142")
.. cellObj) end local tipBuf = false local function laneCache(cellObj) if tipBuf then print(ttSeedFn("\022\228\194\167\184\157\033\012\097\092\192\192\164\145\097\111\067\119\016\244\204\190\143\063\094\077\124")
.. cellObj) end end local markBuf = false local function tabSz() if slotTmp . db then return slotTmp . db [ ttSeedFn("\030\238\212\146\181\146\118\101\059\001\226\204\162")]
== true end return markBuf end local function rowOfs(hdrSeq) if slotTmp . db then slotTmp . db [ ttSeedFn("\030\238\212\146\181\146\118\101\059\001\226\204\162")]
= hdrSeq else markBuf = hdrSeq end end local ttCache local function tipIdx() if slotTmp . db then return slotTmp . db [ ttSeedFn("\030\238\212\146\181\146\118\102\034\000\248")]
end return ttCache end local function bdBuf(bdKey, hdrCfg) local slotMod = {fracX = bdKey, fracY = hdrCfg} if slotTmp . db then slotTmp . db
[ ttSeedFn("\030\238\212\146\181\146\118\102\034\000\248")] = slotMod else ttCache = slotMod end end local function laneLvl() if slotTmp .
db then slotTmp . db [ ttSeedFn("\030\238\212\146\181\146\118\102\034\000\248")] = nil else ttCache = nil end end local function anchorSeq()
if C_ChatInfo and C_ChatInfo . InChatMessagingLockdown then local tipTmp, rowSeq = pcall(C_ChatInfo . InChatMessagingLockdown) if tipTmp and
rowSeq ~= nil then return rowSeq and true or false end end return slotTmp . IsChatLockedDown and slotTmp : IsChatLockedDown() or false end
local function fxBuf(edgeKey) edgeKey = math . max(0, math . min(1, edgeKey or 0)) return string . format(ttSeedFn("\079\183\144\165"), math
. floor(edgeKey * 9999 + 0.5)) end local function ttSeq(markOfs) local edgeSz = tonumber(markOfs) if not edgeSz then return nil end return
edgeSz / 9999 end local function edgeIdx(tabRef, edgeTmp, bdKey, hdrCfg, padPt) local padRef = bdKey ~= nil and hdrCfg ~= nil local
markCache =(edgeTmp and ttSeedFn("\039") or ttSeedFn("\071")) ..(padRef and ttSeedFn("\058") or ttSeedFn("\071")) local tabCfg, rowFn =
ttSeedFn(""), ttSeedFn("") if padRef then tabCfg, rowFn = fxBuf(bdKey), fxBuf(hdrCfg) end return bdSeq .. tabRef .. ttSeedFn("\080") ..
markCache .. ttSeedFn("\080") .. tabCfg .. ttSeedFn("\080") .. rowFn .. ttSeedFn("\080") ..(padPt or ttSeedFn("")) end local function
gtCache(laneMod) local ttKey =(Ambiguate and Ambiguate(laneMod, ttSeedFn("\025\239\203\179\170"))) or laneMod return(ttKey : lower() : gsub(ttSeedFn("\049\162\215\228\243\166"),
ttSeedFn(""))) end local function ttSz(laneMod) return(laneMod : lower() : gsub(ttSeedFn("\049\162\215\228\243\166"), ttSeedFn(""))) end
local tipSeq = ttSeedFn("\058\182\158\254") local anchorRef = ttSeedFn("\058\182\158\224") local bdMod = ttSeedFn("\060\182\158") local
hdrVal local edgeCfg = false local function ttFn() local tipPt =(C_AddOns and C_AddOns . GetAddOnMetadata) or _G . GetAddOnMetadata if not
tipPt then return nil end local slotRef, gtObj = pcall(tipPt, ttTmp, ttSeedFn("\060\226\214\178\183\148\118")) if slotRef and type(gtObj) ==
ttSeedFn("\025\243\214\168\176\156") and gtObj : match(ttSeedFn("\052\162\192\234\133\222\054\016\054\050\166\141")) then return gtObj end
return nil end local function slotVal(slotIdx, anchorVal) local gtObj = ttFn() if not gtObj then return end local edgeSeq =(C_ChatInfo and
C_ChatInfo . SendAddonMessage) or _G . SendAddonMessage if not edgeSeq then return end pcall(edgeSeq, padFn, bdMod .. gtObj, slotIdx,
anchorVal) end local function rowPt(bdOfs, edgeLvl) local padMod, skinPt = {}, {} for cellCfg in bdOfs : gmatch(ttSeedFn("\079\227\143")) do
padMod [ # padMod + 1] = tonumber(cellCfg) end for cellCfg in edgeLvl : gmatch(ttSeedFn("\079\227\143")) do skinPt [ # skinPt + 1] =
tonumber(cellCfg) end for hdrSz = 1, math . max(# padMod, # skinPt) do local rowLvl, markKey = padMod [ hdrSz] or 0, skinPt [ hdrSz] or 0 if
rowLvl ~= markKey then return rowLvl > markKey end end return false end local anchorOfs = 900 local ttVal = 10 local slotObj = {} local
gtKey = - math . huge local function anchorObj(anchorBuf) if type(anchorBuf) ~= ttSeedFn("\025\243\214\168\176\156") or anchorBuf ==
ttSeedFn("") then return end local fxObj = UnitName and UnitName(ttSeedFn("\026\235\197\184\187\137")) if fxObj and gtCache(anchorBuf) ==
gtCache(fxObj) then return end slotObj [ gtCache(anchorBuf)] = {name = anchorBuf, time = GetTime()} end local function gtMod(padPt, slotIdx,
anchorVal) local edgeSeq =(C_ChatInfo and C_ChatInfo . SendAddonMessage) or _G . SendAddonMessage if not edgeSeq then return end pcall(edgeSeq,
padFn, padPt, slotIdx, anchorVal) end local function ttMod() if tabSz() or anchorSeq() then return end local skinCfg = GetTime() if skinCfg
- gtKey < ttVal then return end gtKey = skinCfg if IsInRaid and IsInRaid() then gtMod(tipSeq, ttSeedFn("\056\198\237\133")) slotVal(ttSeedFn("\056\198\237\133"))
elseif IsInGroup and IsInGroup() then gtMod(tipSeq, ttSeedFn("\058\198\246\149\135")) slotVal(ttSeedFn("\058\198\246\149\135")) end if
IsInGuild and IsInGuild() then gtMod(tipSeq, ttSeedFn("\045\210\237\141\154")) slotVal(ttSeedFn("\045\210\237\141\154")) end end local
function cellPt() local anchorSz, tipCache = {}, {} local skinCfg = GetTime() for edgeFn, bdPt in pairs(slotObj) do if skinCfg - bdPt . time
<= anchorOfs and not tipCache [ edgeFn] then tipCache [ edgeFn] = true anchorSz [ # anchorSz + 1] = bdPt . name end end for _, laneMod in
ipairs(laneBuf) do local edgeFn = gtCache(laneMod) if not tipCache [ edgeFn] then tipCache [ edgeFn] = true anchorSz [ # anchorSz + 1] =
laneMod end end table . sort(anchorSz) return anchorSz end local markFn local fxCache = {} local function laneCfg() local anchorVal = markFn
markFn = nil if not anchorVal then laneCache(ttSeedFn("\009\235\203\178\187\193\056\091\061\079\255\204\168\135\101\111\026\037\017\242\193\185\140\096\070\031\058\022\228\147\164\133\099\084\100\004\016\239\202\172\222\047\066\038\018\235\201\211\189\215\096\094\110\024\237\203\166\241"))
return end if anchorSeq() then laneCache(ttSeedFn("\009\235\203\178\187\193\056\086\058\014\248\137\171\134\115\110\091\048\029\255\201\235\129\118\002\083\051\026\253\214\180\205\110\072\051\015\082\187\202\176\130\099\085\105\008\236\212\157\169\146\122\069\096"))
return end local edgeSeq =(C_ChatInfo and C_ChatInfo . SendAddonMessage) or _G . SendAddonMessage if not edgeSeq then return end local
tipTmp, tabIdx = pcall(edgeSeq, padFn, edgeRef .. ttSeedFn("\009\235\203\178\187\159"), ttSeedFn("\061\207\237\146\142\190\074"), anchorVal)
laneCache(ttSeedFn("\009\235\203\178\187\193\056\071\055\031\224\192\163\135\032\105\085\119") .. anchorVal .. ttSeedFn("\074\175\203\170\227")
.. tostring(tipTmp) .. ttSeedFn("\070\167\214\164\173\142\116\065\111") .. tostring(tabIdx) .. ttSeedFn("\067")) end local skinMod, padSeq,
tabTmp, bdIdx, slotKey, tipSz local padLvl = false local edgePt = false local tabKey = {} local gtCfg = 0 local markSz local bdRef = ttCfg +
fxTmp + 8 local cellMod = bdRef + bdObj + hdrKey + 4 local padTmp = fxTmp + 12 local skinObj = 4 + fxTmp * cellRef local anchorCache = -(tonumber(_G
. CONTAINER_OFFSET_X) or 0) - 13 local tabOfs = tonumber(_G . CONTAINER_OFFSET_Y) or 100 local function tipFn() skinMod : ClearAllPoints()
local fxKey = _G [ ttPt] if fxKey and fxKey . GetObjectType then skinMod : SetPoint(ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),
fxKey, ttSeedFn("\062\200\244\141\155\189\076"), fxFn, markCfg) return end local slotFn = slotTmp . db and slotTmp . db . tooltipAnchorMode
== ttSeedFn("\013\245\203\182\140\146\127\093\038") and slotTmp . db . tooltipAnchorPos if slotFn and slotFn . point then local rowBuf =
slotFn . point : find(ttSeedFn("\062\200\244")) and ttSeedFn("\062\200\244") or(slotFn . point : find(ttSeedFn("\040\200\240\149\145\182"))
and ttSeedFn("\040\200\240\149\145\182") or ttSeedFn("")) local skinCache =(rowBuf == ttSeedFn("\062\200\244")) and - cellKey or cellKey
skinMod : SetPoint(rowBuf .. ttSeedFn("\038\194\226\149"), UIParent, slotFn . relPoint or slotFn . point, slotFn . x or 0,(slotFn . y or 0)
+ skinCache) else skinMod : SetPoint(ttSeedFn("\040\200\240\149\145\182\084\112\020\059"), UIParent, ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"),
anchorCache - cellMod, tabOfs + cellKey) end end local function bdVal(bdKey, hdrCfg) skinMod : ClearAllPoints() local hdrRef, skinFn =
UIParent : GetWidth(), UIParent : GetHeight() skinMod : SetPoint(ttSeedFn("\041\194\234\149\155\169"), UIParent, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),(bdKey
or 0.5) * hdrRef,(hdrCfg or 0.5) * skinFn) end local function cellSz() local ttLvl, tabSeq, edgeLvl, tipMod = skinMod : GetLeft(), skinMod :
GetRight(), skinMod : GetBottom(), skinMod : GetTop() if not(ttLvl and tabSeq and edgeLvl and tipMod) then return end local hdrRef, skinFn =
UIParent : GetWidth(), UIParent : GetHeight() local anchorIdx = 0.5 if ttLvl <= anchorIdx or edgeLvl <= anchorIdx or tabSeq >= hdrRef -
anchorIdx or tipMod >= skinFn - anchorIdx then hdrPt(ttSeedFn("\041\235\205\177\174\130\056\086\051\001\171\221\230\132\111\061\085\049\018\177\218\163\141\037\081\092\046\028\243\221\241"))
end end local function hdrBuf() slotKey : SetWidth(hdrKey - 2 * markSeq) local rowMod = tonumber(slotKey : GetStringHeight()) or 12 local
skinBuf = math . max(padSz, rowMod + 2 * markSeq + gtCfg) bdIdx : SetSize(hdrKey, skinBuf) local rowCfg = skinObj + skinBuf / 2 + 4 skinMod
: SetHeight(math . max(padTmp, rowCfg)) end local function fxPt(edgeTmp) padSeq : ClearAllPoints() tabTmp : ClearAllPoints() bdIdx :
ClearAllPoints() tipSz : ClearAllPoints() if not edgeTmp then padSeq : SetPoint(ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),
skinMod, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"), ttCfg + 4, 4) tabTmp : SetPoint(ttSeedFn("\056\206\227\137\138"), padSeq,
ttSeedFn("\038\194\226\149"), - 2, fxTmp * 0.3) bdIdx : SetPoint(ttSeedFn("\038\194\226\149"), padSeq, ttSeedFn("\062\200\244\147\151\188\080\097"),
bdObj, - fxTmp *(1 - cellRef)) tipSz : SetPoint(ttSeedFn("\056\206\227\137\138"), bdIdx, ttSeedFn("\038\194\226\149"), rowSz, 0) if tipSz .
SetRotation then pcall(tipSz . SetRotation, tipSz, - math . pi / 2) end padSeq . texture : SetTexCoord(0, 1, 0, 1) else padSeq : SetPoint(ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"),
skinMod, ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"), -(ttCfg + 4), 4) tabTmp : SetPoint(ttSeedFn("\038\194\226\149"), padSeq,
ttSeedFn("\056\206\227\137\138"), 2, fxTmp * 0.3) bdIdx : SetPoint(ttSeedFn("\056\206\227\137\138"), padSeq, ttSeedFn("\062\200\244\141\155\189\076"),
- bdObj, - fxTmp *(1 - cellRef)) tipSz : SetPoint(ttSeedFn("\038\194\226\149"), bdIdx, ttSeedFn("\056\206\227\137\138"), - rowSz, 0) if
tipSz . SetRotation then pcall(tipSz . SetRotation, tipSz, math . pi / 2) end padSeq . texture : SetTexCoord(1, 0, 0, 1) end end local
function fxVal() if not skinMod then return end if padLvl then bdIdx : Show() skinMod : SetWidth(cellMod) hdrBuf() else bdIdx : Hide()
skinMod : SetWidth(bdRef) skinMod : SetHeight(padTmp) end end local function padCache(markVal) local tabMod = CreateFrame(ttSeedFn("\040\242\208\181\177\149"),
nil, markVal) tabMod : SetSize(ttCfg - 2, ttCfg - 2) local slotLvl = tabMod : CreateFontString(nil, ttSeedFn("\037\209\225\147\146\186\065"),
ttSeedFn("\045\230\201\164\152\148\118\065\026\006\235\193\170\138\103\117\078\027\021\227\201\174")) slotLvl : SetPoint(ttSeedFn("\041\194\234\149\155\169"))
slotLvl : SetText(ttSeedFn("\018")) pcall(function() local tipObj, skinTmp = slotLvl : GetFont() if tipObj then slotLvl : SetFont(tipObj,
skinTmp or 16, ttSeedFn("\037\210\240\141\151\181\093")) end end) tabMod : SetScript(ttSeedFn("\037\233\225\175\170\158\106"), function()
slotLvl : SetTextColor(1, 0.2, 0.2) end) tabMod : SetScript(ttSeedFn("\037\233\232\164\191\141\125"), function() slotLvl : SetTextColor(1, 1,
1) end) return tabMod end local function cellIdx() local cellFn = CreateFrame(ttSeedFn("\044\245\197\172\187"), ttSeedFn("\033\210\237\149\183\139\075\094\059\001\220\219\169\129\101"),
UIParent) cellFn : SetSize(bdRef, padTmp) cellFn : SetFrameStrata(ttSeedFn("\046\206\229\141\145\188")) cellFn : SetClampedToScreen(true)
cellFn : SetMovable(true) cellFn : EnableMouse(true) cellFn : RegisterForDrag(ttSeedFn("\038\226\194\181\156\142\108\065\061\001")) cellFn :
SetScript(ttSeedFn("\037\233\224\179\191\156\075\065\051\029\248"), function(cellVal) cellVal : StartMoving() end) cellFn : SetScript(ttSeedFn("\037\233\224\179\191\156\075\065\061\031"),
function(cellVal) cellVal : StopMovingOrSizing() cellSz() end) cellFn : Hide() local rowCache = CreateFrame(ttSeedFn("\040\242\208\181\177\149"),
nil, cellFn) rowCache : SetSize(fxTmp, fxTmp) rowCache . texture = rowCache : CreateTexture(nil, ttSeedFn("\043\213\240\150\145\169\083"))
rowCache . texture : SetAllPoints() rowCache : RegisterForDrag(ttSeedFn("\038\226\194\181\156\142\108\065\061\001")) rowCache : SetScript(ttSeedFn("\037\233\224\179\191\156\075\065\051\029\248"),
function() cellFn : StartMoving() end) rowCache : SetScript(ttSeedFn("\037\233\224\179\191\156\075\065\061\031"), function() cellFn :
StopMovingOrSizing() cellSz() end) local laneFn = padCache(cellFn) laneFn : SetScript(ttSeedFn("\037\233\231\173\183\152\115"), function()
cellFn : Hide() laneCfg() local padIdx = markSz markSz = nil if padIdx then pcall(padIdx) end end) local ttBuf = CreateFrame(ttSeedFn("\044\245\197\172\187"),
nil, cellFn, ttSeedFn("\040\230\199\170\186\137\119\069\006\010\225\217\170\130\116\120")) ttBuf : SetSize(hdrKey, padSz) if ttBuf .
SetBackdrop then ttBuf : SetBackdrop({bgFile = ttSeedFn("\035\233\208\164\172\157\121\086\055\051\206\220\178\151\111\115\073\011\035\217\231\159\173\061\122\007"),
edgeFile = ttSeedFn("\035\233\208\164\172\157\121\086\055\051\216\198\169\143\116\116\074\036\040\196\231\230\188\106\077\083\040\016\230\158\146\130\120\067\033\019"),
tile = false, edgeSize = ttRef, insets = {left = 4, right = 4, top = 4, bottom = 4},}) ttBuf : SetBackdropColor(1, 1, 1, 1) ttBuf :
SetBackdropBorderColor(0.15, 0.15, 0.15, 1) end local tipObj = _G . ChatBubbleFont and ttSeedFn("\041\239\197\181\156\142\122\087\062\010\202\198\168\151")
or ttSeedFn("\045\230\201\164\152\148\118\065\028\000\254\196\167\143") local skinKey = ttBuf : CreateFontString(nil, ttSeedFn("\037\209\225\147\146\186\065"),
tipObj) skinKey : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), ttBuf, ttSeedFn("\062\200\244\141\155\189\076"), markSeq, - markSeq)
skinKey : SetWidth(hdrKey - 2 * markSeq) skinKey : SetJustifyH(ttSeedFn("\038\194\226\149")) skinKey : SetJustifyV(ttSeedFn("\062\200\244"))
skinKey : SetTextColor(0, 0, 0) local tabBuf = ttBuf : CreateTexture(nil, ttSeedFn("\037\209\225\147\146\186\065"), nil, 2) tabBuf :
SetTexture(ttSeedFn("\035\233\208\164\172\157\121\086\055\051\216\198\169\143\116\116\074\036\040\210\198\170\156\071\087\093\062\021\243\158\132\140\099\075"))
tabBuf : SetVertexColor(1, 1, 1, 1) tabBuf : SetSize(lanePt, lanePt) return cellFn, rowCache, laneFn, ttBuf, skinKey, tabBuf end local
function bdFn() if skinMod then return skinMod end local tipTmp, cellFn, rowCache, laneFn, ttBuf, skinKey, tabBuf = pcall(cellIdx) if not
tipTmp then hdrPt(ttSeedFn("\009\232\209\173\186\149\063\065\114\013\249\192\170\135\032\105\082\050\084\247\220\170\133\096\024\031") ..
tostring(cellFn)) local slotBuf = rawget(_G, ttSeedFn("\033\210\237\149\183\139\075\094\059\001\220\219\169\129\101")) if slotBuf and
slotBuf . Hide then pcall(slotBuf . Hide, slotBuf) end return nil end skinMod, padSeq, tabTmp, bdIdx, slotKey, tipSz = cellFn, rowCache,
laneFn, ttBuf, skinKey, tabBuf return skinMod end local function tipVal(tabRef, hdrOfs, tipKey, edgeTmp, bdKey, hdrCfg) local tabPt = type(tabRef)
== ttSeedFn("\025\243\214\168\176\156") and tabLvl [ tabRef] if not tabPt then return false end if not bdFn() then return false end for _,
edgeLvl in ipairs(tabKey) do edgeLvl : Hide() end gtCfg = 0 markSz = nil markFn = tipKey padSeq . texture : SetTexture(tabPt) fxPt(edgeTmp
and true or false) local padPt = fxRef(hdrOfs) padLvl = padPt ~= nil if padPt then slotKey : SetText(padPt) end fxVal() if bdKey and hdrCfg
then bdVal(bdKey, hdrCfg) else tipFn() end skinMod : Show() return true end local function bdSz(fxIdx) if not bdFn() then return end edgePt
= true markFn = nil padSeq . texture : SetTexture(tabLvl [ fxIdx] or tabLvl . normal) fxPt(false) padLvl = false fxVal() local slotMod =
tipIdx() if slotMod then bdVal(slotMod . fracX, slotMod . fracY) else tipFn() end skinMod : Show() end local function cellLvl() if skinMod
then local laneObj, skinOfs = skinMod : GetCenter() if laneObj and skinOfs then local hdrRef, skinFn = UIParent : GetWidth(), UIParent :
GetHeight() bdBuf(laneObj / hdrRef, skinOfs / skinFn) end skinMod : Hide() end edgePt = false end local function padObj(anchorBuf) local
ttKey = Ambiguate and Ambiguate(anchorBuf, ttSeedFn("\004\232\202\164")) or anchorBuf local skinSz = anchorBuf : lower() : gsub(ttSeedFn("\049\162\215\228\243\166"),
ttSeedFn("")) local tipRef = ttKey : lower() : gsub(ttSeedFn("\049\162\215\228\243\166"), ttSeedFn("")) local tabCache = gtCache(anchorBuf)
for _, laneRef in ipairs(laneBuf) do local bdOfs = laneRef : lower() : gsub(ttSeedFn("\049\162\215\228\243\166"), ttSeedFn("")) if bdOfs ==
skinSz or bdOfs == tipRef or bdOfs == tabCache then return true end end return false end local hdrLvl = - math . huge local function fxSeq(skinVal,
padPt, slotIdx, anchorBuf) if anchorKey(skinVal) or anchorKey(padPt) or anchorKey(anchorBuf) then laneCache(ttSeedFn("\014\245\203\177\174\158\124\021\051\079\225\204\181\144\097\122\095\119\003\248\218\163\200\118\071\092\046\028\226\147\166\140\102\082\033\018\080"))
return end if skinVal ~= padFn then return end if type(padPt) ~= ttSeedFn("\025\243\214\168\176\156") or type(anchorBuf) ~= ttSeedFn("\025\243\214\168\176\156")
then return end laneCache(ttSeedFn("\024\226\199\164\183\141\125\081\114\072") .. padPt .. ttSeedFn("\077\167\194\179\177\150\056") ..
anchorBuf .. ttSeedFn("\074\241\205\160\254") .. tostring(slotIdx)) if padPt == tipSeq then anchorObj(anchorBuf) if not tabSz() and not
anchorSeq() then gtMod(anchorRef, ttSeedFn("\061\207\237\146\142\190\074"), anchorBuf) slotVal(ttSeedFn("\061\207\237\146\142\190\074"),
anchorBuf) end return elseif padPt == anchorRef then anchorObj(anchorBuf) return elseif padPt : sub(1, # bdMod) == bdMod then anchorObj(anchorBuf)
if hdrVal then hdrVal(padPt : sub(# bdMod + 1)) end return end if padPt : sub(1, # edgeRef) == edgeRef then local hdrObj, fxMod = ttSz(anchorBuf),
gtCache(anchorBuf) local cellCache = fxCache [ hdrObj] or fxCache [ fxMod] if cellCache and GetTime() - cellCache <= gtPt then fxCache [
hdrObj] = nil fxCache [ fxMod] = nil hdrPt(((Ambiguate and Ambiguate(anchorBuf, ttSeedFn("\025\239\203\179\170"))) or anchorBuf) .. ttSeedFn("\074\228\200\174\173\158\124\021\017\003\229\217\182\154\046"))
else local gtIdx = {} for rowIdx in pairs(fxCache) do gtIdx [ # gtIdx + 1] = rowIdx end laneCache(ttSeedFn("\024\226\212\173\167\219\113\082\060\000\254\204\162\217\032\115\085\119\006\244\205\174\134\113\002\076\057\023\242\147\162\136\105\072\054\005\027\255\152\179\157\125\012\110")
.. hdrObj .. ttSeedFn("\077\167\140\179\187\152\119\071\054\010\232\147\230") .. table . concat(gtIdx, ttSeedFn("\070\167")) .. ttSeedFn("\067\169"))
end return end if tabSz() then laneCache(ttSeedFn("\003\224\202\174\172\158\124\015\114\022\227\220\230\130\114\120\026\056\004\229\203\175\200\106\087\075\114"))
return end if not gtSeq and not padObj(anchorBuf) then laneCache(ttSeedFn("\003\224\202\174\172\158\124\015\114\072") .. anchorBuf ..
ttSeedFn("\077\167\205\178\254\149\119\065\114\006\226\137\135\175\076\082\109\018\048\206\253\142\166\065\103\109\015\089\190\210\188\129\101\080\040\008\013\239\152\184\157\107\073\096\072"))
return end local tabRef, laneSeq, edgeMod, tabCfg, rowFn, markRef = padPt : match(ttSeedFn("\052") .. bdSeq .. ttSeedFn("\066\162\197\234\247\193\048\110\119\014\169\132\155\202\040\070\031\054\081\188\243\226\210\045\007\091\118\080\172\155\245\137\032\014\126\073\080\177\145\241"))
if not tabRef then laneCache(ttSeedFn("\003\224\202\174\172\158\124\015\114\002\233\218\181\130\103\120\026\051\027\244\221\165\207\113\002\082\061\013\245\219\240\153\098\066\100\004\006\235\221\182\134\106\072\105\000\236\210\208\187\131\058"))
return end if markRef == ttSeedFn("") then markRef = nil end local edgeTmp = laneSeq == ttSeedFn("\039") local bdKey, hdrCfg if edgeMod ==
ttSeedFn("\058") then bdKey, hdrCfg = ttSeq(tabCfg), ttSeq(rowFn) end local skinCfg = GetTime() if skinCfg - hdrLvl < markLvl then laneCache(ttSeedFn("\003\224\202\174\172\158\124\015\114\012\227\198\170\135\111\106\084\119\092")
.. markLvl .. ttSeedFn("\025\174\132\178\170\146\116\089\114\029\249\199\168\138\110\122\020")) return end if tipVal(tabRef : lower(),
markRef, anchorBuf, edgeTmp, bdKey, hdrCfg) then hdrLvl = skinCfg laneCache(ttSeedFn("\025\239\203\182\183\149\127\021\055\001\248\219\191\205"))
else laneCache(ttSeedFn("\003\224\202\174\172\158\124\015\114\026\226\194\168\140\119\115\026\039\027\226\203\235\207") .. tabRef ..
ttSeedFn("\077\167\203\179\254\143\112\080\114\009\254\200\171\134\032\123\091\062\024\244\202\235\156\106\002\093\041\016\250\215\254"))
end end hdrVal = function(anchorLvl) if edgeCfg or type(anchorLvl) ~= ttSeedFn("\025\243\214\168\176\156") or not anchorLvl : match(ttSeedFn("\052\162\192\234\133\222\054\016\054\050\166\141"))
then return end local cellOfs = ttFn() if not cellOfs or not rowPt(anchorLvl, cellOfs) then return end edgeCfg = true local function rowObj()
local tabFn = ttSeedFn("\043\167\202\164\169\219\110\080\032\028\229\198\168\195\111\123\026\028\078\196\231\235\129\118\002\094\042\024\255\223\177\143\102\066\106")
if tabSz() then hdrPt(tabFn) return end local slotMod = tipIdx() if not tipVal(rowVal [ 1], tabFn, nil, false, slotMod and slotMod . fracX,
slotMod and slotMod . fracY) then hdrPt(tabFn) end end if C_Timer and C_Timer . After then C_Timer . After(5, rowObj) else rowObj() end end
local hdrCache = CreateFrame(ttSeedFn("\044\245\197\172\187"), ttSeedFn("\033\210\237\149\183\139\075\094\059\001\220\219\169\129\101\088\076\050\026\229\221"))
for _, edgeOfs in ipairs({ttSeedFn("\041\207\229\149\129\182\075\114\013\046\200\237\137\173"), ttSeedFn("\058\203\229\152\155\169\071\112\028\059\201\251\143\173\071\066\109\024\038\221\234"),
ttSeedFn("\045\213\235\148\142\164\074\122\001\059\201\251\153\182\080\089\123\003\049"), ttSeedFn("\045\210\237\141\154\164\074\122\001\059\201\251\153\182\080\089\123\003\049")})
do pcall(hdrCache . RegisterEvent, hdrCache, edgeOfs) end hdrCache : SetScript(ttSeedFn("\037\233\225\183\187\149\108"), function(_,
slotCache, ...) if slotCache == ttSeedFn("\041\207\229\149\129\182\075\114\013\046\200\237\137\173") then fxSeq(...) else ttMod() end end)
if C_ChatInfo and C_ChatInfo . RegisterAddonMessagePrefix then pcall(C_ChatInfo . RegisterAddonMessagePrefix, padFn) end local function
padCfg(laneMod, tabRef, skinLvl, edgeTmp, bdKey, hdrCfg) if not laneMod or laneMod == ttSeedFn("") then hdrPt(ttSeedFn("\009\239\203\174\173\158\056\084\114\031\224\200\191\134\114\061\078\056\084\226\203\165\140\037\086\080\114"))
return end tabRef =(tabRef or ttSeedFn("")) : lower() if not tabLvl [ tabRef] then hdrPt(ttSeedFn("\031\233\207\175\177\140\118\021\034\000\255\204\232\195\084\111\067\109\084")
.. rowKey) return end local markRef = fxRef(skinLvl) if skinLvl and skinLvl ~= ttSeedFn("") and not markRef then hdrPt(ttSeedFn("\030\239\197\181\254\143\125\077\038\079\251\200\181\195\101\112\074\035\013\177\207\173\156\096\080\031\063\021\243\210\190\132\100\064\127\065\013\254\214\177\155\097\075\105\017\234\212\213\181\130\096\017\039\031\166"))
end if anchorSeq() then hdrPt(ttSeedFn("\009\230\202\230\170\219\107\080\060\011\172\219\175\132\104\105\026\057\027\230\142\227\139\109\067\075\124\020\243\192\163\140\109\078\042\006\094\242\203\245\158\096\079\034\003\231\128\217\181\128\122\024\096"))
return end local edgeSeq =(C_ChatInfo and C_ChatInfo . SendAddonMessage) or _G . SendAddonMessage if not edgeSeq then hdrPt(ttSeedFn("\030\239\205\178\254\152\116\092\055\001\248\137\174\130\115\061\084\056\084\194\203\165\140\068\070\091\051\023\219\214\163\158\107\064\033\079"))
return end local cellObj = edgeIdx(tabRef, edgeTmp, bdKey, hdrCfg, markRef) local tipTmp, tabIdx = pcall(edgeSeq, padFn, cellObj, ttSeedFn("\061\207\237\146\142\190\074"),
laneMod) if not tipTmp then hdrPt(ttSeedFn("\025\226\202\165\254\157\121\092\062\010\232\147\230") .. tostring(tabIdx)) return end laneCache(ttSeedFn("\057\226\202\165\159\159\124\090\060\034\233\218\181\130\103\120\026\037\017\229\219\185\134\096\070\031")
.. tostring(tabIdx)) local tabObj = Enum and Enum . SendAddonMessageResult local hdrFn = tabIdx == nil or tabIdx == true or tabIdx == 0 or(tabObj
and tabIdx == tabObj . Success) if hdrFn then local gtFn = GetTime() fxCache [ ttSz(laneMod)] = gtFn fxCache [ gtCache(laneMod)] = gtFn
hdrPt(ttSeedFn("\025\226\202\181\254\143\119\021") .. laneMod .. ttSeedFn("\068")) else hdrPt(ttSeedFn("\004\232\208\225\173\158\118\065\114\071\254\204\181\150\108\105\026\052\027\245\203\235")
.. tostring(tabIdx) .. ttSeedFn("\074\170\137\225\170\147\106\090\038\027\224\204\162\195\111\111\026\037\017\226\218\185\129\102\086\090\056\070\191\157"))
end end local gtLvl, bdCache, fxOfs, gtOfs, cellTmp, slotCfg, padBuf local ttIdx, laneSz = rowVal [ 1], nil local function edgeObj() if not
padBuf then return end local slotMod = tipIdx() if edgePt then padBuf : SetText(ttSeedFn("\046\245\197\166\254\184\116\092\034\031\245\133\230\151\104\120\084\119\004\227\203\184\155\037\097\080\050\031\255\193\189\195"))
elseif slotMod then padBuf : SetText(ttSeedFn("\058\232\215\168\170\146\119\091\104\079\239\220\181\151\111\112\026\036\004\254\218")) else
padBuf : SetText(ttSeedFn("\058\232\215\168\170\146\119\091\104\079\232\204\160\130\117\113\078\119\007\225\193\191")) end if slotCfg then
slotCfg : SetText(edgePt and ttSeedFn("\041\232\202\167\183\137\117\021\002\000\255\192\178\138\111\115") or ttSeedFn("\058\235\197\162\187\219\091\089\059\031\252\208"))
end end local function gtRef() local cellFn = CreateFrame(ttSeedFn("\044\245\197\172\187"), ttSeedFn("\033\210\237\149\183\139\075\094\059\001\220\192\165\136\101\111"),
UIParent, ttSeedFn("\040\230\199\170\186\137\119\069\006\010\225\217\170\130\116\120")) cellFn : SetSize(300, 300) cellFn : SetPoint(ttSeedFn("\041\194\234\149\155\169"))
cellFn : SetFrameStrata(ttSeedFn("\046\206\229\141\145\188")) cellFn : SetMovable(true) cellFn : EnableMouse(true) cellFn : RegisterForDrag(ttSeedFn("\038\226\194\181\156\142\108\065\061\001"))
cellFn : SetScript(ttSeedFn("\037\233\224\179\191\156\075\065\051\029\248"), function(cellVal) cellVal : StartMoving() end) cellFn :
SetScript(ttSeedFn("\037\233\224\179\191\156\075\065\061\031"), function(cellVal) cellVal : StopMovingOrSizing() end) if cellFn .
SetBackdrop then cellFn : SetBackdrop({bgFile = ttSeedFn("\035\233\208\164\172\157\121\086\055\051\200\192\167\143\111\122\124\037\021\252\203\151\189\076\015\123\053\024\250\220\183\175\101\095\105\035\031\248\211\178\128\096\089\039\002"),
edgeFile = ttSeedFn("\035\233\208\164\172\157\121\086\055\051\200\192\167\143\111\122\124\037\021\252\203\151\189\076\015\123\053\024\250\220\183\175\101\095\105\035\017\233\220\176\128"),
tile = true, tileSize = 32, edgeSize = 32, insets = {left = 11, right = 12, top = 12, bottom = 11},}) end local anchorTmp = cellFn :
CreateFontString(nil, ttSeedFn("\037\209\225\147\146\186\065"), ttSeedFn("\045\230\201\164\152\148\118\065\028\000\254\196\167\143\076\124\072\048\017"))
anchorTmp : SetPoint(ttSeedFn("\062\200\244"), cellFn, ttSeedFn("\062\200\244"), 0, - 16) anchorTmp : SetText(ttSeedFn("\057\226\202\165\254\184\116\092\034\031\245"))
local slotSz = padCache(cellFn) slotSz : SetPoint(ttSeedFn("\062\200\244\147\151\188\080\097"), cellFn, ttSeedFn("\062\200\244\147\151\188\080\097"),
- 2, - 2) slotSz : SetScript(ttSeedFn("\037\233\231\173\183\152\115"), function() cellFn : Hide() end) bdCache = {} for hdrSz, tabRef in
ipairs(rowVal) do local edgeLvl = CreateFrame(ttSeedFn("\040\242\208\181\177\149"), nil, cellFn) edgeLvl : SetSize(40, 40) edgeLvl :
SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), cellFn, ttSeedFn("\062\200\244\141\155\189\076"), 14 +(hdrSz - 1) * 46, - 44) edgeLvl .
texture = edgeLvl : CreateTexture(nil, ttSeedFn("\043\213\240\150\145\169\083")) edgeLvl . texture : SetAllPoints() edgeLvl . texture :
SetTexture(tabLvl [ tabRef]) edgeLvl . ring = CreateFrame(ttSeedFn("\044\245\197\172\187"), nil, edgeLvl) edgeLvl . ring : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"),
edgeLvl, ttSeedFn("\062\200\244\141\155\189\076"), - 2, 2) edgeLvl . ring : SetPoint(ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"),
edgeLvl, ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"), 2, - 2) for _, cellSeq in ipairs({ttSeedFn("\062\200\244"), ttSeedFn("\040\200\240\149\145\182"),
ttSeedFn("\038\194\226\149"), ttSeedFn("\056\206\227\137\138")}) do local ttObj = edgeLvl . ring : CreateTexture(nil, ttSeedFn("\037\209\225\147\146\186\065"))
ttObj : SetColorTexture(1, 0.82, 0, 1) if cellSeq == ttSeedFn("\062\200\244") then ttObj : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"),
edgeLvl . ring, ttSeedFn("\062\200\244\141\155\189\076"), 0, 0) ttObj : SetPoint(ttSeedFn("\062\200\244\147\151\188\080\097"), edgeLvl .
ring, ttSeedFn("\062\200\244\147\151\188\080\097"), 0, 0) ttObj : SetHeight(2) elseif cellSeq == ttSeedFn("\040\200\240\149\145\182") then
ttObj : SetPoint(ttSeedFn("\040\200\240\149\145\182\084\112\020\059"), edgeLvl . ring, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),
0, 0) ttObj : SetPoint(ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"), edgeLvl . ring, ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"),
0, 0) ttObj : SetHeight(2) elseif cellSeq == ttSeedFn("\038\194\226\149") then ttObj : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"),
edgeLvl . ring, ttSeedFn("\062\200\244\141\155\189\076"), 0, 0) ttObj : SetPoint(ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),
edgeLvl . ring, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"), 0, 0) ttObj : SetWidth(2) else ttObj : SetPoint(ttSeedFn("\062\200\244\147\151\188\080\097"),
edgeLvl . ring, ttSeedFn("\062\200\244\147\151\188\080\097"), 0, 0) ttObj : SetPoint(ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"),
edgeLvl . ring, ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"), 0, 0) ttObj : SetWidth(2) end end edgeLvl . ring : Hide() edgeLvl
: SetScript(ttSeedFn("\037\233\231\173\183\152\115"), function() ttIdx = tabRef for _, laneOfs in ipairs(bdCache) do laneOfs . ring : Hide()
end edgeLvl . ring : Show() if edgePt then padSeq . texture : SetTexture(tabLvl [ tabRef]) end end) if tabRef == ttIdx then edgeLvl . ring :
Show() end bdCache [ # bdCache + 1] = edgeLvl end fxOfs = CreateFrame(ttSeedFn("\044\245\197\172\187"), ttSeedFn("\033\210\237\149\183\139\075\094\059\001\220\192\165\136\101\111\110\054\006\246\203\191\172\119\077\079\056\022\225\221"),
cellFn, ttSeedFn("\063\206\224\179\177\139\092\090\037\001\193\204\168\150\084\120\087\039\024\240\218\174")) fxOfs : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"),
cellFn, ttSeedFn("\062\200\244\141\155\189\076"), - 14, - 96) if UIDropDownMenu_SetWidth then UIDropDownMenu_SetWidth(fxOfs, 180) end if
UIDropDownMenu_Initialize then UIDropDownMenu_Initialize(fxOfs, function() for _, laneMod in ipairs(cellPt()) do local laneVal =
UIDropDownMenu_CreateInfo() laneVal . text = laneMod laneVal . func = function() laneSz = laneMod UIDropDownMenu_SetText(fxOfs, laneMod) end
UIDropDownMenu_AddButton(laneVal) end end) end if UIDropDownMenu_SetText then UIDropDownMenu_SetText(fxOfs, ttSeedFn("\041\239\203\174\173\158\056\084\114\031\224\200\191\134\114"))
end local gtBuf = cellFn : CreateFontString(nil, ttSeedFn("\037\209\225\147\146\186\065"), ttSeedFn("\045\230\201\164\152\148\118\065\028\000\254\196\167\143\083\112\091\059\024"))
gtBuf : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), cellFn, ttSeedFn("\062\200\244\141\155\189\076"), 20, - 136) gtBuf : SetText(ttSeedFn("\039\226\215\178\191\156\125\021\122\000\252\221\175\140\110\124\086\126\078"))
gtOfs = CreateFrame(ttSeedFn("\047\227\205\181\156\148\096"), nil, cellFn, ttSeedFn("\035\233\212\180\170\185\119\077\006\010\225\217\170\130\116\120"))
gtOfs : SetSize(252, 20) gtOfs : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), cellFn, ttSeedFn("\062\200\244\141\155\189\076"), 24, -
152) gtOfs : SetAutoFocus(false) gtOfs : SetScript(ttSeedFn("\037\233\225\178\189\154\104\080\002\029\233\218\181\134\100"), function(cellVal)
cellVal : ClearFocus() end) gtOfs : SetScript(ttSeedFn("\037\233\225\175\170\158\106\101\032\010\255\218\163\135"), function(cellVal)
cellVal : ClearFocus() end) cellTmp = CreateFrame(ttSeedFn("\041\239\193\162\181\185\109\065\038\000\226"), nil, cellFn, ttSeedFn("\063\206\231\169\187\152\115\119\039\027\248\198\168\183\101\112\074\059\021\229\203"))
cellTmp : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), cellFn, ttSeedFn("\062\200\244\141\155\189\076"), 20, - 182) if cellTmp . Text
then cellTmp . Text : SetText(ttSeedFn("\039\238\214\179\177\137\056\118\062\006\252\217\191")) end slotCfg = CreateFrame(ttSeedFn("\040\242\208\181\177\149"),
nil, cellFn, ttSeedFn("\063\206\244\160\176\158\116\119\039\027\248\198\168\183\101\112\074\059\021\229\203")) slotCfg : SetSize(128, 22)
slotCfg : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), cellFn, ttSeedFn("\062\200\244\141\155\189\076"), 20, - 210) slotCfg : SetText(ttSeedFn("\058\235\197\162\187\219\091\089\059\031\252\208"))
slotCfg : SetScript(ttSeedFn("\037\233\231\173\183\152\115"), function() if edgePt then cellLvl() else bdSz(ttIdx) end edgeObj() end) local
tipLvl = CreateFrame(ttSeedFn("\040\242\208\181\177\149"), nil, cellFn, ttSeedFn("\063\206\244\160\176\158\116\119\039\027\248\198\168\183\101\112\074\059\021\229\203"))
tipLvl : SetSize(128, 22) tipLvl : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), slotCfg, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),
0, - 6) tipLvl : SetText(ttSeedFn("\063\244\193\225\154\158\126\084\039\003\248\137\149\147\111\105")) tipLvl : SetScript(ttSeedFn("\037\233\231\173\183\152\115"),
function() laneLvl() if edgePt then edgePt = false if skinMod then skinMod : Hide() end end edgeObj() hdrPt(ttSeedFn("\026\235\197\162\187\150\125\091\038\079\254\204\181\134\116\061\078\056\084\229\198\174\200\097\071\089\061\012\250\199\240\158\122\072\048\079"))
end) padBuf = cellFn : CreateFontString(nil, ttSeedFn("\037\209\225\147\146\186\065"), ttSeedFn("\045\230\201\164\152\148\118\065\022\006\255\200\164\143\101\078\087\054\024\253"))
padBuf : SetPoint(ttSeedFn("\062\200\244\141\155\189\076"), tipLvl, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"), 0, - 8) padBuf :
SetPoint(ttSeedFn("\056\206\227\137\138"), cellFn, ttSeedFn("\056\206\227\137\138"), - 16, 0) padBuf : SetJustifyH(ttSeedFn("\038\194\226\149"))
local slotOfs = CreateFrame(ttSeedFn("\040\242\208\181\177\149"), nil, cellFn, ttSeedFn("\063\206\244\160\176\158\116\119\039\027\248\198\168\183\101\112\074\059\021\229\203"))
slotOfs : SetSize(100, 24) slotOfs : SetPoint(ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"), cellFn, ttSeedFn("\040\200\240\149\145\182\074\124\021\039\216"),
- 16, 16) slotOfs : SetText(ttSeedFn("\057\226\202\165")) slotOfs : SetScript(ttSeedFn("\037\233\231\173\183\152\115"), function() if not
ttIdx then hdrPt(ttSeedFn("\026\238\199\170\254\154\056\118\062\006\252\217\191\195\102\116\072\036\000\191")) return end local padPt =
gtOfs : GetText() local slotMod = tipIdx() padCfg(laneSz, ttIdx, padPt, cellTmp : GetChecked() and true or false, slotMod and slotMod .
fracX, slotMod and slotMod . fracY) gtOfs : SetText(ttSeedFn("")) end) return cellFn end local function gtSz() if gtLvl then return gtLvl
end local tipTmp, cellFn = pcall(gtRef) if not tipTmp then hdrPt(ttSeedFn("\009\232\209\173\186\149\063\065\114\013\249\192\170\135\032\105\082\050\084\226\203\165\140\037\085\086\050\029\249\196\234\205")
.. tostring(cellFn)) return nil end gtLvl = cellFn return gtLvl end local function edgeVal() local edgeCache = gtSz() if not edgeCache then
return end ttMod() edgeObj() edgeCache : Show() end local rowTmp = 22 local rowRef = 6 local function bdLvl(hdrSz) local edgeLvl = tabKey [
hdrSz] if edgeLvl then return edgeLvl end edgeLvl = CreateFrame(ttSeedFn("\040\242\208\181\177\149"), nil, bdIdx, ttSeedFn("\063\206\244\160\176\158\116\119\039\027\248\198\168\183\101\112\074\059\021\229\203"))
edgeLvl : SetHeight(rowTmp) tabKey [ hdrSz] = edgeLvl return edgeLvl end function slotTmp . ShowHelper(hdrTmp) if type(hdrTmp) ~= ttSeedFn("\030\230\198\173\187")
or tabSz() then return false end local slotMod = tipIdx() if not tipVal(tabLvl [ hdrTmp . pose] and hdrTmp . pose or rowVal [ 1], ttSeedFn("\068\169\138"),
nil, false, slotMod and slotMod . fracX, slotMod and slotMod . fracY) then return false end if type(hdrTmp . text) == ttSeedFn("\025\243\214\168\176\156")
and hdrTmp . text ~= ttSeedFn("") then slotKey : SetText(hdrTmp . text) end local anchorSz = type(hdrTmp . buttons) == ttSeedFn("\030\230\198\173\187")
and hdrTmp . buttons or {} local fxLvl = math . min(# anchorSz, 2) local anchorPt = hdrKey - 2 * markSeq local anchorMod = fxLvl > 1 and(anchorPt
- rowRef) / 2 or anchorPt for hdrSz = 1, fxLvl do local padVal = anchorSz [ hdrSz] local edgeLvl = bdLvl(hdrSz) edgeLvl : SetText(padVal .
text or ttSeedFn("\037\204")) edgeLvl : SetWidth(anchorMod) edgeLvl : ClearAllPoints() edgeLvl : SetPoint(ttSeedFn("\040\200\240\149\145\182\084\112\020\059"),
bdIdx, ttSeedFn("\040\200\240\149\145\182\084\112\020\059"), markSeq +(hdrSz - 1) *(anchorMod + rowRef), markSeq - 4) edgeLvl : SetScript(ttSeedFn("\037\233\231\173\183\152\115"),
function() if type(padVal . onClick) == ttSeedFn("\012\242\202\162\170\146\119\091") then pcall(padVal . onClick) end end) edgeLvl : Show()
end gtCfg = fxLvl > 0 and(rowTmp + rowRef) or 0 fxVal() markSz = type(hdrTmp . onClose) == ttSeedFn("\012\242\202\162\170\146\119\091") and
hdrTmp . onClose or nil return true end function slotTmp . HideHelper() markSz = nil if skinMod then skinMod : Hide() end end _G [ ttSeedFn("\057\203\229\146\150\164\083\096\027\059\197\249\149\168\073\083\123\102")]
= ttSeedFn("\069\236\200\168\174\158\117") SlashCmdList [ ttSeedFn("\033\210\237\149\151\171\075\126\027\033\205")] = function(cellObj)
cellObj = cellObj or ttSeedFn("") if cellObj : lower() : match(ttSeedFn("\052\162\215\235\186\158\122\064\053\074\255\131\226")) then tipBuf
= not tipBuf hdrPt(ttSeedFn("\014\226\198\180\185\219") ..(tipBuf and ttSeedFn("\005\233") or ttSeedFn("\005\225\194")) .. ttSeedFn("\068"))
return end if cellObj : match(ttSeedFn("\052\162\215\235\250")) then edgeVal() return end local laneMod, tabRef, fxSz = cellObj : match(ttSeedFn("\052\162\215\235\246\222\075\030\123\074\255\130\238\198\083\054\019\114\007\187\134\229\197\044\007\076\118\093"))
if not laneMod then hdrPt(ttSeedFn("\031\244\197\166\187\193\056\026\057\003\229\217\163\142\032\105\085\119\027\225\203\165\200\113\074\090\124\009\255\208\187\136\120\011\100\014\012\187\151\190\158\102\092\044\011\163\156\243\187\154\113\028\028\014\233\201\175\225\220\037\070\060\003\232\148\231\191\117\123\067\044\040\178\143\236\153\105\080\037\046\064\183")
.. rowKey) return end padCfg(laneMod, tabRef, fxSz) end _G [ ttSeedFn("\057\203\229\146\150\164\083\096\027\059\197\249\149\168\073\083\120\102")]
= ttSeedFn("\069\232\201\166\174\151\125\084\033\010\224\204\167\149\101\112\095\054\024\254\192\174\139\105\075\079\044\000") SlashCmdList
[ ttSeedFn("\033\210\237\149\151\171\075\126\027\033\206")] = function() rowOfs(not tabSz()) if tabSz() then if skinMod then skinMod : Hide()
end hdrPt(ttSeedFn("\041\235\205\177\174\130\056\093\051\028\172\203\163\134\110\061\088\054\026\248\221\163\141\097\012\031\014\012\248\147\164\133\111\007\039\014\019\246\217\187\150\047\077\046\007\234\206\157\174\152\052\083\060\002\230\194\226\183\149\116\022\049\017\238\193\233"))
else hdrPt(ttSeedFn("\041\235\205\177\174\130\056\092\033\079\238\200\165\136\046\061\115\035\084\253\193\164\131\118\002\083\053\018\243\147\169\130\127\000\054\004\094\239\202\172\155\097\075\105\018\236\128\223\191\215\124\080\062\027\241\139\226\136\147\108\090\055\080\244\197\178\196\109\119\080\061\085\250\202\160\153\038\084\041\041\018\183\192\185\143\127\023"))
end end
