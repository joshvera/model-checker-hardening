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
  @type: (() => <<Seq(<<Str>>)>>);
*)
Op1 ==
  CHOOSE bound2 \in {
    filtered3 \in
      { <<<<<<"1">>, <<"2">>, <<"3">>>>>>,
        <<<<<<"1">>, <<"2">>, <<"3">>>>>>,
        <<<<<<"1">>, <<"2">>, <<"3">>>>>> }:
      FALSE
  }:
    FALSE

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { ((LET (*
          @type: (() => Seq(Str));
        *)
        LocalOp10 == [field1 |-> <<"1", "2", "3">>]["field1"]
        IN
        <<"1", "2", "3">>)
          \o <<"1", "2", "3">>)[
          1
        ],
        "",
        "",
        "",
        "" }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam11 \in { (Len((CHOOSE bound12 \in {(SubSeq(((label13 ::
          <<
            [field2 |-> <<1, 1, 1>>,
              field3 |-> <<"value1_OF_MODEL">>,
              field4 |-> "value1_OF_MODEL",
              field5 |-> "value1_OF_MODEL",
              field6 |-> "value1_OF_MODEL"], [field2 |-> <<2, 2, 2>>,
              field3 |-> <<"value2_OF_MODEL">>,
              field4 |-> "value2_OF_MODEL",
              field5 |-> "value2_OF_MODEL",
              field6 |-> "value2_OF_MODEL"], [field2 |-> <<3, 3, 3>>,
              field3 |-> <<"value3_OF_MODEL">>,
              field4 |-> "value3_OF_MODEL",
              field5 |-> "value3_OF_MODEL",
              field6 |-> "value3_OF_MODEL"]
          >>[
            1
          ])[
          "field3"
        ]
          \o <<"value1_OF_MODEL", "value2_OF_MODEL">>), 1, 1))}:
          FALSE))),
        1,
        1,
        1,
        1 }:
        step < 5 /\ var0' = "" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  [
    [
      terminalArg8 \in { "1", "2", "3" } |->
        [ terminalArg9 \in { TRUE, FALSE } |-> FALSE ]
    ] EXCEPT
      ![(LET (*
        @type: (({ field0: MODEL }, MODEL) => <<Str>>);
      *)
      LocalOp6(parameter4, parameter5) == <<var0>>
      IN
      <<"">>)[
        1
      ]] =
        [ terminalArg7 \in { TRUE, FALSE } |-> FALSE ]
  ][
    var0
  ][
    FALSE
  ]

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
