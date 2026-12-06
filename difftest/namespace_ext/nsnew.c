/* Test-only extension: exposes _PyNamespace_New (Objects/namespaceobject.c:322-336), which Python
 * code cannot reach. nsnew.new(kwds) calls it with a dict, or with NULL for None.
 *
 *   gcc -shared -fPIC -I<prefix>/include/python3.15 difftest/namespace_ext/nsnew.c \
 *       -o <dir>/nsnew$(python3.15 -c 'import sysconfig;print(sysconfig.get_config_var("EXT_SUFFIX"))')
 */
#define PY_SSIZE_T_CLEAN
#include <Python.h>

extern PyObject *_PyNamespace_New(PyObject *kwds);

static PyObject *
nsnew_new(PyObject *self, PyObject *arg)
{
    if (arg == Py_None) {
        return _PyNamespace_New(NULL);
    }
    if (!PyDict_Check(arg)) {
        PyErr_SetString(PyExc_TypeError, "dict or None expected");
        return NULL;
    }
    return _PyNamespace_New(arg);
}

static PyMethodDef methods[] = {
    {"new", nsnew_new, METH_O, "call _PyNamespace_New"},
    {NULL, NULL, 0, NULL}
};

static struct PyModuleDef mod = {PyModuleDef_HEAD_INIT, "nsnew", NULL, -1, methods};

PyMODINIT_FUNC
PyInit_nsnew(void)
{
    return PyModule_Create(&mod);
}
