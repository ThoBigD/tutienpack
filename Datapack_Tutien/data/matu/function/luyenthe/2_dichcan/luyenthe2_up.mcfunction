# ==================== ĐỘT PHÁ LÊN LUYỆN THỂ TẦNG 2: DỊCH CÂN ====================

tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s add luyenthe2
tag @s add lock_recipe1
tag @s add lock_recipe2

# 1. Âm thanh kinh mạch căng chuyển dời nghe thấy trong 10 block
execute at @s run playsound minecraft:entity.warden.sonic_boom master @a[distance=..10] ~ ~1 ~ 1.5 1.5
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..10] ~ ~1 ~ 2 0.8
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 2 0.9

# 2. Hiệu ứng kinh mạch bừng sáng, ma lực cuồn cuộn
execute at @s run particle sculk_charge_pop ~ ~1 ~ 0.6 0.8 0.6 0.05 50
execute at @s run particle dust{color:[0.0,0.85,0.9],scale:2.5} ~ ~1 ~ 0.8 1.0 0.8 0.1 120
execute at @s run particle dust{color:[0.85,0.1,0.1],scale:2.0} ~ ~1 ~ 0.6 0.8 0.6 0.1 80
execute at @s run particle block{block_state:{Name:redstone_block}} ~ ~1 ~ 0.6 0.8 0.6 0.15 80
execute at @s run particle enchant ~ ~1 ~ 0.8 1.0 0.8 0.2 40

advancement grant @s until matu:luyenthe/luyenthe2
scoreboard players set @s MaTu_MaKhi 0

title @s title {"text":"DỊCH CÂN HOÁN VỊ","color":"aqua","bold":true}
title @s subtitle {"text":"Đột phá Luyện Thể Tầng 2 - Dịch Cân!","color":"dark_aqua"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ THÀNH CÔNG] ","color":"aqua","bold":true},{"text":"Kinh mạch dẻo dai vô biên, thông suốt chu thiên! Bạn đã đột phá lên ","color":"dark_aqua"},{"text":"Luyện Thể Tầng 2 - Dịch Cân","color":"aqua","bold":true},{"text":"!","color":"dark_aqua"},"\n"]
