import Lean4Bricks

namespace NNG
open Lean4Bricks

/-- Give a Lean argument a separate label when its mathematical form is more helpful. -/
def choice (value : String) (label : String := value) : Choice := {value, label}

def help (anchor text : String) (kind : Option String := none) : Hint :=
  {trigger := some "help", anchor := some anchor, text, kind}

def hintAfter (source text : String) : Hint :=
  {trigger := some "help", anchor := some "stage", text, sourcePrefix := some source}

def onError (anchor text : String) (kind : Option String := none) : Hint :=
  {trigger := some "error", anchor := some anchor, text, kind}

def bilingual (zh en : String) : List (String × String) := [("zh", zh), ("en", en)]

def proofRoute (zhTitle enTitle zhNote enNote : String) (proof : Option String := none) : Solution :=
  {title := bilingual zhTitle enTitle, note := bilingual zhNote enNote, proof}

def tacticStep (command : String) (targets : Array String) (zh en : String) : TacticExample :=
  {command, targets, note := bilingual zh en}

namespace Bricks

def reflexivity : Brick :=
  {id := "rfl", label := "自反", code := "rfl"}

def rewriteRule (options : Array Choice) : Brick :=
  {id := "rw", label := "改写", code := "rw [{arg}]", args := some options}

def inductOn (options : Array Choice) : Brick :=
  {id := "induction", label := "数学归纳", code := "induction {arg} with d hd", args := some options}

def nngReflexivity (options : Array Choice) : Brick :=
  {id := "nng-rfl", label := "自反", code := "rfl", args := some options}

def nngRewrite (options : Array Choice) : Brick :=
  {id := "nng-rw", label := "改写", code := "rw {arg}", args := some options}

def nngInduction (options : Array Choice) : Brick :=
  {id := "nng-induction", label := "数学归纳", code := "induction {arg}", args := some options}

def nngRepeatRewrite (options : Array Choice) : Brick :=
  {id := "nng-repeat-rw", label := "反复改写", code := "repeat rw {arg}", args := some options}

def nngExact (options : Array Choice) : Brick :=
  {id := "nng-exact", label := "恰好就是", code := "exact {arg}", args := some options}

def nngApply (options : Array Choice) : Brick :=
  {id := "nng-apply", label := "应用定理", code := "apply {arg}", args := some options}

def nngIntro (options : Array Choice) : Brick :=
  {id := "nng-intro", label := "引入假设", code := "intro {arg}", args := some options}

def witness (options : Array Choice) : Brick :=
  {id := "use-arg", label := "给出存在的对象", code := "use {arg}", args := some options}

def rewriteAt (options : Array Choice) : Brick :=
  {id := "rw-arg", label := "改写", code := "rw {arg}", args := some options}

def obtainEvidence (options : Array Choice) : Brick :=
  {id := "obtain-arg", label := "取出对象和证明", code := "obtain {arg}", args := some options}

def giveProof (options : Array Choice) : Brick :=
  {id := "exact-arg", label := "恰好就是", code := "exact {arg}", args := some options}

def exchange (options : Array Choice) : Brick :=
  {id := "symm-arg", label := "交换两边", code := "symm {arg}", args := some options}

def intermediate (options : Array Choice) : Brick :=
  {id := "have-arg", label := "建立中间结论", code := "have {arg}", args := some options}

def splitCases (options : Array Choice) : Brick :=
  {id := "cases-arg", label := "分类讨论", code := "cases {arg}", args := some options}

def proveRight : Brick :=
  {id := "right", label := "证明右边", code := "right"}

def proveLeft : Brick :=
  {id := "left", label := "证明左边", code := "left"}

def inductWith (options : Array Choice) : Brick :=
  {id := "induction-arg", label := "数学归纳", code := "induction {arg}", args := some options}

def destructure (options : Array Choice) : Brick :=
  {id := "rcases-arg", label := "拆分假设", code := "rcases {arg}", args := some options}

def introduce (options : Array Choice) : Brick :=
  {id := "intro-arg", label := "引入假设", code := "intro {arg}", args := some options}

def applyFact (options : Array Choice) : Brick :=
  {id := "apply-arg", label := "应用定理", code := "apply {arg}", args := some options}

def logic : Brick :=
  {id := "tauto", label := "命题推理", code := "tauto"}

def simplify (options : Array Choice) : Brick :=
  {id := "simp-arg", label := "化简", code := "simp {arg}", args := some options}

def sortAddition : Brick :=
  {id := "simp_add", label := "整理加法", code := "simp_add"}

def byDecision : Brick :=
  {id := "decide", label := "用判定算法", code := "decide"}

end Bricks
end NNG
