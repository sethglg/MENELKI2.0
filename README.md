# Menelki 2.0 — Skills Claude pour sites e-commerce futuristes

Une chaîne de quatre skills qui permet à Claude de concevoir, animer et faire vendre des boutiques en ligne futuristes pour la jeunesse en Côte d'Ivoire (Menelki, Urban Drip et les suivantes). Pensée pour le mobile, les connexions variables, le paiement par mobile money et la commande par WhatsApp.

## La chaîne

| Ordre | Skill | Rôle |
|---|---|---|
| 1 | `menelki-direction-artistique` | Fixe l'allure : promesse, palette (un seul accent), typographie, grille, signature "Drop", interdits. Le brief validé s'impose aux autres skills. |
| 2 | `menelki-mouvement-3d` | Exécute le mouvement : produit qui flotte, révélation de titres, compte à rebours du Drop, 360°, 3D à la demande, performance mobile, accessibilité. |
| 3 | `menelki-parcours-achat` | Fait vendre : fiche produit, panier, paiement (paiement à la livraison, mobile money, CinetPay), livraison, textes, WhatsApp, parrainage. |
| 4 | `menelki-croissance` | Fait grandir : choix des produits, prix et marges en FCFA, marketing local (TikTok, Instagram, WhatsApp), plan 90 jours. |

Ordre d'usage conseillé : direction artistique, puis mouvement et parcours d'achat, puis croissance en continu. Aucun skill ne doit contredire le brief de direction artistique validé.

## Installation

Dans Claude (claude.ai) : ouvrir chaque fichier `.skill` et utiliser le bouton **Enregistrer le skill** quand il apparaît. Ou, dans Claude Code, placer chaque dossier de skill dans `.claude/skills/` du projet.

## Contenu

```
menelki-skills/
├── README.md
├── menelki-direction-artistique.skill
├── menelki-mouvement-3d.skill
│   └── references/ animations-css.md, 3d-produit.md
├── menelki-parcours-achat.skill
│   └── references/ paiement-livraison-ci.md, textes-modeles.md, fidelisation-parrainage.md
└── menelki-croissance.skill
    └── references/ plan-90-jours.md
```

## Principes communs

- **Mobile d'abord** (écran vertical d'environ 390 px), poids léger, `prefers-reduced-motion` respecté.
- **Un seul accent de couleur**, réservé à l'action principale ("Commander").
- **Honnêteté** : aucun faux avis, faux stock ou fausse urgence. Le Drop est l'urgence légitime.
- **Aucun secret dans le code du site** : les clés secrètes (paiement, base de données) restent côté serveur.
- **Données locales à vérifier** : frais d'opérateurs, prix fournisseurs, tarifs de livraison sont confirmés auprès des sources réelles avant d'être affichés.

## Origine et adaptations

La partie parcours d'achat et croissance reprend les idées utiles du dépôt open source [nexscope-ai/eCommerce-Skills](https://github.com/nexscope-ai/eCommerce-Skills) (audit de page d'atterrissage, optimisation de conversion, fiches produits FABE, recherche de produits, prix, marketing omnicanal, matrice d'Ansoff, fidélisation). Ces skills sources sont conçus pour Amazon, Shopify et Etsy ; ils ont été réécrits et complétés pour le contexte ivoirien. Le dépôt contient 157 skills au total : seuls ceux qui servent Menelki ont été retenus.

## Limites connues

- Le contenu des skills Nexscope est résumé à partir de leurs descriptions publiques ; le texte complet de chaque skill n'a pas été intégré mot pour mot.
- Le skill 3D suppose l'accès à des photos ou à des modèles ; sans studio, rester aux niveaux 0 à 2.
- Le paiement en ligne n'est pas branché : le skill décrit l'architecture (Supabase + fonction serveur + CinetPay) à mettre en œuvre.

## Prochaines étapes

1. Valider le brief de direction (palette, polices, Drop).
2. Séance photo simple des premiers produits.
3. Mettre en ligne la commande avec message WhatsApp, puis brancher CinetPay une fois le compte en production.
4. Premier Drop et suivi hebdomadaire.
