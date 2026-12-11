------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(Int);
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Seq(Set(Str)));
*)
Op1 == [field0 |-> <<{"1"}, {"2"}, {"3"}>>]["field0"]

(*
  @type: (() => Bool);
*)
Act2 == var0' = { filtered3 \in [field1 |-> var0]["field1"]: FALSE }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = DOMAIN ([
        terminalArg4 \in { 1, 2, 3 } |->
          <<
            [ indexedArg5 \in {TRUE} |-> TRUE ], [
              indexedArg6 \in {FALSE} |->
                FALSE
            ]
          >>
      ])
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5/\ var0' = Int/\ step' = step + 1/\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == TRUE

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
