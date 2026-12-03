# Thien Ma Hoa Canh: resist damage and purge common disabling effects
effect give @s minecraft:resistance 2 0 true
effect clear @s minecraft:slowness
effect clear @s minecraft:weakness
effect clear @s minecraft:poison
effect clear @s minecraft:wither
effect clear @s minecraft:blindness
effect clear @s minecraft:darkness
effect clear @s minecraft:mining_fatigue
effect clear @s minecraft:nausea

# Low-health emergency Ma Giap: activate once below 25%, then wait 30 seconds
execute unless score @s matu_thienma_shield_cd = @s matu_thienma_shield_cd run scoreboard players set @s matu_thienma_shield_cd 0
execute if score @s matu_thienma_shield_cd matches 1.. run scoreboard players remove @s matu_thienma_shield_cd 1
execute store result score @s matu_thienma_hp run data get entity @s Health 100
execute store result score @s matu_thienma_max_hp run attribute @s minecraft:max_health get 100
scoreboard players operation @s matu_thienma_hp4 = @s matu_thienma_hp
scoreboard players set #four matu_math 4
scoreboard players operation @s matu_thienma_hp4 *= #four matu_math
execute if score @s matu_thienma_hp4 <= @s matu_thienma_max_hp if score @s matu_thienma_shield_cd matches 0 run function matu:luyenthe/8_thienma/shield