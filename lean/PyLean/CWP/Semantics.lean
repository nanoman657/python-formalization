import PyLean.CWP.Syntax

/-!
PyLean.CWP.Semantics — Total evaluators and CPython C-API / macro contracts
over separated `CHeap` (callees cannot modify `locals` or `ret` by construction).
-/

namespace PyLean.CWP

def CVal.truthy : CVal → Bool
  | .null => false
  | .void => false
  | .bool b => b
  | .int n => n != 0
  | .ptr _ => true
  | .str s => !s.isEmpty
  | .err _ => false
  | .opaque "Py_None" _ => false
  | .opaque "Py_False" _ => false
  | .opaque _ _ => true

def CVal.asInt? : CVal → Option Int
  | .int n => some n
  | .bool b => some (if b then 1 else 0)
  | _ => none

def CVal.asPtr? : CVal → Option Nat
  | .ptr o => some o
  | _ => none

def CVal.isNull : CVal → Bool
  | .null => true
  | _ => false

def evalUnOp (op : CUnOp) (v : CVal) : CVal :=
  match op, v with
  | .neg, .int n => .int (-n)
  | .pos, .int n => .int n
  | .not, x => .bool (!x.truthy)
  | .bnot, .int n => .int (-(n + 1))
  | .deref, x => .opaque "deref" [x]
  | .addr, x => .opaque "addr" [x]
  | _, x => .opaque (reprStr op) [x]

def evalBinOp (op : CBinOp) (l r : CVal) : CVal :=
  match op, l, r with
  | .add, .int a, .int b => .int (a + b)
  | .sub, .int a, .int b => .int (a - b)
  | .mul, .int a, .int b => .int (a * b)
  | .div, .int a, .int b => if b == 0 then .opaque "div0" [.int a, .int b] else .int (a / b)
  | .mod, .int a, .int b => if b == 0 then .opaque "mod0" [.int a, .int b] else .int (a % b)
  | .eq, a, b => .bool (a == b)
  | .ne, a, b => .bool (a != b)
  | .lt, .int a, .int b => .bool (a < b)
  | .le, .int a, .int b => .bool (a ≤ b)
  | .gt, .int a, .int b => .bool (a > b)
  | .ge, .int a, .int b => .bool (a ≥ b)
  | .lt, .ptr a, .ptr b => .bool (a < b)
  | .le, .ptr a, .ptr b => .bool (a ≤ b)
  | .gt, .ptr a, .ptr b => .bool (a > b)
  | .ge, .ptr a, .ptr b => .bool (a ≥ b)
  | .and, a, b => .bool (a.truthy && b.truthy)
  | .or, a, b => .bool (a.truthy || b.truthy)
  | .band, .int a, .int b =>
      if a ≥ 0 ∧ b ≥ 0 then .int (Int.ofNat (a.toNat &&& b.toNat)) else .opaque "band" [l, r]
  | .bor, .int a, .int b =>
      if a ≥ 0 ∧ b ≥ 0 then .int (Int.ofNat (a.toNat ||| b.toNat)) else .opaque "bor" [l, r]
  | .bxor, .int a, .int b =>
      if a ≥ 0 ∧ b ≥ 0 then .int (Int.ofNat (a.toNat ^^^ b.toNat)) else .opaque "bxor" [l, r]
  | .shl, .int a, .int b =>
      if a ≥ 0 ∧ b ≥ 0 then .int (Int.ofNat (a.toNat <<< b.toNat)) else .opaque "shl" [l, r]
  | .shr, .int a, .int b =>
      if a ≥ 0 ∧ b ≥ 0 then .int (Int.ofNat (a.toNat >>> b.toNat)) else .opaque "shr" [l, r]
  | _, a, b => .opaque (reprStr op) [a, b]

abbrev CCallEnv := String → List CVal → CHeap → CVal × CHeap

