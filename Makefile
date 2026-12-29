.DEFAULT_GOAL := help
RUN = docker compose run --rm php

.PHONY: help
help: ## Show this help
	@grep -hE '^[a-z%-]+:.*##' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "%-12s %s\n", $$1, $$2}'

.PHONY: install
install: ## Build the image and install dependencies
	docker compose build
	$(RUN) composer install

.PHONY: test
test: ## Run all tests
	$(RUN) composer test

.PHONY: structure
structure: ## Check the configuration and services
	$(RUN) composer structure

step-%: ## Run the tests of one step, e.g. make step-1
	$(RUN) composer $@

.PHONY: rabbitmq
rabbitmq: ## Run the tests against a real RabbitMQ
	$(RUN) composer rabbitmq

.PHONY: sh
sh: ## Open a shell in the PHP container
	$(RUN) bash

.PHONY: stop
stop: ## Stop the containers
	docker compose down
