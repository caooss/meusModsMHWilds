log.info("[Persistent Buff Glow Removal] started loading")

local showDebug = false
local context = nil

local configPath = "Persistent_Buff_Glow_Removal_Config.json"
local drawOptionsWindow = false

local config = {
	version = "2.0.0",
	suppressAllEffectLoops = false,
	hideAllEffectLoops = false,
	onlyHideOutOfFullCombat = false,
	onlyHideOutOfHalfCombat = false,
	blockEffects = {
		["PL_CLOAK_ACTIVE_SKILL_005_BUFF_MODE"] = true,
		["PL_DEBUF_FRENZY_INFECT"] = false,
		["PL_DEBUF_FRENZY_OUTBREAK"] = false, 
		["PL_DEBUF_FRENZY_OVERCOME"] = true,
		["PL_DEBUF_POISON"] = false,
		["PL_DEBUF_FIRE"] = false,
		["PL_DEBUF_WATER"] = false,
		["PL_DEBUF_ELEC"] = false,
		["PL_DEBUF_BLAST"] = false,
		["PL_DEBUF_CONDITION_EX_00_S"] = false, --bubble
		["PL_DEBUF_CONDITION_EX_00_L"] = false,
		["PL_DEBUF_DRAGON"] = true,
		["PL_DEBUF_STENCH"] = true,
		["PL_DEBUF_BLEED"] = false,
		},
	blockBodyEffects = {
		["PL_WP00_CHARGE_1"] = true, 
		["PL_WP00_CHARGE_2"] = true,
		["PL_WP00_CHARGE_3"] = true,
		["PL_WP02_KIJIN_ON"] = false, 
		["PL_WP02_KIJIN_ENHANCEMENT"] = false, 
		["PL_WP02_JUST_DODGE"] = false,
		["PL_WP03_KIJIN_GAUGE_WHITE"] = false, 
		["PL_WP03_KIJIN_GAUGE_YELLOW"] = false,
		["PL_WP03_KIJIN_GAUGE_RED"] = false,
		["PL_WP03_KIJIN_CHARGE_1"] = false,
		["PL_WP03_KIJIN_CHARGE_2"] = false,
		["PL_WP03_KIJIN_CHARGE_3"] = false,
		["PL_WP03_AURA_UP_WHITE"] = false,
		["PL_WP03_AURA_UP_YELLOW"] = false,
		["PL_WP03_AURA_UP_RED"] = false,
		["PL_WP04_CHARGE_LV1"] = false, 
		["PL_WP04_CHARGE_LV2"] = false,
		["PL_WP04_CHARGE_LV3"] = false,
		["PL_WP04_CHARGE_SLOPE_LV1"] = false,
		["PL_WP04_CHARGE_SLOPE_LV2"] = false,
		["PL_WP04_CHARGE_SLOPE_LV3"] = false,
		["PL_WP04_CHARGE_AIR_LV1"] = false,
		["PL_WP04_CHARGE_AIR_LV2"] = false,
		["PL_WP04_CHARGE_AIR_LV3"] = false,
		["PL_WP04_SUPER_CHARGE_LV1"] = false,
		["PL_WP04_SUPER_CHARGE_LV2"] = false,
		["PL_WP04_SUPER_CHARGE_LV3"] = false,
		["PL_WP08_AXE_ENHANCED"] = false, 
		["PL_WP08_AWAKE_POWER"] = false, 
		["PL_WP08_AWAKE_ELEM_FIRE"] = false,
		["PL_WP08_AWAKE_ELEM_WATER"] = false,
		["PL_WP08_AWAKE_ELEM_ELEC"] = false,
		["PL_WP08_AWAKE_ELEM_ICE"] = false,
		["PL_WP08_AWAKE_ELEM_DRAGON"] = false,
		["PL_WP08_AWAKE_DRAGON"] = false,
		["PL_WP08_AWAKE_STAMINA"] = false,
		["PL_WP08_AWAKE_PARALYSE"] = false,
		["PL_WP08_AWAKE_POISON"] = false,
		["PL_WP09_SHIELD_ENHANCED"] = false, 
		["PL_WP09_SWORD_ENHANCED"] = false, 
		["PL_WP09_SWORD_ENHANCED_FIRE"] = false,
		["PL_WP09_SWORD_ENHANCED_WATER"] = false,
		["PL_WP09_SWORD_ENHANCED_ELEC"] = false,
		["PL_WP09_SWORD_ENHANCED_ICE"] = false,
		["PL_WP09_SWORD_ENHANCED_DRAGON"] = false,
		["PL_WP09_SWORD_CHARGE_S"] = false, 
		["PL_WP09_SWORD_CHARGE_L"] = false,
		["PL_WP09_SWORD_OVERHEAT"] = false,
		["PL_WP09_AXE_ENHANCED"] = false, 
		["PL_WP09_AXE_SHIELD_ENHANCED"] = false, 
		["PL_WP11_CHARGE_LV1"] = true, 
		["PL_WP11_CHARGE_LV2"] = true,
		["PL_WP11_CHARGE_LV3"] = true,
		["PL_WP11_CHARGE_LV4"] = true
		},
	blockBadConditionMesh = {
		["Fire"] = false,
		["Dragon"] = false, 
		["Debuff"] = false, 
		["Ice"] = false, 
		["Tear"] = false, 
		["Poison"] = false,
		["Frozen"] = false,
		["Virus"] = true,
		["EX00_Small"] = false, --EX00_Small / Bubbleblight
		["EX00_Large"] = false --EX00_Small / Bubbleblight
		},
	blockElementalHitIDs = {
		["PL_SLASH_FIRE"] = true, --Fire, Slash
		["PL_SLASH_WATER"] = true, --Water
		["PL_SLASH_ICE"] = false, --Ice
		["PL_SLASH_ELEC"] = false, --Elec
		["PL_SLASH_DRAGON"] = false, --Dragon
		["PL_BLOW_FIRE"] = false, --Fire, Blow
		["PL_BLOW_WATER"] = false, --Water
		["PL_BLOW_ICE"] = false, --Ice
		["PL_BLOW_ELEC"] = false, --Elec
		["PL_BLOW_DRAGON"] = false, --Dragon
		["PL_STAB_FIRE"] = true, --Fire, Stab
		["PL_STAB_WATER"] = true, --Water
		["PL_STAB_ICE"] = false, --Ice
		["PL_STAB_ELEC"] = false, --Elec
		["PL_STAB_DRAGON"] = false, --Dragon
		["PL_SHOT_FIRE"] = true, --Fire, Shot
		["PL_SHOT_WATER"] = true, --Water
		["PL_SHOT_ICE"] = false, --Ice
		["PL_SHOT_ELEC"] = false, --Elec
		["PL_SHOT_DRAGON"] = false, --Dragon
		["PL_ARROW_FIRE"] = true, --Fire, Arrow
		["PL_ARROW_WATER"] = true, --Water
		["PL_ARROW_ICE"] = false, --Ice
		["PL_ARROW_ELEC"] = false, --Elec
		["PL_ARROW_DRAGON"] = false --Dragon
	},
	blockOther = {
		["MONSTER_WOUNDS"] = false,
		["MONSTER_WEAKNESS"] = false,
		["HUNTER_SLINGER"] = false
		}
	}

