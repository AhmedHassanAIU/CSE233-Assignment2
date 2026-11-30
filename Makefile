.RECIPEPREFIX = >
CC = gcc

all: process_creation output_program loader

process_creation: process_creation.c
> $(CC) process_creation.c -o process_creation

output_program: file1.c file2.c
> $(CC) file1.c file2.c -o output_program

loader: loader.c
> $(CC) loader.c -o loader

clean:
> rm -f process_creation output_program loader
