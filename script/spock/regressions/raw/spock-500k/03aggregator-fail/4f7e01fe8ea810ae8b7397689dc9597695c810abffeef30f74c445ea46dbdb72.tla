------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: MODEL;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  var1

VARIABLE
  (*
    @type: (Bool -> Bool);
  *)
  var2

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
      = [
        [field0 |->
            <<
              [ indexedArg3 \in {TRUE} |-> "value1_OF_MODEL" ], [
                indexedArg4 \in {FALSE} |->
                  "value2_OF_MODEL"
              ]
            >>][
          "field0"
        ] EXCEPT
          ![1] = [ terminalArg5 \in { TRUE, FALSE } |-> "default_OF_MODEL" ]
      ][
        1
      ][
        FALSE
      ]
    /\ var1 = 1
    /\ var2 = [ terminalArg6 \in { TRUE, FALSE } |-> FALSE ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var1' \in DOMAIN ([ terminalArg7 \in { 1, 2, 3 } |-> var0 ])
        /\ UNCHANGED (<<var0, var2>>)
        /\ step' = step + 1
        /\ (TRUE
          \/ ((IF (label8 :: <<TRUE, FALSE>>)[var1]
          THEN <<FALSE>>
          ELSE <<FALSE>>)')[
            1
          ])))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv == step <= var1

(*
  @type: (() => Bool);
*)
Fairness == TRUE

(*
  @type: (() => Bool);
*)
Spec == Init /\ []([Next]_(<<var0, var1, var2, step>>)) /\ Fairness

(*
  @type: (() => Bool);
*)
Prop == TRUE

(*
  @type: (() => Bool);
*)
Liveness == Fairness => Prop

================================================================================
