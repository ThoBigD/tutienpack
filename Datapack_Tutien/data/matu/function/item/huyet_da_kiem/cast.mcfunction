# Kiem Khi: projectile item_display, chu so huu duoc luu bang UID rieng.
execute unless score #next_uid matu_uid matches 1000.. run scoreboard players set #next_uid matu_uid 1000
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid

scoreboard players set @s matu_kiem_khi_cd 10

# Sat thuong = attack_damage hien tai cua nguoi dung -20% (80%).
execute store result score @s matu_kiem_khi_dmg run attribute @s minecraft:attack_damage get 100
scoreboard players set #kiem_khi_80 matu_kiem_khi_dmg 80
scoreboard players set #kiem_khi_10000 matu_kiem_khi_dmg 10000
scoreboard players operation @s matu_kiem_khi_dmg *= #kiem_khi_80 matu_kiem_khi_dmg
scoreboard players operation @s matu_kiem_khi_dmg /= #kiem_khi_10000 matu_kiem_khi_dmg
execute if score @s matu_kiem_khi_dmg matches ..0 run scoreboard players set @s matu_kiem_khi_dmg 1

# Tang ID rieng cho tung luot chem de moi muc tieu chi trung toi da mot lan/projectile.
execute unless score #next_kiem_khi_id matu_kiem_khi_id matches 1000.. run scoreboard players set #next_kiem_khi_id matu_kiem_khi_id 1000
scoreboard players add #next_kiem_khi_id matu_kiem_khi_id 1
scoreboard players operation #current_kiem_khi_id matu_kiem_khi_id = #next_kiem_khi_id matu_kiem_khi_id
data modify storage matu:slash owner_rotation set from entity @s Rotation
data modify storage matu:slash owner_uuid set from entity @s UUID
data modify storage matu:slash kiem_khi set value {damage:0}

# Tao item_display xa mat hon mot chut; duration 0 de client khong noi suy cham sau nguoi dang chay.
execute anchored eyes positioned ^ ^ ^1.5 run summon item_display ~ ~ ~ {Tags:["matu_kiem_khi_slash","matu_kiem_khi_new"],NoGravity:1b,item_display:"fixed",billboard:"fixed",teleport_duration:0,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.2f,2.2f,2.2f]},data:{owner_uuid:[I;0,0,0,0]},item:{id:"minecraft:netherite_sword",components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_0"]}}}}
data modify entity @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] Rotation set from storage matu:slash owner_rotation
data modify entity @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] data.owner_uuid set from storage matu:slash owner_uuid

# TP facing cap nhat yaw/pitch runtime cua display theo huong nguyen ban cua nguoi chem.
execute at @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] rotated as @s run tp @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] ~ ~ ~ facing ^ ^ ^100
scoreboard players operation @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] matu_sword_id = @s matu_uid
scoreboard players operation @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] matu_kiem_khi_id = #current_kiem_khi_id matu_kiem_khi_id
scoreboard players operation @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] matu_kiem_khi_dmg = @s matu_kiem_khi_dmg
scoreboard players set @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] matu_kiem_khi_frame 0
tag @e[type=item_display,tag=matu_kiem_khi_new,limit=1,sort=nearest] remove matu_kiem_khi_new

playsound minecraft:entity.player.attack.sweep master @a[distance=..16] ~ ~ ~ 0.8 0.8
