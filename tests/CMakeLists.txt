cmake_minimum_required(VERSION 3.31.6)

project("libft_test" LANGUAGES C)

file(GLOB SRC   "${CMAKE_CURRENT_LIST_DIR}/*.c")
set(UNITY   "${CMAKE_CURRENT_LIST_DIR}/Unity-2.7.0")
set(LIBFT   "${CMAKE_CURRENT_LIST_DIR}/..")
set(INC     "${LIBFT}/src" "${UNITY}/src")

add_subdirectory(${UNITY})

add_executable("${PROJECT_NAME}" "${SRC}")

target_include_directories(${PROJECT_NAME} PUBLIC ${INC})
target_link_libraries(${PROJECT_NAME} "${LIBFT}/libft.a" "${UNITY}/build/libunity.a")
