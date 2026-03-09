# Leer de la api

Sea:

    a. https://pokeapi.co/api/v2/pokemon/charmander
    b. https://pokeapi.co/api/v2/pokemon-species/4/

---

- Nombre:  a['name']
- Tipos: a['types']
- Numero: a['id']
- Main image: sprites.other.dream_world

---

## About
Leer los campos:

1. `Species`: a['species']['url']['genera'] y encontrar aquel que sea "language" == 'en'.
2. `Height`: a['height']
3. `Weight`: a['weight']
4. `Abilities`: a['abilities']

---

5. `Egg groups`: a['species']['url'] leer 'egg_groups'
6. `Egg cycle`: a['species']['url'] leer "hatch_counter"
7. `Steps to hatch`: 6 * 255


## Base stats
8. Leer a['stats']

## Moves
9. Leer a['moves']

## Gallery
10. sprites.other.home y sprites.other['official-artwork']