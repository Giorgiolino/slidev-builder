# Parameters
OSTYPE           := $(shell uname --kernel-name	)
CURRENT_DIR 	 := $(dir $(realpath $(lastword $(MAKEFILE_LIST))))

.DEFAULT_GOAL     := help

DOCKER           ?= docker

#- —— 📰 General 📰 ——————————————————————————————————————————
help: #- Outputs this help screen
	@grep -hE '(^[a-zA-Z0-9_-]+:.*?#-.*$$)|(^#-)' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?#- "}{printf "\033[32m%-25s\033[0m %s\n", $$1, $$2}' | sed -e 's/\[32m#-/[33m/'

#- —— 🐳 Docker —————————————————————————————————————————————————————————

docker-build:  #- Starts the entire stack
	@docker build --build-arg IMAGE_CREATED="$(date --rfc-3339=date)" --tag gknb/slidev-builder:dev .