local NeverBlockEffects = {
		["PL_WP11_KYOKUSHA_MARKER"] = true, --Dragon Piercer
		[0] = true
	}

local function fixConfig() --well, FALSES can be ignored
	if config.version == "2.0.0" then
		--clean sweep for now
	end
end

if json ~= nil then
    file = json.load_file(configPath)
    if file ~= nil and file.version ~= nil and string.sub(file.version, 1, 1) == "2" then
		config = file
		fixConfig()
    else
        json.dump_file(configPath, config)
    end
end

local function logDebug(argStr)
	if showDebug then
		log.info("[Persistent Buff Glow Removal] "..tostring(argStr));
	end
end

local Enums = {}
local InvertEnums = {}

local function loadEnums(typeName)
	local thisEnum = sdk.find_type_definition(typeName)
	
	local fArray = thisEnum:get_fields()
    Enums[typeName] = {}
	InvertEnums[typeName] = {}

    for i, f in ipairs(fArray) do
        if f:is_static() then
            local name = f:get_name()
            local data = f:get_data(nil)
			logDebug("Loading Enums:"..typeName..":"..tostring(name)..":"..tostring(data))
			Enums[typeName][name] = data
			InvertEnums[typeName][data] = name
        end
    end
end

loadEnums("app.EffectID_Common.ID")
loadEnums("app.EffectID_Hit.ID")
loadEnums("app.CharacterBadConditioinVisualManager.ConditionIndex")

local haveSeenBodyEffect = {[0] = {[0] = -1}} --empty arrays go poof
local ConfigEnumIDs = {}

local function loadConfigEnumIDs()
	ConfigEnumIDs = {} 
	ConfigEnumIDs.blockEffects = {}
	for i, f in pairs(config.blockEffects) do
		if Enums["app.EffectID_Common.ID"][i] then
			ConfigEnumIDs.blockEffects[Enums["app.EffectID_Common.ID"][i]] = f
			logDebug("ConfigEnumIDs.blockEffects."..tostring(Enums["app.EffectID_Common.ID"][i])..":"..tostring(f))
		end
    end
	ConfigEnumIDs.blockBodyEffects = {}
	for i, f in pairs(config.blockBodyEffects) do
		if Enums["app.EffectID_Common.ID"][i] then
			ConfigEnumIDs.blockBodyEffects[Enums["app.EffectID_Common.ID"][i]] = f
			logDebug("ConfigEnumIDs.blockBodyEffects."..tostring(Enums["app.EffectID_Common.ID"][i])..":"..tostring(f))
		end
    end
	ConfigEnumIDs.blockElementalHitIDs = {}
	for i, f in pairs(config.blockElementalHitIDs) do
		if Enums["app.EffectID_Hit.ID"][i] then
			ConfigEnumIDs.blockElementalHitIDs[Enums["app.EffectID_Hit.ID"][i]] = f
		end
    end
	ConfigEnumIDs.blockBadConditionMesh = {}
	for i, f in pairs(config.blockBadConditionMesh) do
		if Enums["app.CharacterBadConditioinVisualManager.ConditionIndex"][i] then
			ConfigEnumIDs.blockBadConditionMesh[Enums["app.CharacterBadConditioinVisualManager.ConditionIndex"][i]] = f
			logDebug("ConfigEnumIDs.blockBadConditionMesh."..tostring(Enums["app.CharacterBadConditioinVisualManager.ConditionIndex"][i])..":"..tostring(f))
		end
    end
end

loadConfigEnumIDs()

local function isCombatBlock()
	local HunterCharacter = true
	if not config.onlyHideOutOfFullCombat and not config.onlyHideOutOfHalfCombat then
		return false
	end
	local Player = sdk.get_managed_singleton("app.PlayerManager"):get_field("_PlayerList")[0]
	if not Player then 
		return false 
	end 
	local HunterCharacter = Player:get_field("_PlayerInfo"):get_field("<Character>k__BackingField")
	if not HunterCharacter then
		return false
	elseif config.onlyHideOutOfFullCombat then 
		return HunterCharacter:call("get_IsCombat()")
	elseif config.onlyHideOutOfHalfCombat then
		return (HunterCharacter:call("get_IsCombat()") or HunterCharacter:call("get_IsHalfCombat()"))
	end
end

