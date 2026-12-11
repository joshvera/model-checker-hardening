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
  var1

VARIABLE
  (*
    @type: <<Bool>>;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, Seq(<<<<Int>>>>)) => Str);
*)
Op5(parameter3, parameter4) ==
  (CASE parameter3 -> <<FALSE, "", [field0 |-> <<"default_OF_MODEL">>]>>)[2]

(*
  @type: ((Int) => Bool);
*)
Act15(actionArg14) ==
  var0'
    \in { (label16 ::
        <<
          (IF <<>>[
            (Cardinality(((CASE FALSE -> { {"1"}, {"2"}, {"3"} })
              \ { {"1"}, {"2"}, {"3"} })))
          ]
          THEN <<var0>>
          ELSE <<{ 1, 2, 3 }>>), <<var0>>, <<{ 1, 2, 3 }>>, <<var0>>
        >>[
          actionArg14
        ])[
        1
      ],
      { 1, 2, 3 } }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {
        (mapped17):
          mapped17 \in {},
          mapped18 \in
            UNION {(CHOOSE bound19 \in { [
                terminalArg20 \in { <<TRUE>>, <<FALSE>> } |->
                  { <<TRUE>>, <<FALSE>> }
              ],
              [
                terminalArg21 \in { <<TRUE>>, <<FALSE>> } |->
                  { <<TRUE>>, <<FALSE>> }
              ],
              [
                terminalArg22 \in { <<TRUE>>, <<FALSE>> } |->
                  { <<TRUE>>, <<FALSE>> }
              ],
              [
                terminalArg23 \in { <<TRUE>>, <<FALSE>> } |->
                  { <<TRUE>>, <<FALSE>> }
              ] }:
              FALSE)[
              <<FALSE>>
            ]}
      }
    /\ var1 = 1
    /\ var2 = <<FALSE>>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam24 \in (CASE \E q25 \in {[
          [
            terminalArg56 \in
              { [
                  indexedArg57 \in {1} |->
                    [ indexedArg58 \in {"value1_OF_MODEL"} |-> TRUE ]
                ],
                [
                  indexedArg59 \in {2} |->
                    [ indexedArg60 \in {"value2_OF_MODEL"} |-> FALSE ]
                ],
                [
                  indexedArg61 \in {3} |->
                    [ indexedArg62 \in {"value3_OF_MODEL"} |-> TRUE ]
                ] } |->
              <<
                [field6 |-> "1", field7 |-> 1, field8 |-> "1", field9 |-> 1], [field6 |->
                    "2",
                  field7 |-> 2,
                  field8 |-> "2",
                  field9 |-> 2], [field6 |-> "3",
                  field7 |-> 3,
                  field8 |-> "3",
                  field9 |-> 3]
              >>
          ] EXCEPT
            ![(Head((label26 ::
              (SubSeq(<<
                <<
                  [field10 |->
                      <<
                        [
                          indexedArg27 \in {1} |->
                            [ indexedArg28 \in {"value1_OF_MODEL"} |-> TRUE ]
                        ]
                      >>,
                    field11 |-> TRUE], [field10 |->
                      <<
                        [
                          indexedArg29 \in {2} |->
                            [ indexedArg30 \in {"value2_OF_MODEL"} |-> FALSE ]
                        ]
                      >>,
                    field11 |-> FALSE], [field10 |->
                      <<
                        [
                          indexedArg31 \in {3} |->
                            [ indexedArg32 \in {"value3_OF_MODEL"} |-> TRUE ]
                        ]
                      >>,
                    field11 |-> TRUE]
                >>, (label33 ::
                  ((LET (*
                    @type: ((Seq(MODEL), Str, (Bool -> Bool)) => Seq({ field10: Seq((Int -> (MODEL -> Bool))), field11: Bool }));
                  *)
                  LocalOp37(parameter34, parameter35, parameter36) ==
                    <<
                      [field10 |->
                          <<
                            [
                              indexedArg38 \in {1} |->
                                [
                                  indexedArg39 \in {"value1_OF_MODEL"} |->
                                    TRUE
                                ]
                            ]
                          >>,
                        field11 |-> TRUE], [field10 |->
                          <<
                            [
                              indexedArg40 \in {2} |->
                                [
                                  indexedArg41 \in {"value2_OF_MODEL"} |->
                                    FALSE
                                ]
                            ]
                          >>,
                        field11 |-> FALSE], [field10 |->
                          <<
                            [
                              indexedArg42 \in {3} |->
                                [
                                  indexedArg43 \in {"value3_OF_MODEL"} |->
                                    TRUE
                                ]
                            ]
                          >>,
                        field11 |-> TRUE]
                    >>
                  IN
                  Tail(<<
                    [field10 |->
                        <<
                          [
                            indexedArg44 \in {1} |->
                              [ indexedArg45 \in {"value1_OF_MODEL"} |-> TRUE ]
                          ]
                        >>,
                      field11 |-> TRUE], [field10 |->
                        <<
                          [
                            indexedArg46 \in {2} |->
                              [ indexedArg47 \in {"value2_OF_MODEL"} |-> FALSE ]
                          ]
                        >>,
                      field11 |-> FALSE], [field10 |->
                        <<
                          [
                            indexedArg48 \in {3} |->
                              [ indexedArg49 \in {"value3_OF_MODEL"} |-> TRUE ]
                          ]
                        >>,
                      field11 |-> TRUE]
                  >>))
                    \o <<
                      [field10 |->
                          <<
                            [
                              indexedArg50 \in {1} |->
                                [
                                  indexedArg51 \in {"value1_OF_MODEL"} |->
                                    TRUE
                                ]
                            ]
                          >>,
                        field11 |-> TRUE], [field10 |->
                          <<
                            [
                              indexedArg52 \in {2} |->
                                [
                                  indexedArg53 \in {"value2_OF_MODEL"} |->
                                    FALSE
                                ]
                            ]
                          >>,
                        field11 |-> FALSE], [field10 |->
                          <<
                            [
                              indexedArg54 \in {3} |->
                                [
                                  indexedArg55 \in {"value3_OF_MODEL"} |->
                                    TRUE
                                ]
                            ]
                          >>,
                        field11 |-> TRUE]
                    >>))
              >>, 1, var1)))))[
              1
            ][
              "field10"
            ][
              var1
            ]] =
              <<
                [field6 |-> "1", field7 |-> 1, field8 |-> "1", field9 |-> 1], [field6 |->
                    "2",
                  field7 |-> 2,
                  field8 |-> "2",
                  field9 |-> 2], [field6 |-> "3",
                  field7 |-> 3,
                  field8 |-> "3",
                  field9 |-> 3]
              >>
        ]}:
          FALSE
          -> [
            terminalArg63 \in { 1, 2, 3 } |->
              { "value1_OF_MODEL", "value2_OF_MODEL" }
          ])[
        1
      ]:
        step < 5
          /\ var0' = { 1, 2, 3 }
          /\ UNCHANGED (<<var1, var2>>)
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  \A q6 \in {(IF CHOOSE bound7 \in { FALSE, FALSE, FALSE }: bound7
  THEN [
    terminalArg8 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
      <<
        <<
          [ terminalArg9 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |-> var1 ],
          [field1 |-> FALSE,
            field2 |-> "",
            field3 |-> FALSE,
            field4 |-> FALSE,
            field5 |-> step], [ terminalArg10 \in { "1", "2", "3" } |-> 1 ], "default_OF_MODEL"
        >>
      >>
  ]
  ELSE [
    terminalArg11 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
      <<
        <<
          [
            terminalArg12 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
              var1
          ], [field1 |-> FALSE,
            field2 |-> "",
            field3 |-> FALSE,
            field4 |-> FALSE,
            field5 |-> step], [ terminalArg13 \in { "1", "2", "3" } |-> 1 ], "default_OF_MODEL"
        >>
      >>
  ])[
    "default_OF_MODEL"
  ]}:
    FALSE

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
