# ==================== KÍCH HOẠT: HUYẾT NGUYỆT TRẢM THIÊN ====================

# 0. Kiểm tra cảnh giới: Yêu cầu Luyện Thể Tầng 5 (Ma Giáp) trở lên (hoặc Creative)
execute as @s[gamemode=!creative,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run tellraw @s ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Cần đột phá Luyện Thể Tầng 5 (Ma Giáp) trở lên để khống chế và sử dụng ma kiếm này!","color":"red"}]
execute as @s[gamemode=!creative,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run scoreboard players set @s rightclick 0
execute as @s[gamemode=!creative,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run return 0
execute if entity @s[tag=matu_off_tramthien] run tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Kỹ năng đang tắt trong bảng tầng 5.","color":"red"}]
execute if entity @s[tag=matu_off_tramthien] run scoreboard players set @s rightclick 0
execute if entity @s[tag=matu_off_tramthien] run return 0

# 1. Kiểm tra thời gian hồi chiêu
# execute if score @s matu_tramthien_cd matches 1.. run tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Kỹ năng đang hồi chiêu!","color":"red"}]
# execute if score @s matu_tramthien_cd matches 1.. run return 0

# 2. Kiểm tra lượng Ma Khí yêu cầu (50 Ma Khí)
# execute if score @s MaTu_MaKhi matches ..49 run tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Ma Khí không đủ 50 điểm để ngưng tụ huyết nhận!","color":"red"}]
# execute if score @s MaTu_MaKhi matches ..49 run return 0

# 3. Trừ Ma Khí và thiết lập thời gian tụ lực động theo số lượng sinh linh
# scoreboard players remove @s MaTu_MaKhi 50
scoreboard players set @s matu_tramthien_cd 200
scoreboard players set @s matu_tramthien_state 1
scoreboard players set @s matu_tramthien_souls 0
# scoreboard players set @s rightclick 0
tutien excalibur_1
mtuns s3_animation
tag @s add matu_charging_tramthien

# Đếm số lượng sinh linh xung quanh (bán kính 30 block, trừ người chơi)
execute at @s store result score #nearby_count matu_calc_dmg if entity @e[distance=0.5..30,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker]

# Thiết lập thời gian tụ lực động:
# - Mặc định (0 đến 10 sinh linh): 1.5s (30 ticks)
# - Có sinh linh trên 10 con: tăng thêm 0.5s (10 ticks) mỗi mốc 10 con, tối đa 3.0s (60 ticks)
scoreboard players set @s matu_tramthien_timer 30
execute if score #nearby_count matu_calc_dmg matches 11..20 run scoreboard players set @s matu_tramthien_timer 40
execute if score #nearby_count matu_calc_dmg matches 21..30 run scoreboard players set @s matu_tramthien_timer 50
execute if score #nearby_count matu_calc_dmg matches 31.. run scoreboard players set @s matu_tramthien_timer 60

# ==================== CỘNG HƯỞNG: VẠN HỒN PHIÊN ====================
# Nếu xung quanh thiếu sinh linh (<= 5 con) và có tàn hồn trong Vạn Hồn Phiên:
# Tự động rút tối đa 10 tàn hồn để bù vào số lượng sinh linh hấp thụ
scoreboard players set #resonance_souls matu_calc_dmg 0
scoreboard players set #available_souls matu_calc_dmg 0

# 1. Tinh toan tong so linh hon co the rut tu nguoi choi hoac la co cam gan do (50 block)
scoreboard players operation #available_souls matu_calc_dmg = @s vanhon_souls
execute at @s as @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] run scoreboard players operation #available_souls matu_calc_dmg > @s vanhon_souls

execute if score #nearby_count matu_calc_dmg matches ..5 if score #available_souls matu_calc_dmg matches 1.. run scoreboard players operation #resonance_souls matu_calc_dmg = #available_souls matu_calc_dmg
execute if score #resonance_souls matu_calc_dmg matches 11.. run scoreboard players set #resonance_souls matu_calc_dmg 10

# 2. Khau tru triet de linh hon khoi nguoi choi va la co cam
execute if score #resonance_souls matu_calc_dmg matches 1.. run scoreboard players operation @s vanhon_souls -= #resonance_souls matu_calc_dmg
execute if score @s vanhon_souls matches ..-1 run scoreboard players set @s vanhon_souls 0

execute if score #resonance_souls matu_calc_dmg matches 1.. at @s as @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] run scoreboard players operation @s vanhon_souls -= #resonance_souls matu_calc_dmg
execute at @s as @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] if score @s vanhon_souls matches ..-1 run scoreboard players set @s vanhon_souls 0

execute if score #resonance_souls matu_calc_dmg matches 1.. at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50] run scoreboard players operation @s vanhon_souls -= #resonance_souls matu_calc_dmg
execute at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50] if score @s vanhon_souls matches ..-1 run scoreboard players set @s vanhon_souls 0

