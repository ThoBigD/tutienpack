# Tier 7 attributes
attribute @s minecraft:max_health modifier add matu:hp_tang7 440 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang7 110 add_value
attribute @s armor modifier add matu:armor_tang7 35 add_value
attribute @s armor_toughness modifier add matu:toughness_tang7 24 add_value
attribute @s knockback_resistance modifier add matu:kb_tang7 0.85 add_value

# Grounded recovery and inherited Tier 6 and lower abilities
function matu:luyenthe/7_diama/passive
function matu:luyenthe/6_satthan/abilities
scoreboard players set @s[scores={MaTu_MaKhi=1600..}] MaTu_MaKhi 1600