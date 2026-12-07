require("PGStateMachine")
require("PGStoryMode")
require("eawx-util/ChangeOwnerUtilities")
require("eawx-util/StoryUtil")
require("eawx-util/UnitUtil")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)

    if message == OnEnter then
        if Get_Game_Mode() ~= "Galactic" then
            ScriptExit()
        end

		local hollowstar_obj = Find_First_Object("Target_Probe")
		local location = hollowstar_obj.Get_Planet_Location()
		local planet = location.Get_Type().Get_Name()
		Destroy_Planet(planet)
		local hollowstar_2_obj = Find_First_Object("Target_Probe_2")
		local location = hollowstar_2_obj.Get_Planet_Location()
		local planet = location.Get_Type().Get_Name()
		Destroy_Planet(planet)
		local hollowstar_3_obj = Find_First_Object("Target_Probe_3")
		local location = hollowstar_3_obj.Get_Planet_Location()
		local planet = location.Get_Type().Get_Name()
		Destroy_Planet(planet)
		local hollowstar_4_obj = Find_First_Object("Target_Probe_4")
		local location = hollowstar_4_obj.Get_Planet_Location()
		local planet = location.Get_Type().Get_Name()
		Destroy_Planet(planet)
		local hollowstar_5_obj = Find_First_Object("Target_Probe_5")
		local location = hollowstar_5_obj.Get_Planet_Location()
		local planet = location.Get_Type().Get_Name()
		Destroy_Planet(planet)
		local p_object = hollowstar_obj.Get_Owner()
		p_object.Lock_Tech(Find_Object_Type("Dummy_Fire_Hollowstar"))
		p_object.Unlock_Tech(Find_Object_Type("Dummy_Build_Targeting_Probe"))
		UnitUtil.DespawnList({"Target_Probe_Team","Target_Probe_2_Team","Target_Probe_3_Team","Target_Probe_4_Team","Target_Probe_5_Team"}) 

        ScriptExit()
		
	end
end