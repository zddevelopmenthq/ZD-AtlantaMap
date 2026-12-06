local resource = GetCurrentResourceName()
local textureName = 'zd_atlanta_' .. resource:gsub('[^%w_]', '_')
local width, height = 3200, 4096
local overlay, dui, drawn
local postals = {}
for _, entry in ipairs(Atlanta.postals) do postals[entry[1]] = entry end
local function notify(message)
 TriggerEvent('chat:addMessage', {color={182,76,255}, args={'ZD Atlanta Map',message}})
end
RegisterCommand('postal', function(_, args)
 local code = args[1]
 if not code then notify('Usage: /postal <number> | Example: /postal 450') return end
 local entry = postals[code]
 if not entry then notify('Postal '..code..' not found. Valid codes: 301–600.') return end
 SetNewWaypoint(entry[2]+0.0, entry[3]+0.0)
 notify('GPS waypoint set to postal '..entry[1])
end,false)
CreateThread(function()
 TriggerEvent('chat:addSuggestion','/postal','Set a GPS waypoint to a map postal',{{name='number',help='301–600'}})
end)
local function waitFor(predicate)
 local deadline=GetGameTimer()+10000
 repeat if predicate() then return true end Wait(50) until GetGameTimer()>=deadline
 return false
end
CreateThread(function()
 while not IsMinimapRendering() do Wait(250) end
 overlay=AddMinimapOverlay('MINIMAP_LOADER.gfx')
 if not waitFor(function() return HasMinimapOverlayLoaded(overlay) end) then print('[ZD Atlanta Map] Overlay load failed') return end
 local encoded=json.encode(Atlanta):gsub('([^%w%-%_%.~])',function(c) return ('%%%02X'):format(c:byte()) end)
 dui=CreateDui(('https://cfx-nui-%s/html/map.html#%s'):format(resource,encoded),width,height)
 if not waitFor(function() return IsDuiAvailable(dui) end) then print('[ZD Atlanta Map] DUI load failed') return end
 local dictionary=CreateRuntimeTxd(textureName)
 CreateRuntimeTextureFromDuiHandle(dictionary,textureName,GetDuiHandle(dui))
 local b=Atlanta.bounds
 SetMinimapOverlayDisplay(overlay,0.0,0.0,100.0,100.0,100.0)
 if CallMinimapScaleformFunction(overlay,'ADD_SCALED_OVERLAY') then
  ScaleformMovieMethodAddParamTextureNameString(textureName)
  ScaleformMovieMethodAddParamTextureNameString(textureName)
  ScaleformMovieMethodAddParamFloat((b.west+b.east)/2.0)
  ScaleformMovieMethodAddParamFloat((b.south+b.north)/2.0)
  ScaleformMovieMethodAddParamFloat(0.0)
  ScaleformMovieMethodAddParamFloat((b.east-b.west)/width*100.0)
  ScaleformMovieMethodAddParamFloat((b.north-b.south)/height*100.0)
  ScaleformMovieMethodAddParamInt(100)
  ScaleformMovieMethodAddParamBool(true)
  EndScaleformMovieMethod()
  drawn=true
  print('[ZD Atlanta Map] Overlay submitted')
  -- Never clear the DUI canvas. Adjust native overlay opacity instead.
  local previous = -1
  while true do
   local alpha = 100.0
   if Atlanta.pauseMapOnly and not IsPauseMenuActive() then
    alpha = 0.0
   end
   if alpha ~= previous then
    SetMinimapOverlayDisplay(overlay,0.0,0.0,100.0,100.0,alpha)
    previous = alpha
   end
   Wait(0)
  end
 else print('[ZD Atlanta Map] Overlay function unavailable') end
end)
AddEventHandler('onResourceStop',function(name)
 if name~=resource then return end
 if drawn and CallMinimapScaleformFunction(overlay,'REM_OVERLAY') then ScaleformMovieMethodAddParamInt(0) EndScaleformMovieMethod() end
 TriggerEvent('chat:removeSuggestion','/postal')
 if dui then DestroyDui(dui) end
end)
