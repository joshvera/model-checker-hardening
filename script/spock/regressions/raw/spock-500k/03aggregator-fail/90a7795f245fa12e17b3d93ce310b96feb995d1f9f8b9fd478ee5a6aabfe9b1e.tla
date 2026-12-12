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
  @type: ((Bool) => ((Str -> Str) -> Seq(Int)));
*)
Op2(parameter1) ==
  Head([
    (Head((CASE CHOOSE bound3 \in CHOOSE bound4 \in DOMAIN (CHOOSE bound5 \in { (label6 ::
          [
            (IF \E q7 \in { parameter1,
              (IsFiniteSet((UNION (CASE parameter1
                  -> (LET (*
                    @type: (() => (Int -> Set(Set(<<<<Bool, { field2: Int, field3: MODEL }, { field4: Bool }>>>>))));
                  *)
                  LocalOp8 ==
                    (CHOOSE bound9 \in [field6 |-> 1,
                      field7 |->
                        { [field5 |->
                              [
                                indexedArg10 \in {1} |->
                                  {{<<
                                    <<
                                      TRUE, [field2 |-> 1,
                                        field3 |-> "value1_OF_MODEL"], [field4 |->
                                          TRUE]
                                    >>
                                  >>}}
                              ]],
                          [field5 |->
                              [
                                indexedArg11 \in {2} |->
                                  {{<<
                                    <<
                                      FALSE, [field2 |-> 2,
                                        field3 |-> "value2_OF_MODEL"], [field4 |->
                                          FALSE]
                                    >>
                                  >>}}
                              ]],
                          [field5 |->
                              [
                                indexedArg12 \in {3} |->
                                  {{<<
                                    <<
                                      TRUE, [field2 |-> 3,
                                        field3 |-> "value3_OF_MODEL"], [field4 |->
                                          TRUE]
                                    >>
                                  >>}}
                              ]] },
                      field8 |-> <<TRUE, FALSE>>][
                      "field7"
                    ]:
                      parameter1
                        /\ (Head(<<
                          [ indexedArg13 \in {[field9 |-> TRUE]} |-> TRUE ], [
                            indexedArg14 \in {[field9 |-> FALSE]} |->
                              FALSE
                          ]
                        >>))[
                          (label15(bound9) ::
                            [field10 |->
                                Append((CHOOSE bound16 \in { <<
                                    <<[field9 |-> TRUE]>>
                                  >>,
                                  <<<<[field9 |-> FALSE]>>>> }:
                                  parameter1), [field11 |->
                                    <<
                                      "", <<
                                        "value1_OF_MODEL", "value2_OF_MODEL"
                                      >>
                                    >>,
                                  field12 |-> <<[field9 |-> FALSE]>>][
                                  "field12"
                                ])][
                              "field10"
                            ][
                              ((CHOOSE bound17 \in { [field15 |-> 1,
                                  field16 |->
                                    [field13 |-> "default_OF_MODEL",
                                      field14 |-> <<"value1_OF_MODEL">>]],
                                [field15 |-> 1,
                                  field16 |->
                                    [field13 |-> "default_OF_MODEL",
                                      field14 |-> <<"value1_OF_MODEL">>]],
                                [field15 |-> 1,
                                  field16 |->
                                    [field13 |-> "default_OF_MODEL",
                                      field14 |-> <<"value1_OF_MODEL">>]] }:
                                \E q18 \in { "value1_OF_MODEL",
                                  "value2_OF_MODEL" }:
                                  parameter1)[
                                "field15"
                              ]
                                % (0 * (1 + 1)
                                  - [field18 |-> FALSE,
                                    field19 |-> [field17 |-> 1],
                                    field20 |-> 1][
                                    "field19"
                                  ][
                                    "field17"
                                  ]))
                            ][
                              1
                            ])
                        ]
                        /\ (Append((Append((CHOOSE bound19 \in label20(bound9) ::
                          { (Append([
                              terminalArg21 \in {"value1_OF_MODEL"} |->
                                <<TRUE>>
                            ][
                              "default_OF_MODEL"
                            ], (1 < 1))),
                            (CASE label22 :: parameter1
                                -> Append(<<TRUE>>, FALSE)),
                            [field22 |-> [field21 |-> <<TRUE>>]]["field22"][
                              "field21"
                            ] }:
                          parameter1), ((IF (CASE parameter1
                            -> <<
                              FALSE, [field2 |-> 1,
                                field3 |-> "default_OF_MODEL"], [field4 |->
                                  parameter1]
                            >>
                          [] FALSE
                            -> <<
                              parameter1, [field2 |-> 1,
                                field3 |-> "default_OF_MODEL"], [field4 |->
                                  FALSE]
                            >>
                          [] parameter1
                            -> <<
                              FALSE, [field2 |-> 1,
                                field3 |-> "default_OF_MODEL"], [field4 |->
                                  parameter1]
                            >>
                          [] OTHER
                            -> <<
                              FALSE, [field2 |-> 1,
                                field3 |-> "default_OF_MODEL"], [field4 |->
                                  parameter1]
                            >>)[
                          1
                        ]
                        THEN LET (*@type: (() => Int); *) LocalOp23 == 1 ^ 1 IN
                        LET (*@type: (() => Int); *) LocalOp24 == 1 IN
                        LET (*
                          @type: ((((<<(Bool -> Int), <<MODEL>>>>) => Str)) => Seq(MODEL));
                        *)
                        LocalOp26(parameter25(_)) ==
                          <<"value1_OF_MODEL", "value2_OF_MODEL">>
                        IN
                        1
                        ELSE 1 \div (1 \div 1))
                          ^ (((LET (*@type: (() => Int); *) LocalOp27 == 1 IN 1)
                            + 1 ^ 1)
                            - (CHOOSE bound28 \in { 1, 2, 3 }: FALSE)
                              * Cardinality({ <<[field23 |-> 1]>>,
                                <<[field23 |-> 2]>>,
                                <<[field23 |-> 3]>> }))
                          >= [field25 |->
                              [
                                terminalArg29 \in { TRUE, FALSE } |->
                                  [field24 |-> <<1>>]
                              ],
                            field26 |-> "default_OF_MODEL"][
                            "field25"
                          ][
                            (parameter1 => FALSE)
                          ][
                            "field24"
                          ][
                            (Len((SubSeq(<<{{<<TRUE>>}}, {{<<TRUE>>}}>>, (1 * 1),
                            (1 % 1)))))
                          ]))), (parameter1
                          <=> {
                            filtered30 \in
                              {
                                ({ "", "", "" }
                                  \union Head(<<{"1"}, {"2"}, {"3"}>>)):
                                  mapped31 \in
                                    Head((<<
                                      {[
                                        indexedArg35 \in {"value1_OF_MODEL"} |->
                                          <<"value1_OF_MODEL">>
                                      ]}, {[
                                        indexedArg36 \in {"value2_OF_MODEL"} |->
                                          <<"value2_OF_MODEL">>
                                      ]}
                                    >>
                                      \o <<
                                        {[
                                          indexedArg37 \in {"value1_OF_MODEL"} |->
                                            <<"value1_OF_MODEL">>
                                        ]}, {[
                                          indexedArg38 \in {"value2_OF_MODEL"} |->
                                            <<"value2_OF_MODEL">>
                                        ]}
                                      >>)),
                                  mapped32 \in {[field27 |-> 1]["field27"]},
                                  mapped33 \in
                                    UNION ({
                                      filtered39 \in { {1}, {2}, {3} }:
                                        parameter1
                                    }),
                                  mapped34 \in
                                    [Int
                                      -> (LET (*
                                        @type: (() => Set(MODEL));
                                      *)
                                      LocalOp40 ==
                                        { "value1_OF_MODEL", "value2_OF_MODEL" }
                                      IN
                                      LET (*
                                        @type: (((Seq(Seq(Bool)) -> Seq(Set(Bool))), Str) => Int);
                                      *)
                                      LocalOp43(parameter41, parameter42) == 1
                                      IN
                                      LET (*
                                        @type: (((MODEL -> MODEL), Seq(MODEL), Int, Set({ field28: (Str -> Bool), field29: (MODEL -> Int) })) => Set(MODEL));
                                      *)
                                      LocalOp48(parameter44, parameter45, parameter46,
                                      parameter47) ==
                                        { "value1_OF_MODEL", "value2_OF_MODEL" }
                                      IN
                                      LET (*
                                        @type: (((<<Set(Int)>> -> <<Set(Int), Set(Int), (Int -> Int), { field30: Str }>>)) => (Str -> Int));
                                      *)
                                      LocalOp50(parameter49) ==
                                        [
                                          terminalArg51 \in { "1", "2", "3" } |->
                                            1
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => ({ field31: Int, field32: Int, field33: MODEL } -> Set({ field34: Int, field35: MODEL, field36: Str, field37: Str })));
                                      *)
                                      LocalOp52 ==
                                        [
                                          terminalArg53 \in
                                            { [field31 |-> 1,
                                                field32 |-> 1,
                                                field33 |-> "value1_OF_MODEL"],
                                              [field31 |-> 2,
                                                field32 |-> 2,
                                                field33 |-> "value2_OF_MODEL"],
                                              [field31 |-> 3,
                                                field32 |-> 3,
                                                field33 |-> "value3_OF_MODEL"] } |->
                                            {[field34 |-> 1,
                                              field35 |-> "value1_OF_MODEL",
                                              field36 |-> "1",
                                              field37 |-> "1"]}
                                        ]
                                      IN
                                      { "value1_OF_MODEL", "value2_OF_MODEL" })]
                              }:
                              (label54(filtered30, bound9) ::
                                (LET (*@type: (() => Int); *) LocalOp55 == 1 IN
                                [
                                  terminalArg56 \in
                                    { [
                                        indexedArg57 \in {{{"value1_OF_MODEL"}}} |->
                                          <<<<1>>>>
                                      ],
                                      [
                                        indexedArg58 \in {{{"value2_OF_MODEL"}}} |->
                                          <<<<2>>>>
                                      ],
                                      [
                                        indexedArg59 \in {{{"value3_OF_MODEL"}}} |->
                                          <<<<3>>>>
                                      ] } |->
                                    FALSE
                                ]))[
                                (CHOOSE bound60 \in { [
                                    terminalArg61 \in {{{"value1_OF_MODEL"}}} |->
                                      <<<<1>>>>
                                  ],
                                  [
                                    terminalArg62 \in {{{"value1_OF_MODEL"}}} |->
                                      <<<<1>>>>
                                  ],
                                  [
                                    terminalArg63 \in {{{"value1_OF_MODEL"}}} |->
                                      <<<<1>>>>
                                  ] }:
                                  \A q64 \in { [field38 |->
                                        [field39 |-> 1, field40 |-> {TRUE}],
                                      field41 |-> <<<<1>>>>],
                                    [field38 |->
                                        [field39 |-> 2, field40 |-> {FALSE}],
                                      field41 |-> <<<<2>>>>],
                                    [field38 |->
                                        [field39 |-> 3, field40 |-> {TRUE}],
                                      field41 |-> <<<<3>>>>] }:
                                    parameter1)
                              ]
                          }
                            \subseteq (LET (*
                              @type: (() => Set(Set(Str)));
                            *)
                            LocalOp65 ==
                              IF parameter1
                              THEN { (IF FALSE THEN {"1"} ELSE {"1"}),
                                (Head(<<{"1"}>>)),
                                <<{"1"}, 1>>[1] }
                              ELSE { {""}, {""}, {""} }
                            IN
                            { {"1"}, {"2"}, {"3"} }))))[
                          1
                        ])[
                      "field5"
                    ]
                  IN
                  LET (*
                    @type: ((Set(MODEL), Set(Bool)) => MODEL);
                  *)
                  LocalOp68(parameter66, parameter67) == "default_OF_MODEL"
                  IN
                  [
                    terminalArg69 \in { 1, 2, 3 } |->
                      {{<<
                        <<
                          TRUE, [field2 |-> 1, field3 |-> "value1_OF_MODEL"], [field4 |->
                              TRUE]
                        >>
                      >>}}
                  ])[
                    1
                  ])))),
              parameter1,
              FALSE,
              parameter1,
              FALSE,
              parameter1 }:
              FALSE
            THEN [
              terminalArg70 \in { "1", "2", "3" } |->
                [
                  terminalArg71 \in { {TRUE}, {FALSE} } |->
                    <<[field1 |-> TRUE], [field1 |-> FALSE]>>
                ]
            ]
            ELSE [
              terminalArg72 \in { "1", "2", "3" } |->
                [
                  terminalArg73 \in { {TRUE}, {FALSE} } |->
                    <<[field1 |-> TRUE], [field1 |-> FALSE]>>
                ]
            ]) EXCEPT
              ![""] =
                [
                  terminalArg74 \in { {TRUE}, {FALSE} } |->
                    <<[field1 |-> TRUE], [field1 |-> FALSE]>>
                ]
          ])[
          ""
        ],
        [
          terminalArg75 \in { {TRUE}, {FALSE} } |->
            <<[field1 |-> TRUE], [field1 |-> FALSE]>>
        ],
        [
          terminalArg76 \in { {TRUE}, {FALSE} } |->
            <<[field1 |-> TRUE], [field1 |-> FALSE]>>
        ] }:
        parameter1):
        FALSE:
        FALSE
        -> <<
          <<
            "1", <<{"value1_OF_MODEL"}>>, <<[field0 |-> 1]>>, "1", <<
              [
                indexedArg77 \in {[ indexedArg78 \in {"1"} |-> "1" ]} |->
                  <<1>>
              ]
            >>
          >>, <<
            "2", <<{"value2_OF_MODEL"}>>, <<[field0 |-> 2]>>, "2", <<
              [
                indexedArg79 \in {[ indexedArg80 \in {"2"} |-> "2" ]} |->
                  <<2>>
              ]
            >>
          >>, <<
            "3", <<{"value3_OF_MODEL"}>>, <<[field0 |-> 3]>>, "3", <<
              [
                indexedArg81 \in {[ indexedArg82 \in {"3"} |-> "3" ]} |->
                  <<3>>
              ]
            >>
          >>
        >>))) EXCEPT
      ![3] = <<[field0 |-> 1], [field0 |-> 2], [field0 |-> 3]>>
  ][
    5
  ])

