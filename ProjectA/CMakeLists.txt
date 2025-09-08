cmake_minimum_required(VERSION 3.15)
project(A LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Create the library
add_library(A SHARED src/A.cpp)

# Set target properties
target_include_directories(A PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:include>
)

# Installation rules
install(TARGETS A
    EXPORT ATargets
    LIBRARY DESTINATION lib
    ARCHIVE DESTINATION lib
    RUNTIME DESTINATION bin
)

install(DIRECTORY include/ DESTINATION include)

# Generate and install cmake config files
include(CMakePackageConfigHelpers)

install(EXPORT ATargets
    FILE ATargets.cmake
    NAMESPACE A::
    DESTINATION lib/cmake/A
)

# Create AConfig.cmake
configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/AConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/AConfig.cmake"
    INSTALL_DESTINATION lib/cmake/A
)

write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/AConfigVersion.cmake"
    VERSION 1.0.0
    COMPATIBILITY SameMajorVersion
)

install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/AConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/AConfigVersion.cmake"
    DESTINATION lib/cmake/A
)
