# Changelog Docker management

>**IMPORTANT**
>
>Pour rappel s'il n'y a pas d'information sur la mise à jour, c'est que celle-ci concerne uniquement de la mise à jour de documentation, de traduction ou de texte.


# 16/12/2026

- Docker Compose est désormais installé via le paquet officiel `docker-compose-plugin` (à jour avec Docker) au lieu de la version figée 2.0.1, qui provoquait l'erreur « client version 1.41 is too old » avec Docker 29 ([#9](https://github.com/jeedom/plugin-docker2/issues/9)). Pensez à relancer les dépendances.

# 16/02/2026

- Correction de bugs

# 01/09/2024

- Amélioration de la fonction de backup
- Correction d'un soucis sur le lien d'accès (non remplacement de #internal#)

# 06/05/2022

- Correction d'un problème d'installation sur Raspberry Pi
- Ajout de la compatibilité Smart
