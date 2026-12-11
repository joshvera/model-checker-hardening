------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(Seq(Seq(MODEL)));
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  var1

VARIABLE
  (*
    @type: MODEL;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Set({ field0: Str, field1: Seq(Bool) }));
*)
Op3 ==
  { [field0 |-> "", field1 |-> <<TRUE, FALSE>>],
    (Head(<<
      [field0 |-> "1", field1 |-> <<TRUE>>], [field0 |-> "2",
        field1 |-> <<FALSE>>], [field0 |-> "3", field1 |-> <<TRUE>>]
    >>)),
    [field0 |-> "", field1 |-> <<TRUE, FALSE>>],
    [field0 |-> "", field1 |-> <<TRUE, FALSE>>],
    [field0 |-> "", field1 |-> <<TRUE, FALSE>>],
    [field0 |-> "", field1 |-> <<TRUE, FALSE>>],
    [field0 |-> "", field1 |-> <<TRUE, FALSE>>] }
    \intersect { [field0 |-> "1", field1 |-> <<TRUE>>],
      [field0 |-> "2", field1 |-> <<FALSE>>],
      [field0 |-> "3", field1 |-> <<TRUE>>] }

(*
  @type: ((Set(Bool)) => Bool);
*)
Act6(actionArg5) ==
  var0'
    = {[
      (Head(<<>>)) EXCEPT
        ![0] = <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>[var1]
    ]}

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = { [field3 |->
            [field4 |->
                [field2 |-> <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>]][
              "field4"
            ]][
          "field3"
        ][
          "field2"
        ],
        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>> }
    /\ var1 = 1
    /\ var2 = "default_OF_MODEL"
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var1' = 3
        /\ var2'
          = [
            [
              terminalArg11 \in { <<1>>, <<2>>, <<3>> } |->
                [
                  terminalArg12 \in
                    { <<
                        {[ indexedArg13 \in {"value1_OF_MODEL"} |-> "1" ]}, [field5 |->
                            <<1, "value1_OF_MODEL">>,
                          field6 |-> {"value1_OF_MODEL"}]
                      >>,
                      <<
                        {[ indexedArg14 \in {"value2_OF_MODEL"} |-> "2" ]}, [field5 |->
                            <<2, "value2_OF_MODEL">>,
                          field6 |-> {"value2_OF_MODEL"}]
                      >>,
                      <<
                        {[ indexedArg15 \in {"value3_OF_MODEL"} |-> "3" ]}, [field5 |->
                            <<3, "value3_OF_MODEL">>,
                          field6 |-> {"value3_OF_MODEL"}]
                      >> } |->
                    "default_OF_MODEL"
                ]
            ] EXCEPT
              ![<<(CASE var1 > 1 -> var1)>>] =
                [
                  terminalArg7 \in
                    { <<
                        {[ indexedArg8 \in {"value1_OF_MODEL"} |-> "1" ]}, [field5 |->
                            <<1, "value1_OF_MODEL">>,
                          field6 |-> {"value1_OF_MODEL"}]
                      >>,
                      <<
                        {[ indexedArg9 \in {"value2_OF_MODEL"} |-> "2" ]}, [field5 |->
                            <<2, "value2_OF_MODEL">>,
                          field6 |-> {"value2_OF_MODEL"}]
                      >>,
                      <<
                        {[ indexedArg10 \in {"value3_OF_MODEL"} |-> "3" ]}, [field5 |->
                            <<3, "value3_OF_MODEL">>,
                          field6 |-> {"value3_OF_MODEL"}]
                      >> } |->
                    var2
                ]
          ][
            <<1>>
          ][
            <<
              { [ indexedArg16 \in {"value1_OF_MODEL"} |-> "1" ],
                [ indexedArg17 \in {"value2_OF_MODEL"} |-> "2" ],
                [ indexedArg18 \in {"value3_OF_MODEL"} |-> "3" ] }, [field5 |->
                  <<var1, var2>>,
                field6 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }]
            >>
          ]
        /\ UNCHANGED var0
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  TRUE <=> (label4 :: (({var1} \subseteq Nat) /\ FALSE \notin { TRUE, FALSE }))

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
