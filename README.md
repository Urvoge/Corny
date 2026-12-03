# Corny

Corny is a collection of client-side Luau scripts for Roblox games. Each game gets its own full menu, built on Veyra, Corny's window library, which is included inside every script.

## This project is no longer maintained

I have lost my passion for Corny, and it will no longer be updated by me.

Instead of letting it disappear, I am releasing every script here, free and open source. Everything is provided as it was when I stopped. Roblox games update all the time, so some features will break over time and I will not be fixing them. You are welcome to fork the project and keep it going yourself.

Thank you to everyone who used Corny.

## How to use it

Run this in your executor while you are in a supported game:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Urvoge/Corny/main/loader.lua"))()
```

The loader finds the game you are in and runs that game's script. In any game not listed below, it runs **Universal**, which gives you ESP.

### Murder Mystery 2

MM2 has four separate scripts: `ESP`, `AutoPlay`, `GunAim` and `KnifeAim`. The loader runs ESP unless you pick another one first:

```lua
getgenv().CornyMM2 = "GunAim"
loadstring(game:HttpGet("https://raw.githubusercontent.com/Urvoge/Corny/main/loader.lua"))()
```

### Running a game's script directly

Every script also works on its own, without the loader:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Urvoge/Corny/main/games/Bloxburg.lua"))()
```

Replace `games/Bloxburg.lua` with the file from the table below. For Murder Mystery 2, use one of its four files, for example `games/MM2/GunAim.lua`.

## Supported games

| Game | File | Features |
|---|---|---|
| ABOVE | `games/Above.lua` | Auto Chop and Mine, Auto Sell, Shiny Hunter, Auto Farm, Cook and Customers, Machine Upkeep, Slime Hunter, Morten Boss, Movement, Workbench II Rush, Farm Overview |
| Adopt Me! | `games/AdoptMe.lua` | Pet Pen, Eggs, Neon Fusion, Potions, Auto Claim, Lures, Event Drops, Lightning Dimension, Pet Visualizer, Player Pets, World |
| Bike Universe | `games/BikeUniverse.lua` | Line Farm, Close Calls, Solo Races, Auto Tricks, Wheelie, Perfect Landings, Anti-Fall, Quick Remount, Places, Build |
| Blox Fruits | `games/BloxFruits.lua` | Auto Farm Level, Auto Chest Farm, Fruit Collector, Auto Stats, Auto Buy, Auto Haki, Redeem Codes, Island Travel, Waypoint, Quick Boat, World ESP, Progress Tracker, Anti-AFK |
| Bloxburg | `games/Bloxburg.lua` | Every job (Fast Food, Fisherman, Cashier, Hairdresser, Ice Cream, Janitor, Mechanic, Miner, Pizza, Stocker, Taxi, Teacher, Woodcutter), Job Leveler, Daily Routine, Daily Objectives, Boost Mood, Skill Farm, Auto Cook, Auto School, Auto Pay Bills, Auto Clean, Auto Garden, House Upkeep, Progress HUD, House Values, Go To, Event Minigames and more |
| Chop A Forest | `games/ChopAForest.lua` | Auto Chop, Auto Collect, Auto Sell, Wildlife Aura |
| 8 Ball Duels | `games/EightBall.lua` | Shot Paths, Shot Helper, Auto-Aim, Auto-Farm |
| Growblox | `games/Growblox.lua` | Auto Farm, Auto Splice, Auto PnB, Auto Cook, Auto Surgery, Auto Cure, Auto Carnival, Storage World, Auto Buy, Auto Build, Auto Dirt Farm, Auto Clear World, Auto Break, World Scan, Go To, World Sniper, Run on My Worlds, Auto Spam |
| Lumber Tycoon 2 | `games/LT2.lua` | Mill Tree, Chop, Bring Tree, Lumber, Wood Farm, Build, Paint, Wires, Logic, Plots, Base, Sorter, Carry, Permissions, Auto Buy, Money, Teleport, Vehicles, Player, Camera, ESP, World, Server |
| Murder Mystery 2 | `games/MM2/` | ESP, Auto Play, Gun Aim, Knife Aim (one script each) |
| Steal An Egg | `games/StealAnEgg.lua` | Live Status, Smart Farming, Auto Steal, Index Hunter, Auto Place, Auto Hatch, Event Priorities, Fishing, Auto Mutate, Auto Fuse, Protected Items, Selling, Progression, Rewards, Servers, ESP, Character, Performance Profiles, Discord Alerts |
| Tap Simulator REBORN | `games/TapSimulator.lua` | Auto Tap, Auto Rebirth, Auto Hatch, Islands, Staff Alert, Enchanting, Skill Tree, Potions & Totems, Free Rewards, Events, Minigames |
| Throw Food For Animals | `games/ThrowFoodForAnimals.lua` | Auto Farm, Auto Throw, Auto Train, Auto Upgrades, Auto Equip Best, Auto Sell, Perfect Throw, Throw Planner, Session Tracker, Anti AFK |
| Any other game | `games/Universal.lua` | ESP |

## Good to know

- **Executor.** Corny was made for and tested with Volt. Other executors may work. If yours is missing a function a feature needs, that feature is greyed out and tells you what is missing; the rest of the menu still works.
- **Not everything was finished.** Some games and features were still being worked on when development stopped, and some were never fully tested in game. Expect rough edges.
- **Once per server.** The loader will not start Corny a second time while it is already running. To run it again, use Unload in Corny's settings (closing the window only hides it), or rejoin. In Murder Mystery 2 you can load more than one of its scripts, and they share one window.
- **Server hops and teleports.** Features that move you to another server bring Corny back with them automatically, through the loader in this repository.
- **Your settings** are saved in your executor's workspace folder, under `Corny v2`. Settings from earlier versions of Corny carry over.
- **Website features.** The few features that used Corny's website, such as shared build libraries, may stop working once the site goes offline. Everything else runs entirely in your game.

## Repository layout

```
loader.lua            picks and runs the script for the game you are in
games/<Game>.lua      the full script for one game
games/MM2/<Name>.lua  Murder Mystery 2's four scripts
games/Universal.lua   ESP for every other game
```

Each script is one self-contained file: Veyra, the shared components and every feature of that game are all inside it.

## Disclaimer

These scripts modify how Roblox games behave on your computer. Using them may break a game's rules or Roblox's Terms of Use and can get your account banned. Use them at your own risk. This project is not affiliated with Roblox or with any of the games listed here.

## License

Released under the MIT License. See [LICENSE](LICENSE).
