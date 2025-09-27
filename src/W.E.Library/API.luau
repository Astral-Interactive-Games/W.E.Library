-- File: ReplicatedStorage.['W.E.Library'].API

--[[
    Wander Engine Library API Module
    Version: 1.0.0
    Date: 2025.09.27
    Author: Astral Interactive Games

    This module provides the API for the Wander Engine Library.
    It includes functions and services for interacting with the library's features.

    Usage:
        local API = require(game.ReplicatedStorage['W.E.Library'].API)
        local package = API.Package -- Retrieves the package or an error message if it doesn't exist.

    License: GNU General Public License v3.0
    See LICENSE.luau for details.

    For more information, visit:
    https://github.com/Astral-Interactive-Games/W.E.Library
]]--

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WELibrary = ReplicatedStorage:WaitForChild("W.E.Library")

local Include = WELibrary:WaitForChild("Include")
local ErrorHandler = require(Include:WaitForChild("ErrorHandler"))
local WELoader = require(Include:WaitForChild("Loader"))

-- API Implementation
-- This section contains the implementation details for the API.
-- It is responsible for defining the functions and services exposed by the API.
-- These may include utility functions, data structures, and other components.
--
-- Please do not modify this file directly.
local API = {}:: {
    --[Internal API]---------
    version: string,
    author: string,
    license: string,
    licenseinfo: string,

    --[Loader API]-----------
    logging: {
        log: (message: string, level: string) -> nil,
        getLevel: (name: string) -> {index: number, flags: {string}},
        addLevel: (name: string, index: number, flags: {string}?, autoFixIndex: boolean) -> boolean,
        removeLevel: (name: string) -> { },
        getLogs: () -> { string },
        clearLogs: () -> { },

        -- Additional logging methods can be added here
        info: (message: string) -> nil,
        warn: (message: string) -> nil,
        error: (message: string) -> nil
        -- ...
    }
}

-- Helper function to handle package retrieval
local function handler(key: any): any
    return WELoader.__fields[key] or WELoader.__packages[key] or false
end

setmetatable(API, {
    __index = function(_, key: string): any
        return handler(key) or ErrorHandler.API.PackageNotFound(key)
    end
})

return API
