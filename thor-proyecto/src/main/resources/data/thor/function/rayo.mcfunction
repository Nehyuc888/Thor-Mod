tag @s add thor_seen
execute unless block ~ ~-1 ~ #minecraft:lightning_rods unless block ~ ~ ~ #minecraft:lightning_rods run return fail
summon item ~ ~0.5 ~ {Invulnerable:1b,Glowing:1b,Item:{id:"minecraft:glass_bottle",count:1,components:{"minecraft:item_name":{text:"Botella de Rayo",color:"aqua"},"minecraft:item_model":"minecraft:experience_bottle","minecraft:enchantment_glint_override":true,"minecraft:custom_data":{thor_rayo:1b}}}}
