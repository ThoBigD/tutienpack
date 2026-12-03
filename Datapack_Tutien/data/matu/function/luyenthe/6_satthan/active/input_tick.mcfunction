scoreboard players add @s matu_f_swap 0
execute unless entity @s[tag=matu_f_swap_initialized] run scoreboard players operation @s matu_f_swap_last = @s matu_f_swap
tag @s add matu_f_swap_initialized
scoreboard players add @s matu_double_jump_used 0
# F is detected via the vanilla swap-item statistic. Reset the extra jump after landing.
execute if entity @s[nbt={OnGround:1b}] run scoreboard players set @s matu_double_jump_used 0
execute if score @s matu_f_swap > @s matu_f_swap_last run function matu:luyenthe/6_satthan/active/input_f
scoreboard players operation @s matu_f_swap_last = @s matu_f_swap