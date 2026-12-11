------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: MODEL;
  *)
  var0

VARIABLE
  (*
    @type: ((Set(Bool) -> Bool) -> Bool);
  *)
  var1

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
      \in DOMAIN ([
        [
          arg2 \in
            { "value1_OF_MODEL", "value2_OF_MODEL" }
              \union { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            FALSE
        ] EXCEPT
          !["default_OF_MODEL"] = FALSE
      ])
    /\ var1
      = [
        terminalArg3 \in
          { [ indexedArg4 \in {{TRUE}} |-> TRUE ],
            [ indexedArg5 \in {{FALSE}} |-> FALSE ] } |->
          FALSE
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam6 \in {((LET (*
        @type: (() => Int);
      *)
      LocalOp7 ==
        -(1
          ^ (IF (LET (*
              @type: ((Int, Int, Bool) => Bool);
            *)
            LocalOp11(parameter8, parameter9, parameter10) == parameter10
            IN
            FALSE)
          THEN 1
          ELSE 1))
      IN
      1)
        <= 1)}:
        step < 5
          /\ var0' = "default_OF_MODEL"
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == step < (IF IsFiniteSet(Nat) THEN step ELSE 1) => FALSE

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
