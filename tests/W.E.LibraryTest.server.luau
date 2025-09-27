local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WELibrary = ReplicatedStorage:WaitForChild("W.E.Library")

local API = require(WELibrary:WaitForChild("API"))
local nonExistentPackage = API.nonExistentPackage -- This package does not exist.

print(nonExistentPackage) -- This should trigger the error handler and log a warning.
print(API.version) -- This should print the version if it exists.

local logging = API.logging

logging.log("message1", "INFO")
logging.log("message2", "INFO")

logging.log("message3", "ERROR")

logging.info("message4")