(*
  @type: (() => Bool);
*)
Init == var0 \in <<"default_OF_MODEL", { "1", "2", "3" }, FALSE>>[2] /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ FALSE
        /\ FALSE
        /\ FALSE
        /\ var0'
          = [
            (label190 ::
              [
                (label191 ::
                  [
                    (LET (*@type: (() => Set(Bool)); *) LocalOp192 == BOOLEAN IN
                    LET (*
                      @type: (() => Set(Seq(Str)));
                    *)
                    LocalOp193 ==
                      { <<>>[
                          (IF ""
                            = (LET (*
                              @type: ((Set(MODEL), (Set(<<Bool>>) -> Int)) => Seq(Int));
                            *)
                            LocalOp196(parameter194, parameter195) ==
                              <<
                                (CASE TRUE
                                    -> ((IF (Head(<<>>))[
                                      { (IF \A q197 \in { [field124 |->
                                              [field118 |-> var0],
                                            field125 |-> FALSE,
                                            field126 |->
                                              {[field119 |-> TRUE,
                                                field120 |-> "value1_OF_MODEL",
                                                field121 |-> "1"]},
                                            field127 |->
                                              [field122 |-> <<1>>,
                                                field123 |->
                                                  <<"default_OF_MODEL", 1, 1>>],
                                            field128 |-> <<{"value1_OF_MODEL"}>>,
                                            field129 |-> 1,
                                            field130 |->
                                              [ terminalArg198 \in {1} |-> 1 ],
                                            field131 |-> FALSE][
                                            "field124"
                                          ],
                                          <<[field118 |-> "1"]>>[1] }:
                                          1 % 1
                                            < (CASE FALSE -> 1 [] OTHER -> 1)
                                        THEN IF (CASE FALSE
                                            -> <<
                                              <<"1", "value1_OF_MODEL", "1">>, <<
                                                "2", "value2_OF_MODEL", "2"
                                              >>
                                            >>)
                                          = (LET (*
                                            @type: (() => Seq(<<Str, MODEL, Str>>));
                                          *)
                                          LocalOp199 ==
                                            <<
                                              <<"1", "value1_OF_MODEL", "1">>, <<
                                                "2", "value2_OF_MODEL", "2"
                                              >>
                                            >>
                                          IN
                                          LET (*
                                            @type: (() => (Set(Int) -> (Seq(Bool) -> Bool)));
                                          *)
                                          LocalOp200 ==
                                            [
                                              terminalArg201 \in { {1}, {2} } |->
                                                [
                                                  terminalArg202 \in {<<TRUE>>} |->
                                                    FALSE
                                                ]
                                            ]
                                          IN
                                          LET (*
                                            @type: (() => Seq(<<Str, MODEL, Str>>));
                                          *)
                                          LocalOp203 ==
                                            <<
                                              <<"1", "value1_OF_MODEL", "1">>, <<
                                                "2", "value2_OF_MODEL", "2"
                                              >>
                                            >>
                                          IN
                                          LET (*
                                            @type: (() => Seq(<<Str, MODEL, Str>>));
                                          *)
                                          LocalOp204 ==
                                            <<
                                              <<"1", "value1_OF_MODEL", "1">>, <<
                                                "2", "value2_OF_MODEL", "2"
                                              >>
                                            >>
                                          IN
                                          <<
                                            <<"1", "value1_OF_MODEL", "1">>, <<
                                              "2", "value2_OF_MODEL", "2"
                                            >>
                                          >>)
                                        THEN Head((IF FALSE
                                        THEN <<<<TRUE>>, <<FALSE>>>>
                                        ELSE <<<<TRUE>>, <<FALSE>>>>))
                                        ELSE Head((Head(<<
                                          <<<<TRUE>>>>, <<<<FALSE>>>>
                                        >>)))
                                        ELSE (CASE FALSE
                                            -> LET (*
                                              @type: (((Seq(Int) -> Str), Int, { field134: Bool }) => Str);
                                            *)
                                            LocalOp208(parameter205, parameter206,
                                            parameter207) ==
                                              ""
                                            IN
                                            LET (*
                                              @type: ((Bool) => (Bool -> Seq(Set(Str))));
                                            *)
                                            LocalOp210(parameter209) ==
                                              [
                                                terminalArg211 \in
                                                  { TRUE, FALSE } |->
                                                  <<{"1"}>>
                                              ]
                                            IN
                                            [field132 |->
                                                <<
                                                  <<"value1_OF_MODEL">>, <<
                                                    "value2_OF_MODEL"
                                                  >>
                                                >>,
                                              field133 |-> <<FALSE>>]
                                          [] OTHER
                                            -> IF FALSE
                                            THEN [field132 |->
                                                <<
                                                  <<"value1_OF_MODEL">>, <<
                                                    "value2_OF_MODEL"
                                                  >>
                                                >>,
                                              field133 |-> <<FALSE>>]
                                            ELSE [field132 |->
                                                <<
                                                  <<"value1_OF_MODEL">>, <<
                                                    "value2_OF_MODEL"
                                                  >>
                                                >>,
                                              field133 |-> <<FALSE>>])[
                                          "field133"
                                        ]),
                                        (label212 ::
                                          (CHOOSE bound213 \in Head([field135 |->
                                              <<{<<TRUE>>}, {<<FALSE>>}>>][
                                            "field135"
                                          ]):
                                            (IF FALSE THEN FALSE ELSE FALSE))),
                                        (label214 ::
                                          (Append((Append(<<
                                            <<TRUE>>, <<FALSE>>
                                          >>, <<FALSE>>)), [field136 |->
                                              <<FALSE>>,
                                            field137 |-> <<<<TRUE, FALSE>>>>][
                                            "field136"
                                          ])))[
                                          (-((CHOOSE bound215 \in { 1, 2 }:
                                            FALSE)
                                            + (label216 :: 1)))
                                        ] }
                                    ]
                                      * 1
                                      > [
                                        (Head(<<
                                          (CHOOSE bound217 \in { <<
                                              <<
                                                [field138 |-> 1, field139 |-> 1],
                                                [
                                                  indexedArg218 \in
                                                    {[field140 |->
                                                        "value1_OF_MODEL"]} |->
                                                    TRUE
                                                ], [
                                                  indexedArg219 \in {{"1"}} |->
                                                    "1"
                                                ], TRUE
                                              >>
                                            >>,
                                            <<
                                              <<
                                                [field138 |-> 2, field139 |-> 2],
                                                [
                                                  indexedArg220 \in
                                                    {[field140 |->
                                                        "value2_OF_MODEL"]} |->
                                                    FALSE
                                                ], [
                                                  indexedArg221 \in {{"2"}} |->
                                                    "2"
                                                ], FALSE
                                              >>
                                            >>,
                                            <<
                                              <<
                                                [field138 |-> 3, field139 |-> 3],
                                                [
                                                  indexedArg222 \in
                                                    {[field140 |->
                                                        "value3_OF_MODEL"]} |->
                                                    TRUE
                                                ], [
                                                  indexedArg223 \in {{"3"}} |->
                                                    "3"
                                                ], TRUE
                                              >>
                                            >> }:
                                            FALSE)
                                        >>))[
                                          (IF FALSE
                                          THEN [
                                            terminalArg224 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field141 |-> 1,
                                                field142 |->
                                                  <<"default_OF_MODEL">>,
                                                field143 |-> FALSE]
                                          ]
                                          ELSE [
                                            terminalArg225 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field141 |-> 1,
                                                field142 |->
                                                  <<"default_OF_MODEL">>,
                                                field143 |-> FALSE]
                                          ])[
                                            (CHOOSE bound226 \in parameter194:
                                              FALSE)
                                          ][
                                            "field141"
                                          ]
                                        ] EXCEPT
                                          ![4] = TRUE
                                      ][
                                        1
                                      ][
                                        "field138"
                                      ]
                                    THEN Head((SubSeq((<<1, 2, 3>>
                                      \o <<
                                        (Head((LET (*
                                          @type: ((Str, Str) => Seq(Seq(Int)));
                                        *)
                                        LocalOp229(parameter227, parameter228) ==
                                          <<<<1>>, <<2>>, <<3>>>>
                                        IN
                                        LET (*
                                          @type: (() => Seq(Seq(Int)));
                                        *)
                                        LocalOp230 == <<<<1>>, <<2>>, <<3>>>>
                                        IN
                                        <<<<1>>, <<2>>, <<3>>>>)[
                                          (1 \div 1)
                                        ])
                                          \div (-(1 \div 1 + 1 ^ 1)))
                                      >>), (Len((CASE FALSE
                                        \/ FALSE
                                        \/ FALSE
                                        \/ FALSE
                                        -> <<
                                          1, <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>
                                        >>)[
                                      2
                                    ])
                                      ^ (IF Head(<<1, 2, 3>>) >= <<1, var0>>[1]
                                      THEN (CHOOSE bound231 \in { <<1>>,
                                        <<2>>,
                                        <<3>> }:
                                        FALSE)[
                                        1
                                      ]
                                        - <<1, 2, 3>>[1]
                                          ^ (IF FALSE THEN 1 ELSE 1)
                                      ELSE <<1, 2, 3>>[(Head(<<1, 1, 1, 1>>))])
                                      \div Cardinality({ [field144 |->
                                            <<
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>
                                            >>][
                                          "field144"
                                        ][
                                          1
                                        ],
                                        (Append(<<>>, "default_OF_MODEL")),
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                      })
                                        ^ 1), 1)))
                                    ELSE 1)
                                      % 1)
                                      + 1
                                  [] OTHER -> 1), 1, 1
                              >>
                            IN
                            [field117 |-> ""])[
                              "field117"
                            ]
                            <=> FALSE
                          THEN 1
                          ELSE 1)
                        ],
                        <<"1", "2", "3">>,
                        <<"1", "2", "3">> }
                    IN
                    <<
                      [field116 |->
                          [
                            indexedArg232 \in {"1"} |->
                              [field114 |->
                                  [field112 |-> TRUE,
                                    field113 |-> "value1_OF_MODEL"],
                                field115 |-> <<"1", [field111 |-> "1"], "1">>]
                          ]], [field116 |->
                          [
                            indexedArg233 \in {"2"} |->
                              [field114 |->
                                  [field112 |-> FALSE,
                                    field113 |-> "value2_OF_MODEL"],
                                field115 |-> <<"2", [field111 |-> "2"], "2">>]
                          ]], [field116 |->
                          [
                            indexedArg234 \in {"3"} |->
                              [field114 |->
                                  [field112 |-> TRUE,
                                    field113 |-> "value3_OF_MODEL"],
                                field115 |-> <<"3", [field111 |-> "3"], "3">>]
                          ]]
                    >>) EXCEPT
                      ![1] =
                        [field116 |->
                            [
                              terminalArg235 \in { "1", "2", "3" } |->
                                [field114 |->
                                    [field112 |-> FALSE,
                                      field113 |-> "default_OF_MODEL"],
                                  field115 |-> <<var0, [field111 |-> ""], var0>>]
                            ]]
                  ][
                    1
                  ][
                    "field116"
                  ][
                    ""
                  ]) EXCEPT
                  !["field114"] =
                    [field112 |-> FALSE, field113 |-> "default_OF_MODEL"]
              ][
                "field115"
              ]) EXCEPT
              ![1] = var0
          ][
            1
          ]
        /\ step' = step + 1)
      \/ (\E actionParam236 \in IF Head((label237 ::
        (IF (label238 ::
          (IF <<>>[
            (Head((Append([
              (IF var0
                \notin { var0,
                  var0,
                  var0,
                  var0,
                  ((LET (*
                    @type: (() => Seq({ field149: Str }));
                  *)
                  LocalOp239 ==
                    Tail((label240 ::
                      (Append(<<
                        [field149 |-> "1"], [field149 |-> "2"], [field149 |->
                            "3"]
                      >>, [
                        terminalArg241 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          [field149 |-> ""]
                      ][
                        (CHOOSE bound242 \in {}:
                          CASE (~FALSE => ~FALSE)
                              => [
                                terminalArg243 \in { {"1"}, {"2"}, {"3"} } |->
                                  1
                              ][
                                { "1", "2", "3" }
                              ]
                                >= 1 \div 1
                              -> ~([
                                terminalArg244 \in
                                  { [
                                      indexedArg245 \in
                                        {[ indexedArg246 \in {"1"} |-> "1" ]} |->
                                        <<{"1"}>>
                                    ],
                                    [
                                      indexedArg247 \in
                                        {[ indexedArg248 \in {"2"} |-> "2" ]} |->
                                        <<{"2"}>>
                                    ],
                                    [
                                      indexedArg249 \in
                                        {[ indexedArg250 \in {"3"} |-> "3" ]} |->
                                        <<{"3"}>>
                                    ] } |->
                                  1
                              ][
                                [
                                  terminalArg251 \in
                                    { [ indexedArg252 \in {"1"} |-> "1" ],
                                      [ indexedArg253 \in {"2"} |-> "2" ],
                                      [ indexedArg254 \in {"3"} |-> "3" ] } |->
                                    <<{ "1", "2", "3" }>>
                                ]
                              ]
                                > (IF FALSE THEN 1 ELSE 1)))
                      ]))))
                  IN
                  Head((LET (*
                    @type: ((Bool, Int, Seq(MODEL)) => Seq({ field149: Str }));
                  *)
                  LocalOp258(parameter255, parameter256, parameter257) ==
                    [
                      (CASE [
                          (Head([field150 |-> 1,
                            field151 |->
                              <<
                                [
                                  indexedArg259 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg260 \in
                                        {<<{"value1_OF_MODEL"}>>} |->
                                        <<{1}>>
                                    ]
                                ], [
                                  indexedArg261 \in {"value2_OF_MODEL"} |->
                                    [
                                      indexedArg262 \in
                                        {<<{"value2_OF_MODEL"}>>} |->
                                        <<{2}>>
                                    ]
                                ], [
                                  indexedArg263 \in {"value3_OF_MODEL"} |->
                                    [
                                      indexedArg264 \in
                                        {<<{"value3_OF_MODEL"}>>} |->
                                        <<{3}>>
                                    ]
                                ]
                              >>][
                            "field151"
                          ]))[
                            [field152 |-> "default_OF_MODEL",
                              field153 |-> <<parameter255>>,
                              field154 |-> parameter256,
                              field155 |->
                                [
                                  terminalArg265 \in { <<TRUE>>, <<FALSE>> } |->
                                    <<FALSE>>
                                ]][
                              "field152"
                            ]
                          ] EXCEPT
                            ![Head((CASE [
                                terminalArg266 \in
                                  { [
                                      indexedArg267 \in {1} |->
                                        <<
                                          [field156 |-> "value1_OF_MODEL"], "1",
                                          {TRUE}
                                        >>
                                    ],
                                    [
                                      indexedArg268 \in {2} |->
                                        <<
                                          [field156 |-> "value2_OF_MODEL"], "2",
                                          {FALSE}
                                        >>
                                    ],
                                    [
                                      indexedArg269 \in {3} |->
                                        <<
                                          [field156 |-> "value3_OF_MODEL"], "3",
                                          {TRUE}
                                        >>
                                    ] } |->
                                  parameter255
                              ][
                                [
                                  terminalArg270 \in { 1, 2, 3 } |->
                                    <<
                                      [field156 |-> "default_OF_MODEL"], var0, {
                                      TRUE,
                                        FALSE }
                                    >>
                                ]
                              ]
                                -> LET (*
                                  @type: (() => (<<MODEL, Bool, Set(Int), MODEL, Str>> -> <<Seq(Seq(Set(MODEL)))>>));
                                *)
                                LocalOp271 ==
                                  [
                                    terminalArg272 \in
                                      { <<
                                          "value1_OF_MODEL", TRUE, {1}, "value1_OF_MODEL",
                                          "1"
                                        >>,
                                        <<
                                          "value2_OF_MODEL", FALSE, {2}, "value2_OF_MODEL",
                                          "2"
                                        >>,
                                        <<
                                          "value3_OF_MODEL", TRUE, {3}, "value3_OF_MODEL",
                                          "3"
                                        >> } |->
                                      <<
                                        <<
                                          <<{"value1_OF_MODEL"}>>, <<
                                            {"value2_OF_MODEL"}
                                          >>
                                        >>
                                      >>
                                  ]
                                IN
                                LET (*
                                  @type: (() => Bool);
                                *)
                                LocalOp273 == FALSE
                                IN
                                [
                                  terminalArg274 \in
                                    { <<
                                        "value1_OF_MODEL", TRUE, {1}, "value1_OF_MODEL",
                                        "1"
                                      >>,
                                      <<
                                        "value2_OF_MODEL", FALSE, {2}, "value2_OF_MODEL",
                                        "2"
                                      >>,
                                      <<
                                        "value3_OF_MODEL", TRUE, {3}, "value3_OF_MODEL",
                                        "3"
                                      >> } |->
                                    <<
                                      <<
                                        <<{"value1_OF_MODEL"}>>, <<
                                          {"value2_OF_MODEL"}
                                        >>
                                      >>
                                    >>
                                ]
                              [] parameter255
                                -> [field157 |->
                                    [
                                      terminalArg275 \in
                                        { <<
                                            "value1_OF_MODEL", TRUE, {1}, "value1_OF_MODEL",
                                            "1"
                                          >>,
                                          <<
                                            "value2_OF_MODEL", FALSE, {2}, "value2_OF_MODEL",
                                            "2"
                                          >>,
                                          <<
                                            "value3_OF_MODEL", TRUE, {3}, "value3_OF_MODEL",
                                            "3"
                                          >> } |->
                                        <<
                                          <<
                                            <<{"value1_OF_MODEL"}>>, <<
                                              {"value2_OF_MODEL"}
                                            >>
                                          >>
                                        >>
                                    ]][
                                  "field157"
                                ])[
                              (LET (*
                                @type: (() => <<MODEL, Bool, Set(Int), MODEL, Str>>);
                              *)
                              LocalOp276 ==
                                <<
                                  "default_OF_MODEL", parameter255, { 1, 2, 3 },
                                  "default_OF_MODEL", ""
                                >>
                              IN
                              LET (*
                                @type: ((MODEL, Int, Int, Bool) => Seq(Set((Bool -> Int))));
                              *)
                              LocalOp281(parameter277, parameter278, parameter279,
                              parameter280) ==
                                Append(<<
                                  {[ indexedArg282 \in {TRUE} |-> 1 ]}, {[
                                    indexedArg283 \in {FALSE} |->
                                      2
                                  ]}, {[ indexedArg284 \in {TRUE} |-> 3 ]}
                                >>, { [ indexedArg285 \in {TRUE} |-> 1 ],
                                  [ indexedArg286 \in {FALSE} |-> 2 ],
                                  [ indexedArg287 \in {TRUE} |-> 3 ] })
                              IN
                              IF FALSE
                              THEN <<
                                "default_OF_MODEL", parameter255, { 1, 2, 3 }, "default_OF_MODEL",
                                var0
                              >>
                              ELSE <<
                                "default_OF_MODEL", FALSE, { 1, 2, 3 }, "default_OF_MODEL",
                                ""
                              >>)
                            ][
                              1
                            ])] =
                              Head((CHOOSE bound288 \in <<
                                parameter255, <<
                                  <<{ <<<<{1}>>>>, <<<<{2}>>>>, <<<<{3}>>>> }>>
                                >>
                              >>[
                                2
                              ][
                                1
                              ][
                                1
                              ]:
                                parameter255))
                        ]
                          /= Head((Head((LET (*
                            @type: (({ field160: Set(MODEL) }, MODEL, (MODEL -> Int), Int, (Set(Set(Bool)) -> MODEL)) => Seq(MODEL));
                          *)
                          LocalOp294(parameter289, parameter290, parameter291, parameter292,
                          parameter293) ==
                            parameter257
                          IN
                          LET (*
                            @type: ((Seq(MODEL)) => MODEL);
                          *)
                          LocalOp296(parameter295) == "default_OF_MODEL"
                          IN
                          [field159 |->
                              <<
                                <<
                                  [field158 |-> <<1>>], <<
                                    <<
                                      [
                                        indexedArg297 \in
                                          {<<{"value1_OF_MODEL"}>>} |->
                                          <<{1}>>
                                      ]
                                    >>
                                  >>
                                >>, <<
                                  [field158 |-> <<2>>], <<
                                    <<
                                      [
                                        indexedArg298 \in
                                          {<<{"value2_OF_MODEL"}>>} |->
                                          <<{2}>>
                                      ]
                                    >>
                                  >>
                                >>, <<
                                  [field158 |-> <<3>>], <<
                                    <<
                                      [
                                        indexedArg299 \in
                                          {<<{"value3_OF_MODEL"}>>} |->
                                          <<{3}>>
                                      ]
                                    >>
                                  >>
                                >>
                              >>])[
                            "field159"
                          ][
                            (CASE parameter255
                                -> LET (*
                                  @type: ((Set(MODEL)) => <<(MODEL -> <<MODEL>>)>>);
                                *)
                                LocalOp301(parameter300) ==
                                  <<
                                    [
                                      terminalArg302 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        <<"default_OF_MODEL">>
                                    ]
                                  >>
                                IN
                                1
                              [] parameter255 -> parameter256
                              [] Head(<<TRUE, FALSE>>) -> parameter256 ^ 1
                              [] <<TRUE, FALSE>>[parameter256] -> parameter256
                              [] LET (*
                                @type: ((Seq((Int -> Bool)), MODEL) => Bool);
                              *)
                              LocalOp305(parameter303, parameter304) == FALSE
                              IN
                              LET (*
                                @type: (() => <<Int>>);
                              *)
                              LocalOp306 == <<1>>
                              IN
                              parameter255
                                -> parameter256 + 1
                              [] CHOOSE bound307 \in { TRUE, FALSE }:
                                parameter255
                                -> [field164 |->
                                    [
                                      terminalArg308 \in { <<TRUE>>, <<FALSE>> } |->
                                        parameter255
                                    ],
                                  field165 |-> "default_OF_MODEL",
                                  field166 |->
                                    [field161 |-> [field162 |-> FALSE]],
                                  field167 |->
                                    [field163 |->
                                        [
                                          terminalArg309 \in { TRUE, FALSE } |->
                                            parameter255
                                        ]],
                                  field168 |-> parameter256,
                                  field169 |-> 1,
                                  field170 |-> parameter256,
                                  field171 |-> "default_OF_MODEL"][
                                  "field168"
                                ]
                              [] CHOOSE bound310 \in { TRUE, FALSE }: FALSE
                                -> Len(<<
                                  <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                >>)
                              [] OTHER -> 1 % parameter256)
                          ][
                            2
                          ])))
                          -> LocalOp239
                        [] parameter256
                          + ((IF IF 2
                            > (LET (*
                              @type: ((Bool) => Int);
                            *)
                            LocalOp312(parameter311) == 1
                            IN
                            LET (*
                              @type: (() => (((Bool -> MODEL) -> { field172: MODEL }) -> (Seq(Str) -> (Int -> MODEL))));
                            *)
                            LocalOp313 ==
                              [
                                terminalArg314 \in
                                  { [
                                      indexedArg315 \in
                                        {[
                                          indexedArg316 \in {TRUE} |->
                                            "value1_OF_MODEL"
                                        ]} |->
                                        [field172 |-> "value1_OF_MODEL"]
                                    ],
                                    [
                                      indexedArg317 \in
                                        {[
                                          indexedArg318 \in {FALSE} |->
                                            "value2_OF_MODEL"
                                        ]} |->
                                        [field172 |-> "value2_OF_MODEL"]
                                    ] } |->
                                  [
                                    terminalArg319 \in
                                      { <<"1">>, <<"2">>, <<"3">> } |->
                                      [
                                        terminalArg320 \in { 1, 2 } |->
                                          "default_OF_MODEL"
                                      ]
                                  ]
                              ]
                            IN
                            LET (*
                              @type: (() => Int);
                            *)
                            LocalOp321 == parameter256
                            IN
                            1)
                          THEN IsFiniteSet([
                            terminalArg322 \in
                              { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                              { <<"1">>, <<"2">>, <<"3">> }
                          ][
                            "default_OF_MODEL"
                          ])
                          ELSE [field173 |-> parameter256]["field173"]
                            >= parameter256
                          THEN [
                            (label323 ::
                              <<
                                1, [
                                  terminalArg324 \in { TRUE, FALSE } |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                ], parameter256, 1
                              >>) EXCEPT
                              ![3] =
                                CHOOSE bound325 \in { 1, 2, 3 }: parameter255
                          ][
                            3
                          ]
                          ELSE parameter256)
                            % parameter256)
                          <= [field174 |-> parameter256]["field174"]
                          -> [
                            ((LET (*
                              @type: (() => Seq({ field149: Str }));
                            *)
                            LocalOp326 ==
                              (Head((Append(<<
                                [
                                  indexedArg327 \in
                                    {<<"value1_OF_MODEL", <<TRUE>>>>} |->
                                    <<[field149 |-> "1"]>>
                                ], [
                                  indexedArg328 \in
                                    {<<"value2_OF_MODEL", <<FALSE>>>>} |->
                                    <<[field149 |-> "2"]>>
                                ], [
                                  indexedArg329 \in
                                    {<<"value3_OF_MODEL", <<TRUE>>>>} |->
                                    <<[field149 |-> "3"]>>
                                ]
                              >>, [
                                terminalArg330 \in
                                  { <<"value1_OF_MODEL", <<TRUE>>>>,
                                    <<"value2_OF_MODEL", <<FALSE>>>> } |->
                                  <<
                                    [field149 |-> "1"], [field149 |-> "2"], [field149 |->
                                        "3"]
                                  >>
                              ]))))[
                                <<"default_OF_MODEL", <<TRUE, FALSE>>>>
                              ]
                            IN
                            SubSeq(<<
                              [field149 |-> "1"], [field149 |-> "2"], [field149 |->
                                  "3"]
                            >>, parameter256, 1))) EXCEPT
                              ![parameter256] = [field149 |-> var0]
                          ]) EXCEPT
                        ![1] = [field149 |-> ""]
                    ]
                  IN
                  <<[field149 |-> "1"], [field149 |-> "2"], [field149 |-> "3"]>>))))[
                    "field149"
                  ] }
              THEN <<<<1, 2, 3>>>>
              ELSE <<<<1, 2, 3>>>>)[
                1
              ] EXCEPT
                ![1] = 1
            ], 1)
              \o <<1, 2, 3>>)))
          ][
            "field148"
          ]
          THEN [
            terminalArg331 \in
              { [ indexedArg332 \in {{"value1_OF_MODEL"}} |-> 1 ],
                [ indexedArg333 \in {{"value2_OF_MODEL"}} |-> 2 ],
                [ indexedArg334 \in {{"value3_OF_MODEL"}} |-> 3 ] } |->
              FALSE
          ]
          ELSE [
            terminalArg335 \in
              { [ indexedArg336 \in {{"value1_OF_MODEL"}} |-> 1 ],
                [ indexedArg337 \in {{"value2_OF_MODEL"}} |-> 2 ],
                [ indexedArg338 \in {{"value3_OF_MODEL"}} |-> 3 ] } |->
              FALSE
          ]))[
          [
            terminalArg339 \in { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } |->
              1
          ]
        ]
        THEN <<
          <<"default_OF_MODEL">>, FALSE, <<<<{{TRUE}}>>, <<{{FALSE}}>>>>, [field145 |->
              FALSE,
            field146 |-> var0,
            field147 |-> { TRUE, FALSE }]
        >>
        ELSE <<
          <<"default_OF_MODEL">>, FALSE, <<<<{{TRUE}}>>, <<{{FALSE}}>>>>, [field145 |->
              FALSE,
            field146 |-> "",
            field147 |-> { TRUE, FALSE }]
        >>))[
        3
      ])
        \in { <<{{TRUE}}>>, <<{{FALSE}}>> }
      THEN { TRUE, FALSE }
      ELSE { TRUE, FALSE }:
        \E actionParam340 \in { 1, 2, 3 }:
          step < 5
            /\ FALSE
            /\ var0' = ""
            /\ step' = step + 1
            /\ actionParam236
            /\ FALSE
            /\ actionParam236
            /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  ((label83 ::
      <<TRUE, FALSE>>[
        (IF step
          * (CASE (label84 ::
              (label85 ::
                (Head(<<
                  [field42 |->
                      step
                        + (IF Append((LET (*
                          @type: (({ field46: { field47: Set(Str), field48: Seq(Int), field49: (Int -> MODEL), field50: Seq(Bool), field51: { field52: Bool, field53: Str, field54: Int } }, field55: Int, field56: <<Seq(MODEL)>>, field57: Bool, field58: <<{ field59: Str, field60: Str }>>, field61: ((Int -> Str) -> MODEL), field62: <<(MODEL -> MODEL)>> }) => <<Seq(MODEL)>>);
                        *)
                        LocalOp87(parameter86) ==
                          Head(<<
                            <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>>
                          >>)
                        IN
                        <<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>)[
                          1
                        ], "model88_OF_MODEL")
                          /= (label89 ::
                            (<<"value1_OF_MODEL", "value2_OF_MODEL">>
                              \o [
                                (IF FALSE
                                THEN <<
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>, { [
                                      indexedArg90 \in {TRUE} |->
                                        "1"
                                    ],
                                    [ indexedArg91 \in {FALSE} |-> "2" ],
                                    [ indexedArg92 \in {TRUE} |-> "3" ] }
                                >>[
                                  1
                                ]
                                ELSE (CASE LET (*
                                    @type: (((Set(<<Int>>) -> { field64: (MODEL -> MODEL), field65: MODEL })) => (MODEL -> Seq(Seq(Str))));
                                  *)
                                  LocalOp94(parameter93) ==
                                    CHOOSE bound95 \in (CHOOSE bound96 \in <<
                                      {<<
                                        <<
                                          <<{1}>>, {[
                                            indexedArg97 \in {"value1_OF_MODEL"} |->
                                              <<<<"1">>>>
                                          ]}
                                        >>
                                      >>}, {<<
                                        <<
                                          <<{2}>>, {[
                                            indexedArg98 \in {"value2_OF_MODEL"} |->
                                              <<<<"2">>>>
                                          ]}
                                        >>
                                      >>}, {<<
                                        <<
                                          <<{3}>>, {[
                                            indexedArg99 \in {"value3_OF_MODEL"} |->
                                              <<<<"3">>>>
                                          ]}
                                        >>
                                      >>}
                                    >>[
                                      step
                                    ]:
                                      1 >= step)[
                                      step
                                    ][
                                      2
                                    ]:
                                      [field71 |->
                                            [field66 |-> 1,
                                              field67 |-> [field68 |-> step],
                                              field69 |-> var0,
                                              field70 |-> 1],
                                          field72 |-> <<"">>,
                                          field73 |-> "default_OF_MODEL",
                                          field74 |->
                                            { <<"value1_OF_MODEL", 1>>,
                                              <<"value2_OF_MODEL", 2>>,
                                              <<"value3_OF_MODEL", 3>> },
                                          field75 |->
                                            [
                                              terminalArg100 \in
                                                { <<{1}, 1>>,
                                                  <<{2}, 2>>,
                                                  <<{3}, 3>> } |->
                                                [
                                                  terminalArg101 \in
                                                    { <<TRUE>>, <<FALSE>> } |->
                                                    { 1, 2, 3 }
                                                ]
                                            ]][
                                          "field75"
                                        ][
                                          [
                                            <<{ 1, 2, 3 }, step>> EXCEPT
                                              ![1] = { 1, 2, 3 }
                                          ]
                                        ]
                                          \notin { (LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp102 == "default_OF_MODEL"
                                            IN
                                            [
                                              terminalArg103 \in
                                                { <<TRUE>>, <<FALSE>> } |->
                                                { 1, 2, 3 }
                                            ]),
                                            [
                                              terminalArg104 \in
                                                { <<TRUE>>, <<FALSE>> } |->
                                                { 1, 2, 3 }
                                            ] }
                                        /\ (LET (*
                                          @type: ((((MODEL, Seq({ field76: MODEL }), Seq((Bool -> Int)), MODEL) => Int), Bool, Str, Str, (Set(Seq(MODEL)) -> ({ field77: Int, field78: Str } -> Bool))) => (<<MODEL, Set(Seq(Str))>> -> Bool));
                                        *)
                                        LocalOp110(parameter105(_, _, _, _), parameter106,
                                        parameter107, parameter108, parameter109) ==
                                          [
                                            terminalArg111 \in
                                              { <<"value1_OF_MODEL", {<<"1">>}>>,
                                                <<"value2_OF_MODEL", {<<"2">>}>>,
                                                <<"value3_OF_MODEL", {<<"3">>}>>
                                              } |->
                                              FALSE
                                          ]
                                        IN
                                        [
                                          [
                                            terminalArg112 \in
                                              { <<"value1_OF_MODEL", {<<"1">>}>>,
                                                <<"value2_OF_MODEL", {<<"2">>}>>,
                                                <<"value3_OF_MODEL", {<<"3">>}>>
                                              } |->
                                              FALSE
                                          ] EXCEPT
                                            ![<<
                                              "default_OF_MODEL", { <<"1">>,
                                                <<"2">>,
                                                <<"3">> }
                                            >>] =
                                              FALSE
                                        ])[
                                          (label113(bound95) ::
                                            [field79 |->
                                                [
                                                  terminalArg114 \in
                                                    { {"value1_OF_MODEL"},
                                                      {"value2_OF_MODEL"} } |->
                                                    <<TRUE, FALSE>>
                                                ],
                                              field80 |->
                                                <<
                                                  "default_OF_MODEL", { <<"1">>,
                                                    <<"2">>,
                                                    <<"3">> }
                                                >>,
                                              field81 |->
                                                [
                                                  terminalArg115 \in
                                                    { TRUE, FALSE } |->
                                                    1
                                                ]])[
                                            "field80"
                                          ]
                                        ]
                                        /\ (IF -step >= <<1, 2, 3>>[1]
                                        THEN step * 1
                                          >= (CHOOSE bound116 \in { 1, 2, 3 }:
                                            FALSE)
                                        ELSE "model117_OF_MODEL"
                                          \in <<
                                            {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                          >>[
                                            step
                                          ])
                                        /\ ((IF IsFiniteSet({ TRUE, FALSE })
                                        THEN [field82 |-> FALSE]["field82"]
                                        ELSE FALSE => FALSE)
                                          => (CASE FALSE -> [field83 |-> FALSE]
                                            [] OTHER -> [field83 |-> FALSE])[
                                            "field83"
                                          ])
                                  IN
                                  { step, step, step } \subseteq {1}
                                    -> CHOOSE bound118 \in LET (*
                                      @type: ((Bool) => Set({ field63: Seq(MODEL) }));
                                    *)
                                    LocalOp120(parameter119) ==
                                      CASE Head((Tail((label121 ::
                                          <<TRUE, FALSE>>))))
                                          -> (SubSeq(<<
                                            <<
                                              <<{"value1_OF_MODEL"}>>, {[field63 |->
                                                  <<"value1_OF_MODEL">>]}, TRUE
                                            >>, <<
                                              <<{"value2_OF_MODEL"}>>, {[field63 |->
                                                  <<"value2_OF_MODEL">>]}, FALSE
                                            >>
                                          >>, step, 1))[
                                            step
                                          ][
                                            2
                                          ]
                                    IN
                                    {}:
                                      CASE ~FALSE
                                          -> IF (CASE FALSE -> var0
                                            [] OTHER -> "")
                                            /= Head(<<"1", "2", "3">>)
                                            <=> FALSE
                                          THEN (LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp122 == Head(<<TRUE, FALSE>>)
                                          IN
                                          LET (*
                                            @type: ((Bool, ((Bool -> Int) -> { field84: Int, field85: Set(Str), field86: Set(Int) })) => (Set({ field87: Bool }) -> (Int -> Int)));
                                          *)
                                          LocalOp125(parameter123, parameter124) ==
                                            CASE parameter123
                                                -> [
                                                  terminalArg126 \in
                                                    { {[field87 |-> TRUE]},
                                                      {[field87 |-> FALSE]} } |->
                                                    [
                                                      terminalArg127 \in
                                                        { 1, 2, 3 } |->
                                                        step
                                                    ]
                                                ]
                                              [] FALSE
                                                -> [
                                                  terminalArg128 \in
                                                    { {[field87 |-> TRUE]},
                                                      {[field87 |-> FALSE]} } |->
                                                    [
                                                      terminalArg129 \in
                                                        { 1, 2, 3 } |->
                                                        1
                                                    ]
                                                ]
                                              [] parameter123
                                                -> [
                                                  terminalArg130 \in
                                                    { {[field87 |-> TRUE]},
                                                      {[field87 |-> FALSE]} } |->
                                                    [
                                                      terminalArg131 \in
                                                        { 1, 2, 3 } |->
                                                        step
                                                    ]
                                                ]
                                              [] OTHER
                                                -> [
                                                  terminalArg132 \in
                                                    { {[field87 |-> TRUE]},
                                                      {[field87 |-> FALSE]} } |->
                                                    [
                                                      terminalArg133 \in
                                                        { 1, 2, 3 } |->
                                                        1
                                                    ]
                                                ]
                                          IN
                                          LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp134 == FALSE
                                          IN
                                          LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp135 == FALSE
                                          IN
                                          LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp136 == FALSE
                                          IN
                                          LET (*
                                            @type: (() => { field88: Bool });
                                          *)
                                          LocalOp137 == [field88 |-> FALSE]
                                          IN
                                          FALSE)
                                            = FALSE
                                          ELSE LET (*
                                            @type: ((((Bool) => Bool)) => Bool);
                                          *)
                                          LocalOp139(parameter138(_)) ==
                                            step < step
                                          IN
                                          LET (*
                                            @type: ((Bool, ((Int) => Seq((Str -> Bool))), Int, <<(Seq(Bool) -> { field89: Str })>>, Bool, Str) => Bool);
                                          *)
                                          LocalOp146(parameter140, parameter141(_),
                                          parameter142, parameter143, parameter144,
                                          parameter145) ==
                                            (CHOOSE bound147 \in { "value1_OF_MODEL",
                                              "value2_OF_MODEL" }:
                                              parameter144)
                                              \in { "default_OF_MODEL",
                                                "default_OF_MODEL",
                                                "default_OF_MODEL",
                                                "default_OF_MODEL",
                                                "default_OF_MODEL",
                                                "default_OF_MODEL" }
                                          IN
                                          { <<
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>, [field90 |-> FALSE,
                                                field91 |-> step], [
                                                terminalArg148 \in
                                                  { {"value1_OF_MODEL"},
                                                    {"value2_OF_MODEL"} } |->
                                                  FALSE
                                              ], 1, [
                                                terminalArg149 \in
                                                  { "1", "2", "3" } |->
                                                  <<1, 2, 3>>
                                              ]
                                            >>,
                                            <<
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>, [field90 |-> FALSE,
                                                field91 |-> step], [
                                                terminalArg150 \in
                                                  { {"value1_OF_MODEL"},
                                                    {"value2_OF_MODEL"} } |->
                                                  FALSE
                                              ], 1, [
                                                terminalArg151 \in
                                                  { "1", "2", "3" } |->
                                                  <<1, 2, 3>>
                                              ]
                                            >>,
                                            <<
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>, [field90 |-> FALSE,
                                                field91 |-> step], [
                                                terminalArg152 \in
                                                  { {"value1_OF_MODEL"},
                                                    {"value2_OF_MODEL"} } |->
                                                  FALSE
                                              ], 1, [
                                                terminalArg153 \in
                                                  { "1", "2", "3" } |->
                                                  <<1, 2, 3>>
                                              ]
                                            >> }
                                            \subseteq (LET (*
                                              @type: ((<<Bool, Bool>>, Str, (Seq(Bool) -> ({ field92: Int, field93: Int, field94: Bool, field95: Bool } -> Bool)), <<(Seq(Int) -> Bool)>>, { field100: Set(Int), field101: Set(MODEL), field102: Set(Set(Bool)), field103: Seq(Set(Int)), field104: MODEL, field105: ((Str -> Int) -> Seq(MODEL)), field96: { field97: { field98: MODEL } }, field99: MODEL }, MODEL) => Set(<<Seq(MODEL), { field90: Bool, field91: Int }, (Set(MODEL) -> Bool), Int, (Str -> Seq(Int))>>));
                                            *)
                                            LocalOp160(parameter154, parameter155,
                                            parameter156, parameter157, parameter158,
                                            parameter159) ==
                                              { <<
                                                  <<"value1_OF_MODEL">>, [field90 |->
                                                      TRUE,
                                                    field91 |-> 1], [
                                                    indexedArg161 \in
                                                      {{"value1_OF_MODEL"}} |->
                                                      TRUE
                                                  ], 1, [
                                                    indexedArg162 \in {"1"} |->
                                                      <<1>>
                                                  ]
                                                >>,
                                                <<
                                                  <<"value2_OF_MODEL">>, [field90 |->
                                                      FALSE,
                                                    field91 |-> 2], [
                                                    indexedArg163 \in
                                                      {{"value2_OF_MODEL"}} |->
                                                      FALSE
                                                  ], 2, [
                                                    indexedArg164 \in {"2"} |->
                                                      <<2>>
                                                  ]
                                                >>,
                                                <<
                                                  <<"value3_OF_MODEL">>, [field90 |->
                                                      TRUE,
                                                    field91 |-> 3], [
                                                    indexedArg165 \in
                                                      {{"value3_OF_MODEL"}} |->
                                                      TRUE
                                                  ], 3, [
                                                    indexedArg166 \in {"3"} |->
                                                      <<3>>
                                                  ]
                                                >> }
                                            IN
                                            LET (*
                                              @type: (({ field106: { field107: Set(Str) }, field108: Bool }, Int, MODEL) => Set(<<Seq(MODEL), { field90: Bool, field91: Int }, (Set(MODEL) -> Bool), Int, (Str -> Seq(Int))>>));
                                            *)
                                            LocalOp170(parameter167, parameter168,
                                            parameter169) ==
                                              { <<
                                                  <<"value1_OF_MODEL">>, [field90 |->
                                                      TRUE,
                                                    field91 |-> 1], [
                                                    indexedArg171 \in
                                                      {{"value1_OF_MODEL"}} |->
                                                      TRUE
                                                  ], 1, [
                                                    indexedArg172 \in {"1"} |->
                                                      <<1>>
                                                  ]
                                                >>,
                                                <<
                                                  <<"value2_OF_MODEL">>, [field90 |->
                                                      FALSE,
                                                    field91 |-> 2], [
                                                    indexedArg173 \in
                                                      {{"value2_OF_MODEL"}} |->
                                                      FALSE
                                                  ], 2, [
                                                    indexedArg174 \in {"2"} |->
                                                      <<2>>
                                                  ]
                                                >>,
                                                <<
                                                  <<"value3_OF_MODEL">>, [field90 |->
                                                      TRUE,
                                                    field91 |-> 3], [
                                                    indexedArg175 \in
                                                      {{"value3_OF_MODEL"}} |->
                                                      TRUE
                                                  ], 3, [
                                                    indexedArg176 \in {"3"} |->
                                                      <<3>>
                                                  ]
                                                >> }
                                            IN
                                            LET (*
                                              @type: ((Seq(<<Str>>), ((Bool) => Bool), { field109: { field110: <<Str, Bool>> } }) => MODEL);
                                            *)
                                            LocalOp180(parameter177, parameter178(_),
                                            parameter179) ==
                                              "default_OF_MODEL"
                                            IN
                                            LET (*
                                              @type: (() => (Str -> Seq(Bool)));
                                            *)
                                            LocalOp181 ==
                                              [
                                                terminalArg182 \in
                                                  { "1", "2", "3" } |->
                                                  <<TRUE, FALSE>>
                                              ]
                                            IN
                                            { <<
                                                <<"value1_OF_MODEL">>, [field90 |->
                                                    TRUE,
                                                  field91 |-> 1], [
                                                  indexedArg183 \in
                                                    {{"value1_OF_MODEL"}} |->
                                                    TRUE
                                                ], 1, [
                                                  indexedArg184 \in {"1"} |->
                                                    <<1>>
                                                ]
                                              >>,
                                              <<
                                                <<"value2_OF_MODEL">>, [field90 |->
                                                    FALSE,
                                                  field91 |-> 2], [
                                                  indexedArg185 \in
                                                    {{"value2_OF_MODEL"}} |->
                                                    FALSE
                                                ], 2, [
                                                  indexedArg186 \in {"2"} |->
                                                    <<2>>
                                                ]
                                              >>,
                                              <<
                                                <<"value3_OF_MODEL">>, [field90 |->
                                                    TRUE,
                                                  field91 |-> 3], [
                                                  indexedArg187 \in
                                                    {{"value3_OF_MODEL"}} |->
                                                    TRUE
                                                ], 3, [
                                                  indexedArg188 \in {"3"} |->
                                                    <<3>>
                                                ]
                                              >> })
                                        [] CHOOSE bound189 \in Head(<<
                                          { FALSE,
                                            FALSE,
                                            FALSE,
                                            FALSE,
                                            FALSE,
                                            FALSE,
                                            FALSE }
                                        >>):
                                          <<
                                            { {"value1_OF_MODEL"},
                                              {"value2_OF_MODEL"} }
                                          >>[
                                            1
                                          ]
                                            \subseteq { {"value1_OF_MODEL"},
                                              {"value2_OF_MODEL"} }
                                          -> FALSE
                                  [] OTHER
                                    -> [field63 |->
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>])[
                                  "field63"
                                ]) EXCEPT
                                  ![step] = "default_OF_MODEL"
                              ]))
                        THEN 1
                        ELSE step),
                    field43 |-> "default_OF_MODEL",
                    field44 |-> <<1, 2, 3>>,
                    field45 |-> <<TRUE, FALSE>>]
                >>)))[
                "field44"
              ][
                1
              ])
              >= step
              -> <<1, 2, 3>>)[
            1
          ]
          >= step
        THEN 1
        ELSE step)
      ])
    /\ FALSE
    /\ FALSE
    /\ FALSE
    /\ FALSE
    /\ FALSE
    /\ FALSE)
    /= FALSE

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
