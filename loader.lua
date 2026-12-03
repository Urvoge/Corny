local REPO = "https://raw.githubusercontent.com/Urvoge/Corny/main/"

local GAMES = {
	[116921506811323] = "games/EightBall.lua",
	[124357835578554] = "games/Above.lua",
	[920587237] = "games/AdoptMe.lua",
	[98628861455414] = "games/BikeUniverse.lua",
	[2753915549] = "games/BloxFruits.lua",
	[185655149] = "games/Bloxburg.lua",
	[77239332768345] = "games/ChopAForest.lua",
	[103363457515322] = "games/ChopAForest.lua",
	[112863874972771] = "games/Growblox.lua",
	[113448687145837] = "games/Growblox.lua",
	[13822889] = "games/LT2.lua",
	[107778070777162] = "games/StealAnEgg.lua",
	[72858262610964] = "games/TapSimulator.lua",
	[120219252362013] = "games/ThrowFoodForAnimals.lua",
}

local MM2_PLACE = 142823291
local MM2_SCRIPTS = {
	ESP = "games/MM2/ESP.lua",
	AutoPlay = "games/MM2/AutoPlay.lua",
	GunAim = "games/MM2/GunAim.lua",
	KnifeAim = "games/MM2/KnifeAim.lua",
}

local genv = if type(getgenv) == "function" then getgenv() else _G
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

local path = GAMES[game.PlaceId]
if path == nil and game.PlaceId == MM2_PLACE then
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
if not ok or type(source) ~= "string" or source == "" then
	return fail("could not download " .. path .. ": " .. tostring(source))
end

local run, problem = loadstring(source, "=Corny")
if run == nil then
	return fail("could not compile " .. path .. ": " .. tostring(problem))
end
run()
