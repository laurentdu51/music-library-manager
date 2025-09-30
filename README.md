# 🎵 Music Library Manager

Un gestionnaire de bibliothèque musicale moderne avec interface web, conçu pour les NAS et serveurs domestiques.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Python](https://img.shields.io/badge/python-3.11+-green.svg)
![Docker](https://img.shields.io/badge/docker-ready-blue.svg)

## ✨ Fonctionnalités

- 🧹 **Nettoyage automatique** des noms de fichiers
- 🏷️ **Gestion des métadonnées** (ID3, FLAC, M4A, OGG)
- 📁 **Réorganisation intelligente** (Artiste/Album)
- 🎨 **Interface web moderne** et responsive
- 🐳 **Déploiement Docker** simplifié
- 👁️ **Mode aperçu** avant toute modification
- 📊 **Statistiques** en temps réel

## 🚀 Installation rapide

### Avec Docker (recommandé)

```bash
# Cloner le projet
git clone https://github.com/$GITHUB_USERNAME/$PROJECT_NAME.git
cd $PROJECT_NAME

# Éditer docker-compose.yml pour configurer le chemin de votre musique
nano docker-compose.yml

# Lancer le conteneur
docker-compose up -d

# Accéder à l'interface
# Ouvrir http://localhost:5000 dans votre navigateur
```

### Installation manuelle

```bash
# Cloner et installer les dépendances
git clone https://github.com/$GITHUB_USERNAME/$PROJECT_NAME.git
cd $PROJECT_NAME
pip install -r requirements.txt

# Configurer le chemin de la musique
export MUSIC_PATH=/chemin/vers/votre/musique

# Lancer l'application
python app.py
```

## 📋 Prérequis

- Python 3.11+
- Docker et Docker Compose (pour l'installation Docker)
- Bibliothèque musicale avec formats supportés : MP3, FLAC, M4A, OGG, OPUS

## 🎯 Utilisation

1. **Scanner** votre bibliothèque pour analyser tous les fichiers
2. **Configurer** les options de traitement :
   - Nettoyage des noms de fichiers
   - Mise à jour des métadonnées
   - Réorganisation par artiste/album
3. **Prévisualiser** les modifications avec le mode aperçu
4. **Appliquer** les changements en un clic

## 🔧 Configuration

### Variables d'environnement

| Variable | Description | Défaut |
|----------|-------------|--------|
| `MUSIC_PATH` | Chemin vers la bibliothèque musicale | `/music` |
| `FLASK_ENV` | Environnement Flask | `production` |

### Structure d'organisation

Choisissez entre :
- **Artiste / Album** : `Artist/Album/Track.mp3`
- **Artiste seulement** : `Artist/Track.mp3`
- **Flat** : Pas de réorganisation

## 📸 Captures d'écran

[À ajouter : captures d'écran de l'interface]

## 🛠️ Développement

```bash
# Mode développement
export FLASK_ENV=development
python app.py

# Tests
pytest tests/

# Linter
flake8 app.py
```

## 🐛 Résolution des problèmes

**Le scanner ne trouve pas de fichiers**
- Vérifiez que le volume Docker est correctement monté
- Assurez-vous que `MUSIC_PATH` pointe vers le bon répertoire

**Erreurs de métadonnées**
- Installez `mutagen` : `pip install mutagen`
- Certains fichiers corrompus peuvent être ignorés

**Port déjà utilisé**
- Modifiez le port dans `docker-compose.yml` : `5001:5000`

## 📝 Roadmap

- [ ] Récupération automatique des pochettes d'album
- [ ] Détection et gestion des doublons
- [ ] Support des playlists
- [ ] API REST complète
- [ ] Authentification utilisateur
- [ ] Mode multi-utilisateurs
- [ ] Export des statistiques
- [ ] Intégration Last.fm / MusicBrainz

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à :

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👤 Auteur

Votre Nom - [@$GITHUB_USERNAME](https://github.com/$GITHUB_USERNAME)

## 🙏 Remerciements

- [Flask](https://flask.palletsprojects.com/) - Framework web
- [Mutagen](https://mutagen.readthedocs.io/) - Gestion des métadonnées audio
- [Docker](https://www.docker.com/) - Containerisation

---

⭐ Si ce projet vous aide, n'hésitez pas à lui donner une étoile sur GitHub !
