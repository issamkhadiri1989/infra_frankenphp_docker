start:
	docker compose start
stop:
	docker compose stop
build:
	docker compose build --force-rm
up:
	docker compose up -d --no-recreate --remove-orphans
enter:
	docker compose exec franken_php bash