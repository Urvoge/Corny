local REPO = "https://raw.githubusercontent.com/Urvoge/Corny/main/"

local PLACES = {
	[142823291] = "MM2",
	[124357835578554] = "games/Above.lua",
	[920587237] = "games/AdoptMe.lua",
	[98628861455414] = "games/BikeUniverse.lua",
	[2753915549] = "games/BloxFruits.lua",
	[185655149] = "games/Bloxburg.lua",
	[4491408735] = "games/Bloxburg.lua",
	[85533066167430] = "games/Bloxburg.lua",
	[77239332768345] = "games/ChopAForest.lua",
	[103363457515322] = "games/ChopAForest.lua",
	[116921506811323] = "games/EightBall.lua",
	[112863874972771] = "games/Growblox.lua",
	[113448687145837] = "games/Growblox.lua",
	[13822889] = "games/LT2.lua",
	[107778070777162] = "games/StealAnEgg.lua",
	[72858262610964] = "games/TapSimulator.lua",
	[120219252362013] = "games/ThrowFoodForAnimals.lua",
}

local UNIVERSES = {
	[66654135] = "MM2",
	[10769787444] = "games/Above.lua",
	[383310974] = "games/AdoptMe.lua",
	[10768284407] = "games/BikeUniverse.lua",
	[994732206] = "games/BloxFruits.lua",
	[88070565] = "games/Bloxburg.lua",
	[10767386157] = "games/ChopAForest.lua",
	[10526463655] = "games/EightBall.lua",
	[10773501077] = "games/Growblox.lua",
	[2471084] = "games/LT2.lua",
	[10563114921] = "games/StealAnEgg.lua",
	[10629695169] = "games/TapSimulator.lua",
	[10766972131] = "games/ThrowFoodForAnimals.lua",
}

local MM2 = "MM2"
local MM2_SCRIPTS = {
	ESP = "games/MM2/ESP.lua",
	AutoPlay = "games/MM2/AutoPlay.lua",
	GunAim = "games/MM2/GunAim.lua",
	KnifeAim = "games/MM2/KnifeAim.lua",
}

local genv = if type(getgenv) == "function" then getgenv() else _G
local relaunching = genv.CornyRelaunching == true
genv.CornyRelaunching = nil

local function fail(message)
	warn("[Corny] " .. message)
end

if type(loadstring) ~= "function" then
	return fail("this executor has no loadstring, so Corny cannot run")
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local path = PLACES[game.PlaceId] or UNIVERSES[game.GameId]
local running = genv.CornyMenu
if path ~= MM2 and type(running) == "table" and not (type(running.menu) == "table" and running.menu.destroyed) then
	if not relaunching then
		fail("Corny is already running in this server. Unload it from its settings, or rejoin, to run it again.")
	end
	return
end

if path == MM2 then
	local pick = genv.CornyMM2
	path = MM2_SCRIPTS[if type(pick) == "string" then pick else "ESP"]
	if path == nil then
		return fail("CornyMM2 must be one of: ESP, AutoPlay, GunAim, KnifeAim")
	end
end
if path == nil then
	path = "games/Universal.lua"
end

local ok, source = pcall(function()
	return game:HttpGet(REPO .. path, true)
end)
if not ok or type(source) ~= "string" or source == "" or string.find(source, "^%s*404") ~= nil then
	return fail("could not download " .. path .. ": " .. (if ok then "the file was not found" else tostring(source)))
end

local run, problem = loadstring(source, "=Corny")
if run == nil then
	return fail("could not compile " .. path .. ": " .. tostring(problem))
end
run()
