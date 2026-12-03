# ==================== TIEN TRINH BAY VA TRUY KICH CUA OAN HON ====================

# 1. Dem nguoc thoi gian song
scoreboard players remove @s vanhon_life 1
execute if score @s vanhon_life matches ..0 run function matu:phap_bao/van_hon_phien/spirit/expire
execute if score @s vanhon_life matches ..0 run return 0

# 2. Dieu huong bay thang vao mat muc tieu
execute at @s if entity @e[tag=vanhon_target] facing entity @e[tag=vanhon_target,limit=1] eyes run tp @s ^ ^ ^0.95
execute at @s unless entity @e[tag=vanhon_target] if entity @e[distance=0.5..15,type=!item,type=!arrow,type=!player,type=!item_display,type=!text_display,type=!interaction,type=!marker,type=!experience_orb] facing entity @e[distance=0.5..15,type=!item,type=!arrow,type=!player,type=!item_display,type=!text_display,type=!interaction,type=!marker,type=!experience_orb,limit=1,sort=nearest] eyes run tp @s ^ ^ ^0.95
execute at @s unless entity @e[tag=vanhon_target] unless entity @e[distance=0.5..15,type=!item,type=!arrow,type=!player,type=!item_display,type=!text_display,type=!interaction,type=!marker,type=!experience_orb] run tp @s ^ ^ ^0.95

# 3. Dong bo vi tri model dau linh hon
execute at @s as @e[type=item_display,tag=matu_vanhon_spirit_model,distance=..2.5,limit=1] run tp @s ~ ~ ~ ~ ~

# 4. Hieu ung vet bay oan hon
particle soul ~ ~ ~ 0.05 0.05 0.05 0.01 2
particle dust{color:[0.5,0.0,0.8],scale:1.2} ~ ~ ~ 0.05 0.05 0.05 0.01 3

# 5. Kiem tra va cham voi muc tieu (kiem tra truc tiep tai vi tri marker AT @S)
execute at @s if entity @e[distance=..1.6,tag=vanhon_target] run function matu:phap_bao/van_hon_phien/spirit/hit
execute at @s if entity @e[distance=..1.4,type=!item,type=!arrow,type=!player,type=!item_display,type=!text_display,type=!interaction,type=!marker,type=!experience_orb] run function matu:phap_bao/van_hon_phien/spirit/hit
