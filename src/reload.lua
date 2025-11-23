---@meta _
-- globals we define are private to our plugin!
---@diagnostic disable: lowercase-global

-- this file will be reloaded if it changes during gameplay,
-- 	so only assign to values or define things here.

function prefix_SetupMap()
	--print('Map is loading, here we might load some packages.')
	-- LoadPackages({Name = package_name_string})
end

function changeZoom()
	if CurrentRun and CurrentRun.CurrentRoom then
		local tmpCurrentRoom = CurrentRun.CurrentRoom

		local previousZoomFraction = tmpCurrentRoom.ZoomFraction
		if previousZoomFraction <= 0.2 then
			newZoom = 0.6
		else
			newZoom = previousZoomFraction - 0.1
		end

		FocusCamera({ Fraction = newZoom, Duration = 0.5 })
		tmpCurrentRoom.ZoomFraction = newZoom
	end
end

function showChamberName()
	if CurrentRun and CurrentRun.CurrentRoom then
		local tmpCurrentRoom = CurrentRun.CurrentRoom

		modutil.mod.Hades.PrintDisplay(tmpCurrentRoom.Name, 2, Color.Red)
		HideCombatUI("foo")
	end
end

function forceNextRoom()
	rom.log.warning('blablabla')
	ForceNextRoom = "F_Story01"

	-- apparently bugs if recreating the same room that we're in
	-- SGG dev/test code: Stomp any rooms already assigned to doors
	for doorId, door in pairs( MapState.OfferedExitDoors ) do
		local room = door.Room
		if room ~= nil then
			local forcedRoomData = RoomData[ForceNextRoom]
			local forcedRoom = CreateRoom( forcedRoomData )
			AssignRoomToExitDoor( door, forcedRoom )
		end
	end

	--Maybe instead, rewrite the whole data sets
	--RoomData[F_MiniBoss01/02/03] ForceAtBiomeDepthMin = 999, ForceAtBiomeDepthMax = 999,
	--RoomData[F_PreBoss01] ForceAtBiomeDepthMin = ??, ForceAtBiomeDepthMax = ??
	--RoomData[F_Reprieve01] ForceAtBiomeDepthMin = 999, ForceAtBiomeDepthMax = 999,
	--RoomData[F_Story01] ForceAtBiomeDepthMin = 999, ForceAtBiomeDepthMax = 999,
	--RoomData[F_Shop01] ForceAtBiomeDepthMin = 999, ForceAtBiomeDepthMax = 999,
	--RoomData[F_Combat01] ForceAtBiomeDepthMin = ??, ForceAtBiomeDepthMax = ??,
	--and also maybe we'll need to change MaxAppearancesThisBiome to 2 ?
	--and also maybe change the encouter set to add every room in triple to ensure the next room will be the right one
	--EncounterSets.FEncountersDefault,


	--MaxAppearancesThisBiome
end

-------------------------------------------------------------------
-- This function is part of the mod creation guide from the wiki --
-------------------------------------------------------------------