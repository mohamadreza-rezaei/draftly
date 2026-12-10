.PHONY: help migrate seed setup check test

help:
	@printf '%s\n' \
		'make migrate   Create the draftly database if needed and apply supabase/migrations' \
		'make seed      Insert the empty primary workspace' \
		'make setup     migrate, then seed' \
		'make check     Run the grant and workflow checks against the draftly database' \
		'make test      Run the checks on a fresh throwaway database'

migrate:
	./scripts/db.sh migrate

seed:
	./scripts/db.sh seed

setup: migrate seed

check:
	./scripts/db.sh check

test:
	./scripts/db.sh test
