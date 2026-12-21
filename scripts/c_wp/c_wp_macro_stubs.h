/* c_wp_macro_stubs.h — Semantic macro-intercept header for clang JSON AST extraction.
 *
 * Injected after a CPython C file's top #include block (with #line preservation)
 * so noisy atomic/GIL/refcount/container macros become clean typed `__cwp_*` calls
 * instead of expanding into dozens of lines of preprocessor boilerplate.
 */
#ifndef C_WP_MACRO_STUBS_H
#define C_WP_MACRO_STUBS_H

/* Refcounting */
void __cwp_Py_INCREF(const void *op);
void __cwp_Py_DECREF(const void *op);
void __cwp_Py_XINCREF(const void *op);
void __cwp_Py_XDECREF(const void *op);
void *__cwp_Py_NewRef(const void *op);
void *__cwp_Py_XNewRef(const void *op);
void __cwp_Py_SETREF(void *dst, void *op);
void __cwp_Py_XSETREF(void *dst, void *op);
void __cwp_Py_CLEAR(void *op);
int __cwp_Py_VISIT(const void *op);
long __cwp_Py_REFCNT(const void *op);

/* Object header & type checks */
void *__cwp_Py_TYPE(const void *op);
void __cwp_Py_SET_TYPE(void *op, void *type);
long __cwp_Py_SIZE(const void *op);
void __cwp_Py_SET_SIZE(void *op, long size);
int __cwp_Py_IS_TYPE(const void *op, const void *type);
int __cwp_Py_Is(const void *x, const void *y);
int __cwp_Py_IsNone(const void *x);
int __cwp_Py_IsTrue(const void *x);
int __cwp_Py_IsFalse(const void *x);
int __cwp_PyObject_TypeCheck(const void *op, const void *type);
void *__cwp_Py_None(void);
void *__cwp_Py_True(void);
void *__cwp_Py_False(void);
void *__cwp_Py_NotImplemented(void);

/* Fast container macros */
void *__cwp_PyTuple_GET_ITEM(const void *op, long i);
long __cwp_PyTuple_GET_SIZE(const void *op);
void __cwp_PyTuple_SET_ITEM(void *op, long i, void *v);
void *__cwp_PyList_GET_ITEM(const void *op, long i);
long __cwp_PyList_GET_SIZE(const void *op);
void __cwp_PyList_SET_ITEM(void *op, long i, void *v);
long __cwp_PyUnicode_GET_LENGTH(const void *op);
char *__cwp_PyBytes_AS_STRING(const void *op);
long __cwp_PyBytes_GET_SIZE(const void *op);
char *__cwp_PyByteArray_AS_STRING(const void *op);
long __cwp_PyByteArray_GET_SIZE(const void *op);
long __cwp_PyDict_GET_SIZE(const void *op);
long __cwp_PySet_GET_SIZE(const void *op);

/* Utility / control macros */
void __cwp_assert(int cond);
void __cwp_Py_UNREACHABLE(void);
void __cwp_Py_BEGIN_ALLOW_THREADS(void);
void __cwp_Py_END_ALLOW_THREADS(void);
void __cwp_Py_BEGIN_CRITICAL_SECTION(const void *op);
void __cwp_Py_BEGIN_CRITICAL_SECTION2(const void *a, const void *b);
void __cwp_Py_END_CRITICAL_SECTION(void);
void __cwp_Py_END_CRITICAL_SECTION2(void);
long __cwp_Py_MIN(long a, long b);
long __cwp_Py_MAX(long a, long b);
long __cwp_Py_ABS(long a);

