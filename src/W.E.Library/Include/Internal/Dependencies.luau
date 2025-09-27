-- File: ReplicatedStorage['W.E.Library'].Include.Internal.Dependencies

--[[
    This module provides a function for checking package dependencies.
    It returns true if all dependencies are met, and false otherwise.
]]--

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WELibrary = ReplicatedStorage:WaitForChild("W.E.Library")

local Include = WELibrary:WaitForChild("Include")
local ErrorHandler = require(Include:WaitForChild("ErrorHandler"))

local Dependencies = {}

function Dependencies.check(packageName: string, packageDependencies: { string }): boolean
    if #packageDependencies == 0 then return true end

    for _, dependency in ipairs(packageDependencies) do
        for index, package in ipairs(packageDependencies) do 
            if package.Name == dependency then 
                table.remove(packageDependencies, index)
                break
            end
        end
    end

    if #packageDependencies > 0 then 
        for _, dependency in ipairs(packageDependencies) do
            ErrorHandler.Loader.InvalidDependency(packageName, dependency)
        end
        return false
    end

    return true
end

return Dependencies