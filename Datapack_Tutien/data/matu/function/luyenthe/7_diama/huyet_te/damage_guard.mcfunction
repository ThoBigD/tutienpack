execute if entity @s[tag=matu_huyette_active] store result score @s matu_huyette_absorb run data get entity @s AbsorptionAmount 100
execute if entity @s[tag=matu_huyette_active] if score @s matu_huyette_absorb matches ..0 run function matu:luyenthe/7_diama/huyet_te/cancel
advancement revoke @s only matu:combat/huyet_te_guard