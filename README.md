# fahsound

Un package R qui lance un son dès qu'une erreur survient.

## Installation

Vous pouvez installer ce package directement depuis GitHub en utilisant `remotes` ou `devtools` :

```r
# Si vous n'avez pas remotes
install.packages("remotes")

# Installation du package
remotes::install_github("VOTRE_NOM_UTILISATEUR/fahsound")
```

## Utilisation

Une fois le package chargé, il s'active automatiquement. Chaque erreur dans la console R déclenchera le son "FAH Echo".

```r
library(fahsound)

# Pour tester manuellement :
play_fah()

# Pour générer une erreur et entendre le son :
1 + "a" 

# Pour désactiver le son des erreurs :
disable_fah()

# Pour le réactiver :
enable_fah()
```

## Crédits
Le son `fah.mp3` est inclus dans le package.
