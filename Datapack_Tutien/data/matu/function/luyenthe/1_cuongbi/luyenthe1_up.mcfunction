# ==================== ĐỘT PHÁ LÊN LUYỆN THỂ TẦNG 1: CƯƠNG BÌ ====================

clear @s minecraft:paper[custom_data={matu:{id:"ma_huyet_dan"}}] 1
advancement revoke @s until matu:eat_item/mahuyetdan
scoreboard players set @s MaTu_MaKhi 0

tag @s remove luyenthe0
tag @s add luyenthe1

# 1. Âm thanh tôi luyện kim thạch nghe thấy trong 10 block
execute at @s run playsound minecraft:block.anvil.place master @a[distance=..10] ~ ~1 ~ 1.5 0.6
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..10] ~ ~1 ~ 2 1.2
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 1.8 0.8

# 2. Hiệu ứng kim cương bất hoại (sắt vụn đúc bì, bụi đồng hung hiểm & huyết nhục)
execute at @s run particle block{block_state:{Name:iron_block}} ~ ~1 ~ 0.6 0.8 0.6 0.15 80
execute at @s run particle block{block_state:{Name:redstone_block}} ~ ~1 ~ 0.6 0.8 0.6 0.15 80
execute at @s run particle dust{color:[0.85,0.45,0.1],scale:2.5} ~ ~1 ~ 0.8 1.0 0.8 0.1 120
execute at @s run particle crit ~ ~1 ~ 0.6 0.8 0.6 0.15 40

advancement grant @s until matu:luyenthe/luyenthe1

title @s title {"text":"CƯƠNG BÌ ĐẠI THÀNH","color":"gold","bold":true}
title @s subtitle {"text":"Đột phá Luyện Thể Tầng 1 - Cương Bì!","color":"yellow"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ THÀNH CÔNG] ","color":"gold","bold":true},{"text":"Da thịt cứng như thép nguội, phòng ngự tăng vọt! Bạn đã đột phá lên ","color":"yellow"},{"text":"Luyện Thể Tầng 1 - Cương Bì","color":"gold","bold":true},{"text":"!","color":"yellow"},"\n"]
