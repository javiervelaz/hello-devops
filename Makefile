APP_NAME=hello-devops
IMG?=$(APP_NAME):local

.PHONY: build run clean lint
	build:
		docker build -t $(IMG) .

run:
		docker run --rm $(IMG)

clean:
		-@docker rmi $(IMG) 2>/dev/null || true

lint:
		shellcheck app/hello.sh
			markdownlint "**/*.md" || true

