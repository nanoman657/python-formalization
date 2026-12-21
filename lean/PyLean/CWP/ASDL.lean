import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.ASDL

open PyLean.Registry PyLean.CWP

/-- ASDL constructor mirror of `Python/Python-ast.c:6996-7007` (`_PyAST_Module`). -/
def asdl__PyAST_Module_L6996_fn : CFunc :=
  { name := "_PyAST_Module", pyFile := "Python/Python-ast.c", lineStart := 6996, lineEnd := 7007,
    params := ["body", "type_ignores", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Module")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "type_ignores" (.var "type_ignores")) (.ret (.var "_p")))))) }

def asdl__PyAST_Module_L6996_spec : Prop :=
  ∀ (h : CHeap) (a_body : CVal) (a_type_ignores : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Module_L6996_fn [a_body, a_type_ignores, a_arena] h).fields h.nextObj "__kind__" = .str "Module" ∧
    (callCFuncHeap asdl__PyAST_Module_L6996_fn [a_body, a_type_ignores, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_Module_L6996_fn [a_body, a_type_ignores, a_arena] h).fields h.nextObj "type_ignores" = a_type_ignores ∧
    callCFuncRet asdl__PyAST_Module_L6996_fn [a_body, a_type_ignores, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Module_L6996_thm : asdl__PyAST_Module_L6996_spec := by
  unfold asdl__PyAST_Module_L6996_spec asdl__PyAST_Module_L6996_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7010-7019` (`_PyAST_Interactive`). -/
def asdl__PyAST_Interactive_L7010_fn : CFunc :=
  { name := "_PyAST_Interactive", pyFile := "Python/Python-ast.c", lineStart := 7010, lineEnd := 7019,
    params := ["body", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Interactive")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.ret (.var "_p"))))) }

def asdl__PyAST_Interactive_L7010_spec : Prop :=
  ∀ (h : CHeap) (a_body : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Interactive_L7010_fn [a_body, a_arena] h).fields h.nextObj "__kind__" = .str "Interactive" ∧
    (callCFuncHeap asdl__PyAST_Interactive_L7010_fn [a_body, a_arena] h).fields h.nextObj "body" = a_body ∧
    callCFuncRet asdl__PyAST_Interactive_L7010_fn [a_body, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Interactive_L7010_thm : asdl__PyAST_Interactive_L7010_spec := by
  unfold asdl__PyAST_Interactive_L7010_spec asdl__PyAST_Interactive_L7010_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7022-7036` (`_PyAST_Expression`). -/
def asdl__PyAST_Expression_L7022_fn : CFunc :=
  { name := "_PyAST_Expression", pyFile := "Python/Python-ast.c", lineStart := 7022, lineEnd := 7036,
    params := ["body", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Expression")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.ret (.var "_p"))))) }

def asdl__PyAST_Expression_L7022_spec : Prop :=
  ∀ (h : CHeap) (a_body : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Expression_L7022_fn [a_body, a_arena] h).fields h.nextObj "__kind__" = .str "Expression" ∧
    (callCFuncHeap asdl__PyAST_Expression_L7022_fn [a_body, a_arena] h).fields h.nextObj "body" = a_body ∧
    callCFuncRet asdl__PyAST_Expression_L7022_fn [a_body, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Expression_L7022_thm : asdl__PyAST_Expression_L7022_spec := by
  unfold asdl__PyAST_Expression_L7022_spec asdl__PyAST_Expression_L7022_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7039-7054` (`_PyAST_FunctionType`). -/
def asdl__PyAST_FunctionType_L7039_fn : CFunc :=
  { name := "_PyAST_FunctionType", pyFile := "Python/Python-ast.c", lineStart := 7039, lineEnd := 7054,
    params := ["argtypes", "returns", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "FunctionType")) (.seq (.assignField (.var "_p") "argtypes" (.var "argtypes")) (.seq (.assignField (.var "_p") "returns" (.var "returns")) (.ret (.var "_p")))))) }

def asdl__PyAST_FunctionType_L7039_spec : Prop :=
  ∀ (h : CHeap) (a_argtypes : CVal) (a_returns : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_FunctionType_L7039_fn [a_argtypes, a_returns, a_arena] h).fields h.nextObj "__kind__" = .str "FunctionType" ∧
    (callCFuncHeap asdl__PyAST_FunctionType_L7039_fn [a_argtypes, a_returns, a_arena] h).fields h.nextObj "argtypes" = a_argtypes ∧
    (callCFuncHeap asdl__PyAST_FunctionType_L7039_fn [a_argtypes, a_returns, a_arena] h).fields h.nextObj "returns" = a_returns ∧
    callCFuncRet asdl__PyAST_FunctionType_L7039_fn [a_argtypes, a_returns, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_FunctionType_L7039_thm : asdl__PyAST_FunctionType_L7039_spec := by
  unfold asdl__PyAST_FunctionType_L7039_spec asdl__PyAST_FunctionType_L7039_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7057-7090` (`_PyAST_FunctionDef`). -/
def asdl__PyAST_FunctionDef_L7057_fn : CFunc :=
  { name := "_PyAST_FunctionDef", pyFile := "Python/Python-ast.c", lineStart := 7057, lineEnd := 7090,
    params := ["name", "args", "body", "decorator_list", "returns", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "FunctionDef")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "args" (.var "args")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "decorator_list" (.var "decorator_list")) (.seq (.assignField (.var "_p") "returns" (.var "returns")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p")))))))))) }

def asdl__PyAST_FunctionDef_L7057_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_args : CVal) (a_body : CVal) (a_decorator_list : CVal) (a_returns : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "FunctionDef" ∧
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "args" = a_args ∧
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "decorator_list" = a_decorator_list ∧
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "returns" = a_returns ∧
    (callCFuncHeap asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_FunctionDef_L7057_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_FunctionDef_L7057_thm : asdl__PyAST_FunctionDef_L7057_spec := by
  unfold asdl__PyAST_FunctionDef_L7057_spec asdl__PyAST_FunctionDef_L7057_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7093-7126` (`_PyAST_AsyncFunctionDef`). -/
def asdl__PyAST_AsyncFunctionDef_L7093_fn : CFunc :=
  { name := "_PyAST_AsyncFunctionDef", pyFile := "Python/Python-ast.c", lineStart := 7093, lineEnd := 7126,
    params := ["name", "args", "body", "decorator_list", "returns", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "AsyncFunctionDef")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "args" (.var "args")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "decorator_list" (.var "decorator_list")) (.seq (.assignField (.var "_p") "returns" (.var "returns")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p")))))))))) }

def asdl__PyAST_AsyncFunctionDef_L7093_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_args : CVal) (a_body : CVal) (a_decorator_list : CVal) (a_returns : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "AsyncFunctionDef" ∧
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "args" = a_args ∧
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "decorator_list" = a_decorator_list ∧
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "returns" = a_returns ∧
    (callCFuncHeap asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_AsyncFunctionDef_L7093_fn [a_name, a_args, a_body, a_decorator_list, a_returns, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_AsyncFunctionDef_L7093_thm : asdl__PyAST_AsyncFunctionDef_L7093_spec := by
  unfold asdl__PyAST_AsyncFunctionDef_L7093_spec asdl__PyAST_AsyncFunctionDef_L7093_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7129-7155` (`_PyAST_ClassDef`). -/
def asdl__PyAST_ClassDef_L7129_fn : CFunc :=
  { name := "_PyAST_ClassDef", pyFile := "Python/Python-ast.c", lineStart := 7129, lineEnd := 7155,
    params := ["name", "bases", "keywords", "body", "decorator_list", "type_params", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "ClassDef")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "bases" (.var "bases")) (.seq (.assignField (.var "_p") "keywords" (.var "keywords")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "decorator_list" (.var "decorator_list")) (.seq (.assignField (.var "_p") "type_params" (.var "type_params")) (.ret (.var "_p")))))))))) }

def asdl__PyAST_ClassDef_L7129_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_bases : CVal) (a_keywords : CVal) (a_body : CVal) (a_decorator_list : CVal) (a_type_params : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "__kind__" = .str "ClassDef" ∧
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "bases" = a_bases ∧
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "keywords" = a_keywords ∧
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "decorator_list" = a_decorator_list ∧
    (callCFuncHeap asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h).fields h.nextObj "type_params" = a_type_params ∧
    callCFuncRet asdl__PyAST_ClassDef_L7129_fn [a_name, a_bases, a_keywords, a_body, a_decorator_list, a_type_params, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_ClassDef_L7129_thm : asdl__PyAST_ClassDef_L7129_spec := by
  unfold asdl__PyAST_ClassDef_L7129_spec asdl__PyAST_ClassDef_L7129_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7158-7172` (`_PyAST_Return`). -/
def asdl__PyAST_Return_L7158_fn : CFunc :=
  { name := "_PyAST_Return", pyFile := "Python/Python-ast.c", lineStart := 7158, lineEnd := 7172,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Return")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_Return_L7158_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Return_L7158_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "Return" ∧
    (callCFuncHeap asdl__PyAST_Return_L7158_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_Return_L7158_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Return_L7158_thm : asdl__PyAST_Return_L7158_spec := by
  unfold asdl__PyAST_Return_L7158_spec asdl__PyAST_Return_L7158_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7175-7189` (`_PyAST_Delete`). -/
def asdl__PyAST_Delete_L7175_fn : CFunc :=
  { name := "_PyAST_Delete", pyFile := "Python/Python-ast.c", lineStart := 7175, lineEnd := 7189,
    params := ["targets", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Delete")) (.seq (.assignField (.var "_p") "targets" (.var "targets")) (.ret (.var "_p"))))) }

def asdl__PyAST_Delete_L7175_spec : Prop :=
  ∀ (h : CHeap) (a_targets : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Delete_L7175_fn [a_targets, a_arena] h).fields h.nextObj "__kind__" = .str "Delete" ∧
    (callCFuncHeap asdl__PyAST_Delete_L7175_fn [a_targets, a_arena] h).fields h.nextObj "targets" = a_targets ∧
    callCFuncRet asdl__PyAST_Delete_L7175_fn [a_targets, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Delete_L7175_thm : asdl__PyAST_Delete_L7175_spec := by
  unfold asdl__PyAST_Delete_L7175_spec asdl__PyAST_Delete_L7175_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7192-7214` (`_PyAST_Assign`). -/
def asdl__PyAST_Assign_L7192_fn : CFunc :=
  { name := "_PyAST_Assign", pyFile := "Python/Python-ast.c", lineStart := 7192, lineEnd := 7214,
    params := ["targets", "value", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Assign")) (.seq (.assignField (.var "_p") "targets" (.var "targets")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p"))))))) }

def asdl__PyAST_Assign_L7192_spec : Prop :=
  ∀ (h : CHeap) (a_targets : CVal) (a_value : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Assign_L7192_fn [a_targets, a_value, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "Assign" ∧
    (callCFuncHeap asdl__PyAST_Assign_L7192_fn [a_targets, a_value, a_type_comment, a_arena] h).fields h.nextObj "targets" = a_targets ∧
    (callCFuncHeap asdl__PyAST_Assign_L7192_fn [a_targets, a_value, a_type_comment, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_Assign_L7192_fn [a_targets, a_value, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_Assign_L7192_fn [a_targets, a_value, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Assign_L7192_thm : asdl__PyAST_Assign_L7192_spec := by
  unfold asdl__PyAST_Assign_L7192_spec asdl__PyAST_Assign_L7192_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7217-7244` (`_PyAST_TypeAlias`). -/
def asdl__PyAST_TypeAlias_L7217_fn : CFunc :=
  { name := "_PyAST_TypeAlias", pyFile := "Python/Python-ast.c", lineStart := 7217, lineEnd := 7244,
    params := ["name", "type_params", "value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "TypeAlias")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "type_params" (.var "type_params")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))))) }

def asdl__PyAST_TypeAlias_L7217_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_type_params : CVal) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_TypeAlias_L7217_fn [a_name, a_type_params, a_value, a_arena] h).fields h.nextObj "__kind__" = .str "TypeAlias" ∧
    (callCFuncHeap asdl__PyAST_TypeAlias_L7217_fn [a_name, a_type_params, a_value, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_TypeAlias_L7217_fn [a_name, a_type_params, a_value, a_arena] h).fields h.nextObj "type_params" = a_type_params ∧
    (callCFuncHeap asdl__PyAST_TypeAlias_L7217_fn [a_name, a_type_params, a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_TypeAlias_L7217_fn [a_name, a_type_params, a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_TypeAlias_L7217_thm : asdl__PyAST_TypeAlias_L7217_spec := by
  unfold asdl__PyAST_TypeAlias_L7217_spec asdl__PyAST_TypeAlias_L7217_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7247-7278` (`_PyAST_AugAssign`). -/
def asdl__PyAST_AugAssign_L7247_fn : CFunc :=
  { name := "_PyAST_AugAssign", pyFile := "Python/Python-ast.c", lineStart := 7247, lineEnd := 7278,
    params := ["target", "op", "value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "AugAssign")) (.seq (.assignField (.var "_p") "target" (.var "target")) (.seq (.assignField (.var "_p") "op" (.var "op")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))))) }

def asdl__PyAST_AugAssign_L7247_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_op : CVal) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_AugAssign_L7247_fn [a_target, a_op, a_value, a_arena] h).fields h.nextObj "__kind__" = .str "AugAssign" ∧
    (callCFuncHeap asdl__PyAST_AugAssign_L7247_fn [a_target, a_op, a_value, a_arena] h).fields h.nextObj "target" = a_target ∧
    (callCFuncHeap asdl__PyAST_AugAssign_L7247_fn [a_target, a_op, a_value, a_arena] h).fields h.nextObj "op" = a_op ∧
    (callCFuncHeap asdl__PyAST_AugAssign_L7247_fn [a_target, a_op, a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_AugAssign_L7247_fn [a_target, a_op, a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_AugAssign_L7247_thm : asdl__PyAST_AugAssign_L7247_spec := by
  unfold asdl__PyAST_AugAssign_L7247_spec asdl__PyAST_AugAssign_L7247_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7281-7309` (`_PyAST_AnnAssign`). -/
def asdl__PyAST_AnnAssign_L7281_fn : CFunc :=
  { name := "_PyAST_AnnAssign", pyFile := "Python/Python-ast.c", lineStart := 7281, lineEnd := 7309,
    params := ["target", "annotation", "value", "simple", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "AnnAssign")) (.seq (.assignField (.var "_p") "target" (.var "target")) (.seq (.assignField (.var "_p") "annotation" (.var "annotation")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "simple" (.var "simple")) (.ret (.var "_p")))))))) }

def asdl__PyAST_AnnAssign_L7281_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_annotation : CVal) (a_value : CVal) (a_simple : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_AnnAssign_L7281_fn [a_target, a_annotation, a_value, a_simple, a_arena] h).fields h.nextObj "__kind__" = .str "AnnAssign" ∧
    (callCFuncHeap asdl__PyAST_AnnAssign_L7281_fn [a_target, a_annotation, a_value, a_simple, a_arena] h).fields h.nextObj "target" = a_target ∧
    (callCFuncHeap asdl__PyAST_AnnAssign_L7281_fn [a_target, a_annotation, a_value, a_simple, a_arena] h).fields h.nextObj "annotation" = a_annotation ∧
    (callCFuncHeap asdl__PyAST_AnnAssign_L7281_fn [a_target, a_annotation, a_value, a_simple, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_AnnAssign_L7281_fn [a_target, a_annotation, a_value, a_simple, a_arena] h).fields h.nextObj "simple" = a_simple ∧
    callCFuncRet asdl__PyAST_AnnAssign_L7281_fn [a_target, a_annotation, a_value, a_simple, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_AnnAssign_L7281_thm : asdl__PyAST_AnnAssign_L7281_spec := by
  unfold asdl__PyAST_AnnAssign_L7281_spec asdl__PyAST_AnnAssign_L7281_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7312-7341` (`_PyAST_For`). -/
def asdl__PyAST_For_L7312_fn : CFunc :=
  { name := "_PyAST_For", pyFile := "Python/Python-ast.c", lineStart := 7312, lineEnd := 7341,
    params := ["target", "iter", "body", "orelse", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "For")) (.seq (.assignField (.var "_p") "target" (.var "target")) (.seq (.assignField (.var "_p") "iter" (.var "iter")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p"))))))))) }

def asdl__PyAST_For_L7312_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_iter : CVal) (a_body : CVal) (a_orelse : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "For" ∧
    (callCFuncHeap asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "target" = a_target ∧
    (callCFuncHeap asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "iter" = a_iter ∧
    (callCFuncHeap asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    (callCFuncHeap asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_For_L7312_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_For_L7312_thm : asdl__PyAST_For_L7312_spec := by
  unfold asdl__PyAST_For_L7312_spec asdl__PyAST_For_L7312_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7344-7373` (`_PyAST_AsyncFor`). -/
def asdl__PyAST_AsyncFor_L7344_fn : CFunc :=
  { name := "_PyAST_AsyncFor", pyFile := "Python/Python-ast.c", lineStart := 7344, lineEnd := 7373,
    params := ["target", "iter", "body", "orelse", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "AsyncFor")) (.seq (.assignField (.var "_p") "target" (.var "target")) (.seq (.assignField (.var "_p") "iter" (.var "iter")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p"))))))))) }

def asdl__PyAST_AsyncFor_L7344_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_iter : CVal) (a_body : CVal) (a_orelse : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "AsyncFor" ∧
    (callCFuncHeap asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "target" = a_target ∧
    (callCFuncHeap asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "iter" = a_iter ∧
    (callCFuncHeap asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    (callCFuncHeap asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_AsyncFor_L7344_fn [a_target, a_iter, a_body, a_orelse, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_AsyncFor_L7344_thm : asdl__PyAST_AsyncFor_L7344_spec := by
  unfold asdl__PyAST_AsyncFor_L7344_spec asdl__PyAST_AsyncFor_L7344_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7376-7398` (`_PyAST_While`). -/
def asdl__PyAST_While_L7376_fn : CFunc :=
  { name := "_PyAST_While", pyFile := "Python/Python-ast.c", lineStart := 7376, lineEnd := 7398,
    params := ["test", "body", "orelse", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "While")) (.seq (.assignField (.var "_p") "test" (.var "test")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.ret (.var "_p"))))))) }

def asdl__PyAST_While_L7376_spec : Prop :=
  ∀ (h : CHeap) (a_test : CVal) (a_body : CVal) (a_orelse : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_While_L7376_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "__kind__" = .str "While" ∧
    (callCFuncHeap asdl__PyAST_While_L7376_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "test" = a_test ∧
    (callCFuncHeap asdl__PyAST_While_L7376_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_While_L7376_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    callCFuncRet asdl__PyAST_While_L7376_fn [a_test, a_body, a_orelse, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_While_L7376_thm : asdl__PyAST_While_L7376_spec := by
  unfold asdl__PyAST_While_L7376_spec asdl__PyAST_While_L7376_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7401-7423` (`_PyAST_If`). -/
def asdl__PyAST_If_L7401_fn : CFunc :=
  { name := "_PyAST_If", pyFile := "Python/Python-ast.c", lineStart := 7401, lineEnd := 7423,
    params := ["test", "body", "orelse", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "If")) (.seq (.assignField (.var "_p") "test" (.var "test")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.ret (.var "_p"))))))) }

def asdl__PyAST_If_L7401_spec : Prop :=
  ∀ (h : CHeap) (a_test : CVal) (a_body : CVal) (a_orelse : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_If_L7401_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "__kind__" = .str "If" ∧
    (callCFuncHeap asdl__PyAST_If_L7401_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "test" = a_test ∧
    (callCFuncHeap asdl__PyAST_If_L7401_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_If_L7401_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    callCFuncRet asdl__PyAST_If_L7401_fn [a_test, a_body, a_orelse, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_If_L7401_thm : asdl__PyAST_If_L7401_spec := by
  unfold asdl__PyAST_If_L7401_spec asdl__PyAST_If_L7401_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7426-7443` (`_PyAST_With`). -/
def asdl__PyAST_With_L7426_fn : CFunc :=
  { name := "_PyAST_With", pyFile := "Python/Python-ast.c", lineStart := 7426, lineEnd := 7443,
    params := ["items", "body", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "With")) (.seq (.assignField (.var "_p") "items" (.var "items")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p"))))))) }

def asdl__PyAST_With_L7426_spec : Prop :=
  ∀ (h : CHeap) (a_items : CVal) (a_body : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_With_L7426_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "With" ∧
    (callCFuncHeap asdl__PyAST_With_L7426_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "items" = a_items ∧
    (callCFuncHeap asdl__PyAST_With_L7426_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_With_L7426_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_With_L7426_fn [a_items, a_body, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_With_L7426_thm : asdl__PyAST_With_L7426_spec := by
  unfold asdl__PyAST_With_L7426_spec asdl__PyAST_With_L7426_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7446-7463` (`_PyAST_AsyncWith`). -/
def asdl__PyAST_AsyncWith_L7446_fn : CFunc :=
  { name := "_PyAST_AsyncWith", pyFile := "Python/Python-ast.c", lineStart := 7446, lineEnd := 7463,
    params := ["items", "body", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "AsyncWith")) (.seq (.assignField (.var "_p") "items" (.var "items")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p"))))))) }

def asdl__PyAST_AsyncWith_L7446_spec : Prop :=
  ∀ (h : CHeap) (a_items : CVal) (a_body : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_AsyncWith_L7446_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "AsyncWith" ∧
    (callCFuncHeap asdl__PyAST_AsyncWith_L7446_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "items" = a_items ∧
    (callCFuncHeap asdl__PyAST_AsyncWith_L7446_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_AsyncWith_L7446_fn [a_items, a_body, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_AsyncWith_L7446_fn [a_items, a_body, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_AsyncWith_L7446_thm : asdl__PyAST_AsyncWith_L7446_spec := by
  unfold asdl__PyAST_AsyncWith_L7446_spec asdl__PyAST_AsyncWith_L7446_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7466-7486` (`_PyAST_Match`). -/
def asdl__PyAST_Match_L7466_fn : CFunc :=
  { name := "_PyAST_Match", pyFile := "Python/Python-ast.c", lineStart := 7466, lineEnd := 7486,
    params := ["subject", "cases", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Match")) (.seq (.assignField (.var "_p") "subject" (.var "subject")) (.seq (.assignField (.var "_p") "cases" (.var "cases")) (.ret (.var "_p")))))) }

def asdl__PyAST_Match_L7466_spec : Prop :=
  ∀ (h : CHeap) (a_subject : CVal) (a_cases : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Match_L7466_fn [a_subject, a_cases, a_arena] h).fields h.nextObj "__kind__" = .str "Match" ∧
    (callCFuncHeap asdl__PyAST_Match_L7466_fn [a_subject, a_cases, a_arena] h).fields h.nextObj "subject" = a_subject ∧
    (callCFuncHeap asdl__PyAST_Match_L7466_fn [a_subject, a_cases, a_arena] h).fields h.nextObj "cases" = a_cases ∧
    callCFuncRet asdl__PyAST_Match_L7466_fn [a_subject, a_cases, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Match_L7466_thm : asdl__PyAST_Match_L7466_spec := by
  unfold asdl__PyAST_Match_L7466_spec asdl__PyAST_Match_L7466_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7489-7504` (`_PyAST_Raise`). -/
def asdl__PyAST_Raise_L7489_fn : CFunc :=
  { name := "_PyAST_Raise", pyFile := "Python/Python-ast.c", lineStart := 7489, lineEnd := 7504,
    params := ["exc", "cause", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Raise")) (.seq (.assignField (.var "_p") "exc" (.var "exc")) (.seq (.assignField (.var "_p") "cause" (.var "cause")) (.ret (.var "_p")))))) }

def asdl__PyAST_Raise_L7489_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_cause : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Raise_L7489_fn [a_exc, a_cause, a_arena] h).fields h.nextObj "__kind__" = .str "Raise" ∧
    (callCFuncHeap asdl__PyAST_Raise_L7489_fn [a_exc, a_cause, a_arena] h).fields h.nextObj "exc" = a_exc ∧
    (callCFuncHeap asdl__PyAST_Raise_L7489_fn [a_exc, a_cause, a_arena] h).fields h.nextObj "cause" = a_cause ∧
    callCFuncRet asdl__PyAST_Raise_L7489_fn [a_exc, a_cause, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Raise_L7489_thm : asdl__PyAST_Raise_L7489_spec := by
  unfold asdl__PyAST_Raise_L7489_spec asdl__PyAST_Raise_L7489_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7507-7525` (`_PyAST_Try`). -/
def asdl__PyAST_Try_L7507_fn : CFunc :=
  { name := "_PyAST_Try", pyFile := "Python/Python-ast.c", lineStart := 7507, lineEnd := 7525,
    params := ["body", "handlers", "orelse", "finalbody", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Try")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "handlers" (.var "handlers")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.seq (.assignField (.var "_p") "finalbody" (.var "finalbody")) (.ret (.var "_p")))))))) }

def asdl__PyAST_Try_L7507_spec : Prop :=
  ∀ (h : CHeap) (a_body : CVal) (a_handlers : CVal) (a_orelse : CVal) (a_finalbody : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Try_L7507_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "__kind__" = .str "Try" ∧
    (callCFuncHeap asdl__PyAST_Try_L7507_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_Try_L7507_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "handlers" = a_handlers ∧
    (callCFuncHeap asdl__PyAST_Try_L7507_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    (callCFuncHeap asdl__PyAST_Try_L7507_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "finalbody" = a_finalbody ∧
    callCFuncRet asdl__PyAST_Try_L7507_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Try_L7507_thm : asdl__PyAST_Try_L7507_spec := by
  unfold asdl__PyAST_Try_L7507_spec asdl__PyAST_Try_L7507_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7528-7547` (`_PyAST_TryStar`). -/
def asdl__PyAST_TryStar_L7528_fn : CFunc :=
  { name := "_PyAST_TryStar", pyFile := "Python/Python-ast.c", lineStart := 7528, lineEnd := 7547,
    params := ["body", "handlers", "orelse", "finalbody", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "TryStar")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "handlers" (.var "handlers")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.seq (.assignField (.var "_p") "finalbody" (.var "finalbody")) (.ret (.var "_p")))))))) }

def asdl__PyAST_TryStar_L7528_spec : Prop :=
  ∀ (h : CHeap) (a_body : CVal) (a_handlers : CVal) (a_orelse : CVal) (a_finalbody : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_TryStar_L7528_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "__kind__" = .str "TryStar" ∧
    (callCFuncHeap asdl__PyAST_TryStar_L7528_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_TryStar_L7528_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "handlers" = a_handlers ∧
    (callCFuncHeap asdl__PyAST_TryStar_L7528_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    (callCFuncHeap asdl__PyAST_TryStar_L7528_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h).fields h.nextObj "finalbody" = a_finalbody ∧
    callCFuncRet asdl__PyAST_TryStar_L7528_fn [a_body, a_handlers, a_orelse, a_finalbody, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_TryStar_L7528_thm : asdl__PyAST_TryStar_L7528_spec := by
  unfold asdl__PyAST_TryStar_L7528_spec asdl__PyAST_TryStar_L7528_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7550-7570` (`_PyAST_Assert`). -/
def asdl__PyAST_Assert_L7550_fn : CFunc :=
  { name := "_PyAST_Assert", pyFile := "Python/Python-ast.c", lineStart := 7550, lineEnd := 7570,
    params := ["test", "msg", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Assert")) (.seq (.assignField (.var "_p") "test" (.var "test")) (.seq (.assignField (.var "_p") "msg" (.var "msg")) (.ret (.var "_p")))))) }

def asdl__PyAST_Assert_L7550_spec : Prop :=
  ∀ (h : CHeap) (a_test : CVal) (a_msg : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Assert_L7550_fn [a_test, a_msg, a_arena] h).fields h.nextObj "__kind__" = .str "Assert" ∧
    (callCFuncHeap asdl__PyAST_Assert_L7550_fn [a_test, a_msg, a_arena] h).fields h.nextObj "test" = a_test ∧
    (callCFuncHeap asdl__PyAST_Assert_L7550_fn [a_test, a_msg, a_arena] h).fields h.nextObj "msg" = a_msg ∧
    callCFuncRet asdl__PyAST_Assert_L7550_fn [a_test, a_msg, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Assert_L7550_thm : asdl__PyAST_Assert_L7550_spec := by
  unfold asdl__PyAST_Assert_L7550_spec asdl__PyAST_Assert_L7550_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7573-7588` (`_PyAST_Import`). -/
def asdl__PyAST_Import_L7573_fn : CFunc :=
  { name := "_PyAST_Import", pyFile := "Python/Python-ast.c", lineStart := 7573, lineEnd := 7588,
    params := ["names", "is_lazy", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Import")) (.seq (.assignField (.var "_p") "names" (.var "names")) (.seq (.assignField (.var "_p") "is_lazy" (.var "is_lazy")) (.ret (.var "_p")))))) }

def asdl__PyAST_Import_L7573_spec : Prop :=
  ∀ (h : CHeap) (a_names : CVal) (a_is_lazy : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Import_L7573_fn [a_names, a_is_lazy, a_arena] h).fields h.nextObj "__kind__" = .str "Import" ∧
    (callCFuncHeap asdl__PyAST_Import_L7573_fn [a_names, a_is_lazy, a_arena] h).fields h.nextObj "names" = a_names ∧
    (callCFuncHeap asdl__PyAST_Import_L7573_fn [a_names, a_is_lazy, a_arena] h).fields h.nextObj "is_lazy" = a_is_lazy ∧
    callCFuncRet asdl__PyAST_Import_L7573_fn [a_names, a_is_lazy, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Import_L7573_thm : asdl__PyAST_Import_L7573_spec := by
  unfold asdl__PyAST_Import_L7573_spec asdl__PyAST_Import_L7573_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7591-7609` (`_PyAST_ImportFrom`). -/
def asdl__PyAST_ImportFrom_L7591_fn : CFunc :=
  { name := "_PyAST_ImportFrom", pyFile := "Python/Python-ast.c", lineStart := 7591, lineEnd := 7609,
    params := ["module", "names", "level", "is_lazy", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "ImportFrom")) (.seq (.assignField (.var "_p") "module" (.var "module")) (.seq (.assignField (.var "_p") "names" (.var "names")) (.seq (.assignField (.var "_p") "level" (.var "level")) (.seq (.assignField (.var "_p") "is_lazy" (.var "is_lazy")) (.ret (.var "_p")))))))) }

def asdl__PyAST_ImportFrom_L7591_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_names : CVal) (a_level : CVal) (a_is_lazy : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_ImportFrom_L7591_fn [a_module, a_names, a_level, a_is_lazy, a_arena] h).fields h.nextObj "__kind__" = .str "ImportFrom" ∧
    (callCFuncHeap asdl__PyAST_ImportFrom_L7591_fn [a_module, a_names, a_level, a_is_lazy, a_arena] h).fields h.nextObj "module" = a_module ∧
    (callCFuncHeap asdl__PyAST_ImportFrom_L7591_fn [a_module, a_names, a_level, a_is_lazy, a_arena] h).fields h.nextObj "names" = a_names ∧
    (callCFuncHeap asdl__PyAST_ImportFrom_L7591_fn [a_module, a_names, a_level, a_is_lazy, a_arena] h).fields h.nextObj "level" = a_level ∧
    (callCFuncHeap asdl__PyAST_ImportFrom_L7591_fn [a_module, a_names, a_level, a_is_lazy, a_arena] h).fields h.nextObj "is_lazy" = a_is_lazy ∧
    callCFuncRet asdl__PyAST_ImportFrom_L7591_fn [a_module, a_names, a_level, a_is_lazy, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_ImportFrom_L7591_thm : asdl__PyAST_ImportFrom_L7591_spec := by
  unfold asdl__PyAST_ImportFrom_L7591_spec asdl__PyAST_ImportFrom_L7591_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7612-7626` (`_PyAST_Global`). -/
def asdl__PyAST_Global_L7612_fn : CFunc :=
  { name := "_PyAST_Global", pyFile := "Python/Python-ast.c", lineStart := 7612, lineEnd := 7626,
    params := ["names", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Global")) (.seq (.assignField (.var "_p") "names" (.var "names")) (.ret (.var "_p"))))) }

def asdl__PyAST_Global_L7612_spec : Prop :=
  ∀ (h : CHeap) (a_names : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Global_L7612_fn [a_names, a_arena] h).fields h.nextObj "__kind__" = .str "Global" ∧
    (callCFuncHeap asdl__PyAST_Global_L7612_fn [a_names, a_arena] h).fields h.nextObj "names" = a_names ∧
    callCFuncRet asdl__PyAST_Global_L7612_fn [a_names, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Global_L7612_thm : asdl__PyAST_Global_L7612_spec := by
  unfold asdl__PyAST_Global_L7612_spec asdl__PyAST_Global_L7612_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7629-7643` (`_PyAST_Nonlocal`). -/
def asdl__PyAST_Nonlocal_L7629_fn : CFunc :=
  { name := "_PyAST_Nonlocal", pyFile := "Python/Python-ast.c", lineStart := 7629, lineEnd := 7643,
    params := ["names", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Nonlocal")) (.seq (.assignField (.var "_p") "names" (.var "names")) (.ret (.var "_p"))))) }

def asdl__PyAST_Nonlocal_L7629_spec : Prop :=
  ∀ (h : CHeap) (a_names : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Nonlocal_L7629_fn [a_names, a_arena] h).fields h.nextObj "__kind__" = .str "Nonlocal" ∧
    (callCFuncHeap asdl__PyAST_Nonlocal_L7629_fn [a_names, a_arena] h).fields h.nextObj "names" = a_names ∧
    callCFuncRet asdl__PyAST_Nonlocal_L7629_fn [a_names, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Nonlocal_L7629_thm : asdl__PyAST_Nonlocal_L7629_spec := by
  unfold asdl__PyAST_Nonlocal_L7629_spec asdl__PyAST_Nonlocal_L7629_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7646-7665` (`_PyAST_Expr`). -/
def asdl__PyAST_Expr_L7646_fn : CFunc :=
  { name := "_PyAST_Expr", pyFile := "Python/Python-ast.c", lineStart := 7646, lineEnd := 7665,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Expr")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_Expr_L7646_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Expr_L7646_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "Expr" ∧
    (callCFuncHeap asdl__PyAST_Expr_L7646_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_Expr_L7646_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Expr_L7646_thm : asdl__PyAST_Expr_L7646_spec := by
  unfold asdl__PyAST_Expr_L7646_spec asdl__PyAST_Expr_L7646_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7668-7681` (`_PyAST_Pass`). -/
def asdl__PyAST_Pass_L7668_fn : CFunc :=
  { name := "_PyAST_Pass", pyFile := "Python/Python-ast.c", lineStart := 7668, lineEnd := 7681,
    params := ["arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Pass")) (.ret (.var "_p")))) }

def asdl__PyAST_Pass_L7668_spec : Prop :=
  ∀ (h : CHeap) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Pass_L7668_fn [a_arena] h).fields h.nextObj "__kind__" = .str "Pass" ∧
    callCFuncRet asdl__PyAST_Pass_L7668_fn [a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Pass_L7668_thm : asdl__PyAST_Pass_L7668_spec := by
  unfold asdl__PyAST_Pass_L7668_spec asdl__PyAST_Pass_L7668_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7684-7697` (`_PyAST_Break`). -/
def asdl__PyAST_Break_L7684_fn : CFunc :=
  { name := "_PyAST_Break", pyFile := "Python/Python-ast.c", lineStart := 7684, lineEnd := 7697,
    params := ["arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Break")) (.ret (.var "_p")))) }

def asdl__PyAST_Break_L7684_spec : Prop :=
  ∀ (h : CHeap) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Break_L7684_fn [a_arena] h).fields h.nextObj "__kind__" = .str "Break" ∧
    callCFuncRet asdl__PyAST_Break_L7684_fn [a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Break_L7684_thm : asdl__PyAST_Break_L7684_spec := by
  unfold asdl__PyAST_Break_L7684_spec asdl__PyAST_Break_L7684_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7700-7713` (`_PyAST_Continue`). -/
def asdl__PyAST_Continue_L7700_fn : CFunc :=
  { name := "_PyAST_Continue", pyFile := "Python/Python-ast.c", lineStart := 7700, lineEnd := 7713,
    params := ["arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Continue")) (.ret (.var "_p")))) }

def asdl__PyAST_Continue_L7700_spec : Prop :=
  ∀ (h : CHeap) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Continue_L7700_fn [a_arena] h).fields h.nextObj "__kind__" = .str "Continue" ∧
    callCFuncRet asdl__PyAST_Continue_L7700_fn [a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Continue_L7700_thm : asdl__PyAST_Continue_L7700_spec := by
  unfold asdl__PyAST_Continue_L7700_spec asdl__PyAST_Continue_L7700_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7716-7736` (`_PyAST_BoolOp`). -/
def asdl__PyAST_BoolOp_L7716_fn : CFunc :=
  { name := "_PyAST_BoolOp", pyFile := "Python/Python-ast.c", lineStart := 7716, lineEnd := 7736,
    params := ["op", "values", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "BoolOp")) (.seq (.assignField (.var "_p") "op" (.var "op")) (.seq (.assignField (.var "_p") "values" (.var "values")) (.ret (.var "_p")))))) }

def asdl__PyAST_BoolOp_L7716_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_values : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_BoolOp_L7716_fn [a_op, a_values, a_arena] h).fields h.nextObj "__kind__" = .str "BoolOp" ∧
    (callCFuncHeap asdl__PyAST_BoolOp_L7716_fn [a_op, a_values, a_arena] h).fields h.nextObj "op" = a_op ∧
    (callCFuncHeap asdl__PyAST_BoolOp_L7716_fn [a_op, a_values, a_arena] h).fields h.nextObj "values" = a_values ∧
    callCFuncRet asdl__PyAST_BoolOp_L7716_fn [a_op, a_values, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_BoolOp_L7716_thm : asdl__PyAST_BoolOp_L7716_spec := by
  unfold asdl__PyAST_BoolOp_L7716_spec asdl__PyAST_BoolOp_L7716_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7739-7764` (`_PyAST_NamedExpr`). -/
def asdl__PyAST_NamedExpr_L7739_fn : CFunc :=
  { name := "_PyAST_NamedExpr", pyFile := "Python/Python-ast.c", lineStart := 7739, lineEnd := 7764,
    params := ["target", "value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "NamedExpr")) (.seq (.assignField (.var "_p") "target" (.var "target")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p")))))) }

def asdl__PyAST_NamedExpr_L7739_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_NamedExpr_L7739_fn [a_target, a_value, a_arena] h).fields h.nextObj "__kind__" = .str "NamedExpr" ∧
    (callCFuncHeap asdl__PyAST_NamedExpr_L7739_fn [a_target, a_value, a_arena] h).fields h.nextObj "target" = a_target ∧
    (callCFuncHeap asdl__PyAST_NamedExpr_L7739_fn [a_target, a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_NamedExpr_L7739_fn [a_target, a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_NamedExpr_L7739_thm : asdl__PyAST_NamedExpr_L7739_spec := by
  unfold asdl__PyAST_NamedExpr_L7739_spec asdl__PyAST_NamedExpr_L7739_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7767-7798` (`_PyAST_BinOp`). -/
def asdl__PyAST_BinOp_L7767_fn : CFunc :=
  { name := "_PyAST_BinOp", pyFile := "Python/Python-ast.c", lineStart := 7767, lineEnd := 7798,
    params := ["left", "op", "right", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "BinOp")) (.seq (.assignField (.var "_p") "left" (.var "left")) (.seq (.assignField (.var "_p") "op" (.var "op")) (.seq (.assignField (.var "_p") "right" (.var "right")) (.ret (.var "_p"))))))) }

def asdl__PyAST_BinOp_L7767_spec : Prop :=
  ∀ (h : CHeap) (a_left : CVal) (a_op : CVal) (a_right : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_BinOp_L7767_fn [a_left, a_op, a_right, a_arena] h).fields h.nextObj "__kind__" = .str "BinOp" ∧
    (callCFuncHeap asdl__PyAST_BinOp_L7767_fn [a_left, a_op, a_right, a_arena] h).fields h.nextObj "left" = a_left ∧
    (callCFuncHeap asdl__PyAST_BinOp_L7767_fn [a_left, a_op, a_right, a_arena] h).fields h.nextObj "op" = a_op ∧
    (callCFuncHeap asdl__PyAST_BinOp_L7767_fn [a_left, a_op, a_right, a_arena] h).fields h.nextObj "right" = a_right ∧
    callCFuncRet asdl__PyAST_BinOp_L7767_fn [a_left, a_op, a_right, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_BinOp_L7767_thm : asdl__PyAST_BinOp_L7767_spec := by
  unfold asdl__PyAST_BinOp_L7767_spec asdl__PyAST_BinOp_L7767_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7801-7826` (`_PyAST_UnaryOp`). -/
def asdl__PyAST_UnaryOp_L7801_fn : CFunc :=
  { name := "_PyAST_UnaryOp", pyFile := "Python/Python-ast.c", lineStart := 7801, lineEnd := 7826,
    params := ["op", "operand", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "UnaryOp")) (.seq (.assignField (.var "_p") "op" (.var "op")) (.seq (.assignField (.var "_p") "operand" (.var "operand")) (.ret (.var "_p")))))) }

def asdl__PyAST_UnaryOp_L7801_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_operand : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_UnaryOp_L7801_fn [a_op, a_operand, a_arena] h).fields h.nextObj "__kind__" = .str "UnaryOp" ∧
    (callCFuncHeap asdl__PyAST_UnaryOp_L7801_fn [a_op, a_operand, a_arena] h).fields h.nextObj "op" = a_op ∧
    (callCFuncHeap asdl__PyAST_UnaryOp_L7801_fn [a_op, a_operand, a_arena] h).fields h.nextObj "operand" = a_operand ∧
    callCFuncRet asdl__PyAST_UnaryOp_L7801_fn [a_op, a_operand, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_UnaryOp_L7801_thm : asdl__PyAST_UnaryOp_L7801_spec := by
  unfold asdl__PyAST_UnaryOp_L7801_spec asdl__PyAST_UnaryOp_L7801_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7829-7854` (`_PyAST_Lambda`). -/
def asdl__PyAST_Lambda_L7829_fn : CFunc :=
  { name := "_PyAST_Lambda", pyFile := "Python/Python-ast.c", lineStart := 7829, lineEnd := 7854,
    params := ["args", "body", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Lambda")) (.seq (.assignField (.var "_p") "args" (.var "args")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.ret (.var "_p")))))) }

def asdl__PyAST_Lambda_L7829_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_body : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Lambda_L7829_fn [a_args, a_body, a_arena] h).fields h.nextObj "__kind__" = .str "Lambda" ∧
    (callCFuncHeap asdl__PyAST_Lambda_L7829_fn [a_args, a_body, a_arena] h).fields h.nextObj "args" = a_args ∧
    (callCFuncHeap asdl__PyAST_Lambda_L7829_fn [a_args, a_body, a_arena] h).fields h.nextObj "body" = a_body ∧
    callCFuncRet asdl__PyAST_Lambda_L7829_fn [a_args, a_body, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Lambda_L7829_thm : asdl__PyAST_Lambda_L7829_spec := by
  unfold asdl__PyAST_Lambda_L7829_spec asdl__PyAST_Lambda_L7829_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7857-7888` (`_PyAST_IfExp`). -/
def asdl__PyAST_IfExp_L7857_fn : CFunc :=
  { name := "_PyAST_IfExp", pyFile := "Python/Python-ast.c", lineStart := 7857, lineEnd := 7888,
    params := ["test", "body", "orelse", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "IfExp")) (.seq (.assignField (.var "_p") "test" (.var "test")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.seq (.assignField (.var "_p") "orelse" (.var "orelse")) (.ret (.var "_p"))))))) }

def asdl__PyAST_IfExp_L7857_spec : Prop :=
  ∀ (h : CHeap) (a_test : CVal) (a_body : CVal) (a_orelse : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_IfExp_L7857_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "__kind__" = .str "IfExp" ∧
    (callCFuncHeap asdl__PyAST_IfExp_L7857_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "test" = a_test ∧
    (callCFuncHeap asdl__PyAST_IfExp_L7857_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "body" = a_body ∧
    (callCFuncHeap asdl__PyAST_IfExp_L7857_fn [a_test, a_body, a_orelse, a_arena] h).fields h.nextObj "orelse" = a_orelse ∧
    callCFuncRet asdl__PyAST_IfExp_L7857_fn [a_test, a_body, a_orelse, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_IfExp_L7857_thm : asdl__PyAST_IfExp_L7857_spec := by
  unfold asdl__PyAST_IfExp_L7857_spec asdl__PyAST_IfExp_L7857_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7891-7906` (`_PyAST_Dict`). -/
def asdl__PyAST_Dict_L7891_fn : CFunc :=
  { name := "_PyAST_Dict", pyFile := "Python/Python-ast.c", lineStart := 7891, lineEnd := 7906,
    params := ["keys", "values", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Dict")) (.seq (.assignField (.var "_p") "keys" (.var "keys")) (.seq (.assignField (.var "_p") "values" (.var "values")) (.ret (.var "_p")))))) }

def asdl__PyAST_Dict_L7891_spec : Prop :=
  ∀ (h : CHeap) (a_keys : CVal) (a_values : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Dict_L7891_fn [a_keys, a_values, a_arena] h).fields h.nextObj "__kind__" = .str "Dict" ∧
    (callCFuncHeap asdl__PyAST_Dict_L7891_fn [a_keys, a_values, a_arena] h).fields h.nextObj "keys" = a_keys ∧
    (callCFuncHeap asdl__PyAST_Dict_L7891_fn [a_keys, a_values, a_arena] h).fields h.nextObj "values" = a_values ∧
    callCFuncRet asdl__PyAST_Dict_L7891_fn [a_keys, a_values, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Dict_L7891_thm : asdl__PyAST_Dict_L7891_spec := by
  unfold asdl__PyAST_Dict_L7891_spec asdl__PyAST_Dict_L7891_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7909-7923` (`_PyAST_Set`). -/
def asdl__PyAST_Set_L7909_fn : CFunc :=
  { name := "_PyAST_Set", pyFile := "Python/Python-ast.c", lineStart := 7909, lineEnd := 7923,
    params := ["elts", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Set")) (.seq (.assignField (.var "_p") "elts" (.var "elts")) (.ret (.var "_p"))))) }

def asdl__PyAST_Set_L7909_spec : Prop :=
  ∀ (h : CHeap) (a_elts : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Set_L7909_fn [a_elts, a_arena] h).fields h.nextObj "__kind__" = .str "Set" ∧
    (callCFuncHeap asdl__PyAST_Set_L7909_fn [a_elts, a_arena] h).fields h.nextObj "elts" = a_elts ∧
    callCFuncRet asdl__PyAST_Set_L7909_fn [a_elts, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Set_L7909_thm : asdl__PyAST_Set_L7909_spec := by
  unfold asdl__PyAST_Set_L7909_spec asdl__PyAST_Set_L7909_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7926-7947` (`_PyAST_ListComp`). -/
def asdl__PyAST_ListComp_L7926_fn : CFunc :=
  { name := "_PyAST_ListComp", pyFile := "Python/Python-ast.c", lineStart := 7926, lineEnd := 7947,
    params := ["elt", "generators", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "ListComp")) (.seq (.assignField (.var "_p") "elt" (.var "elt")) (.seq (.assignField (.var "_p") "generators" (.var "generators")) (.ret (.var "_p")))))) }

def asdl__PyAST_ListComp_L7926_spec : Prop :=
  ∀ (h : CHeap) (a_elt : CVal) (a_generators : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_ListComp_L7926_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "__kind__" = .str "ListComp" ∧
    (callCFuncHeap asdl__PyAST_ListComp_L7926_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "elt" = a_elt ∧
    (callCFuncHeap asdl__PyAST_ListComp_L7926_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "generators" = a_generators ∧
    callCFuncRet asdl__PyAST_ListComp_L7926_fn [a_elt, a_generators, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_ListComp_L7926_thm : asdl__PyAST_ListComp_L7926_spec := by
  unfold asdl__PyAST_ListComp_L7926_spec asdl__PyAST_ListComp_L7926_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7950-7971` (`_PyAST_SetComp`). -/
def asdl__PyAST_SetComp_L7950_fn : CFunc :=
  { name := "_PyAST_SetComp", pyFile := "Python/Python-ast.c", lineStart := 7950, lineEnd := 7971,
    params := ["elt", "generators", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "SetComp")) (.seq (.assignField (.var "_p") "elt" (.var "elt")) (.seq (.assignField (.var "_p") "generators" (.var "generators")) (.ret (.var "_p")))))) }

def asdl__PyAST_SetComp_L7950_spec : Prop :=
  ∀ (h : CHeap) (a_elt : CVal) (a_generators : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_SetComp_L7950_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "__kind__" = .str "SetComp" ∧
    (callCFuncHeap asdl__PyAST_SetComp_L7950_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "elt" = a_elt ∧
    (callCFuncHeap asdl__PyAST_SetComp_L7950_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "generators" = a_generators ∧
    callCFuncRet asdl__PyAST_SetComp_L7950_fn [a_elt, a_generators, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_SetComp_L7950_thm : asdl__PyAST_SetComp_L7950_spec := by
  unfold asdl__PyAST_SetComp_L7950_spec asdl__PyAST_SetComp_L7950_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7974-7996` (`_PyAST_DictComp`). -/
def asdl__PyAST_DictComp_L7974_fn : CFunc :=
  { name := "_PyAST_DictComp", pyFile := "Python/Python-ast.c", lineStart := 7974, lineEnd := 7996,
    params := ["key", "value", "generators", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "DictComp")) (.seq (.assignField (.var "_p") "key" (.var "key")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "generators" (.var "generators")) (.ret (.var "_p"))))))) }

def asdl__PyAST_DictComp_L7974_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_value : CVal) (a_generators : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_DictComp_L7974_fn [a_key, a_value, a_generators, a_arena] h).fields h.nextObj "__kind__" = .str "DictComp" ∧
    (callCFuncHeap asdl__PyAST_DictComp_L7974_fn [a_key, a_value, a_generators, a_arena] h).fields h.nextObj "key" = a_key ∧
    (callCFuncHeap asdl__PyAST_DictComp_L7974_fn [a_key, a_value, a_generators, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_DictComp_L7974_fn [a_key, a_value, a_generators, a_arena] h).fields h.nextObj "generators" = a_generators ∧
    callCFuncRet asdl__PyAST_DictComp_L7974_fn [a_key, a_value, a_generators, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_DictComp_L7974_thm : asdl__PyAST_DictComp_L7974_spec := by
  unfold asdl__PyAST_DictComp_L7974_spec asdl__PyAST_DictComp_L7974_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:7999-8020` (`_PyAST_GeneratorExp`). -/
def asdl__PyAST_GeneratorExp_L7999_fn : CFunc :=
  { name := "_PyAST_GeneratorExp", pyFile := "Python/Python-ast.c", lineStart := 7999, lineEnd := 8020,
    params := ["elt", "generators", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "GeneratorExp")) (.seq (.assignField (.var "_p") "elt" (.var "elt")) (.seq (.assignField (.var "_p") "generators" (.var "generators")) (.ret (.var "_p")))))) }

def asdl__PyAST_GeneratorExp_L7999_spec : Prop :=
  ∀ (h : CHeap) (a_elt : CVal) (a_generators : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_GeneratorExp_L7999_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "__kind__" = .str "GeneratorExp" ∧
    (callCFuncHeap asdl__PyAST_GeneratorExp_L7999_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "elt" = a_elt ∧
    (callCFuncHeap asdl__PyAST_GeneratorExp_L7999_fn [a_elt, a_generators, a_arena] h).fields h.nextObj "generators" = a_generators ∧
    callCFuncRet asdl__PyAST_GeneratorExp_L7999_fn [a_elt, a_generators, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_GeneratorExp_L7999_thm : asdl__PyAST_GeneratorExp_L7999_spec := by
  unfold asdl__PyAST_GeneratorExp_L7999_spec asdl__PyAST_GeneratorExp_L7999_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8023-8042` (`_PyAST_Await`). -/
def asdl__PyAST_Await_L8023_fn : CFunc :=
  { name := "_PyAST_Await", pyFile := "Python/Python-ast.c", lineStart := 8023, lineEnd := 8042,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Await")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_Await_L8023_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Await_L8023_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "Await" ∧
    (callCFuncHeap asdl__PyAST_Await_L8023_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_Await_L8023_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Await_L8023_thm : asdl__PyAST_Await_L8023_spec := by
  unfold asdl__PyAST_Await_L8023_spec asdl__PyAST_Await_L8023_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8045-8059` (`_PyAST_Yield`). -/
def asdl__PyAST_Yield_L8045_fn : CFunc :=
  { name := "_PyAST_Yield", pyFile := "Python/Python-ast.c", lineStart := 8045, lineEnd := 8059,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Yield")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_Yield_L8045_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Yield_L8045_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "Yield" ∧
    (callCFuncHeap asdl__PyAST_Yield_L8045_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_Yield_L8045_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Yield_L8045_thm : asdl__PyAST_Yield_L8045_spec := by
  unfold asdl__PyAST_Yield_L8045_spec asdl__PyAST_Yield_L8045_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8062-8081` (`_PyAST_YieldFrom`). -/
def asdl__PyAST_YieldFrom_L8062_fn : CFunc :=
  { name := "_PyAST_YieldFrom", pyFile := "Python/Python-ast.c", lineStart := 8062, lineEnd := 8081,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "YieldFrom")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_YieldFrom_L8062_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_YieldFrom_L8062_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "YieldFrom" ∧
    (callCFuncHeap asdl__PyAST_YieldFrom_L8062_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_YieldFrom_L8062_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_YieldFrom_L8062_thm : asdl__PyAST_YieldFrom_L8062_spec := by
  unfold asdl__PyAST_YieldFrom_L8062_spec asdl__PyAST_YieldFrom_L8062_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8084-8106` (`_PyAST_Compare`). -/
def asdl__PyAST_Compare_L8084_fn : CFunc :=
  { name := "_PyAST_Compare", pyFile := "Python/Python-ast.c", lineStart := 8084, lineEnd := 8106,
    params := ["left", "ops", "comparators", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Compare")) (.seq (.assignField (.var "_p") "left" (.var "left")) (.seq (.assignField (.var "_p") "ops" (.var "ops")) (.seq (.assignField (.var "_p") "comparators" (.var "comparators")) (.ret (.var "_p"))))))) }

def asdl__PyAST_Compare_L8084_spec : Prop :=
  ∀ (h : CHeap) (a_left : CVal) (a_ops : CVal) (a_comparators : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Compare_L8084_fn [a_left, a_ops, a_comparators, a_arena] h).fields h.nextObj "__kind__" = .str "Compare" ∧
    (callCFuncHeap asdl__PyAST_Compare_L8084_fn [a_left, a_ops, a_comparators, a_arena] h).fields h.nextObj "left" = a_left ∧
    (callCFuncHeap asdl__PyAST_Compare_L8084_fn [a_left, a_ops, a_comparators, a_arena] h).fields h.nextObj "ops" = a_ops ∧
    (callCFuncHeap asdl__PyAST_Compare_L8084_fn [a_left, a_ops, a_comparators, a_arena] h).fields h.nextObj "comparators" = a_comparators ∧
    callCFuncRet asdl__PyAST_Compare_L8084_fn [a_left, a_ops, a_comparators, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Compare_L8084_thm : asdl__PyAST_Compare_L8084_spec := by
  unfold asdl__PyAST_Compare_L8084_spec asdl__PyAST_Compare_L8084_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8109-8131` (`_PyAST_Call`). -/
def asdl__PyAST_Call_L8109_fn : CFunc :=
  { name := "_PyAST_Call", pyFile := "Python/Python-ast.c", lineStart := 8109, lineEnd := 8131,
    params := ["func", "args", "keywords", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Call")) (.seq (.assignField (.var "_p") "func" (.var "func")) (.seq (.assignField (.var "_p") "args" (.var "args")) (.seq (.assignField (.var "_p") "keywords" (.var "keywords")) (.ret (.var "_p"))))))) }

def asdl__PyAST_Call_L8109_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_args : CVal) (a_keywords : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Call_L8109_fn [a_func, a_args, a_keywords, a_arena] h).fields h.nextObj "__kind__" = .str "Call" ∧
    (callCFuncHeap asdl__PyAST_Call_L8109_fn [a_func, a_args, a_keywords, a_arena] h).fields h.nextObj "func" = a_func ∧
    (callCFuncHeap asdl__PyAST_Call_L8109_fn [a_func, a_args, a_keywords, a_arena] h).fields h.nextObj "args" = a_args ∧
    (callCFuncHeap asdl__PyAST_Call_L8109_fn [a_func, a_args, a_keywords, a_arena] h).fields h.nextObj "keywords" = a_keywords ∧
    callCFuncRet asdl__PyAST_Call_L8109_fn [a_func, a_args, a_keywords, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Call_L8109_thm : asdl__PyAST_Call_L8109_spec := by
  unfold asdl__PyAST_Call_L8109_spec asdl__PyAST_Call_L8109_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8134-8156` (`_PyAST_FormattedValue`). -/
def asdl__PyAST_FormattedValue_L8134_fn : CFunc :=
  { name := "_PyAST_FormattedValue", pyFile := "Python/Python-ast.c", lineStart := 8134, lineEnd := 8156,
    params := ["value", "conversion", "format_spec", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "FormattedValue")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "conversion" (.var "conversion")) (.seq (.assignField (.var "_p") "format_spec" (.var "format_spec")) (.ret (.var "_p"))))))) }

def asdl__PyAST_FormattedValue_L8134_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_conversion : CVal) (a_format_spec : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_FormattedValue_L8134_fn [a_value, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "__kind__" = .str "FormattedValue" ∧
    (callCFuncHeap asdl__PyAST_FormattedValue_L8134_fn [a_value, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_FormattedValue_L8134_fn [a_value, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "conversion" = a_conversion ∧
    (callCFuncHeap asdl__PyAST_FormattedValue_L8134_fn [a_value, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "format_spec" = a_format_spec ∧
    callCFuncRet asdl__PyAST_FormattedValue_L8134_fn [a_value, a_conversion, a_format_spec, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_FormattedValue_L8134_thm : asdl__PyAST_FormattedValue_L8134_spec := by
  unfold asdl__PyAST_FormattedValue_L8134_spec asdl__PyAST_FormattedValue_L8134_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8159-8187` (`_PyAST_Interpolation`). -/
def asdl__PyAST_Interpolation_L8159_fn : CFunc :=
  { name := "_PyAST_Interpolation", pyFile := "Python/Python-ast.c", lineStart := 8159, lineEnd := 8187,
    params := ["value", "str", "conversion", "format_spec", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Interpolation")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "str" (.var "str")) (.seq (.assignField (.var "_p") "conversion" (.var "conversion")) (.seq (.assignField (.var "_p") "format_spec" (.var "format_spec")) (.ret (.var "_p")))))))) }

def asdl__PyAST_Interpolation_L8159_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_str : CVal) (a_conversion : CVal) (a_format_spec : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Interpolation_L8159_fn [a_value, a_str, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "__kind__" = .str "Interpolation" ∧
    (callCFuncHeap asdl__PyAST_Interpolation_L8159_fn [a_value, a_str, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_Interpolation_L8159_fn [a_value, a_str, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "str" = a_str ∧
    (callCFuncHeap asdl__PyAST_Interpolation_L8159_fn [a_value, a_str, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "conversion" = a_conversion ∧
    (callCFuncHeap asdl__PyAST_Interpolation_L8159_fn [a_value, a_str, a_conversion, a_format_spec, a_arena] h).fields h.nextObj "format_spec" = a_format_spec ∧
    callCFuncRet asdl__PyAST_Interpolation_L8159_fn [a_value, a_str, a_conversion, a_format_spec, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Interpolation_L8159_thm : asdl__PyAST_Interpolation_L8159_spec := by
  unfold asdl__PyAST_Interpolation_L8159_spec asdl__PyAST_Interpolation_L8159_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8190-8204` (`_PyAST_JoinedStr`). -/
def asdl__PyAST_JoinedStr_L8190_fn : CFunc :=
  { name := "_PyAST_JoinedStr", pyFile := "Python/Python-ast.c", lineStart := 8190, lineEnd := 8204,
    params := ["values", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "JoinedStr")) (.seq (.assignField (.var "_p") "values" (.var "values")) (.ret (.var "_p"))))) }

def asdl__PyAST_JoinedStr_L8190_spec : Prop :=
  ∀ (h : CHeap) (a_values : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_JoinedStr_L8190_fn [a_values, a_arena] h).fields h.nextObj "__kind__" = .str "JoinedStr" ∧
    (callCFuncHeap asdl__PyAST_JoinedStr_L8190_fn [a_values, a_arena] h).fields h.nextObj "values" = a_values ∧
    callCFuncRet asdl__PyAST_JoinedStr_L8190_fn [a_values, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_JoinedStr_L8190_thm : asdl__PyAST_JoinedStr_L8190_spec := by
  unfold asdl__PyAST_JoinedStr_L8190_spec asdl__PyAST_JoinedStr_L8190_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8207-8221` (`_PyAST_TemplateStr`). -/
def asdl__PyAST_TemplateStr_L8207_fn : CFunc :=
  { name := "_PyAST_TemplateStr", pyFile := "Python/Python-ast.c", lineStart := 8207, lineEnd := 8221,
    params := ["values", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "TemplateStr")) (.seq (.assignField (.var "_p") "values" (.var "values")) (.ret (.var "_p"))))) }

def asdl__PyAST_TemplateStr_L8207_spec : Prop :=
  ∀ (h : CHeap) (a_values : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_TemplateStr_L8207_fn [a_values, a_arena] h).fields h.nextObj "__kind__" = .str "TemplateStr" ∧
    (callCFuncHeap asdl__PyAST_TemplateStr_L8207_fn [a_values, a_arena] h).fields h.nextObj "values" = a_values ∧
    callCFuncRet asdl__PyAST_TemplateStr_L8207_fn [a_values, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_TemplateStr_L8207_thm : asdl__PyAST_TemplateStr_L8207_spec := by
  unfold asdl__PyAST_TemplateStr_L8207_spec asdl__PyAST_TemplateStr_L8207_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8224-8244` (`_PyAST_Constant`). -/
def asdl__PyAST_Constant_L8224_fn : CFunc :=
  { name := "_PyAST_Constant", pyFile := "Python/Python-ast.c", lineStart := 8224, lineEnd := 8244,
    params := ["value", "kind", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Constant")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "kind" (.var "kind")) (.ret (.var "_p")))))) }

def asdl__PyAST_Constant_L8224_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_kind : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Constant_L8224_fn [a_value, a_kind, a_arena] h).fields h.nextObj "__kind__" = .str "Constant" ∧
    (callCFuncHeap asdl__PyAST_Constant_L8224_fn [a_value, a_kind, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_Constant_L8224_fn [a_value, a_kind, a_arena] h).fields h.nextObj "kind" = a_kind ∧
    callCFuncRet asdl__PyAST_Constant_L8224_fn [a_value, a_kind, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Constant_L8224_thm : asdl__PyAST_Constant_L8224_spec := by
  unfold asdl__PyAST_Constant_L8224_spec asdl__PyAST_Constant_L8224_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8247-8279` (`_PyAST_Attribute`). -/
def asdl__PyAST_Attribute_L8247_fn : CFunc :=
  { name := "_PyAST_Attribute", pyFile := "Python/Python-ast.c", lineStart := 8247, lineEnd := 8279,
    params := ["value", "attr", "ctx", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Attribute")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "attr" (.var "attr")) (.seq (.assignField (.var "_p") "ctx" (.var "ctx")) (.ret (.var "_p"))))))) }

def asdl__PyAST_Attribute_L8247_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_attr : CVal) (a_ctx : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Attribute_L8247_fn [a_value, a_attr, a_ctx, a_arena] h).fields h.nextObj "__kind__" = .str "Attribute" ∧
    (callCFuncHeap asdl__PyAST_Attribute_L8247_fn [a_value, a_attr, a_ctx, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_Attribute_L8247_fn [a_value, a_attr, a_ctx, a_arena] h).fields h.nextObj "attr" = a_attr ∧
    (callCFuncHeap asdl__PyAST_Attribute_L8247_fn [a_value, a_attr, a_ctx, a_arena] h).fields h.nextObj "ctx" = a_ctx ∧
    callCFuncRet asdl__PyAST_Attribute_L8247_fn [a_value, a_attr, a_ctx, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Attribute_L8247_thm : asdl__PyAST_Attribute_L8247_spec := by
  unfold asdl__PyAST_Attribute_L8247_spec asdl__PyAST_Attribute_L8247_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8282-8314` (`_PyAST_Subscript`). -/
def asdl__PyAST_Subscript_L8282_fn : CFunc :=
  { name := "_PyAST_Subscript", pyFile := "Python/Python-ast.c", lineStart := 8282, lineEnd := 8314,
    params := ["value", "slice", "ctx", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Subscript")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "slice" (.var "slice")) (.seq (.assignField (.var "_p") "ctx" (.var "ctx")) (.ret (.var "_p"))))))) }

def asdl__PyAST_Subscript_L8282_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_slice : CVal) (a_ctx : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Subscript_L8282_fn [a_value, a_slice, a_ctx, a_arena] h).fields h.nextObj "__kind__" = .str "Subscript" ∧
    (callCFuncHeap asdl__PyAST_Subscript_L8282_fn [a_value, a_slice, a_ctx, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_Subscript_L8282_fn [a_value, a_slice, a_ctx, a_arena] h).fields h.nextObj "slice" = a_slice ∧
    (callCFuncHeap asdl__PyAST_Subscript_L8282_fn [a_value, a_slice, a_ctx, a_arena] h).fields h.nextObj "ctx" = a_ctx ∧
    callCFuncRet asdl__PyAST_Subscript_L8282_fn [a_value, a_slice, a_ctx, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Subscript_L8282_thm : asdl__PyAST_Subscript_L8282_spec := by
  unfold asdl__PyAST_Subscript_L8282_spec asdl__PyAST_Subscript_L8282_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8317-8342` (`_PyAST_Starred`). -/
def asdl__PyAST_Starred_L8317_fn : CFunc :=
  { name := "_PyAST_Starred", pyFile := "Python/Python-ast.c", lineStart := 8317, lineEnd := 8342,
    params := ["value", "ctx", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Starred")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.seq (.assignField (.var "_p") "ctx" (.var "ctx")) (.ret (.var "_p")))))) }

def asdl__PyAST_Starred_L8317_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_ctx : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Starred_L8317_fn [a_value, a_ctx, a_arena] h).fields h.nextObj "__kind__" = .str "Starred" ∧
    (callCFuncHeap asdl__PyAST_Starred_L8317_fn [a_value, a_ctx, a_arena] h).fields h.nextObj "value" = a_value ∧
    (callCFuncHeap asdl__PyAST_Starred_L8317_fn [a_value, a_ctx, a_arena] h).fields h.nextObj "ctx" = a_ctx ∧
    callCFuncRet asdl__PyAST_Starred_L8317_fn [a_value, a_ctx, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Starred_L8317_thm : asdl__PyAST_Starred_L8317_spec := by
  unfold asdl__PyAST_Starred_L8317_spec asdl__PyAST_Starred_L8317_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8345-8370` (`_PyAST_Name`). -/
def asdl__PyAST_Name_L8345_fn : CFunc :=
  { name := "_PyAST_Name", pyFile := "Python/Python-ast.c", lineStart := 8345, lineEnd := 8370,
    params := ["id", "ctx", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Name")) (.seq (.assignField (.var "_p") "id" (.var "id")) (.seq (.assignField (.var "_p") "ctx" (.var "ctx")) (.ret (.var "_p")))))) }

def asdl__PyAST_Name_L8345_spec : Prop :=
  ∀ (h : CHeap) (a_id : CVal) (a_ctx : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Name_L8345_fn [a_id, a_ctx, a_arena] h).fields h.nextObj "__kind__" = .str "Name" ∧
    (callCFuncHeap asdl__PyAST_Name_L8345_fn [a_id, a_ctx, a_arena] h).fields h.nextObj "id" = a_id ∧
    (callCFuncHeap asdl__PyAST_Name_L8345_fn [a_id, a_ctx, a_arena] h).fields h.nextObj "ctx" = a_ctx ∧
    callCFuncRet asdl__PyAST_Name_L8345_fn [a_id, a_ctx, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Name_L8345_thm : asdl__PyAST_Name_L8345_spec := by
  unfold asdl__PyAST_Name_L8345_spec asdl__PyAST_Name_L8345_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8373-8393` (`_PyAST_List`). -/
def asdl__PyAST_List_L8373_fn : CFunc :=
  { name := "_PyAST_List", pyFile := "Python/Python-ast.c", lineStart := 8373, lineEnd := 8393,
    params := ["elts", "ctx", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "List")) (.seq (.assignField (.var "_p") "elts" (.var "elts")) (.seq (.assignField (.var "_p") "ctx" (.var "ctx")) (.ret (.var "_p")))))) }

def asdl__PyAST_List_L8373_spec : Prop :=
  ∀ (h : CHeap) (a_elts : CVal) (a_ctx : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_List_L8373_fn [a_elts, a_ctx, a_arena] h).fields h.nextObj "__kind__" = .str "List" ∧
    (callCFuncHeap asdl__PyAST_List_L8373_fn [a_elts, a_ctx, a_arena] h).fields h.nextObj "elts" = a_elts ∧
    (callCFuncHeap asdl__PyAST_List_L8373_fn [a_elts, a_ctx, a_arena] h).fields h.nextObj "ctx" = a_ctx ∧
    callCFuncRet asdl__PyAST_List_L8373_fn [a_elts, a_ctx, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_List_L8373_thm : asdl__PyAST_List_L8373_spec := by
  unfold asdl__PyAST_List_L8373_spec asdl__PyAST_List_L8373_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8396-8416` (`_PyAST_Tuple`). -/
def asdl__PyAST_Tuple_L8396_fn : CFunc :=
  { name := "_PyAST_Tuple", pyFile := "Python/Python-ast.c", lineStart := 8396, lineEnd := 8416,
    params := ["elts", "ctx", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Tuple")) (.seq (.assignField (.var "_p") "elts" (.var "elts")) (.seq (.assignField (.var "_p") "ctx" (.var "ctx")) (.ret (.var "_p")))))) }

def asdl__PyAST_Tuple_L8396_spec : Prop :=
  ∀ (h : CHeap) (a_elts : CVal) (a_ctx : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Tuple_L8396_fn [a_elts, a_ctx, a_arena] h).fields h.nextObj "__kind__" = .str "Tuple" ∧
    (callCFuncHeap asdl__PyAST_Tuple_L8396_fn [a_elts, a_ctx, a_arena] h).fields h.nextObj "elts" = a_elts ∧
    (callCFuncHeap asdl__PyAST_Tuple_L8396_fn [a_elts, a_ctx, a_arena] h).fields h.nextObj "ctx" = a_ctx ∧
    callCFuncRet asdl__PyAST_Tuple_L8396_fn [a_elts, a_ctx, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Tuple_L8396_thm : asdl__PyAST_Tuple_L8396_spec := by
  unfold asdl__PyAST_Tuple_L8396_spec asdl__PyAST_Tuple_L8396_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8419-8435` (`_PyAST_Slice`). -/
def asdl__PyAST_Slice_L8419_fn : CFunc :=
  { name := "_PyAST_Slice", pyFile := "Python/Python-ast.c", lineStart := 8419, lineEnd := 8435,
    params := ["lower", "upper", "step", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "Slice")) (.seq (.assignField (.var "_p") "lower" (.var "lower")) (.seq (.assignField (.var "_p") "upper" (.var "upper")) (.seq (.assignField (.var "_p") "step" (.var "step")) (.ret (.var "_p"))))))) }

def asdl__PyAST_Slice_L8419_spec : Prop :=
  ∀ (h : CHeap) (a_lower : CVal) (a_upper : CVal) (a_step : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_Slice_L8419_fn [a_lower, a_upper, a_step, a_arena] h).fields h.nextObj "__kind__" = .str "Slice" ∧
    (callCFuncHeap asdl__PyAST_Slice_L8419_fn [a_lower, a_upper, a_step, a_arena] h).fields h.nextObj "lower" = a_lower ∧
    (callCFuncHeap asdl__PyAST_Slice_L8419_fn [a_lower, a_upper, a_step, a_arena] h).fields h.nextObj "upper" = a_upper ∧
    (callCFuncHeap asdl__PyAST_Slice_L8419_fn [a_lower, a_upper, a_step, a_arena] h).fields h.nextObj "step" = a_step ∧
    callCFuncRet asdl__PyAST_Slice_L8419_fn [a_lower, a_upper, a_step, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_Slice_L8419_thm : asdl__PyAST_Slice_L8419_spec := by
  unfold asdl__PyAST_Slice_L8419_spec asdl__PyAST_Slice_L8419_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8438-8460` (`_PyAST_comprehension`). -/
def asdl__PyAST_comprehension_L8438_fn : CFunc :=
  { name := "_PyAST_comprehension", pyFile := "Python/Python-ast.c", lineStart := 8438, lineEnd := 8460,
    params := ["target", "iter", "ifs", "is_async", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "comprehension")) (.seq (.assignField (.var "_p") "target" (.var "target")) (.seq (.assignField (.var "_p") "iter" (.var "iter")) (.seq (.assignField (.var "_p") "ifs" (.var "ifs")) (.seq (.assignField (.var "_p") "is_async" (.var "is_async")) (.ret (.var "_p")))))))) }

def asdl__PyAST_comprehension_L8438_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_iter : CVal) (a_ifs : CVal) (a_is_async : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_comprehension_L8438_fn [a_target, a_iter, a_ifs, a_is_async, a_arena] h).fields h.nextObj "__kind__" = .str "comprehension" ∧
    (callCFuncHeap asdl__PyAST_comprehension_L8438_fn [a_target, a_iter, a_ifs, a_is_async, a_arena] h).fields h.nextObj "target" = a_target ∧
    (callCFuncHeap asdl__PyAST_comprehension_L8438_fn [a_target, a_iter, a_ifs, a_is_async, a_arena] h).fields h.nextObj "iter" = a_iter ∧
    (callCFuncHeap asdl__PyAST_comprehension_L8438_fn [a_target, a_iter, a_ifs, a_is_async, a_arena] h).fields h.nextObj "ifs" = a_ifs ∧
    (callCFuncHeap asdl__PyAST_comprehension_L8438_fn [a_target, a_iter, a_ifs, a_is_async, a_arena] h).fields h.nextObj "is_async" = a_is_async ∧
    callCFuncRet asdl__PyAST_comprehension_L8438_fn [a_target, a_iter, a_ifs, a_is_async, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_comprehension_L8438_thm : asdl__PyAST_comprehension_L8438_spec := by
  unfold asdl__PyAST_comprehension_L8438_spec asdl__PyAST_comprehension_L8438_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8463-8480` (`_PyAST_ExceptHandler`). -/
def asdl__PyAST_ExceptHandler_L8463_fn : CFunc :=
  { name := "_PyAST_ExceptHandler", pyFile := "Python/Python-ast.c", lineStart := 8463, lineEnd := 8480,
    params := ["type", "name", "body", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "ExceptHandler")) (.seq (.assignField (.var "_p") "type" (.var "type")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.ret (.var "_p"))))))) }

def asdl__PyAST_ExceptHandler_L8463_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (a_body : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_ExceptHandler_L8463_fn [a_type, a_name, a_body, a_arena] h).fields h.nextObj "__kind__" = .str "ExceptHandler" ∧
    (callCFuncHeap asdl__PyAST_ExceptHandler_L8463_fn [a_type, a_name, a_body, a_arena] h).fields h.nextObj "type" = a_type ∧
    (callCFuncHeap asdl__PyAST_ExceptHandler_L8463_fn [a_type, a_name, a_body, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_ExceptHandler_L8463_fn [a_type, a_name, a_body, a_arena] h).fields h.nextObj "body" = a_body ∧
    callCFuncRet asdl__PyAST_ExceptHandler_L8463_fn [a_type, a_name, a_body, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_ExceptHandler_L8463_thm : asdl__PyAST_ExceptHandler_L8463_spec := by
  unfold asdl__PyAST_ExceptHandler_L8463_spec asdl__PyAST_ExceptHandler_L8463_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8483-8500` (`_PyAST_arguments`). -/
def asdl__PyAST_arguments_L8483_fn : CFunc :=
  { name := "_PyAST_arguments", pyFile := "Python/Python-ast.c", lineStart := 8483, lineEnd := 8500,
    params := ["posonlyargs", "args", "vararg", "kwonlyargs", "kw_defaults", "kwarg", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "arguments")) (.seq (.assignField (.var "_p") "posonlyargs" (.var "posonlyargs")) (.seq (.assignField (.var "_p") "args" (.var "args")) (.seq (.assignField (.var "_p") "vararg" (.var "vararg")) (.seq (.assignField (.var "_p") "kwonlyargs" (.var "kwonlyargs")) (.seq (.assignField (.var "_p") "kw_defaults" (.var "kw_defaults")) (.seq (.assignField (.var "_p") "kwarg" (.var "kwarg")) (.ret (.var "_p")))))))))) }

def asdl__PyAST_arguments_L8483_spec : Prop :=
  ∀ (h : CHeap) (a_posonlyargs : CVal) (a_args : CVal) (a_vararg : CVal) (a_kwonlyargs : CVal) (a_kw_defaults : CVal) (a_kwarg : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "__kind__" = .str "arguments" ∧
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "posonlyargs" = a_posonlyargs ∧
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "args" = a_args ∧
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "vararg" = a_vararg ∧
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "kwonlyargs" = a_kwonlyargs ∧
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "kw_defaults" = a_kw_defaults ∧
    (callCFuncHeap asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h).fields h.nextObj "kwarg" = a_kwarg ∧
    callCFuncRet asdl__PyAST_arguments_L8483_fn [a_posonlyargs, a_args, a_vararg, a_kwonlyargs, a_kw_defaults, a_kwarg, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_arguments_L8483_thm : asdl__PyAST_arguments_L8483_spec := by
  unfold asdl__PyAST_arguments_L8483_spec asdl__PyAST_arguments_L8483_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8503-8523` (`_PyAST_arg`). -/
def asdl__PyAST_arg_L8503_fn : CFunc :=
  { name := "_PyAST_arg", pyFile := "Python/Python-ast.c", lineStart := 8503, lineEnd := 8523,
    params := ["arg", "annotation", "type_comment", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "arg")) (.seq (.assignField (.var "_p") "arg" (.var "arg")) (.seq (.assignField (.var "_p") "annotation" (.var "annotation")) (.seq (.assignField (.var "_p") "type_comment" (.var "type_comment")) (.ret (.var "_p"))))))) }

def asdl__PyAST_arg_L8503_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_annotation : CVal) (a_type_comment : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_arg_L8503_fn [a_arg, a_annotation, a_type_comment, a_arena] h).fields h.nextObj "__kind__" = .str "arg" ∧
    (callCFuncHeap asdl__PyAST_arg_L8503_fn [a_arg, a_annotation, a_type_comment, a_arena] h).fields h.nextObj "arg" = a_arg ∧
    (callCFuncHeap asdl__PyAST_arg_L8503_fn [a_arg, a_annotation, a_type_comment, a_arena] h).fields h.nextObj "annotation" = a_annotation ∧
    (callCFuncHeap asdl__PyAST_arg_L8503_fn [a_arg, a_annotation, a_type_comment, a_arena] h).fields h.nextObj "type_comment" = a_type_comment ∧
    callCFuncRet asdl__PyAST_arg_L8503_fn [a_arg, a_annotation, a_type_comment, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_arg_L8503_thm : asdl__PyAST_arg_L8503_spec := by
  unfold asdl__PyAST_arg_L8503_spec asdl__PyAST_arg_L8503_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8526-8545` (`_PyAST_keyword`). -/
def asdl__PyAST_keyword_L8526_fn : CFunc :=
  { name := "_PyAST_keyword", pyFile := "Python/Python-ast.c", lineStart := 8526, lineEnd := 8545,
    params := ["arg", "value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "keyword")) (.seq (.assignField (.var "_p") "arg" (.var "arg")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p")))))) }

def asdl__PyAST_keyword_L8526_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_keyword_L8526_fn [a_arg, a_value, a_arena] h).fields h.nextObj "__kind__" = .str "keyword" ∧
    (callCFuncHeap asdl__PyAST_keyword_L8526_fn [a_arg, a_value, a_arena] h).fields h.nextObj "arg" = a_arg ∧
    (callCFuncHeap asdl__PyAST_keyword_L8526_fn [a_arg, a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_keyword_L8526_fn [a_arg, a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_keyword_L8526_thm : asdl__PyAST_keyword_L8526_spec := by
  unfold asdl__PyAST_keyword_L8526_spec asdl__PyAST_keyword_L8526_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8548-8567` (`_PyAST_alias`). -/
def asdl__PyAST_alias_L8548_fn : CFunc :=
  { name := "_PyAST_alias", pyFile := "Python/Python-ast.c", lineStart := 8548, lineEnd := 8567,
    params := ["name", "asname", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "alias")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "asname" (.var "asname")) (.ret (.var "_p")))))) }

def asdl__PyAST_alias_L8548_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_asname : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_alias_L8548_fn [a_name, a_asname, a_arena] h).fields h.nextObj "__kind__" = .str "alias" ∧
    (callCFuncHeap asdl__PyAST_alias_L8548_fn [a_name, a_asname, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_alias_L8548_fn [a_name, a_asname, a_arena] h).fields h.nextObj "asname" = a_asname ∧
    callCFuncRet asdl__PyAST_alias_L8548_fn [a_name, a_asname, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_alias_L8548_thm : asdl__PyAST_alias_L8548_spec := by
  unfold asdl__PyAST_alias_L8548_spec asdl__PyAST_alias_L8548_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8570-8584` (`_PyAST_withitem`). -/
def asdl__PyAST_withitem_L8570_fn : CFunc :=
  { name := "_PyAST_withitem", pyFile := "Python/Python-ast.c", lineStart := 8570, lineEnd := 8584,
    params := ["context_expr", "optional_vars", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "withitem")) (.seq (.assignField (.var "_p") "context_expr" (.var "context_expr")) (.seq (.assignField (.var "_p") "optional_vars" (.var "optional_vars")) (.ret (.var "_p")))))) }

def asdl__PyAST_withitem_L8570_spec : Prop :=
  ∀ (h : CHeap) (a_context_expr : CVal) (a_optional_vars : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_withitem_L8570_fn [a_context_expr, a_optional_vars, a_arena] h).fields h.nextObj "__kind__" = .str "withitem" ∧
    (callCFuncHeap asdl__PyAST_withitem_L8570_fn [a_context_expr, a_optional_vars, a_arena] h).fields h.nextObj "context_expr" = a_context_expr ∧
    (callCFuncHeap asdl__PyAST_withitem_L8570_fn [a_context_expr, a_optional_vars, a_arena] h).fields h.nextObj "optional_vars" = a_optional_vars ∧
    callCFuncRet asdl__PyAST_withitem_L8570_fn [a_context_expr, a_optional_vars, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_withitem_L8570_thm : asdl__PyAST_withitem_L8570_spec := by
  unfold asdl__PyAST_withitem_L8570_spec asdl__PyAST_withitem_L8570_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8587-8603` (`_PyAST_match_case`). -/
def asdl__PyAST_match_case_L8587_fn : CFunc :=
  { name := "_PyAST_match_case", pyFile := "Python/Python-ast.c", lineStart := 8587, lineEnd := 8603,
    params := ["pattern", "guard", "body", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "match_case")) (.seq (.assignField (.var "_p") "pattern" (.var "pattern")) (.seq (.assignField (.var "_p") "guard" (.var "guard")) (.seq (.assignField (.var "_p") "body" (.var "body")) (.ret (.var "_p"))))))) }

def asdl__PyAST_match_case_L8587_spec : Prop :=
  ∀ (h : CHeap) (a_pattern : CVal) (a_guard : CVal) (a_body : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_match_case_L8587_fn [a_pattern, a_guard, a_body, a_arena] h).fields h.nextObj "__kind__" = .str "match_case" ∧
    (callCFuncHeap asdl__PyAST_match_case_L8587_fn [a_pattern, a_guard, a_body, a_arena] h).fields h.nextObj "pattern" = a_pattern ∧
    (callCFuncHeap asdl__PyAST_match_case_L8587_fn [a_pattern, a_guard, a_body, a_arena] h).fields h.nextObj "guard" = a_guard ∧
    (callCFuncHeap asdl__PyAST_match_case_L8587_fn [a_pattern, a_guard, a_body, a_arena] h).fields h.nextObj "body" = a_body ∧
    callCFuncRet asdl__PyAST_match_case_L8587_fn [a_pattern, a_guard, a_body, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_match_case_L8587_thm : asdl__PyAST_match_case_L8587_spec := by
  unfold asdl__PyAST_match_case_L8587_spec asdl__PyAST_match_case_L8587_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8606-8625` (`_PyAST_MatchValue`). -/
def asdl__PyAST_MatchValue_L8606_fn : CFunc :=
  { name := "_PyAST_MatchValue", pyFile := "Python/Python-ast.c", lineStart := 8606, lineEnd := 8625,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchValue")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_MatchValue_L8606_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchValue_L8606_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "MatchValue" ∧
    (callCFuncHeap asdl__PyAST_MatchValue_L8606_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_MatchValue_L8606_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchValue_L8606_thm : asdl__PyAST_MatchValue_L8606_spec := by
  unfold asdl__PyAST_MatchValue_L8606_spec asdl__PyAST_MatchValue_L8606_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8628-8647` (`_PyAST_MatchSingleton`). -/
def asdl__PyAST_MatchSingleton_L8628_fn : CFunc :=
  { name := "_PyAST_MatchSingleton", pyFile := "Python/Python-ast.c", lineStart := 8628, lineEnd := 8647,
    params := ["value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchSingleton")) (.seq (.assignField (.var "_p") "value" (.var "value")) (.ret (.var "_p"))))) }

def asdl__PyAST_MatchSingleton_L8628_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchSingleton_L8628_fn [a_value, a_arena] h).fields h.nextObj "__kind__" = .str "MatchSingleton" ∧
    (callCFuncHeap asdl__PyAST_MatchSingleton_L8628_fn [a_value, a_arena] h).fields h.nextObj "value" = a_value ∧
    callCFuncRet asdl__PyAST_MatchSingleton_L8628_fn [a_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchSingleton_L8628_thm : asdl__PyAST_MatchSingleton_L8628_spec := by
  unfold asdl__PyAST_MatchSingleton_L8628_spec asdl__PyAST_MatchSingleton_L8628_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8650-8664` (`_PyAST_MatchSequence`). -/
def asdl__PyAST_MatchSequence_L8650_fn : CFunc :=
  { name := "_PyAST_MatchSequence", pyFile := "Python/Python-ast.c", lineStart := 8650, lineEnd := 8664,
    params := ["patterns", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchSequence")) (.seq (.assignField (.var "_p") "patterns" (.var "patterns")) (.ret (.var "_p"))))) }

def asdl__PyAST_MatchSequence_L8650_spec : Prop :=
  ∀ (h : CHeap) (a_patterns : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchSequence_L8650_fn [a_patterns, a_arena] h).fields h.nextObj "__kind__" = .str "MatchSequence" ∧
    (callCFuncHeap asdl__PyAST_MatchSequence_L8650_fn [a_patterns, a_arena] h).fields h.nextObj "patterns" = a_patterns ∧
    callCFuncRet asdl__PyAST_MatchSequence_L8650_fn [a_patterns, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchSequence_L8650_thm : asdl__PyAST_MatchSequence_L8650_spec := by
  unfold asdl__PyAST_MatchSequence_L8650_spec asdl__PyAST_MatchSequence_L8650_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8667-8684` (`_PyAST_MatchMapping`). -/
def asdl__PyAST_MatchMapping_L8667_fn : CFunc :=
  { name := "_PyAST_MatchMapping", pyFile := "Python/Python-ast.c", lineStart := 8667, lineEnd := 8684,
    params := ["keys", "patterns", "rest", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchMapping")) (.seq (.assignField (.var "_p") "keys" (.var "keys")) (.seq (.assignField (.var "_p") "patterns" (.var "patterns")) (.seq (.assignField (.var "_p") "rest" (.var "rest")) (.ret (.var "_p"))))))) }

def asdl__PyAST_MatchMapping_L8667_spec : Prop :=
  ∀ (h : CHeap) (a_keys : CVal) (a_patterns : CVal) (a_rest : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchMapping_L8667_fn [a_keys, a_patterns, a_rest, a_arena] h).fields h.nextObj "__kind__" = .str "MatchMapping" ∧
    (callCFuncHeap asdl__PyAST_MatchMapping_L8667_fn [a_keys, a_patterns, a_rest, a_arena] h).fields h.nextObj "keys" = a_keys ∧
    (callCFuncHeap asdl__PyAST_MatchMapping_L8667_fn [a_keys, a_patterns, a_rest, a_arena] h).fields h.nextObj "patterns" = a_patterns ∧
    (callCFuncHeap asdl__PyAST_MatchMapping_L8667_fn [a_keys, a_patterns, a_rest, a_arena] h).fields h.nextObj "rest" = a_rest ∧
    callCFuncRet asdl__PyAST_MatchMapping_L8667_fn [a_keys, a_patterns, a_rest, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchMapping_L8667_thm : asdl__PyAST_MatchMapping_L8667_spec := by
  unfold asdl__PyAST_MatchMapping_L8667_spec asdl__PyAST_MatchMapping_L8667_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8687-8711` (`_PyAST_MatchClass`). -/
def asdl__PyAST_MatchClass_L8687_fn : CFunc :=
  { name := "_PyAST_MatchClass", pyFile := "Python/Python-ast.c", lineStart := 8687, lineEnd := 8711,
    params := ["cls", "patterns", "kwd_attrs", "kwd_patterns", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchClass")) (.seq (.assignField (.var "_p") "cls" (.var "cls")) (.seq (.assignField (.var "_p") "patterns" (.var "patterns")) (.seq (.assignField (.var "_p") "kwd_attrs" (.var "kwd_attrs")) (.seq (.assignField (.var "_p") "kwd_patterns" (.var "kwd_patterns")) (.ret (.var "_p")))))))) }

def asdl__PyAST_MatchClass_L8687_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_patterns : CVal) (a_kwd_attrs : CVal) (a_kwd_patterns : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchClass_L8687_fn [a_cls, a_patterns, a_kwd_attrs, a_kwd_patterns, a_arena] h).fields h.nextObj "__kind__" = .str "MatchClass" ∧
    (callCFuncHeap asdl__PyAST_MatchClass_L8687_fn [a_cls, a_patterns, a_kwd_attrs, a_kwd_patterns, a_arena] h).fields h.nextObj "cls" = a_cls ∧
    (callCFuncHeap asdl__PyAST_MatchClass_L8687_fn [a_cls, a_patterns, a_kwd_attrs, a_kwd_patterns, a_arena] h).fields h.nextObj "patterns" = a_patterns ∧
    (callCFuncHeap asdl__PyAST_MatchClass_L8687_fn [a_cls, a_patterns, a_kwd_attrs, a_kwd_patterns, a_arena] h).fields h.nextObj "kwd_attrs" = a_kwd_attrs ∧
    (callCFuncHeap asdl__PyAST_MatchClass_L8687_fn [a_cls, a_patterns, a_kwd_attrs, a_kwd_patterns, a_arena] h).fields h.nextObj "kwd_patterns" = a_kwd_patterns ∧
    callCFuncRet asdl__PyAST_MatchClass_L8687_fn [a_cls, a_patterns, a_kwd_attrs, a_kwd_patterns, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchClass_L8687_thm : asdl__PyAST_MatchClass_L8687_spec := by
  unfold asdl__PyAST_MatchClass_L8687_spec asdl__PyAST_MatchClass_L8687_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8714-8728` (`_PyAST_MatchStar`). -/
def asdl__PyAST_MatchStar_L8714_fn : CFunc :=
  { name := "_PyAST_MatchStar", pyFile := "Python/Python-ast.c", lineStart := 8714, lineEnd := 8728,
    params := ["name", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchStar")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.ret (.var "_p"))))) }

def asdl__PyAST_MatchStar_L8714_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchStar_L8714_fn [a_name, a_arena] h).fields h.nextObj "__kind__" = .str "MatchStar" ∧
    (callCFuncHeap asdl__PyAST_MatchStar_L8714_fn [a_name, a_arena] h).fields h.nextObj "name" = a_name ∧
    callCFuncRet asdl__PyAST_MatchStar_L8714_fn [a_name, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchStar_L8714_thm : asdl__PyAST_MatchStar_L8714_spec := by
  unfold asdl__PyAST_MatchStar_L8714_spec asdl__PyAST_MatchStar_L8714_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8731-8746` (`_PyAST_MatchAs`). -/
def asdl__PyAST_MatchAs_L8731_fn : CFunc :=
  { name := "_PyAST_MatchAs", pyFile := "Python/Python-ast.c", lineStart := 8731, lineEnd := 8746,
    params := ["pattern", "name", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchAs")) (.seq (.assignField (.var "_p") "pattern" (.var "pattern")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.ret (.var "_p")))))) }

def asdl__PyAST_MatchAs_L8731_spec : Prop :=
  ∀ (h : CHeap) (a_pattern : CVal) (a_name : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchAs_L8731_fn [a_pattern, a_name, a_arena] h).fields h.nextObj "__kind__" = .str "MatchAs" ∧
    (callCFuncHeap asdl__PyAST_MatchAs_L8731_fn [a_pattern, a_name, a_arena] h).fields h.nextObj "pattern" = a_pattern ∧
    (callCFuncHeap asdl__PyAST_MatchAs_L8731_fn [a_pattern, a_name, a_arena] h).fields h.nextObj "name" = a_name ∧
    callCFuncRet asdl__PyAST_MatchAs_L8731_fn [a_pattern, a_name, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchAs_L8731_thm : asdl__PyAST_MatchAs_L8731_spec := by
  unfold asdl__PyAST_MatchAs_L8731_spec asdl__PyAST_MatchAs_L8731_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8749-8763` (`_PyAST_MatchOr`). -/
def asdl__PyAST_MatchOr_L8749_fn : CFunc :=
  { name := "_PyAST_MatchOr", pyFile := "Python/Python-ast.c", lineStart := 8749, lineEnd := 8763,
    params := ["patterns", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "MatchOr")) (.seq (.assignField (.var "_p") "patterns" (.var "patterns")) (.ret (.var "_p"))))) }

def asdl__PyAST_MatchOr_L8749_spec : Prop :=
  ∀ (h : CHeap) (a_patterns : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_MatchOr_L8749_fn [a_patterns, a_arena] h).fields h.nextObj "__kind__" = .str "MatchOr" ∧
    (callCFuncHeap asdl__PyAST_MatchOr_L8749_fn [a_patterns, a_arena] h).fields h.nextObj "patterns" = a_patterns ∧
    callCFuncRet asdl__PyAST_MatchOr_L8749_fn [a_patterns, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_MatchOr_L8749_thm : asdl__PyAST_MatchOr_L8749_spec := by
  unfold asdl__PyAST_MatchOr_L8749_spec asdl__PyAST_MatchOr_L8749_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8766-8781` (`_PyAST_TypeIgnore`). -/
def asdl__PyAST_TypeIgnore_L8766_fn : CFunc :=
  { name := "_PyAST_TypeIgnore", pyFile := "Python/Python-ast.c", lineStart := 8766, lineEnd := 8781,
    params := ["lineno", "tag", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "TypeIgnore")) (.seq (.assignField (.var "_p") "lineno" (.var "lineno")) (.seq (.assignField (.var "_p") "tag" (.var "tag")) (.ret (.var "_p")))))) }

def asdl__PyAST_TypeIgnore_L8766_spec : Prop :=
  ∀ (h : CHeap) (a_lineno : CVal) (a_tag : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_TypeIgnore_L8766_fn [a_lineno, a_tag, a_arena] h).fields h.nextObj "__kind__" = .str "TypeIgnore" ∧
    (callCFuncHeap asdl__PyAST_TypeIgnore_L8766_fn [a_lineno, a_tag, a_arena] h).fields h.nextObj "lineno" = a_lineno ∧
    (callCFuncHeap asdl__PyAST_TypeIgnore_L8766_fn [a_lineno, a_tag, a_arena] h).fields h.nextObj "tag" = a_tag ∧
    callCFuncRet asdl__PyAST_TypeIgnore_L8766_fn [a_lineno, a_tag, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_TypeIgnore_L8766_thm : asdl__PyAST_TypeIgnore_L8766_spec := by
  unfold asdl__PyAST_TypeIgnore_L8766_spec asdl__PyAST_TypeIgnore_L8766_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8784-8806` (`_PyAST_TypeVar`). -/
def asdl__PyAST_TypeVar_L8784_fn : CFunc :=
  { name := "_PyAST_TypeVar", pyFile := "Python/Python-ast.c", lineStart := 8784, lineEnd := 8806,
    params := ["name", "bound", "default_value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "TypeVar")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "bound" (.var "bound")) (.seq (.assignField (.var "_p") "default_value" (.var "default_value")) (.ret (.var "_p"))))))) }

def asdl__PyAST_TypeVar_L8784_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_bound : CVal) (a_default_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_TypeVar_L8784_fn [a_name, a_bound, a_default_value, a_arena] h).fields h.nextObj "__kind__" = .str "TypeVar" ∧
    (callCFuncHeap asdl__PyAST_TypeVar_L8784_fn [a_name, a_bound, a_default_value, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_TypeVar_L8784_fn [a_name, a_bound, a_default_value, a_arena] h).fields h.nextObj "bound" = a_bound ∧
    (callCFuncHeap asdl__PyAST_TypeVar_L8784_fn [a_name, a_bound, a_default_value, a_arena] h).fields h.nextObj "default_value" = a_default_value ∧
    callCFuncRet asdl__PyAST_TypeVar_L8784_fn [a_name, a_bound, a_default_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_TypeVar_L8784_thm : asdl__PyAST_TypeVar_L8784_spec := by
  unfold asdl__PyAST_TypeVar_L8784_spec asdl__PyAST_TypeVar_L8784_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8809-8829` (`_PyAST_ParamSpec`). -/
def asdl__PyAST_ParamSpec_L8809_fn : CFunc :=
  { name := "_PyAST_ParamSpec", pyFile := "Python/Python-ast.c", lineStart := 8809, lineEnd := 8829,
    params := ["name", "default_value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "ParamSpec")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "default_value" (.var "default_value")) (.ret (.var "_p")))))) }

def asdl__PyAST_ParamSpec_L8809_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_default_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_ParamSpec_L8809_fn [a_name, a_default_value, a_arena] h).fields h.nextObj "__kind__" = .str "ParamSpec" ∧
    (callCFuncHeap asdl__PyAST_ParamSpec_L8809_fn [a_name, a_default_value, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_ParamSpec_L8809_fn [a_name, a_default_value, a_arena] h).fields h.nextObj "default_value" = a_default_value ∧
    callCFuncRet asdl__PyAST_ParamSpec_L8809_fn [a_name, a_default_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_ParamSpec_L8809_thm : asdl__PyAST_ParamSpec_L8809_spec := by
  unfold asdl__PyAST_ParamSpec_L8809_spec asdl__PyAST_ParamSpec_L8809_fn
  c_wp

/-- ASDL constructor mirror of `Python/Python-ast.c:8832-8853` (`_PyAST_TypeVarTuple`). -/
def asdl__PyAST_TypeVarTuple_L8832_fn : CFunc :=
  { name := "_PyAST_TypeVarTuple", pyFile := "Python/Python-ast.c", lineStart := 8832, lineEnd := 8853,
    params := ["name", "default_value", "arena"], body := (.seq (.callAssign "_p" "_PyArena_Malloc" [(.var "arena")]) (.seq (.assignField (.var "_p") "__kind__" (.str "TypeVarTuple")) (.seq (.assignField (.var "_p") "name" (.var "name")) (.seq (.assignField (.var "_p") "default_value" (.var "default_value")) (.ret (.var "_p")))))) }

def asdl__PyAST_TypeVarTuple_L8832_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_default_value : CVal) (a_arena : CVal),
    (callCFuncHeap asdl__PyAST_TypeVarTuple_L8832_fn [a_name, a_default_value, a_arena] h).fields h.nextObj "__kind__" = .str "TypeVarTuple" ∧
    (callCFuncHeap asdl__PyAST_TypeVarTuple_L8832_fn [a_name, a_default_value, a_arena] h).fields h.nextObj "name" = a_name ∧
    (callCFuncHeap asdl__PyAST_TypeVarTuple_L8832_fn [a_name, a_default_value, a_arena] h).fields h.nextObj "default_value" = a_default_value ∧
    callCFuncRet asdl__PyAST_TypeVarTuple_L8832_fn [a_name, a_default_value, a_arena] h = .ptr h.nextObj

theorem asdl__PyAST_TypeVarTuple_L8832_thm : asdl__PyAST_TypeVarTuple_L8832_spec := by
  unfold asdl__PyAST_TypeVarTuple_L8832_spec asdl__PyAST_TypeVarTuple_L8832_fn
  c_wp

def entries : List Entry := [
  { id := "c-wp-Python-Python-ast-c-PyAST-Module-L6996"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Module"]
    statement := "_PyAST_Module allocates an ASDL Module node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:6996-7007"
    status := .proven
    prop := ``asdl__PyAST_Module_L6996_spec
    thm := some ``asdl__PyAST_Module_L6996_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Interactive-L7010"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Interactive"]
    statement := "_PyAST_Interactive allocates an ASDL Interactive node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7010-7019"
    status := .proven
    prop := ``asdl__PyAST_Interactive_L7010_spec
    thm := some ``asdl__PyAST_Interactive_L7010_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Expression-L7022"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Expression"]
    statement := "_PyAST_Expression allocates an ASDL Expression node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7022-7036"
    status := .proven
    prop := ``asdl__PyAST_Expression_L7022_spec
    thm := some ``asdl__PyAST_Expression_L7022_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-FunctionType-L7039"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_FunctionType"]
    statement := "_PyAST_FunctionType allocates an ASDL FunctionType node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7039-7054"
    status := .proven
    prop := ``asdl__PyAST_FunctionType_L7039_spec
    thm := some ``asdl__PyAST_FunctionType_L7039_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-FunctionDef-L7057"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_FunctionDef"]
    statement := "_PyAST_FunctionDef allocates an ASDL FunctionDef node and preserves all 6 field(s)"
    source := "Python/Python-ast.c:7057-7090"
    status := .proven
    prop := ``asdl__PyAST_FunctionDef_L7057_spec
    thm := some ``asdl__PyAST_FunctionDef_L7057_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-AsyncFunctionDef-L7093"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_AsyncFunctionDef"]
    statement := "_PyAST_AsyncFunctionDef allocates an ASDL AsyncFunctionDef node and preserves all 6 field(s)"
    source := "Python/Python-ast.c:7093-7126"
    status := .proven
    prop := ``asdl__PyAST_AsyncFunctionDef_L7093_spec
    thm := some ``asdl__PyAST_AsyncFunctionDef_L7093_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-ClassDef-L7129"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_ClassDef"]
    statement := "_PyAST_ClassDef allocates an ASDL ClassDef node and preserves all 6 field(s)"
    source := "Python/Python-ast.c:7129-7155"
    status := .proven
    prop := ``asdl__PyAST_ClassDef_L7129_spec
    thm := some ``asdl__PyAST_ClassDef_L7129_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Return-L7158"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Return"]
    statement := "_PyAST_Return allocates an ASDL Return node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7158-7172"
    status := .proven
    prop := ``asdl__PyAST_Return_L7158_spec
    thm := some ``asdl__PyAST_Return_L7158_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Delete-L7175"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Delete"]
    statement := "_PyAST_Delete allocates an ASDL Delete node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7175-7189"
    status := .proven
    prop := ``asdl__PyAST_Delete_L7175_spec
    thm := some ``asdl__PyAST_Delete_L7175_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Assign-L7192"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Assign"]
    statement := "_PyAST_Assign allocates an ASDL Assign node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7192-7214"
    status := .proven
    prop := ``asdl__PyAST_Assign_L7192_spec
    thm := some ``asdl__PyAST_Assign_L7192_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-TypeAlias-L7217"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_TypeAlias"]
    statement := "_PyAST_TypeAlias allocates an ASDL TypeAlias node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7217-7244"
    status := .proven
    prop := ``asdl__PyAST_TypeAlias_L7217_spec
    thm := some ``asdl__PyAST_TypeAlias_L7217_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-AugAssign-L7247"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_AugAssign"]
    statement := "_PyAST_AugAssign allocates an ASDL AugAssign node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7247-7278"
    status := .proven
    prop := ``asdl__PyAST_AugAssign_L7247_spec
    thm := some ``asdl__PyAST_AugAssign_L7247_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-AnnAssign-L7281"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_AnnAssign"]
    statement := "_PyAST_AnnAssign allocates an ASDL AnnAssign node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:7281-7309"
    status := .proven
    prop := ``asdl__PyAST_AnnAssign_L7281_spec
    thm := some ``asdl__PyAST_AnnAssign_L7281_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-For-L7312"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_For"]
    statement := "_PyAST_For allocates an ASDL For node and preserves all 5 field(s)"
    source := "Python/Python-ast.c:7312-7341"
    status := .proven
    prop := ``asdl__PyAST_For_L7312_spec
    thm := some ``asdl__PyAST_For_L7312_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-AsyncFor-L7344"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_AsyncFor"]
    statement := "_PyAST_AsyncFor allocates an ASDL AsyncFor node and preserves all 5 field(s)"
    source := "Python/Python-ast.c:7344-7373"
    status := .proven
    prop := ``asdl__PyAST_AsyncFor_L7344_spec
    thm := some ``asdl__PyAST_AsyncFor_L7344_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-While-L7376"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_While"]
    statement := "_PyAST_While allocates an ASDL While node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7376-7398"
    status := .proven
    prop := ``asdl__PyAST_While_L7376_spec
    thm := some ``asdl__PyAST_While_L7376_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-If-L7401"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_If"]
    statement := "_PyAST_If allocates an ASDL If node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7401-7423"
    status := .proven
    prop := ``asdl__PyAST_If_L7401_spec
    thm := some ``asdl__PyAST_If_L7401_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-With-L7426"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_With"]
    statement := "_PyAST_With allocates an ASDL With node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7426-7443"
    status := .proven
    prop := ``asdl__PyAST_With_L7426_spec
    thm := some ``asdl__PyAST_With_L7426_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-AsyncWith-L7446"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_AsyncWith"]
    statement := "_PyAST_AsyncWith allocates an ASDL AsyncWith node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7446-7463"
    status := .proven
    prop := ``asdl__PyAST_AsyncWith_L7446_spec
    thm := some ``asdl__PyAST_AsyncWith_L7446_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Match-L7466"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Match"]
    statement := "_PyAST_Match allocates an ASDL Match node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7466-7486"
    status := .proven
    prop := ``asdl__PyAST_Match_L7466_spec
    thm := some ``asdl__PyAST_Match_L7466_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Raise-L7489"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Raise"]
    statement := "_PyAST_Raise allocates an ASDL Raise node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7489-7504"
    status := .proven
    prop := ``asdl__PyAST_Raise_L7489_spec
    thm := some ``asdl__PyAST_Raise_L7489_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Try-L7507"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Try"]
    statement := "_PyAST_Try allocates an ASDL Try node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:7507-7525"
    status := .proven
    prop := ``asdl__PyAST_Try_L7507_spec
    thm := some ``asdl__PyAST_Try_L7507_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-TryStar-L7528"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_TryStar"]
    statement := "_PyAST_TryStar allocates an ASDL TryStar node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:7528-7547"
    status := .proven
    prop := ``asdl__PyAST_TryStar_L7528_spec
    thm := some ``asdl__PyAST_TryStar_L7528_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Assert-L7550"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Assert"]
    statement := "_PyAST_Assert allocates an ASDL Assert node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7550-7570"
    status := .proven
    prop := ``asdl__PyAST_Assert_L7550_spec
    thm := some ``asdl__PyAST_Assert_L7550_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Import-L7573"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Import"]
    statement := "_PyAST_Import allocates an ASDL Import node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7573-7588"
    status := .proven
    prop := ``asdl__PyAST_Import_L7573_spec
    thm := some ``asdl__PyAST_Import_L7573_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-ImportFrom-L7591"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_ImportFrom"]
    statement := "_PyAST_ImportFrom allocates an ASDL ImportFrom node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:7591-7609"
    status := .proven
    prop := ``asdl__PyAST_ImportFrom_L7591_spec
    thm := some ``asdl__PyAST_ImportFrom_L7591_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Global-L7612"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Global"]
    statement := "_PyAST_Global allocates an ASDL Global node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7612-7626"
    status := .proven
    prop := ``asdl__PyAST_Global_L7612_spec
    thm := some ``asdl__PyAST_Global_L7612_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Nonlocal-L7629"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Nonlocal"]
    statement := "_PyAST_Nonlocal allocates an ASDL Nonlocal node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7629-7643"
    status := .proven
    prop := ``asdl__PyAST_Nonlocal_L7629_spec
    thm := some ``asdl__PyAST_Nonlocal_L7629_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Expr-L7646"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Expr"]
    statement := "_PyAST_Expr allocates an ASDL Expr node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7646-7665"
    status := .proven
    prop := ``asdl__PyAST_Expr_L7646_spec
    thm := some ``asdl__PyAST_Expr_L7646_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Pass-L7668"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Pass"]
    statement := "_PyAST_Pass allocates an ASDL Pass node and preserves all 0 field(s)"
    source := "Python/Python-ast.c:7668-7681"
    status := .proven
    prop := ``asdl__PyAST_Pass_L7668_spec
    thm := some ``asdl__PyAST_Pass_L7668_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Break-L7684"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Break"]
    statement := "_PyAST_Break allocates an ASDL Break node and preserves all 0 field(s)"
    source := "Python/Python-ast.c:7684-7697"
    status := .proven
    prop := ``asdl__PyAST_Break_L7684_spec
    thm := some ``asdl__PyAST_Break_L7684_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Continue-L7700"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Continue"]
    statement := "_PyAST_Continue allocates an ASDL Continue node and preserves all 0 field(s)"
    source := "Python/Python-ast.c:7700-7713"
    status := .proven
    prop := ``asdl__PyAST_Continue_L7700_spec
    thm := some ``asdl__PyAST_Continue_L7700_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-BoolOp-L7716"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_BoolOp"]
    statement := "_PyAST_BoolOp allocates an ASDL BoolOp node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7716-7736"
    status := .proven
    prop := ``asdl__PyAST_BoolOp_L7716_spec
    thm := some ``asdl__PyAST_BoolOp_L7716_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-NamedExpr-L7739"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_NamedExpr"]
    statement := "_PyAST_NamedExpr allocates an ASDL NamedExpr node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7739-7764"
    status := .proven
    prop := ``asdl__PyAST_NamedExpr_L7739_spec
    thm := some ``asdl__PyAST_NamedExpr_L7739_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-BinOp-L7767"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_BinOp"]
    statement := "_PyAST_BinOp allocates an ASDL BinOp node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7767-7798"
    status := .proven
    prop := ``asdl__PyAST_BinOp_L7767_spec
    thm := some ``asdl__PyAST_BinOp_L7767_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-UnaryOp-L7801"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_UnaryOp"]
    statement := "_PyAST_UnaryOp allocates an ASDL UnaryOp node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7801-7826"
    status := .proven
    prop := ``asdl__PyAST_UnaryOp_L7801_spec
    thm := some ``asdl__PyAST_UnaryOp_L7801_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Lambda-L7829"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Lambda"]
    statement := "_PyAST_Lambda allocates an ASDL Lambda node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7829-7854"
    status := .proven
    prop := ``asdl__PyAST_Lambda_L7829_spec
    thm := some ``asdl__PyAST_Lambda_L7829_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-IfExp-L7857"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_IfExp"]
    statement := "_PyAST_IfExp allocates an ASDL IfExp node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7857-7888"
    status := .proven
    prop := ``asdl__PyAST_IfExp_L7857_spec
    thm := some ``asdl__PyAST_IfExp_L7857_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Dict-L7891"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Dict"]
    statement := "_PyAST_Dict allocates an ASDL Dict node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7891-7906"
    status := .proven
    prop := ``asdl__PyAST_Dict_L7891_spec
    thm := some ``asdl__PyAST_Dict_L7891_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Set-L7909"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Set"]
    statement := "_PyAST_Set allocates an ASDL Set node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:7909-7923"
    status := .proven
    prop := ``asdl__PyAST_Set_L7909_spec
    thm := some ``asdl__PyAST_Set_L7909_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-ListComp-L7926"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_ListComp"]
    statement := "_PyAST_ListComp allocates an ASDL ListComp node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7926-7947"
    status := .proven
    prop := ``asdl__PyAST_ListComp_L7926_spec
    thm := some ``asdl__PyAST_ListComp_L7926_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-SetComp-L7950"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_SetComp"]
    statement := "_PyAST_SetComp allocates an ASDL SetComp node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7950-7971"
    status := .proven
    prop := ``asdl__PyAST_SetComp_L7950_spec
    thm := some ``asdl__PyAST_SetComp_L7950_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-DictComp-L7974"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_DictComp"]
    statement := "_PyAST_DictComp allocates an ASDL DictComp node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:7974-7996"
    status := .proven
    prop := ``asdl__PyAST_DictComp_L7974_spec
    thm := some ``asdl__PyAST_DictComp_L7974_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-GeneratorExp-L7999"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_GeneratorExp"]
    statement := "_PyAST_GeneratorExp allocates an ASDL GeneratorExp node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:7999-8020"
    status := .proven
    prop := ``asdl__PyAST_GeneratorExp_L7999_spec
    thm := some ``asdl__PyAST_GeneratorExp_L7999_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Await-L8023"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Await"]
    statement := "_PyAST_Await allocates an ASDL Await node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8023-8042"
    status := .proven
    prop := ``asdl__PyAST_Await_L8023_spec
    thm := some ``asdl__PyAST_Await_L8023_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Yield-L8045"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Yield"]
    statement := "_PyAST_Yield allocates an ASDL Yield node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8045-8059"
    status := .proven
    prop := ``asdl__PyAST_Yield_L8045_spec
    thm := some ``asdl__PyAST_Yield_L8045_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-YieldFrom-L8062"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_YieldFrom"]
    statement := "_PyAST_YieldFrom allocates an ASDL YieldFrom node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8062-8081"
    status := .proven
    prop := ``asdl__PyAST_YieldFrom_L8062_spec
    thm := some ``asdl__PyAST_YieldFrom_L8062_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Compare-L8084"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Compare"]
    statement := "_PyAST_Compare allocates an ASDL Compare node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8084-8106"
    status := .proven
    prop := ``asdl__PyAST_Compare_L8084_spec
    thm := some ``asdl__PyAST_Compare_L8084_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Call-L8109"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Call"]
    statement := "_PyAST_Call allocates an ASDL Call node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8109-8131"
    status := .proven
    prop := ``asdl__PyAST_Call_L8109_spec
    thm := some ``asdl__PyAST_Call_L8109_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-FormattedValue-L8134"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_FormattedValue"]
    statement := "_PyAST_FormattedValue allocates an ASDL FormattedValue node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8134-8156"
    status := .proven
    prop := ``asdl__PyAST_FormattedValue_L8134_spec
    thm := some ``asdl__PyAST_FormattedValue_L8134_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Interpolation-L8159"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Interpolation"]
    statement := "_PyAST_Interpolation allocates an ASDL Interpolation node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:8159-8187"
    status := .proven
    prop := ``asdl__PyAST_Interpolation_L8159_spec
    thm := some ``asdl__PyAST_Interpolation_L8159_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-JoinedStr-L8190"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_JoinedStr"]
    statement := "_PyAST_JoinedStr allocates an ASDL JoinedStr node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8190-8204"
    status := .proven
    prop := ``asdl__PyAST_JoinedStr_L8190_spec
    thm := some ``asdl__PyAST_JoinedStr_L8190_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-TemplateStr-L8207"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_TemplateStr"]
    statement := "_PyAST_TemplateStr allocates an ASDL TemplateStr node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8207-8221"
    status := .proven
    prop := ``asdl__PyAST_TemplateStr_L8207_spec
    thm := some ``asdl__PyAST_TemplateStr_L8207_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Constant-L8224"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Constant"]
    statement := "_PyAST_Constant allocates an ASDL Constant node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8224-8244"
    status := .proven
    prop := ``asdl__PyAST_Constant_L8224_spec
    thm := some ``asdl__PyAST_Constant_L8224_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Attribute-L8247"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Attribute"]
    statement := "_PyAST_Attribute allocates an ASDL Attribute node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8247-8279"
    status := .proven
    prop := ``asdl__PyAST_Attribute_L8247_spec
    thm := some ``asdl__PyAST_Attribute_L8247_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Subscript-L8282"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Subscript"]
    statement := "_PyAST_Subscript allocates an ASDL Subscript node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8282-8314"
    status := .proven
    prop := ``asdl__PyAST_Subscript_L8282_spec
    thm := some ``asdl__PyAST_Subscript_L8282_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Starred-L8317"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Starred"]
    statement := "_PyAST_Starred allocates an ASDL Starred node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8317-8342"
    status := .proven
    prop := ``asdl__PyAST_Starred_L8317_spec
    thm := some ``asdl__PyAST_Starred_L8317_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Name-L8345"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Name"]
    statement := "_PyAST_Name allocates an ASDL Name node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8345-8370"
    status := .proven
    prop := ``asdl__PyAST_Name_L8345_spec
    thm := some ``asdl__PyAST_Name_L8345_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-List-L8373"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_List"]
    statement := "_PyAST_List allocates an ASDL List node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8373-8393"
    status := .proven
    prop := ``asdl__PyAST_List_L8373_spec
    thm := some ``asdl__PyAST_List_L8373_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Tuple-L8396"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Tuple"]
    statement := "_PyAST_Tuple allocates an ASDL Tuple node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8396-8416"
    status := .proven
    prop := ``asdl__PyAST_Tuple_L8396_spec
    thm := some ``asdl__PyAST_Tuple_L8396_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Slice-L8419"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_Slice"]
    statement := "_PyAST_Slice allocates an ASDL Slice node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8419-8435"
    status := .proven
    prop := ``asdl__PyAST_Slice_L8419_spec
    thm := some ``asdl__PyAST_Slice_L8419_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-comprehension-L8438"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_comprehension"]
    statement := "_PyAST_comprehension allocates an ASDL comprehension node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:8438-8460"
    status := .proven
    prop := ``asdl__PyAST_comprehension_L8438_spec
    thm := some ``asdl__PyAST_comprehension_L8438_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-ExceptHandler-L8463"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_ExceptHandler"]
    statement := "_PyAST_ExceptHandler allocates an ASDL ExceptHandler node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8463-8480"
    status := .proven
    prop := ``asdl__PyAST_ExceptHandler_L8463_spec
    thm := some ``asdl__PyAST_ExceptHandler_L8463_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-arguments-L8483"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_arguments"]
    statement := "_PyAST_arguments allocates an ASDL arguments node and preserves all 6 field(s)"
    source := "Python/Python-ast.c:8483-8500"
    status := .proven
    prop := ``asdl__PyAST_arguments_L8483_spec
    thm := some ``asdl__PyAST_arguments_L8483_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-arg-L8503"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_arg"]
    statement := "_PyAST_arg allocates an ASDL arg node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8503-8523"
    status := .proven
    prop := ``asdl__PyAST_arg_L8503_spec
    thm := some ``asdl__PyAST_arg_L8503_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-keyword-L8526"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_keyword"]
    statement := "_PyAST_keyword allocates an ASDL keyword node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8526-8545"
    status := .proven
    prop := ``asdl__PyAST_keyword_L8526_spec
    thm := some ``asdl__PyAST_keyword_L8526_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-alias-L8548"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_alias"]
    statement := "_PyAST_alias allocates an ASDL alias node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8548-8567"
    status := .proven
    prop := ``asdl__PyAST_alias_L8548_spec
    thm := some ``asdl__PyAST_alias_L8548_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-withitem-L8570"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_withitem"]
    statement := "_PyAST_withitem allocates an ASDL withitem node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8570-8584"
    status := .proven
    prop := ``asdl__PyAST_withitem_L8570_spec
    thm := some ``asdl__PyAST_withitem_L8570_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-match-case-L8587"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_match_case"]
    statement := "_PyAST_match_case allocates an ASDL match_case node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8587-8603"
    status := .proven
    prop := ``asdl__PyAST_match_case_L8587_spec
    thm := some ``asdl__PyAST_match_case_L8587_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchValue-L8606"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchValue"]
    statement := "_PyAST_MatchValue allocates an ASDL MatchValue node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8606-8625"
    status := .proven
    prop := ``asdl__PyAST_MatchValue_L8606_spec
    thm := some ``asdl__PyAST_MatchValue_L8606_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchSingleton-L8628"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchSingleton"]
    statement := "_PyAST_MatchSingleton allocates an ASDL MatchSingleton node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8628-8647"
    status := .proven
    prop := ``asdl__PyAST_MatchSingleton_L8628_spec
    thm := some ``asdl__PyAST_MatchSingleton_L8628_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchSequence-L8650"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchSequence"]
    statement := "_PyAST_MatchSequence allocates an ASDL MatchSequence node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8650-8664"
    status := .proven
    prop := ``asdl__PyAST_MatchSequence_L8650_spec
    thm := some ``asdl__PyAST_MatchSequence_L8650_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchMapping-L8667"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchMapping"]
    statement := "_PyAST_MatchMapping allocates an ASDL MatchMapping node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8667-8684"
    status := .proven
    prop := ``asdl__PyAST_MatchMapping_L8667_spec
    thm := some ``asdl__PyAST_MatchMapping_L8667_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchClass-L8687"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchClass"]
    statement := "_PyAST_MatchClass allocates an ASDL MatchClass node and preserves all 4 field(s)"
    source := "Python/Python-ast.c:8687-8711"
    status := .proven
    prop := ``asdl__PyAST_MatchClass_L8687_spec
    thm := some ``asdl__PyAST_MatchClass_L8687_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchStar-L8714"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchStar"]
    statement := "_PyAST_MatchStar allocates an ASDL MatchStar node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8714-8728"
    status := .proven
    prop := ``asdl__PyAST_MatchStar_L8714_spec
    thm := some ``asdl__PyAST_MatchStar_L8714_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchAs-L8731"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchAs"]
    statement := "_PyAST_MatchAs allocates an ASDL MatchAs node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8731-8746"
    status := .proven
    prop := ``asdl__PyAST_MatchAs_L8731_spec
    thm := some ``asdl__PyAST_MatchAs_L8731_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-MatchOr-L8749"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_MatchOr"]
    statement := "_PyAST_MatchOr allocates an ASDL MatchOr node and preserves all 1 field(s)"
    source := "Python/Python-ast.c:8749-8763"
    status := .proven
    prop := ``asdl__PyAST_MatchOr_L8749_spec
    thm := some ``asdl__PyAST_MatchOr_L8749_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-TypeIgnore-L8766"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_TypeIgnore"]
    statement := "_PyAST_TypeIgnore allocates an ASDL TypeIgnore node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8766-8781"
    status := .proven
    prop := ``asdl__PyAST_TypeIgnore_L8766_spec
    thm := some ``asdl__PyAST_TypeIgnore_L8766_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-TypeVar-L8784"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_TypeVar"]
    statement := "_PyAST_TypeVar allocates an ASDL TypeVar node and preserves all 3 field(s)"
    source := "Python/Python-ast.c:8784-8806"
    status := .proven
    prop := ``asdl__PyAST_TypeVar_L8784_spec
    thm := some ``asdl__PyAST_TypeVar_L8784_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-ParamSpec-L8809"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_ParamSpec"]
    statement := "_PyAST_ParamSpec allocates an ASDL ParamSpec node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8809-8829"
    status := .proven
    prop := ``asdl__PyAST_ParamSpec_L8809_spec
    thm := some ``asdl__PyAST_ParamSpec_L8809_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-TypeVarTuple-L8832"
    pyFile := "Python/Python-ast.c"
    pyFns := ["_PyAST_TypeVarTuple"]
    statement := "_PyAST_TypeVarTuple allocates an ASDL TypeVarTuple node and preserves all 2 field(s)"
    source := "Python/Python-ast.c:8832-8853"
    status := .proven
    prop := ``asdl__PyAST_TypeVarTuple_L8832_spec
    thm := some ``asdl__PyAST_TypeVarTuple_L8832_thm }
]

end PyLean.CWP.ASDL
