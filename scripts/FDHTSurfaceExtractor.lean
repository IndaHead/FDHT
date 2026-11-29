import Lean
import Lean.Environment

open Lean

/-- Structural serialisation of Lean Levels -/
partial def serialiseLevel : Level → Json
  | .zero => Json.arr #[Json.str "zero"]
  | .succ l => Json.arr #[Json.str "succ", serialiseLevel l]
  | .max l1 l2 => Json.arr #[Json.str "max", serialiseLevel l1, serialiseLevel l2]
  | .imax l1 l2 => Json.arr #[Json.str "imax", serialiseLevel l1, serialiseLevel l2]
  | .param n => Json.arr #[Json.str "param", Json.str n.toString]
  | .mvar n => Json.arr #[Json.str "mvar", Json.str n.toString]

/-- Structural serialisation of BinderInfo -/
def serialiseBinderInfo : BinderInfo → Json
  | .default => Json.str "default"
  | .implicit => Json.str "implicit"
  | .strictImplicit => Json.str "strictImplicit"
  | .instImplicit => Json.str "instImplicit"

/-- Structural serialisation of Lean Expr -/
partial def serialiseExpr : Expr → Json
  | .bvar idx => Json.arr #[Json.str "bvar", Json.num idx]
  | .fvar id => Json.arr #[Json.str "fvar", Json.str id.name.toString]
  | .mvar id => Json.arr #[Json.str "mvar", Json.str id.name.toString]
  | .sort l => Json.arr #[Json.str "sort", serialiseLevel l]
  | .const n ls => Json.arr #[Json.str "const", Json.str n.toString, Json.arr (ls.map serialiseLevel).toArray]
  | .app f a => Json.arr #[Json.str "app", serialiseExpr f, serialiseExpr a]
  | .lam n t b bi => Json.arr #[Json.str "lam", Json.str n.toString, serialiseExpr t, serialiseExpr b, serialiseBinderInfo bi]
  | .forallE n t b bi => Json.arr #[Json.str "forall", Json.str n.toString, serialiseExpr t, serialiseExpr b, serialiseBinderInfo bi]
  | .letE n t v b _ => Json.arr #[Json.str "let", Json.str n.toString, serialiseExpr t, serialiseExpr v, serialiseExpr b]
  | .lit l => Json.arr #[Json.str "lit", Json.str (toString l)]
  | .mdata _ e => serialiseExpr e  -- strip metadata
  | .proj n idx e => Json.arr #[Json.str "proj", Json.str n.toString, Json.num idx, serialiseExpr e]

/-- Extract declarations owned by a module -/
def extractModule (env : Environment) (targetModule : Name) : IO Unit := do
  let mut decls : Array Json := #[]
  for (n, ci) in env.constants.toList do
    -- Check if declaration is owned by target module
    match env.getModuleIdxFor? n with
    | some idx =>
      let modName := env.header.moduleNames[idx]!
      if modName == targetModule then
        let category := match ci with
          | .axiomInfo _ => "axiom"
          | .defnInfo _ => "def"
          | .thmInfo _ => "theorem"
          | .opaqueInfo _ => "opaque"
          | .inductInfo _ => "inductive"
          | .ctorInfo _ => "constructor"
          | .recInfo _ => "recursor"
          | .quotInfo _ => "quot"
        let levelParams := ci.levelParams.map (·.toString)
        let typeExpr := serialiseExpr ci.type
        let axioms ← try
          let axs ← collectAxioms env n
          pure (axs.toList.map (·.toString) |>.toArray)
        catch _ => pure #[]
        let record := Json.mkObj [
          ("module", Json.str targetModule.toString),
          ("declaration", Json.str n.toString),
          ("category", Json.str category),
          ("levelParams", Json.arr (levelParams.map Json.str).toArray),
          ("typeExpr", typeExpr),
          ("axioms", Json.arr (axioms.map Json.str))
        ]
        decls := decls.push record
    | none => pure ()
  -- Sort by declaration name
  let sorted := decls.qsort (fun a b =>
    match a.getObjVal? "declaration", b.getObjVal? "declaration" with
    | .ok na, .ok nb => na.getStr!.get! < nb.getStr!.get!
    | _, _ => false)
  for d in sorted do
    IO.println d.compress

end

-- Main entry point
def main (args : List String) : IO Unit := do
  match args with
  | [modName] =>
    let env ← importModules #[{module := modName.toName}] {}
    extractModule env modName.toName
  | _ =>
    IO.eprintln "Usage: FDHTSurfaceExtractor <module>"
    IO.Process.exit 1
