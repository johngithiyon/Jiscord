include .env
export 


migrate-create:
	migrate create -ext sql -dir ./internals/storage/migrations/  $(name)
migrate-up:
	migrate -path ./internals/storage/migrations/ -database "$(DATABASE_URL)" up
migrate-down:
	migrate -path ./internals/storage/migrations/  -database "$(DATABASE_URL)" down 1


MAIN=cmd/server/main.go

run:
	go run $(MAIN)