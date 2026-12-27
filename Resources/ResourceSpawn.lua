local tDirectionTypes = {
	DirectionTypes.DIRECTION_NORTHEAST,
	DirectionTypes.DIRECTION_EAST,
	DirectionTypes.DIRECTION_SOUTHEAST,
	DirectionTypes.DIRECTION_SOUTHWEST,
	DirectionTypes.DIRECTION_WEST,
	DirectionTypes.DIRECTION_NORTHWEST
}
	
function SpawnTropicalFishOnMap()
	local iTurn = Game.GetGameTurn()

	if iTurn > 0 then return end

	local eResourceTropicalFish = GameInfoTypes.RESOURCE_TROPICAL_FISH
	local ePlotOcean = PlotTypes.PLOT_OCEAN
	local eTerrainCoast = TerrainTypes.TERRAIN_COAST
	
	local iNumberOfFishToSpawn = (Map.GetWorldSize() + 1) * 2 - 1 -- it means that we can spawn 3, 5, 7, 9, 11 and 13 Tropical Fish respectively
	local fMaximumLatitude = 0.55
	
	local iW, iH = Map.GetGridSize()
	local bIsCloseToEquator = false
	local tPotentialTropicalFishSpots = {}

	for i = 0, Map.GetNumPlots() - 1 do
		bIsCloseToEquator = false
		local pPlot = Map.GetPlotByIndex(i)
		local eTerrainType = pPlot:GetTerrainType()
		local eResourceType = pPlot:GetResourceType()
		local eFeatureType = pPlot:GetFeatureType()

		if eTerrainType == eTerrainCoast and eResourceType == -1 and eFeatureType == -1 then
			local iX, iY = pPlot:GetX(), pPlot:GetY()
			
			if (iY >= (iH / 2)) then	
				-- Upper half of map;
				if (math.abs((iH / 2) - iY)/(iH / 2)) < fMaximumLatitude then
					bIsCloseToEquator = true
				end
			else
				-- Lower half of map;
				if (math.abs((iH / 2) - iY + 1)/(iH / 2)) < fMaximumLatitude then
					bIsCloseToEquator = true
				end
			end

			if bIsCloseToEquator then
				for i, direction in ipairs(tDirectionTypes) do
					local pAdjacentPlot = Map.PlotDirection(iX, iY, direction)
					local eAdjacentPlotType = pAdjacentPlot:GetPlotType()

					if eAdjacentPlotType ~= ePlotOcean then
						table.insert(tPotentialTropicalFishSpots, pPlot)
						break
					end
				end
			end		
		end
	end

	print("TROPICAL_FISH_SPOTS", #tPotentialTropicalFishSpots)

	if #tPotentialTropicalFishSpots == 0 then 
		print("TROPICAL_FISH_NOT_ENOUGH_SPOTS_FOR_SPAWNING")
		return
	end

	local pRandomPlot = nil
	local iNumberOfFishSpawned = 0
	local bIsNearAnotherTropicalFish = false

	repeat
		bIsNearAnotherTropicalFish = false
		pRandomPlot = table.remove(tPotentialTropicalFishSpots, Game.Rand(#tPotentialTropicalFishSpots, "Place a Tropical Fish") + 1)
		
		for i, direction in ipairs(tDirectionTypes) do
			local pAdjacentPlot = Map.PlotDirection(pRandomPlot:GetX(), pRandomPlot:GetY(), direction)
			local eAdjacentResourceType = pAdjacentPlot:GetResourceType()

			if eAdjacentResourceType == eResourceTropicalFish then
				bIsNearAnotherTropicalFish = true
				break
			end
		end
		
		if not bIsNearAnotherTropicalFish then
			pRandomPlot:SetResourceType(eResourceTropicalFish, 1)
			iNumberOfFishSpawned = iNumberOfFishSpawned + 1
			print("TROPICAL_FISH_PLACED", iNumberOfFishSpawned, pRandomPlot:GetX(), pRandomPlot:GetY())
		else
			print("TROPICAL_FISH_OMITTED", pRandomPlot:GetX(), pRandomPlot:GetY())
		end
	until(iNumberOfFishSpawned >= iNumberOfFishToSpawn or #tPotentialTropicalFishSpots == 0)
end
Events.LoadScreenClose.Add(SpawnTropicalFishOnMap)