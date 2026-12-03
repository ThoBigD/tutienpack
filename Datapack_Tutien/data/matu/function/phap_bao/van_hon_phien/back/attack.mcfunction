# ==================== PHAT DONG OAN HON CONG KICH ====================

# 1. Dat lai thoi gian hoi (20 ticks = 1s moi 1 linh hon)
scoreboard players set @s vanhon_attack_cd 20

# 2. Tim toan bo muc tieu hop le trong pham vi 20 block
tag @e[distance=0.5..20,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!text_display,type=!interaction,type=!marker] add vanhon_atk_candidate
tag @s remove vanhon_atk_candidate
execute unless entity @e[tag=vanhon_atk_candidate] run return 0

# 3. Scoreboard merge HP de tim muc tieu co luong mau thap nhat
scoreboard players set #min_hp matu_math 999999
execute as @e[tag=vanhon_atk_candidate] store result score @s vanhon_target_hp run data get entity @s Health
execute as @e[tag=vanhon_atk_candidate] run scoreboard players operation #min_hp matu_math < @s vanhon_target_hp

# Khoa muc tieu thap mau nhat
tag @e[tag=vanhon_atk_candidate] remove vanhon_target
execute as @e[tag=vanhon_atk_candidate] if score @s vanhon_target_hp = #min_hp matu_math run tag @s add vanhon_target_match
execute as @e[tag=vanhon_target_match,limit=1,sort=nearest] run tag @s add vanhon_target

tag @e[tag=vanhon_atk_candidate] remove vanhon_atk_candidate
tag @e[tag=vanhon_target_match] remove vanhon_target_match

# 4. Tinh toan sat thuong dua theo cu ly (cang gan cang dau)
scoreboard players set #calc_dist_dmg vanhon_dist_dmg 1
execute at @s if entity @e[tag=vanhon_target,distance=10..15] run scoreboard players set #calc_dist_dmg vanhon_dist_dmg 2
execute at @s if entity @e[tag=vanhon_target,distance=5..10] run scoreboard players set #calc_dist_dmg vanhon_dist_dmg 3
execute at @s if entity @e[tag=vanhon_target,distance=..5] run scoreboard players set #calc_dist_dmg vanhon_dist_dmg 4

# 5. Lay linh hon doc nhat tu soul_pool theo co che Round-Robin
scoreboard players set #has_pool matu_math 0
execute if data storage matu:vanhon soul_pool[0] run scoreboard players set #has_pool matu_math 1

# Neu chua co soul nao trong pool (fallback mac dinh zombie)
execute if score #has_pool matu_math matches 0 run data modify storage matu:vanhon spawn_params set value {type:"zombie",name:"Zombie",item:{id:"minecraft:zombie_head"},dist_dmg:1}

# Neu co soul trong pool: Rut linh hon o dau hang doi va dua xuong cuoi de xoay vong doc nhat
execute if score #has_pool matu_math matches 1 run data modify storage matu:vanhon spawn_params set from storage matu:vanhon soul_pool[0]
execute if score #has_pool matu_math matches 1 run data modify storage matu:vanhon soul_pool append from storage matu:vanhon soul_pool[0]
execute if score #has_pool matu_math matches 1 run data remove storage matu:vanhon soul_pool[0]

# Dong bo sat thuong vao spawn_params
execute store result storage matu:vanhon spawn_params.dist_dmg int 1 run scoreboard players get #calc_dist_dmg vanhon_dist_dmg

# 6. Trieu hoi Oan Hon truy kich bang Macro
function matu:phap_bao/van_hon_phien/spirit/summon_macro with storage matu:vanhon spawn_params

# 7. Am thanh & hieu ung phat dong
playsound minecraft:entity.vex.ambient master @a ~ ~ ~ 1.2 1.6
playsound minecraft:entity.wither.shoot master @a ~ ~ ~ 0.7 1.8
particle soul ~ ~1.5 ~ 0.2 0.2 0.2 0.05 10
