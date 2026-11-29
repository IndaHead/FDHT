import Lean

open Lean

/-- Structural serialisation of Lean Levels -/
partial def serialiseLevel : Level → String
  | .zero => "zero"
  | .succ l => s!"succ({serialiseLevel l})"
  | .max l1 l2 => s!"max({serialiseLevel l1},{serialiseLevel l2})"
  | .imax l1 l2 => s!"imax({serialiseLevel l1},{serialiseLevel l2})"
  | .param n => s!"param({n})"
  | .mvar n => s!"mvar({n.name})"

/-- BinderInfo to string -/
def binderInfoToString : BinderInfo → String
  | .default => "default"
  | .implicit => "implicit"
  | .strictImplicit => "strictImplicit"
  | .instImplicit => "instImplicit"

/-- Literal to string -/
def literalToString : Literal → String
  | .natVal n => s!"nat({n})"
  | .strVal s => s!"str({s})"

/-- Structural serialisation of Lean Exprs -/
partial def serialiseExpr : Expr → String
  | .bvar idx => s!"bvar({idx})"
  | .fvar id => s!"fvar({id.name})"
  | .mvar id => s!"mvar({id.name})"
  | .sort l => s!"sort({serialiseLevel l})"
  | .const n ls => s!"const({n},[{",".intercalate (ls.map serialiseLevel)}])"
  | .app f a => s!"app({serialiseExpr f},{serialiseExpr a})"
  | .lam _ t b bi => s!"lam({serialiseExpr t},{serialiseExpr b},{binderInfoToString bi})"
  | .forallE _ t b bi => s!"forall({serialiseExpr t},{serialiseExpr b},{binderInfoToString bi})"
  | .letE _ t v b nd => s!"let({serialiseExpr t},{serialiseExpr v},{serialiseExpr b},{nd})"
  | .lit l => s!"lit({literalToString l})"
  | .mdata _ e => s!"mdata({serialiseExpr e})"
  | .proj n idx e => s!"proj({n},{idx},{serialiseExpr e})"

def getType (ci : ConstantInfo) : Expr :=
  match ci with
  | ConstantInfo.defnInfo d => d.type
  | ConstantInfo.thmInfo t => t.type
  | ConstantInfo.inductInfo i => i.type
  | ConstantInfo.axiomInfo a => a.type
  | ConstantInfo.quotInfo q => q.type
  | ConstantInfo.ctorInfo c => c.type
  | ConstantInfo.recInfo r => r.type
  | ConstantInfo.opaqueInfo o => o.type

def main (args : List String) : IO Unit := do
  let moduleName := args.headD "FamilyRotation"
  let env ← importModules #[{module := moduleName.toName}] {}
  let decls := env.constants.toList.filter fun (n, _) =>
    n.toString.startsWith moduleName
  let sorted := decls.toArray.qsort fun (n1, _) (n2, _) => n1.toString < n2.toString
  for (n, ci) in sorted do
    let typeStr := serialiseExpr (getType ci)
    IO.println s!"{n}|{ConstantInfo.levelParams ci}|{typeStr}"

