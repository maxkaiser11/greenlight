run:
	go run ./cmd/api/
db:
	docker exec -it postgres18 psql --host=localhost --dbname=greenlight --username=greenlight
