BUILD_DIR := build
BIN       := $(BUILD_DIR)/raycasting
SRC       := src

.PHONY: all build run clean

all: build

build:
	@mkdir -p $(BUILD_DIR)
	odin build $(SRC) \
		-out:$(BIN) \
		-collection:project=. \
		-extra-linker-flags:"-rpath @executable_path/" \
		-debug

run: build
	./$(BIN)

clean:
	rm -rf $(BUILD_DIR)
