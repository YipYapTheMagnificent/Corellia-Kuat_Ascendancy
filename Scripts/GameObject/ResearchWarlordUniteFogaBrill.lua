require("PGStateMachine")
require("PGStoryMode")
require("eawx-util/ChangeOwnerUtilities")
require("eawx-util/StoryUtil")
require("eawx-util/UnitUtil")
require("PGSpawnUnits")
require("deepcore/std/class")
require("PGDebug")
require("eawx-util/PopulatePlanetUtilities")
require("deepcore/crossplot/crossplot")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
	
	p_empire = Find_Player("Empire")
	p_newrep = Find_Player("Rebel")
	p_eriadu = Find_Player("Eriadu_Authority")
	p_maldrood = Find_Player("Greater_Maldrood")
	p_hutts = Find_Player("Hutt_Cartels")
	p_warlords = Find_Player("Warlords")
	p_neutral = Find_Player("Neutral")
	
	crossplot:galactic()
end

function SpawnAtSafePlanet()
	StoryUtil.SpawnAtSafePlanet(planet_name, player_object, planet_name_table, spawn_list, ai_use, allow_neutral)
end

function ChangePlanetOwnerAndReplace(planets, newOwner, newBuildingsMode)
    ChangePlanetOwnerAnd(1, planets, newOwner, nil, newBuildingsMode)
end

function State_Init(message)
    if message == OnEnter then
        if Get_Game_Mode() ~= "Galactic" then
            ScriptExit()
        end
		
		local Player_Warlord = Find_Player("Imperial_Proteus")
		local tech_unit = Find_Object_Type("Dummy_Unite_Warlords_Foga_Brill")
		Player_Warlord.Lock_Tech(tech_unit)
		local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Player_Warlord, {CORUSCANT = true}, {"FOGA_BRILL_CONSTITUTION"})
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_UNITE_FOGA_BRILL", 10, nil, "Foga_Brill_Loop", 0)
			end
		ChangePlanetOwnerAnd(1, FindPlanet("ODIK"), Player_Warlord, nil, 1)
		UnitUtil.DespawnList({"YZU_CONSTITUTION"})

        ScriptExit()
		
	end
end