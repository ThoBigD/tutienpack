# ==================== THU NAP TAN HON VAO LA CO (50 BLOCK) ====================

tag @s add vanhon_soul_drained

# 1. Am thanh & hieu ung doat hon tai xac chet
playsound minecraft:entity.warden.heartbeat master @a ~ ~ ~ 0.9 1.8
playsound minecraft:block.chain.place master @a ~ ~ ~ 1.0 0.8
playsound minecraft:entity.elder_guardian.curse master @a ~ ~ ~ 0.5 1.8
particle dust{color:[0.85,0.0,0.1],scale:1.8} ~ ~0.8 ~ 0.3 0.5 0.3 0.04 12
particle soul ~ ~0.6 ~ 0.25 0.5 0.25 0.03 8

# 2. Ban tia linh hon ve la co hoac nguoi deo co sau lung (Raycast Beam lien tuc)
execute positioned ~ ~0.8 ~ if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] facing entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] eyes run function matu:phap_bao/van_hon_phien/banner/drain_beam_start
execute positioned ~ ~0.8 ~ unless entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] if entity @a[tag=vanhon_back_equipped,distance=..50] facing entity @a[tag=vanhon_back_equipped,distance=..50,limit=1,sort=nearest] eyes run function matu:phap_bao/van_hon_phien/banner/drain_beam_start

# 3. Tang diem tong linh hon tren la co va tren nguoi choi
execute at @s as @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] run scoreboard players add @s vanhon_souls 1
execute at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50,limit=1,sort=nearest] run scoreboard players add @s vanhon_souls 1
execute at @s as @e[type=text_display,tag=vanhon_banner_text,distance=..50,limit=1,sort=nearest] run function matu:phap_bao/van_hon_phien/banner/update_text
execute at @s as @a[tag=vanhon_back_equipped,distance=..50,limit=1,sort=nearest] run scoreboard players add @s vanhon_souls 1
scoreboard players add @p[distance=..50] vanhon_souls 1

# 4. Phan loai thuc the doc nhat, tang stack rieng va merge vao macro
function matu:phap_bao/van_hon_phien/banner/identify_soul

# 5. Am thanh & hieu ung thu nap tai diem dich
execute at @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] run particle soul ~ ~2 ~ 0.5 1.0 0.5 0.05 25
execute at @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] run particle dust{color:[0.5,0.0,0.8],scale:1.8} ~ ~2 ~ 0.5 1.0 0.5 0.05 25
execute at @e[type=interaction,tag=vanhon_banner_interaction,distance=..50,limit=1,sort=nearest] run playsound minecraft:block.respawn_anchor.charge master @a ~ ~ ~ 1.0 1.8

execute at @a[tag=vanhon_back_equipped,distance=..50,limit=1,sort=nearest] run particle soul ~ ~1.5 ~ 0.5 0.5 0.5 0.05 25
execute at @a[tag=vanhon_back_equipped,distance=..50,limit=1,sort=nearest] run particle dust{color:[0.5,0.0,0.8],scale:1.8} ~ ~1.5 ~ 0.5 0.5 0.5 0.05 25
execute at @a[tag=vanhon_back_equipped,distance=..50,limit=1,sort=nearest] run playsound minecraft:block.respawn_anchor.charge master @a ~ ~ ~ 1.0 1.8

playsound minecraft:entity.vex.ambient master @a ~ ~ ~ 1.2 1.8
