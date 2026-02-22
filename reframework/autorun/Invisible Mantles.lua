log.info("[Invisible Mantles] started loading")

local showDebug = false
local context = nil

local configPath = "Invisible_Mantles_Config.json"
local drawOptionsWindow = false

local config = {
	version = "1.0.0",
	hideAll = true,
	GhillieSuit = false, --Ghillie
	FudouSuit = false, --Rocksteady
	HealSuit = false, --Mending
	KaihiSuit = false, --Evasion
	KyoukaSuit = false --Corrupted
	}

local function fixConfig()
	if config.version == "0.9.0" then
		config.version = "1.0.0"
		config.FudouSuit = false
		config.HealSuit = false
		config.KaihiSuit = false
		config.KyoukaSuit = false
		json.dump_file(configPath, config)
	end
end

if json ~= nil then
    file = json.load_file(configPath)
    if file ~= nil then
		config = file
		fixConfig()
    else
        json.dump_file(configPath, config)
    end
end

local function logDebug(argStr)
	if showDebug then
		log.info("[Invisible Mantles] "..tostring(argStr));
	end
end

sdk.hook(sdk.find_type_definition("app.mcHunterArmorControl"):get_method("updateMantleParts"),
function(args)
	context = sdk.to_managed_object(args[2])
	if context:get_field("_MantleObj") and (config.hideAll or (config[context:get_field("_MantleObj"):call("get_Name")]))then
		local mantleObj = context:get_field("_MantleObj")
		logDebug("Proscribed Mantle found, type '"..mantleObj:call("get_Name").."'. Removing...")
		context:set_field("_IsPutOffMantleRequest", true)
	end
end,
function(retval)
	if context then 
		
	end
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.mcHunterArmorControl"):get_method("onUpdateOtherMantleDraw()"),
function(args)
	context = sdk.to_managed_object(args[2])
	local VisualParam = sdk.to_managed_object(context:call("getArmorVisualParam(app.ArmorDef.ARMOR_PARTS)", 0))
	local HeadScale = VisualParam:get_field("_HeadObjScale")
	logDebug("_HeadObjScale:"..tostring(HeadScale))
	local PlayerFace = context:get_field("_Chara"):call("getFaceParts()")
	local FaceMesh = PlayerFace:call("getComponent(System.Type)", sdk.typeof('via.render.Mesh')) 
	if HeadScale < 0.98 and context:get_field("_IsPutOffMantleRequest") then
		logDebug("Small head for armor! Hiding head mesh")
        FaceMesh:call("set_Enabled(System.Boolean)", false)
	end
end,
function(retval)
	return retval;
end
)

sdk.hook(sdk.find_type_definition("app.mcActiveSkillController"):get_method("endASkillWearMantleEffectiveTimer(System.Boolean, System.Boolean)"),
function(args)
	context = sdk.to_managed_object(args[2])
	logDebug("mcActiveSkillController.endASkillWearMantleEffectiveTimer")
	local PlayerFace = context:get_field("_Hunter"):call("getFaceParts()")
	local FaceMesh = PlayerFace:call("getComponent(System.Type)", sdk.typeof('via.render.Mesh')) 
	if not FaceMesh:call("get_Enabled()") then
		logDebug("Restoring head mesh")
        FaceMesh:call("set_Enabled(System.Boolean)", true)
	end
end,
function(retval)
	return retval;
end
)

re.on_draw_ui(function()
	if imgui.button("[Invisible Mantles] Options##Invisible_Mantles") then
		drawOptionsWindow = true
	end
	
    if drawOptionsWindow then
        if imgui.begin_window("Invisible Mantles Options##Invisible_Mantles", true, 64) then
			local doWrite = false
			changed, value = imgui.checkbox('Hide All Mantles##Invisible_Mantles', config.hideAll)
			if changed then
				doWrite = true
				config.hideAll = value
			end
			imgui.text("If not, then:")
			changed, value = imgui.checkbox('Hide Ghillie Mantle##Invisible_Mantles', config.GhillieSuit)
			if changed then
				doWrite = true
				config.GhillieSuit = value
			end
			changed, value = imgui.checkbox('Hide Rocksteady Mantle##Invisible_Mantles', config.FudouSuit)
			if changed then
				doWrite = true
				config.FudouSuit = value
			end
			changed, value = imgui.checkbox('Hide Mending Mantle##Invisible_Mantles', config.HealSuit)
			if changed then
				doWrite = true
				config.HealSuit = value
			end
			changed, value = imgui.checkbox('Hide Evasion Mantle##Invisible_Mantles', config.KaihiSuit)
			if changed then
				doWrite = true
				config.KaihiSuit = value
			end
			changed, value = imgui.checkbox('Hide Corrupted Mantle##Invisible_Mantles', config.KyoukaSuit)
			if changed then
				doWrite = true
				config.KyoukaSuit = value
			end
			
			if doWrite then
				json.dump_file(configPath, config)
			end
			imgui.end_window()
        else
            drawOptionsWindow = false
        end
    end
end)

log.info("[Invisible Mantles] finished loading")