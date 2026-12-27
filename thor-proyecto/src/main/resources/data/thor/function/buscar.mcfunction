summon marker ~ ~ ~ {Tags:["thor_nuevo"]}
execute store success score #ok thor run spreadplayers ~ ~ 0 70 false @e[type=marker,tag=thor_nuevo]
execute if score #ok thor matches 1 as @e[type=marker,tag=thor_nuevo,limit=1] at @s run function thor:trono
kill @e[type=marker,tag=thor_nuevo]
