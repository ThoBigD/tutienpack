# ==================== NGUOI CHOI HA GUC SINH LINH ====================

scoreboard players set #kill_harvested matu_math 0

# 1. Quet tim xac quai dang hap hoi xung quanh nguoi choi (DeathTime 1..20)
execute as @e[distance=..12,type=!player,type=!item,type=!arrow,type=!experience_orb,type=!marker,type=!text_display,type=!item_display,type=!interaction,tag=!vanhon_soul_drained] store result score @s vanhon_deathtime run data get entity @s DeathTime

# 2. Neu tim thay xac quai -> Thuc hien thu nap chinh xac loai thuc the do qua harvest_soul
execute as @e[distance=..12,scores={vanhon_deathtime=1..20},tag=!vanhon_soul_drained,limit=1,sort=nearest] at @s run scoreboard players set #kill_harvested matu_math 1
execute as @e[distance=..12,scores={vanhon_deathtime=1..20},tag=!vanhon_soul_drained,limit=1,sort=nearest] at @s run function matu:phap_bao/van_hon_phien/banner/harvest_soul

# Danh dau cac xac xung quanh de tranh lap lai
execute as @e[distance=..12,scores={vanhon_deathtime=1..20}] run tag @s add vanhon_soul_drained

# 3. Truong hop du phong (Fallback: Quai bien mat tuc thi hoac khong bat duoc DeathTime)
execute if score #kill_harvested matu_math matches 0 run function matu:phap_bao/van_hon_phien/banner/harvest_fallback
