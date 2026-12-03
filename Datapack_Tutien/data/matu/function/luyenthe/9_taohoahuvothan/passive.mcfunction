# Van Hon Bat Diet: stronger damage mitigation, recovery, and Ma Qi replenishment.
effect give @s minecraft:resistance 2 1 true
effect give @s minecraft:regeneration 2 1 true
scoreboard players add @s matu_t9_tick 1
execute if score @s matu_t9_tick matches 40.. run scoreboard players add @s MaTu_MaKhi 40
execute if score @s matu_t9_tick matches 40.. run scoreboard players set @s matu_t9_tick 0
execute if score @s matu_t9_cooldown matches 1.. run scoreboard players remove @s matu_t9_cooldown 1
execute store result score @s matu_t9_hp run data get entity @s Health 100
execute store result score @s matu_t9_maxhp run attribute @s minecraft:max_health get 100
scoreboard players operation @s matu_t9_hp *= #five matu_math
execute if score @s matu_t9_hp <= @s matu_t9_maxhp if score @s matu_t9_cooldown matches 0 run function matu:luyenthe/9_taohoahuvothan/last_stand