local addonName, KUI = ...

local PATCH_NOTES = {
	{
		version = "1.0.381",
		sections = {
			{ title = "Changes", items = {
				"K-Market: for a stack in your bags, bank, mail or a trade, the K-Market Value in its tooltip is now the price of the whole stack, with the price of one item on an Each line under it.",
				"Kill List: battlegrounds and arenas no longer count towards your wins and losses against enemy players. Enemies you meet there are still remembered as seen.",
				"Kill List: no sounds in battlegrounds and arenas. Someone on the kill list still gets the warning banner and the line in chat.",
				"The Kill List, Blacklist and Recent Allies lines are no longer in the game's right-click menu on players: use /kos add, /kos guild, /kos black or the Kill List window (/kos) instead.",
			} },
			{ title = "Fixed", items = {
				"Chat: the Up arrow brings back what you sent again. Commands the game protects, like /target and /cast, are skipped, so they're never blocked: type those again.",
				"Opening the emoji picker during combat no longer shows an error.",
				"Closing the chat box in dungeons no longer shows an error.",
				"Reporting a player during combat no longer shows an error from the chat window.",
				"Right-clicking an enemy player's portrait in a battleground no longer shows an error.",
				"Kill List: the Horde Scum Nearby window no longer gets stuck to your mouse when combat starts while you're moving it.",
			} },
		},
	},
	{
		version = "1.0.380",
		sections = {
			{ title = "New", items = {
				"Copy boxes (the problem report link, chat links, Wowhead links and others) can't be changed by accident: typing, pasting or Ctrl+X puts the text back, and links always copy whole.",
				"Reset all instances: in a group, the result (reset, or players still inside) now goes to party or raid chat too, so everyone knows.",
			} },
			{ title = "Changes", items = {
				"Group Finder auto refresh keeps up better: letting go of a key, clicking, turning the camera and scrolling the list now count, and new groups still come in with your pointer on the list.",
				"The prompt that offers to send a problem report is shorter.",
			} },
			{ title = "Fixed", items = {
				"Opening the Guild window with window dragging turned on no longer shows an error.",
			} },
		},
	},
	{
		version = "1.0.379",
		sections = {
			{ title = "New", items = {
				"Reset all instances now tells you in chat whether it worked: the instance was reset, players are still inside, or there was nothing to reset.",
			} },
		},
	},
	{
		version = "1.0.378",
		sections = {
			{ title = "New", items = {
				"Group Finder: the list looks for new groups by itself while it's open, about every 5 seconds as you move, cast or type. New groups glow gold for a moment, the group you picked stays picked, and a line under the filters shows when it last updated. /kui lfgauto off turns it off.",
				"Group Finder: hold Shift and left-click a player to invite them straight away.",
			} },
		},
	},
	{
		version = "1.0.377",
		sections = {
			{ title = "Changes", items = {
				"Problem reports now include your character name, so we can follow up with you in game. Your realm, guild and zone are still left out.",
			} },
		},
	},
	{
		version = "1.0.376",
		sections = {
			{ title = "Fixed", items = {
				"Group Finder: the Tank, Healer and DPS lists and each player's zone show again.",
			} },
		},
	},
	{
		version = "1.0.375",
		sections = {
			{ title = "New", items = {
				"Hermes is built in: type /cf to say something the other faction can read (/ycf yells it). Hermes is by Meli, used with thanks. If you have Hermes installed on its own, it keeps doing the job.",
			} },
			{ title = "Fixed", items = {
				"Group Finder: no more error in a party during combat, and searches no longer get stopped after using it.",
			} },
		},
	},
	{
		version = "1.0.373",
		sections = {
			{ title = "New", items = {
				"When K-UI runs into a problem, a helper pops up (out of combat) and offers to report it. It gives you a link to copy into your web browser; the page shows what will be sent, and one click sends it. No account is needed, and no character, realm or guild names are included.",
				"/kui report reports the latest problem at any time, and 'Ask me to report K-UI errors' under User Interface turns the pop-up off.",
			} },
		},
	},
	{
		version = "1.0.372",
		sections = {
			{ title = "Changes", items = {
				"Guildmates in your party or raid no longer get a guild map dot: the game's own group markers follow them more closely. Everyone else in the guild still shows as before.",
			} },
		},
	},
	{
		version = "1.0.371",
		sections = {
			{ title = "New", items = {
				"Guildmates on your map: guild members who run K-UI or the BH&G Kill List show as class-coloured dots on the world map and minimap, updated once a second, and they see you. It works with OpenMap's map, and guildmates who use Zmap see you and show on yours.",
				"Nothing is shared inside dungeons, raids, battlegrounds or arenas.",
				"Turn it off in the options (Show guildmates on the map) or with /gmap off; /gmap status shows who is sharing.",
			} },
		},
	},
	{
		version = "1.0.370",
		sections = {
			{ title = "New", items = {
				"K-Lift (type /kl), a quiet DPS coach. It notes the buttons you press in each fight and, once the fight ends, your damage from each spell. Its window compares the fight with your own best and usual fights of the same kind, shows your pauses, time at full energy and opening moves, and gives up to three tips with how much DPS each is worth. /kl off stops it recording.",
				"K-Lift's Lab (type /kl lab A, then /kl lab B): try two ways of playing on a target dummy and K-Lift tells you which one does more damage, and whether the difference is real or just luck.",
				"/kl sim works out which rotation and opener do the most damage for your character as it is right now, at fight lengths from 15 seconds to 2 minutes (/kl sim trash for open-world mobs). Rogues first; more classes are coming.",
				"/kos me shows your full name as the guild sees it, /kos surname <name> looks up someone's surname (with no name, your target's), and /kos surnames lists every guildmate's full name the Kill List knows.",
			} },
			{ title = "Fixed", items = {
				"Kill List: names show each player's real surname, without the server's code name or a stray \"Unknown\" on the end.",
			} },
		},
	},
	{
		version = "1.0.369",
		sections = {
			{ title = "New", items = {
				"K-Market shares auction prices with your guild: when one guildmate runs the K-Market Prices app, everyone in the guild using K-UI gets the same prices a few minutes later, no app needed. It is on by default; /km prices share off turns it off, and /km prices says where your prices came from.",
			} },
			{ title = "Changes", items = {
				"The K-Market Prices app now keeps its prices inside the K-UI folder, so it no longer needs its own separate addon (update the app to 0.3.0; it removes the old one).",
			} },
		},
	},
	{
		version = "1.0.368",
		sections = {
			{ title = "New", items = {
				"K-Market (button in the settings): a gold graph, item groups, mailing groups to your bank alt or crafters, quick listing from the Sell tab at the going price (no undercutting), cancelling auctions with a cheaper one up, and its own mailbox window.",
				"K-Market sorts your items into ready-made groups (crafting reagents by profession, cloth, bind-on-equip gear, potions) and shows what is profitable to craft beside the profession window.",
				"K-Market has a short tutorial with pictures (press Tutorial at the top of its window) that ends on a set-up checklist, and small tips point at the right button the first time you use the mailbox and the Auction House.",
				"Hovering K-Market's Total Gold lists the gold on each of your characters.",
				"K-Market's operation settings each say what they do, with an example of what to type and what 0 means. Auctioning operations have a Recommended prices button (minimum 80% of market, normal at market, maximum double), and warn you when the minimum is 0.",
				"K-Market's Auction House panel shows the value of your auctions still up and of those sold and waiting in the mail.",
				"K-Market reads hourly auction prices from the free K-Market Prices app (github.com/Emu-Soft/K-Market-Prices): item tooltips show its K-Market Value, the newest auction price, with how long ago it was updated (green when fresh, red once a day old), and post prices can follow the market, for example 90% market. Type /km prices to see how fresh they are.",
				"The Auction House, Guild and Looking For Group windows can be dragged with Global Dragging, each keeping its own spot.",
			} },
			{ title = "Fixed", items = {
				"Kill on Sight: the Horde Scum Nearby window is back to its old width and only grows wider when a long name needs the room.",
			} },
		},
	},
	{
		version = "1.0.359",
		sections = {
			{ title = "New", items = {
				"Kill on Sight: the guild Blacklist, for players on your own side to keep out of groups. Right-click a player to add them, or say yes when the addon offers after someone leaves your dungeon group. You're warned when one is in your group, invites you or talks in chat. Shared with the guild, no sounds.",
			} },
			{ title = "Changed", items = {
				"Kill on Sight: players are shown by their full name and realm everywhere.",
			} },
		},
	},
	{
		version = "1.0.358",
		sections = {
			{ title = "New", items = {
				"Settings: an option to hide the red error text and its voice lines.",
			} },
			{ title = "Changed", items = {
				"Group Finder: the Tank, Healer and DPS lists are always on.",
			} },
		},
	},
	{
		version = "1.0.356",
		sections = {
			{ title = "New", items = {
				"Mail: the subject fills itself in from what you attach.",
			} },
		},
	},
	{
		version = "1.0.355",
		sections = {
			{ title = "New", items = {
				"Kill on Sight: whole guilds can go on the list.",
				"Kill on Sight: the list window shows the Kill List's version.",
			} },
		},
	},
	{
		version = "1.0.354",
		sections = {
			{ title = "Changed", items = {
				"Group Finder: players are listed under Tank, Healer and DPS.",
				"Kill on Sight: the nearby window hides in dungeons, raids and scenarios.",
			} },
		},
	},
	{
		version = "1.0.353",
		sections = {
			{ title = "Changed", items = {
				"Kill on Sight: no more sound when a guildmate spots someone on the list. You still get the chat line.",
			} },
		},
	},
	{
		version = "1.0.352",
		sections = {
			{ title = "Changed", items = {
				"Kained party: a member who is fighting now gets a thin red line with a soft red glow around it, instead of a hard red box.",
			} },
		},
	},
	{
		version = "1.0.351",
		sections = {
			{ title = "New", items = {
				"You'll get a heads-up when a newer K-UI is out.",
			} },
			{ title = "Changed", items = {
				"Quick Preset skips the RestedXP options if you don't have RestedXP.",
				"Contrast option is softer: 55% contrast, 45% brightness.",
			} },
		},
	},
	{
		version = "1.0.349",
		sections = {
			{ title = "Fixed", items = {
				"Kill on Sight: players on your own side can't be put on the kill list any more, from your target, the right-click menu, the nearby window or /kos add.",
				"Kill on Sight: someone on your side who is already on the list no longer sets off a warning. You get one note in chat on how to take them off.",
				"Kill on Sight: left-clicking a name in the Horde Scum Nearby window targets them, including players from elsewhere, now shown as \"Xal Thorn\" the way the game shows them.",
				"Kill on Sight: the Horde Scum Nearby window keeps its top edge where you put it and only grows downwards.",
			} },
		},
	},
	{
		version = "1.0.348",
		sections = {
			{ title = "Changed", items = {
				"Kill on Sight spots enemies sooner: nameplates now appear as far away as the game allows, and a new enemy is picked up the moment their nameplate shows. You can turn the longer range off in /kos options, and your own setting comes back.",
			} },
			{ title = "Fixed", items = {
				"Kill on Sight now shares the list with the guild on Forever: the game said messages were blocked when they weren't, so nothing was sent.",
				"K-Targeter sharing now works on Forever, for the same reason: it held on to what you'd learned instead of sharing it. Type /kt probe to see how sharing is going.",
			} },
		},
	},
	{
		version = "1.0.347",
		sections = {
			{ title = "New", items = {
				"Kill on Sight is built in: the BH&G Kill List. Type /kos for the guild's shared kill-on-sight list, the Recently Seen page with your wins and losses against every enemy you've met, and the Horde Scum Nearby window.",
				"Already using the standalone BH&G Kill List addon? K-UI takes over from it: your list, records and settings carry across, and the standalone addon stays quiet. Type /kos off to use the standalone addon instead.",
			} },
		},
	},
	{
		version = "1.0.346",
		sections = {
			{ title = "Fixed", items = {
				"A short debuff icon on an enemy's nameplate, like a stun, no longer hides behind the level number in the corner -- it now shows properly, sized to fit right there.",
			} },
		},
	},
	{
		version = "1.0.345",
		sections = {
			{ title = "Fixed", items = {
				"KUF: raid target markers now show on the player and target panels.",
			} },
		},
	},
	{
		version = "1.0.344",
		sections = {
			{ title = "Changed", items = {
				"The /kuf window wears the same art as the /kui settings: rounded corners, faded edges, the gold filigree in two corners, and the gem in the top-right to close it.",
			} },
		},
	},
	{
		version = "1.0.343",
		sections = {
			{ title = "New", items = {
				"Kained: set the width and height of each unit in /kuf (party sets all four members at once). Bars, portrait and text fit themselves to the new size, and Reset sizes and scales puts everything back. The /kuf menu is laid out as one table, a row per unit, with Party and Text options side by side underneath.",
				"Kained: each unit you tick to fade in /kuf gets its own Faded alpha slider, so your party can stay half-visible while your own panel disappears completely.",
				"Kained party, for healers: a member your heals can't reach fades with a grey wash over their bars (names and numbers stay readable on top), an offline member shows fully grey at full strength, and a member who is fighting gets a red edge and crossed swords in the corner, at full strength even while faded, so it's clear at a glance who's out of reach and who has pulled. Both can be switched off in /kuf.",
				"The font menus in /kuf show each choice in its own font, so you can see what you're getting before you pick it: each font, each of its styles, and each outline.",
			} },
			{ title = "Changed", items = {
				"Quick Preset now also sets the Kained options: no fading, full-strength party when faded, out-of-range and in-combat party looks on, party in a column, PT Sans Narrow Bold, and every unit at its standard size and scale.",
			} },
			{ title = "Fixed", items = {
				"Kained: units you tick to fade now fade out of combat once they're at full health and power.",
				"Kained fonts now change when you pick one in /kuf. The text always stayed in PT Sans Narrow before.",
				"/kuf opens on top of the /kui settings window instead of behind it.",
				"/kuf says when the unit panels are unlocked, because they stay fully shown while you move them and only fade once locked.",
			} },
		},
	},
	{
		version = "1.0.342",
		sections = {
			{ title = "New", items = {
				"Kained options: type /kuf (or press Kained options in /kui) for a menu of its own. Pick which units fade out of combat (yourself as before, and now your pet, target, focus, their targets and party too) and how much of them still shows when faded. Scale each one on its own, from half size to double. Stack your party side by side instead of in a column. Unlock, reset positions and reset scales are there too.",
				"Kained fonts: pick the text font in /kuf. PT Sans Narrow (the default), PT Sans and Roboto Condensed come with the addon in regular, bold, italic and bold italic where the font has them, along with the game's own Friz Quadrata, Arial Narrow, Morpheus and Skurri. An outline or thick outline can go around any of them. PT Sans is by ParaType under the SIL Open Font License, and Roboto Condensed is by Google under the Apache License 2.0; both licences are in the Media\\Fonts folder.",
				"Kained party: members out of reach of your heals fade, and a debuff your class can remove shows big beside that member, edged in its colour (poison green, magic blue and so on), so it's easy to spot and cleanse.",
				"Kained shows what a cast will do, like Blizzard's own bars: while you cast, the mana the spell will cost shows as a lighter stretch at the end of your mana bar, and heals on their way to you, your pet, your target, your focus or your party show as a green stretch past their health.",
				"GCDWatch watches enemy players only: NPCs and pets don't flash, and in dungeons and raids nothing does. Untick Players only in its settings to watch everything you can attack.",
				"Kills to level and quests to level: hold Shift over the XP bar under your portrait to see roughly how many more kills, or quest hand-ins, it takes to level, going by what your recent ones gave.",
				"Three new ready-made macros: Clamaclysm opens every kind of clam in your bags, one click at a time. MSO Template 1 and MSO Template 2 cast on whoever your mouse is over, then your target, then yourself: put your damage spell (1) or heal (2) where it says, and delete the /stopcasting line in the first if you don't want it.",
			} },
			{ title = "Changed", items = {
				"The preset button under the logo is now called Quick Preset. It sets every option to the author's settings in one click, now including the Kained style and where its pieces sit, where moved windows open, and the screenshot on level up. Its minimap, mail icon and day/night spots are updated too.",
				"The profile import button (under User Interface) now sets up the updated layout.",
				"Time to level is more accurate, most of all while questing: quest XP no longer makes it run long, it looks at your last 45 minutes instead of 30, and a break counts as 3 minutes at most, so coming back from one barely moves it.",
				"Kained: the XP bar under the portrait is now a third bar of your own, beside your portrait below health and power and drawn the same way (rested shows as a lighter stretch), and it fades with them. Your portrait runs the full height beside all three; with the XP bar off, health and power fill its room. You and your target are always the same height, so both sides stay even.",
				"Kained text is PT Sans Narrow Bold with a crisp shadow, sharp at small sizes (by ParaType, free under the SIL Open Font License, included in the Media\\Fonts folder). Names never run into the numbers beside them: anything too long ends in ... You and your target are a little wider to fit them.",
			} },
			{ title = "Fixed", items = {
				"Kained no longer sets off a stream of blocked-action warnings in combat (seen in BugSack). The game doesn't let addons rearrange these bars mid-fight, so a change to their layout (the XP bar switched on or off, a druid changing form) now waits until the fight ends, while the values keep updating live. Rogues and cat-form druids get their combo point row at the start of every fight, ready for the points.",
			} },
		},
	},
	{
		version = "1.0.330",
		sections = {
			{ title = "New", items = {
				"Style menu (in Settings, under the XP bar option): it picks the look of your portrait, pet, target, focus and party. Forever Launch is Blizzard's look, Forever Beta is the earlier look with thin bronze rings (it replaces the Restore old portrait art tick box), and Kained is new.",
				"Kained: a lite take on Shadowed Unit (SUF), set up the way it's used in the recommended setup. Compact dark bars with class-coloured health (others by whether they're friendly, neutral or hostile), portraits for you, your target and your party, health and power numbers with percentages, buffs and debuffs, raid marks, leader, PvP and ready-check icons, combo points for rogues and cat-form druids, and a druid's mana while shapeshifted. Your own bars fade away out of combat at full health and power and come back when you fight, cast, get hurt or pick a target. It covers you, your pet, your target and its target, your focus and its target, and your party (hidden in raids, where Blizzard's raid view stays). It has no options of its own.",
				"/kuf unlock lets you drag the Kained pieces (you, your pet, target, focus and party) anywhere, with the same grid and snapping as the other movable parts. The bars themselves show under the boxes while you arrange them, with you standing in for anyone who isn't there. Right-click one to put it back, /kuf lock when done, /kuf reset to put them all back. /kui unlock, /kui lock and /kui reset work too.",
				"Picking Kained works straight away (or once you're out of combat). Going back to Forever Launch or Beta asks for a /reload, and Kained stays until then. With Kained on, the XP bar under the portrait becomes a square strip right under your own bars, lined up with the portrait, in a thin grey edge so it still reads as a bar when it's empty. Names show in full, surnames included, with a soft shadow behind the text.",
			} },
		},
	},
	{
		version = "1.0.325",
		sections = {
			{ title = "New", items = {
				"GCDWatch (in Settings, under Nameplates): see what an enemy just did as an icon with its name beside their nameplate. Their spells show with a gold edge, buffs they just gained with a green edge, and in duels the debuffs they just put on you with a red edge, while a sweep counts down over the icon. There's also an optional bar for your target that you can place anywhere. The Settings button beside it opens all its options, and /kui gcdw lists its commands. Off unless you tick it; the recommended preset turns it on.",
				"GCDWatch is based on Forever GCD by Tarolg, used under its MIT license. If you have Forever GCD installed, it keeps doing the job and GCDWatch stays off, so nothing shows twice.",
			} },
		},
	},
	{
		version = "1.0.324",
		sections = {
			{ title = "New", items = {
				"Forever Beta (in Settings, the Style menu under the XP bar option): brings back the previous look of your portrait, your target and focus (and their target of target), and your party: thin bronze rings, names on a coloured band, health and power bars that fill their slots edge to edge (and run under the ring on your target), the black level disc and your faction crest in a small ring, and the old red glow in combat. Health and power numbers, heal predictions and right-click menus work as before.",
			} },
			{ title = "Changed", items = {
				"The XP bar under the portrait now reaches all the way to the portrait ring and follows its curve, instead of stopping short of it.",
				"The zone bar now shows Blizzard's own updated minimap header (zone name, clock, tracking and calendar) instead of our own dark bar. It stays wherever you've put it, and can still be dragged while the minimap elements are unlocked.",
			} },
		},
	},
	{
		version = "1.0.302",
		sections = {
			{ title = "New", items = {
				"Mercify listening-lobby codes pasted in chat (like [Mercify:BA78-1XDC]) show as a green link. Click it to copy just the code, ready to paste into Mercify.",
			} },
		},
	},
	{
		version = "1.0.301",
		sections = {
			{ title = "Fixed", items = {
				"Typing in chat no longer throws errors from Emoji.lua when chat is restricted.",
			} },
		},
	},
	{
		version = "1.0.300",
		sections = {
			{ title = "Changed", items = {
				"XP bar tooltip: the per-hour rates and the rested line now read in XP, e.g. \"34,560 XP\".",
			} },
		},
	},
	{
		version = "1.0.299",
		sections = {
			{ title = "Changed", items = {
				"Improved tooltips: now showing who a unit is targeting, their item level, and whether they're <AFK> or <DND>.",
			} },
		},
	},
	{
		version = "1.0.298",
		sections = {
			{ title = "Changed", items = {
				"The download now has the version number in its name, so WowUp shows which version you have.",
			} },
		},
	},
	{

		version = "1.0.297",
		sections = {
			{ title = "Fixed", items = {
				"Cast By: your own buffs keep showing your name after a /reload.",
			} },
		},
	},
	{
		version = "1.0.291",
		sections = {
			{ title = "Fixed", items = {
				"Names with accented letters, like Bóbsson, now show properly in /kui snapshot instead of as question marks.",
				"Long Recent Allies notes, error reports and links no longer cut an accented letter in half.",
				"Wowhead search and K-Targeter's suggestions treat accented capitals and small letters the same (É and é).",
				"Copy chat: a message whose colour never ends no longer turns every line after it the same colour.",
			} },
		},
	},
	{
		version = "1.0.286",
		sections = {
			{ title = "Changed", items = {
				"The guild inviter starter macro is now called Guild Inviter. If you already have it under its old name, it keeps working; delete it and type /kui installmacros to get the new one.",
			} },
		},
	},
	{
		version = "1.0.285",
		sections = {
			{ title = "Changed", items = {
				"K-UI: Forever can be installed and kept up to date with WowUp, straight from its GitHub page, without a compatibility warning.",
			} },
		},
	},
	{
		version = "1.0.284",
		sections = {
			{ title = "Changed", items = {
				"New versions of K-UI: Forever are now published on GitHub, each with its own download and a list of what's changed.",
			} },
		},
	},
	{
		version = "1.0.283",
		sections = {
			{ title = "New", items = {
				"Easier bug reports: the addon now keeps a note of any errors it runs into, and /kui snapshot includes them, along with your game version, where you are and which other addons you're running. If something goes wrong, type /kui snapshot, copy what it shows and send it. No extra addon needed.",
				"/kui clearerrors empties that list once you've sent it.",
			} },
		},
	},
	{
		version = "1.0.277",
		sections = {
			{ title = "New", items = {
				"Wowhead search: hover an item, spell or quest and press Ctrl+Shift+W to get a Wowhead search link for it, ready to copy. You can change the key under Key Bindings > AddOns > K-UI: Forever.",
			} },
		},
	},
	{
		version = "1.0.271",
		sections = {
			{ title = "Fixed", items = {
				"Cast By no longer forgets who buffed you when you take a boat, zeppelin or anything else with a loading screen.",
			} },
		},
	},
	{
		version = "1.0.270",
		sections = {
			{ title = "Fixed", items = {
				"Cast By keeps showing who buffed you after they've gone out of range, and when they refresh the buff.",
			} },
		},
	},
	{
		version = "1.0.269",
		sections = {
			{ title = "New", items = {
				"Type /kui help to see a list of every command and what it does.",
			} },
			{ title = "Changed", items = {
				"Behind-the-scenes troubleshooting commands are now hidden, so the list of commands is short and clear.",
			} },
		},
	},
	{
		version = "1.0.268",
		sections = {
			{ title = "Fixed", items = {
				"Cast By: buffs from players outside your group now show who cast them, even if you hover over the buff after they've moved on.",
			} },
		},
	},
	{
		version = "1.0.266",
		sections = {
			{ title = "New", items = {
				"Quest items sparkle: things you need for a quest, like items to pick up or objects to click, now sparkle so they're easy to spot. This is always on.",
				"To make the sparkle show, the glowing outline the game draws around creatures and objects when you hover over them is switched off.",
			} },
		},
	},
	{
		version = "1.0.265",
		sections = {
			{ title = "New", items = {
				"The addon has its own icon in the game's AddOns list, and appears there as \"K-UI: Forever\" in the K-Mods group.",
			} },
		},
	},
	{
		version = "1.0.264",
		sections = {
			{ title = "Changed", items = {
				"The patch notes now say which version each change arrived in.",
			} },
		},
	},
	{
		version = "1.0.263",
		sections = {
			{ title = "New", items = {
				"Screenshot on level up: tick it in the User Interface section and the game takes a screenshot a moment after you level up, so you've got a picture of every milestone. They're saved to your World of Warcraft Screenshots folder.",
			} },
		},
	},
	{
		version = "1.0.262",
		sections = {
			{ title = "Improved", items = {
				"The XP bar's tooltip now opens from the left end of the bar, and the bar is easier to hover over.",
			} },
		},
	},
	{
		version = "1.0.261",
		sections = {
			{ title = "Improved", items = {
				"Smarter XP per hour: hold Shift over the XP bar under your portrait to see four numbers: your XP per hour while killing, your XP per hour including the time spent travelling between areas, the XP you're getting from quests, and an overall estimate that your time to level is based on.",
				"It now looks at your last 30 minutes rather than your whole session, so it catches up quickly when you change what you're doing.",
				"Quest hand-ins no longer make it jump: their XP is spread out over half an hour instead of counting as one huge burst.",
				"Breaks of more than 5 minutes barely count, so stepping away doesn't wreck the estimate.",
				"The estimate leans towards your real pace, travel included, so your time to level is closer to what actually happens.",
				"The tooltip also shows how much of this session's XP came from quests.",
			} },
		},
	},
	{
		version = "1.0.260",
		sections = {
			{ title = "Changed", items = {
				"\"Unlock minimap elements\" now starts switched off on a new character, like every other option.",
			} },
		},
	},
	{
		version = "1.0.256",
		sections = {
			{ title = "Changed", items = {
				"The patch notes now open from the blue gem in the bottom-left corner of the settings. It lights up when you hover over it.",
			} },
		},
	},
	{
		version = "1.0.255",
		sections = {
			{ title = "New", items = {
				"Patch notes: a window listing what's changed in each version.",
				"Version number: the settings show which version you're running, in the bottom-right corner.",
			} },
		},
	},
	{
		version = "1.0.254",
		sections = {
			{ title = "New", items = {
				"Notes on Recent Allies: right-click someone in the Recent Allies list and choose \"Set Note\". Your note shows when you hover over them, and all your characters can see it.",
				"The Social window (friends and Recent Allies) can now be dragged around when \"Enable Global Dragging\" is on.",
			} },
		},
	},
	{
		version = "1.0.251",
		sections = {
			{ title = "New", items = {
				"Movable social button: tick \"Unlock Social Button\" in the Chat section, then drag the friends button above your chat anywhere you like. Friend pop-ups follow it. Use \"Reset social button position\" to put it back.",
			} },
		},
	},
	{
		version = "1.0.247",
		sections = {
			{ title = "Fixed", items = {
				"Bag icon: the backpack icon no longer shrinks or disappears after looting or selling.",
			} },
		},
	},
	{
		version = "1.0.243",
		sections = {
			{ title = "Settings window", items = {
				"A fresh look: the border is gone, with decorative filigree in two corners and softly rounded edges on the others.",
				"The blue gem in the top-right corner is now the close button. It lights up when you hover over it. Esc still closes the window too.",
			} },
		},
	},
	{
		version = "1.0.239",
		sections = {
			{ title = "Settings window", items = {
				"Tidier layout: the columns sit closer together and nothing runs off the right-hand edge.",
			} },
		},
	},
	{
		version = "1.0.238",
		sections = {
			{ title = "Changed", items = {
				"Square minimap: the hidden box of addon minimap buttons (right-click the minimap) now only comes with \"Square Minimap\", not with \"Detach minimap elements\".",
				"Help icons now only appear where they tell you something the option's name doesn't.",
			} },
		},
	},
	{
		version = "1.0.237",
		sections = {
			{ title = "Fixed", items = {
				"Chat in dungeons: chat no longer stops showing messages during fights in dungeons. Chat extras (coloured timestamps, short channel names like [1], clickable web links and emoji) now pause inside dungeons and raids, and come back as soon as you leave.",
			} },
		},
	},
	{
		version = "1.0.235",
		sections = {
			{ title = "Settings window", items = {
				"The weather and zoom sliders show their current value on its own line.",
			} },
		},
	},
	{
		version = "1.0.234",
		sections = {
			{ title = "Settings window", items = {
				"The grey help text under options has been replaced by small \"i\" icons. Hover over one to read what that option does.",
			} },
		},
	},
	{
		version = "1.0.232",
		sections = {
			{ title = "New", items = {
				"XP per hour: hover over the XP bar under your portrait and hold Shift to see how much XP you're earning per hour, how long until you level, and how much you've earned this session. Type /kui xpreset to start counting again (handy after a break).",
			} },
		},
	},
	{
		version = "1.0.229",
		sections = {
			{ title = "Improved", items = {
				"Class trainers: with \"Grow right\" tooltips on, a skill's details only pop up when you hover over its icon, so they no longer cover the list while you read it.",
			} },
		},
	},
	{
		version = "1.0.215",
		sections = {
			{ title = "Fixed", items = {
				"The weather and zoom slider handles no longer slip off the end of their bar after a reload.",
			} },
		},
	},
	{
		version = "1.0.213",
		sections = {
			{ title = "Fixed", items = {
				"Turning every minimap option off gives you Blizzard's normal minimap back, exactly as it was.",
			} },
		},
	},
	{
		version = "1.0.207",
		sections = {
			{ title = "Settings window", items = {
				"\"Snap to elements\" moved to the top-right corner of the settings.",
			} },
		},
	},
	{
		version = "1.0.206",
		sections = {
			{ title = "New", items = {
				"Addon minimap buttons are tidied into a box: right-click the minimap to open it. It opens beside the minimap's bottom-left corner.",
			} },
		},
	},
	{
		version = "1.0.204",
		sections = {
			{ title = "Fixed", items = {
				"The loot window no longer flashes up empty before it fills.",
			} },
		},
	},
	{
		version = "1.0.199",
		sections = {
			{ title = "Changed", items = {
				"The mail icon keeps its own spot on screen instead of moving with the zone bar.",
			} },
		},
	},
	{
		version = "1.0.198",
		sections = {
			{ title = "Fixed", items = {
				"Opening the Spellbook with Global Dragging on no longer causes an error, and micro menu changes made in combat wait until the fight ends.",
			} },
		},
	},
	{
		version = "1.0.196",
		sections = {
			{ title = "New", items = {
				"The Legacy Tree window can be dragged with Global Dragging, and its tooltips follow your mouse.",
			} },
		},
	},
	{
		version = "1.0.193",
		sections = {
			{ title = "Improved", items = {
				"If your saved settings ever get damaged, the addon repairs them when you log in.",
			} },
		},
	},
	{
		version = "1.0.192",
		sections = {
			{ title = "Fixed", items = {
				"Far fewer errors at moments when the game restricts addons, like boss fights.",
			} },
		},
	},
	{
		version = "1.0.185",
		sections = {
			{ title = "Fixed", items = {
				"The Up arrow in chat brings back every message you've sent, not just commands.",
			} },
		},
	},
	{
		version = "1.0.184",
		sections = {
			{ title = "Improved", items = {
				"Tooltips for buffs and debuffs on nameplates follow your mouse.",
			} },
		},
	},
	{
		version = "1.0.183",
		sections = {
			{ title = "Fixed", items = {
				"The day/night indicator stays where you put it when you hide and show the interface (Alt+Z).",
			} },
		},
	},
	{
		version = "1.0.181",
		sections = {
			{ title = "New", items = {
				"With \"Unlock minimap elements\" on, the mail icon can be moved.",
			} },
		},
	},
	{
		version = "1.0.175",
		sections = {
			{ title = "Improved", items = {
				"The guild/dungeon difficulty badge remembers a separate spot for the round and the square minimap.",
			} },
		},
	},
	{
		version = "1.0.174",
		sections = {
			{ title = "New", items = {
				"With \"Unlock minimap elements\" on, the day/night indicator can be moved on the square minimap.",
			} },
		},
	},
	{
		version = "1.0.164",
		sections = {
			{ title = "New", items = {
				"Square Minimap: a square map with a metal border and a soft shadow inside the edge. (Its look was fine-tuned up to 1.0.190.)",
			} },
		},
	},
	{
		version = "1.0.163",
		sections = {
			{ title = "Fixed", items = {
				"Loot roll windows no longer end up off the screen. Drag a roll, or the marker, to choose where they appear.",
			} },
		},
	},
	{
		version = "1.0.162",
		sections = {
			{ title = "New", items = {
				"The XP bar shows a gold marker where your rested XP starts.",
			} },
		},
	},
	{
		version = "1.0.160",
		sections = {
			{ title = "New", items = {
				"Group Finder shows which zone each listed player is in.",
				"With \"Unlock minimap elements\" on, the guild/dungeon difficulty badge can be moved.",
			} },
		},
	},
	{
		version = "1.0.158",
		sections = {
			{ title = "Improved", items = {
				"Cast By: buff and debuff tooltips show who cast them on your target and party members too, not just on you. Since 1.0.148 the name is in the caster's class colour, and since 1.0.149 it's remembered even after they leave or you reload.",
			} },
		},
	},
	{
		version = "1.0.145",
		sections = {
			{ title = "Fixed", items = {
				"Tooltips for corpses are tidier and no longer come up too wide.",
			} },
		},
	},
	{
		version = "1.0.136",
		sections = {
			{ title = "Improved", items = {
				"Tooltips inside trainer windows follow your mouse.",
			} },
		},
	},
	{
		version = "1.0.133",
		sections = {
			{ title = "Improved", items = {
				"Without RestedXP Guides installed, its options in the settings are greyed out, and hovering over them tells you why.",
			} },
		},
	},
	{
		version = "1.0.128",
		sections = {
			{ title = "Improved", items = {
				"While \"Toggle Objective Tracker\" hides Blizzard's quest tracker, you can't click it by accident.",
			} },
		},
	},
	{
		version = "1.0.127",
		sections = {
			{ title = "Improved", items = {
				"Camp items and crafting stations (forges, campfires, workbenches and so on) show their tooltip in your chosen spot, while signposts and chests show theirs at your mouse. (More camp items were added in 1.0.146.)",
			} },
		},
	},
	{
		version = "1.0.118",
		sections = {
			{ title = "Fixed", items = {
				"\"Toggle Objective Tracker\" hides Blizzard's quest tracker without causing errors.",
			} },
		},
	},
	{
		version = "1.0.114",
		sections = {
			{ title = "Improved", items = {
				"Importing the profile now also loads a matching RestedXP Guides profile, on new characters too.",
			} },
		},
	},
	{
		version = "1.0.111",
		sections = {
			{ title = "Improved", items = {
				"With \"Grow right\" tooltips on, tooltips for items and spells on your action bars show in your chosen spot.",
			} },
		},
	},
	{
		version = "1.0.110",
		sections = {
			{ title = "Changed", items = {
				"The thin health bar under tooltips is gone.",
			} },
		},
	},
	{
		version = "before",
		heading = "Before version 1.0.106",
		sections = {
			{ title = "Minimap", items = {
				"The zone bar (zone name and clock above the minimap) can be split off from the minimap and moved on its own.",
				"The minimap can be pushed partly off the edge of the screen, so you can line it up exactly where you want it.",
			} },
			{ title = "Tooltips", items = {
				"Grow Right: tooltips always appear in the same spot, growing to the right, so they don't jump around or cover other things. Unlock it in the Tooltips section to choose the spot.",
				"Cast By: buff and debuff tooltips show who cast them.",
			} },
			{ title = "Chat", items = {
				"Enhance Chat: timestamps, short channel names, clickable web links, a copy-chat button, hidden scroll bars, and the Up arrow to bring back messages you've sent. The chat window can also be moved partly off the edge of the screen.",
				"The copy-chat window shows your chat in normal reading order: oldest at the top, newest at the bottom.",
				"Emoji: type codes like :smile: in chat, or pick one from the little face button by the chat box. There are over 1,500 to choose from, and the button can be moved.",
			} },
			{ title = "Bags, loot and vendors", items = {
				"Hide any of the bag slots, including the keyring, and the bag bar's background art.",
				"Auto-sell grey items and auto-repair at vendors, optionally using guild money when you're allowed to.",
				"Fast loot: loots everything as soon as you open a corpse.",
				"Loot roll windows can be dragged wherever you like.",
			} },
			{ title = "Windows and menus", items = {
				"Enable Global Dragging: move the Character, Spellbook and Talents, Map and Quest Log, bags, professions, quest, vendor and calendar windows by their title bar. Type /kui resetdrag to put them all back.",
				"Micro menu: hide any of the small menu buttons in the bottom-right corner, or the whole menu.",
			} },
			{ title = "Questing", items = {
				"K-Key: talk to NPCs from the keyboard. Number keys pick dialogue options and quest rewards, and Space accepts quests, moves quest text along and picks the first option. Space never accepts things you'd want to think about, like summons, duels or group invites. Type /kkey for more.",
			} },
			{ title = "Action bars and macros", items = {
				"Weapon Swap Macro Helper: drag your weapons into the slots at the top of these settings to get a one-click weapon swap macro.",
				"Macro icons: when choosing an icon for a macro, hover over any icon to see its name, or search for one by name.",
				"Handy starter macros are added for you: a coin flip, skull and cross raid markers, and a guild inviter.",
				"K-Targeter: a macro called \"K-Targeter\" that always targets whatever your tracked quest needs next, whether that's the creature to kill or the person to hand it in to. Put it on an action bar once; it updates itself as you quest (/kt for its options).",
			} },
			{ title = "Graphics, camera and nameplates", items = {
				"Contrast: recommended contrast and brightness settings, with a button to put yours back.",
				"Weather Intensity and Max zoom distance sliders.",
				"Plater style: makes Blizzard's nameplates look like the popular Plater addon. Untick it to get your own nameplate settings back.",
			} },
			{ title = "XP bar", items = {
				"An XP bar under your portrait, with the option to hide Blizzard's XP bar.",
			} },
			{ title = "RestedXP Guides", items = {
				"Convert Arrow Output shows the guide arrow's distance in metres instead of yards.",
				"Toggle Objective Tracker hides Blizzard's quest tracker while the guide is showing, so you can focus on the guide. /rxp toggle switches between them.",
			} },
			{ title = "Setting up", items = {
				"Kain's preset: sets every option the recommended way, in one click.",
				"Import Kain-UI Profile: sets up the recommended screen layout and switches on the extra action bars.",
				"Snap to elements: when you move things, they snap neatly into line with each other, and an alignment grid appears while you're arranging.",
				"Every option starts switched off on a new character, so you only get the changes you choose. Kain's preset is there if you'd like the recommended setup in one click.",
			} },
			{ title = "Handy commands", items = {
				"/rl reloads your interface.",
				"/flip (or /coin) flips a coin as an emote everyone nearby can see. Target someone first to flip for them. (Very rarely, it lands on its edge.)",
				"/kui factoryreset confirm erases all of this addon's settings and starts you fresh, in case anything ever gets into a muddle. It can't be undone.",
			} },
		},
	},
}

