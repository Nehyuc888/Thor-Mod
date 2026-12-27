advancement revoke @s only thor:muerte
scoreboard players add #muertes thor 1
scoreboard players set #estado thor 0
scoreboard players set #reloj thor 0
execute if score #muertes thor matches ..2 run tellraw @a {text:"Thor cayó... su trono volverá en 1 hora.",color:"gold"}
execute if score #muertes thor matches 3.. run tellraw @a {text:"Thor cayó por última vez.",color:"gold"}
