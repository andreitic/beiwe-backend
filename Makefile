dev-up-build-detach:
	$(MAKE) dev-base-build # $(MAKE) command calls on this Makefile, meaning it will call the command inside this Makefile (recursive calls)
	$(MAKE) dev-build args=-d
	$(MAKE) dev-migrate
	$(MAKE) dev-collect-static

dev-up-build:
	$(MAKE) dev-base-build
	$(MAKE) dev-build

dev-post-build:
	$(MAKE) dev-migrate
	$(MAKE) dev-collect-static

dev-base-build:
	@echo "\n\n\nBuilding base image.."
	docker build -f docker_management/backend/Dockerfile --target beiwe-server-base --build-arg PYTHON_VERSION=3.12 --build-arg PYTHON_SLIM_TAG=3.12-slim -t beiwe-server-dev-base .

dev-build:
	@echo "\n\n\nBuilding images and running containers.."
	docker compose -f docker_management/docker-compose.yml -f docker_management/docker-compose.override.yml --env-file docker_management/.envs/.env.dev up --build $(args)

dev-migrate:
	@echo "\n\n\nMigrating database.."
	docker compose -f docker_management/docker-compose.yml -f docker_management/docker-compose.override.yml --env-file docker_management/.envs/.env.dev exec -u 0 web python manage.py migrate --noinput

dev-collect-static:
	@echo "\n\n\nCollecting static files.."
	docker compose -f docker_management/docker-compose.yml -f docker_management/docker-compose.override.yml --env-file docker_management/.envs/.env.dev exec -u 0 web python manage.py collectstatic --no-input --clear

prod-up-build-detach:
	$(MAKE) prod-base-build
	$(MAKE) prod-build args=-d
	$(MAKE) prod-migrate
	$(MAKE) prod-collect-static

prod-up-build:
	$(MAKE) prod-base-build
	$(MAKE) prod-build

prod-post-build:
	$(MAKE) prod-migrate
	$(MAKE) prod-collect-static

prod-base-build:
	@echo "\n\n\nBuilding base image.."
	docker build -f docker_management/backend/Dockerfile --target beiwe-server-base --build-arg PYTHON_VERSION=3.8.19 --build-arg PYTHON_SLIM_TAG=3.8.19-slim -t beiwe-server-prod-base .

prod-build:
	@echo "\n\n\nBuilding images and running containers.."
	docker compose -f docker_management/docker-compose.yml -f docker_management/docker-compose.prod.yml --env-file docker_management/.envs/.env.prod up --build $(args)

prod-migrate:
	@echo "\n\n\nMigrating database.."
	docker compose -f docker_management/docker-compose.yml -f docker_management/docker-compose.prod.yml --env-file docker_management/.envs/.env.prod exec -u 0 web python manage.py migrate --noinput

prod-collect-static:
	@echo "\n\n\nCollecting static files.."
	docker compose -f docker_management/docker-compose.yml -f docker_management/docker-compose.prod.yml --env-file docker_management/.envs/.env.prod exec -u 0 web python manage.py collectstatic --no-input --clear
