require "gma3_helpers"


local pluginName = select(1, ...)
local componentName = select(2, ...)
local signalTable = select(3, ...)
local myHandle = select(4, ...)


-- Almost never tested

-- Github: https://github.com/kinglevel
-- Instagram: @kinglevel
-- Please commit or post updates for the community.





local function KingArt()

	local str = [[
 
 
                      /mMMMm\
                      |M3*3M|
                      \mMMMm/
                        /N\
                        M*M
         /vv\          |MMM|          /vv\
        |N33N|         |M*M|         |N33N|
         \o*o\         |MMM|         /o*o/
            \*\       |MM*MM|       /*/
/:M:\       \no\      |MMMMM|      /on/       /:M:\
|3*3N|       \*b\     |MM*MM|     /d*/       |N3*3|
 \dob/       \mMm\   |MMMMMMN|   /mMm/       \dob/
    |MM\      \M*Ms\ |MMM*MMM| /sM*M/      /MM|
    \MMMM\    |MMMMMMMMM###MMMMMMMMM|    /MMMM/
     |MMMMMbo-NMMMMMM###MMM###MMMMMMN-odMMMMM|
      \MMMMMMNMMMM###MM_SUM_MM###MMMMNMMMMMM/
       \MMMMMMM###MMM#LEDVARD#MMM###MMMMMMM/
        \MMM###MMM###MMM###MMM###MMM###MMM/
         \##MMM###MMM###MMM###MMM###MMM##/
         |mmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm|
         .///////////////M\\\\\\\\\\\\\\\.
     .odNMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMNbo.
 
"Vision will blind. Severance ties. Median am I. True are all lies"

 
 
 
]]

	for line in string.gmatch(str, "[^\n]+") do
		Printf(line)
	end

end


------------------------------------------------------------
--- Constants
------------------------------------------------------------
local RangeLow = 1
local RangeHigh = 512


local DmxLowChn = 511
local DmxHighChn = 512


------------------------------------------------------------
-- Plugin functions
------------------------------------------------------------
--- Convert a universe number to 16-bit hi/lo values

local function UniverseTo16(universe)

    local low = math.floor(universe / 256)
    local high = universe % 256

    return low, high
end

--- Set the universe identifier for a given universe
local function SetUniverseIdentifier(universe, low, high, is16Bit)


    local HighCmd = "DmxUniverse " .. universe .. ".".. DmxHighChn .. " at " .. high
    Cmd(HighCmd)

    if is16Bit == true then
        local LowCmd = "DmxUniverse " .. universe .. ".".. DmxLowChn .. " at " .. low
        Cmd(LowCmd)
    end


end



--- Set and calcs universe identifiers for a range of universes
local function UniverseRange(start, stop, is16Bit)

    for i = start, stop do
        local low, high = UniverseTo16(i)

        SetUniverseIdentifier(i, low, high, is16Bit)
    end

end




local function ReleaseUniverse(start, stop)

    for i = start, stop do

        local hicmd = "off DmxUniverse " .. i .. ".".. DmxLowChn
        local locmd = "off DmxUniverse " .. i .. ".".. DmxHighChn

        Cmd(hicmd .. "; " .. locmd)

    end
end



local function Menu()
        local accept = MessageBox(
        {
            title = pluginName,
            message = "This will set the last channels on every universe as a identifier\n\n8-Bit (Only Chn 512)\n16-Bit (Chn 511 and 512)\n\nUse a DMX tester with a display to read it while building or looking for issues in your rig",
            commands = {
                {value = 99, name = "Cancel"},
                {value = 10, name = "Release"},
                {value = 2, name = "16-bit"},
                {value = 1, name = "8-Bit"},
            }
        }
    )

    return accept
end





------------------------------------------------------------
-- Plugin entry
------------------------------------------------------------
local function main(display_handle)

    -- For the meows
    KingArt()

    -- Get Answer
    local answer = Menu()

    -- Cancel
    if answer.result == 99 then
        return
    end

    -- 8-Bit
    if answer.result == 1 then
        UniverseRange(RangeLow, RangeHigh, false)
        return
    end

    -- 16-Bit
    if answer.result == 2 then
        UniverseRange(RangeLow, RangeHigh, true)
        return
    end

    -- ReleaseUniverse
    if answer.result == 10 then
        ReleaseUniverse(RangeLow, RangeHigh)
        return
    end


end





return main