sdk.hook(sdk.find_type_definition("app.cHunterEffect"):get_method("update(app.HunterCharacter)"),
function(args) --degrade 'seen' effects
	local HunterID = sdk.to_int64(sdk.to_managed_object(args[2]):get_field("<HunterCharacter>k__BackingField"):call("get_StableMemberIndex()"))
	if haveSeenBodyEffect[HunterID] == nil then
		haveSeenBodyEffect[HunterID] = {[0] = -1} --empty arrays go poof
	end
	for k, v in pairs(haveSeenBodyEffect[HunterID]) do
		if k ~= 0 then
			--logDebug("PAIR:"..tostring(HunterID)..":"..tostring(k)..":"..tostring(v))
			if v > 0 then
				haveSeenBodyEffect[HunterID][k] = v-1
			end
		end
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cHunterEffect"):get_method("playBodyEffectLoop(app.EffectID_Common.ID, System.UInt64, app.cEffectOverwriteParams)"),
function(args) --allow new effects through, then block them
	if isCombatBlock() then
		return sdk.PreHookResult.CALL_ORIGINAL
	end
	local Hunter = sdk.to_managed_object(args[2]):get_field("<HunterCharacter>k__BackingField")
	if not Hunter then return sdk.PreHookResult.CALL_ORIGINAL end
	local HunterID = sdk.to_int64(Hunter:call("get_StableMemberIndex()"))
	local EffectID = sdk.to_int64(args[3])
	local EffectName = InvertEnums["app.EffectID_Common.ID"][EffectID]
	--logDebug("BEFL:"..tostring(HunterID)..":"..tostring(EffectID)..":"..tostring(config.blockBodyEffects[tostring(EffectID)]))
	if config.hideAllEffectLoops and 
		((string.sub(EffectName,1,6) == "PL_BUF") or 
		(string.sub(EffectName,1,8) == "PL_DEBUF") or 
		(string.sub(EffectName,1,5) == "PL_WP") or 
		(string.sub(EffectName,1,9) == "OTOMO_BUF") or 
		(string.sub(EffectName,1,11) == "OTOMO_DEBUF") or 
		(string.sub(EffectName,1,8) == "PL_SKILL")) then
		args[3] = 0
	elseif (ConfigEnumIDs.blockBodyEffects[EffectID] or config.suppressAllEffectLoops) then
		if haveSeenBodyEffect[HunterID] == nil then 
			haveSeenBodyEffect[HunterID] = {[0] = -1} --empty arrays go poof
		end
		--logDebug(tostring(haveSeenBodyEffect[HunterID][EffectID]))
		if haveSeenBodyEffect[HunterID][EffectID] == nil or haveSeenBodyEffect[HunterID][EffectID] == 0 then
			haveSeenBodyEffect[HunterID][EffectID] = 20
		else
			haveSeenBodyEffect[HunterID][EffectID] = 20
			args[3] = 0
		end
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cEffectController"):get_method("playEffectLoopCore(System.UInt32, app.EffectID_Common.ID, System.UInt64, via.GameObject, app.cEffectOverwriteParams, via.GameObject)"),
function(args)
	if isCombatBlock() then
		return sdk.PreHookResult.CALL_ORIGINAL
	end
	local EffectID = sdk.to_int64(args[4])
	local EffectName = InvertEnums["app.EffectID_Common.ID"][EffectID] or "NULL"
	if ConfigEnumIDs.blockEffects[EffectID] or (config.hideAllEffectLoops and not NeverBlockEffects[EffectName] and (
		(string.sub(EffectName,1,6) == "PL_BUF") or 
		(string.sub(EffectName,1,8) == "PL_DEBUF") or 
		(string.sub(EffectName,1,5) == "PL_WP") or
		(string.sub(EffectName,1,9) == "OTOMO_BUF") or 
		(string.sub(EffectName,1,11) == "OTOMO_DEBUF") or 	
		(string.sub(EffectName,1,8) == "PL_SKILL"))) then
		args[4] = 0
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cEffectController"):get_method("playEffectCore(System.UInt32, app.EffectID_Common.ID, via.GameObject, app.cEffectOverwriteParams, via.GameObject)"),
function(args)
	if isCombatBlock() then
		return sdk.PreHookResult.CALL_ORIGINAL
	end
	local EffectID = sdk.to_int64(args[4])
	local EffectName = InvertEnums["app.EffectID_Common.ID"][EffectID] or "NULL"
	if ConfigEnumIDs.blockEffects[EffectID] or (config.hideAllEffectLoops and not NeverBlockEffects[EffectName] and (
		(string.sub(EffectName,1,6) == "PL_BUF") or 
		(string.sub(EffectName,1,8) == "PL_DEBUF") or 
		(string.sub(EffectName,1,5) == "PL_WP") or
		(string.sub(EffectName,1,9) == "OTOMO_BUF") or 
		(string.sub(EffectName,1,11) == "OTOMO_DEBUF") or 		
		(string.sub(EffectName,1,8) == "PL_SKILL"))) then
		args[4] = 0
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cBadConditionVisualPriorityManager"):get_method("getElement(System.Int32)"),
function(args)
	
end,
function(retval)
	if isCombatBlock() then
		return retval
	end
	local Element = sdk.to_managed_object(retval)
	if ConfigEnumIDs.blockBadConditionMesh[Element:get_field("_Idx")] then
		Element:set_field("_Rate", 0)
		return sdk.to_ptr(Element)
	end
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.EnemyDef.Effect"):get_method("getHitEffectID(app.HitDef.HIT_EFFECT_TYPE_PL, app.HitDef.ATTR, System.Boolean)"),
function(args)

end,
function(retval)
	local HitID = sdk.to_int64(retval)
	if ConfigEnumIDs.blockElementalHitIDs[HitID] then
		if (tonumber(HitID) >= Enums["app.EffectID_Hit.ID"]["PL_SHOT_FIRE"]) and (tonumber(HitID) <= Enums["app.EffectID_Hit.ID"]["PL_ARROW_DRAGON"]) then
			retval = sdk.to_ptr(Enums["app.EffectID_Hit.ID"]["PL_SHOT_POINT"])
		else
			retval = sdk.to_ptr(0)
		end
	end
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.EPVExpertHit"):get_method("playEffect(app.EffectID_Hit.ID, via.GameObject, app.cEffectOverwriteParams, via.GameObject)"),
function(args)
	local HitID = sdk.to_int64(args[3])
	logDebug("EPVExpertHit:"..HitID)
	if ConfigEnumIDs.blockElementalHitIDs[HitID] and string.sub(InvertEnums["app.EffectID_Hit.ID"][HitID], -8, -1) == "CRITICAL" then
		return sdk.PreHookResult.SKIP_ORIGINAL
	end
	return sdk.PreHookResult.CALL_ORIGINAL
end,
function(retval)
	
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cEnemyLoopEffectHighlight"):get_method("playEffect_RawScar()"),
function(args)
	if config.blockOther["MONSTER_WOUNDS"] then
		return sdk.PreHookResult.SKIP_ORIGINAL
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cEnemyLoopEffectRideHighlight"):get_method("playEffect_RawScarFinish()"),
function(args)
	if config.blockOther["MONSTER_WOUNDS"] then
		return sdk.PreHookResult.SKIP_ORIGINAL
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.cEnemyLoopEffectHighlight"):get_method("playEffect_WeakPoint()"),
function(args)
	if config.blockOther["MONSTER_WEAKNESS"] then
		return sdk.PreHookResult.SKIP_ORIGINAL
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.HunterSlinger"):get_method("toLoaded(System.Boolean)"),
function(args)
	if config.blockOther["HUNTER_SLINGER"] then
		return sdk.PreHookResult.SKIP_ORIGINAL
	end
end,
function(retval)
	return retval;
end
)

