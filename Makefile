CC = gcc
CFLAGS = -Wall -Wextra

all: process_creation output_program simple_program

process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	@echo "--- Exercise 1: fork() ---"
	./process_creation
	@echo "--- Exercise 5: linker ---"
	./output_program
	@echo "--- Exercise 6: loader (ldd) ---"
	./simple_program
	ldd simple_program

processes:
	./process_commands.sh

clean:
	rm -f process_creation output_program simple_program *.o

.PHONY: all run processes clean
