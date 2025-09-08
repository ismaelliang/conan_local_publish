#include <iostream>
#include "A.hpp"

int main() {
    std::cout << "=== ProjectB Demo Using ProjectA Library ===" << std::endl;
    std::cout << "Library: " << get_library_name() << std::endl;
    
    int a = 5, b = 3;
    std::cout << a << " + " << b << " = " << add(a, b) << std::endl;
    std::cout << a << " * " << b << " = " << multiply(a, b) << std::endl;
    
    std::cout << "Demo completed successfully!" << std::endl;
    return 0;
}
