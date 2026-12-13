#include <iostream>
#include <sstream>
#include <string>
#include "complex.h"
#ifdef _WIN32
#include <windows.h>
#endif

// Читает "a b"; при пустой или неверной строке берёт значение по умолчанию
Complex readComplex(const char* name, Complex def) {
    std::cout << name << " (два числа через пробел, Enter = " << toString(def) << "): ";
    std::string line;
    std::getline(std::cin, line);
    std::istringstream in(line);
    Complex z;
    if (in >> z.re >> z.im) return z;
    if (!line.empty()) std::cout << "Неверный ввод, взято значение по умолчанию.\n";
    return def;
}

int main() {
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
#endif
    Complex a = readComplex("z1", { 3, 4 });
    Complex b = readComplex("z2", { 1, -2 });

    std::cout << "\nz1 = " << toString(a) << "\nz2 = " << toString(b) << "\n";
    std::cout << "z1 + z2 = " << toString(add(a, b)) << "\n";
    std::cout << "z1 - z2 = " << toString(subtract(a, b)) << "\n";
    std::cout << "z1 * z2 = " << toString(multiply(a, b)) << "\n";
    try {
        std::cout << "z1 / z2 = " << toString(divide(a, b)) << "\n";
    } catch (const std::exception& e) {
        std::cout << "z1 / z2: " << e.what() << "\n";
    }
}
