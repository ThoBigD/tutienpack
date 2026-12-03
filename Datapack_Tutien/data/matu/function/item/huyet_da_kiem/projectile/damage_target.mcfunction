# Danh dau target theo ID projectile, giu hit credit cua dung nguoi vung kiem.
scoreboard players operation @s matu_kiem_khi_last_id = #current_kiem_khi_id matu_kiem_khi_id
tag @s add matu_kiem_khi_target
execute store result storage matu:slash kiem_khi.damage int 1 run scoreboard players get #current_kiem_khi_damage matu_kiem_khi_dmg
execute as @a[scores={matu_uid=1..}] if score @s matu_uid = #current_kiem_khi_owner matu_uid at @e[tag=matu_kiem_khi_target,limit=1] run function matu:item/huyet_da_kiem/apply_damage with storage matu:slash kiem_khi
tag @s remove matu_kiem_khi_target
particle minecraft:dust{color:[1.0,0.0,0.0],scale:1.8} ~ ~1 ~ 0.35 0.45 0.35 0.02 12
playsound minecraft:entity.player.attack.sweep master @a[distance=..16] ~ ~ ~ 0.8 0.8
