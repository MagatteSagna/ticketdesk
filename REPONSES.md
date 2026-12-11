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

# Réponses — TP 2

## A1
`-rwxr-x---` : `-` fichier ordinaire ; propriétaire `rwx` (lire, écrire, exécuter) ; groupe `r-x` (lire, exécuter) ; autres `---` (rien). Avec r=4, w=2, x=1 : 7, 5, 0, soit **750**.

## A2
Un fichier est créé à partir de 666 (jamais exécutable à la création), un dossier à partir de 777. Le umask retire des droits : avec 0022, 666 - 022 = **644** ; avec 0002, 666 - 002 = **664**. On ne garde pas 666 car tout le monde pourrait modifier le fichier.

## A3
`/etc/passwd` décrit les comptes (nom, UID, shell) et de nombreux programmes en ont besoin (par exemple `ls` pour afficher le propriétaire). Les empreintes des mots de passe sont dans `/etc/shadow`, réservé à root et au groupe shadow, pour qu'aucun compte ne puisse les copier et les casser hors ligne. `chmod 777` donne l'écriture et l'exécution à tous : un compte ou un processus compromis peut modifier le fichier. Il vaut mieux chercher la vraie cause (`chown`, groupe manquant, bit `x` absent) et donner le minimum de droits.

## B1
PID : identifiant du processus. PPID : PID de son parent. Le PPID de `sleep` est le PID de mon shell (`$$`), car c'est lui qui l'a lancé. `[s]leep` évite que `grep` se trouve lui-même : sa ligne de commande contient `[s]leep`, qui ne correspond pas au motif.

## B2
`kill PID` envoie SIGTERM (15) : le programme peut s'arrêter proprement (fermer fichiers et connexions). `kill -9` envoie SIGKILL : le noyau supprime le processus immédiatement, sans nettoyage, ce qui peut laisser des fichiers ou des verrous incohérents. On l'utilise en dernier recours.

## B3
Une variable de shell n'existe que dans le shell courant. `bash -c` lance un processus enfant qui ne reçoit que l'environnement, donc les variables exportées. `export` marque la variable pour qu'elle soit copiée dans l'environnement des enfants. Les apostrophes empêchent le shell parent de remplacer `$MA_VAR` : c'est l'enfant qui la lit.

## B4
`~/.ssh` est en 700 (`drwx------`) et `id_ed25519` en 600 (`-rw-------`). Si la clé privée est lisible par d'autres, SSH la refuse (« UNPROTECTED PRIVATE KEY FILE ») : une clé lisible par d'autres comptes doit être considérée comme compromise.

## C1
`-e` : arrêt dès qu'une commande échoue (exemple : un `cd` raté, la suite s'exécute dans le mauvais dossier). `-u` : une variable non définie est une erreur (exemple : `$ECHEC` au lieu de `$ECHECS`). `-o pipefail` : un tuyau échoue si une de ses commandes échoue, pas seulement la dernière (exemple : `df` en erreur masquée par `awk`).

## C2
Avec `2> /dev/null`, les lignes `[KO]` et le résumé d'échec disparaissent, car ils partent sur la sortie d'erreur. Séparer les flux permet de rediriger le résultat normal sans perdre les erreurs, et la CI peut les traiter différemment. Le code de sortie reste 1.

## D1
`VARIABLE=valeur commande` place la variable dans l'environnement de cette seule commande. Le shell courant n'est pas modifié : `echo "$DISQUE_MIN_MO"` n'affiche rien après coup.

## D2
`((ECHECS++))` est une post-incrémentation : l'expression vaut l'ancienne valeur, 0. Or `(( ... ))` renvoie le code 1 quand son expression vaut 0. Avec `set -e`, ce code 1 arrête le script au premier `[KO]`. `ECHECS=$((ECHECS + 1))` est une affectation dont le code est toujours 0.

## E1
GitHub contient un commit de Moussa que je n'ai pas en local. Accepter mon push le ferait disparaître, donc Git refuse (« fetch first »). Le hint conseille d'intégrer d'abord le travail distant avec `git pull`, puis de repousser. Je n'ai jamais utilisé `--force`.

## E2
Entre `<<<<<<< HEAD` et `=======` : ma version (HEAD = ma branche). Entre `=======` et `>>>>>>> [hash]` : la version de Moussa (le commit entrant, dont le hash est affiché).

## E3
Le commit de fusion **[HASH]** a deux parents : **[PARENT1]** (le mien) et **[PARENT2]** (celui de Moussa). Je l'ai montré avec `git show --no-patch --format="%h %p %s" HEAD`.

## F1
[Compare TA sortie locale et celle du runner.] Le nom de machine change (runner créé puis détruit). Python est la version installée par `setup-python` (3.13). L'espace disque est différent. `TICKETDESK_ENV` vaut `ci` (définie dans le workflow, car `.env` n'est pas versionné). La clé SSH est absente sur le runner : `[AVERT]`, sans faire échouer le job.

## F2
Avec un `exit 0` systématique, la CI resterait toujours verte, car elle lit le code de sortie et non les messages. Le contrôle donnerait une fausse assurance et le problème serait découvert plus tard, au déploiement.
