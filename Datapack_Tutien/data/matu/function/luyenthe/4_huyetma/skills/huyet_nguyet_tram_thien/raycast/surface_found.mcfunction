# Chạy tại block mặt đất đầu tiên tìm được trên cột X/Z này.
scoreboard players set #surface_found matu_slash_lane 1
execute if block ~ ~ ~ minecraft:bedrock run return 0
execute if block ~ ~ ~ minecraft:barrier run return 0
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/break_block
execute if score #slash_lane matu_slash_lane matches 3.. run return 0

# Hào trung tâm sâu 2 block cơ bản + 2 block mỗi linh hồn, giữ trần 16 block.
# Bề rộng hiện tại vẫn tăng 2 block tổng mỗi linh hồn; giới hạn cũ không đổi.
scoreboard players set #slash_depth matu_slash_lane 2
scoreboard players operation #depth_bonus matu_slash_lane = @p[tag=matu_tramthien_caster] matu_tramthien_souls
scoreboard players operation #depth_bonus matu_slash_lane *= #depth_per_soul matu_slash_lane
scoreboard players operation #slash_depth matu_slash_lane += #depth_bonus matu_slash_lane
execute if score #slash_depth matu_slash_lane matches 17.. run scoreboard players set #slash_depth matu_slash_lane 16
execute if score #slash_lane matu_slash_lane matches 1 run scoreboard players operation #slash_depth matu_slash_lane /= #depth_div2 matu_slash_lane
execute if score #slash_lane matu_slash_lane matches 2 run scoreboard players operation #slash_depth matu_slash_lane /= #depth_div4 matu_slash_lane
# Vành ngoài vẫn phá tối thiểu 2 lớp để không để lại các cột đất lởm chởm.
# Tâm và hai làn kế cận vẫn sâu hơn, tăng theo linh hồn và giữ trần 16.
execute if score #slash_lane matu_slash_lane matches 3.. run scoreboard players set #slash_depth matu_slash_lane 2
execute if score #slash_depth matu_slash_lane matches ..0 run scoreboard players set #slash_depth matu_slash_lane 1
scoreboard players remove #slash_depth matu_slash_lane 1
execute if score #slash_depth matu_slash_lane matches 1.. positioned ~ ~-1 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/dig_down
