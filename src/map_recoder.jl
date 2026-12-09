using JSON

include("map.jl")
include("map_coder.jl")

#string is the map directory position, output is the position/name of the resulting file
function recodeMap(map::String, output::String)
  #mapJson = readdir(map) #would add safety checks but statistically no one else is ever using this. sry!
  parsedMap = JSON.parsefile(map, dicttype=Map)
  print(parsedMap)
  encodeMap(parsedMap, output)
end
