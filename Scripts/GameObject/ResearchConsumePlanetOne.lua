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

		local nihilus_obj = Find_First_Object("Nihilus_First_Form")
		local location = nihilus_obj.Get_Planet_Location()
		local planet = location.Get_Type().Get_Name()
		Destroy_Planet(planet)
		local p_object = nihilus_obj.Get_Owner()
		p_object.Lock_Tech(Find_Object_Type("Dummy_Consume_Planet_One"))
		UnitUtil.DespawnList({"Nihilus_First_Form_Team"})
		StoryUtil.Multimedia("TEXT_NIHILUS_CONSUME_PLANET_ONE", 10, nil, "Generic_Sith_Loop", 0)

        ScriptExit()
		
	end
end