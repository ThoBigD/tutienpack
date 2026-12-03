# ==================== KIEM TRA MAT DAT TAI MAT TOA DO ====================

# Neu mat dat o ngang chan nguoi choi
execute if block ~ ~ ~ #minecraft:air unless block ~ ~-1 ~ #minecraft:air align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["vanhon_deploy_spot"]}

# Neu co khoi cao hon 1 block
execute unless entity @e[tag=vanhon_deploy_spot] unless block ~ ~ ~ #minecraft:air align xyz positioned ~0.5 ~1 ~0.5 run summon marker ~ ~ ~ {Tags:["vanhon_deploy_spot"]}

# Neu dat thap hon 1 block
execute unless entity @e[tag=vanhon_deploy_spot] if block ~ ~-1 ~ #minecraft:air unless block ~ ~-2 ~ #minecraft:air align xyz positioned ~0.5 ~-1 ~0.5 run summon marker ~ ~ ~ {Tags:["vanhon_deploy_spot"]}

# Neu dat thap hon 2 block
execute unless entity @e[tag=vanhon_deploy_spot] if block ~ ~-2 ~ #minecraft:air unless block ~ ~-3 ~ #minecraft:air align xyz positioned ~0.5 ~-2 ~0.5 run summon marker ~ ~ ~ {Tags:["vanhon_deploy_spot"]}

# Fallback mac dinh: be mat chan nguoi choi
execute unless entity @e[tag=vanhon_deploy_spot] align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["vanhon_deploy_spot"]}
