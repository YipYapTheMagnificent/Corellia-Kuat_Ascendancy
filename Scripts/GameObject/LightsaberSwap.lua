require("PGBase")
require("PGStateMachine")

function Definitions()
	Define_State("State_Init", State_Init)
end

function State_Init(message)
	-- prevent this from doing anything in galactic mode and skirmish
	if Get_Game_Mode() ~= "Land" or Find_First_Object("Team_00_Base_Position_Marker") then
		ScriptExit()
	end

	if message == OnEnter then
		local lightsaber_colour = GlobalValue.Get("DEFAULT_LIGHTSABER_REVAN")

		if lightsaber_colour == nil then
			lightsaber_colour = 0
		end
		if lightsaber_colour == 0 then
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Yellow")
		elseif lightsaber_colour == 1 then
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Yellow")
		elseif lightsaber_colour == 2 then
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Yellow")
		elseif lightsaber_colour == 3 then
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Yellow")
		elseif lightsaber_colour == 4 then
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Yellow")
		elseif lightsaber_colour == 5 then
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Yellow")
		elseif lightsaber_colour == 6 then
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Blue")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Cyan")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Green")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Orange")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Purple")
			Hide_Sub_Object(Object, 1, "Lightsaber_Front_Red")
			Hide_Sub_Object(Object, 0, "Lightsaber_Front_Yellow")
		end
		ScriptExit()
	end
end
