------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
  *)
  var0

VARIABLE
  (*
    @type: Bool;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, MODEL) => Bool);
*)
Act4(actionArg2, actionArg3) == var0' = actionArg2 /\ UNCHANGED var1

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (IF FALSE \notin { TRUE, FALSE }
      THEN { TRUE, FALSE }
      ELSE { TRUE, FALSE })
    /\ var1 = FALSE
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam5 \in SUBSET (UNION ({}
        \intersect { Int,
          { 1, 2, 3 },
          { 1, 2, 3 },
          { 1, 2, 3 },
          { 1, 2, 3 },
          { 1, 2, 3 } })):
        step < 5
          /\ var0' = var1
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == <<step, "">>[1] < 1

(*
  @type: (() => Bool);
*)
Fairness == TRUE

(*
  @type: (() => Bool);
*)
Spec == Init /\ []([Next]_(<<var0, var1, step>>)) /\ Fairness

(*
  @type: (() => Bool);
*)
Prop == TRUE

(*
  @type: (() => Bool);
*)
Liveness == Fairness => Prop

================================================================================
