kill @e[tag=thor_muerto]
fill ~-3 ~ ~-3 ~3 ~5 ~3 air
fill ~-3 ~-1 ~-3 ~3 ~-1 ~3 polished_blackstone_bricks
fill ~-1 ~ ~-1 ~1 ~ ~0 quartz_block
fill ~-1 ~1 ~-1 ~1 ~4 ~-1 quartz_block
fill ~-1 ~1 ~0 ~-1 ~1 ~0 gold_block
fill ~1 ~1 ~0 ~1 ~1 ~0 gold_block
setblock ~ ~5 ~-1 gold_block
setblock ~-2 ~ ~2 soul_lantern
setblock ~2 ~ ~2 soul_lantern
summon armor_stand ~ ~0.4 ~0.1 {Tags:["thor_muerto"],Marker:1b,NoGravity:1b,ShowArms:1b,NoBasePlate:1b,Pose:{Head:[35f,0f,10f],LeftLeg:[-90f,-10f,0f],RightLeg:[-90f,10f,0f]},equipment:{head:{id:"minecraft:player_head",count:1,components:{"minecraft:profile":{texture:"thor:entity/thor"}}},chest:{id:"thor:pechera",count:1,components:{"minecraft:item_model":"thor:pechera","minecraft:equippable":{slot:"chest",asset_id:"thor:thor"}}},legs:{id:"thor:grebas",count:1,components:{"minecraft:item_model":"thor:grebas","minecraft:equippable":{slot:"legs",asset_id:"thor:thor"}}},feet:{id:"thor:botas",count:1,components:{"minecraft:item_model":"thor:botas","minecraft:equippable":{slot:"feet",asset_id:"thor:thor"}}}}}
summon interaction ~ ~1 ~0.2 {Tags:["thor_muerto","thor_int"],width:1.4f,height:2.2f}
scoreboard players set #estado thor 1
tellraw @a [{text:"⚡ El trono de Thor apareció en X: ",color:"gold"},{nbt:"Pos[0]",entity:"@s"},{text:" Z: "},{nbt:"Pos[2]",entity:"@s"}]
