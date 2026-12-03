# ==================== TICK LUYEN THE TANG 6: SAT THAN ====================

# 1. Thuoc tinh cuong hoa Tang 6 (Sat Than)
attribute @s minecraft:max_health modifier add matu:hp_tang6 360 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang6 90 add_value
attribute @s armor modifier add matu:armor_tang6 30 add_value
attribute @s armor_toughness modifier add matu:toughness_tang6 20 add_value
attribute @s knockback_resistance modifier add matu:kb_tang6 0.7 add_value

# Higher tiers inherit skills/passives, but keep only their own stat modifiers.
function matu:luyenthe/6_satthan/abilities

# Tier 6 Ma Qi cap
scoreboard players set @s[scores={MaTu_MaKhi=1200..}] MaTu_MaKhi 1200
