scoreboard players set @s matu_thienma_shield_cd 600
effect give @s minecraft:absorption 10 3 true
effect give @s minecraft:resistance 4 1 true
playsound minecraft:item.totem.use master @a[distance=..16] ~ ~ ~ 1 0.8
particle flash ~ ~1 ~
particle dragon_breath ~ ~1 ~ 0.4 0.6 0.4 0.02 24
tellraw @s ["",{"text":"[HỘ THỂ THIÊN MA] ","color":"light_purple","bold":true},{"text":"Ma Giáp tự hộ chủ khi sinh lực nguy cấp!","color":"gold"}]