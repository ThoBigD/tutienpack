# ==================== TICK TOAN BO LA CO TREN THE GIOI ====================

# 1. Tu dong khoi phuc text cho cac la co cu neu chua khoi tao text
execute as @e[type=text_display,tag=vanhon_banner_text,tag=!vanhon_text_initialized] run function matu:phap_bao/van_hon_phien/banner/update_text
execute as @e[type=text_display,tag=vanhon_banner_text,tag=!vanhon_text_initialized] run tag @s add vanhon_text_initialized

# 2. Kiem tra tuong tac va hieu ung xung quanh cac la co
execute as @e[type=interaction,tag=vanhon_banner_interaction] at @s run function matu:phap_bao/van_hon_phien/banner/interaction

# Hieu ung linh khi quan quanh chan co
execute at @e[type=interaction,tag=vanhon_banner_interaction] run particle soul ~ ~0.2 ~ 0.3 0.1 0.3 0.01 2
execute at @e[type=interaction,tag=vanhon_banner_interaction] run particle dust{color:[0.4,0.0,0.6],scale:1.2} ~ ~1.0 ~ 0.3 0.8 0.3 0.01 3

# 3. Quet cac thuc the dang hap hoi trong pham vi 50 block de doc DeathTime (Method 2: Tu chet / Quai khac giet)
execute at @e[type=interaction,tag=vanhon_banner_interaction] as @e[type=!item,type=!arrow,type=!experience_orb,type=!marker,type=!text_display,type=!item_display,type=!interaction,tag=!vanhon_soul_drained,distance=..50] store result score @s vanhon_deathtime run data get entity @s DeathTime
execute at @e[type=interaction,tag=vanhon_banner_interaction] as @e[scores={vanhon_deathtime=1..15},tag=!vanhon_soul_drained,distance=..50] at @s run function matu:phap_bao/van_hon_phien/banner/harvest_soul
