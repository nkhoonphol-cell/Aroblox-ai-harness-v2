--!strict
-- Server Bootstrap:
-- 1. Auto-creates ReplicatedStorage/Remotes from Contracts.luau.
-- 2. Moves Workspace/_Templates into ServerStorage at runtime so CollectionService:GetTagged()
--    never picks up prefab templates during gameplay.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Contracts = require(Shared:WaitForChild("Contracts"))
local Logger = require(Shared:WaitForChild("Logger"))

local function ensureRemotesFolder(): Folder
	local existing = ReplicatedStorage:FindFirstChild("Remotes")
	if existing and existing:IsA("Folder") then
		return existing
	end
	local folder = Instance.new("Folder")
	folder.Name = "Remotes"
	folder.Parent = ReplicatedStorage
	return folder
end

local function isolateStudioTemplates()
	local templates = workspace:FindFirstChild("_Templates")
	if templates then
		templates.Parent = ServerStorage
		Logger.info("Boot", "Moved Workspace/_Templates to ServerStorage for runtime safety.")
	end
end

local remotes = ensureRemotesFolder()
for _, remoteName in pairs(Contracts.Remotes) do
	if not remotes:FindFirstChild(remoteName) then
		local ev = Instance.new("RemoteEvent")
		ev.Name = remoteName
		ev.Parent = remotes
	end
end

isolateStudioTemplates()
Logger.info("Boot", "Server initialized & Remotes synced from Contracts.")
