COMPOSE=docker compose -f docker-compose.dev.yml

# Container

.PHONY: build
build:
	$(COMPOSE) build

.PHONY: up
up:
	$(COMPOSE) up

.PHONY: down
down:
	$(COMPOSE) down

.PHONY: shell
shell:
	$(COMPOSE) run --rm api bash

.PHONY: bundle-install
bundle-install:
	$(COMPOSE) run --rm api bundle install

# Database

.PHONY: setup
setup:
	$(COMPOSE) run --rm api bundle exec rails db:prepare

.PHONY: setup-test
setup-test:
	$(COMPOSE) run --rm -e RAILS_ENV=test api bundle exec rails db:prepare

.PHONY: migration
migration:
	$(COMPOSE) run --rm api bundle exec rails g migration $(name)

.PHONY: migrate
migrate:
	$(COMPOSE) run --rm api bundle exec rails db:migrate

.PHONY: rollback
rollback:
	$(COMPOSE) run --rm api bundle exec rails db:rollback

# Rails

.PHONY: console
console:
	$(COMPOSE) run --rm api bundle exec rails c

.PHONY: routes
routes:
	$(COMPOSE) run --rm api bundle exec rails routes

.PHONY: annotate
annotate:
	$(COMPOSE) run --rm api bundle exec annotaterb models

.PHONY: exec
exec:
	$(COMPOSE) run --rm api bundle exec $(command)

# Quality

.PHONY: test
test:
	$(COMPOSE) run --rm api bundle exec rspec $(file)

.PHONY: lint
lint:
	$(COMPOSE) run --rm api bundle exec rubocop

.PHONY: check
check:
	$(COMPOSE) run --rm api sh -c "bundle exec rspec && bundle exec rubocop"

# Docs

.PHONY: swagger
swagger:
	$(COMPOSE) run --rm -e RAILS_ENV=test -e COVERAGE=false -e ADDITIONAL_RSPEC_OPTS="--require swagger_helper" api bundle exec rails rswag:specs:swaggerize

# Template

.PHONY: rename
rename:
	$(COMPOSE) run --rm --no-deps api bin/rename $(name)
