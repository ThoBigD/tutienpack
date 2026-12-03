execute unless score @s matu_huyette_uid matches 1.. run scoreboard players add #huyette_target_next matu_huyette_uid 1
execute unless score @s matu_huyette_uid matches 1.. run scoreboard players operation @s matu_huyette_uid = #huyette_target_next matu_huyette_uid
scoreboard players operation @s matu_huyette_owner = #huyette_current_owner matu_huyette_owner
scoreboard players set @s matu_huyette_mark_timer 60
playsound minecraft:entity.warden.heartbeat player @a[distance=..12] ~ ~ ~ 0.6 1.6
particle dust{color:[0.75,0.0,0.05],scale:0.9} ~ ~1 ~ 0.08 0.15 0.08 0 1
scoreboard players operation #huyette_current_target matu_huyette_uid = @s matu_huyette_uid
execute as @a if score @s matu_uid = #huyette_current_owner matu_huyette_owner run scoreboard players operation @s matu_huyette_marked_target = #huyette_current_target matu_huyette_uid
