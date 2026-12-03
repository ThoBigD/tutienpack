# Dừng ở bedrock/barrier, tuyệt đối không đào xuyên qua lớp bedrock.
execute if score #slash_depth matu_slash_lane matches ..0 run return 0
execute if block ~ ~ ~ minecraft:bedrock run return 0
execute if block ~ ~ ~ minecraft:barrier run return 0
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/break_block
scoreboard players remove #slash_depth matu_slash_lane 1
execute if score #slash_depth matu_slash_lane matches 1.. positioned ~ ~-1 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/dig_down
