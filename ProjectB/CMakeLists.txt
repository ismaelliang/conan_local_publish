cmake_minimum_required(VERSION 3.15)
project(B LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Create the executable
add_executable(B src/main.cpp)

# Find and link the A library
find_package(A REQUIRED)
target_link_libraries(B PRIVATE A::A)

# Set output directory
set_target_properties(B PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin"
)
