game.Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local power = Instance.new("IntValue")
	power.Name = "Power"
	power.Value = 0
	power.Parent = leaderstats
end)
