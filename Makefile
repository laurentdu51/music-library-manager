.PHONY: help build up down logs clean test lint format

help:
	@echo "Music Library Manager - Commandes disponibles:"
	@echo "  make build    - Construire l'image Docker"
	@echo "  make up       - Démarrer le conteneur"
	@echo "  make down     - Arrêter le conteneur"
	@echo "  make logs     - Voir les logs"
	@echo "  make restart  - Redémarrer le conteneur"
	@echo "  make clean    - Nettoyer les conteneurs et volumes"
	@echo "  make test     - Lancer les tests"
	@echo "  make lint     - Vérifier le code"
	@echo "  make format   - Formater le code"

build:
	docker-compose build

up:
	docker-compose up -d
	@echo "✅ Application démarrée sur http://localhost:5000"

down:
	docker-compose down

logs:
	docker-compose logs -f

restart:
	docker-compose restart

clean:
	docker-compose down -v
	docker system prune -f

test:
	pytest tests/ -v

lint:
	flake8 app.py

format:
	black app.py
	autopep8 --in-place --aggressive app.py