#ifdef Py_INCREF
#undef Py_INCREF
#define Py_INCREF(op) __cwp_Py_INCREF((op))
#endif
#ifdef Py_DECREF
#undef Py_DECREF
#define Py_DECREF(op) __cwp_Py_DECREF((op))
#endif
#ifdef Py_XINCREF
#undef Py_XINCREF
#define Py_XINCREF(op) __cwp_Py_XINCREF((op))
#endif
#ifdef Py_XDECREF
#undef Py_XDECREF
#define Py_XDECREF(op) __cwp_Py_XDECREF((op))
#endif
#ifdef Py_NewRef
#undef Py_NewRef
#define Py_NewRef(op) ((PyObject *)__cwp_Py_NewRef((op)))
#endif
#ifdef Py_XNewRef
#undef Py_XNewRef
#define Py_XNewRef(op) ((PyObject *)__cwp_Py_XNewRef((op)))
#endif
#ifdef Py_SETREF
#undef Py_SETREF
#define Py_SETREF(dst, op) __cwp_Py_SETREF(&(dst), (op))
#endif
#ifdef Py_XSETREF
#undef Py_XSETREF
#define Py_XSETREF(dst, op) __cwp_Py_XSETREF(&(dst), (op))
#endif
#ifdef Py_CLEAR
#undef Py_CLEAR
#define Py_CLEAR(op) __cwp_Py_CLEAR(&(op))
#endif
#ifdef Py_VISIT
#undef Py_VISIT
#define Py_VISIT(op) do { if (op) { int _vret = __cwp_Py_VISIT((op)); if (_vret) return _vret; } } while (0)
#endif
#ifdef Py_REFCNT
#undef Py_REFCNT
#define Py_REFCNT(op) ((Py_ssize_t)__cwp_Py_REFCNT((op)))
#endif
#ifdef Py_TYPE
#undef Py_TYPE
#define Py_TYPE(op) ((PyTypeObject *)__cwp_Py_TYPE((op)))
#endif
#ifdef Py_SET_TYPE
#undef Py_SET_TYPE
#define Py_SET_TYPE(op, type) __cwp_Py_SET_TYPE((op), (type))
#endif
#ifdef Py_SIZE
#undef Py_SIZE
#define Py_SIZE(op) ((Py_ssize_t)__cwp_Py_SIZE((op)))
#endif
#ifdef Py_SET_SIZE
#undef Py_SET_SIZE
#define Py_SET_SIZE(op, size) __cwp_Py_SET_SIZE((op), (long)(size))
#endif
#ifdef Py_IS_TYPE
#undef Py_IS_TYPE
#define Py_IS_TYPE(op, type) __cwp_Py_IS_TYPE((op), (type))
#endif
#ifdef Py_Is
#undef Py_Is
#define Py_Is(x, y) __cwp_Py_Is((x), (y))
#endif
#ifdef Py_IsNone
#undef Py_IsNone
#define Py_IsNone(x) __cwp_Py_IsNone((x))
#endif
#ifdef Py_IsTrue
#undef Py_IsTrue
#define Py_IsTrue(x) __cwp_Py_IsTrue((x))
#endif
#ifdef Py_IsFalse
#undef Py_IsFalse
#define Py_IsFalse(x) __cwp_Py_IsFalse((x))
#endif
#ifdef Py_RETURN_NONE
#undef Py_RETURN_NONE
#define Py_RETURN_NONE return (PyObject *)__cwp_Py_None()
#endif
#ifdef Py_RETURN_TRUE
#undef Py_RETURN_TRUE
#define Py_RETURN_TRUE return (PyObject *)__cwp_Py_True()
#endif
#ifdef Py_RETURN_FALSE
#undef Py_RETURN_FALSE
#define Py_RETURN_FALSE return (PyObject *)__cwp_Py_False()
#endif
#ifdef Py_RETURN_NOTIMPLEMENTED
#undef Py_RETURN_NOTIMPLEMENTED
#define Py_RETURN_NOTIMPLEMENTED return (PyObject *)__cwp_Py_NotImplemented()
#endif
#ifdef PyObject_TypeCheck
#undef PyObject_TypeCheck
#define PyObject_TypeCheck(op, type) __cwp_PyObject_TypeCheck((op), (type))
#endif
#ifdef PyTuple_GET_ITEM
#undef PyTuple_GET_ITEM
#define PyTuple_GET_ITEM(op, i) ((PyObject *)__cwp_PyTuple_GET_ITEM((op), (long)(i)))
#endif
#ifdef PyTuple_GET_SIZE
#undef PyTuple_GET_SIZE
#define PyTuple_GET_SIZE(op) ((Py_ssize_t)__cwp_PyTuple_GET_SIZE((op)))
#endif
#ifdef PyTuple_SET_ITEM
#undef PyTuple_SET_ITEM
#define PyTuple_SET_ITEM(op, i, v) __cwp_PyTuple_SET_ITEM((op), (long)(i), (v))
#endif
#ifdef PyList_GET_ITEM
#undef PyList_GET_ITEM
#define PyList_GET_ITEM(op, i) ((PyObject *)__cwp_PyList_GET_ITEM((op), (long)(i)))
#endif
#ifdef PyList_GET_SIZE
#undef PyList_GET_SIZE
#define PyList_GET_SIZE(op) ((Py_ssize_t)__cwp_PyList_GET_SIZE((op)))
#endif
#ifdef PyList_SET_ITEM
#undef PyList_SET_ITEM
#define PyList_SET_ITEM(op, i, v) __cwp_PyList_SET_ITEM((op), (long)(i), (v))
#endif
#ifdef PyUnicode_GET_LENGTH
#undef PyUnicode_GET_LENGTH
#define PyUnicode_GET_LENGTH(op) ((Py_ssize_t)__cwp_PyUnicode_GET_LENGTH((op)))
#endif
#ifdef PyBytes_AS_STRING
#undef PyBytes_AS_STRING
#define PyBytes_AS_STRING(op) __cwp_PyBytes_AS_STRING((op))
#endif
#ifdef PyBytes_GET_SIZE
#undef PyBytes_GET_SIZE
#define PyBytes_GET_SIZE(op) ((Py_ssize_t)__cwp_PyBytes_GET_SIZE((op)))
#endif
#ifdef PyByteArray_AS_STRING
#undef PyByteArray_AS_STRING
#define PyByteArray_AS_STRING(op) __cwp_PyByteArray_AS_STRING((op))
#endif
#ifdef PyByteArray_GET_SIZE
#undef PyByteArray_GET_SIZE
#define PyByteArray_GET_SIZE(op) ((Py_ssize_t)__cwp_PyByteArray_GET_SIZE((op)))
#endif
#ifdef PyDict_GET_SIZE
#undef PyDict_GET_SIZE
#define PyDict_GET_SIZE(op) ((Py_ssize_t)__cwp_PyDict_GET_SIZE((op)))
#endif
#ifdef PySet_GET_SIZE
#undef PySet_GET_SIZE
#define PySet_GET_SIZE(op) ((Py_ssize_t)__cwp_PySet_GET_SIZE((op)))
#endif
#ifdef assert
#undef assert
#define assert(cond) __cwp_assert((int)(cond))
#endif
#ifdef Py_UNREACHABLE
#undef Py_UNREACHABLE
#define Py_UNREACHABLE() __cwp_Py_UNREACHABLE()
#endif
#ifdef Py_BEGIN_ALLOW_THREADS
#undef Py_BEGIN_ALLOW_THREADS
#define Py_BEGIN_ALLOW_THREADS __cwp_Py_BEGIN_ALLOW_THREADS()
#endif
#ifdef Py_END_ALLOW_THREADS
#undef Py_END_ALLOW_THREADS
#define Py_END_ALLOW_THREADS __cwp_Py_END_ALLOW_THREADS()
#endif
#ifdef Py_BEGIN_CRITICAL_SECTION
#undef Py_BEGIN_CRITICAL_SECTION
#define Py_BEGIN_CRITICAL_SECTION(op) __cwp_Py_BEGIN_CRITICAL_SECTION((op))
#endif
#ifdef Py_BEGIN_CRITICAL_SECTION2
#undef Py_BEGIN_CRITICAL_SECTION2
#define Py_BEGIN_CRITICAL_SECTION2(a, b) __cwp_Py_BEGIN_CRITICAL_SECTION2((a), (b))
#endif
#ifdef Py_END_CRITICAL_SECTION
#undef Py_END_CRITICAL_SECTION
#define Py_END_CRITICAL_SECTION() __cwp_Py_END_CRITICAL_SECTION()
#endif
#ifdef Py_END_CRITICAL_SECTION2
#undef Py_END_CRITICAL_SECTION2
#define Py_END_CRITICAL_SECTION2() __cwp_Py_END_CRITICAL_SECTION2()
#endif
#ifdef Py_MIN
#undef Py_MIN
#define Py_MIN(a, b) __cwp_Py_MIN((long)(a), (long)(b))
#endif
#ifdef Py_MAX
#undef Py_MAX
#define Py_MAX(a, b) __cwp_Py_MAX((long)(a), (long)(b))
#endif
#ifdef Py_ABS
#undef Py_ABS
#define Py_ABS(a) __cwp_Py_ABS((long)(a))
#endif

#endif /* C_WP_MACRO_STUBS_H */
