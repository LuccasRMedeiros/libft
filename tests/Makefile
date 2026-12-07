TARGET=libft_tests

UNITY=./Unity-2.7.0

CC=gcc

SRC=$(wildcard ./*.c)

INC=-I ../ -I./tests/src/

LNK=-l./Unity-2.7.0/build/libunity.a

all:
	$(CC) $(SRC) $(INC) -o $(TARGET) $(LNK)

build_unity:
	mkdir -p $(UNITY)/build

