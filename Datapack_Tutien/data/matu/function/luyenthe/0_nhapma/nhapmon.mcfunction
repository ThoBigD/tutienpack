# ==================== NHẬP MÔN: MA ĐẠO (TẦNG 0: NHẬP MA) ====================

tag @s add luyenthe0
tag @s add MaTu

# 1. Âm thanh bùng nổ Ma Khí nghe thấy trong phạm vi 10 block
execute at @s run playsound minecraft:entity.wither.ambient master @a[distance=..10] ~ ~ ~ 2 0.7
execute at @s run playsound minecraft:entity.elder_guardian.curse master @a[distance=..10] ~ ~ ~ 1.5 0.8
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 1.5 0.5

# 2. Hiệu ứng bộc phát ma đạo huyền ảo (khói u minh, bụi tím đen & lửa ma)
execute at @s run particle dust{color:[0.2,0.0,0.3],scale:2.5} ~ ~1 ~ 0.8 1.0 0.8 0.1 120
execute at @s run particle soul_fire_flame ~ ~0.5 ~ 0.5 0.6 0.5 0.05 40
execute at @s run particle smoke ~ ~0.5 ~ 0.5 0.8 0.5 0.04 50
execute at @s run particle portal ~ ~1 ~ 0.5 0.8 0.5 0.8 30

# 3. Tiêu đề hiển thị cho riêng người dùng (không spam toàn server)
title @s title {"text":"MA CHỦNG ĐÃ GIEO","color":"dark_red","bold":true}
title @s subtitle [{"text":"Thiên địa bất dung! Ngươi đã chọn bước chân vào ","color":"dark_gray"},{"text":"Ma Đạo","color":"red","bold":true},{"text":".","color":"dark_gray"}]
tellraw @s ["\n",{"text":"[MA ĐẠO] ","color":"dark_red","bold":true},{"text":"Ngươi đã chọn gieo Ma Chủng, bước chân vào con đường nghịch thiên!","color":"red"},"\n"]
