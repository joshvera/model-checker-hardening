------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: <<Seq({ field0: Str })>>;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((<<Int>>) => Seq(((Int -> Int) -> MODEL)));
*)
Op3(parameter2) ==
  <<
    [ indexedArg4 \in {[ indexedArg5 \in {1} |-> 1 ]} |-> "value1_OF_MODEL" ], [
      indexedArg6 \in {[ indexedArg7 \in {2} |-> 2 ]} |->
        "value2_OF_MODEL"
    ], [ indexedArg8 \in {[ indexedArg9 \in {3} |-> 3 ]} |-> "value3_OF_MODEL" ]
  >>

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { (LET (*
          @type: ((Bool, Bool) => Seq(Int));
        *)
        LocalOp14(parameter12, parameter13) == <<1, 2, 3>>
        IN
        <<1, 2, 3>>)[
          1
        ],
        1 }
    /\ var1 = <<<<[field0 |-> "1"], [field0 |-> "2"], [field0 |-> "3"]>>>>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam15 \in {{[
        terminalArg16 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
          var0
      ]}}:
        \E actionParam17 \in { [field1 |-> <<"1">>,
            field2 |->
              [field3 |-> "value1_OF_MODEL",
                field4 |-> TRUE,
                field5 |-> [field6 |-> "1"],
                field7 |-> [ indexedArg18 \in {TRUE} |-> "1" ],
                field8 |-> 1],
            field9 |-> <<TRUE>>],
          [field1 |-> <<"2">>,
            field2 |->
              [field3 |-> "value2_OF_MODEL",
                field4 |-> FALSE,
                field5 |-> [field6 |-> "2"],
                field7 |-> [ indexedArg19 \in {FALSE} |-> "2" ],
                field8 |-> 2],
            field9 |-> <<FALSE>>],
          [field1 |-> <<"3">>,
            field2 |->
              [field3 |-> "value3_OF_MODEL",
                field4 |-> TRUE,
                field5 |-> [field6 |-> "3"],
                field7 |-> [ indexedArg20 \in {TRUE} |-> "3" ],
                field8 |-> 3],
            field9 |-> <<TRUE>>] }:
          step < 5
            /\ var0' = 1
            /\ UNCHANGED var1
            /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == {(-(-step))} \subseteq (label10 :: (label11 :: Int))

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
