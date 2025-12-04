-- BizHawk Lua script for Super Mario 64 Mario position and speed display
-- Mario struct base: 0x1E1940 (custom version override)
-- Float reads with big-endian true

while true do
    local base = 0x1E1940
    
    -- read positions (floats)
    local x_pos = memory.readfloat(0x801e1a2c, true)
    local y_pos = memory.readfloat(0x801e1a28, true)
    local z_pos = memory.readfloat(0x801e1a24, true)
    
    -- read speeds (floats)
	local h_speed = memory.readfloat(0x801e1998, true)
	local v_speed = memory.readfloat(0x801e1990, true)
    
    -- Screen dimensions for positioning at bottom (update every frame)
    local screen_height = client.screenheight()
    local y_offset = screen_height - 65
    
    -- Draw text lines
    gui.text(12, y_offset, string.format("mario: %.1f, %.1f, %.1f", x_pos, z_pos, y_pos))
    gui.text(12, y_offset + 20, string.format("Hspeed: %.1f", h_speed))
    gui.text(12, y_offset + 40, string.format("Vspeed: %.1f", v_speed))
    
    emu.frameadvance()
end