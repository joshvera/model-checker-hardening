------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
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
Init ==
  var0
      \in DOMAIN ([
        (IF (IF (LET (*
          @type: (() => Int);
        *)
        LocalOp30 ==
          (IF CHOOSE bound31 \in { ((CASE label32 ::
                (Head((Head((Head((Append((IF (Head((IF IF (CASE LET (*
                    @type: (() => Set({ field17: MODEL, field18: Bool, field19: { field20: Str, field21: Bool, field22: Int, field23: Bool } }));
                  *)
                  LocalOp33 ==
                    { [field17 |-> "value1_OF_MODEL",
                        field18 |-> TRUE,
                        field19 |->
                          [field20 |-> "1",
                            field21 |-> TRUE,
                            field22 |-> 1,
                            field23 |-> TRUE]],
                      [field17 |-> "value2_OF_MODEL",
                        field18 |-> FALSE,
                        field19 |->
                          [field20 |-> "2",
                            field21 |-> FALSE,
                            field22 |-> 2,
                            field23 |-> FALSE]],
                      [field17 |-> "value3_OF_MODEL",
                        field18 |-> TRUE,
                        field19 |->
                          [field20 |-> "3",
                            field21 |-> TRUE,
                            field22 |-> 3,
                            field23 |-> TRUE]] }
                  IN
                  LET (*
                    @type: ((((<<Int, Bool>> -> Bool) -> Bool)) => Bool);
                  *)
                  LocalOp35(parameter34) == FALSE
                  IN
                  FALSE
                    -> [field16 |-> FALSE])[
                  "field16"
                ]
                THEN FALSE
                ELSE FALSE
                THEN <<
                  [ indexedArg36 \in {"value1_OF_MODEL"} |-> TRUE ], [
                    indexedArg37 \in {"value2_OF_MODEL"} |->
                      FALSE
                  ]
                >>
                ELSE <<
                  [ indexedArg38 \in {"value1_OF_MODEL"} |-> TRUE ], [
                    indexedArg39 \in {"value2_OF_MODEL"} |->
                      FALSE
                  ]
                >>)))[
                  "default_OF_MODEL"
                ]
                THEN [field13 |-> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>,
                  field14 |-> <<[field12 |-> FALSE]>>,
                  field15 |-> FALSE]
                ELSE [field13 |-> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>,
                  field14 |-> <<[field12 |-> FALSE]>>,
                  field15 |-> FALSE])[
                  "field13"
                ], <<<<TRUE>>, <<FALSE>>>>))))))))
                -> [field11 |-> 1])[
              "field11"
            ]
              < 1),
            FALSE,
            FALSE,
            FALSE }:
            bound31
          THEN [field9 |-> 1,
            field10 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>]
          ELSE [field9 |-> 1,
            field10 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>])[
            "field9"
          ]
        IN
        "")
          \notin { "1", "2", "3" }
        THEN <<"default_OF_MODEL">>
        ELSE <<"default_OF_MODEL">>)[
          1
        ]
          = "default_OF_MODEL"
        THEN [field8 |->
            <<
              [field7 |->
                  <<FALSE, [ terminalArg40 \in { TRUE, FALSE } |-> FALSE ]>>]
            >>]
        ELSE [field8 |->
            <<
              [field7 |->
                  <<FALSE, [ terminalArg41 \in { TRUE, FALSE } |-> FALSE ]>>]
            >>])[
          "field8"
        ][
          1
        ] EXCEPT
          !["field7"] =
            <<FALSE, [ terminalArg42 \in { TRUE, FALSE } |-> FALSE ]>>
      ][
        "field7"
      ])
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ FALSE
        /\ (IF (LET (*@type: (() => Bool); *) LocalOp43 == var0 > var0 IN
        LET (*
          @type: (((Int -> Seq(Seq(MODEL)))) => { field24: MODEL, field25: Int });
        *)
        LocalOp45(parameter44) ==
          IF (IF ~IsFiniteSet((label46 ::
            { <<"default_OF_MODEL", 1>>,
              (IF var0 >= var0
              THEN <<"default_OF_MODEL", var0>>
              ELSE LET (*
                @type: (() => <<MODEL, Int>>);
              *)
              LocalOp47 ==
                (label48 ::
                  (IF Cardinality((IF \A q49 \in { [field32 |->
                        <<[ indexedArg50 \in {"1"} |-> "value1_OF_MODEL" ]>>,
                      field33 |-> <<1>>,
                      field34 |-> 1,
                      field35 |-> <<[ indexedArg51 \in {"1"} |-> TRUE ]>>,
                      field36 |-> 1],
                    [field32 |->
                        <<[ indexedArg52 \in {"2"} |-> "value2_OF_MODEL" ]>>,
                      field33 |-> <<2>>,
                      field34 |-> 2,
                      field35 |-> <<[ indexedArg53 \in {"2"} |-> FALSE ]>>,
                      field36 |-> 2],
                    [field32 |->
                        <<[ indexedArg54 \in {"3"} |-> "value3_OF_MODEL" ]>>,
                      field33 |-> <<3>>,
                      field34 |-> 3,
                      field35 |-> <<[ indexedArg55 \in {"3"} |-> TRUE ]>>,
                      field36 |-> 3] }:
                    label56(q49) ::
                      ((LET (*
                        @type: ((Set(MODEL), MODEL) => Int);
                      *)
                      LocalOp59(parameter57, parameter58) ==
                        Len((IF [field39 |-> 1,
                          field40 |-> q49,
                          field41 |-> FALSE][
                          "field40"
                        ][
                          "field34"
                        ]
                          >= var0
                        THEN IF <<
                          [field43 |-> "",
                            field44 |->
                              [
                                terminalArg60 \in
                                  { [ indexedArg61 \in {"1"} |-> "1" ],
                                    [ indexedArg62 \in {"2"} |-> "2" ],
                                    [ indexedArg63 \in {"3"} |-> "3" ] } |->
                                  [field42 |-> FALSE]
                              ],
                            field45 |-> FALSE,
                            field46 |-> FALSE]
                        >>[
                          1
                        ][
                          "field46"
                        ]
                        THEN IF FALSE
                        THEN IF FALSE
                        THEN <<
                          <<<<[field37 |-> TRUE, field38 |-> "1"]>>>>, <<
                            <<[field37 |-> FALSE, field38 |-> "2"]>>
                          >>, <<<<[field37 |-> TRUE, field38 |-> "3"]>>>>
                        >>
                        ELSE <<
                          <<<<[field37 |-> TRUE, field38 |-> "1"]>>>>, <<
                            <<[field37 |-> FALSE, field38 |-> "2"]>>
                          >>, <<<<[field37 |-> TRUE, field38 |-> "3"]>>>>
                        >>
                        ELSE <<
                          <<<<[field37 |-> TRUE, field38 |-> "1"]>>>>, <<
                            <<[field37 |-> FALSE, field38 |-> "2"]>>
                          >>, <<<<[field37 |-> TRUE, field38 |-> "3"]>>>>
                        >>
                        ELSE <<>>
                        ELSE [
                          (SubSeq([
                            <<
                              <<<<[field37 |-> TRUE, field38 |-> "1"]>>>>, <<
                                <<[field37 |-> FALSE, field38 |-> "2"]>>
                              >>, <<<<[field37 |-> TRUE, field38 |-> "3"]>>>>
                            >> EXCEPT
                              ![1] =
                                <<
                                  <<[field37 |-> TRUE, field38 |-> "1"]>>, <<
                                    [field37 |-> FALSE, field38 |-> "2"]
                                  >>, <<[field37 |-> TRUE, field38 |-> "3"]>>
                                >>
                          ], (label64 :: var0), (IF FALSE THEN 1 ELSE var0))) EXCEPT
                            ![CHOOSE bound65 \in CHOOSE bound66 \in { {1},
                              {2},
                              {3} }:
                              FALSE:
                              IF FALSE THEN FALSE ELSE FALSE] =
                              (IF FALSE
                              THEN <<
                                <<
                                  <<[field37 |-> TRUE, field38 |-> "1"]>>, <<
                                    [field37 |-> FALSE, field38 |-> "2"]
                                  >>, <<[field37 |-> TRUE, field38 |-> "3"]>>
                                >>
                              >>
                              ELSE <<
                                <<
                                  <<[field37 |-> TRUE, field38 |-> "1"]>>, <<
                                    [field37 |-> FALSE, field38 |-> "2"]
                                  >>, <<[field37 |-> TRUE, field38 |-> "3"]>>
                                >>
                              >>)[
                                1
                              ]
                        ]))
                      IN
                      LET (*
                        @type: (() => (MODEL -> Int));
                      *)
                      LocalOp67 ==
                        [
                          terminalArg68 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            1
                        ]
                      IN
                      var0)
                        <= var0 * var0)
                  THEN <<
                    (Tail((IF (((label69 :: (FALSE)) => FALSE)
                      => var0 >= <<>>[<<FALSE, var0>>[2]])
                      /= FALSE
                    THEN Tail(<<
                      { (LET (*
                          @type: (() => MODEL);
                        *)
                        LocalOp70 ==
                          IF FALSE
                          THEN "default_OF_MODEL"
                          ELSE "default_OF_MODEL"
                        IN
                        <<>>),
                        (SubSeq((label71 ::
                          <<
                            [field30 |-> 1, field31 |-> {"1"}], [field30 |-> 2,
                              field31 |-> {"2"}], [field30 |-> 3,
                              field31 |-> {"3"}]
                          >>), var0, var0)),
                        [
                          terminalArg72 \in
                            { <<{<<"value1_OF_MODEL">>}>>,
                              <<{<<"value2_OF_MODEL">>}>> } |->
                            <<
                              <<[field30 |-> 1, field31 |-> {"1"}]>>, <<
                                [field30 |-> 2, field31 |-> {"2"}]
                              >>
                            >>
                        ][
                          <<{ <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }>>
                        ][
                          (Len(<<
                            {[ indexedArg73 \in {TRUE} |-> TRUE ]}, {[
                              indexedArg74 \in {FALSE} |->
                                FALSE
                            ]}
                          >>))
                        ] }
                    >>)
                    ELSE <<
                      {<<[field30 |-> 1, field31 |-> {"1"}]>>}, {<<
                        [field30 |-> 2, field31 |-> {"2"}]
                      >>}, {<<[field30 |-> 3, field31 |-> {"3"}]>>}
                    >>)))
                  >>[
                    1
                  ]
                  ELSE <<
                    {<<[field30 |-> 1, field31 |-> {"1"}]>>}, {<<
                      [field30 |-> 2, field31 |-> {"2"}]
                    >>}, {<<[field30 |-> 3, field31 |-> {"3"}]>>}
                  >>)[
                    1
                  ])
                    >= var0
                  THEN [field29 |->
                      [
                        terminalArg75 \in { 1, 2, 3 } |->
                          <<"default_OF_MODEL", 1>>
                      ]]
                  ELSE [field29 |->
                      [
                        terminalArg76 \in { 1, 2, 3 } |->
                          <<"default_OF_MODEL", var0>>
                      ]])[
                    "field29"
                  ])[
                  1
                ]
              IN
              <<"default_OF_MODEL", var0>>),
              <<"default_OF_MODEL", 1>>,
              <<"default_OF_MODEL", var0>> }))
          THEN [field27 |-> FALSE,
            field28 |->
              <<
                [field26 |-> "value1_OF_MODEL"], [field26 |-> "value2_OF_MODEL"]
              >>]
          ELSE [field27 |-> FALSE,
            field28 |->
              <<
                [field26 |-> "value1_OF_MODEL"], [field26 |-> "value2_OF_MODEL"]
              >>])[
            "field27"
          ]
          THEN [field24 |-> "default_OF_MODEL", field25 |-> 1]
          ELSE [field24 |-> "default_OF_MODEL", field25 |-> var0]
        IN
        <<1>>)[
          1
        ]
          * var0
          >= 1
        THEN FALSE
        ELSE FALSE)
        /\ var0' = 1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  <<
    (SubSeq(<<
      [
        arg1 \in {var0} |->
          2
            \div [
              (Tail([
                (Head((label2(arg1) ::
                  (label3 ::
                    [
                      arg4 \in
                        { (label5 :: FALSE),
                          (label6 ::
                            <<[field1 |-> TRUE], [field1 |-> FALSE]>>[
                              ((var0 + step)
                                - (label7 ::
                                  [field2 |->
                                      LET (*
                                        @type: (() => { field3: (<<Bool, Str>> -> Str) });
                                      *)
                                      LocalOp8 ==
                                        [field3 |->
                                            [
                                              terminalArg9 \in
                                                { <<TRUE, "1">>,
                                                  <<FALSE, "2">>,
                                                  <<TRUE, "3">> } |->
                                                ""
                                            ]]
                                      IN
                                      step])[
                                  "field2"
                                ]
                                  \div var0)
                            ])[
                            "field1"
                          ] } |->
                        CHOOSE bound10 \in {(IF arg4
                        THEN Head((Head(<<
                          <<
                            <<
                              [field0 |->
                                  [ indexedArg11 \in {"1"} |-> <<<<<<1>>>>>> ]]
                            >>
                          >>, <<
                            <<
                              [field0 |->
                                  [ indexedArg12 \in {"2"} |-> <<<<<<2>>>>>> ]]
                            >>
                          >>, <<
                            <<
                              [field0 |->
                                  [ indexedArg13 \in {"3"} |-> <<<<<<3>>>>>> ]]
                            >>
                          >>
                        >>))[
                          <<1, 2, 3>>[
                            (CHOOSE bound14 \in { ((label15(arg4) ::
                                [
                                  arg16 \in
                                    UNION ([field4 |->
                                        [
                                          terminalArg17 \in
                                            { {"1"}, {"2"}, {"3"} } |->
                                            <<"value1_OF_MODEL">>
                                        ],
                                      field5 |-> <<1, 2, 3>>,
                                      field6 |->
                                        { {[ indexedArg18 \in {"1"} |-> {"1"} ]},
                                          {[ indexedArg19 \in {"2"} |-> {"2"} ]},
                                          {[ indexedArg20 \in {"3"} |-> {"3"} ]}
                                        }][
                                      "field6"
                                    ]) |->
                                    Head((SubSeq(<<1, 2, 3>>, arg1, var0)))
                                ])[
                                (IF var0 > step
                                THEN [
                                  terminalArg21 \in { "1", "2", "3" } |->
                                    {"1"}
                                ]
                                ELSE [
                                  terminalArg22 \in { "1", "2", "3" } |->
                                    {"1"}
                                ])
                              ]
                                - step),
                              1 }:
                              arg4)
                          ]
                        ])
                        ELSE [field0 |->
                            [
                              terminalArg23 \in { "1", "2", "3" } |->
                                <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                            ]])}:
                          FALSE
                    ][
                      FALSE
                    ])[
                    "field0"
                  ])[
                  ""
                ])) EXCEPT
                  ![arg1] = <<1, 2, 3>>
              ][
                var0
              ])) EXCEPT
                ![step] = 1
            ][
              arg1
            ]
      ], [ terminalArg24 \in { 1, 2, 3 } |-> var0 ], [
        terminalArg25 \in { 1, 2, 3 } |->
          step
      ], [ terminalArg26 \in { 1, 2, 3 } |-> 1 ], [
        terminalArg27 \in { 1, 2, 3 } |->
          var0
      ], [ terminalArg28 \in { 1, 2, 3 } |-> step ], [
        terminalArg29 \in { 1, 2, 3 } |->
          1
      ]
    >>, var0, step)), FALSE, "default_OF_MODEL", 1
  >>[
    2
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
