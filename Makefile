CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic -Wconversion
DEBUG_CFLAGS = -g3 -ggdb

SRC_DIR = src
OUT_DIR = bin

MKDIR = mkdir -p $(OUT_DIR) $(dir $@)

ifeq ($(OS), Windows_NT)
	TARGET = bk64.exe
    RM = del /Q /f
else
	TARGET = bk64
    RM = rm -rf
	CFLAGS += -lm
endif


SRC_FILES := $(wildcard $(SRC_DIR)/*.c)
OBJ_FILES := $(patsubst $(SRC_DIR)/%.c,$(OUT_DIR)/%.o,$(SRC_FILES))
DEP_FILES := $(OBJ_FILES:.o=.d)

-include $(DEP_FILES)

all: $(TARGET)

debug: CFLAGS += $(DEBUG_CFLAGS)
debug: $(TARGET)

$(TARGET): $(OBJ_FILES)
	$(CC) -o $(OUT_DIR)/$@ $^ $(CFLAGS)

$(OUT_DIR)/%.o: $(SRC_DIR)/%.c
	@$(MKDIR)
	$(CC) -c -o $@ $< $(CFLAGS)

clean:
	@$(RM) $(OUT_DIR)
