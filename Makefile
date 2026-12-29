.DEFAULT_GOAL := help
RUN = docker compose run --rm php

.PHONY: help
help: ## Affiche cette aide
	@grep -hE '^[a-z%-]+:.*##' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "%-12s %s\n", $$1, $$2}'

.PHONY: install
install: ## Construit l'image et installe les dépendances
	docker compose build
	$(RUN) composer install

.PHONY: test
test: ## Lance tous les tests
	$(RUN) composer test

.PHONY: structure
structure: ## Vérifie la configuration et les services
	$(RUN) composer structure

etape-%: ## Lance les tests d'une étape, par exemple : make etape-1
	$(RUN) composer $@

.PHONY: rabbitmq
rabbitmq: ## Lance les tests avec un vrai RabbitMQ
	$(RUN) composer rabbitmq

.PHONY: sh
sh: ## Ouvre un terminal dans le conteneur PHP
	$(RUN) bash

.PHONY: stop
stop: ## Arrête les conteneurs
	docker compose down