local function BuildNotesText()
	local out = {}
	for i, release in ipairs(PATCH_NOTES) do
		if i > 1 then out[#out + 1] = "" end
		out[#out + 1] = "|cffffd100" .. (release.heading or ("Version " .. release.version)) .. "|r"
		for _, section in ipairs(release.sections) do
			out[#out + 1] = ""
			out[#out + 1] = "|cffffd100" .. section.title .. "|r"
			for _, item in ipairs(section.items) do
				out[#out + 1] = "  -  " .. item
			end
		end
	end
	return table.concat(out, "\n")
end

local BORDER_GREY = { 0.45, 0.45, 0.45, 1 }
local BORDER_LIT = { 0.85, 0.85, 0.85, 1 }

local function AddGreyBorder(frame)
	if frame.SetBackdrop then
		frame:SetBackdrop({
			bgFile = "Interface\\Buttons\\WHITE8x8",
			edgeFile = "Interface\\Buttons\\WHITE8x8",
			edgeSize = 1,
		})
		frame:SetBackdropBorderColor(unpack(BORDER_GREY))
	end
end

local notesFrame

local function BuildNotesFrame()
	local f = CreateFrame("Frame", "KainUIForeverPatchNotesFrame", UIParent, "BackdropTemplate")
	f:SetSize(520, 440)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetToplevel(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	AddGreyBorder(f)
	if f.SetBackdropColor then f:SetBackdropColor(0.05, 0.05, 0.06, 0.95) end
	f:Hide()
	table.insert(UISpecialFrames, "KainUIForeverPatchNotesFrame")

	local icon = f:CreateTexture(nil, "ARTWORK")
	icon:SetTexture("Interface\\Icons\\INV_Misc_Wrench_01")
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	icon:SetSize(20, 20)
	icon:SetPoint("TOPLEFT", 14, -12)

	local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("LEFT", icon, "RIGHT", 8, 0)
	title:SetText("Patch notes")

	local close = CreateFrame("Button", nil, f, "BackdropTemplate")
	close:SetSize(20, 20)
	close:SetPoint("TOPRIGHT", -10, -10)
	AddGreyBorder(close)
	if close.SetBackdropColor then close:SetBackdropColor(0, 0, 0, 0.6) end
	local x = close:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	x:SetPoint("CENTER", 0, 1)
	x:SetText("x")
	close:SetScript("OnEnter", function(self) if self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(BORDER_LIT)) end end)
	close:SetScript("OnLeave", function(self) if self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(BORDER_GREY)) end end)
	close:SetScript("OnClick", function() f:Hide() end)

	local line = f:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(BORDER_GREY[1], BORDER_GREY[2], BORDER_GREY[3], 0.6)
	line:SetHeight(1)
	line:SetPoint("TOPLEFT", 12, -40)
	line:SetPoint("TOPRIGHT", -12, -40)

	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 16, -50)
	scroll:SetPoint("BOTTOMRIGHT", -34, 14)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(460, 10)
	scroll:SetScrollChild(content)
	local text = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	text:SetPoint("TOPLEFT")
	text:SetWidth(460)
	text:SetJustifyH("LEFT")
	text:SetJustifyV("TOP")
	text:SetSpacing(3)
	text:SetText(BuildNotesText())

	f:SetScript("OnShow", function()
		local h = text:GetStringHeight()
		if type(h) == "number" and h > 0 then content:SetHeight(h + 10) end
	end)
	f.text = text
	return f
end

function KUI:TogglePatchNotes()
	notesFrame = notesFrame or BuildNotesFrame()
	notesFrame:SetShown(not notesFrame:IsShown())
	if notesFrame:IsShown() then notesFrame:Raise() end
end

function KUI:GetPatchNotesText()
	return BuildNotesText()
end

local HELP_COMMANDS = {
	{ "/kui", "Open the settings." },
	{ "/kui help", "Show this list." },
	{ "/kui snapshot", "Everything needed for a bug report: your settings, any errors from this addon, and your other addons. Copy it and send it." },
	{ "/kui report", "Report a problem: copies a link with the latest error and your character name, to paste into your browser." },
	{ "/kui clearerrors", "Empty the list of errors in /kui snapshot (after you've sent it)." },
	{ "/kui resetdrag", "Put windows you've dragged back where they started." },
	{ "/kui resetlootroll", "Put loot roll windows back in their normal place." },
	{ "/kui zonebarreset", "Put the zone bar back in its starting spot." },
	{ "/kui xpreset", "Start counting XP per hour again (handy after a break)." },
	{ "/kui installmacros", "Add the starter macros again." },
	{ "/kui weaponswap", "Rebuild the weapon swap macro." },
	{ "/kui linksoff", "Switch Enhance Chat off straight away, if chat ever misbehaves." },
	{ "/kui lfgauto off", "Stop the Group Finder list searching again by itself as you play. /kui lfgauto on turns it back on." },
	{ "/kui gcdw", "GCDWatch: open its settings and list its commands (on, off, status, unlock, lock, preview)." },
	{ "/kui factoryreset confirm", "Erase all of this addon's settings and start fresh. Can't be undone." },
	{ "/kainuiemoji on", "Show emoji in chat. /kainuiemoji off hides them." },
	{ "/kainuiemoji list", "List every emoji code you can type, like :smile:." },
	{ "/kuf unlock", "Kained style: drag your portrait, target, focus, pet and party where you want them. /kuf lock when done, /kuf reset puts them all back. /kui unlock, /kui lock and /kui reset do the same." },
	{ "/kkey", "K-Key options: talking to NPCs with the keyboard." },
	{ "/kt", "K-Targeter options: the macro that targets what your quest needs." },
	{ "/kmarket or /km", "K-Market: your gold over time, item groups, mailing groups to your bank alt or crafters, and posting or cancelling them on the Auction House." },
	{ "/rl", "Reload your interface." },
	{ "/flip", "Flip a coin as an emote (also /coin)." },
	{ "/cf", "Say something the other faction can read (also /common, /orcish, /hermes). /ycf yells it." },
}
local HELP_FOOTER = "Anywhere /kui is shown, /kainui works too."

local HELP_COMMAND_WIDTH = 170
local HELP_TEXT_WIDTH = 290
local HELP_ROW_GAP = 6

local helpFrame

local function BuildHelpFrame()
	local f = CreateFrame("Frame", "KainUIForeverHelpFrame", UIParent, "BackdropTemplate")
	f:SetSize(520, 440)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetToplevel(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	AddGreyBorder(f)
	if f.SetBackdropColor then f:SetBackdropColor(0.05, 0.05, 0.06, 0.95) end
	f:Hide()
	table.insert(UISpecialFrames, "KainUIForeverHelpFrame")

	local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 16, -14)
	title:SetText("Commands")

	local close = CreateFrame("Button", nil, f, "BackdropTemplate")
	close:SetSize(20, 20)
	close:SetPoint("TOPRIGHT", -10, -10)
	AddGreyBorder(close)
	if close.SetBackdropColor then close:SetBackdropColor(0, 0, 0, 0.6) end
	local x = close:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	x:SetPoint("CENTER", 0, 1)
	x:SetText("x")
	close:SetScript("OnEnter", function(btn) if btn.SetBackdropBorderColor then btn:SetBackdropBorderColor(unpack(BORDER_LIT)) end end)
	close:SetScript("OnLeave", function(btn) if btn.SetBackdropBorderColor then btn:SetBackdropBorderColor(unpack(BORDER_GREY)) end end)
	close:SetScript("OnClick", function() f:Hide() end)

	local head1 = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	head1:SetPoint("TOPLEFT", 16, -44)
	head1:SetText("Command")
	local head2 = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	head2:SetPoint("TOPLEFT", 16 + HELP_COMMAND_WIDTH + 12, -44)
	head2:SetText("What it does")
	local line = f:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(BORDER_GREY[1], BORDER_GREY[2], BORDER_GREY[3], 0.6)
	line:SetHeight(1)
	line:SetPoint("TOPLEFT", 12, -62)
	line:SetPoint("TOPRIGHT", -12, -62)

	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 16, -70)
	scroll:SetPoint("BOTTOMRIGHT", -34, 14)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(HELP_COMMAND_WIDTH + 12 + HELP_TEXT_WIDTH, 10)
	scroll:SetScrollChild(content)

	local rows = {}
	for i, entry in ipairs(HELP_COMMANDS) do
		local cmd = content:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		cmd:SetWidth(HELP_COMMAND_WIDTH)
		cmd:SetJustifyH("LEFT")
		cmd:SetText(entry[1])
		local desc = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		desc:SetWidth(HELP_TEXT_WIDTH)
		desc:SetJustifyH("LEFT")
		desc:SetText(entry[2])
		rows[i] = { cmd = cmd, desc = desc }
	end
	local footer = content:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	footer:SetWidth(HELP_COMMAND_WIDTH + 12 + HELP_TEXT_WIDTH)
	footer:SetJustifyH("LEFT")
	footer:SetText(HELP_FOOTER)

	local function Layout()
		local y = 0
		for _, row in ipairs(rows) do
			row.cmd:ClearAllPoints()
			row.cmd:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
			row.desc:ClearAllPoints()
			row.desc:SetPoint("TOPLEFT", content, "TOPLEFT", HELP_COMMAND_WIDTH + 12, -y)
			local h1 = row.cmd:GetStringHeight() or 0
			local h2 = row.desc:GetStringHeight() or 0
			if type(h1) ~= "number" then h1 = 0 end
			if type(h2) ~= "number" then h2 = 0 end
			y = y + math.max(h1, h2, 12) + HELP_ROW_GAP
		end
		footer:ClearAllPoints()
		footer:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -(y + 6))
		content:SetHeight(y + 30)
	end
	f:SetScript("OnShow", Layout)
	f.rows = rows
	return f
end

function KUI:ToggleHelp()
	helpFrame = helpFrame or BuildHelpFrame()
	helpFrame:SetShown(not helpFrame:IsShown())
	if helpFrame:IsShown() then helpFrame:Raise() end
end

function KUI:GetHelpCommands()
	return HELP_COMMANDS
end

function KUI:GetNotesVersion()
	return PATCH_NOTES[1] and PATCH_NOTES[1].version or "?"
end

local function VersionParts(v)
	local parts = {}
	for n in tostring(v):gmatch("%d+") do parts[#parts + 1] = tonumber(n) end
	return parts
end

function KUI:GetShownVersion()
	local notes, toc = KUI:GetNotesVersion(), KUI:GetAddonVersion()
	if toc == "?" then return notes end
	if notes == "?" then return toc end
	local a, b = VersionParts(notes), VersionParts(toc)
	for i = 1, math.max(#a, #b) do
		local x, y = a[i] or 0, b[i] or 0
		if x ~= y then return x > y and notes or toc end
	end
	return notes
end

function KUI:GetAddonVersion()
	local v = (C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(addonName, "Version"))
		or (GetAddOnMetadata and GetAddOnMetadata(addonName, "Version"))
	return type(v) == "string" and v or "?"
end
