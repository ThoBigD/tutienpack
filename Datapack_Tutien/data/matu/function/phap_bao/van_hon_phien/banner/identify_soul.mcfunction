# ==================== PHAN LOAI LINH HON DOC NHAT ====================

# Mac dinh: Thiet lap linh hon khac / vo danh
data modify storage matu:vanhon current_soul set value {type:"other",name:"Vô Danh",item:{id:"minecraft:player_head"},count:0}

# 1. Kiem tra loai quai / thuc the dang chet (@s)
execute if entity @s[type=zombie] run data modify storage matu:vanhon current_soul set value {type:"zombie",name:"Zombie",item:{id:"minecraft:zombie_head"},count:0}
execute if entity @s[type=husk] run data modify storage matu:vanhon current_soul set value {type:"zombie",name:"Husk",item:{id:"minecraft:zombie_head"},count:0}
execute if entity @s[type=drowned] run data modify storage matu:vanhon current_soul set value {type:"drowned",name:"Drowned",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Drowned"}}},count:0}
execute if entity @s[type=zombie_villager] run data modify storage matu:vanhon current_soul set value {type:"zombie",name:"Zombie Villager",item:{id:"minecraft:zombie_head"},count:0}

execute if entity @s[type=skeleton] run data modify storage matu:vanhon current_soul set value {type:"skeleton",name:"Skeleton",item:{id:"minecraft:skeleton_skull"},count:0}
execute if entity @s[type=stray] run data modify storage matu:vanhon current_soul set value {type:"skeleton",name:"Stray",item:{id:"minecraft:skeleton_skull"},count:0}
execute if entity @s[type=bogged] run data modify storage matu:vanhon current_soul set value {type:"skeleton",name:"Bogged",item:{id:"minecraft:skeleton_skull"},count:0}

execute if entity @s[type=wither_skeleton] run data modify storage matu:vanhon current_soul set value {type:"wither_skeleton",name:"Wither Skeleton",item:{id:"minecraft:wither_skeleton_skull"},count:0}

execute if entity @s[type=creeper] run data modify storage matu:vanhon current_soul set value {type:"creeper",name:"Creeper",item:{id:"minecraft:creeper_head"},count:0}

execute if entity @s[type=spider] run data modify storage matu:vanhon current_soul set value {type:"spider",name:"Spider",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Spider"}}},count:0}
execute if entity @s[type=cave_spider] run data modify storage matu:vanhon current_soul set value {type:"spider",name:"Cave Spider",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_CaveSpider"}}},count:0}

execute if entity @s[type=enderman] run data modify storage matu:vanhon current_soul set value {type:"enderman",name:"Enderman",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Enderman"}}},count:0}

execute if entity @s[type=piglin] run data modify storage matu:vanhon current_soul set value {type:"piglin",name:"Piglin",item:{id:"minecraft:piglin_head"},count:0}
execute if entity @s[type=piglin_brute] run data modify storage matu:vanhon current_soul set value {type:"piglin",name:"Piglin Brute",item:{id:"minecraft:piglin_head"},count:0}
execute if entity @s[type=zombified_piglin] run data modify storage matu:vanhon current_soul set value {type:"piglin",name:"Zombie Piglin",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_PigZombie"}}},count:0}

execute if entity @s[type=witch] run data modify storage matu:vanhon current_soul set value {type:"witch",name:"Witch",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Witch"}}},count:0}

execute if entity @s[type=blaze] run data modify storage matu:vanhon current_soul set value {type:"blaze",name:"Blaze",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Blaze"}}},count:0}

execute if entity @s[type=slime] run data modify storage matu:vanhon current_soul set value {type:"slime",name:"Slime",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Slime"}}},count:0}
execute if entity @s[type=magma_cube] run data modify storage matu:vanhon current_soul set value {type:"slime",name:"Magma Cube",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_LavaSlime"}}},count:0}

execute if entity @s[type=phantom] run data modify storage matu:vanhon current_soul set value {type:"phantom",name:"Phantom",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Phantom"}}},count:0}

execute if entity @s[type=pillager] run data modify storage matu:vanhon current_soul set value {type:"pillager",name:"Pillager",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Villager"}}},count:0}
execute if entity @s[type=vindicator] run data modify storage matu:vanhon current_soul set value {type:"pillager",name:"Vindicator",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Villager"}}},count:0}

execute if entity @s[type=cow] run data modify storage matu:vanhon current_soul set value {type:"cow",name:"Cow",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Cow"}}},count:0}
execute if entity @s[type=pig] run data modify storage matu:vanhon current_soul set value {type:"pig",name:"Pig",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Pig"}}},count:0}
execute if entity @s[type=sheep] run data modify storage matu:vanhon current_soul set value {type:"sheep",name:"Sheep",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Sheep"}}},count:0}
execute if entity @s[type=chicken] run data modify storage matu:vanhon current_soul set value {type:"chicken",name:"Chicken",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Chicken"}}},count:0}

execute if entity @s[type=villager] run data modify storage matu:vanhon current_soul set value {type:"villager",name:"Villager",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Villager"}}},count:0}
execute if entity @s[type=iron_golem] run data modify storage matu:vanhon current_soul set value {type:"iron_golem",name:"Iron Golem",item:{id:"minecraft:player_head",components:{"minecraft:profile":{name:"MHF_Golem"}}},count:0}
execute if entity @s[type=player] run data modify storage matu:vanhon current_soul set value {type:"player",name:"Tu Sĩ",item:{id:"minecraft:player_head"},count:0}

# 2. Goi macro cong don so luong loai va dua vao pool
function matu:phap_bao/van_hon_phien/banner/add_soul_count with storage matu:vanhon current_soul
