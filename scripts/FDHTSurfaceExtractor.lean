import Lean
import Lean.Environment

open Lean

/-- Structural serialisation of Lean Levels -/
partial def serialiseLevel : Level → String
  | .zero => "zero"
  | .succ l => s!"succ({serialiseLevel l})"
  | .max l1 l2 => s!"max({serialiseLevel l1},{serialiseLevel l2})"
  | .imax l1 l2 => s!"imax({serialiseLevel l1},{serialiseLevel l2})"
  | .param n => s!"param({n})"
  | .mvar n => s!"mvar({n.name})"

/-- Simple declaration extractor with Level info -/
def extractModule (env : Environment) (targetModule : Name) : IO Unit := do
  let mut decls : Array String := #[]
  for (n, ci) in env.constants.toList do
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
        let levelParams := ci.levelParams.map (fun x => x.toString) |> String.intercalate ","
        decls := decls.push s!"{n}|{category}|[{levelParams}]"
    | none => pure ()
  -- Sort and print
  let sorted := decls.qsort (· < ·)
  for d in sorted do
    IO.println d

def main (args : List String) : IO Unit := do
  match args with
  | [modName] =>
    let env ← importModules #[{module := modName.toName}] {}
    extractModule env modName.toName
  | _ =>
    IO.eprintln "Usage: FDHTSurfaceExtractor <module>"
    IO.Process.exit 1
