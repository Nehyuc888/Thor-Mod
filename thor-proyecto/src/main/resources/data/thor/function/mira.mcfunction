scoreboard players add #paso thor 1
execute if score #paso thor matches 60.. run return run summon lightning_bolt ~ ~ ~
execute unless block ~ ~ ~ air unless block ~ ~ ~ cave_air run return run summon lightning_bolt ~ ~1 ~
execute if entity @e[type=!player,type=!item,dx=0] run return run summon lightning_bolt ~ ~ ~
execute positioned ^ ^ ^0.5 run function thor:mira
