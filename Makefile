BINARY_NAME=air
MAIN_PATH=./src/cmd/main.go
BUILD_DIR=./bin
GUI_DIR=./gui


.PHONY: all build run test clean lint gui-dev gui-build gui-run

all: clean lint test build

build:
	mkdir -p $(BUILD_DIR)
	go build -o $(BUILD_DIR)/$(BINARY_NAME) $(MAIN_PATH)

run:
	go run $(MAIN_PATH)

test:
	go test -v -race -count=1 ./...

clean:
	rm -rf $(BUILD_DIR)

lint:
	golangci-lint run

gui-dev:
	cd $(GUI_DIR) && wails3 dev

gui-build:
	cd $(GUI_DIR) && wails3 build

gui-run: gui-build
	$(GUI_DIR)/bin/$(BINARY_NAME)
