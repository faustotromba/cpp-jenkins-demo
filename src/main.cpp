#include <iostream>

int somma(int a, int b) {
    return a + b;
}

int main() {
    std::cout << "=== Hello from Jenkins + Docker! ===" << std::endl;
    std::cout << "Compilato ed eseguito automaticamente da Jenkins" << std::endl;
    std::cout << "Risultato: 10 + 32 = " << somma(10, 32) << std::endl;
    return 0;
}