tag @s remove matu_huyette_active
scoreboard players set @s matu_huyette_timer 0
scoreboard players set @s matu_huyette_target 0
scoreboard players set @s matu_huyette_cooldown 100
scoreboard players set @s matu_huyette_marked_target 0
effect clear @s minecraft:absorption
title @s actionbar {"text":"[HUYẾT TẾ] Khiên vỡ — nghi thức bị hủy","color":"red","bold":true}
playsound minecraft:block.glass.break player @s ~ ~ ~ 0.8 0.6