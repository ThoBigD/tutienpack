# Chay duoi context cua nguoi dung; moi projectile chi cap nhat boi UID chu so huu.
scoreboard players operation #current_kiem_khi_owner matu_uid = @s matu_uid
execute as @e[type=item_display,tag=matu_kiem_khi_slash,distance=..64] at @s if score @s matu_sword_id = #current_kiem_khi_owner matu_uid run function matu:item/huyet_da_kiem/projectile/tick
