.PHONY: postgres adminer migrate

# 1. Added --name so other tools can find this container
# 2. Added -e POSTGRES_DB=reddit so the database actually exists
postgres:
	docker run --rm -it -p 5432:5432 --name pg-server -e POSTGRES_PASSWORD=secret -e POSTGRES_DB=reddit postgres

# On Windows, use host.docker.internal in the Adminer UI "Server" field
adminer:
	docker run --rm -it -p 8080:8080 adminer

# Since 'migrate' runs on your Windows host (not in Docker), localhost is correct,
# but the database 'reddit' must exist (added above).
migrate:
	migrate -source file://migration -database "postgres://postgres:secret@localhost:5432/reddit?sslmode=disable" up
