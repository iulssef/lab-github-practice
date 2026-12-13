#pragma once
#include <string>

// Комплексное число z = re + im*i
struct Complex {
    double re;
    double im;
};

Complex add(Complex a, Complex b);
Complex subtract(Complex a, Complex b);
Complex multiply(Complex a, Complex b);
Complex divide(Complex a, Complex b);   // исключение при делении на 0
std::string toString(Complex z);