def cenvRefcount (fn : String) (args : List CVal) (h : CHeap) : Option (CVal × CHeap) :=
  match fn, args with
  | "__cwp_Py_INCREF", [.ptr o] => some (.void, h.incRef o)
  | "__cwp_Py_INCREF", _ => some (.void, h)
  | "__cwp_Py_DECREF", [.ptr o] => some (.void, h.decRef o)
  | "__cwp_Py_DECREF", _ => some (.void, h)
  | "__cwp_Py_XINCREF", [.ptr o] => some (.void, h.incRef o)
  | "__cwp_Py_XINCREF", _ => some (.void, h)
  | "__cwp_Py_XDECREF", [.ptr o] => some (.void, h.decRef o)
  | "__cwp_Py_XDECREF", _ => some (.void, h)
  | "__cwp_Py_NewRef", [.ptr o] => some (.ptr o, h.incRef o)
  | "__cwp_Py_NewRef", [v] => some (v, h)
  | "__cwp_Py_XNewRef", [.ptr o] => some (.ptr o, h.incRef o)
  | "__cwp_Py_XNewRef", [.null] => some (.null, h)
  | "__cwp_Py_XNewRef", [v] => some (v, h)
  | "__cwp_Py_REFCNT", [.ptr o] => some (.int (h.refcnt o), h)
  | "__cwp_Py_CLEAR", _ => some (.void, h)
  | "__cwp_Py_VISIT", _ => some (.int 0, h)
  | "__cwp_Py_SETREF", _ => some (.void, h)
  | "__cwp_Py_XSETREF", _ => some (.void, h)
  | "Py_INCREF", [.ptr o] => some (.void, h.incRef o)
  | "Py_DECREF", [.ptr o] => some (.void, h.decRef o)
  | "Py_XINCREF", [.ptr o] => some (.void, h.incRef o)
  | "Py_XDECREF", [.ptr o] => some (.void, h.decRef o)
  | "Py_NewRef", [.ptr o] => some (.ptr o, h.incRef o)
  | "Py_XNewRef", [.ptr o] => some (.ptr o, h.incRef o)
  | _, _ => none

def cenvHeader (fn : String) (args : List CVal) (h : CHeap) : Option (CVal × CHeap) :=
  match fn, args with
  | "__cwp_Py_TYPE", [.ptr o] => some (h.fields o "__type__", h)
  | "__cwp_Py_SET_TYPE", [.ptr o, t] => some (.void, h.setField o "__type__" t)
  | "__cwp_Py_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_Py_SET_SIZE", [.ptr o, s] => some (.void, h.setField o "__size__" s)
  | "__cwp_Py_IS_TYPE", [.ptr o, t] => some (.bool (h.fields o "__type__" == t), h)
  | "__cwp_Py_Is", [x, y] => some (.bool (x == y), h)
  | "__cwp_Py_IsNone", [x] => some (.bool (x == .opaque "Py_None" []), h)
  | "__cwp_Py_IsTrue", [x] => some (.bool (x == .bool true || x == .opaque "Py_True" []), h)
  | "__cwp_Py_IsFalse", [x] => some (.bool (x == .bool false || x == .opaque "Py_False" []), h)
  | "__cwp_Py_None", [] => some (.opaque "Py_None" [], h)
  | "__cwp_Py_True", [] => some (.bool true, h)
  | "__cwp_Py_False", [] => some (.bool false, h)
  | "__cwp_Py_NotImplemented", [] => some (.opaque "Py_NotImplemented" [], h)
  | "__cwp_PyObject_TypeCheck", [.ptr o, t] => some (.bool (h.fields o "__type__" == t), h)
  | "Py_TYPE", [.ptr o] => some (h.fields o "__type__", h)
  | "Py_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "Py_IsNone", [x] => some (.bool (x == .opaque "Py_None" []), h)
  | "Py_IsTrue", [x] => some (.bool (x == .bool true || x == .opaque "Py_True" []), h)
  | "Py_IsFalse", [x] => some (.bool (x == .bool false || x == .opaque "Py_False" []), h)
  | _, _ => none

