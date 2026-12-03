# The caster has less HP: damage the caster, heal the marked target by the same amount.
scoreboard players operation #huyette_amount matu_huyette_math = #huyette_delta matu_huyette_math
scoreboard players operation #huyette_amount matu_huyette_math *= #minus_one matu_huyette_math
scoreboard players operation @s matu_huyette_heal = #huyette_amount matu_huyette_math
execute store result storage matu:huyette damage double 0.01 run scoreboard players get #huyette_amount matu_huyette_math
function matu:luyenthe/7_diama/huyet_te/damage with storage matu:huyette
execute as @e[scores={matu_huyette_mark_timer=1..},distance=..12] if score @s matu_huyette_uid = #huyette_target_ref matu_huyette_uid run scoreboard players operation @s matu_huyette_heal = #huyette_amount matu_huyette_math
execute as @e[scores={matu_huyette_mark_timer=1..},distance=..12] if score @s matu_huyette_uid = #huyette_target_ref matu_huyette_uid run function matu:luyenthe/7_diama/huyet_te/heal_loop