require("PGStateMachine")
require("SetFighterResearch")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)
    if message == OnEnter then
        if Get_Game_Mode() ~= "Galactic" then
            ScriptExit()
        end

		local Player_Warlord = Find_Player("Imperial_Proteus")
		local tech_unit = Find_Object_Type("Dummy_Recruit_Group_Overthrow_Moore_Xelaq")
		Player_Warlord.Lock_Tech(tech_unit)
		tech_unit = Find_Object_Type("Dummy_Recruit_Group_Overthrow_Jad_Xelaq")
		Player_Warlord.Unlock_Tech(tech_unit)
		
        ScriptExit()
    end
end
