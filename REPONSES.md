# Réponses — TP 1

## A1
L'option `--global` applique la configuration à **tous mes dépôts** sur cette machine, pour mon utilisateur, au lieu d'un seul dépôt (`--local`). Git range cette configuration dans le fichier `~/.gitconfig` (dans mon dossier personnel, ici `C:/Users/ANSD/.gitconfig`).

## B1
Dans `git status --short`, `??` signifie qu'un fichier est **non suivi** (Git ne le connaît pas encore), et `A` qu'il est **ajouté à l'index** (prêt à être commité).
- Avant `git add` : les fichiers sont dans le **répertoire de travail** (non suivis, `??`).
- Après `git add` : ils sont dans l'**index** (zone de préparation, `A`).
- Après `git commit` : ils sont dans le **dépôt** (historique), et `git status` indique « working tree clean ».

## B2
Le fichier `.gitignore` liste les fichiers et dossiers que Git doit **ignorer** : fichiers générés (`__pycache__/`, `*.pyc`), environnements virtuels (`.venv/`). On y met `.env` parce que ce fichier contient souvent des **secrets** (mots de passe, tokens, clés d'API) qui ne doivent jamais être versionnés ni publiés sur GitHub.

## C1
« Fast-forward » signifie que `main` n'avait reçu **aucun nouveau commit** depuis la création de la branche `feature/priorite-critique`. Git n'a donc pas besoin de fusionner deux historiques : il **avance simplement le pointeur** de `main` jusqu'au dernier commit de la branche, sans créer de commit de fusion.
Git aurait créé un **commit de fusion** si `main` et la branche avaient chacune de nouveaux commits (historiques divergents) : il aurait alors fallu combiner les deux.

## D1
Un secret publié dans un commit reste dangereux parce que Git **conserve tout l'historique**. Même si je supprime le fichier dans le commit suivant, le secret reste lisible dans le commit précédent (`git log`, `git checkout`), et il peut déjà avoir été **cloné, forké ou copié** par d'autres personnes ou par des robots qui scannent GitHub. Le secret doit être considéré comme compromis : il faut le **révoquer et en générer un nouveau**.

## E1
- **Événement déclencheur** : un `push` sur la branche `main` (le commit « Ajoute le workflow CI »).
- **Machine** : un runner GitHub hébergé, `ubuntu-latest` (une machine virtuelle Ubuntu).
- **Durée** : 12 secondes pour la première exécution.

## E2
`permissions: contents: read` applique le **principe du moindre privilège** : le workflow peut seulement lire le code, ce qui suffit pour lancer des tests. Avec des droits plus larges (écriture), une action tierce compromise ou un code malveillant exécuté dans le pipeline pourrait **modifier le dépôt** (pousser du code, changer des branches ou des releases) ou abuser du token du workflow.

## F1
Ligne du journal qui explique l'échec :

`AssertionError: 3 != 5`

`git revert` est préférable à la suppression d'un commit déjà poussé car il crée un **nouveau commit qui annule** les changements, sans toucher à l'historique existant. Supprimer un commit déjà publié oblige à **réécrire l'historique** (`reset` puis `push --force`), ce qui peut casser les copies locales des autres personnes et fait perdre la traçabilité de ce qui s'est passé.
