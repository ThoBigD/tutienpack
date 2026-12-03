summon minecraft:item_display ~ ~ ~ {Tags:["matu_ngukiem_parry_anim"],NoGravity:1b,item_display:"fixed",billboard:"fixed",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f]},item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:item_model":"minecraft:huyet_da_kiem_slash","minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_0"]}}}}
scoreboard players set @e[type=minecraft:item_display,tag=matu_ngukiem_parry_anim,sort=nearest,limit=1,distance=..0.5] matu_ngukiem_anim 0
scoreboard players operation @e[type=minecraft:item_display,tag=matu_ngukiem_parry_anim,sort=nearest,limit=1,distance=..0.5] matu_sword_id = #current_kiem_khi_owner matu_uid
kill @s
