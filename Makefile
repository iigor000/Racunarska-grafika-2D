CXX := g++
CXXFLAGS := -std=c++20 -Wall -Wextra -Wno-unused-parameter
LDFLAGS := -lGL -lGLEW -lglfw -lm

SRC_DIR := sv29_2023_p2D
SRCS := $(SRC_DIR)/Main.cpp $(SRC_DIR)/Util.cpp
TARGET := $(SRC_DIR)/rolerkoster

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRCS) $(SRC_DIR)/Util.h $(SRC_DIR)/stb_image.h
	$(CXX) $(CXXFLAGS) $(SRCS) -o $(TARGET) $(LDFLAGS)

run: $(TARGET)
	cd $(SRC_DIR) && ./rolerkoster

clean:
	rm -f $(TARGET)
