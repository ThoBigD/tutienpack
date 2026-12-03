# Greedy binary chunks of instant health; delta is stored in 0.01 HP and quantized to 4 HP.
execute if score @s matu_huyette_heal matches 102400.. run effect give @s minecraft:instant_health 1 8 true
execute if score @s matu_huyette_heal matches 102400.. run scoreboard players remove @s matu_huyette_heal 102400
execute if score @s matu_huyette_heal matches 51200..102399 run effect give @s minecraft:instant_health 1 7 true
execute if score @s matu_huyette_heal matches 51200..102399 run scoreboard players remove @s matu_huyette_heal 51200
execute if score @s matu_huyette_heal matches 25600..51199 run effect give @s minecraft:instant_health 1 6 true
execute if score @s matu_huyette_heal matches 25600..51199 run scoreboard players remove @s matu_huyette_heal 25600
execute if score @s matu_huyette_heal matches 12800..25599 run effect give @s minecraft:instant_health 1 5 true
execute if score @s matu_huyette_heal matches 12800..25599 run scoreboard players remove @s matu_huyette_heal 12800
execute if score @s matu_huyette_heal matches 6400..12799 run effect give @s minecraft:instant_health 1 4 true
execute if score @s matu_huyette_heal matches 6400..12799 run scoreboard players remove @s matu_huyette_heal 6400
execute if score @s matu_huyette_heal matches 3200..6399 run effect give @s minecraft:instant_health 1 3 true
execute if score @s matu_huyette_heal matches 3200..6399 run scoreboard players remove @s matu_huyette_heal 3200
execute if score @s matu_huyette_heal matches 1600..3199 run effect give @s minecraft:instant_health 1 2 true
execute if score @s matu_huyette_heal matches 1600..3199 run scoreboard players remove @s matu_huyette_heal 1600
execute if score @s matu_huyette_heal matches 800..1599 run effect give @s minecraft:instant_health 1 1 true
execute if score @s matu_huyette_heal matches 800..1599 run scoreboard players remove @s matu_huyette_heal 800
execute if score @s matu_huyette_heal matches 400..799 run effect give @s minecraft:instant_health 1 0 true
execute if score @s matu_huyette_heal matches 400..799 run scoreboard players remove @s matu_huyette_heal 400
execute if score @s matu_huyette_heal matches 400.. run function matu:luyenthe/7_diama/huyet_te/heal_loop