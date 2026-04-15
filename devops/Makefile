# ============================================
# DevOps Makefile (Build, Push, Deploy)
# ============================================

REGISTRY=myregistry.com/myproject
BACKEND_IMAGE=$(REGISTRY)/backend
FRONTEND_IMAGE=$(REGISTRY)/frontend
SCRIPTS=../scripts
TAG=latest

# -------------------------
# Build Images
# -------------------------

build-backend:
	docker build -f docker/backend.Dockerfile -t $(BACKEND_IMAGE):$(TAG) .

build-frontend:
	docker build -f docker/frontend.Dockerfile -t $(FRONTEND_IMAGE):$(TAG) .

build-all: build-backend build-frontend

# -------------------------
# Push Images
# -------------------------

push-backend:
	docker push $(BACKEND_IMAGE):$(TAG)

push-frontend:
	docker push $(FRONTEND_IMAGE):$(TAG)

push-all: push-backend push-frontend

# -------------------------
# Deployment
# -------------------------

deploy:
	$(SCRIPTS)/deploy.sh

restart:
	sudo systemctl restart myproject

logs:
	sudo journalctl -u myproject -f

# -------------------------
# Cleanup
# -------------------------

clean:
	docker system prune -f
