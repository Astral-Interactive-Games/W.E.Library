-- File: ReplicatedStorage['W.E.Library'].Include.Loader

--[[
    Entry Point of the Wander Engine Library Loading System
    Version: 1.0.0
    Date: 2025.09.27
    Author: Astral Interactive Games

    This module provides loading utilities for the Wander Engine library.
    It includes functions for loading assets, modules, and other resources.

    Packages should be placed in `ReplicatedStorage['W.E.Library'].Lib` for better organization
    and automatic loading.
    
    License: GNU General Public License v3.0
    See LICENSE.luau for details.
    
    For more information, visit:
    https://github.com/Astral-Interactive-Games/W.E.Library
]]--

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WELibrary = ReplicatedStorage:WaitForChild("W.E.Library")

local Lib = WELibrary:WaitForChild("Lib")
local Include = WELibrary:WaitForChild("Include")
local Internal = Include:WaitForChild("Internal")

local ErrorHandler = require(Include:WaitForChild("ErrorHandler"))
local WELibraryConfig = require(Include:WaitForChild("Config"))

local InternalAPI = require(Internal:WaitForChild("InternalAPI"))
local Dependencies = require(Internal:WaitForChild("Dependencies"))
local ResolvePath = require(Internal:WaitForChild("ResolvePath"))

local PriorityPackages = {}
local StandardPackages = {}
local PackageMetadata = {}

local Loader = {}
Loader.__packages = {} :: { [string]: any }
Loader.__fields = {} :: { [string]: any }

setmetatable(Loader, {
    __index = function(_, key: string): string
        return ErrorHandler.Loader.KeyNotExist(key)
    end
})

local function __loadPackage(): boolean
    local function loadFrom(container: {string})
        for name, module in pairs(container) do
            Loader.__packages[name] = require(module)
            local metadata = PackageMetadata[name]
            for key, value in pairs(metadata) do
                Loader.__packages[name][key] = value
            end
        end
    end
    
    if WELibraryConfig.PriorityPackages then 
        for _, packageGroup in pairs(PriorityPackages) do 
            loadFrom(packageGroup)
        end
        return true
    end
    loadFrom(StandardPackages)
    return true
end

local function __checkMetadata(package: Instance): boolean
    local metadataFile = package:FindFirstChild("Metadata")
    if not metadataFile or not metadataFile:IsA("ModuleScript") then
        ErrorHandler.Loader.MetadataNotFound(package.Name)
        return false
    end

    local metadata = require(metadataFile)
    if type(metadata) ~= "table" then
        ErrorHandler.Loader.MetadataNotFound(package.Name)
        return false
    end

    local requiredFields = {
        "Name",
        "Version",
        "Description",
        "Main",
        "Author",
        "License",
        "Repository",
        "Dependencies",
        "Files"
    }

    for _, field in ipairs(requiredFields) do
        if not metadata[field] then
            ErrorHandler.Loader.MissingMetadataField(package.Name, field)
            return false            
        end
    end

    if not Dependencies.check(package.Name, metadata.Dependencies) then
        return false
    end

    return metadata
end

local function __loadInternalPackage(): {}
    Loader.__fields = InternalAPI
    return Loader.__fields
end

local function __registerPackage(): {}
    for _, child in ipairs(Lib:GetChildren()) do
        if not child:IsA("Folder") or not child.Name:match("^[A-Za-z_]+$") or child.Name == "site-packages" then continue end
        
        local metadata = __checkMetadata(child)
        if not metadata then continue end

        local mainFile = ResolvePath.resolve(metadata.Name, child, metadata.Main)
        if not mainFile then continue end

        if WELibraryConfig.PriorityPackages and metadata.Priority then
            if PriorityPackages[#metadata.Dependencies] == nil then 
                PriorityPackages[#metadata.Dependencies] = {}
            end
            PriorityPackages[#metadata.Dependencies][metadata.Name] = mainFile
        else 
            StandardPackages[metadata.Name] = mainFile
        end
         PackageMetadata[metadata.Name] = metadata
    end
    
    __loadPackage()
    return Loader.__packages
end
__loadInternalPackage()
__registerPackage()

return Loader