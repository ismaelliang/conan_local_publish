from conan import ConanFile
from conan.tools.cmake import CMake, cmake_layout, CMakeToolchain, CMakeDeps
from conan.tools.files import copy

class AConan(ConanFile):
    name = "liba"
    version = "1.0.0"
    package_type = "library"
    
    # Package metadata
    license = "MIT"
    author = "Your Name <your.email@example.com>"
    url = "https://github.com/youruser/ProjectA"
    description = "A sample C++ library for Conan demo"
    
    # Sources are located in the same place as this recipe, copy them to the recipe
    exports_sources = "CMakeLists.txt", "include/*", "src/*", "cmake/*"
    
    # Binary configuration
    settings = "os", "compiler", "build_type", "arch"
    options = {"shared": [True, False], "fPIC": [True, False]}
    default_options = {"shared": False, "fPIC": True}

    def config_options(self):
        if self.settings.os == "Windows":
            self.options.rm_safe("fPIC")

    def configure(self):
        if self.options.shared:
            self.options.rm_safe("fPIC")

    def layout(self):
        cmake_layout(self)

    def generate(self):
        deps = CMakeDeps(self)
        deps.generate()
        tc = CMakeToolchain(self)
        tc.generate()

    def build(self):
        cmake = CMake(self)
        cmake.configure()
        cmake.build()

    def package(self):
        cmake = CMake(self)
        cmake.install()

    def package_info(self):
        self.cpp_info.libs = ["A"]
        self.cpp_info.includedirs = ["include"]
        
        # Set the CMake file name and target name
        self.cpp_info.set_property("cmake_file_name", "A")
        self.cpp_info.set_property("cmake_target_name", "A::A")
