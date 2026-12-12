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
  step

(*
  @type: (() => Bool);
*)
Op1 ==
  (CHOOSE bound2 \in { ((LET (*
      @type: ((Int, (({ field0: Int, field1: Seq(MODEL) }) => Bool)) => Seq(Seq(Seq(Bool))));
    *)
    LocalOp5(parameter3, parameter4(_)) == <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
    IN
    Head(<<<<<<TRUE>>>>, <<<<FALSE>>>>>>)))[
      1
    ],
    <<TRUE, FALSE>>,
    <<TRUE, FALSE>> }:
    FALSE)[
    1
  ]

(*
  @type: ((Str) => Bool);
*)
Act12(actionArg11) ==
  var0'
    \in { [
        <<
          var0, [
            terminalArg13 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
              actionArg11
          ]
        >> EXCEPT
          ![2] =
            [
              [
                arg14 \in
                  { ([field2 |-> "default_OF_MODEL", field3 |-> <<TRUE, FALSE>>][
                      "field2"
                    ]
                      \in { "value1_OF_MODEL", "value2_OF_MODEL" }),
                    FALSE,
                    FALSE } |->
                  [
                    terminalArg15 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      ""
                  ]
              ] EXCEPT
                ![FALSE] =
                  [
                    terminalArg16 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      actionArg11
                  ]
            ][
              FALSE
            ]
      ][
        1
      ],
      var0 }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {
        ("default_OF_MODEL"):
          mapped17 \in
            { (((LET (*
                @type: ((Int, Set(Str)) => { field4: Set(MODEL) });
              *)
              LocalOp20(parameter18, parameter19) ==
                label21 ::
                  (Head(<<
                    [field4 |-> {"value1_OF_MODEL"}], [field4 |->
                        {"value2_OF_MODEL"}]
                  >>))
              IN
              1)
                * 1)
                ^ 1),
              1,
              1,
              1,
              1 }
      }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ Act12([
          ((label22 ::
            (CHOOSE bound23 \in {(Head((CASE (IF FALSE THEN 1 ELSE 1) >= 1
                -> <<
                  [
                    indexedArg24 \in {<<<<"1">>>>} |->
                      <<
                        [field8 |->
                            <<
                              1, <<TRUE>>, {"value1_OF_MODEL"}, [
                                indexedArg25 \in {TRUE} |->
                                  "1"
                              ], "value1_OF_MODEL"
                            >>,
                          field9 |->
                            [field6 |-> [field5 |-> "1"],
                              field7 |-> {"value1_OF_MODEL"}],
                          field10 |-> <<<<"value1_OF_MODEL", TRUE, 1>>>>]
                      >>
                  ], [
                    indexedArg26 \in {<<<<"2">>>>} |->
                      <<
                        [field8 |->
                            <<
                              2, <<FALSE>>, {"value2_OF_MODEL"}, [
                                indexedArg27 \in {FALSE} |->
                                  "2"
                              ], "value2_OF_MODEL"
                            >>,
                          field9 |->
                            [field6 |-> [field5 |-> "2"],
                              field7 |-> {"value2_OF_MODEL"}],
                          field10 |-> <<<<"value2_OF_MODEL", FALSE, 2>>>>]
                      >>
                  ], [
                    indexedArg28 \in {<<<<"3">>>>} |->
                      <<
                        [field8 |->
                            <<
                              3, <<TRUE>>, {"value3_OF_MODEL"}, [
                                indexedArg29 \in {TRUE} |->
                                  "3"
                              ], "value3_OF_MODEL"
                            >>,
                          field9 |->
                            [field6 |-> [field5 |-> "3"],
                              field7 |-> {"value3_OF_MODEL"}],
                          field10 |-> <<<<"value3_OF_MODEL", TRUE, 3>>>>]
                      >>
                  ]
                >>)))}:
              FALSE))[
            <<<<"1", "2", "3">>>>
          ]
            \o <<
              [field8 |->
                  <<
                    1, <<TRUE>>, {"value1_OF_MODEL"}, [
                      indexedArg30 \in {TRUE} |->
                        "1"
                    ], "value1_OF_MODEL"
                  >>,
                field9 |->
                  [field6 |-> [field5 |-> "1"], field7 |-> {"value1_OF_MODEL"}],
                field10 |-> <<<<"value1_OF_MODEL", TRUE, 1>>>>], [field8 |->
                  <<
                    2, <<FALSE>>, {"value2_OF_MODEL"}, [
                      indexedArg31 \in {FALSE} |->
                        "2"
                    ], "value2_OF_MODEL"
                  >>,
                field9 |->
                  [field6 |-> [field5 |-> "2"], field7 |-> {"value2_OF_MODEL"}],
                field10 |-> <<<<"value2_OF_MODEL", FALSE, 2>>>>], [field8 |->
                  <<
                    3, <<TRUE>>, {"value3_OF_MODEL"}, [
                      indexedArg32 \in {TRUE} |->
                        "3"
                    ], "value3_OF_MODEL"
                  >>,
                field9 |->
                  [field6 |-> [field5 |-> "3"], field7 |-> {"value3_OF_MODEL"}],
                field10 |-> <<<<"value3_OF_MODEL", TRUE, 3>>>>]
            >>)[
            1
          ][
            "field9"
          ] EXCEPT
            !["field7"] = { "value1_OF_MODEL", "value2_OF_MODEL" }
        ][
          "field6"
        ][
          "field5"
        ])
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  ~(step <= step)
    => (LET (*
        @type: ((Str) => Bool);
      *)
      LocalOp7(parameter6) == label8 :: (step > 1)
      IN
      LET (*@type: (() => Bool); *) LocalOp9 == step < step IN
      LET (*@type: (() => Bool); *) LocalOp10 == CASE ~FALSE -> FALSE IN FALSE)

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