def cenvContainer (fn : String) (args : List CVal) (h : CHeap) : Option (CVal × CHeap) :=
  match fn, args with
  | "__cwp_PyTuple_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_PyTuple_GET_ITEM", [.ptr o, .int i] => some (h.arr o i, h)
  | "__cwp_PyTuple_SET_ITEM", [.ptr o, .int i, v] => some (.void, h.setArr o i v)
  | "__cwp_PyList_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_PyList_GET_ITEM", [.ptr o, .int i] => some (h.arr o i, h)
  | "__cwp_PyList_SET_ITEM", [.ptr o, .int i, v] => some (.void, h.setArr o i v)
  | "__cwp_PyUnicode_GET_LENGTH", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_PyBytes_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_PyByteArray_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_PyDict_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "__cwp_PySet_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "PyTuple_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "PyTuple_GET_ITEM", [.ptr o, .int i] => some (h.arr o i, h)
  | "PyTuple_Size", [.ptr o] => some (h.fields o "__size__", h)
  | "PyList_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "PyList_GET_ITEM", [.ptr o, .int i] => some (h.arr o i, h)
  | "PyList_Size", [.ptr o] => some (h.fields o "__size__", h)
  | "PyDict_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "PyDict_Size", [.ptr o] => some (h.fields o "__size__", h)
  | "PySet_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "PySet_Size", [.ptr o] => some (h.fields o "__size__", h)
  | "PyUnicode_GET_LENGTH", [.ptr o] => some (h.fields o "__size__", h)
  | "PyUnicode_GetLength", [.ptr o] => some (h.fields o "__size__", h)
  | "PyBytes_GET_SIZE", [.ptr o] => some (h.fields o "__size__", h)
  | "PyBytes_Size", [.ptr o] => some (h.fields o "__size__", h)
  | _, _ => none

def cenvMisc (fn : String) (args : List CVal) (h : CHeap) : Option (CVal × CHeap) :=
  match fn, args with
  | "__cwp_assert", _ => some (.void, h)
  | "__cwp_Py_UNREACHABLE", _ => some (.void, h)
  | "__cwp_Py_BEGIN_ALLOW_THREADS", _ => some (.void, h)
  | "__cwp_Py_END_ALLOW_THREADS", _ => some (.void, h)
  | "__cwp_Py_BEGIN_CRITICAL_SECTION", _ => some (.void, h)
  | "__cwp_Py_BEGIN_CRITICAL_SECTION2", _ => some (.void, h)
  | "__cwp_Py_END_CRITICAL_SECTION", _ => some (.void, h)
  | "__cwp_Py_END_CRITICAL_SECTION2", _ => some (.void, h)
  | "__cwp_Py_MIN", [.int a, .int b] => some (.int (min a b), h)
  | "__cwp_Py_MAX", [.int a, .int b] => some (.int (max a b), h)
  | "__cwp_Py_ABS", [.int a] => some (.int (if a < 0 then -a else a), h)
  | "Py_MIN", [.int a, .int b] => some (.int (min a b), h)
  | "Py_MAX", [.int a, .int b] => some (.int (max a b), h)
  | "Py_ABS", [.int a] => some (.int (if a < 0 then -a else a), h)
  | "PyLong_FromLong", [.int n] => some (.int n, h)
  | "PyLong_FromSsize_t", [.int n] => some (.int n, h)
  | "PyLong_FromSize_t", [.int n] => some (.int n, h)
  | "PyLong_FromUnsignedLong", [.int n] => some (.int n, h)
  | "PyLong_FromLongLong", [.int n] => some (.int n, h)
  | "PyLong_AsLong", [.int n] => some (.int n, h)
  | "PyLong_AsSsize_t", [.int n] => some (.int n, h)
  | "PyLong_AsSize_t", [.int n] => some (.int n, h)
  | "PyLong_AsLongLong", [.int n] => some (.int n, h)
  | "PyLong_Check", [.int _] => some (.bool true, h)
  | "PyLong_CheckExact", [.int _] => some (.bool true, h)
  | "PyBool_FromLong", [v] => some (.bool v.truthy, h)
  | "PyObject_IsTrue", [v] => some (.int (if v.truthy then 1 else 0), h)
  | "PyObject_Not", [v] => some (.int (if v.truthy then 0 else 1), h)
  | _, _ => none

