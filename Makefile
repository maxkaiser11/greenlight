-include .env
export

MIGRATIONS_DIR ?= ./migrations/

ifndef GREENLIGHT_DB_DNS
	$(error GREENLIGHT_DB_DNS is not set. Add it to .env)
endif

run:
	go run ./cmd/api/
db:
	docker exec -it postgres18 psql --host=localhost --dbname=greenlight --username=greenlight

migrate-up:
	migrate -path=$(MIGRATIONS_DIR) -database=$(GREENLIGHT_DB_DNS) up

migrate-down:
	migrate -path=$(MIGRATIONS_DIR) -database=$(GREENLIGHT_DB_DNS) up

migrate-version:
		migrate -path=$(MIGRATIONS_DIR) -database=$(GREENLIGHT_DB_DNS) version
	
