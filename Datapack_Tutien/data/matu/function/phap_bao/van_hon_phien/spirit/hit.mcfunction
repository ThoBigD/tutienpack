# ==================== OAN HON VA CHAM VA GAY SAT THUONG ====================

# 1. Tim va khoa muc tieu bi va cham
tag @e[tag=vanhon_hit_victim] remove vanhon_hit_victim
execute at @s as @e[distance=..2.2,tag=vanhon_target,limit=1] run tag @s add vanhon_hit_victim
execute at @s unless entity @e[tag=vanhon_hit_victim] as @e[distance=..1.8,type=!item,type=!arrow,type=!player,type=!item_display,type=!text_display,type=!interaction,type=!marker,type=!experience_orb,limit=1] run tag @s add vanhon_hit_victim

# 2. Ap dung sat thuong truc tiep len muc tieu (theo vanhon_dist_dmg)
# Muc 1 (Xa 10-15m): 2 damage (1 Tim)
execute if score @s vanhon_dist_dmg matches ..1 as @e[tag=vanhon_hit_victim] run damage @s 2 generic by @p
# Muc 2 (Gan 5-10m): 4 damage (2 Tim)
execute if score @s vanhon_dist_dmg matches 2 as @e[tag=vanhon_hit_victim] run damage @s 4 generic by @p
# Muc 3 (Rat gan < 5m): 6 damage (3 Tim)
execute if score @s vanhon_dist_dmg matches 3 as @e[tag=vanhon_hit_victim] run damage @s 6 generic by @p
# Muc 4 (Cuc gan hoac manh): 10 damage (5 Tim)
execute if score @s vanhon_dist_dmg matches 4.. as @e[tag=vanhon_hit_victim] run damage @s 10 generic by @p

# 3. Am thanh gam can & oan hon keu the luong
playsound minecraft:entity.phantom.bite master @a ~ ~ ~ 1.5 1.4
playsound minecraft:entity.vex.hurt master @a ~ ~ ~ 1.2 1.6

# 4. Hieu ung bop nat oan hon
particle soul ~ ~ ~ 0.3 0.3 0.3 0.05 15
particle dust{color:[0.7,0.0,0.0],scale:1.8} ~ ~ ~ 0.3 0.3 0.3 0.05 15

# 5. Don dep tag va thuc the
tag @e[tag=vanhon_hit_victim] remove vanhon_hit_victim
tag @e[tag=vanhon_target] remove vanhon_target
execute at @s run kill @e[type=item_display,tag=matu_vanhon_spirit_model,distance=..3.0]
kill @s
