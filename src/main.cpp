#include <iostream>
#include <string>

int main() {
    std::cout << "=== Hello from Jenkins + Docker! ===" << std::endl;
    std::cout << "Compilato ed eseguito automaticamente da Jenkins" << std::endl;

    int a = 10, b = 32;
    std::cout << "Risultato: " << a << " + " << b << " = " << (a + b) << std::endl;

    return 0;
}