require("PGSpawnUnits")
require("deepcore/std/class")
require("eawx-util/StoryUtil")
require("PGDebug")

WarlordRespawn = class()

function WarlordRespawn:new(herokilled_finished_event, human_player)
	self.human_player = human_player
	self.safe_planets = StoryUtil.GetSafePlanetTable()

	herokilled_finished_event:attach_listener(self.on_galactic_hero_killed, self)
end

function WarlordRespawn:on_galactic_hero_killed(hero_name, owner, killer)
	--Logger:trace("entering WarlordRespawn:on_galactic_hero_killed")
	if hero_name == "DELVARDUS_THALASSA" then
		if not Find_First_Object("Delvardus_Night_Hammer") then
			local spawn = StoryUtil.SpawnAtSafePlanet("KAMPE", Find_Player("Eriadu_Authority"), self.safe_planets, {"Delvardus_Brilliant"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_DELVARDUS", 10, nil, "Delvardus_Loop", 0)
			end
		end
	elseif hero_name == "TREUTEN_13X" then
		if owner == "GREATER_MALDROOD" then
			local spawn = StoryUtil.SpawnAtSafePlanet("HAKASSI", Find_Player("Greater_Maldrood"), self.safe_planets, {"Treuten_Crimson_Sunrise"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_TREUTEN_TERADOC", 10, nil, "Treuten_Teradoc_Loop", 0)
			end
		end
	elseif hero_name == "TYBER_ZANN_MERCILESS" then
		if owner == "ZSINJ_EMPIRE" then
			local spawn = StoryUtil.SpawnAtSafePlanet(nil, Find_Player("Zsinj_Empire"), self.safe_planets, {"Tyber_Zann_Twilek_Dancer"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_TYBER_ZANN", 10, nil, "Tyber_Loop", 0)
			end
		end
	elseif hero_name == "ZSINJ_IRON_FIST_VSD" then
		if owner == "ZSINJ_EMPIRE" then
			local safe_planet = StoryUtil.FindFriendlyPlanet("Zsinj_Empire")
			if safe_planet then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_ZSINJ", 10, nil, "Zsinj_Loop", 0)
			end
		end
	elseif hero_name == "THRAWN_GREY_WOLF" then
		if self.human_player.Get_Faction_Name() == "EMPIREOFTHEHAND" then
			local obj_parck = Find_First_Object("Parck_Strikefast")
			if TestValid(obj_parck) then
				StoryUtil.Multimedia("TEXT_THRAWN_GREY_WOLF_DEFEAT_PARCK_ALIVE", 10, nil, "Thrawn_Loop", 0)
			else
				StoryUtil.Multimedia("TEXT_THRAWN_GREY_WOLF_DEFEAT_PARCK_DEAD", 10, nil, "Thrawn_Loop", 0)
			end
		end
		UnitUtil.SetLockList("EMPIREOFTHEHAND", {"Parck_Chaf_Destroyer_Upgrade"})
	elseif hero_name == "FRAAN_GLORY" then
		if killer then
			local p_killer = Find_Player(killer)
			local spawn = StoryUtil.SpawnAtSafePlanet("NZOTH", p_killer, self.safe_planets, {"EX_F"}, true, false)
			if p_killer == self.human_player then
				StoryUtil.Multimedia("TEXT_EX_F_CAPTURE", 10, nil, "Imperial_Naval_Officer_Loop", 0)
			end
		end
	elseif hero_name == "TR3NCH_ADMIRALS_REVENGE" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("HYPORI", Find_Player("Imperial_Proteus"), self.safe_planets, {"TR3NCH_IMMORTUS"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_TR3NCH", 10, nil, "Admiral_Trench_Loop", 0)
			end
		end
	elseif hero_name == "TR3NCH_IMMORTUS" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("HYPORI", Find_Player("Imperial_Proteus"), self.safe_planets, {"TR3NCH_BRILLIANCE"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_TR3NCH2", 10, nil, "Admiral_Trench_Loop", 0)
			end
		end
	elseif hero_name == "JOENMEN_KYR" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("MANDALORE", Find_Player("Imperial_Proteus"), self.safe_planets, {"JOENNMEN_KYR"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_JOENMEN", 10, nil, "Boba_Fett_Loop", 0)
			end
		end
	elseif hero_name == "BASSIM_DEVASTATOR" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Imperial_Proteus"), self.safe_planets, {"BASSIM_INDEPENDENCE"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_BASSIM", 10, nil, "Imperial_Naval_Officer_Loop", 0)
			end
		end
	elseif hero_name == "LAZARUS_LAZARUS" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Imperial_Proteus"), self.safe_planets, {"LAZARUS_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_LAZARUS", 10, nil, "Generic_Sith_Loop", 0)
			end
		end
	elseif hero_name == "RAVAGER_TEAM" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Imperial_Proteus"), self.safe_planets, {"DARTH_ORDER_ORDER"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_ORDER", 10, nil, "Generic_Sith_Loop", 0)
			end
		end
	elseif hero_name == "DARTH_ORDER_ORDER" then
		if owner == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Imperial_Proteus"), self.safe_planets, {"DARTH_JADE_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_RETURN_JADE", 10, nil, "Generic_Sith_Loop", 0)
			end
		end
		-- Warlord Respawn ends, Warlord "kidnapping" starts
	elseif hero_name == "LUKE_SKYWALKER_JEDI_TEAM" then
		if owner == "REBEL" and (killer == "IMPERIAL_PROTEUS" or killer == "EMPIRE") then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CULT_OF_VADER" then
				local spawn = StoryUtil.SpawnAtSafePlanet("HONOGHR", Find_Player("Imperial_Proteus"), self.safe_planets, {"LUKE_CAPTIVE_TEAM"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_LUKE_CAPTIVE", 10, nil, "Generic_Sith_Loop", 0)
				end
			end
		end
	elseif hero_name == "PRINCESS_LEIA_TEAM" then
		if owner == "REBEL" and (killer == "IMPERIAL_PROTEUS" or killer == "EMPIRE") then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CULT_OF_VADER" then
				local spawn = StoryUtil.SpawnAtSafePlanet("HONOGHR", Find_Player("Imperial_Proteus"), self.safe_planets, {"LEIA_CAPTIVE_TEAM"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_LEIA_CAPTIVE", 10, nil, "Generic_Sith_Loop", 0)
				end
			end
		end
	elseif hero_name == "PELLAEON_CHIMAERA_GRAND" then
		if owner == "EMPIRE" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORPORATE_ALIGNMENT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("ETTI", Find_Player("Imperial_Proteus"), self.safe_planets, {"LIATH_CORPORATE_HAMMER"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_PELLAEON_DEAD_ONE", 10, nil, "Espo_Loop", 0)
				end
			end
		end
	elseif hero_name == "IBLIS_PEREGRINE" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"IBLIS_PEREGRINE"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_IBLIS_CORELLIA", 10, nil, "Garm_Loop", 0)
				end
			end
		end
	elseif hero_name == "IBLIS_SELONIAN_FIRE" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"IBLIS_PEREGRINE"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_IBLIS_CORELLIA", 10, nil, "Garm_Loop", 0)
				end
			end
		end
	elseif hero_name == "IBLIS_BAIL_ORGANA" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"IBLIS_PEREGRINE"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_IBLIS_CORELLIA", 10, nil, "Garm_Loop", 0)
				end
			end
		end
	elseif hero_name == "IBLIS_HARBINGER" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"IBLIS_PEREGRINE"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_IBLIS_CORELLIA", 10, nil, "Garm_Loop", 0)
				end
			end
		end
	elseif hero_name == "CORRAN_HORN_TEAM" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"CORRAN_HORN_CORELLIA_TEAM"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_CORRAN_CORELLIA", 10, nil, "Tiilandriel_Loop", 0)
				end
			end
		end
	elseif hero_name == "ACKBAR_HOME_ONE" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"WEDGE_CORELLIAN"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_WEDGE_CORELLIA", 10, nil, "Tiilandriel_Loop", 0)
				end
			end
		end
	elseif hero_name == "ACKBAR_GALACTIC_VOYAGER" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"WEDGE_CORELLIAN"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_WEDGE_CORELLIA", 10, nil, "Tiilandriel_Loop", 0)
				end
			end
		end
	elseif hero_name == "ACKBAR_GUARDIAN" then
		if owner == "REBEL" and killer == "IMPERIAL_PROTEUS" then
			if GlobalValue.Get("PROTEUS_GROUP_NAME") == "CORELLIA_KUAT" then
				local spawn = StoryUtil.SpawnAtSafePlanet("CORELLIA", Find_Player("Imperial_Proteus"), self.safe_planets, {"WEDGE_CORELLIAN"}, true, false)
				if spawn then
					StoryUtil.Multimedia("TEXT_WARLORD_RETURN_WEDGE_CORELLIA", 10, nil, "Tiilandriel_Loop", 0)
				end
			end
		end
	elseif hero_name == "JENN_TEAM" then
		crossplot:publish("JENN_SMEEL_DEATH", "empty")
	elseif hero_name == "JAALIB_BRANDL_PROTECTORATE_I" and killer == "REBEL" then
		crossplot:publish("JAALIB_CAPTURE", "empty")
		-- Bevel Bullshittery
	elseif hero_name == "BEVEL_LEMELISK_TEAM" then
		if killer == "IMPERIAL_PROTEUS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Imperial_Proteus"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK", 10, nil, "Imperial_Naval_Officer_Loop", 0)
			end
		elseif killer == "GREATER_MALDROOD" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Greater_Maldrood"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_MALDROOD", 10, nil, "Treuten_Teradoc_Loop", 0)
			end
		elseif killer == "ZSINJ_EMPIRE" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Zsinj_Empire"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_ZSINJ", 10, nil, "Zsinj_Loop", 0)
			end
		elseif killer == "PENTASTAR" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Pentastar"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_PENTASTAR", 10, nil, "Kaine_Loop", 0)
			end
		elseif killer == "EMPIRE" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Empire"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_EMPIRE", 10, nil, "Imperial_Naval_Officer_Loop", 0)
			end
		elseif killer == "ERIADU_AUTHORITY" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Eriadu_Authority"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_ERIADU", 10, nil, "Delvardus_Loop", 0)
			end
		elseif killer == "HUTT_CARTELS" then
			local spawn = StoryUtil.SpawnAtSafePlanet("NAL_HUTTA", Find_Player("Hutt_Cartels"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_HUTTS", 10, nil, "Durga_Loop", 0)
			end
		elseif killer == "HAPES_CONSORTIUM" then
			local spawn = StoryUtil.SpawnAtSafePlanet("HAPES", Find_Player("Hapes_Consortium"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_HAPANS", 10, nil, "TaaChume_Loop", 0)
			end
		elseif killer == "CORPORATE_SECTOR" then
			local spawn = StoryUtil.SpawnAtSafePlanet("ETTI", Find_Player("Corporate_Sector"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_CSA", 10, nil, "Odumin_Loop", 0)
			end
		elseif killer == "REBEL" then
			local spawn = StoryUtil.SpawnAtSafePlanet("CORUSCANT", Find_Player("Rebel"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_REBEL", 10, nil, "Lando_Officer_Loop", 0)
			end
		elseif killer == "YEVETHA" then
			local spawn = StoryUtil.SpawnAtSafePlanet("NZOTH", Find_Player("Yevetha"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_YEVETHA", 10, nil, "NilSpaar_Loop", 0)
			end
		elseif killer == "EMPIREOFTHEHAND" then
			local spawn = StoryUtil.SpawnAtSafePlanet("NIRAUAN", Find_Player("EmpireoftheHand"), self.safe_planets, {"BEVEL_LEMELISK_TEAM"}, true, false)
			if spawn then
				StoryUtil.Multimedia("TEXT_WARLORD_KIDNAPPED_BEVEL_LEMELISK_HAND", 10, nil, "Parck_Loop", 0)
			end
		end
	end
end
