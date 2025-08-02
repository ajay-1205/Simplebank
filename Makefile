postgres:
	docker run --name postgres12 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=secret -p 55432:5432 -d postgres:17-alpine

createdb:
	docker exec -it postgres12 createdb --username=root --owner=root Simple_bank

dropdb:
	docker exec -it postgres12 dropdb Simple_bank

migrateup:
	migrate -path db/migration -database "postgresql://root:secret@localhost:55432/Simple_bank?sslmode=disable" -verbose up

migratedown:
	migrate -path db/migration -database "postgresql://root:secret@localhost:55432/Simple_bank?sslmode=disable" -verbose down

force:
	migrate -path db/migration -database "postgresql://root:secret@localhost:55432/Simple_bank?sslmode=disable" force 000001

sqlc:
	sqlc generate

.PHONY: postgres createdb dropdb migrateup migratedown force sqlc

