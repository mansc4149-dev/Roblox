game.Players.PlayerAdded:Connect(function(player)
	local leaderstats = player:WaitForChild("leaderstats")
	local power = leaderstats:WaitForChild("Power")

	while player.Parent do
		task.wait(1)
		power.Value += 1
	end
end)
