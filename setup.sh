#!/bin/bash
# Création des utilisateurs pour le TP
useradd -m alice 2>/dev/null
useradd -m bob 2>/dev/null
groupadd tice 2>/dev/null

# Création du dossier de travail
mkdir -p /home/tp_linux
cd /home/tp_linux

# Fichier 1 : Appartient à Alice
touch rapport_alice.txt
chown alice:alice rapport_alice.txt
chmod 600 rapport_alice.txt

# Fichier 2 : Appartient au groupe TICE
touch partage_prof.txt
chown root:tice partage_prof.txt
chmod 660 partage_prof.txt

# Dossier 3 : Un coffre-fort
mkdir coffre_fort
chown bob:bob coffre_fort
chmod 700 coffre_fort

echo "Laboratoire multi-utilisateurs configuré !"
