scoreboard players add @s matu_kiem_khi_last_id 0
execute unless score @s matu_kiem_khi_last_id = #current_kiem_khi_id matu_kiem_khi_id run function matu:item/huyet_da_kiem/projectile/damage_target
