# ==================== HOÀN TẤT ĐẠI PHÁP HUYẾT TẾ ====================

# 1. Hiệu ứng tiêu đề Cinematic đỉnh cao
title @s times 5 60 20
title @s title {"text":"HUYẾT MA TRÙNG SINH!","color":"dark_red","bold":true}
title @s subtitle {"text":"Ma Huyết thành hình, nhục thân bất diệt!","color":"red"}

# 2. Âm thanh bùng nổ uy áp
playsound minecraft:entity.warden.sonic_boom master @a[distance=..35] ~ ~ ~ 2.5 0.7
playsound minecraft:entity.wither.death master @a[distance=..35] ~ ~ ~ 2 0.6
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 2 0.5

# 3. Hạt sóng xung kích Ma Huyết cực đại
execute at @s run particle explosion_emitter ~ ~1 ~ 0 0 0 0 1
execute at @s run particle sonic_boom ~ ~1 ~ 0 0 0 0 1
execute at @s run particle dust{color:[1.0,0.0,0.0],scale:3.5} ~ ~1 ~ 2 2 2 0.2 300
execute at @s run particle soul ~ ~1.5 ~ 1.5 1.5 1.5 0.1 80

# 4. Sóng xung kích tiêu diệt / đẩy lùi mọi thực thể xung quanh bán kính 8 block
execute at @s run damage @e[type=!player,type=!item,type=!marker,distance=..8] 25 minecraft:magic by @s

# 5. Phục hồi 100% thanh máu ngay lập tức
effect give @s instant_health 1 255 true
effect give @s saturation 5 255 true

# 6. Dọn dẹp trạng thái tế đàn
tag @s remove matu_in_huyette
execute at @s run kill @e[type=marker,tag=matu_huyette_altar,distance=..20]

# 7. Chính thức thăng cấp lên Luyện Thể Tầng 4: Huyết Ma
function matu:luyenthe/4_huyetma/luyenthe4_up
