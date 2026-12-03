# ==================== TỪNG BƯỚC RAYCAST TRẢM THIÊN (ĐỘ DÀI DỌC DYNAMIC TỐI ĐA 70 BLOCK) ====================

scoreboard players add @p[tag=matu_tramthien_caster] matu_raycast_step 1

# 1. Quét tâm chính diện (Center: ^0 ^ ^)
scoreboard players set #slash_lane matu_slash_lane 0
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/hitbox

# 2. Quét mở rộng sang trái (Bắt đầu từ ^-1 sang trái)
scoreboard players operation #spread_l matu_calc_dmg = @p[tag=matu_tramthien_caster] matu_slash_width
scoreboard players set #slash_lane matu_slash_lane 1
execute if score #spread_l matu_calc_dmg matches 1.. positioned ^-1 ^ ^ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/spread_left

# 3. Quét mở rộng sang phải (Bắt đầu từ ^1 sang phải)
scoreboard players operation #spread_r matu_calc_dmg = @p[tag=matu_tramthien_caster] matu_slash_width
scoreboard players set #slash_lane matu_slash_lane 1
execute if score #spread_r matu_calc_dmg matches 1.. positioned ^1 ^ ^ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/spread_right

# 4. Triệu hồi marker để kích hoạt chuỗi bộc phá linh hồn bay lên dần dần (Domino Soul Explosions)
execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino
execute if score @p[tag=matu_tramthien_caster] matu_slash_width matches 4.. positioned ^-3 ^ ^ run execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino
execute if score @p[tag=matu_tramthien_caster] matu_slash_width matches 4.. positioned ^3 ^ ^ run execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino
execute if score @p[tag=matu_tramthien_caster] matu_slash_width matches 8.. positioned ^-7 ^ ^ run execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino
execute if score @p[tag=matu_tramthien_caster] matu_slash_width matches 8.. positioned ^7 ^ ^ run execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino
execute if score @p[tag=matu_tramthien_caster] matu_slash_width matches 12.. positioned ^-12 ^ ^ run execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino
execute if score @p[tag=matu_tramthien_caster] matu_slash_width matches 12.. positioned ^12 ^ ^ run execute summon marker run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/init_domino

# 5. Tiếp tục đâm thẳng về phía trước theo độ dài tính toán (tối đa 70 block)
execute if score @p[tag=matu_tramthien_caster] matu_raycast_step < @p[tag=matu_tramthien_caster] matu_slash_length positioned ^ ^ ^1 run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/step
