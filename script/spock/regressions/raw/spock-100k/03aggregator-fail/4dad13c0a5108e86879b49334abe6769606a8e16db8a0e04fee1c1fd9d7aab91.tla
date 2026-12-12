------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(Set(Set(Bool)));
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Int) => Int);
*)
Op2(parameter1) == 1

(*
  @type: ((Int) => Bool);
*)
Act4(actionArg3) == var0' = <<{{TRUE}}, {{FALSE}}>>

(*
  @type: (() => Bool);
*)
Init == var0 \in { <<{{TRUE}}>>, <<{{FALSE}}>> } /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5 /\ var0' \in {var0} /\ step' = step + 1)
      \/ (step < 5 /\ Act4((1 ^ 1 + 1)) /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == ~IsFiniteSet(Nat)

(*
  @type: (() => Bool);
*)
Fairness == TRUE

(*
  @type: (() => Bool);
*)
Spec == Init /\ []([Next]_(<<var0, step>>)) /\ Fairness

(*
  @type: (() => Bool);
*)
Prop == TRUE

(*
  @type: (() => Bool);
*)
Liveness == Fairness => Prop

================================================================================
