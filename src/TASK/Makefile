NASM = nasm
NASM_FLAGS = -f elf
GCC = gcc
GCC_COMPILE_FLAGS = -m32 -c
GCC_LINK_FLAGS = -m32

TASK1_OBJS = 1driver.o Task1.o asm_io.o
TASK1_EXEC = Task1

TASK2_1_OBJS = 2driver.o Task2_1-100.o asm_io.o
TASK2_1_EXEC = Task2_1-100

TASK2_2_OBJS = 2driver.o Task2_2name50-100.o asm_io.o
TASK2_2_EXEC = Task2_2name50-100

TASK2_3_OBJS = 2driver.o Task2_3sum.o asm_io.o
TASK2_3_EXEC = Task2_3sum

all: $(TASK1_EXEC) $(TASK2_1_EXEC) $(TASK2_2_EXEC) $(TASK2_3_EXEC)

$(TASK1_EXEC): $(TASK1_OBJS)
	$(GCC) $(GCC_LINK_FLAGS) $^ -o $@

1driver.o: 1driver.c
	$(GCC) $(GCC_COMPILE_FLAGS) $< -o $@

Task1.o: Task1.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

$(TASK2_1_EXEC): $(TASK2_1_OBJS)
	$(GCC) $(GCC_LINK_FLAGS) $^ -o $@

Task2_1-100.o: Task2_1-100.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

$(TASK2_2_EXEC): $(TASK2_2_OBJS)
	$(GCC) $(GCC_LINK_FLAGS) $^ -o $@

Task2_2name50-100.o: Task2_2name50-100.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

$(TASK2_3_EXEC): $(TASK2_3_OBJS)
	$(GCC) $(GCC_LINK_FLAGS) $^ -o $@

Task2_3sum.o: Task2_3sum.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

asm_io.o: asm_io.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

2driver.o: 2driver.c
	$(GCC) $(GCC_COMPILE_FLAGS) $< -o $@

clean:
	rm -f *.o $(TASK1_EXEC) $(TASK2_1_EXEC) $(TASK2_2_EXEC) $(TASK2_3_EXEC)

help:
	@echo "make                  : 编译所有Task"
	@echo "make task1            : 编译Task1"
	@echo "make task2_1-100      : 编译Task2_1-100"
	@echo "make task2_2name50-100: 编译Task2_2name50-100"
	@echo "make task2_3sum       : 编译Task2_3sum"
	@echo "make clean            : 清理编译产物"