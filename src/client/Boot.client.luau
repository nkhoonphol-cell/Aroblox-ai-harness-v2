--!strict
-- Client Bootstrap: verifies Shared modules, Contracts, and Remotes folder.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Contracts = require(Shared:WaitForChild("Contracts"))
local Logger = require(Shared:WaitForChild("Logger"))

local remotes = ReplicatedStorage:WaitForChild("Remotes")
local _horn = remotes:WaitForChild(Contracts.Remotes.TriggerHorn)
Logger.info("Boot", "Client initialized & Contracts reachable.")
