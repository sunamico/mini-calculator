cmake_minimum_required(VERSION 3.10)
project(CalculatorProject)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)

# Створюємо бібліотеку
add_library(calc STATIC add.cpp)

# Створюємо виконуваний файл
add_executable(main main.cpp)

# Лінкуємо бібліотеку до виконуваного файлу
target_link_libraries(main calc)
