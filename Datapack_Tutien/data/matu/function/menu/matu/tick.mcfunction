# ==================== TICK XỬ LÝ TRIGGER & MENU MA TU ====================

# 1. Cấp quyền kích hoạt trigger cho người chơi Ma Tu
scoreboard players enable @a[tag=MaTu] matu_status
scoreboard players enable @a[tag=MaTu] matu_menu
scoreboard players enable @a[tag=MaTu] matu_skill
scoreboard players enable @a[tag=MaTu] dotpha_tang4
scoreboard players enable @a[tag=MaTu] dotpha_tang5
scoreboard players enable @a[tag=MaTu] dotpha_tang6
scoreboard players enable @a[tag=MaTu] dotpha_tang7
scoreboard players enable @a[tag=MaTu] dotpha_tang8

# Triggers Bật/Tắt riêng biệt
scoreboard players enable @a[tag=MaTu] ngukiem_on
scoreboard players enable @a[tag=MaTu] ngukiem_off
scoreboard players enable @a[tag=MaTu] bocpha_on
scoreboard players enable @a[tag=MaTu] bocpha_off
scoreboard players enable @a[tag=MaTu] hapthu_on
scoreboard players enable @a[tag=MaTu] hapthu_off
scoreboard players enable @a[tag=MaTu] matu_all_on
scoreboard players enable @a[tag=MaTu] matu_all_off

# Triggers chuyển đổi (toggle dự phòng)
scoreboard players enable @a[tag=MaTu] toggle_ngukiem
scoreboard players enable @a[tag=MaTu] toggle_bocpha
scoreboard players enable @a[tag=MaTu] toggle_hapthu
scoreboard players enable @a[tag=MaTu] toggle_tramthien
scoreboard players enable @a[tag=MaTu] toggle_dash
scoreboard players enable @a[tag=MaTu] toggle_diama
scoreboard players enable @a[tag=MaTu] matu_open_tier2
scoreboard players enable @a[tag=MaTu] matu_open_tier5
scoreboard players enable @a[tag=MaTu] matu_open_tier6
scoreboard players enable @a[tag=MaTu] matu_open_tier7

# 2. Cập nhật chỉ số chiến đấu
execute as @a[tag=MaTu] store result score @s status_damage run attribute @s minecraft:attack_damage get

# 3. Kích hoạt bảng trạng thái Ma Tu qua trigger matu_status
execute as @a[scores={matu_status=1..}] at @s run function matu:menu/matu/status
execute as @a[scores={matu_status=1..}] run scoreboard players reset @s matu_status

# 4. Kích hoạt menu dialog kỹ năng Ma Tu qua trigger matu_menu hoặc matu_skill
execute as @a[scores={matu_menu=1..}] at @s run function matu:menu/matu/dialog/open
execute as @a[scores={matu_menu=1..}] run scoreboard players reset @s matu_menu

execute as @a[scores={matu_skill=1..}] at @s run function matu:menu/matu/dialog/open
execute as @a[scores={matu_skill=1..}] run scoreboard players reset @s matu_skill

# 5. Xử lý trigger BẬT riêng biệt
execute as @a[scores={ngukiem_on=1..}] at @s run function matu:menu/matu/dialog/on_ngukiem
execute as @a[scores={bocpha_on=1..}] at @s run function matu:menu/matu/dialog/on_bocpha
execute as @a[scores={hapthu_on=1..}] at @s run function matu:menu/matu/dialog/on_hapthu

# 6. Xử lý trigger TẮT riêng biệt
execute as @a[scores={ngukiem_off=1..}] at @s run function matu:menu/matu/dialog/off_ngukiem
execute as @a[scores={bocpha_off=1..}] at @s run function matu:menu/matu/dialog/off_bocpha
execute as @a[scores={hapthu_off=1..}] at @s run function matu:menu/matu/dialog/off_hapthu

# 7. Xử lý Bật/Tắt tất cả
execute as @a[scores={matu_all_on=1..}] at @s run function matu:menu/matu/dialog/all_on
execute as @a[scores={matu_all_off=1..}] at @s run function matu:menu/matu/dialog/all_off

# 8. Xử lý trigger toggle cũ (nếu có)
execute as @a[scores={toggle_ngukiem=1..}] at @s run function matu:menu/matu/dialog/toggle_ngukiem
execute as @a[scores={toggle_bocpha=1..}] at @s run function matu:menu/matu/dialog/toggle_bocpha
execute as @a[scores={toggle_hapthu=1..}] at @s run function matu:menu/matu/dialog/toggle_hapthu
execute as @a[scores={toggle_tramthien=1..}] at @s run function matu:menu/matu/dialog/toggle_tramthien
execute as @a[scores={toggle_dash=1..}] at @s run function matu:menu/matu/dialog/toggle_dash
execute as @a[scores={toggle_diama=1..}] at @s run function matu:menu/matu/dialog/toggle_diama

execute as @a[scores={matu_open_tier2=1..}] at @s run function matu:menu/matu/dialog/open_tier2
execute as @a[scores={matu_open_tier2=1..}] run scoreboard players reset @s matu_open_tier2
execute as @a[scores={matu_open_tier5=1..}] at @s run function matu:menu/matu/dialog/open_tier5
execute as @a[scores={matu_open_tier5=1..}] run scoreboard players reset @s matu_open_tier5
execute as @a[scores={matu_open_tier6=1..}] at @s run function matu:menu/matu/dialog/open_tier6
execute as @a[scores={matu_open_tier6=1..}] run scoreboard players reset @s matu_open_tier6
execute as @a[scores={matu_open_tier7=1..}] at @s run function matu:menu/matu/dialog/open_tier7
execute as @a[scores={matu_open_tier7=1..}] run scoreboard players reset @s matu_open_tier7

# 9. Xử lý trigger đột phá các tầng Luyện Thể
execute as @a[scores={dotpha_tang4=1..}] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Tầng 4 cần Huyết Ma Đan được luyện qua Brewing Stand rồi ăn để đột phá.","color":"yellow"}]
execute as @a[scores={dotpha_tang4=1..}] run scoreboard players reset @s dotpha_tang4

execute as @a[scores={dotpha_tang5=1..}] at @s run function matu:luyenthe/5_magiap/luyenthe5_up
execute as @a[scores={dotpha_tang5=1..}] run scoreboard players reset @s dotpha_tang5

execute as @a[scores={dotpha_tang6=1..}] at @s run function matu:luyenthe/6_satthan/luyenthe6_up
execute as @a[scores={dotpha_tang6=1..}] run scoreboard players reset @s dotpha_tang6

execute as @a[scores={dotpha_tang7=1..}] at @s run function matu:luyenthe/7_diama/luyenthe7_up
execute as @a[scores={dotpha_tang7=1..}] run scoreboard players reset @s dotpha_tang7

execute as @a[scores={dotpha_tang8=1..}] at @s run function matu:luyenthe/8_thienma/luyenthe8_up
execute as @a[scores={dotpha_tang8=1..}] run scoreboard players reset @s dotpha_tang8
