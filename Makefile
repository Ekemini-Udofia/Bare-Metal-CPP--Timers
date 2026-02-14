# Prototype
# $(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp
# 	$(CC) $(CFLAGS) $^ -o $@

CC = arm-none-eabi-gcc
CXX = arm-none-eabi-g++
AS = arm-none-eabi-gcc
# -STM32F0D
CFLAGS = -mcpu=cortex-m0 -DSTM32 -DSTM32F030F4Px -c -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -mfloat-abi=soft -mthumb
CXXFLAGS = $(CFLAGS) -std=c++11 -IInclude/ -ICMSIS/Core/Include -ICMSIS/Device/ST/STM32F0xx/Include -c
LDFLAGS = -mcpu=cortex-m0 --specs=nosys.specs "-Wl,-Map=build/build.map" "-Wl,--gc-sections" -static --specs=nano.specs -mfloat-abi=soft -mthumb "-Wl,--start-group" -lc -lm -lstdc++ -lsupc++ "-Wl,--end-group"
AS_FLAGS = -mcpu=cortex-m0 -mthumb -x assembler-with-cpp -c
SRC_DIR = Src
OBJ_DIR = Build/obj
BIN_DIR = Build/bin

# C_SRCS = CMSIS/Device/ST/STM32F0xx/Source/Templates/system_stm32f0xx.c
CPP_SRCS := $(wildcard $(SRC_DIR)/*.cpp)
ASM_SRCS := $(wildcard startup/*.s)

OBJS := \
	$(patsubst $(SRC_DIR)/%.cpp,$(OBJ_DIR)/%.o,$(CPP_SRCS)) \
	$(patsubst startup/%.s,$(OBJ_DIR)/%.o,$(ASM_SRCS))

LD_SCRIPT = STM32F030F4PX_FLASH.ld

# OBJS = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(SRCS))

.PHONY : all clean

all: $(BIN_DIR)/main.elf

# Ensure OBJ_DIR exists
$(OBJ_DIR) :
	mkdir -p $(OBJ_DIR)

# Ensure BIN_DIR exists
$(BIN_DIR) :
	mkdir -p $(BIN_DIR)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp | $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@

# $(OBJ_DIR)/%.o: $(C_SRCS) | $(OBJ_DIR)
# 	$(CC) $(CFLAGS) $< -o $@

$(OBJ_DIR)/Startup_stm32f030f4px.o : Startup/startup_stm32f030f4px.s | $(OBJ_DIR)
	$(AS) $(AS_FLAGS) $^ -o $@

$(BIN_DIR)/main.elf : $(OBJS) | $(BIN_DIR)
	$(CXX) $(LDFLAGS) -T$(LD_SCRIPT) $^ -o $@

clean :
	rm -rf build
