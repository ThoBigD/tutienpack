# Dia Mach Ma The: grounded recovery and steady Qi regeneration
scoreboard players add @s matu_diama_timer 1
execute if score @s matu_diama_timer matches 100.. if entity @s[nbt={OnGround:1b}] run effect give @s minecraft:regeneration 2 0 true
execute if score @s matu_diama_timer matches 100.. if entity @s[nbt={OnGround:1b}] run scoreboard players add @s MaTu_MaKhi 8
execute if score @s matu_diama_timer matches 100.. run scoreboard players set @s matu_diama_timer 0
execute if score @s matu_diama_timer matches 1..5 run particle dust{color:[0.18,0.04,0.01],scale:0.9} ~ ~0.1 ~ 0.18 0.05 0.18 0.005 1