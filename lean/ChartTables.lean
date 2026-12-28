module

public import ChartData

@[expose] public section
namespace FivePairs.ChartData
set_option maxHeartbeats 40000000

def plus0 : List ℕ := chart_word% 0 0 38
def plus1 : List ℕ := chart_word% 0 1 38
def plus2 : List ℕ := chart_word% 0 2 38
def plus3 : List ℕ := chart_word% 0 3 37
def plus4 : List ℕ := chart_word% 0 4 37
def plus5 : List ℕ := chart_word% 0 5 38
def plus6 : List ℕ := chart_word% 0 6 38
def plus7 : List ℕ := chart_word% 0 7 34
def plus8 : List ℕ := chart_word% 0 8 34
def plus9 : List ℕ := chart_word% 0 9 28
def plus10 : List ℕ := chart_word% 0 10 28

def plus : ℕ → List ℕ
  | 0 => plus0
  | 1 => plus1
  | 2 => plus2
  | 3 => plus3
  | 4 => plus4
  | 5 => plus5
  | 6 => plus6
  | 7 => plus7
  | 8 => plus8
  | 9 => plus9
  | _ => plus10

def minus0 : List ℕ := chart_word% 1 0 38
def minus1 : List ℕ := chart_word% 1 1 38
def minus2 : List ℕ := chart_word% 1 2 38
def minus3 : List ℕ := chart_word% 1 3 37
def minus4 : List ℕ := chart_word% 1 4 37
def minus5 : List ℕ := chart_word% 1 5 38
def minus6 : List ℕ := chart_word% 1 6 38
def minus7 : List ℕ := chart_word% 1 7 34
def minus8 : List ℕ := chart_word% 1 8 34
def minus9 : List ℕ := chart_word% 1 9 28
def minus10 : List ℕ := chart_word% 1 10 28

def minus : ℕ → List ℕ
  | 0 => minus0
  | 1 => minus1
  | 2 => minus2
  | 3 => minus3
  | 4 => minus4
  | 5 => minus5
  | 6 => minus6
  | 7 => minus7
  | 8 => minus8
  | 9 => minus9
  | _ => minus10

def bank (negative : Bool) : ChartTraversal.Bank :=
  fun k pos => input ((if negative then minus else plus) k) pos

/-- A regression check on the positive constant row. -/
example : (row plus0 true 5) % 2^64 = 2^62 + 8064 * 2^38 := by decide +kernel

end FivePairs.ChartData
