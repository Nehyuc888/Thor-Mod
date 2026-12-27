scoreboard players add @s thor 1
particle electric_spark ~ ~0.5 ~ 0.5 0.5 0.5 0.1 10
execute if score @s thor matches 25.. run summon lightning_bolt ~ ~ ~ {Tags:["thor_seen"]}
execute if score @s thor matches 25.. run kill @s
