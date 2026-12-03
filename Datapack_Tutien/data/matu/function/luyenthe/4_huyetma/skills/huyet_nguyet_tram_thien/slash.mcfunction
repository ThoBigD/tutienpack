# ==================== TRẢM XUỐNG: HUYẾT NGUYỆT TRẢM THIÊN (30x5 -> 70x30) ====================

# 1. Tính toán tổng sát thương: 10 + (10 * số sinh linh) + Ma Công
scoreboard players set @s matu_calc_dmg 10
scoreboard players operation #temp matu_calc_dmg = @s matu_tramthien_souls
scoreboard players set #mult matu_calc_dmg 10
scoreboard players operation #temp matu_calc_dmg *= #mult matu_calc_dmg
scoreboard players operation @s matu_calc_dmg += #temp matu_calc_dmg
scoreboard players operation @s matu_calc_dmg += @s matu_macong

# 2. Tính toán chiều dọc (dài về phía trước): Ban đầu 30 block, mỗi sinh linh +3 block, tối đa 70 block
scoreboard players set @s matu_slash_length 30
scoreboard players operation #len_bonus matu_calc_dmg = @s matu_tramthien_souls
scoreboard players set #len_mult matu_calc_dmg 3
scoreboard players operation #len_bonus matu_calc_dmg *= #len_mult matu_calc_dmg
scoreboard players operation @s matu_slash_length += #len_bonus matu_calc_dmg
execute if score @s matu_slash_length matches 71.. run scoreboard players set @s matu_slash_length 70

# 3. Tính toán bề rộng nhát chém: Bán kính cơ bản 2 (rộng 5 block = 30x5), mỗi sinh linh +1, tối đa 15 (rộng 31 ≈ 30 block = 70x30)
scoreboard players set @s matu_slash_width 2
scoreboard players operation @s matu_slash_width += @s matu_tramthien_souls
execute if score @s matu_slash_width matches 16.. run scoreboard players set @s matu_slash_width 15

# 4. Hiệu ứng chấn động bộc phá linh hồn tại điểm kiếm cắm đất
execute at @s rotated ~ 0 positioned ^ ^1.0 ^10 run particle explosion_emitter ~ ~ ~ 0 0 0 0 2
execute at @s rotated ~ 0 positioned ^ ^1.0 ^10 run particle dust{color:[1.0,0.0,0.0],scale:3.5} ~ ~ ~ 2.5 0.8 2.5 0.1 80
execute at @s rotated ~ 0 positioned ^ ^1.0 ^10 run particle block{block_state:{Name:redstone_block}} ~ ~ ~ 1.5 0.8 1.5 0.15 40
execute at @s rotated ~ 0 positioned ^ ^1.0 ^10 run particle soul ~ ~ ~ 1.0 1.5 1.0 0.1 20

# 5. Âm thanh bùng nổ kinh thiên động địa
playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 2 0.7
playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.8
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 2 0.8

# 6. Thông báo xuất chiêu & Animation Mod
tutien excalibur 2
tutien excalibur_2
tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Trảm kích xuất thế! Hấp thụ ","color":"red"},{"score":{"name":"@s","objective":"matu_tramthien_souls"},"color":"gold","bold":true},{"text":" sinh linh, uy lực: ","color":"red"},{"score":{"name":"@s","objective":"matu_calc_dmg"},"color":"yellow","bold":true},{"text":" Sát Thương!","color":"red"}]

# 7. Khởi động Raycast phá hủy tất cả block và tạo chuỗi nổ linh hồn (Bắt đầu cách người dùng 2 block phía trước)
data modify storage matu:slash debris set value {tool:"minecraft:netherite_pickaxe"}
scoreboard players set #depth_div2 matu_slash_lane 2
scoreboard players set #depth_div4 matu_slash_lane 4
scoreboard players set #depth_per_soul matu_slash_lane 2
scoreboard players set #wall_hit matu_slash_lane 0
scoreboard players set @s matu_raycast_step 0
tag @s add matu_tramthien_caster
execute at @s rotated ~ 0 positioned ^ ^ ^2 run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/start
tag @s remove matu_tramthien_caster

# 8. Dọn dẹp tag trúng đòn
tag @e[tag=matu_tramthien_hit] remove matu_tramthien_hit
