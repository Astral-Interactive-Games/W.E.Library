-- File: ReplicatedStorage['W.E.Library'].Include.ErrorHandler

--[[
    This module provides error handling utilities for the Wander Engine library.
    It includes functions for logging errors, displaying error messages, and
    handling errors gracefully.
]]--

local ErrorHandler = {}

ErrorHandler.API = {}
function ErrorHandler.API.PackageNotFound(packageName: string): any
    return warn("The package '" .. packageName .. "' does not exist in the API.")
end

ErrorHandler.Loader = {}
function ErrorHandler.Loader.KeyNotExist(key: string): any
    return warn("The key '" .. key .. "' does not exist in the Loader.")
end

function ErrorHandler.Loader.MetadataNotFound(packageName: string): any
    return warn("The Metadata for package '" .. packageName .. "' does not exist.")
end

function ErrorHandler.Loader.InvalidMetadata(packageName: string): any
    return warn("The Metadata for package '" .. packageName .. "' is invalid or not a table.")
end

function ErrorHandler.Loader.MissingMetadataField(packageName: string, fieldName: string): any
    return warn("The Metadata for package '" .. packageName .. "' is missing the required field: '" .. fieldName .. "'.")
end

function ErrorHandler.Loader.InvalidDependency(packageName: string, dependencyName: string): any
    return warn("The dependency '" .. dependencyName .. "' is invalid or not found in package '" .. packageName .. "'.")
end

function ErrorHandler.Loader.InvalidPathError(packageName: string, path: string): any
    return warn("The path '" .. path .. "' could not be resolved in package '" .. packageName .. "'.")
end

return ErrorHandler