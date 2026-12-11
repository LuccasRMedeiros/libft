cmake_minimum_required(VERSION 3.31.6)

include("${CMAKE_CURRENT_LIST_DIR}/cmake/linux.cmake")

project("ft" LANGUAGES C)

include(CTest)

file(GLOB_RECURSE SRC	"${CMAKE_CURRENT_LIST_DIR}/src/*.c")
set(TESTS	"${CMAKE_CURRENT_LIST_DIR}/tests")

add_library("${PROJECT_NAME}" STATIC "${SRC}")

add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/tests)
add_test(NAME "Libft Test" COMMAND ./tests/libft_test)
