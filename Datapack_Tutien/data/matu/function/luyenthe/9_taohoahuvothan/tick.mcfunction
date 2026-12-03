# Tier 9 modifiers only; all lower-tier passives are inherited below.
attribute @s minecraft:max_health modifier add matu:hp_tang9 800 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang9 220 add_value
attribute @s armor modifier add matu:armor_tang9 55 add_value
attribute @s armor_toughness modifier add matu:toughness_tang9 45 add_value
attribute @s knockback_resistance modifier add matu:kb_tang9 1 add_value
function matu:luyenthe/8_thienma/passive
function matu:luyenthe/7_diama/passive
function matu:luyenthe/6_satthan/abilities
function matu:luyenthe/9_taohoahuvothan/passive
scoreboard players set @s[scores={MaTu_MaKhi=2400..}] MaTu_MaKhi 2400