
include .env.local


build:
	 docker compose  build

clean:
	docker compose --env-file .env.local kill
	docker compose --env-file .env.local down --volumes --remove-orphans

reset: stop clean build start

restart: stop start

start:
	docker compose up -d --remove-orphans
# @echo Projet ${APP_NAME} disponible sur http://localhost

stop:
	docker compose  stop

db_shell:
	docker compose exec database bash