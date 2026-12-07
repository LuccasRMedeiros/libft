cmake_minimum_required(VERSION 3.31.6)

project("ft" LANGUAGES C)

include("${CMAKE_CURRENT_LIST_DIR}/cmake/linux.cmake")

file(GLOB_RECURSE SRC	"${CMAKE_CURRENT_LIST_DIR}/src/*.c")
set(INC		"${CMAKE_CURRENT_LIST_DIR}")
set(UNIT	"${CMAKE_CURRENT_LIST_DIR}/tests")

add_library("${PROJECT_NAME}" STATIC "${SRC}")

target_include_directories(${PROJECT_NAME} PRIVATE ${INC})
