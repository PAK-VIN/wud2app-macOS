# wud2app Makefile
# macOS universal architecture builds

CC = clang

TARGET = wud2app-macOS

SOURCES = main.c wudparts.c rijndael.c sha1.c

CFLAGS = -Wall -Wextra -O3

BUILD_DIR = build
DIST_DIR = dist

MACOS_INTEL = $(BUILD_DIR)/macos-x86_64/$(TARGET)
MACOS_ARM64 = $(BUILD_DIR)/macos-arm64/$(TARGET)

.PHONY: all macos macos-intel macos-arm64 clean

all: macos

macos: macos-intel macos-arm64

macos-intel:
	@mkdir -p $(BUILD_DIR)/macos-x86_64
	$(CC) $(CFLAGS) -arch x86_64 \
		$(SOURCES) \
		-o $(MACOS_INTEL)

macos-arm64:
	@mkdir -p $(BUILD_DIR)/macos-arm64
	$(CC) $(CFLAGS) -arch arm64 \
		$(SOURCES) \
		-o $(MACOS_ARM64)

clean:
	rm -rf $(BUILD_DIR) $(DIST_DIR)