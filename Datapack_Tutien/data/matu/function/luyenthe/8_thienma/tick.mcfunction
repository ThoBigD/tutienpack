# Tier 8 attributes
attribute @s minecraft:max_health modifier add matu:hp_tang8 560 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang8 140 add_value
attribute @s armor modifier add matu:armor_tang8 40 add_value
attribute @s armor_toughness modifier add matu:toughness_tang8 30 add_value
attribute @s knockback_resistance modifier add matu:kb_tang8 1 add_value

# Inherit passives and skills without stacking lower-tier stat modifiers
function matu:luyenthe/7_diama/passive
function matu:luyenthe/6_satthan/abilities
function matu:luyenthe/8_thienma/passive
scoreboard players set @s[scores={MaTu_MaKhi=2000..}] MaTu_MaKhi 2000