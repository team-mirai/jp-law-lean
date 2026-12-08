namespace JpLaw

def lexLe : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => if a < b then true else if a == b then lexLe as bs else false

structure Item where
  lo : List Nat
  hi : List Nat
  del : Bool
  deriving DecidableEq, Repr

structure Para where
  lo : Nat
  hi : Nat
  del : Bool
  items : List Item
  deriving DecidableEq, Repr

structure Art where
  lo : List Nat
  hi : List Nat
  del : Bool
  paras : List Para
  deriving DecidableEq, Repr

abbrev Tree := List Art

inductive St where
  | ok | ambiguous | missingArticle | deletedArticle | missingPara | deletedPara | missingItem | deletedItem
  deriving DecidableEq, Repr

structure Key where
  art : List Nat
  para : Option Nat
  item : Option (List Nat)
  deriving DecidableEq, Repr

def findArt (as : Tree) (k : List Nat) : Option Art :=
  as.find? (fun a => lexLe a.lo k && lexLe k a.hi)

def findPara (ps : List Para) (n : Nat) : Option Para :=
  ps.find? (fun p => decide (p.lo ≤ n) && decide (n ≤ p.hi))

def findItem (is : List Item) (k : List Nat) : Option Item :=
  is.find? (fun i => lexLe i.lo k && lexLe k i.hi)

def itemSt (is : List Item) (ik : List Nat) : St :=
  match findItem is ik with
  | none => .missingItem
  | some i => if i.del then .deletedItem else .ok

def resolve (t : Tree) (k : Key) : St :=
  match findArt t k.art with
  | none => .missingArticle
  | some a =>
    if a.del then .deletedArticle else
    match k.para, k.item with
    | none, none => .ok
    | some pn, it =>
      match findPara a.paras pn with
      | none => .missingPara
      | some p =>
        if p.del then .deletedPara else
        match it with
        | none => .ok
        | some ik => itemSt p.items ik
    | none, some ik =>
      match a.paras with
      | [] => .missingPara
      | p :: rest =>
        match findItem p.items ik with
        | some i => if i.del then .deletedItem else .ok
        | none =>
          if rest.isEmpty then .missingItem
          else if rest.any (fun pp => (findItem pp.items ik).any (fun i => !i.del)) then .ambiguous
          else if rest.any (fun pp => (findItem pp.items ik).isSome) then .deletedItem
          else .missingItem

def St.resolved : St → Bool
  | .ok => true
  | .ambiguous => true
  | _ => false

def parseNat (s : String) : Nat := s.toNat!

def parseBr (s : String) : List Nat := (s.splitOn ".").map parseNat

def parseKey (s : String) : Key :=
  match s.splitOn "|" with
  | [a, p, i] =>
    { art := parseBr a,
      para := if p.isEmpty then none else some (parseNat p),
      item := if i.isEmpty then none else some (parseBr i) }
  | _ => { art := [], para := none, item := none }

def checkKeys (t : Tree) (keys : String) : Bool :=
  if keys.isEmpty then true else (keys.splitOn ";").all (fun k => (resolve t (parseKey k)).resolved)

def checkGroupsT (gs : List (Tree × String)) : Bool :=
  gs.all (fun (t, keys) => checkKeys t keys)

def artIndex (t : Tree) (k : List Nat) : Option Nat :=
  t.findIdx? (fun a => lexLe a.lo k && lexLe k a.hi)

def paraIndex (t : Tree) (k : List Nat) (pn : Nat) : Option Nat :=
  match findArt t k with
  | none => none
  | some a => a.paras.findIdx? (fun p => decide (p.lo ≤ pn) && decide (pn ≤ p.hi))

def span (lo hi : List Nat) : Nat :=
  if lo.length == hi.length && lo.dropLast == hi.dropLast then (hi.getLastD 0 - lo.getLastD 0) + 1 else 1

def artsBefore (t : Tree) (k : List Nat) : Option Nat :=
  (artIndex t k).map (fun i => ((t.take i).map (fun a => span a.lo a.hi)).sum)

def parasBefore (t : Tree) (k : List Nat) (pn : Nat) : Option Nat :=
  match findArt t k, paraIndex t k pn with
  | some a, some i => some ((a.paras.take i).map (fun p => (p.hi - p.lo) + 1)).sum
  | _, _ => none

def findParaIn (t : Tree) (k : List Nat) (pn : Nat) : Option Para :=
  (findArt t k).bind (fun a => findPara a.paras pn)

def itemIndex (t : Tree) (k : List Nat) (pn : Nat) (ik : List Nat) : Option Nat :=
  (findParaIn t k pn).bind (fun p => p.items.findIdx? (fun i => lexLe i.lo ik && lexLe ik i.hi))

def itemsBefore (t : Tree) (k : List Nat) (pn : Nat) (ik : List Nat) : Option Nat :=
  match findParaIn t k pn, itemIndex t k pn ik with
  | some p, some i => some ((p.items.take i).map (fun it => span it.lo it.hi)).sum
  | _, _ => none

def itemCount (t : Tree) (k : List Nat) (pn : Nat) : Nat :=
  ((findParaIn t k pn).map (fun p => p.items.length)).getD 0

end JpLaw
