data merge entity @s {InWaterTime:-1}
bossbar set thor:boss visible true
bossbar set thor:boss players @a[distance=..48]
execute store result bossbar thor:boss value run data get entity @s Health
scoreboard players add @s thor 1
execute store result score #vida thor run data get entity @s Health
execute if score #vida thor matches 201.. if score @s thor matches 100.. run function thor:ataque
execute if score #vida thor matches ..200 if score @s thor matches 60.. run function thor:ataque
