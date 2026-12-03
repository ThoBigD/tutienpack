# ==================== KÍCH HOẠT ĐẠI PHÁP HUYẾT TẾ ====================

# 0. Kiểm tra điều kiện tiên quyết
execute unless entity @s[tag=luyenthe3] run tellraw @s ["",{"text":"[Huyết Ma Tế Phù] ","color":"dark_red","bold":true},{"text":"Ngươi chưa đạt Luyện Thể Tầng 3 (Đoạn Cốt) để cử hành Huyết Tế!","color":"red"}]
execute unless entity @s[tag=luyenthe3] run return 0

execute if entity @s[scores={MaTu_MaKhi=..299}] run tellraw @s ["",{"text":"[Huyết Ma Tế Phù] ","color":"dark_red","bold":true},{"text":"Ma Khí chưa viên mãn (300 Ma Khí) để cử hành Huyết Tế!","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..299}] run return 0

execute if entity @s[tag=matu_in_huyette] run return 0

# 1. Tiêu hao Huyết Ma Tế Phù
clear @s paper[custom_data~{matu:{id:"huyet_ma_te_phu"}}] 1

# 2. Khởi tạo trạng thái Huyết Tế cho người chơi
tag @s add matu_in_huyette
scoreboard players set @s matu_huyette_timer 300
scoreboard players set @s matu_huyette_sac 0
scoreboard players set @s matu_huyette_tick 0

# 3. Triệu hồi Marker tâm tế đàn tại vị trí hiện tại
execute at @s run summon marker ~ ~ ~ {Tags:["matu_huyette_altar","matu_altar_active"]}

# 4. Hiệu ứng Cinematic khai mở Huyết Trận
title @s times 10 50 20
title @s title {"text":"ĐẠI PHÁP HUYẾT TẾ","color":"dark_red","bold":true}
title @s subtitle {"text":"Tự thân hiến máu, tẩy rửa phàm thai!","color":"red"}

playsound minecraft:entity.wither.spawn master @a[distance=..30] ~ ~ ~ 2 0.5
playsound minecraft:entity.warden.emerge master @a[distance=..30] ~ ~ ~ 2 0.7
playsound minecraft:entity.elder_guardian.curse master @s ~ ~ ~ 1.5 0.6

execute at @s run particle explosion_emitter ~ ~0.5 ~ 0 0 0 0 1
execute at @s run particle dust{color:[0.9,0.0,0.0],scale:3.0} ~ ~0.5 ~ 1.5 0.2 1.5 0.1 100
execute at @s run particle soul ~ ~1 ~ 0.8 0.8 0.8 0.1 40

effect give @s darkness 6 0 true

# 5. Cảnh báo kỹ thuật
tellraw @s ["",{"text":"[Cảnh Báo Huyết Tế] ","color":"dark_red","bold":true},{"text":"Huyết trận đã mở! Ngươi không có bất tử hay hộ thuẫn, mọi sát thương từ bên ngoài vẫn gây nguy hiểm chết người! Hãy sống sót qua 15 giây!","color":"red"}]
