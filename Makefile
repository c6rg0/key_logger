BIN := key-logger 
BUILD_DIR := ./build
SRC_DIRS := ./client

SRCS := $(wildcard client/*.c)
SRCS := $(filter-out client/inspo_key_logger.c, $(SRCS))

OBJS := $(SRCS:%=$(BUILD_DIR)/%.o)
DEPS := $(OBJS:.o=.d)

INC_DIRS := $(shell find $(SRC_DIRS) -type d)
INC_FLAGS := $(addprefix -I,$(INC_DIRS))

CC=gcc
CFLAGS:=$(CFLAGS) -std=gnu11 -O2 -Wall -Wextra -Isrc/ -MMD -MP -fcommon

$(BUILD_DIR)/$(BIN): $(OBJS)
	$(CXX) $(OBJS) -o $@ $(LDFLAGS)

$(BUILD_DIR)/%.c.o: %.c
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

.PHONY: clean
clean:
	rm -r $(BUILD_DIR)

-include $(DEPS)
