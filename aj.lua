-- aj.lua  (MacSploit edition)
local Teleport = game:GetService("TeleportService")
local Http     = game:GetService("HttpService")
local PLACE_ID = 109983668079237
local ws       = WebSocket.connect("ws://localhost:5553")

ws.OnMessage:Connect(function(msg)
    local ok, data = pcall(Http.JSONDecode, Http, msg)
    if ok and data.jobid then
        Teleport:TeleportToPlaceInstance(PLACE_ID, data.jobid)
    end
end)
print("Brainrot AJ connected to GitHub version")