local function ResetHunterSlinger()
	local Player = sdk.get_managed_singleton("app.PlayerManager"):get_field("_PlayerList")[0]
	if not Player then 
		return false 
	end 
	local HunterCharacter = Player:get_field("_PlayerInfo"):get_field("<Character>k__BackingField")
	if not HunterCharacter then
		return false
	end
	local HunterSlinger = HunterCharacter:get_field("_MiniComponents"):get_field("_ArmorCtrl"):get_field("_Slinger")
	if config.blockOther["HUNTER_SLINGER"] then
		HunterSlinger:call("toEmpty(System.Boolean)", true)
	else
		HunterSlinger:call("toCurrentMode()")
	end
end

re.on_draw_ui(function()
	if imgui.button("[Persistent Buff Glow Removal] Options##Suppressed_Buff_Glow") then
		drawOptionsWindow = true
	end
	
    if drawOptionsWindow then
        if imgui.begin_window("Persistent Buff Glow Removal Options##Suppressed_Buff_Glow", true, 16384) then --16384 64 16448
			local doWrite = false
			if imgui.tree_node("Item and Skill Buff Effects##Suppressed_Buff_Glow") then
				if imgui.tree_node("Generic Buffs##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Healing [Hunter Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_HEAL_LOOP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_HEAL_LOOP"] = value
					end
					changed, value = imgui.checkbox('Hide Healing [Hunter Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_HEAL"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_HEAL"] = value
					end
					changed, value = imgui.checkbox('Hide Attack Boost [Hunter Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_ATTACK_LOOP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_ATTACK_LOOP"] = value
					end
					changed, value = imgui.checkbox('Hide Attack Boost [Hunter Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_ATTACK_UP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_ATTACK_UP"] = value
					end
					changed, value = imgui.checkbox('Hide Defense Boost [Hunter Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_DEFENCE_LOOP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_DEFENCE_LOOP"] = value
					end
					changed, value = imgui.checkbox('Hide Defense Boost [Hunter Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_DEFENCE_UP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_DEFENCE_UP"] = value
					end
					changed, value = imgui.checkbox('Hide Stamina Boost [Hunter Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_STAMINA_LOOP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_STAMINA_LOOP"] = value
					end
					changed, value = imgui.checkbox('Hide Stamina Boost [Hunter Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_STAMINA_UP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_STAMINA_UP"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Item Buffs##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Heat/Cold Drink [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_COOLER_DRINK_LOOP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_COOLER_DRINK_LOOP"] = value
						config.blockEffects["PL_BUF_HOT_DRINK_LOOP"] = value
					end
					changed, value = imgui.checkbox('Hide Immunizer Buff [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_BUF_IMMUNIZER_LOOP"])
					if changed then
						doWrite = true
						config.blockEffects["PL_BUF_IMMUNIZER_LOOP"] = value
					end
					changed, value = imgui.checkbox('Hide Corrupted Mantle Buff [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_CLOAK_ACTIVE_SKILL_005_BUFF_MODE"])
					if changed then
						doWrite = true
						config.blockEffects["PL_CLOAK_ACTIVE_SKILL_005_BUFF_MODE"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Skill Buffs##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox("Hide 'Common' Skills [Hunter Flashes]##Suppressed_Buff_Glow", config.blockEffects["PL_SKILL_COMMON"])
					imgui.text("   Affects multiple Skills: Adrenaline Rush, Burst, Counterstrike, Maximum Might")
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_COMMON"] = value
					end
					changed, value = imgui.checkbox('Hide Latent Power Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_POWER_AWAKE"])
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_POWER_AWAKE"] = value
					end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_KAZIBA Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_KAZIBA"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_KAZIBA"] = value
					-- end
					changed, value = imgui.checkbox('Hide Resentment Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_RESENTMENT"])
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_RESENTMENT"] = value
					end
					changed, value = imgui.checkbox('Hide Agitator Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_CHALLENGER"])
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_CHALLENGER"] = value
					end
					changed, value = imgui.checkbox('Hide Peak Performance Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_FULL_CHARGE"])
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_FULL_CHARGE"] = value
					end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_KATSU Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_KATSU"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_KATSU"] = value
					-- end
					changed, value = imgui.checkbox('Hide Divine Blessing Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_BLESS"])
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_BLESS"] = value
					end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_GUTS Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_GUTS"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_GUTS"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_HUNKI Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_HUNKI"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_HUNKI"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_HUKUTU Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_HUKUTU"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_HUKUTU"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_RYUNYU Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_RYUNYU"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_RYUNYU"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_ELEMENT_CONVERT Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_ELEMENT_CONVERT"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_ELEMENT_CONVERT"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_ASSAULT_SHOT Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_ASSAULT_SHOT"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_ASSAULT_SHOT"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_FIRST_SHOT Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_FIRST_SHOT"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_FIRST_SHOT"] = value
					-- end
					changed, value = imgui.checkbox('Hide Offensive Guard Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["35127616"])
					if changed then
						doWrite = true
						config.blockEffects["35127616"] = value
					end
					changed, value = imgui.checkbox('Hide Convert Element Skill [Weapon Sparks]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_RYUKI_WP00"])
					if changed then
						doWrite = true
						config.blockEffects["PL_SKILL_RYUKI_WP00"] = value
						for n = 1,9 do
							config.blockEffects["PL_SKILL_RYUKI_WP0"..tostring(n)] = value
						end
						for n = 10,13 do
							config.blockEffects["PL_SKILL_RYUKI_WP"..tostring(n)] = value
						end
						config.blockEffects["PL_SKILL_RYUKI_WP08_SWORD"] = value
						config.blockEffects["PL_SKILL_RYUKI_WP08_AXE"] = value
						config.blockEffects["PL_SKILL_RYUKI_WP09_SWORD"] = value
						config.blockEffects["PL_SKILL_RYUKI_WP09_AXE"] = value
					end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_RYUKI_ADD Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_RYUKI_ADD"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_RYUKI_ADD"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_SKILL_RYUKI Skill [Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_SKILL_RYUKI"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_SKILL_RYUKI"] = value
					-- end
					imgui.tree_pop()
				end
				imgui.tree_pop()
			end
			if imgui.tree_node("Weapon Buff Effects##Suppressed_Buff_Glow") then
				imgui.text("'Hide' prevents an effect entirely")
				imgui.text("'Reduce' will attempt to to let it flash on activation, then suppress it")
				imgui.text("Neither affects any Hyper Armor glow e.g. GS tackle")
				if imgui.tree_node("Great Sword##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Great Sword Charge [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP00_CHARGE_1"])
					if changed then
						doWrite = true
						for n = 1,3 do
							config.blockEffects["PL_WP00_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockEffects["PL_WP00_FLY_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockEffects["PL_WP00_SLIDING_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockEffects["PL_WP00_PARRY_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockEffects["PL_WP00_EM_RIDE_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockEffects["PL_WP00_JUST_TACKLE_CHARGE_"..tostring(n)] = value
						end
					end
					changed, value = imgui.checkbox('Reduce Great Sword Charge [Hunter Glow]##Suppressed_Buff_Glow', config.blockBodyEffects["PL_WP00_CHARGE_1"])
					if changed then
						for n = 1,3 do
							config.blockBodyEffects["PL_WP00_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockBodyEffects["PL_WP00_FLY_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockBodyEffects["PL_WP00_SLIDING_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockBodyEffects["PL_WP00_PARRY_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockBodyEffects["PL_WP00_EM_RIDE_CHARGE_"..tostring(n)] = value
						end
						for n = 1,3 do
							config.blockBodyEffects["PL_WP00_JUST_TACKLE_CHARGE_"..tostring(n)] = value
						end
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Dual Blades##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Dual Blades Demon Mode [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP02_KIJIN_ON"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP02_KIJIN_ON"] = value
						config.blockEffects["PL_WP02_KIJIN_OFF"] = value
					end
					changed, value = imgui.checkbox('Hide Dual Blades Sword Enhancements [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP02_KIJIN_ENHANCEMENT"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP02_KIJIN_ENHANCEMENT"] = value
					end
					changed, value = imgui.checkbox('Hide Dual Blades Demon Boost [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP02_JUST_DODGE"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP02_JUST_DODGE"] = value
					end
					changed, value = imgui.checkbox('Hide Dual Blades Blade Dance/Demon Flurry [Hunter Flashes]##Suppressed_Buff_Glow', config.blockEffects["PL_WP02_KIJIN_ON_FROM_CHAIN"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP02_KIJIN_ON_FROM_CHAIN"] = value
						config.blockEffects["PL_WP02_CHAIN"] = value
						config.blockEffects["PL_WP02_RANBU"] = value
						config.blockEffects["PL_WP02_CHAIN_TO_RANBU"] = value
						config.blockEffects["PL_WP02_RANBU_TO_CHAIN"] = value
					end
					changed, value = imgui.checkbox('Reduce Dual Blades Demon Mode [Hunter Glow]##Suppressed_Buff_Glow', config.blockBodyEffects["PL_WP02_KIJIN_ON"])
					if changed then
						doWrite = true
						config.blockBodyEffects["PL_WP02_KIJIN_ON"] = value
						config.blockBodyEffects["PL_WP02_KIJIN_OFF"] = value
					end
					changed, value = imgui.checkbox('Reduce Dual Blades Demon Boost [Hunter Glow]##Suppressed_Buff_Glow', config.blockBodyEffects["34013275"])
					if changed then
						doWrite = true
						config.blockBodyEffects["34013275"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Long Sword##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Long Sword Gauge [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP03_KIJIN_GAUGE_WHITE"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP03_KIJIN_GAUGE_WHITE"] = value
						config.blockEffects["PL_WP03_KIJIN_GAUGE_YELLOW"] = value
						config.blockEffects["PL_WP03_KIJIN_GAUGE_RED"] = value
						config.blockEffects["PL_WP03_KIJIN_CHARGE_1"] = value
						config.blockEffects["PL_WP03_KIJIN_CHARGE_2"] = value
						config.blockEffects["PL_WP03_KIJIN_CHARGE_3"] = value
						config.blockEffects["PL_WP03_AURA_UP_WHITE"] = value
						config.blockEffects["PL_WP03_AURA_UP_YELLOW"] = value
						config.blockEffects["PL_WP03_AURA_UP_RED"] = value
					end
					changed, value = imgui.checkbox('Reduce Long Sword Gauge [Weapon Glow]##Suppressed_Buff_Glow', config.blockBodyEffects["PL_WP03_KIJIN_GAUGE_WHITE"])
					if changed then
						doWrite = true
						config.blockBodyEffects["PL_WP03_KIJIN_GAUGE_WHITE"] = value
						config.blockBodyEffects["PL_WP03_KIJIN_GAUGE_YELLOW"] = value
						config.blockBodyEffects["PL_WP03_KIJIN_GAUGE_RED"] = value
						config.blockBodyEffects["PL_WP03_KIJIN_CHARGE_1"] = value
						config.blockBodyEffects["PL_WP03_KIJIN_CHARGE_2"] = value
						config.blockBodyEffects["PL_WP03_KIJIN_CHARGE_3"] = value
						config.blockBodyEffects["PL_WP03_AURA_UP_WHITE"] = value
						config.blockBodyEffects["PL_WP03_AURA_UP_YELLOW"] = value
						config.blockBodyEffects["PL_WP03_AURA_UP_RED"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Hammer##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Hammer Charge [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP04_CHARGE_LV1"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP04_CHARGE_LV1"] = value
						config.blockEffects["PL_WP04_CHARGE_LV2"] = value
						config.blockEffects["PL_WP04_CHARGE_LV3"] = value
						config.blockEffects["PL_WP04_CHARGE_SLOPE_LV1"] = value
						config.blockEffects["PL_WP04_CHARGE_SLOPE_LV2"] = value
						config.blockEffects["PL_WP04_CHARGE_SLOPE_LV3"] = value
						config.blockEffects["PL_WP04_CHARGE_AIR_LV1"] = value
						config.blockEffects["PL_WP04_CHARGE_AIR_LV2"] = value
						config.blockEffects["PL_WP04_CHARGE_AIR_LV3"] = value
						config.blockEffects["PL_WP04_SUPER_CHARGE_LV1"] = value
						config.blockEffects["PL_WP04_SUPER_CHARGE_LV2"] = value
						config.blockEffects["PL_WP04_SUPER_CHARGE_LV3"] = value
					end
					changed, value = imgui.checkbox('Reduce Hammer Charge [Weapon Glow]##Suppressed_Buff_Glow', config.blockBodyEffects["PL_WP04_CHARGE_LV1"])
					if changed then
						doWrite = true
						config.blockBodyEffects["PL_WP04_CHARGE_LV1"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_LV2"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_LV3"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_SLOPE_LV1"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_SLOPE_LV2"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_SLOPE_LV3"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_AIR_LV1"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_AIR_LV2"] = value
						config.blockBodyEffects["PL_WP04_CHARGE_AIR_LV3"] = value
						config.blockBodyEffects["PL_WP04_SUPER_CHARGE_LV1"] = value
						config.blockBodyEffects["PL_WP04_SUPER_CHARGE_LV2"] = value
						config.blockBodyEffects["PL_WP04_SUPER_CHARGE_LV3"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Hunting Horn##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Notes [Tone-colored Weapon Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_TONE_COLOR_WHITE"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP05_TONE_COLOR_WHITE"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_RED"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_BLUE"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_LIGHT_BLUE"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_GREEN"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_YELLOW"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_ORANGE"] = value
						config.blockEffects["PL_WP05_TONE_COLOR_PURPLE"] = value
					end
					-- changed, value = imgui.checkbox('Hide PL_WP05_MUSIC [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_MUSIC"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_MUSIC"] = value
					-- end
					changed, value = imgui.checkbox('Hide Melody Self-Buff [White Hunter Flash]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_SLEF_BUFF"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP05_SLEF_BUFF"] = value
					end
					-- changed, value = imgui.checkbox('Hide PL_WP05_SP_HEAL [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_SP_HEAL"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_SP_HEAL"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_WP05_WEAK_NOTES [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_WEAK_NOTES"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_WEAK_NOTES"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_WP05_WEAK_NOTES_PL_REMOVE [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_WEAK_NOTES_PL_REMOVE"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_WEAK_NOTES_PL_REMOVE"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_WP05_WEAK_NOTES_EM_ADD [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_WEAK_NOTES_EM_ADD"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_WEAK_NOTES_EM_ADD"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_WP05_WEAK_NOTES_EM_REMOVE [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_WEAK_NOTES_EM_REMOVE"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_WEAK_NOTES_EM_REMOVE"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_WP05_WEAK_BLAST [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_WEAK_BLAST"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_WEAK_BLAST"] = value
					-- end
					-- changed, value = imgui.checkbox('Hide PL_WP05_JUST_MUSIC_PERFORMANCE [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP05_JUST_MUSIC_PERFORMANCE"])
					-- if changed then
						-- doWrite = true
						-- config.blockEffects["PL_WP05_JUST_MUSIC_PERFORMANCE"] = value
					-- end
					imgui.tree_pop()
				end
				if imgui.tree_node("Switch Axe##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Switch Axe Power Axe [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP08_AXE_ENHANCED"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP08_AXE_ENHANCED"] = value
					end
					changed, value = imgui.checkbox('Hide Switch Axe Amped State [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP08_AWAKE_POWER"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP08_AWAKE_POWER"] = value
						config.blockEffects["PL_WP08_AWAKE_ELEM_FIRE"] = value
						config.blockEffects["PL_WP08_AWAKE_ELEM_WATER"] = value
						config.blockEffects["PL_WP08_AWAKE_ELEM_ELEC"] = value
						config.blockEffects["PL_WP08_AWAKE_ELEM_ICE"] = value
						config.blockEffects["PL_WP08_AWAKE_ELEM_DRAGON"] = value
						config.blockEffects["PL_WP08_AWAKE_DRAGON"] = value
						config.blockEffects["PL_WP08_AWAKE_STAMINA"] = value
						config.blockEffects["PL_WP08_AWAKE_PARALYSE"] = value
						config.blockEffects["PL_WP08_AWAKE_POISON"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Charge Blade##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Charge Blade Gauge [Sword Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP09_SWORD_CHARGE_S"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP09_SWORD_CHARGE_S"] = value
						config.blockEffects["PL_WP09_SWORD_CHARGE_L"] = value
						config.blockEffects["PL_WP09_SWORD_OVERHEAT"] = value
					end
					changed, value = imgui.checkbox('Hide Charge Blade Element Boost [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP09_SHIELD_ENHANCED"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP09_SHIELD_ENHANCED"] = value
					end
					changed, value = imgui.checkbox('Hide Charge Blade Sword Boost [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP09_SWORD_ENHANCED"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP09_SWORD_ENHANCED"] = value
						config.blockEffects["PL_WP09_SWORD_ENHANCED_FIRE"] = value
						config.blockEffects["PL_WP09_SWORD_ENHANCED_WATER"] = value
						config.blockEffects["PL_WP09_SWORD_ENHANCED_ELEC"] = value
						config.blockEffects["PL_WP09_SWORD_ENHANCED_ICE"] = value
						config.blockEffects["PL_WP09_SWORD_ENHANCED_DRAGON"] = value
					end
					changed, value = imgui.checkbox('Hide Charge Blade Power Axe [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP09_AXE_ENHANCED"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP09_AXE_ENHANCED"] = value
						config.blockEffects["PL_WP09_AXE_SHIELD_ENHANCED"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Insect Glaive##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Insect Glaive Kinsect Buffs [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP10_EXTRACT_1"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP10_EXTRACT_1"] = value
						config.blockEffects["PL_WP10_EXTRACT_2"] = value
						config.blockEffects["PL_WP10_EXTRACT_3"] = value
					end
					imgui.tree_pop()
				end
				if imgui.tree_node("Bow##Suppressed_Buff_Glow") then
					changed, value = imgui.checkbox('Hide Bow Charge [Weapon Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_WP11_CHARGE_LV1"])
					if changed then
						doWrite = true
						config.blockEffects["PL_WP11_CHARGE_LV1"] = value
						config.blockEffects["PL_WP11_CHARGE_LV2"] = value
						config.blockEffects["PL_WP11_CHARGE_LV3"] = value
						config.blockEffects["PL_WP11_CHARGE_LV4"] = value
					end
					changed, value = imgui.checkbox('Reduce Bow Charge [Weapon Glow]##Suppressed_Buff_Glow', config.blockBodyEffects["PL_WP11_CHARGE_LV1"])
					if changed then
						doWrite = true
						config.blockBodyEffects["PL_WP11_CHARGE_LV1"] = value
						config.blockBodyEffects["PL_WP11_CHARGE_LV2"] = value
						config.blockBodyEffects["PL_WP11_CHARGE_LV3"] = value
						config.blockBodyEffects["PL_WP11_CHARGE_LV4"] = value
					end
					imgui.tree_pop()
				end
				imgui.tree_pop()
			end
			if imgui.tree_node("Palico Buff Effects##Suppressed_Buff_Glow") then
				changed, value = imgui.checkbox('Hide Healing [Palico Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_HEAL_LOOP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_HEAL_LOOP"] = value
				end
				changed, value = imgui.checkbox('Hide Healing [Palico Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_HEAL"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_HEAL"] = value
				end
				changed, value = imgui.checkbox('Hide Attack Boost [Palico Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_ATTACK_LOOP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_ATTACK_LOOP"] = value
				end
				changed, value = imgui.checkbox('Hide Attack Boost [Palico Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_ATTACK_UP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_ATTACK_UP"] = value
				end
				changed, value = imgui.checkbox('Hide Defense Boost [Palico Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_DEFENCE_LOOP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_DEFENCE_LOOP"] = value
				end
				changed, value = imgui.checkbox('Hide Defense Boost [Palico Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_DEFENCE_UP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_DEFENCE_UP"] = value
				end
				changed, value = imgui.checkbox('Hide Stamina Boost [Palico Glow, Looping]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_STAMINA_LOOP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_STAMINA_LOOP"] = value
				end
				changed, value = imgui.checkbox('Hide Stamina Boost [Palico Glow, Burst on Apply]##Suppressed_Buff_Glow', config.blockEffects["OTOMO_BUF_STAMINA_UP"])
				if changed then
					doWrite = true
					config.blockEffects["OTOMO_BUF_STAMINA_UP"] = value
				end
				imgui.tree_pop()
			end
			if imgui.tree_node("Debuff Effects##Suppressed_Buff_Glow") then
				changed, value = imgui.checkbox('Hide Frenzy: Onset [Hunter Glow, Smoke, Sound]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_FRENZY_INFECT"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_FRENZY_INFECT"] = value
				end
				changed, value = imgui.checkbox('Hide Frenzy: Infected [Smoke, Sound]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_FRENZY_OUTBREAK"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_FRENZY_OUTBREAK"] = value
				end
				changed, value = imgui.checkbox('Hide Frenzy: Cured [Hunter Glow]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_FRENZY_OVERCOME"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_FRENZY_OVERCOME"] = value
				end
				changed, value = imgui.checkbox('Hide Frenzy: Corruption [Hunter Texture]##Suppressed_Buff_Glow', config.blockBadConditionMesh["Virus"])
				if changed then
					doWrite = true
					config.blockBadConditionMesh["Virus"] = value
				end
				changed, value = imgui.checkbox('Hide Blastblight: Sparks [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_BLAST_SIGN"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_BLAST_SIGN"] = value
					config.blockEffects["PL_DEBUF_BLAST"] = value
				end
				changed, value = imgui.checkbox('Hide Bleed: Oww [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_BLEED"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_BLEED"] = value
				end
				changed, value = imgui.checkbox('Hide Bubbleblight: Soapy [Hunter Effect]##Suppressed_Buff_Glow', config.blockBadConditionMesh["EX00_Small"])
				if changed then
					doWrite = true
					config.blockBadConditionMesh["EX00_Small"] = value
					config.blockBadConditionMesh["EX00_Large"] = value
					config.blockEffects["PL_DEBUF_CONDITION_EX_00_S"] = value
					config.blockEffects["PL_DEBUF_CONDITION_EX_00_L"] = value
				end
				changed, value = imgui.checkbox('Hide Dragonblight: Sparks [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_DRAGON"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_DRAGON"] = value
				end
				changed, value = imgui.checkbox('Hide Dragonblight: Corruption [Hunter Texture]##Suppressed_Buff_Glow', config.blockBadConditionMesh["Dragon"])
				if changed then
					doWrite = true
					config.blockBadConditionMesh["Dragon"] = value
				end
				changed, value = imgui.checkbox('Hide Fireblight: Flames [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_FIRE"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_FIRE"] = value
				end
				changed, value = imgui.checkbox('Hide Fireblight: Burns [Hunter Texture]##Suppressed_Buff_Glow', config.blockBadConditionMesh["Fire"])
				if changed then
					doWrite = true
					config.blockBadConditionMesh["Fire"] = value
				end
				changed, value = imgui.checkbox('Hide Poison: Smoke [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_POISON"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_POISON"] = value
				end
				changed, value = imgui.checkbox('Hide Poison: Corruption [Hunter Texture]##Suppressed_Buff_Glow', config.blockBadConditionMesh["Poison"])
				if changed then
					doWrite = true
					config.blockBadConditionMesh["Poison"] = value
				end
				changed, value = imgui.checkbox('Hide Stench: Ick [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_STENCH"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_STENCH"] = value
				end
				changed, value = imgui.checkbox('Hide Thunderblight: Sparks [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_ELEC"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_ELEC"] = value
				end
				changed, value = imgui.checkbox('Hide Waterblight: Soaked [Hunter Effect]##Suppressed_Buff_Glow', config.blockEffects["PL_DEBUF_WATER"])
				if changed then
					doWrite = true
					config.blockEffects["PL_DEBUF_WATER"] = value
				end
				imgui.tree_pop()
			end
			if imgui.tree_node("Weapon Hit Effects##Suppressed_Buff_Glow") then
				local HitElements = {[1] = "FIRE", [2] = "WATER", [3] = "ICE", [4] = "ELEC", [5] = "DRAGON", [6] = "CRITICAL"}
				local HitTypeString = ""
				imgui.text("Check to hide specific types:")
				imgui.text("Fr     Wa    Ic     Th     Dr    Crit")
				for n = 1,6 do
					HitTypeString = "PL_SLASH_"..HitElements[n]
					changed, value = imgui.checkbox("##Suppressed_Buff_Glow_Slash"..HitTypeString, config.blockElementalHitIDs[HitTypeString])
					if changed then
						doWrite = true
						config.blockElementalHitIDs[HitTypeString] = value
					end
					imgui.same_line()
				end
				imgui.text("Slash")
				for n = 1,6 do
					HitTypeString = "PL_STAB_"..HitElements[n]
					changed, value = imgui.checkbox("##Suppressed_Buff_Glow_Stab"..HitTypeString, config.blockElementalHitIDs[HitTypeString])
					if changed then
						doWrite = true
						config.blockElementalHitIDs[HitTypeString] = value
					end
					imgui.same_line()
				end
				imgui.text("Stab")
				for n = 1,6 do
					HitTypeString = "PL_BLOW_"..HitElements[n]
					changed, value = imgui.checkbox("##Suppressed_Buff_Glow_Blunt"..HitTypeString, config.blockElementalHitIDs[HitTypeString])
					if changed then
						doWrite = true
						config.blockElementalHitIDs[HitTypeString] = value
					end
					imgui.same_line()
				end
				imgui.text("Blunt")
				for n = 1,6 do
					HitTypeString = "PL_SHOT_"..HitElements[n]
					changed, value = imgui.checkbox("##Suppressed_Buff_Glow_Bullet"..HitTypeString, config.blockElementalHitIDs[HitTypeString])
					if changed then
						doWrite = true
						config.blockElementalHitIDs[HitTypeString] = value
					end
					imgui.same_line()
				end
				imgui.text("Bullet ")
				for n = 1,6 do
					HitTypeString = "PL_ARROW_"..HitElements[n]
					changed, value = imgui.checkbox("##Suppressed_Buff_Glow_Arrow"..HitTypeString, config.blockElementalHitIDs[HitTypeString])
					if changed then
						doWrite = true
						config.blockElementalHitIDs[HitTypeString] = value
					end
					imgui.same_line()
				end
				imgui.text("Arrow    ")
				imgui.tree_pop()
			end
			if imgui.tree_node("Other##Suppressed_Buff_Glow") then
				changed, value = imgui.checkbox('Hide Monster Wounds [Glow in Focus and Mount]##Suppressed_Buff_Glow', config.blockOther["MONSTER_WOUNDS"])
				if changed then
					doWrite = true
					config.blockOther["MONSTER_WOUNDS"] = value
				end
				changed, value = imgui.checkbox('Hide Monster Exposed Weakness [Glow in Focus]##Suppressed_Buff_Glow', config.blockOther["MONSTER_WEAKNESS"])
				if changed then
					doWrite = true
					config.blockOther["MONSTER_WEAKNESS"] = value
				end
				changed, value = imgui.checkbox('Hide Slinger Ammo [Always Appears Unloaded]##Suppressed_Buff_Glow', config.blockOther["HUNTER_SLINGER"])
				if changed then
					doWrite = true
					config.blockOther["HUNTER_SLINGER"] = value
					ResetHunterSlinger()
				end
				
				imgui.text("   Hides almost the full range of 'Player' and 'Otomo' effects in 'cEffectController'")
				changed, value = imgui.checkbox('Hide Effects Only Outside Active Combat State [Red Minimap Border]##Suppressed_Buff_Glow', config.onlyHideOutOfFullCombat)
				if changed then
					doWrite = true
					config.onlyHideOutOfFullCombat = value
					config.onlyHideOutOfHalfCombat = false
				end
				changed, value = imgui.checkbox('Hide Effects Only Outside Any Combat State [Red or White Minimap Border]##Suppressed_Buff_Glow', config.onlyHideOutOfHalfCombat)
				if changed then
					doWrite = true
					config.onlyHideOutOfHalfCombat = value
					config.onlyHideOutOfFullCombat = false
				end
				imgui.text("   Will override all other settings (except for weapon hit effects).")
				imgui.tree_pop()
			end
			if doWrite then
				json.dump_file(configPath, config)
				loadConfigEnumIDs()
			end
			imgui.end_window()
        else
            drawOptionsWindow = false
        end
    end
end)

log.info("[Persistent Buff Glow Removal] finished loading")