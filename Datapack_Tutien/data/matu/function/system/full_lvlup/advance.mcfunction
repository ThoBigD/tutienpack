execute if score @s matu_full_lvlup_stage matches 4 run scoreboard players set @s MaTu_MaKhi 300
execute if score @s matu_full_lvlup_stage matches 5 run scoreboard players set @s MaTu_MaKhi 500
execute if score @s matu_full_lvlup_stage matches 6 run scoreboard players set @s MaTu_MaKhi 800
execute if score @s matu_full_lvlup_stage matches 7 run scoreboard players set @s MaTu_MaKhi 1200
execute if score @s matu_full_lvlup_stage matches 8 run scoreboard players set @s MaTu_MaKhi 1600
execute if score @s matu_full_lvlup_stage matches 9 run scoreboard players set @s MaTu_MaKhi 2000
execute if score @s matu_full_lvlup_stage matches 1 at @s run function matu:luyenthe/1_cuongbi/luyenthe1_up
execute if score @s matu_full_lvlup_stage matches 2 at @s run function matu:luyenthe/2_dichcan/luyenthe2_up
execute if score @s matu_full_lvlup_stage matches 2 run tag @s add tahuyetdan_eat
execute if score @s matu_full_lvlup_stage matches 3 at @s run function matu:luyenthe/3_doancot/luyenthe3_up
execute if score @s matu_full_lvlup_stage matches 3 run tag @s add hoancotdan_eat
execute if score @s matu_full_lvlup_stage matches 4 at @s run function matu:luyenthe/4_huyetma/luyenthe4_up
execute if score @s matu_full_lvlup_stage matches 5 at @s run function matu:luyenthe/5_magiap/luyenthe5_up
execute if score @s matu_full_lvlup_stage matches 6 at @s run function matu:luyenthe/6_satthan/luyenthe6_up
execute if score @s matu_full_lvlup_stage matches 7 at @s run function matu:luyenthe/7_diama/luyenthe7_up
execute if score @s matu_full_lvlup_stage matches 8 at @s run function matu:luyenthe/8_thienma/luyenthe8_up
execute if score @s matu_full_lvlup_stage matches 9 at @s run function matu:luyenthe/9_taohoahuvothan/luyenthe9_up
scoreboard players add @s matu_full_lvlup_stage 1
execute if score @s matu_full_lvlup_stage matches ..9 run scoreboard players set @s matu_full_lvlup_timer 48
execute if score @s matu_full_lvlup_stage matches 10 run function matu:system/full_lvlup/finish