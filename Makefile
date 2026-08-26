# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++26 -Wall -Wextra -Iinclude

# Query pkg-config for flags
PKG_CONFIG_LIBS = $(shell pkg-config --cflags --libs sdl3)
LDLIBS = $(PKG_CONFIG_LIBS)

# Directories
SRC_DIR = src
BUILD_DIR = build
TARGET = $(BUILD_DIR)/app

# Automatically find all .cpp files in the src directory
SRCS = $(wildcard $(SRC_DIR)/*.cpp)
OBJS = $(patsubst $(SRC_DIR)/%.cpp, $(BUILD_DIR)/%.o, $(SRCS))

# Default target
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJS) | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $^ $(LDLIBS) -o $@

# Compile source files into object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create build directory if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Run the program
run: all
	./$(TARGET)

# Clean up build artifacts
clean:
	rm -rf $(BUILD_DIR)

# Phony targets
.PHONY: all run clean