# ==================== THU NAP LINH HON DU PHONG (FALLBACK) ====================

# 1. Am thanh & hieu ung doat hon tai nguoi choi
playsound minecraft:entity.warden.heartbeat master @a ~ ~ ~ 0.9 1.8
playsound minecraft:block.chain.place master @a ~ ~ ~ 1.0 0.8
particle dust{color:[0.85,0.0,0.1],scale:1.8} ~ ~1 ~ 0.3 0.5 0.3 0.04 12
particle soul ~ ~1 ~ 0.25 0.5 0.25 0.03 8

# 2. Ban tia linh hon ve la co neu co
execute positioned ~ ~1 ~ if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] facing entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] eyes run function matu:phap_bao/van_hon_phien/banner/drain_beam_start

# 3. Tang so luong hon tren la co va nguoi choi
execute at @s as @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] run scoreboard players add @s vanhon_souls 1
execute at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50,limit=1,sort=nearest] run scoreboard players add @s vanhon_souls 1
execute at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50,limit=1,sort=nearest] run function matu:phap_bao/van_hon_phien/banner/update_text
scoreboard players add @s vanhon_souls 1

# 4. Thong bao actionbar
title @s actionbar ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"+1 Tàn Hồn ","color":"aqua","bold":true},{"text":"(Tổng: ","color":"gray"},{"score":{"name":"@s","objective":"vanhon_souls"},"color":"gold","bold":true},{"text":" Hồn)","color":"gray"}]