def cenvErr (fn : String) (args : List CVal) (h : CHeap) : Option (CVal × CHeap) :=
  match fn, args with
  | "PyErr_SetString", [_, .str msg] => some (.void, h.setExc (some msg))
  | "PyErr_SetString", [_, _] => some (.void, h.setExc (some "error"))
  | "PyErr_Format", _ => some (.null, h.setExc (some "error"))
  | "PyErr_NoMemory", [] => some (.null, h.setExc (some "MemoryError"))
  | "PyErr_BadArgument", [] => some (.int 0, h.setExc (some "TypeError"))
  | "PyErr_BadInternalCall", [] => some (.void, h.setExc (some "SystemError"))
  | "PyErr_Occurred", [] => some (match h.exc with | some e => .err e | none => .null, h)
  | "PyErr_Clear", [] => some (.void, h.setExc none)
  | "PyErr_SetObject", _ => some (.void, h.setExc (some "error"))
  | "PyErr_SetNone", _ => some (.void, h.setExc (some "error"))
  | "PyErr_ExceptionMatches", _ => some (.bool h.exc.isSome, h)
  | _, _ => none

def cenvAlloc (fn : String) (args : List CVal) (h : CHeap) : Option (CVal × CHeap) :=
  match fn, args with
  | "_PyArena_Malloc", _ => let (o, h') := h.alloc; some (.ptr o, h')
  | "PyArena_Malloc", _ => let (o, h') := h.alloc; some (.ptr o, h')
  | "PyMem_Malloc", _ => let (o, h') := h.alloc; some (.ptr o, h')
  | "PyMem_RawMalloc", _ => let (o, h') := h.alloc; some (.ptr o, h')
  | "PyObject_Malloc", _ => let (o, h') := h.alloc; some (.ptr o, h')
  | "PyMem_Calloc", _ => let (o, h') := h.alloc; some (.ptr o, h')
  | "PyMem_Free", _ => some (.void, h)
  | "PyMem_RawFree", _ => some (.void, h)
  | "PyObject_Free", _ => some (.void, h)
  | "PyObject_Del", _ => some (.void, h)
  | "PyList_New", [.int n] =>
      let (o, h') := h.alloc
      some (.ptr o, (h'.setField o "__type__" (.opaque "PyList_Type" [])).setField o "__size__" (.int n))
  | "PyTuple_New", [.int n] =>
      let (o, h') := h.alloc
      some (.ptr o, (h'.setField o "__type__" (.opaque "PyTuple_Type" [])).setField o "__size__" (.int n))
  | "PyDict_New", [] =>
      let (o, h') := h.alloc
      some (.ptr o, (h'.setField o "__type__" (.opaque "PyDict_Type" [])).setField o "__size__" (.int 0))
  | "PySet_New", _ =>
      let (o, h') := h.alloc
      some (.ptr o, (h'.setField o "__type__" (.opaque "PySet_Type" [])).setField o "__size__" (.int 0))
  | "PyUnicode_FromString", [.str s] => some (.str s, h)
  | "PyBytes_FromString", [.str s] => some (.str s, h)
  | "PyDict_GetItem", [.ptr o, .str k] => some (h.fields o s!"item:{k}", h)
  | "PyDict_GetItemString", [.ptr o, .str k] => some (h.fields o s!"item:{k}", h)
  | "PyDict_SetItem", [.ptr o, .str k, v] => some (.int 0, h.setField o s!"item:{k}" v)
  | "PyDict_SetItemString", [.ptr o, .str k, v] => some (.int 0, h.setField o s!"item:{k}" v)
  | "PyDict_DelItem", [.ptr o, .str k] => some (.int 0, h.setField o s!"item:{k}" .null)
  | "PyList_Append", [.ptr o, v] =>
      let n := match h.fields o "__size__" with | .int k => k | _ => 0
      some (.int 0, (h.setArr o n v).setField o "__size__" (.int (n + 1)))
  | "strlen", [.str s] => some (.int s.length, h)
  | "strcmp", [.str a, .str b] =>
      some (.int (if a == b then 0 else if a < b then -1 else 1), h)
  | "strncmp", [.str a, .str b, .int n] =>
      let k := n.toNat
      some (.int (if a.take k == b.take k then 0 else if a.take k < b.take k then -1 else 1), h)
  | "memcpy", [dst, _, _] => some (dst, h)
  | "memmove", [dst, _, _] => some (dst, h)
  | "memset", [dst, _, _] => some (dst, h)
  | "free", _ => some (.void, h)
  | "abs", [.int a] => some (.int (if a < 0 then -a else a), h)
  | _, _ => none

/-- Default pure/total CPython C-API & macro-stub environment over `CHeap`. -/
def defaultCEnv (fn : String) (args : List CVal) (h : CHeap) : CVal × CHeap :=
  match cenvRefcount fn args h with
  | some r => r
  | none => match cenvHeader fn args h with
  | some r => r
  | none => match cenvContainer fn args h with
  | some r => r
  | none => match cenvMisc fn args h with
  | some r => r
  | none => match cenvErr fn args h with
  | some r => r
  | none => match cenvAlloc fn args h with
  | some r => r
  | none => (.opaque fn args, h)

mutual
/-- Total expression evaluator: `loc` is read-only, only `CHeap` can change via calls. -/
def evalExpr (env : CCallEnv) (loc : String → CVal) (h : CHeap) : CExpr → CVal × CHeap
  | .int n => (.int n, h)
  | .bool b => (.bool b, h)
  | .null => (.null, h)
  | .void => (.void, h)
  | .str s => (.str s, h)
  | .var x => (loc x, h)
  | .field base f =>
      let (bv, h1) := evalExpr env loc h base
      match bv with
      | .ptr o => (h1.fields o f, h1)
      | _ => (.opaque s!"field:{f}" [bv], h1)
  | .index base idx =>
      let (bv, h1) := evalExpr env loc h base
      let (iv, h2) := evalExpr env loc h1 idx
      match bv, iv with
      | .ptr o, .int i => (h2.arr o i, h2)
      | _, _ => (.opaque "index" [bv, iv], h2)
  | .unop op e =>
      let (v, h1) := evalExpr env loc h e
      (evalUnOp op v, h1)
  | .binop op l r =>
      let (lv, h1) := evalExpr env loc h l
      let (rv, h2) := evalExpr env loc h1 r
      (evalBinOp op lv rv, h2)
  | .ite c t e =>
      let (cv, h1) := evalExpr env loc h c
      if cv.truthy then evalExpr env loc h1 t else evalExpr env loc h1 e
  | .call fn args =>
      let (vs, h1) := evalExprList env loc h args
      env fn vs h1
  | .opaque name args =>
      let (vs, h1) := evalExprList env loc h args
      (.opaque name vs, h1)

def evalExprList (env : CCallEnv) (loc : String → CVal) (h : CHeap) : List CExpr → List CVal × CHeap
  | [] => ([], h)
  | a :: as =>
      let (v, h1) := evalExpr env loc h a
      let (vs, h2) := evalExprList env loc h1 as
      (v :: vs, h2)
end

def findSwitchCase (v : Int) : List (Int × CStmt) → CStmt → CStmt
  | [], dflt => dflt
  | (k, b) :: rest, dflt => if v == k then b else findSwitchCase v rest dflt

mutual
/-- Termination measure for `execStmt`. -/
def CStmt.cost : CStmt → Nat
  | .nop => 1
  | .seq a b => 1 + a.cost + b.cost
  | .assignLocal _ _ => 1
  | .assignField _ _ _ => 1
  | .assignIndex _ _ _ => 1
  | .ifElse _ t e => 1 + t.cost + e.cost
  | .whileLoop n _ body => 1 + n * (2 + body.cost)
  | .switch _ cases dflt => 1 + casesCost cases + dflt.cost
  | .ret _ => 1
  | .callAssign _ _ _ => 1
  | .exprStmt _ => 1
  | .guardNull _ _ => 1

def casesCost : List (Int × CStmt) → Nat
  | [] => 0
  | (_, b) :: rest => 1 + b.cost + casesCost rest
end

theorem cost_findSwitchCase_le (v : Int) (cases : List (Int × CStmt)) (dflt : CStmt) :
    (findSwitchCase v cases dflt).cost ≤ casesCost cases + dflt.cost := by
  induction cases with
  | nil => simp [findSwitchCase, casesCost]
  | cons hd tl ih =>
      simp only [findSwitchCase, casesCost]
      split <;> omega

/-- Total statement executor with early-return propagation via `st.ret`. -/
def execStmt (env : CCallEnv) (st : CState) (s : CStmt) : CState :=
  match s with
  | .nop => st
  | .seq a b =>
      if st.ret.isSome then st
      else
        let st1 := execStmt env st a
        if st1.ret.isSome then st1 else execStmt env st1 b
  | .assignLocal x e =>
      if st.ret.isSome then st
      else
        let (v, h1) := evalExpr env st.locals st.heap e
        { st with locals := fun y => if y = x then v else st.locals y, heap := h1 }
  | .assignField base f e =>
      if st.ret.isSome then st
      else
        let (bv, h1) := evalExpr env st.locals st.heap base
        let (v, h2) := evalExpr env st.locals h1 e
        match bv with
        | .ptr o => { st with heap := h2.setField o f v }
        | _ => { st with heap := h2 }
  | .assignIndex base idx e =>
      if st.ret.isSome then st
      else
        let (bv, h1) := evalExpr env st.locals st.heap base
        let (iv, h2) := evalExpr env st.locals h1 idx
        let (v, h3) := evalExpr env st.locals h2 e
        match bv, iv with
        | .ptr o, .int i => { st with heap := h3.setArr o i v }
        | _, _ => { st with heap := h3 }
  | .ifElse c t e =>
      if st.ret.isSome then st
      else
        let (cv, h1) := evalExpr env st.locals st.heap c
        if cv.truthy then execStmt env { st with heap := h1 } t else execStmt env { st with heap := h1 } e
  | .whileLoop 0 _ _ => st
  | .whileLoop (n + 1) c body =>
      if st.ret.isSome then st
      else
        let (cv, h1) := evalExpr env st.locals st.heap c
        if cv.truthy then
          let st2 := execStmt env { st with heap := h1 } body
          if st2.ret.isSome then st2 else execStmt env st2 (.whileLoop n c body)
        else { st with heap := h1 }
  | .switch c cases dflt =>
      if st.ret.isSome then st
      else
        let (cv, h1) := evalExpr env st.locals st.heap c
        match cv with
        | .int k => execStmt env { st with heap := h1 } (findSwitchCase k cases dflt)
        | _ => execStmt env { st with heap := h1 } dflt
  | .ret e =>
      if st.ret.isSome then st
      else
        let (v, h1) := evalExpr env st.locals st.heap e
        { st with heap := h1, ret := some v }
  | .callAssign lhs fn args =>
      if st.ret.isSome then st
      else
        let (v, h1) := evalExpr env st.locals st.heap (.call fn args)
        { st with locals := fun y => if y = lhs then v else st.locals y, heap := h1 }
  | .exprStmt e =>
      if st.ret.isSome then st
      else { st with heap := (evalExpr env st.locals st.heap e).2 }
  | .guardNull e retExpr =>
      if st.ret.isSome then st
      else
        let (v, h1) := evalExpr env st.locals st.heap e
        if v.isNull then
          let (rv, h2) := evalExpr env st.locals h1 retExpr
          { st with heap := h2, ret := some rv }
        else { st with heap := h1 }
termination_by s.cost
decreasing_by
  · simp [CStmt.cost]; omega
  · simp [CStmt.cost]; omega
  · simp [CStmt.cost]; omega
  · simp [CStmt.cost]; omega
  · simp only [CStmt.cost, Nat.succ_mul]; omega
  · simp only [CStmt.cost, Nat.succ_mul]; omega
  · simp only [CStmt.cost]; have h := cost_findSwitchCase_le k cases dflt; omega
  · simp only [CStmt.cost]; omega

/-- Run a `CFunc` starting from heap `h` and `args` bound to `fn.params`. -/
def runCFunc (fn : CFunc) (args : List CVal) (h : CHeap := CHeap.empty)
    (env : CCallEnv := defaultCEnv) : CState :=
  execStmt env (CState.init fn.params args h) fn.body

/-- Return value of a `CFunc` (defaulting to `.void` if falling off end). -/
def callCFuncRet (fn : CFunc) (args : List CVal) (h : CHeap := CHeap.empty)
    (env : CCallEnv := defaultCEnv) : CVal :=
  (runCFunc fn args h env).ret.getD .void

/-- Final heap of a `CFunc`. -/
def callCFuncHeap (fn : CFunc) (args : List CVal) (h : CHeap := CHeap.empty)
    (env : CCallEnv := defaultCEnv) : CHeap :=
  (runCFunc fn args h env).heap

end PyLean.CWP
