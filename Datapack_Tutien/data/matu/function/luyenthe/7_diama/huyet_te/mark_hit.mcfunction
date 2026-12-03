# Called as the attacker by player_hurt_entity. Create a unique owner ID if needed.
execute unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run advancement revoke @s only matu:combat/huyet_te_mark
execute unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run return 0
execute unless entity @s[tag=matu_off_huyette] unless score @s matu_huyette_cooldown matches 1.. run tag @s add matu_huyette_can_mark
execute unless entity @s[tag=matu_huyette_can_mark] run advancement revoke @s only matu:combat/huyet_te_mark
execute unless entity @s[tag=matu_huyette_can_mark] run return 0
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
scoreboard players operation #huyette_current_owner matu_huyette_owner = @s matu_uid
scoreboard players operation #huyette_current_player matu_uid = @s matu_uid
execute as @e[distance=..6,nbt={HurtTime:10s},type=!item,type=!item_display,type=!block_display,type=!armor_stand,type=!interaction,type=!marker,type=!experience_orb] at @s run function matu:luyenthe/7_diama/huyet_te/mark_target
tag @s remove matu_huyette_can_mark
advancement revoke @s only matu:combat/huyet_te_mark