execute if score #resonance_souls matu_calc_dmg matches 1.. at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50] run function matu:phap_bao/van_hon_phien/banner/update_text

# 3. Khau tru linh hon khoi pool luu tru
execute if score #resonance_souls matu_calc_dmg matches 1.. run function matu:phap_bao/van_hon_phien/banner/deduct_pool

# 4. Bo sung vao so luong sinh linh hap thu cua Tram Thien
execute if score #resonance_souls matu_calc_dmg matches 1.. run scoreboard players operation @s matu_tramthien_souls += #resonance_souls matu_calc_dmg

# 5. Thong bao va hieu ung rut hon tu Van Hon Phien
execute if score #resonance_souls matu_calc_dmg matches 1.. run tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Xung quanh thiếu sinh linh! Đã rút và tiêu hao ","color":"light_purple"},{"score":{"name":"#resonance_souls","objective":"matu_calc_dmg"},"color":"gold","bold":true},{"text":" tàn hồn từ Vạn Hồn Phiên để cường hóa trảm kích!","color":"light_purple"}]
execute if score #resonance_souls matu_calc_dmg matches 1.. run playsound minecraft:entity.wither.ambient master @s ~ ~ ~ 1.5 1.2
execute if score #resonance_souls matu_calc_dmg matches 1.. run playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1.5 1.5
execute if score #resonance_souls matu_calc_dmg matches 1.. run particle soul ~ ~2 ~ 1.0 1.0 1.0 0.1 50
execute if score #resonance_souls matu_calc_dmg matches 1.. run particle dust{color:[0.6,0.0,0.8],scale:2.2} ~ ~2 ~ 1.0 1.0 1.0 0.1 60

# Dọn dẹp các tag nảy và hút linh khí cũ
tag @e[tag=current_active_victim] remove current_active_victim
tag @e[tag=bounce_source] remove bounce_source
tag @e[tag=matu_chained] remove matu_chained
tag @e[tag=matu_drain_cooldown] remove matu_drain_cooldown

# 4. Cấp phát hoặc lấy ID định danh duy nhất cho người chơi
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
scoreboard players operation #current_uid matu_uid = @s matu_uid

# 5. Âm thanh và hiệu ứng khởi động
playsound minecraft:entity.warden.emerge master @s ~ ~ ~ 2 0.7
playsound minecraft:item.trident.thunder master @s ~ ~ ~ 1.5 0.5
playsound minecraft:entity.wither.ambient master @s ~ ~ ~ 1.8 0.6

title @s title {"text":"HUYẾT NGUYỆT TRẢM THIÊN","color":"dark_red","bold":true}
title @s subtitle {"text":"Đang tụ lực & hấp thụ sinh linh...","color":"red"}

# 6. Dọn dẹp kiếm cũ của riêng người chơi này (phạm vi quét 60 block) và triệu hồi Huyết Kiếm Khổng Lồ gán ID
execute as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run kill @s
execute at @s rotated ~ 0 run summon item_display ^ ^15 ^ {Tags:["matu_giant_sword","matu_new_sword"],teleport_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,-1f,0f,1f],translation:[0.0f,0.0f,0.0f],scale:[20.0f,20.0f,20.0f]},item:{id:"minecraft:netherite_sword",components:{"minecraft:custom_data":{matu_weapon:"huyet_da_kiem"},"minecraft:custom_model_data":{strings:["huyet_da_kiem"]}}}}
execute as @e[type=item_display,tag=matu_new_sword] run scoreboard players operation @s matu_sword_id = #current_uid matu_uid
tag @e[tag=matu_new_sword] remove matu_new_sword

# 7. Kích hoạt đợt hút sinh linh đầu tiên ngay khi khởi động
execute at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain
