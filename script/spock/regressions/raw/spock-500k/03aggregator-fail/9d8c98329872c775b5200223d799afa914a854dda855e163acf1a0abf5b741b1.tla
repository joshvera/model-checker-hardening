------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set((Int -> MODEL));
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
      \in { ((UNION ({}))
          \ Head((CASE (label1 ::
              (CHOOSE bound2 \in Int:
                Head((SubSeq([
                  terminalArg3 \in { {[field0 |-> TRUE]}, {[field0 |-> FALSE]} } |->
                    <<TRUE, FALSE>>
                ][
                  { (CHOOSE bound4 \in {(IF FALSE
                    THEN LET (*
                      @type: (({ field12: Seq({ field13: MODEL }), field14: Bool }) => { field11: { field10: Seq({ field3: Int, field4: Int, field5: Int }), field6: (Int -> Seq(MODEL)), field7: Set(MODEL), field8: { field1: { field0: Bool } }, field9: <<{ field2: Int }>> } });
                    *)
                    LocalOp6(parameter5) ==
                      CHOOSE bound7 \in {(LET (*
                        @type: (({ field15: Set(<<Bool>>), field16: Bool, field17: Seq(Seq(Int)), field18: Seq(<<Str, Int>>), field19: Bool, field20: Str, field21: (Set(Bool) -> Set(MODEL)), field22: Bool }) => MODEL);
                      *)
                      LocalOp9(parameter8) ==
                        IF CHOOSE bound10 \in { (CASE (IF CHOOSE bound11 \in {(Cardinality({[field23 |->
                                {1},
                              field24 |-> 1,
                              field25 |-> "value1_OF_MODEL"]})
                              >= bound2 - 1)}:
                              bound11
                            THEN bound2
                              <= <<
                                [field26 |->
                                    [ terminalArg12 \in {"1"} |-> bound2 ]]
                              >>[
                                1
                              ][
                                "field26"
                              ][
                                "4N2"
                              ]
                            ELSE (Head(<<
                              <<
                                [
                                  indexedArg13 \in {TRUE} |->
                                    <<[field27 |-> 1], <<"value1_OF_MODEL">>>>
                                ]
                              >>
                            >>))[
                              1
                            ][
                              ({<<<<{1}>>>>} \intersect {<<<<{1}>>>>}
                                \subseteq {})
                            ]
                              /= <<
                                (CASE [ terminalArg14 \in {1} |-> FALSE ][1]
                                    -> CHOOSE bound15 \in {[field27 |-> 1]}:
                                      FALSE
                                  [] OTHER -> Head(<<[field27 |-> 1]>>)), <<
                                  "default_OF_MODEL"
                                >>
                              >>)
                              => (IF (IF (IF FALSE
                              THEN {<<<<TRUE>>>>}
                              ELSE {<<<<TRUE>>>>})
                                \subseteq {<<<<TRUE>>>>}
                                  \intersect {<<<<TRUE>>>>}
                              THEN bound2
                              ELSE bound2 % 1)
                                > (CHOOSE bound16 \in {bound2}:
                                  (SubSeq(<<TRUE>>, bound2, 1))[bound2])
                              THEN IF IF IF \A q17 \in {1}: FALSE
                              THEN \E q18 \in {[field28 |-> TRUE]}: FALSE
                              ELSE FALSE
                              THEN <<FALSE, bound2>>[1]
                                /\ (IF FALSE THEN FALSE ELSE FALSE)
                                /\ [field29 |-> FALSE]["field29"]
                                /\ <<FALSE>>[1]
                              ELSE CASE CHOOSE bound19 \in {TRUE}: bound19
                                  -> FALSE \/ FALSE
                                [] 1 >= bound2
                                  -> {[field30 |->
                                      <<
                                        <<
                                          TRUE, TRUE, TRUE, "value1_OF_MODEL", "1",
                                          1
                                        >>
                                      >>]}
                                    \subseteq {[field30 |->
                                        <<
                                          <<
                                            TRUE, TRUE, TRUE, "value1_OF_MODEL",
                                            "1", 1
                                          >>
                                        >>]}
                              THEN <<FALSE, FALSE, "">>[2] <=> FALSE
                              ELSE <<1>>[1] < bound2 - 1
                              ELSE \E q20 \in IF ~([
                                terminalArg21 \in
                                  {[ indexedArg22 \in {"1"} |-> 1 ]} |->
                                  FALSE
                              ][
                                [ terminalArg23 \in {"1"} |-> bound2 ]
                              ])
                              THEN Head(<<<<{"value1_OF_MODEL"}>>>>[1])
                              ELSE IF \E q24 \in {<<{"1"}>>}: FALSE
                              THEN <<{"value1_OF_MODEL"}>>[1]
                              ELSE {"default_OF_MODEL"}:
                                (3036 > (CASE FALSE -> bound2 [] OTHER -> 1))
                                  /= (LET (*
                                    @type: (((Set(Int) -> Str)) => Str);
                                  *)
                                  LocalOp26(parameter25) == <<"1">>[bound2]
                                  IN
                                  FALSE => FALSE))
                              -> IF {}
                                \subseteq (LET (*
                                  @type: ((Int, MODEL, Int) => Set(MODEL));
                                *)
                                LocalOp30(parameter27, parameter28, parameter29) ==
                                  LET (*
                                    @type: (() => <<Seq(MODEL)>>);
                                  *)
                                  LocalOp31 ==
                                    <<
                                      (CHOOSE bound32 \in {<<"value1_OF_MODEL">>}:
                                        FALSE)
                                    >>
                                  IN
                                  {(CHOOSE bound33 \in {"value1_OF_MODEL"}:
                                    FALSE)}
                                IN
                                LET (*
                                  @type: ((Bool, Str) => { field31: <<Seq(Str), Int>>, field32: MODEL });
                                *)
                                LocalOp36(parameter34, parameter35) ==
                                  (LET (*
                                    @type: (() => { field33: { field31: <<Seq(Str), Int>>, field32: MODEL } });
                                  *)
                                  LocalOp37 ==
                                    [field33 |->
                                        [field31 |-> <<<<"1">>, 1>>,
                                          field32 |-> "default_OF_MODEL"]]
                                  IN
                                  label38 ::
                                    [field33 |->
                                        [field31 |-> <<<<"1">>, bound2>>,
                                          field32 |-> "default_OF_MODEL"]])[
                                    "field33"
                                  ]
                                IN
                                {"value1_OF_MODEL"})
                              THEN FALSE
                              ELSE FALSE
                            [] FALSE -> FALSE
                            [] OTHER -> FALSE),
                          FALSE,
                          FALSE }:
                          FALSE
                        THEN "default_OF_MODEL"
                        ELSE "default_OF_MODEL"
                      IN
                      LET (*
                        @type: (() => { field11: { field10: Seq({ field3: Int, field4: Int, field5: Int }), field6: (Int -> Seq(MODEL)), field7: Set(MODEL), field8: { field1: { field0: Bool } }, field9: <<{ field2: Int }>> } });
                      *)
                      LocalOp39 ==
                        [field11 |->
                            [field6 |->
                                [
                                  terminalArg40 \in { 1, 2, 3 } |->
                                    <<"value1_OF_MODEL">>
                                ],
                              field7 |->
                                { "value1_OF_MODEL", "value2_OF_MODEL" },
                              field8 |-> [field1 |-> [field0 |-> FALSE]],
                              field9 |-> <<[field2 |-> 1]>>,
                              field10 |->
                                <<
                                  [field3 |-> 1, field4 |-> 1, field5 |-> 1], [field3 |->
                                      2,
                                    field4 |-> 2,
                                    field5 |-> 2], [field3 |-> 3,
                                    field4 |-> 3,
                                    field5 |-> 3]
                                >>]]
                      IN
                      LET (*@type: (() => Bool); *) LocalOp41 == FALSE IN
                      LET (*
                        @type: (() => { field11: { field10: Seq({ field3: Int, field4: Int, field5: Int }), field6: (Int -> Seq(MODEL)), field7: Set(MODEL), field8: { field1: { field0: Bool } }, field9: <<{ field2: Int }>> } });
                      *)
                      LocalOp42 ==
                        [field11 |->
                            [field6 |->
                                [
                                  terminalArg43 \in { 1, 2, 3 } |->
                                    <<"value1_OF_MODEL">>
                                ],
                              field7 |->
                                { "value1_OF_MODEL", "value2_OF_MODEL" },
                              field8 |-> [field1 |-> [field0 |-> FALSE]],
                              field9 |-> <<[field2 |-> bound2]>>,
                              field10 |->
                                <<
                                  [field3 |-> 1, field4 |-> 1, field5 |-> 1], [field3 |->
                                      2,
                                    field4 |-> 2,
                                    field5 |-> 2], [field3 |-> 3,
                                    field4 |-> 3,
                                    field5 |-> 3]
                                >>]]
                      IN
                      [field11 |->
                          [field6 |->
                              [
                                terminalArg44 \in { 1, 2, 3 } |->
                                  <<"value1_OF_MODEL">>
                              ],
                            field7 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
                            field8 |-> [field1 |-> [field0 |-> FALSE]],
                            field9 |-> <<[field2 |-> 1]>>,
                            field10 |->
                              <<
                                [field3 |-> 1, field4 |-> 1, field5 |-> 1], [field3 |->
                                    2,
                                  field4 |-> 2,
                                  field5 |-> 2], [field3 |-> 3,
                                  field4 |-> 3,
                                  field5 |-> 3]
                              >>]])}:
                        FALSE
                    IN
                    [field11 |->
                        [field6 |->
                            [
                              terminalArg45 \in { 1, 2, 3 } |->
                                <<"value1_OF_MODEL">>
                            ],
                          field7 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
                          field8 |-> [field1 |-> [field0 |-> FALSE]],
                          field9 |-> <<[field2 |-> bound2]>>,
                          field10 |->
                            <<
                              [field3 |-> 1, field4 |-> 1, field5 |-> 1], [field3 |->
                                  2,
                                field4 |-> 2,
                                field5 |-> 2], [field3 |-> 3,
                                field4 |-> 3,
                                field5 |-> 3]
                            >>]]
                    ELSE [field11 |->
                        [field6 |->
                            [
                              terminalArg46 \in { 1, 2, 3 } |->
                                <<"value1_OF_MODEL">>
                            ],
                          field7 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
                          field8 |-> [field1 |-> [field0 |-> FALSE]],
                          field9 |-> <<[field2 |-> 1]>>,
                          field10 |->
                            <<
                              [field3 |-> 1, field4 |-> 1, field5 |-> 1], [field3 |->
                                  2,
                                field4 |-> 2,
                                field5 |-> 2], [field3 |-> 3,
                                field4 |-> 3,
                                field5 |-> 3]
                            >>]])[
                      "field11"
                    ]}:
                      FALSE)[
                      "field8"
                    ][
                      "field1"
                    ],
                    [field0 |-> FALSE],
                    [field0 |-> FALSE],
                    [field0 |-> FALSE],
                    [field0 |-> FALSE],
                    [field0 |-> FALSE] }
                ], bound2, 1)))))
              * 1
              <= 1
              -> <<
                {[ indexedArg47 \in {1} |-> "value1_OF_MODEL" ]}, {[
                  indexedArg48 \in {2} |->
                    "value2_OF_MODEL"
                ]}, {[ indexedArg49 \in {3} |-> "value3_OF_MODEL" ]}
              >>
            [] FALSE
              -> <<
                {[ indexedArg50 \in {1} |-> "value1_OF_MODEL" ]}, {[
                  indexedArg51 \in {2} |->
                    "value2_OF_MODEL"
                ]}, {[ indexedArg52 \in {3} |-> "value3_OF_MODEL" ]}
              >>
            [] FALSE
              -> <<
                {[ indexedArg53 \in {1} |-> "value1_OF_MODEL" ]}, {[
                  indexedArg54 \in {2} |->
                    "value2_OF_MODEL"
                ]}, {[ indexedArg55 \in {3} |-> "value3_OF_MODEL" ]}
              >>
            [] FALSE
              -> <<
                {[ indexedArg56 \in {1} |-> "value1_OF_MODEL" ]}, {[
                  indexedArg57 \in {2} |->
                    "value2_OF_MODEL"
                ]}, {[ indexedArg58 \in {3} |-> "value3_OF_MODEL" ]}
              >>
            [] FALSE
              -> <<
                {[ indexedArg59 \in {1} |-> "value1_OF_MODEL" ]}, {[
                  indexedArg60 \in {2} |->
                    "value2_OF_MODEL"
                ]}, {[ indexedArg61 \in {3} |-> "value3_OF_MODEL" ]}
              >>))),
        { [ indexedArg62 \in {1} |-> "value1_OF_MODEL" ],
          [ indexedArg63 \in {2} |-> "value2_OF_MODEL" ],
          [ indexedArg64 \in {3} |-> "value3_OF_MODEL" ] },
        { [ indexedArg65 \in {1} |-> "value1_OF_MODEL" ],
          [ indexedArg66 \in {2} |-> "value2_OF_MODEL" ],
          [ indexedArg67 \in {3} |-> "value3_OF_MODEL" ] } }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam68 \in {}:
        \E actionParam69 \in [field35 |->
            { <<[ indexedArg70 \in {TRUE} |-> "value1_OF_MODEL" ], 1>>,
              <<[ indexedArg71 \in {FALSE} |-> "value2_OF_MODEL" ], 2>>,
              <<[ indexedArg72 \in {TRUE} |-> "value3_OF_MODEL" ], 3>> },
          field36 |-> ""][
          "field35"
        ]:
          step < 5
            /\ var0'
              = { (CASE Head([
                    (CHOOSE bound73 \in { (Head((Append((<<
                        (label74(actionParam68, actionParam69) ::
                          (Head(<<
                            <<
                              [field38 |->
                                  <<
                                    <<
                                      <<
                                        {<<
                                          "1", "value1_OF_MODEL", [field37 |-> 1]
                                        >>}
                                      >>
                                    >>
                                  >>]
                            >>[
                              1
                            ]
                          >>)))[
                          "field38"
                        ], (IF IF (label75(actionParam68, actionParam69) ::
                          (label76 ::
                            [field43 |-> <<[ indexedArg77 \in {1} |-> "1" ]>>,
                              field44 |-> {TRUE},
                              field45 |-> <<{"1"}>>,
                              field46 |->
                                [field39 |->
                                    <<[ indexedArg78 \in {1} |-> "1" ]>>,
                                  field40 |-> <<TRUE>>],
                              field47 |->
                                [
                                  terminalArg79 \in
                                    {[field41 |-> TRUE, field42 |-> "1"]} |->
                                    <<1>>
                                ]])[
                            "field46"
                          ][
                            "field40"
                          ])[
                          ((Cardinality({<<"default_OF_MODEL">>[1]})
                            - (CASE (label80(actionParam68, actionParam69) :: 1)
                                ^ (LET (*
                                  @type: ((Int) => Int);
                                *)
                                LocalOp82(parameter81) == parameter81
                                IN
                                -1)
                                >= (IF (IF [
                                  arg83 \in
                                    {{(CHOOSE bound84 \in CHOOSE bound85 \in {{[
                                      indexedArg86 \in {[field50 |-> "1"]} |->
                                        1
                                    ]}}:
                                      FALSE:
                                      \E q87 \in {<<
                                        <<[field51 |-> TRUE, field52 |-> TRUE]>>
                                      >>}:
                                        FALSE)}} |->
                                    <<{""}>>
                                ][
                                  (LET (*
                                    @type: ((((Int) => Str), Seq(<<Seq(Int), Seq(Bool)>>)) => Set(({ field50: Str } -> Int)));
                                  *)
                                  LocalOp90(parameter88(_), parameter89) == {}
                                  IN
                                  LET (*
                                    @type: ((Seq(Bool), MODEL, Bool, Str) => Set(({ field50: Str } -> Int)));
                                  *)
                                  LocalOp95(parameter91, parameter92, parameter93,
                                  parameter94) ==
                                    {(label96 ::
                                      [
                                        [ arg97 \in {[field50 |-> "1"]} |-> 1 ] EXCEPT
                                          ![LET (*
                                            @type: (() => { field50: Str });
                                          *)
                                          LocalOp98 == [field50 |-> parameter94]
                                          IN
                                          LET (*
                                            @type: (() => { field50: Str });
                                          *)
                                          LocalOp99 == [field50 |-> ""]
                                          IN
                                          [field50 |-> parameter94]] =
                                            actionParam69[2]
                                      ])}
                                  IN
                                  {[
                                    [
                                      [
                                        terminalArg100 \in {[field50 |-> "1"]} |->
                                          1
                                      ] EXCEPT
                                        ![[field50 |-> ""]] = 1
                                    ] EXCEPT
                                      ![LET (*
                                        @type: (() => { field50: Str });
                                      *)
                                      LocalOp101 == [field50 |-> ""]
                                      IN
                                      [field50 |-> ""]] =
                                        Head(<<1>>)
                                  ]}
                                    \intersect (LET (*
                                      @type: (((({ field53: { field54: Str, field55: Int, field56: Bool } }) => Str), (({ field57: Str }) => Bool)) => Set(Str));
                                    *)
                                    LocalOp104(parameter102(_), parameter103(_)) ==
                                      {""}
                                    IN
                                    Head((LET (*
                                      @type: ((Str) => Seq(Set(({ field50: Str } -> Int))));
                                    *)
                                    LocalOp106(parameter105) ==
                                      Head(<<
                                        <<
                                          {[
                                            indexedArg107 \in
                                              {[field50 |-> "1"]} |->
                                              1
                                          ]}
                                        >>
                                      >>)
                                    IN
                                    Append(<<
                                      {[
                                        indexedArg108 \in {[field50 |-> "1"]} |->
                                          1
                                      ]}
                                    >>, {[
                                      indexedArg109 \in {[field50 |-> "1"]} |->
                                        1
                                    ]})))))
                                ]
                                  = (CHOOSE bound110 \in {
                                    filtered111 \in
                                      (label112(actionParam68, actionParam69) ::
                                        {(CHOOSE bound113 \in {<<{"1"}>>}: FALSE)})
                                        \ {(IF {[
                                          indexedArg114 \in {"value1_OF_MODEL"} |->
                                            <<"value1_OF_MODEL">>
                                        ]}
                                          \subseteq {[
                                            indexedArg115 \in
                                              {"value1_OF_MODEL"} |->
                                              <<"value1_OF_MODEL">>
                                          ]}
                                        THEN CHOOSE bound116 \in {<<{"1"}>>}:
                                          FALSE
                                        ELSE Head(<<<<{"1"}>>>>))}:
                                      FALSE
                                  }:
                                    TRUE)
                                THEN [field48 |-> FALSE, field49 |-> FALSE]
                                ELSE [
                                  (IF <<
                                    [
                                      indexedArg117 \in
                                        {<<
                                          TRUE, [
                                            indexedArg118 \in {"1"} |->
                                              TRUE
                                          ], [field61 |->
                                              [field62 |-> TRUE,
                                                field63 |-> "value1_OF_MODEL"]]
                                        >>} |->
                                        <<
                                          [ indexedArg119 \in {"1"} |-> 1 ], [field59 |->
                                              <<TRUE>>,
                                            field60 |->
                                              <<
                                                [field58 |-> "value1_OF_MODEL"],
                                                {"value1_OF_MODEL"}, <<
                                                  1, "value1_OF_MODEL", "1", "value1_OF_MODEL"
                                                >>
                                              >>], <<<<TRUE>>>>
                                        >>
                                    ]
                                  >>[
                                    1
                                  ][
                                    <<
                                      <<
                                        FALSE, [
                                          terminalArg120 \in {"1"} |->
                                            FALSE
                                        ], [field61 |->
                                            [field62 |-> FALSE,
                                              field63 |-> "default_OF_MODEL"]]
                                      >>, <<
                                        [
                                          indexedArg121 \in {TRUE} |->
                                            "value1_OF_MODEL"
                                        ]
                                      >>, <<"1">>
                                    >>[
                                      1
                                    ]
                                  ][
                                    2
                                  ][
                                    "field59"
                                  ][
                                    1
                                  ]
                                  THEN IF CASE IsFiniteSet((label122(actionParam68,
                                    actionParam69) ::
                                      {1}))
                                      -> (IF IF FALSE THEN FALSE ELSE FALSE
                                      THEN <<FALSE>>[1]
                                      ELSE 1 <= 1)
                                        => 1 - 1 >= Head(<<1>>)
                                    [] OTHER
                                      -> IsFiniteSet({<<
                                        "", <<[field64 |-> "1"]>>, "", ""
                                      >>[
                                        2
                                      ]})
                                  THEN (IF 1 /= 1 => 1 <= 1
                                  THEN CHOOSE bound123 \in {[field68 |->
                                      "default_OF_MODEL",
                                    field69 |-> <<1>>,
                                    field70 |-> "",
                                    field71 |->
                                      [field48 |-> FALSE, field49 |-> FALSE],
                                    field72 |->
                                      [field65 |->
                                          [field66 |-> "", field67 |-> ""]]]}:
                                    1 <= 1
                                  ELSE CASE FALSE
                                      -> [field68 |-> "default_OF_MODEL",
                                        field69 |-> <<1>>,
                                        field70 |-> "",
                                        field71 |->
                                          [field48 |-> FALSE, field49 |-> FALSE],
                                        field72 |->
                                          [field65 |->
                                              [field66 |-> "", field67 |-> ""]]]
                                    [] FALSE
                                      -> [field68 |-> "default_OF_MODEL",
                                        field69 |-> <<1>>,
                                        field70 |-> "",
                                        field71 |->
                                          [field48 |-> FALSE, field49 |-> FALSE],
                                        field72 |->
                                          [field65 |->
                                              [field66 |-> "", field67 |-> ""]]]
                                    [] FALSE
                                      -> [field68 |-> "default_OF_MODEL",
                                        field69 |-> <<1>>,
                                        field70 |-> "",
                                        field71 |->
                                          [field48 |-> FALSE, field49 |-> FALSE],
                                        field72 |->
                                          [field65 |->
                                              [field66 |-> "", field67 |-> ""]]])[
                                    "field71"
                                  ]
                                  ELSE [field48 |-> FALSE, field49 |-> FALSE]
                                  ELSE [field48 |-> FALSE, field49 |-> FALSE]) EXCEPT
                                    !["field48"] = FALSE
                                ])[
                                  "field48"
                                ]
                                THEN 1
                                ELSE 1)
                                -> 1
                              [] OTHER -> 1))
                            * 1)
                        ]
                        THEN FALSE
                        ELSE FALSE
                        THEN <<
                          <<<<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>>>
                        >>
                        ELSE <<
                          <<<<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>>>
                        >>)
                      >>
                        \o <<
                          <<
                            <<
                              <<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>
                            >>
                          >>, <<
                            <<
                              <<{<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}>>
                            >>
                          >>
                        >>), <<
                        <<<<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>>>, <<
                          <<{<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}>>
                        >>
                      >>)
                        \o <<
                          <<
                            <<
                              <<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>
                            >>
                          >>, <<
                            <<
                              <<{<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}>>
                            >>
                          >>
                        >>)[
                        1
                      ])),
                      <<
                        <<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>, <<
                          {<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}
                        >>
                      >>,
                      <<
                        <<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>, <<
                          {<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}
                        >>
                      >>,
                      <<
                        <<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>, <<
                          {<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}
                        >>
                      >>,
                      <<
                        <<{<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}>>, <<
                          {<<"2", "value2_OF_MODEL", [field37 |-> 2]>>}
                        >>
                      >> }:
                      FALSE) EXCEPT
                      ![1] =
                        <<
                          {<<"1", "value1_OF_MODEL", [field37 |-> 1]>>}, {<<
                            "2", "value2_OF_MODEL", [field37 |-> 2]
                          >>}, {<<"3", "value3_OF_MODEL", [field37 |-> 3]>>}
                        >>
                  ][
                    1
                  ])
                    \subseteq { <<"1", "value1_OF_MODEL", [field37 |-> 1]>>,
                      <<"2", "value2_OF_MODEL", [field37 |-> 2]>>,
                      <<"3", "value3_OF_MODEL", [field37 |-> 3]>> }
                    -> [ terminalArg124 \in { 1, 2, 3 } |-> "default_OF_MODEL" ]
                  [] FALSE
                    -> [ terminalArg125 \in { 1, 2, 3 } |-> "default_OF_MODEL" ]
                  [] OTHER
                    -> [ terminalArg126 \in { 1, 2, 3 } |-> "default_OF_MODEL" ]),
                [ terminalArg127 \in { 1, 2, 3 } |-> "default_OF_MODEL" ],
                [ terminalArg128 \in { 1, 2, 3 } |-> "default_OF_MODEL" ],
                [ terminalArg129 \in { 1, 2, 3 } |-> "default_OF_MODEL" ],
                [ terminalArg130 \in { 1, 2, 3 } |-> "default_OF_MODEL" ],
                [ terminalArg131 \in { 1, 2, 3 } |-> "default_OF_MODEL" ] }
            /\ step' = step + 1
            /\ FALSE
            /\ FALSE)
      \/ (step < 5
        /\ var0'
          \in { { [
                arg132 \in
                  (label133 ::
                    (-(LET (*
                      @type: ((<<<<MODEL, Set(Bool)>>>>) => MODEL);
                    *)
                    LocalOp135(parameter134) ==
                      LET (*
                        @type: ((Set(Int), Seq(Set(Str))) => MODEL);
                      *)
                      LocalOp138(parameter136, parameter137) ==
                        "default_OF_MODEL"
                      IN
                      IF 1
                          <= Cardinality({(LET (*
                            @type: (({ field77: { field78: Set(Int), field79: Str } }) => ({ field73: { field74: Int }, field75: Str, field76: Bool } -> MODEL));
                          *)
                          LocalOp140(parameter139) ==
                            (CHOOSE bound141 \in { <<
                                (CASE CASE (IF <<
                                        [field80 |->
                                            [
                                              terminalArg142 \in
                                                {[
                                                  indexedArg143 \in {{"1"}} |->
                                                    {{1}}
                                                ]} |->
                                                FALSE
                                            ],
                                          field81 |-> FALSE], FALSE, 1
                                      >>[
                                        1
                                      ][
                                        "field80"
                                      ][
                                        (label144 ::
                                          (Head(<<
                                            [field85 |-> "1",
                                              field86 |->
                                                [
                                                  indexedArg145 \in {{"1"}} |->
                                                    {{1}}
                                                ],
                                              field87 |->
                                                [
                                                  indexedArg146 \in {"1"} |->
                                                    <<TRUE>>
                                                ],
                                              field88 |->
                                                [field82 |-> TRUE,
                                                  field83 |->
                                                    <<
                                                      "value1_OF_MODEL", "value1_OF_MODEL",
                                                      "1", TRUE, "value1_OF_MODEL",
                                                      1, "1", "1"
                                                    >>],
                                              field89 |-> "1",
                                              field90 |-> {[field84 |-> 1]}]
                                          >>)))[
                                          "field86"
                                        ]
                                      ]
                                      THEN (Head([
                                        (Head(<<
                                          <<
                                            1, [
                                              indexedArg147 \in
                                                {[
                                                  indexedArg148 \in {TRUE} |->
                                                    1
                                                ]} |->
                                                <<
                                                  "1", "value1_OF_MODEL", "value1_OF_MODEL",
                                                  "1", "value1_OF_MODEL", "value1_OF_MODEL"
                                                >>
                                            ], [
                                              indexedArg149 \in {TRUE} |->
                                                <<
                                                  [
                                                    indexedArg150 \in {<<"1">>} |->
                                                      <<
                                                        {<<TRUE, 1>>}, <<
                                                          "value1_OF_MODEL"
                                                        >>, TRUE
                                                      >>
                                                  ]
                                                >>
                                            ]
                                          >>
                                        >>))[
                                          3
                                        ][
                                          (FALSE = (1 <= 1))
                                        ] EXCEPT
                                          ![Head([
                                            <<1>> EXCEPT
                                              ![<<1>>[1]] = 1
                                          ])] =
                                            (Head(<<
                                              <<
                                                <<
                                                  [
                                                    indexedArg151 \in {<<"1">>} |->
                                                      <<
                                                        {<<TRUE, 1>>}, <<
                                                          "value1_OF_MODEL"
                                                        >>, TRUE
                                                      >>
                                                  ]
                                                >>
                                              >>
                                            >>))[
                                              1
                                            ][
                                              (<<1>>[1] + 1 * 1)
                                            ]
                                      ]))[
                                        (CHOOSE bound152 \in {(CASE IF FALSE
                                          THEN FALSE
                                          ELSE FALSE
                                            -> CASE FALSE
                                                -> [field91 |-> <<"">>,
                                                  field92 |->
                                                    <<"value1_OF_MODEL">>]
                                              [] FALSE
                                                -> [field91 |-> <<"">>,
                                                  field92 |->
                                                    <<"value1_OF_MODEL">>]
                                              [] FALSE
                                                -> [field91 |-> <<"">>,
                                                  field92 |->
                                                    <<"value1_OF_MODEL">>]
                                              [] OTHER
                                                -> [field91 |-> <<"">>,
                                                  field92 |->
                                                    <<"value1_OF_MODEL">>]
                                          [] Head(<<TRUE>>)
                                            -> IF FALSE
                                            THEN [field91 |-> <<"">>,
                                              field92 |-> <<"value1_OF_MODEL">>]
                                            ELSE [field91 |-> <<"">>,
                                              field92 |-> <<"value1_OF_MODEL">>]
                                          [] <<TRUE>>[1]
                                            -> <<
                                              [field93 |-> ""], [field91 |->
                                                  <<"">>,
                                                field92 |->
                                                  <<"value1_OF_MODEL">>]
                                            >>[
                                              2
                                            ]
                                          [] CASE FALSE -> FALSE
                                            -> CHOOSE bound153 \in {[field91 |->
                                                <<"1">>,
                                              field92 |-> <<"value1_OF_MODEL">>]}:
                                              FALSE
                                          [] \A q154 \in {{[field94 |-> 1,
                                            field95 |-> 1]}}:
                                            FALSE
                                            -> LET (*
                                              @type: (() => { field91: <<Str>>, field92: Seq(MODEL) });
                                            *)
                                            LocalOp155 ==
                                              [field91 |-> <<"">>,
                                                field92 |->
                                                  <<"value1_OF_MODEL">>]
                                            IN
                                            [field91 |-> <<"">>,
                                              field92 |-> <<"value1_OF_MODEL">>]
                                          [] OTHER
                                            -> label156 ::
                                              [field91 |-> <<"">>,
                                                field92 |->
                                                  <<"value1_OF_MODEL">>])[
                                          "field91"
                                        ]}:
                                          1
                                            <= (label157(bound152) ::
                                              [ terminalArg158 \in {{1}} |-> 1 ][
                                                (Head(<<{1}>>))
                                              ]))
                                      ]
                                      ELSE <<
                                        {<<TRUE, 1>>}, <<"value1_OF_MODEL">>, FALSE
                                      >>)[
                                        3
                                      ]
                                      -> {(SubSeq(<<[field96 |-> TRUE]>>, (CHOOSE bound159 \in
                                      {1} \ 1 .. 1:
                                        [field97 |-> <<FALSE>>]["field97"][1]), ((Head(<<
                                        [
                                          indexedArg160 \in
                                            {<<
                                              <<
                                                "1", "value1_OF_MODEL", "value1_OF_MODEL",
                                                <<1>>, [field98 |-> "1"], 1
                                              >>, TRUE
                                            >>} |->
                                            1
                                        ]
                                      >>))[
                                        <<
                                          <<
                                            "", "default_OF_MODEL", "default_OF_MODEL",
                                            <<1>>, [field98 |-> ""], 1
                                          >>, FALSE
                                        >>
                                      ]
                                        + Head((IF FALSE THEN <<1>> ELSE <<1>>)))))[
                                        (-(-(CASE FALSE -> Len(<<1>>)
                                          [] \E q161 \in {"value1_OF_MODEL"}:
                                            FALSE
                                            -> 1 ^ 1
                                          [] [
                                            terminalArg162 \in
                                              {{<<[field99 |-> "1"]>>}} |->
                                              FALSE
                                          ][
                                            {<<[field99 |-> "1"]>>}
                                          ]
                                            -> 1 \div 1)))
                                      ][
                                        "field96"
                                      ]}
                                        \union BOOLEAN
                                        = {
                                          (FALSE):
                                            mapped163 \in
                                              {(IF (CHOOSE bound165 \in (label166 ::
                                                {"value1_OF_MODEL"})
                                                \union {"default_OF_MODEL"}:
                                                {{<<
                                                    [
                                                      indexedArg167 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "value1_OF_MODEL"
                                                    ]
                                                  >>}}
                                                    \subseteq {{<<
                                                      [
                                                        indexedArg168 \in
                                                          {"value1_OF_MODEL"} |->
                                                          "value1_OF_MODEL"
                                                      ]
                                                    >>}}
                                                  \/ ~FALSE
                                                  \/ IsFiniteSet({"1"})
                                                  \/ FALSE \in {TRUE}
                                                  \/ <<
                                                    [field100 |->
                                                        [field101 |-> 1],
                                                      field102 |->
                                                        <<
                                                          bound165, "default_OF_MODEL",
                                                          1
                                                        >>,
                                                      field103 |-> ""]
                                                  >>
                                                    /= <<
                                                      [field100 |->
                                                          [field101 |-> 1],
                                                        field102 |->
                                                          <<
                                                            bound165, "default_OF_MODEL",
                                                            1
                                                          >>,
                                                        field103 |-> ""]
                                                    >>)
                                                \in DOMAIN (<<
                                                  {<<1>>}, <<
                                                    [
                                                      terminalArg169 \in
                                                        {"value1_OF_MODEL"} |->
                                                        {[
                                                          indexedArg170 \in
                                                            {<<"1">>} |->
                                                            <<1>>
                                                        ]}
                                                    ]
                                                  >>
                                                >>[
                                                  2
                                                ][
                                                  1
                                                ])
                                              THEN "model171_OF_MODEL"
                                              ELSE <<>>[1])},
                                            mapped164 \in {"1"}
                                        }
                                          \union {TRUE}
                                    [] FALSE -> FALSE
                                    [] FALSE -> FALSE
                                    [] FALSE -> FALSE
                                    [] OTHER -> FALSE
                                    -> [
                                      terminalArg172 \in
                                        {[field73 |-> [field74 |-> 1],
                                          field75 |-> "1",
                                          field76 |-> TRUE]} |->
                                        "default_OF_MODEL"
                                    ])
                              >>,
                              <<
                                [
                                  indexedArg173 \in
                                    {[field73 |-> [field74 |-> 1],
                                      field75 |-> "1",
                                      field76 |-> TRUE]} |->
                                    "value1_OF_MODEL"
                                ]
                              >> }:
                              FALSE)[
                              1
                            ]
                          IN
                          [
                            terminalArg174 \in
                              { [field73 |-> [field74 |-> 1],
                                  field75 |-> "1",
                                  field76 |-> TRUE],
                                [field73 |-> [field74 |-> 2],
                                  field75 |-> "2",
                                  field76 |-> FALSE] } |->
                              "default_OF_MODEL"
                          ])})
                      THEN "default_OF_MODEL"
                      ELSE "default_OF_MODEL"
                    IN
                    Len((LET (*@type: (() => Str); *) LocalOp175 == "" IN
                    <<1, 2>>)))
                      + 1))
                    .. 1 |->
                  "default_OF_MODEL"
              ],
              [ terminalArg176 \in { 1, 2 } |-> "default_OF_MODEL" ],
              [ terminalArg177 \in { 1, 2 } |-> "default_OF_MODEL" ],
              [ terminalArg178 \in { 1, 2 } |-> "default_OF_MODEL" ],
              [ terminalArg179 \in { 1, 2 } |-> "default_OF_MODEL" ] },
            var0,
            { [ indexedArg180 \in {1} |-> "value1_OF_MODEL" ],
              [ indexedArg181 \in {2} |-> "value2_OF_MODEL" ],
              [ indexedArg182 \in {3} |-> "value3_OF_MODEL" ] },
            var0,
            { [ indexedArg183 \in {1} |-> "value1_OF_MODEL" ],
              [ indexedArg184 \in {2} |-> "value2_OF_MODEL" ],
              [ indexedArg185 \in {3} |-> "value3_OF_MODEL" ] },
            var0 }
        /\ step' = step + 1
        /\ FALSE
        /\ FALSE
        /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == step >= step - step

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
