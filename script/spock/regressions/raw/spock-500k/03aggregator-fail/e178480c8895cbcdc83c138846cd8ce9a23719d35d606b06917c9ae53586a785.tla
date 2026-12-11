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
    @type: (Str -> (Bool -> Bool));
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Int);
*)
Op3 == -108

(*
  @type: ((Seq({ field3: (Int -> Int) })) => Bool);
*)
Act10(actionArg9) ==
  IF \E q11 \in { [field4 |->
        [field5 |-> [ indexedArg12 \in {"1"} |-> "value1_OF_MODEL" ]]],
    [field4 |-> [field5 |-> [ indexedArg13 \in {"2"} |-> "value2_OF_MODEL" ]]],
    [field4 |-> [field5 |-> [ indexedArg14 \in {"3"} |-> "value3_OF_MODEL" ]]] }:
    FALSE
  THEN var0' = "default_OF_MODEL" /\ UNCHANGED var2
  ELSE var0' = "default_OF_MODEL" /\ UNCHANGED var2

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { "model15_OF_MODEL",
        (IF label16 :: (Head((Tail(<<TRUE, FALSE>>))))
        THEN "default_OF_MODEL"
        ELSE "default_OF_MODEL") }
    /\ var1 = 1
    /\ var2
      = [
        terminalArg17 \in { "1", "2", "3" } |->
          [ terminalArg18 \in { TRUE, FALSE } |-> FALSE ]
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' = var0
        /\ var1' \in {<<0>>[1]}
        /\ UNCHANGED var2
        /\ step' = step + 1
        /\ (TRUE
          \/ ((CHOOSE bound19 \in [field6 |-> { <<TRUE>>, <<FALSE>> },
            field7 |-> FALSE][
            "field6"
          ]:
            FALSE)')[
            1
          ])))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (LET (*
    @type: (() => MODEL);
  *)
  LocalOp4 ==
    LET (*@type: (() => MODEL); *) LocalOp5 == var0 IN
    LET (*
      @type: ((MODEL, { field0: ({ field1: Str, field2: Str } -> Bool) }) => MODEL);
    *)
    LocalOp8(parameter6, parameter7) == parameter6
    IN
    "default_OF_MODEL"
  IN
  FALSE)
    <=> FALSE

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
