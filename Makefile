# Імена файлів
CC = g++
CFLAGS = -Wall -Wextra -std=c++17
LIB = libcalc.a
OBJ = add.o main.o

# Основна ціль
all: $(LIB) main

# Створення статичної бібліотеки
$(LIB): add.o
	ar rcs $(LIB) add.o

# Компіляція головного файлу
main: main.o $(LIB)
	$(CC) $(CFLAGS) -o main main.o -L. -lcalc

# Правила компіляції
%.o: %.cpp
	$(CC) $(CFLAGS) -c $<

# Очистка
clean:
	rm -f *.o $(LIB) main
