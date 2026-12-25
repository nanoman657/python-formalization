import PyLean.Core

/-! Shared vocabulary for the `python-multipart` mirrors: a `bytes` object is its list of bytes. -/

namespace UserModels

abbrev Bytes := List UInt8

def CR : UInt8 := 13
def LF : UInt8 := 10
def EQ : UInt8 := 61
def HYPHEN : UInt8 := 45
def AMP : UInt8 := 38
def SPACE : UInt8 := 32
def TAB : UInt8 := 9
def COLON : UInt8 := 58

end UserModels
