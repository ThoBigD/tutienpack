# ==================== KÍCH HOẠT HẤP HUYẾT (HUYẾT DẠ KIẾM) ====================

# 1. Hồi phục Khí Huyết (10% HP mục tiêu hấp thụ)
effect give @s minecraft:instant_health 1 0 true

# 2. Tích lũy Ma Công vào Huyết Dạ Kiếm
scoreboard players operation @s matu_kiem_macong += @s MaTu_count_kills
scoreboard players operation @s matu_kiem_step += @s MaTu_count_kills

# 3. Mỗi 10 Ma Công tích lũy từ Huyết Dạ Kiếm sẽ bổ sung 1 Ma Công vào nội tại
execute if score @s matu_kiem_step matches 10.. run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/kiem_step_proc

# 4. Hiệu ứng hạt bụi máu và âm thanh
playsound minecraft:entity.player.attack.crit master @s ~ ~ ~ 1.5 1.2
particle dust{color:[0.85,0.0,0.0],scale:1.8} ~ ~1 ~ 0.5 0.6 0.5 0.05 25

# 5. Thông báo trên thanh Actionbar
title @s actionbar ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Kiếm Khí: ","color":"red"},{"score":{"name":"@s","objective":"matu_kiem_step"},"color":"gold","bold":true},{"text":"/10 ","color":"gray"},{"text":"| Ma Công Nội Tại: ","color":"dark_purple"},{"score":{"name":"@s","objective":"matu_macong"},"color":"red","bold":true},{"text":" Điểm","color":"gray"}]
