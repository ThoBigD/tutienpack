# Giu dung vi tri va goc da duoc summon tai thoi diem vung kiem.
tp @s ~ ~ ~ facing ^ ^ ^100
$data merge entity @s {Tags:["matu_huyetdakiem_swing"],NoGravity:1b,item_display:"fixed",billboard:"fixed",brightness:{block:15,sky:15},transformation:{translation:[$(x)f,$(y)f,$(z)f],left_rotation:{axis:[0f,0f,1f],angle:$(roll)f},scale:[$(scale)f,$(scale)f,$(scale)f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:item_model":"minecraft:huyet_da_kiem_slash","minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_0"]}}}}
scoreboard players set @s matu_kiem_khi_frame 0
