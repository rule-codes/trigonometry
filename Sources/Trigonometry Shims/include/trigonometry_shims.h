#ifndef TRIGONOMETRY_SHIMS_H
#define TRIGONOMETRY_SHIMS_H

// The C math library's trigonometric functions, through the compiler's builtins: one declaration for every
// platform, Embedded Swift included, where no platform C module can be imported.

#define TRIGONOMETRY_SHIM static inline __attribute__((__always_inline__))

TRIGONOMETRY_SHIM double trigonometry_sin(double x) { return __builtin_sin(x); }
TRIGONOMETRY_SHIM double trigonometry_cos(double x) { return __builtin_cos(x); }
TRIGONOMETRY_SHIM double trigonometry_tan(double x) { return __builtin_tan(x); }
TRIGONOMETRY_SHIM double trigonometry_asin(double x) { return __builtin_asin(x); }
TRIGONOMETRY_SHIM double trigonometry_acos(double x) { return __builtin_acos(x); }
TRIGONOMETRY_SHIM double trigonometry_atan(double x) { return __builtin_atan(x); }
TRIGONOMETRY_SHIM double trigonometry_sinh(double x) { return __builtin_sinh(x); }
TRIGONOMETRY_SHIM double trigonometry_cosh(double x) { return __builtin_cosh(x); }
TRIGONOMETRY_SHIM double trigonometry_tanh(double x) { return __builtin_tanh(x); }
TRIGONOMETRY_SHIM double trigonometry_asinh(double x) { return __builtin_asinh(x); }
TRIGONOMETRY_SHIM double trigonometry_acosh(double x) { return __builtin_acosh(x); }
TRIGONOMETRY_SHIM double trigonometry_atanh(double x) { return __builtin_atanh(x); }
TRIGONOMETRY_SHIM double trigonometry_atan2(double y, double x) { return __builtin_atan2(y, x); }

TRIGONOMETRY_SHIM float trigonometry_sinf(float x) { return __builtin_sinf(x); }
TRIGONOMETRY_SHIM float trigonometry_cosf(float x) { return __builtin_cosf(x); }
TRIGONOMETRY_SHIM float trigonometry_tanf(float x) { return __builtin_tanf(x); }
TRIGONOMETRY_SHIM float trigonometry_asinf(float x) { return __builtin_asinf(x); }
TRIGONOMETRY_SHIM float trigonometry_acosf(float x) { return __builtin_acosf(x); }
TRIGONOMETRY_SHIM float trigonometry_atanf(float x) { return __builtin_atanf(x); }
TRIGONOMETRY_SHIM float trigonometry_sinhf(float x) { return __builtin_sinhf(x); }
TRIGONOMETRY_SHIM float trigonometry_coshf(float x) { return __builtin_coshf(x); }
TRIGONOMETRY_SHIM float trigonometry_tanhf(float x) { return __builtin_tanhf(x); }
TRIGONOMETRY_SHIM float trigonometry_asinhf(float x) { return __builtin_asinhf(x); }
TRIGONOMETRY_SHIM float trigonometry_acoshf(float x) { return __builtin_acoshf(x); }
TRIGONOMETRY_SHIM float trigonometry_atanhf(float x) { return __builtin_atanhf(x); }
TRIGONOMETRY_SHIM float trigonometry_atan2f(float y, float x) { return __builtin_atan2f(y, x); }

#if !defined(_WIN32) && !defined(__ANDROID__) && (defined(__i386__) || defined(__x86_64__))
TRIGONOMETRY_SHIM long double trigonometry_sinl(long double x) { return __builtin_sinl(x); }
TRIGONOMETRY_SHIM long double trigonometry_cosl(long double x) { return __builtin_cosl(x); }
TRIGONOMETRY_SHIM long double trigonometry_tanl(long double x) { return __builtin_tanl(x); }
TRIGONOMETRY_SHIM long double trigonometry_asinl(long double x) { return __builtin_asinl(x); }
TRIGONOMETRY_SHIM long double trigonometry_acosl(long double x) { return __builtin_acosl(x); }
TRIGONOMETRY_SHIM long double trigonometry_atanl(long double x) { return __builtin_atanl(x); }
TRIGONOMETRY_SHIM long double trigonometry_sinhl(long double x) { return __builtin_sinhl(x); }
TRIGONOMETRY_SHIM long double trigonometry_coshl(long double x) { return __builtin_coshl(x); }
TRIGONOMETRY_SHIM long double trigonometry_tanhl(long double x) { return __builtin_tanhl(x); }
TRIGONOMETRY_SHIM long double trigonometry_asinhl(long double x) { return __builtin_asinhl(x); }
TRIGONOMETRY_SHIM long double trigonometry_acoshl(long double x) { return __builtin_acoshl(x); }
TRIGONOMETRY_SHIM long double trigonometry_atanhl(long double x) { return __builtin_atanhl(x); }
TRIGONOMETRY_SHIM long double trigonometry_atan2l(long double y, long double x) { return __builtin_atan2l(y, x); }
#endif

#endif
