------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Str;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Set(<<MODEL, MODEL, { field0: Str }, { field1: Int }>>));
*)
Op1 ==
  {
    filtered2 \in
      <<
        {<<
          "value1_OF_MODEL", "value1_OF_MODEL", [field0 |-> "1"], [field1 |-> 1]
        >>}, {<<
          "value2_OF_MODEL", "value2_OF_MODEL", [field0 |-> "2"], [field1 |-> 2]
        >>}, {<<
          "value3_OF_MODEL", "value3_OF_MODEL", [field0 |-> "3"], [field1 |-> 3]
        >>}
      >>[
        1
      ]
        \intersect { <<
            "value1_OF_MODEL", "value1_OF_MODEL", [field0 |-> "1"], [field1 |->
                1]
          >>,
          <<
            "value2_OF_MODEL", "value2_OF_MODEL", [field0 |-> "2"], [field1 |->
                2]
          >>,
          <<
            "value3_OF_MODEL", "value3_OF_MODEL", [field0 |-> "3"], [field1 |->
                3]
          >> }:
      FALSE
  }
    \ { <<
        "value1_OF_MODEL", "value1_OF_MODEL", [field0 |-> "1"], [field1 |-> 1]
      >>,
      <<"value2_OF_MODEL", "value2_OF_MODEL", [field0 |-> "2"], [field1 |-> 2]>>,
      <<"value3_OF_MODEL", "value3_OF_MODEL", [field0 |-> "3"], [field1 |-> 3]>>
    }

(*
  @type: (() => Bool);
*)
Act4 ==
  var0'
    \in (IF (CASE Head((LET (*
          @type: (() => Seq(Seq(Bool)));
        *)
        LocalOp5 == Tail(<<<<TRUE>>, <<FALSE>>>>)
        IN
        LET (*
          @type: ((MODEL, Set(Bool)) => Seq(Seq(Bool)));
        *)
        LocalOp8(parameter6, parameter7) == <<<<TRUE>>, <<FALSE>>>>
        IN
        <<<<TRUE>>, <<FALSE>>>>)[
          1
        ])
        -> "default_OF_MODEL")
      \notin { "value1_OF_MODEL", "value2_OF_MODEL" }
      <=> FALSE
    THEN { "1", "2", "3" }
    ELSE { "1", "2", "3" })

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (label9 ::
        { <<1, 1, <<"1", "2", "3">>, <<{1}, {2}, {3}>>>>[3][1], "", "", "" })
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ <<TRUE, FALSE>>[
          ((Head([
            ((SubSeq((Tail((CHOOSE bound10 \in { <<
                1, [
                  indexedArg11 \in
                    {[field2 |-> {{"value1_OF_MODEL"}},
                      field3 |-> 1,
                      field4 |-> "1",
                      field5 |-> "1",
                      field6 |-> {[field7 |-> "value1_OF_MODEL"]}]} |->
                    <<<<<<<<<<1>>>>>>>>>>
                ]
              >>,
              <<
                2, [
                  indexedArg12 \in
                    {[field2 |-> {{"value2_OF_MODEL"}},
                      field3 |-> 2,
                      field4 |-> "2",
                      field5 |-> "2",
                      field6 |-> {[field7 |-> "value2_OF_MODEL"]}]} |->
                    <<<<<<<<<<2>>>>>>>>>>
                ]
              >>,
              <<
                3, [
                  indexedArg13 \in
                    {[field2 |-> {{"value3_OF_MODEL"}},
                      field3 |-> 3,
                      field4 |-> "3",
                      field5 |-> "3",
                      field6 |-> {[field7 |-> "value3_OF_MODEL"]}]} |->
                    <<<<<<<<<<3>>>>>>>>>>
                ]
              >> }:
              FALSE)[
              2
            ][
              [field2 |-> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                field3 |-> 1,
                field4 |-> var0,
                field5 |-> "",
                field6 |->
                  { [field7 |-> "value1_OF_MODEL"],
                    [field7 |-> "value2_OF_MODEL"] }]
            ][
              1
            ])), 1, 1))[
              1
            ]
              \o <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>)[
              1
            ] EXCEPT
              ![1] = <<1, 2, 3>>
          ]))[
            1
          ]
            + 1)
        ]
        /\ var0' \in { "1", "2", "3" }
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == [ terminalArg3 \in { "1", "2", "3" } |-> FALSE ][var0]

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
