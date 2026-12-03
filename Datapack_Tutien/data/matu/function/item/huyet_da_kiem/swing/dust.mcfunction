# Lay pose that tu display. Voi truc Z, sin(roll)=2*qz*qw va cos(roll)=qw^2-qz^2.
scoreboard players set #unit matu_slash_dust 10000
execute store result score #tx matu_slash_dust run data get entity @s transformation.translation[0] 10000
execute store result score #ty matu_slash_dust run data get entity @s transformation.translation[1] 10000
execute store result score #tz matu_slash_dust run data get entity @s transformation.translation[2] 10000
execute store result score #scale matu_slash_dust run data get entity @s transformation.scale[1] 10000
execute store result score #qz matu_slash_dust run data get entity @s transformation.left_rotation[2] 10000
execute store result score #qw matu_slash_dust run data get entity @s transformation.left_rotation[3] 10000
scoreboard players operation #sin matu_slash_dust = #qz matu_slash_dust
scoreboard players operation #sin matu_slash_dust *= #qw matu_slash_dust
scoreboard players operation #sin matu_slash_dust += #sin matu_slash_dust
scoreboard players operation #sin matu_slash_dust /= #unit matu_slash_dust
scoreboard players operation #cos matu_slash_dust = #qw matu_slash_dust
scoreboard players operation #cos matu_slash_dust *= #qw matu_slash_dust
scoreboard players operation #qz matu_slash_dust *= #qz matu_slash_dust
scoreboard players operation #cos matu_slash_dust -= #qz matu_slash_dust
scoreboard players operation #cos matu_slash_dust /= #unit matu_slash_dust

# Ba diem tren luoi cong o frame 4, trong he truc cua model truoc khi roll.
function matu:item/huyet_da_kiem/swing/dust_point {height:4902,depth:1869}
function matu:item/huyet_da_kiem/swing/dust_point {height:2480,depth:3041}
function matu:item/huyet_da_kiem/swing/dust_point {height:-98,depth:2125}
