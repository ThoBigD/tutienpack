# Goc quanh huong nhin: 90 do (ngang), 45 do (cheo xuong), 75 do (cheo len). roll tinh bang radian.
execute if score @s mtuns_slash matches 1 run playsound matu_sound:huyetdakiem_slash1 master @a[distance=..15] ~ ~ ~
execute if score @s mtuns_slash matches 2 run playsound matu_sound:huyetdakiem_slash2 master @a[distance=..15] ~ ~ ~
execute if score @s mtuns_slash matches 3 run playsound matu_sound:huyetdakiem_slash3 master @a[distance=..15] ~ ~ ~
# execute unless entity @s[tag=tutien_modeled_slash] if score @s mtuns_slash matches 1 anchored eyes positioned ^ ^-0.10 ^1.25 summon minecraft:item_display run function matu:item/huyet_da_kiem/swing/spawn {x:0.1f,y:0.0f,z:0f,roll:1.570796f,scale:0.780000f}
# execute unless entity @s[tag=tutien_modeled_slash] if score @s mtuns_slash matches 2 anchored eyes positioned ^ ^-0.10 ^1.25 summon minecraft:item_display run function matu:item/huyet_da_kiem/swing/spawn {x:-0.1f,y:0.0f,z:0f,roll:-0.785398f,scale:0.780000f}
# execute unless entity @s[tag=tutien_modeled_slash] if score @s mtuns_slash matches 3 anchored eyes positioned ^ ^-0.10 ^1.25 summon minecraft:item_display run function matu:item/huyet_da_kiem/swing/spawn {x:0.1f,y:0.0f,z:0f,roll:1.308997f,scale:0.780000f}
tag @s remove tutien_modeled_slash
