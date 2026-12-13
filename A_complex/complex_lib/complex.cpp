#include "complex.h"
#include <cmath>
#include <sstream>
#include <stdexcept>

Complex add(Complex a, Complex b)      { return { a.re + b.re, a.im + b.im }; }
Complex subtract(Complex a, Complex b) { return { a.re - b.re, a.im - b.im }; }

Complex multiply(Complex a, Complex b) {
    return { a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re };
}

Complex divide(Complex a, Complex b) {
    double d = b.re * b.re + b.im * b.im;
    if (d == 0) throw std::invalid_argument("Деление на ноль!");
    return { (a.re * b.re + a.im * b.im) / d, (a.im * b.re - a.re * b.im) / d };
}

std::string toString(Complex z) {
    std::ostringstream s;
    s << z.re << (z.im < 0 ? " - " : " + ") << std::fabs(z.im) << "i";
    return s.str();
}
