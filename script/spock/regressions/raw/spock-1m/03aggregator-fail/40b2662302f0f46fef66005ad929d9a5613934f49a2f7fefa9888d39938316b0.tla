------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq({ field0: MODEL, field1: Int, field2: MODEL, field3: <<Bool, Str>> });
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
Act19 == var0' \in {<<>>}

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in DOMAIN ((Head((IF (LET (*
        @type: (() => MODEL);
      *)
      LocalOp20 ==
        (label21 ::
          [
            [
              terminalArg22 \in { TRUE, FALSE } |->
                [field16 |-> <<"default_OF_MODEL">>]
            ][
              FALSE
            ][
              "field16"
            ] EXCEPT
              ![1] = "default_OF_MODEL"
          ])[
          1
        ]
      IN
      <<TRUE, FALSE>>)[
        1
      ]
      THEN <<
        <<
          [
            indexedArg23 \in
              {<<
                [field0 |-> "value1_OF_MODEL",
                  field1 |-> 1,
                  field2 |-> "value1_OF_MODEL",
                  field3 |-> <<TRUE, "1">>]
              >>} |->
              [
                indexedArg24 \in {"value1_OF_MODEL"} |->
                  [field12 |-> 1,
                    field13 |-> <<1, TRUE>>,
                    field14 |-> "1",
                    field15 |-> 1]
              ]
          ]
        >>, <<
          [
            indexedArg25 \in
              {<<
                [field0 |-> "value2_OF_MODEL",
                  field1 |-> 2,
                  field2 |-> "value2_OF_MODEL",
                  field3 |-> <<FALSE, "2">>]
              >>} |->
              [
                indexedArg26 \in {"value2_OF_MODEL"} |->
                  [field12 |-> 2,
                    field13 |-> <<2, FALSE>>,
                    field14 |-> "2",
                    field15 |-> 2]
              ]
          ]
        >>, <<
          [
            indexedArg27 \in
              {<<
                [field0 |-> "value3_OF_MODEL",
                  field1 |-> 3,
                  field2 |-> "value3_OF_MODEL",
                  field3 |-> <<TRUE, "3">>]
              >>} |->
              [
                indexedArg28 \in {"value3_OF_MODEL"} |->
                  [field12 |-> 3,
                    field13 |-> <<3, TRUE>>,
                    field14 |-> "3",
                    field15 |-> 3]
              ]
          ]
        >>
      >>
      ELSE <<
        <<
          [
            indexedArg29 \in
              {<<
                [field0 |-> "value1_OF_MODEL",
                  field1 |-> 1,
                  field2 |-> "value1_OF_MODEL",
                  field3 |-> <<TRUE, "1">>]
              >>} |->
              [
                indexedArg30 \in {"value1_OF_MODEL"} |->
                  [field12 |-> 1,
                    field13 |-> <<1, TRUE>>,
                    field14 |-> "1",
                    field15 |-> 1]
              ]
          ]
        >>, <<
          [
            indexedArg31 \in
              {<<
                [field0 |-> "value2_OF_MODEL",
                  field1 |-> 2,
                  field2 |-> "value2_OF_MODEL",
                  field3 |-> <<FALSE, "2">>]
              >>} |->
              [
                indexedArg32 \in {"value2_OF_MODEL"} |->
                  [field12 |-> 2,
                    field13 |-> <<2, FALSE>>,
                    field14 |-> "2",
                    field15 |-> 2]
              ]
          ]
        >>, <<
          [
            indexedArg33 \in
              {<<
                [field0 |-> "value3_OF_MODEL",
                  field1 |-> 3,
                  field2 |-> "value3_OF_MODEL",
                  field3 |-> <<TRUE, "3">>]
              >>} |->
              [
                indexedArg34 \in {"value3_OF_MODEL"} |->
                  [field12 |-> 3,
                    field13 |-> <<3, TRUE>>,
                    field14 |-> "3",
                    field15 |-> 3]
              ]
          ]
        >>
      >>)))[
        1
      ])
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (CASE { (CASE IF LET (*
                @type: (() => { field17: Bool });
              *)
              LocalOp35 ==
                (CHOOSE bound36 \in ({[
                  (CHOOSE bound37 \in {}:
                    ~((CASE (CASE <<
                            <<
                              [
                                <<
                                  [
                                    bound37[1] EXCEPT
                                      ![LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp38 == FALSE
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp39 == ""
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp40 == ""
                                      IN
                                      ""] =
                                        CHOOSE bound41 \in { [field17 |-> TRUE],
                                          [field17 |-> FALSE] }:
                                          FALSE
                                  ], (label42(bound37) ::
                                    [field22 |->
                                        [field18 |->
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>]][
                                      "field22"
                                    ]), 1, "default_OF_MODEL"
                                >>[
                                  1
                                ] EXCEPT
                                  ![""] = [field17 |-> FALSE]
                              ]
                            >>[
                              1
                            ], [field18 |->
                                <<"value1_OF_MODEL", "value2_OF_MODEL">>], 1, "default_OF_MODEL"
                          >>[
                            3
                          ]
                            > 1
                            -> [field20 |->
                                [
                                  terminalArg43 \in
                                    { [field19 |-> TRUE], [field19 |-> FALSE] } |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                ],
                              field21 |->
                                { "value1_OF_MODEL", "value2_OF_MODEL" }])[
                          "field21"
                        ]
                          \subseteq { "value1_OF_MODEL", "value2_OF_MODEL" }
                        -> [field17 |-> FALSE])[
                      "field17"
                    ]))[
                    1
                  ] EXCEPT
                    ![""] = [field17 |-> FALSE]
                ]}
                  \ { [ indexedArg44 \in {"1"} |-> [field17 |-> TRUE] ],
                    [ indexedArg45 \in {"2"} |-> [field17 |-> FALSE] ],
                    [ indexedArg46 \in {"3"} |-> [field17 |-> TRUE] ] })
                  \intersect { [ indexedArg47 \in {"1"} |-> [field17 |-> TRUE] ],
                    [ indexedArg48 \in {"2"} |-> [field17 |-> FALSE] ],
                    [ indexedArg49 \in {"3"} |-> [field17 |-> TRUE] ] }:
                  FALSE)[
                  ""
                ]
              IN
              FALSE
              THEN FALSE
              ELSE FALSE
                -> FALSE),
            FALSE,
            FALSE,
            FALSE,
            FALSE,
            FALSE }
            \subseteq { TRUE, FALSE }
            -> FALSE)
        /\ Act19
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (label1 ::
    [
      (IF \E q2 \in DOMAIN ([
        arg3 \in {(label4 :: [ terminalArg5 \in { TRUE, FALSE } |-> step ])} |->
          CASE FALSE
              -> IF \A q6 \in (label7(arg3) ::
                (label8 ::
                  ([field10 |-> <<{1}, {2}, {3}>>, field11 |-> <<FALSE>>][
                    "field10"
                  ]
                    \o <<{1}, {2}, {3}>>)))[
                1
              ]:
                FALSE
              THEN [field4 |-> { 1, 2, 3 },
                field5 |->
                  [
                    terminalArg9 \in
                      { [field6 |-> "value1_OF_MODEL"],
                        [field6 |-> "value2_OF_MODEL"] } |->
                      <<1, 2, 3>>
                  ],
                field7 |-> "default_OF_MODEL",
                field8 |-> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                field9 |->
                  [
                    terminalArg10 \in
                      { [ indexedArg11 \in {"1"} |-> TRUE ],
                        [ indexedArg12 \in {"2"} |-> FALSE ],
                        [ indexedArg13 \in {"3"} |-> TRUE ] } |->
                      step
                  ]]
              ELSE [field4 |-> { 1, 2, 3 },
                field5 |->
                  [
                    terminalArg14 \in
                      { [field6 |-> "value1_OF_MODEL"],
                        [field6 |-> "value2_OF_MODEL"] } |->
                      <<1, 2, 3>>
                  ],
                field7 |-> "default_OF_MODEL",
                field8 |-> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                field9 |->
                  [
                    terminalArg15 \in
                      { [ indexedArg16 \in {"1"} |-> TRUE ],
                        [ indexedArg17 \in {"2"} |-> FALSE ],
                        [ indexedArg18 \in {"3"} |-> TRUE ] } |->
                      1
                  ]]
      ]):
        FALSE
      THEN <<FALSE, "">>
      ELSE <<FALSE, "">>) EXCEPT
        ![2] = ""
    ])[
    1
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
