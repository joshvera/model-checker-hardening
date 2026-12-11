------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq((Str -> Bool));
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = <<
        [ terminalArg2 \in { "1", "2", "3" } |-> FALSE ], [
          terminalArg3 \in { "1", "2", "3" } |->
            FALSE
        ], [ terminalArg4 \in { "1", "2", "3" } |-> FALSE ], [
          terminalArg5 \in { "1", "2", "3" } |->
            FALSE
        ], [ terminalArg6 \in { "1", "2", "3" } |-> FALSE ]
      >>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam7 \in label8 ::
        { (<<TRUE, FALSE>>): mapped9 \in {Int}, mapped10 \in { 1, 2, 3 } }:
        step < 5
          /\ var0'
            = <<
              [ indexedArg11 \in {"1"} |-> TRUE ], [
                indexedArg12 \in {"2"} |->
                  FALSE
              ], [ indexedArg13 \in {"3"} |-> TRUE ]
            >>
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  [field0 |-> step,
    field1 |-> [ terminalArg1 \in { <<TRUE>>, <<FALSE>> } |-> FALSE ]][
    "field0"
  ]
    \notin { 1, 2, 3 }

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
