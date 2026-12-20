-- MASTERASHAN SUCK MY DICK.lua — character loader (NOT ui.util, NOT 2.lua) (JVC HAMSE CHEATS)
-- Downloads MASTERASHAN SUCK MY DICK.lua from your Worker and runs it. Do not rename.
local API_URL = "https://jvc-hamse-masterashan-suck-my-dick-lua.hamse.workers.dev/"
local FILE = "MASTERASHAN SUCK MY DICK.lua"
local function fetchPayload()
  local httpManager
  pcall(function() httpManager = ModuleManager.GetModule("http_manager") end)
  if not httpManager or type(httpManager.Post) ~= "function" then return nil end
  local done, result = false, nil
  httpManager:Post(API_URL, {["Content-Type"]="application/x-www-form-urlencoded"}, "key_path=" .. FILE, nil,
    function(success, body) result = success and body or nil done = true end)
  local t = 0 while not done and t < 300 do t = t + 1 end
  return result
end
local body = fetchPayload()
if body and #body > 0 then
  local loader = loadstring or load
  local fn = loader and loader(body, "@" .. FILE)
  if fn then return fn() end
end
