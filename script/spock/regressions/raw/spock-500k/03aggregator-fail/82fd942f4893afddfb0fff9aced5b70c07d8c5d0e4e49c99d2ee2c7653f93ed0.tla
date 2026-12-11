------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: MODEL;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (((Set(Bool) -> Set({ field0: Bool, field1: MODEL, field2: MODEL, field3: MODEL }))) => Seq(Set(MODEL)));
*)
Op3(parameter2) ==
  Head([
    arg4 \in
      (label5 ::
        { { (IF (CHOOSE bound6 \in {[
              [ terminalArg88 \in { <<1>>, <<2>>, <<3>> } |-> <<FALSE>> ] EXCEPT
                ![(Head((CHOOSE bound7 \in { [
                    ([
                      arg8 \in
                        Head((SubSeq([
                          <<<<<<{TRUE}>>>>>> EXCEPT
                            ![(CHOOSE bound9 \in {1}:
                              \E q10 \in {<<{<<"1">>}>>}: FALSE)
                              * (<<1>>[1] \div (1 + 1))] =
                              SubSeq((Append(<<<<<<{TRUE}>>>>>>, <<<<{TRUE}>>>>))[
                                (Len(<<
                                  [field5 |-> 1,
                                    field6 |->
                                      [field7 |-> "1",
                                        field8 |-> <<"value1_OF_MODEL">>]]
                                >>))
                              ], (CHOOSE bound11 \in DOMAIN <<
                                "value1_OF_MODEL"
                              >>:
                                bound11 >= 1), (CHOOSE bound12 \in {1}
                                \union {1}:
                                IsFiniteSet({<<TRUE>>})))
                        ][
                          ((label13 ::
                            (CHOOSE bound14 \in {1}:
                              CHOOSE bound15 \in {TRUE}: bound15))
                            % (Len(<<{"1"}>>)
                              \div (LET (*
                                @type: (() => Int);
                              *)
                              LocalOp16 == 1
                              IN
                              LET (*@type: (() => Int); *) LocalOp17 == 1 IN
                              LET (*
                                @type: ((MODEL, Str, (({ field9: Bool }, Set(Int)) => Seq(MODEL))) => (<<Int, { field10: Int }, MODEL, <<Str>>>> -> { field11: Bool }));
                              *)
                              LocalOp21(parameter18, parameter19, parameter20(_,
                              _)) ==
                                [
                                  terminalArg22 \in
                                    {<<
                                      1, [field10 |-> 1], "value1_OF_MODEL", <<
                                        "1"
                                      >>
                                    >>} |->
                                    [field11 |-> FALSE]
                                ]
                              IN
                              LET (*@type: (() => Int); *) LocalOp23 == 1 IN 1))
                              ^ ((1 + 1) - (CASE FALSE -> 1 [] OTHER -> 1)))
                        ], (Head([
                          (CASE (\A q24 \in {1}: FALSE)
                              -> [
                                (CASE FALSE -> <<1>> [] OTHER -> <<1>>) EXCEPT
                                  ![<<1>>[1]] =
                                    [ terminalArg25 \in {1} |-> 1 ][1]
                              ]
                            [] IsFiniteSet((UNION {{[
                              indexedArg26 \in {<<<<"value1_OF_MODEL">>>>} |->
                                "value1_OF_MODEL"
                            ]}}))
                              -> Head((Append(<<<<1>>>>, <<1>>)))
                            [] <<<<TRUE>>>>[1][1] -> <<<<1>>>>[(Head(<<1>>))]
                            [] OTHER -> (Append(<<<<1>>>>, <<1>>))[(1 ^ 1)]) EXCEPT
                            ![1
                              % (LET (*
                                @type: (({ field12: Str, field13: Int, field14: { field15: MODEL, field16: Bool } }, MODEL, Str) => Int);
                              *)
                              LocalOp30(parameter27, parameter28, parameter29) ==
                                1 \div 1
                              IN
                              LET (*
                                @type: ((<<({ field17: Bool, field18: MODEL } -> Seq(Int))>>, (Seq(Set(Str)) -> MODEL), ((Set(Str)) => Bool), MODEL, Int, <<MODEL, Seq(Bool), Int>>, Seq(Set(<<Bool>>)), Str) => Int);
                              *)
                              LocalOp39(parameter31, parameter32, parameter33(_),
                              parameter34, parameter35, parameter36, parameter37,
                              parameter38) ==
                                parameter35
                              IN
                              LET (*@type: (() => Int); *) LocalOp40 == 15 IN
                              LET (*@type: (() => Int); *) LocalOp41 == 1 ^ 1 IN
                              LET (*
                                @type: (() => Int);
                              *)
                              LocalOp42 == CASE FALSE -> 1 [] OTHER -> 1
                              IN
                              LET (*
                                @type: (() => Int);
                              *)
                              LocalOp43 ==
                                LET (*@type: (() => Int); *) LocalOp44 == 1 IN 1
                              IN
                              [ terminalArg45 \in {<<{<<TRUE>>}>>} |-> 1 ][
                                <<{<<TRUE>>}>>
                              ])] =
                              -Head(<<1>>) % Head((SubSeq(<<1>>, 1, 1)))
                        ])), 1)
                          \o (label46 ::
                            (CHOOSE bound47 \in {[
                              terminalArg48 \in
                                {[
                                  indexedArg49 \in {{TRUE}} |->
                                    <<
                                      {"value1_OF_MODEL"}, {"value1_OF_MODEL"}, <<
                                        1
                                      >>, <<1>>, {"value1_OF_MODEL"}
                                    >>
                                ]} |->
                                [field19 |-> <<<<<<{TRUE}>>>>>>]
                            ]}:
                              1 /= 1))[
                            (IF ~FALSE
                            THEN Head(<<
                              [
                                indexedArg50 \in
                                  {{<<
                                    {"1"}, [field20 |-> TRUE, field21 |-> 1], [
                                      indexedArg51 \in {TRUE} |->
                                        "value1_OF_MODEL"
                                    ]
                                  >>}} |->
                                  [
                                    indexedArg52 \in {{TRUE}} |->
                                      <<
                                        {"value1_OF_MODEL"}, {"value1_OF_MODEL"},
                                        <<1>>, <<1>>, {"value1_OF_MODEL"}
                                      >>
                                  ]
                              ]
                            >>)
                            ELSE <<
                              [
                                terminalArg53 \in {"value1_OF_MODEL"} |->
                                  FALSE
                              ], [
                                terminalArg54 \in
                                  {{<<
                                    {"1"}, [field20 |-> TRUE, field21 |-> 1], [
                                      indexedArg55 \in {TRUE} |->
                                        "value1_OF_MODEL"
                                    ]
                                  >>}} |->
                                  [
                                    terminalArg56 \in {{TRUE}} |->
                                      <<
                                        {"value1_OF_MODEL"}, {"value1_OF_MODEL"},
                                        <<1>>, <<1>>, {"value1_OF_MODEL"}
                                      >>
                                  ]
                              ]
                            >>[
                              2
                            ])[
                              {
                                (LET (*
                                  @type: (() => <<MODEL>>);
                                *)
                                LocalOp60 == <<"default_OF_MODEL">>
                                IN
                                LET (*
                                  @type: (({ field22: Set(Seq(MODEL)) }, ((Int) => Bool), Seq(Seq(MODEL)), Set((Str -> Set(Int)))) => Set(Set((Str -> MODEL))));
                                *)
                                LocalOp65(parameter61, parameter62(_), parameter63,
                                parameter64) ==
                                  {{[
                                    indexedArg66 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ]}}
                                IN
                                <<
                                  mapped58, [field20 |-> FALSE, field21 |-> 1], [
                                    terminalArg67 \in {TRUE} |->
                                      "default_OF_MODEL"
                                  ]
                                >>):
                                  mapped57 \in
                                    {<<
                                      "default_OF_MODEL", {<<TRUE>>}, <<
                                        FALSE, [
                                          terminalArg59 \in {"value1_OF_MODEL"} |->
                                            FALSE
                                        ]
                                      >>
                                    >>},
                                  mapped58 \in {{"1"}}
                              }
                            ]
                          ][
                            "field19"
                          ][
                            1
                          ])[
                          (CASE (CASE Head(<<TRUE>>) -> 1 ^ 1 [] OTHER -> -1)
                              - (1 * 1) ^ <<1>>[1]
                              /= (label68 ::
                                (IF [field0 |-> FALSE,
                                  field1 |-> "default_OF_MODEL",
                                  field2 |-> "default_OF_MODEL",
                                  field3 |-> "default_OF_MODEL"][
                                  "field0"
                                ]
                                THEN Cardinality({1})
                                ELSE 1))
                              -> [field23 |-> <<{1}>>,
                                field24 |->
                                  [
                                    terminalArg69 \in
                                      {[
                                        indexedArg70 \in
                                          {{[ indexedArg71 \in {TRUE} |-> 1 ]}} |->
                                          {[ indexedArg72 \in {TRUE} |-> "1" ]}
                                      ]} |->
                                      1
                                  ]])[
                            "field24"
                          ][
                            [
                              terminalArg73 \in
                                {{[ indexedArg74 \in {TRUE} |-> 1 ]}} |->
                                {[ indexedArg75 \in {TRUE} |-> "1" ]}
                            ]
                          ]
                        ]) |->
                        <<
                          [
                            indexedArg76 \in {TRUE} |->
                              [ indexedArg77 \in {"value1_OF_MODEL"} |-> <<1>> ]
                          ]
                        >>
                    ][
                      FALSE
                    ]
                      \o <<
                        [
                          indexedArg78 \in {TRUE} |->
                            [ indexedArg79 \in {"value1_OF_MODEL"} |-> <<1>> ]
                        ]
                      >>) EXCEPT
                      ![1] =
                        [
                          terminalArg80 \in {TRUE} |->
                            [ terminalArg81 \in {"value1_OF_MODEL"} |-> <<1>> ]
                        ]
                  ],
                  <<
                    [
                      indexedArg82 \in {TRUE} |->
                        [ indexedArg83 \in {"value1_OF_MODEL"} |-> <<1>> ]
                    ]
                  >>,
                  <<
                    [
                      indexedArg84 \in {TRUE} |->
                        [ indexedArg85 \in {"value1_OF_MODEL"} |-> <<1>> ]
                    ]
                  >>,
                  <<
                    [
                      indexedArg86 \in {TRUE} |->
                        [ indexedArg87 \in {"value1_OF_MODEL"} |-> <<1>> ]
                    ]
                  >> }:
                  FALSE)))[
                  FALSE
                ][
                  "default_OF_MODEL"
                ]] =
                  <<FALSE>>
            ][
              <<1, 2, 3>>
            ]}:
              FALSE)[
              1
            ]
            THEN <<
              [field4 |-> <<"1">>], [field4 |-> <<"2">>], [field4 |-> <<"3">>]
            >>
            ELSE <<
              [field4 |-> <<"1">>], [field4 |-> <<"2">>], [field4 |-> <<"3">>]
            >>)[
              1
            ],
            [field4 |-> <<"1", "2", "3">>],
            [field4 |-> <<"1", "2", "3">>],
            [field4 |-> <<"1", "2", "3">>],
            [field4 |-> <<"1", "2", "3">>],
            [field4 |-> <<"1", "2", "3">>],
            [field4 |-> <<"1", "2", "3">>] },
          { [field4 |-> <<"1">>], [field4 |-> <<"2">>], [field4 |-> <<"3">>] } })
        \intersect { {[field4 |-> <<"1">>]},
          {[field4 |-> <<"2">>]},
          {[field4 |-> <<"3">>]} } |->
      <<<<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>>>>
  ][
    { [field4 |-> <<"1">>], [field4 |-> <<"2">>], [field4 |-> <<"3">>] }
  ])

(*
  @type: (() => <<Str>>);
*)
Op89 ==
  (CHOOSE bound90 \in { (CASE (IF IsFiniteSet(({ FALSE, FALSE, FALSE }
        \intersect { TRUE, FALSE }))
      THEN <<
        <<[ terminalArg91 \in { 1, 2, 3 } |-> FALSE ], "default_OF_MODEL">>, FALSE,
        ""
      >>
      ELSE <<
        <<[ terminalArg92 \in { 1, 2, 3 } |-> FALSE ], "default_OF_MODEL">>, FALSE,
        ""
      >>)[
        2
      ]
        -> <<
          [ indexedArg93 \in {<<"value1_OF_MODEL">>} |-> <<"1">> ], [
            indexedArg94 \in {<<"value2_OF_MODEL">>} |->
              <<"2">>
          ], [ indexedArg95 \in {<<"value3_OF_MODEL">>} |-> <<"3">> ]
        >>)[
      1
    ],
    [
      terminalArg96 \in { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
        <<"">>
    ],
    [
      terminalArg97 \in { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
        <<"">>
    ] }:
    FALSE)[
    <<"value1_OF_MODEL", "value2_OF_MODEL">>
  ]

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {
        filtered98 \in
          (label99 ::
            (DOMAIN Head((SubSeq((<<
              (CASE FALSE
                  -> CASE FALSE
                      -> (CHOOSE bound100 \in { (LET (*
                          @type: (() => Seq(Seq(<<<<Int>>>>)));
                        *)
                        LocalOp101 ==
                          <<>>[
                            (IF (IF IF Head((label102 ::
                              (Head([
                                <<
                                  (CHOOSE bound103 \in { [
                                      terminalArg104 \in
                                        { [field28 |->
                                              [
                                                indexedArg105 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field29 |-> TRUE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg106 \in {TRUE} |->
                                                  <<"value1_OF_MODEL", "1">>
                                              ]],
                                          [field28 |->
                                              [
                                                indexedArg107 \in
                                                  {"value2_OF_MODEL"} |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg108 \in {FALSE} |->
                                                  <<"value2_OF_MODEL", "2">>
                                              ]] } |->
                                        <<TRUE>>
                                    ],
                                    [
                                      terminalArg109 \in
                                        { [field28 |->
                                              [
                                                indexedArg110 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field29 |-> TRUE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg111 \in {TRUE} |->
                                                  <<"value1_OF_MODEL", "1">>
                                              ]],
                                          [field28 |->
                                              [
                                                indexedArg112 \in
                                                  {"value2_OF_MODEL"} |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg113 \in {FALSE} |->
                                                  <<"value2_OF_MODEL", "2">>
                                              ]] } |->
                                        <<TRUE>>
                                    ],
                                    [
                                      terminalArg114 \in
                                        { [field28 |->
                                              [
                                                indexedArg115 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field29 |-> TRUE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg116 \in {TRUE} |->
                                                  <<"value1_OF_MODEL", "1">>
                                              ]],
                                          [field28 |->
                                              [
                                                indexedArg117 \in
                                                  {"value2_OF_MODEL"} |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg118 \in {FALSE} |->
                                                  <<"value2_OF_MODEL", "2">>
                                              ]] } |->
                                        <<TRUE>>
                                    ],
                                    [
                                      terminalArg119 \in
                                        { [field28 |->
                                              [
                                                indexedArg120 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field29 |-> TRUE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg121 \in {TRUE} |->
                                                  <<"value1_OF_MODEL", "1">>
                                              ]],
                                          [field28 |->
                                              [
                                                indexedArg122 \in
                                                  {"value2_OF_MODEL"} |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg123 \in {FALSE} |->
                                                  <<"value2_OF_MODEL", "2">>
                                              ]] } |->
                                        <<TRUE>>
                                    ],
                                    [
                                      terminalArg124 \in
                                        { [field28 |->
                                              [
                                                indexedArg125 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field29 |-> TRUE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg126 \in {TRUE} |->
                                                  <<"value1_OF_MODEL", "1">>
                                              ]],
                                          [field28 |->
                                              [
                                                indexedArg127 \in
                                                  {"value2_OF_MODEL"} |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg128 \in {FALSE} |->
                                                  <<"value2_OF_MODEL", "2">>
                                              ]] } |->
                                        <<TRUE>>
                                    ],
                                    [
                                      terminalArg129 \in
                                        { [field28 |->
                                              [
                                                indexedArg130 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field29 |-> TRUE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg131 \in {TRUE} |->
                                                  <<"value1_OF_MODEL", "1">>
                                              ]],
                                          [field28 |->
                                              [
                                                indexedArg132 \in
                                                  {"value2_OF_MODEL"} |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                indexedArg133 \in {FALSE} |->
                                                  <<"value2_OF_MODEL", "2">>
                                              ]] } |->
                                        <<TRUE>>
                                    ] }:
                                    IsFiniteSet({ "1", "2", "3" }))
                                >> EXCEPT
                                  ![IF CASE IsFiniteSet({ TRUE, FALSE })
                                      -> FALSE
                                    [] ~FALSE
                                      -> <<
                                        <<
                                          [
                                            indexedArg134 \in {1} |->
                                              "value1_OF_MODEL"
                                          ], "1"
                                        >>, <<
                                          [
                                            indexedArg135 \in {2} |->
                                              "value2_OF_MODEL"
                                          ], "2"
                                        >>, <<
                                          [
                                            indexedArg136 \in {3} |->
                                              "value3_OF_MODEL"
                                          ], "3"
                                        >>
                                      >>
                                        = <<
                                          <<
                                            [
                                              indexedArg137 \in {1} |->
                                                "value1_OF_MODEL"
                                            ], "1"
                                          >>, <<
                                            [
                                              indexedArg138 \in {2} |->
                                                "value2_OF_MODEL"
                                            ], "2"
                                          >>, <<
                                            [
                                              indexedArg139 \in {3} |->
                                                "value3_OF_MODEL"
                                            ], "3"
                                          >>
                                        >>
                                    [] 1 <= 1 -> 1 >= 1
                                    [] OTHER -> Head(<<TRUE, FALSE>>)
                                  THEN Len((SubSeq(<<
                                    "value1_OF_MODEL", "value2_OF_MODEL"
                                  >>, 1, 1)))
                                  ELSE IF <<
                                    [field31 |->
                                        [
                                          terminalArg140 \in { 1, 2, 3 } |->
                                            FALSE
                                        ],
                                      field32 |-> 1]
                                  >>
                                    /= <<
                                      [field31 |->
                                          [
                                            terminalArg141 \in { 1, 2, 3 } |->
                                              FALSE
                                          ],
                                        field32 |-> 1]
                                    >>
                                  THEN 1 % 1
                                  ELSE CASE FALSE -> 1] =
                                    [
                                      [
                                        [
                                          terminalArg159 \in
                                            { [field28 |->
                                                  [
                                                    indexedArg160 \in
                                                      {"value1_OF_MODEL"} |->
                                                      [field29 |-> TRUE]
                                                  ],
                                                field30 |->
                                                  [
                                                    indexedArg161 \in {TRUE} |->
                                                      <<"value1_OF_MODEL", "1">>
                                                  ]],
                                              [field28 |->
                                                  [
                                                    indexedArg162 \in
                                                      {"value2_OF_MODEL"} |->
                                                      [field29 |-> FALSE]
                                                  ],
                                                field30 |->
                                                  [
                                                    indexedArg163 \in {FALSE} |->
                                                      <<"value2_OF_MODEL", "2">>
                                                  ]],
                                              [field28 |->
                                                  [
                                                    indexedArg164 \in
                                                      {"value3_OF_MODEL"} |->
                                                      [field29 |-> TRUE]
                                                  ],
                                                field30 |->
                                                  [
                                                    indexedArg165 \in {TRUE} |->
                                                      <<"value3_OF_MODEL", "3">>
                                                  ]] } |->
                                            <<TRUE, FALSE>>
                                        ] EXCEPT
                                          ![(CHOOSE bound142 \in { <<
                                              [field28 |->
                                                  [
                                                    indexedArg143 \in
                                                      {"value1_OF_MODEL"} |->
                                                      [field29 |-> TRUE]
                                                  ],
                                                field30 |->
                                                  [
                                                    indexedArg144 \in {TRUE} |->
                                                      <<"value1_OF_MODEL", "1">>
                                                  ]], <<
                                                [
                                                  indexedArg145 \in
                                                    {"value1_OF_MODEL"} |->
                                                    1
                                                ]
                                              >>, "value1_OF_MODEL", TRUE
                                            >>,
                                            <<
                                              [field28 |->
                                                  [
                                                    indexedArg146 \in
                                                      {"value2_OF_MODEL"} |->
                                                      [field29 |-> FALSE]
                                                  ],
                                                field30 |->
                                                  [
                                                    indexedArg147 \in {FALSE} |->
                                                      <<"value2_OF_MODEL", "2">>
                                                  ]], <<
                                                [
                                                  indexedArg148 \in
                                                    {"value2_OF_MODEL"} |->
                                                    2
                                                ]
                                              >>, "value2_OF_MODEL", FALSE
                                            >>,
                                            <<
                                              [field28 |->
                                                  [
                                                    indexedArg149 \in
                                                      {"value3_OF_MODEL"} |->
                                                      [field29 |-> TRUE]
                                                  ],
                                                field30 |->
                                                  [
                                                    indexedArg150 \in {TRUE} |->
                                                      <<"value3_OF_MODEL", "3">>
                                                  ]], <<
                                                [
                                                  indexedArg151 \in
                                                    {"value3_OF_MODEL"} |->
                                                    3
                                                ]
                                              >>, "value3_OF_MODEL", TRUE
                                            >> }:
                                            FALSE)[
                                            1
                                          ]] =
                                            <<>>
                                      ] EXCEPT
                                        ![[
                                          (IF FALSE
                                          THEN [field28 |->
                                              [
                                                terminalArg152 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                terminalArg153 \in
                                                  { TRUE, FALSE } |->
                                                  <<"default_OF_MODEL", "">>
                                              ]]
                                          ELSE [field28 |->
                                              [
                                                terminalArg154 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  [field29 |-> FALSE]
                                              ],
                                            field30 |->
                                              [
                                                terminalArg155 \in
                                                  { TRUE, FALSE } |->
                                                  <<"default_OF_MODEL", "">>
                                              ]]) EXCEPT
                                            !["field30"] =
                                              CASE FALSE
                                                  -> [
                                                    terminalArg156 \in
                                                      { TRUE, FALSE } |->
                                                      <<"default_OF_MODEL", "">>
                                                  ]
                                                [] FALSE
                                                  -> [
                                                    terminalArg157 \in
                                                      { TRUE, FALSE } |->
                                                      <<"default_OF_MODEL", "">>
                                                  ]
                                        ]] =
                                          SubSeq((SubSeq(<<TRUE, FALSE>>, 1, 1)),
                                          [field38 |->
                                              [field33 |-> <<"1", "2", "3">>,
                                                field34 |-> 1,
                                                field35 |->
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" },
                                                field36 |-> [field37 |-> FALSE]],
                                            field39 |-> 1][
                                            "field39"
                                          ], [
                                            terminalArg158 \in
                                              { <<<<"1">>>>,
                                                <<<<"2">>>>,
                                                <<<<"3">>>> } |->
                                              1
                                          ][
                                            <<<<"1">>, <<"2">>, <<"3">>>>
                                          ])
                                    ]
                              ])))[
                              (CHOOSE bound166 \in {(LET (*
                                @type: ((Int, MODEL, Str) => Seq(MODEL));
                              *)
                              LocalOp170(parameter167, parameter168, parameter169) ==
                                [
                                  <<
                                    <<
                                      <<"value1_OF_MODEL">>, "value1_OF_MODEL", TRUE
                                    >>, <<
                                      <<"value2_OF_MODEL">>, "value2_OF_MODEL", FALSE
                                    >>
                                  >> EXCEPT
                                    ![parameter167] =
                                      <<
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                        parameter168, FALSE
                                      >>
                                ][
                                  parameter167
                                ][
                                  1
                                ]
                              IN
                              [field28 |->
                                  (IF FALSE
                                  THEN <<
                                    [
                                      indexedArg171 \in {"value1_OF_MODEL"} |->
                                        [field29 |-> TRUE]
                                    ], [
                                      indexedArg172 \in {"value2_OF_MODEL"} |->
                                        [field29 |-> FALSE]
                                    ]
                                  >>
                                  ELSE <<
                                    [
                                      indexedArg173 \in {"value1_OF_MODEL"} |->
                                        [field29 |-> TRUE]
                                    ], [
                                      indexedArg174 \in {"value2_OF_MODEL"} |->
                                        [field29 |-> FALSE]
                                    ]
                                  >>)[
                                    (IF FALSE THEN 1 ELSE 1)
                                  ],
                                field30 |->
                                  CASE FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      -> [
                                        [
                                          terminalArg175 \in { TRUE, FALSE } |->
                                            <<"default_OF_MODEL", "">>
                                        ] EXCEPT
                                          ![FALSE] = <<"default_OF_MODEL", "">>
                                      ]
                                    [] Head(<<TRUE, FALSE>>)
                                      -> [field40 |->
                                          [
                                            terminalArg176 \in { TRUE, FALSE } |->
                                              <<"default_OF_MODEL", "">>
                                          ],
                                        field41 |-> "default_OF_MODEL"][
                                        "field40"
                                      ]])}:
                                TRUE)
                            ])
                            THEN (CASE \A q177 \in { (Head([
                                  terminalArg178 \in
                                    { [field48 |-> "1"],
                                      [field48 |-> "2"],
                                      [field48 |-> "3"] } |->
                                    <<
                                      [field47 |->
                                          {<<
                                            <<TRUE, "1">>, TRUE, {"value1_OF_MODEL"}
                                          >>}], [field47 |->
                                          {<<
                                            <<FALSE, "2">>, FALSE, {"value2_OF_MODEL"}
                                          >>}]
                                    >>
                                ][
                                  [field48 |-> ""]
                                ]))[
                                  "field47"
                                ],
                                { (LET (*
                                    @type: (() => (Bool -> <<<<Bool, Str>>, Bool, Set(MODEL)>>));
                                  *)
                                  LocalOp179 ==
                                    [
                                      terminalArg180 \in {TRUE} |->
                                        <<
                                          <<FALSE, "">>, FALSE, {"value1_OF_MODEL"}
                                        >>
                                    ]
                                  IN
                                  [
                                    terminalArg181 \in {TRUE} |->
                                      <<
                                        <<FALSE, "">>, FALSE, {"value1_OF_MODEL"}
                                      >>
                                  ])[
                                    (\A q182 \in {[
                                      indexedArg183 \in
                                        {[field49 |-> <<"value1_OF_MODEL">>]} |->
                                        TRUE
                                    ]}:
                                      FALSE)
                                  ],
                                  (LET (*
                                    @type: ((MODEL) => <<<<Bool, Str>>, Bool, Set(MODEL)>>);
                                  *)
                                  LocalOp185(parameter184) ==
                                    [
                                      <<
                                        <<FALSE, "">>, FALSE, {"value1_OF_MODEL"}
                                      >> EXCEPT
                                        ![1] = <<FALSE, "">>
                                    ]
                                  IN
                                  LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp186 == IF FALSE THEN "" ELSE ""
                                  IN
                                  LET (*
                                    @type: (() => <<<<Bool, Str>>, Bool, Set(MODEL)>>);
                                  *)
                                  LocalOp187 == LocalOp185("default_OF_MODEL")
                                  IN
                                  LET (*
                                    @type: ((Str) => <<<<Bool, Str>>, Bool, Set(MODEL)>>);
                                  *)
                                  LocalOp189(parameter188) ==
                                    IF FALSE
                                    THEN <<
                                      <<FALSE, parameter188>>, FALSE, {"value1_OF_MODEL"}
                                    >>
                                    ELSE <<
                                      <<FALSE, "">>, FALSE, {"value1_OF_MODEL"}
                                    >>
                                  IN
                                  <<<<FALSE, "">>, FALSE, {"value1_OF_MODEL"}>>),
                                  (CASE FALSE
                                      -> <<
                                        <<
                                          <<TRUE, "1">>, TRUE, {"value1_OF_MODEL"}
                                        >>
                                      >>)[
                                    <<"", 1, "default_OF_MODEL">>[2]
                                  ],
                                  <<<<FALSE, "">>, FALSE, {"value1_OF_MODEL"}>>,
                                  <<<<FALSE, "">>, FALSE, {"value1_OF_MODEL"}>> }
                              }:
                                ~(Append((CHOOSE bound190 \in { <<{TRUE}>>,
                                  <<{FALSE}>> }:
                                  FALSE), {FALSE})
                                  \in (CASE [
                                      terminalArg191 \in
                                        { [field50 |->
                                              [ indexedArg192 \in {1} |-> 1 ]],
                                          [field50 |->
                                              [ indexedArg193 \in {2} |-> 2 ]],
                                          [field50 |->
                                              [ indexedArg194 \in {3} |-> 3 ]] } |->
                                        { "value1_OF_MODEL", "value2_OF_MODEL" }
                                    ]
                                      \in { [
                                          indexedArg195 \in
                                            {[field50 |->
                                                [ indexedArg196 \in {1} |-> 1 ]]} |->
                                            {"value1_OF_MODEL"}
                                        ],
                                        [
                                          indexedArg197 \in
                                            {[field50 |->
                                                [ indexedArg198 \in {2} |-> 2 ]]} |->
                                            {"value2_OF_MODEL"}
                                        ],
                                        [
                                          indexedArg199 \in
                                            {[field50 |->
                                                [ indexedArg200 \in {3} |-> 3 ]]} |->
                                            {"value3_OF_MODEL"}
                                        ] }
                                      -> { <<{TRUE}, {FALSE}>>,
                                        <<{TRUE}, {FALSE}>>,
                                        <<{TRUE}, {FALSE}>>,
                                        <<{TRUE}, {FALSE}>>,
                                        <<{TRUE}, {FALSE}>> }
                                    [] 1 < 1
                                      -> UNION ({ {<<{TRUE}>>}, {<<{FALSE}>>} })
                                    [] OTHER
                                      -> { <<{TRUE}, {FALSE}>>,
                                        <<{TRUE}, {FALSE}>>,
                                        <<{TRUE}, {FALSE}>> }))
                                -> LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp201 ==
                                  (CASE ~([
                                      terminalArg202 \in { TRUE, FALSE } |->
                                        <<1, 2, 3>>
                                    ]
                                      \in { [
                                          indexedArg203 \in {TRUE} |->
                                            <<1>>
                                        ],
                                        [ indexedArg204 \in {FALSE} |-> <<2>> ],
                                        [ indexedArg205 \in {TRUE} |-> <<3>> ] })
                                      -> [
                                        arg206 \in
                                          {{ [field51 |-> 1],
                                            [field51 |-> 2],
                                            [field51 |-> 3] }},
                                        arg207 \in
                                          LET (*
                                            @type: (() => Set(Seq(Seq(Int))));
                                          *)
                                          LocalOp209 ==
                                            { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                                          IN
                                          { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> },
                                        arg208 \in { 1, 1 } |->
                                          CHOOSE bound210 \in { "1", "2", "3" }:
                                            FALSE
                                      ]
                                    [] \E q211 \in {"default_OF_MODEL"}: 1 >= 1
                                      -> CHOOSE bound212 \in { [
                                          indexedArg213 \in
                                            {<<{[field51 |-> 1]}, <<<<1>>>>, 1>>} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg214 \in
                                            {<<{[field51 |-> 2]}, <<<<2>>>>, 2>>} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg215 \in
                                            {<<{[field51 |-> 3]}, <<<<3>>>>, 3>>} |->
                                            "3"
                                        ] }:
                                        FALSE
                                    [] FALSE
                                      -> [
                                        terminalArg216 \in
                                          { <<{[field51 |-> 1]}, <<<<1>>>>, 1>>,
                                            <<{[field51 |-> 2]}, <<<<2>>>>, 2>>,
                                            <<{[field51 |-> 3]}, <<<<3>>>>, 3>> } |->
                                          ""
                                      ]
                                    [] FALSE
                                      -> [
                                        terminalArg217 \in
                                          { <<{[field51 |-> 1]}, <<<<1>>>>, 1>>,
                                            <<{[field51 |-> 2]}, <<<<2>>>>, 2>>,
                                            <<{[field51 |-> 3]}, <<<<3>>>>, 3>> } |->
                                          ""
                                      ]
                                    [] OTHER
                                      -> [
                                        terminalArg218 \in
                                          { <<{[field51 |-> 1]}, <<<<1>>>>, 1>>,
                                            <<{[field51 |-> 2]}, <<<<2>>>>, 2>>,
                                            <<{[field51 |-> 3]}, <<<<3>>>>, 3>> } |->
                                          ""
                                      ])[
                                    <<
                                      { [field51 |-> 1],
                                        [field51 |-> 2],
                                        [field51 |-> 3] }, <<
                                        <<1>>, <<2>>, <<3>>
                                      >>, 1
                                    >>
                                  ]
                                IN
                                [field42 |-> "default_OF_MODEL",
                                  field43 |-> "default_OF_MODEL",
                                  field44 |-> "",
                                  field45 |-> "",
                                  field46 |-> 1]
                              [] FALSE
                                -> [field42 |-> "default_OF_MODEL",
                                  field43 |-> "default_OF_MODEL",
                                  field44 |-> "",
                                  field45 |-> "",
                                  field46 |-> 1]
                              [] FALSE
                                -> [field42 |-> "default_OF_MODEL",
                                  field43 |-> "default_OF_MODEL",
                                  field44 |-> "",
                                  field45 |-> "",
                                  field46 |-> 1]
                              [] OTHER
                                -> [field42 |-> "default_OF_MODEL",
                                  field43 |-> "default_OF_MODEL",
                                  field44 |-> "",
                                  field45 |-> "",
                                  field46 |-> 1])[
                              "field46"
                            ]
                              > 1
                            ELSE FALSE
                            THEN [field25 |-> 1,
                              field26 |-> "default_OF_MODEL",
                              field27 |-> <<1, 2, 3>>]
                            ELSE [field25 |-> 1,
                              field26 |-> "default_OF_MODEL",
                              field27 |-> <<1, 2, 3>>])[
                              "field27"
                            ][
                              1
                            ]
                              - 1
                              < 1
                              <=> FALSE
                            THEN 1
                            ELSE 1)
                          ]
                        IN
                        LET (*
                          @type: ((Set(MODEL), Str) => Int);
                        *)
                        LocalOp221(parameter219, parameter220) == 1
                        IN
                        LET (*
                          @type: (() => <<Seq(MODEL)>>);
                        *)
                        LocalOp222 ==
                          <<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>
                        IN
                        <<<<<<<<1>>>>>>, <<<<<<2>>>>>>, <<<<<<3>>>>>>>>)[
                          1
                        ][
                          1
                        ],
                        <<<<1>>>>,
                        <<<<1>>>>,
                        <<<<1>>>>,
                        <<<<1>>>> }:
                        FALSE)[
                        1
                      ]
                [] OTHER -> <<1>>)
            >>
              \o <<<<1>>, <<2>>, <<3>>>>), 1, 1))))):
          FALSE
      }
    /\ var1 \in { "value1_OF_MODEL", "value2_OF_MODEL" }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam223 \in Head([
        [
          (LET (*
            @type: (({ field52: Int }, Bool, <<<<Str, { field53: Int }, <<Int, Str>>>>, { field54: Bool }, Int, <<{ field55: MODEL, field56: Int }>>>>) => { field57: MODEL });
          *)
          LocalOp227(parameter224, parameter225, parameter226) ==
            <<>>[
              (IF parameter225
              THEN var0
              ELSE (LET (*
                @type: (() => Str);
              *)
              LocalOp228 ==
                (label229 ::
                  (Head((IF parameter225
                  THEN SubSeq((label230 ::
                    [field58 |->
                        [
                          [
                            terminalArg293 \in { 1, 2, 3 } |->
                              <<
                                [ indexedArg294 \in {TRUE} |-> "1" ], [
                                  indexedArg295 \in {FALSE} |->
                                    "2"
                                ], [ indexedArg296 \in {TRUE} |-> "3" ]
                              >>
                          ] EXCEPT
                            ![label231 ::
                              (Head((SubSeq((<<<<1>>, <<2>>, <<3>>>>
                                \o Append([
                                  (IF CHOOSE bound232 \in {}: bound232
                                  THEN CHOOSE bound233 \in ({(Tail(<<
                                    <<1>>, <<2>>, <<3>>
                                  >>))}
                                    \union Head(<<
                                      <<{<<<<1>>>>}>>, <<{<<<<2>>>>}>>, <<
                                        {<<<<3>>>>}
                                      >>
                                    >>[
                                      1
                                    ]))
                                    \union (LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp234 ==
                                      CHOOSE bound235 \in IF FALSE
                                      THEN { 1, 2, 3 }
                                      ELSE { 1, 2, 3 }:
                                        parameter225 => FALSE
                                    IN
                                    { <<
                                        <<1, 2, 3>>, <<1, 2, 3>>, <<1, 2, 3>>, <<
                                          1, 2, 3
                                        >>
                                      >>,
                                      <<>>,
                                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>[var0],
                                      <<<<1, 2, 3>>>> }):
                                    parameter225
                                  ELSE CASE [field60 |-> "default_OF_MODEL"]
                                      \notin { (CASE parameter225
                                            -> [field61 |-> FALSE,
                                              field62 |-> [field60 |-> var1]]
                                          [] OTHER
                                            -> [field61 |-> parameter225,
                                              field62 |->
                                                [field60 |-> "default_OF_MODEL"]])[
                                          "field62"
                                        ],
                                        [
                                          arg236 \in { TRUE, FALSE } |->
                                            [field60 |-> var1]
                                        ][
                                          (label237 :: FALSE)
                                        ],
                                        [
                                          terminalArg238 \in
                                            { <<
                                                [field63 |->
                                                    <<"value1_OF_MODEL">>]
                                              >>,
                                              <<
                                                [field63 |->
                                                    <<"value2_OF_MODEL">>]
                                              >> } |->
                                            <<
                                              [field60 |-> "value1_OF_MODEL"], [field60 |->
                                                  "value2_OF_MODEL"]
                                            >>
                                        ][
                                          <<
                                            [field63 |->
                                                <<
                                                  "value1_OF_MODEL", "value2_OF_MODEL"
                                                >>]
                                          >>
                                        ][
                                          var0
                                        ],
                                        (CASE parameter225
                                            -> <<
                                              [field60 |-> "default_OF_MODEL"], var1
                                            >>)[
                                          1
                                        ],
                                        [field60 |-> "default_OF_MODEL"],
                                        (CASE [
                                            terminalArg239 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              FALSE
                                          ][
                                            var1
                                          ]
                                            -> [field60 |-> "default_OF_MODEL"]
                                          [] OTHER
                                            -> [field64 |-> [field60 |-> var1],
                                              field65 |-> parameter225][
                                              "field64"
                                            ]),
                                        [
                                          arg240 \in { {"1"}, {"2"}, {"3"} } |->
                                            [field60 |-> "default_OF_MODEL"]
                                        ][
                                          <<{"1"}, {"2"}, {"3"}>>[1]
                                        ] }
                                      -> (label241 ::
                                        (CHOOSE bound242 \in label243 ::
                                          { [
                                              indexedArg244 \in {{{"1"}}} |->
                                                <<<<1>>>>
                                            ],
                                            [
                                              indexedArg245 \in {{{"2"}}} |->
                                                <<<<2>>>>
                                            ],
                                            [
                                              indexedArg246 \in {{{"3"}}} |->
                                                <<<<3>>>>
                                            ] }:
                                          parameter225))[
                                        (IF FALSE
                                        THEN LET (*
                                          @type: (() => Set(Set(Str)));
                                        *)
                                        LocalOp247 ==
                                          { { "1", "2", "3" },
                                            { "1", "2", "3" },
                                            { "1", "2", "3" },
                                            { "1", "2", "3" },
                                            { "1", "2", "3" } }
                                        IN
                                        { {"1"}, {"2"}, {"3"} }
                                          \ { {"1"}, {"2"}, {"3"} }
                                        ELSE CASE "" /= ""
                                            -> [
                                              terminalArg248 \in
                                                { "1", "2", "3" } |->
                                                { {"1"}, {"2"}, {"3"} }
                                            ][
                                              ""
                                            ]
                                          [] \A q249 \in { "1", "2", "3" }:
                                            parameter225
                                            -> <<{{"1"}}, {{"2"}}, {{"3"}}>>[
                                              var0
                                            ]
                                          [] parameter225
                                            -> LET (*
                                              @type: ((((MODEL) => Int)) => { field66: Bool, field67: <<Bool>>, field68: Int, field69: <<Str>> });
                                            *)
                                            LocalOp251(parameter250(_)) ==
                                              [field66 |-> FALSE,
                                                field67 |-> <<parameter225>>,
                                                field68 |-> 1,
                                                field69 |-> <<"">>]
                                            IN
                                            LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp252 == var1
                                            IN
                                            LET (*
                                              @type: ((((Int) => (Set(Str) -> Seq(Bool))), <<Seq(<<Bool, Bool>>), { field70: Int }, Int, Seq(<<MODEL>>)>>, <<Bool, Seq(MODEL)>>) => (MODEL -> <<Set(Int)>>));
                                            *)
                                            LocalOp256(parameter253(_), parameter254,
                                            parameter255) ==
                                              [
                                                terminalArg257 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  <<{ 1, 2, 3 }>>
                                              ]
                                            IN
                                            { {"1"}, {"2"}, {"3"} }
                                          [] parameter225
                                            -> CHOOSE bound258 \in { {{"1"}},
                                              {{"2"}},
                                              {{"3"}} }:
                                              FALSE
                                          [] OTHER -> {{ "1", "2", "3" }})
                                      ]
                                    [] (label259 ::
                                      (Head(<<
                                        <<1, "1">>, <<2, "2">>, <<3, "3">>
                                      >>))[
                                        1
                                      ])
                                      < var0
                                      -> <<<<1>>, <<2>>, <<3>>>>
                                    [] \A q260 \in {[
                                      [field72 |-> var0,
                                        field73 |->
                                          [field71 |->
                                              [
                                                terminalArg261 \in { 1, 2, 3 } |->
                                                  <<"default_OF_MODEL">>
                                              ]]][
                                        "field73"
                                      ] EXCEPT
                                        !["field71"] =
                                          <<
                                            [
                                              indexedArg262 \in {1} |->
                                                <<"value1_OF_MODEL">>
                                            ], [
                                              indexedArg263 \in {2} |->
                                                <<"value2_OF_MODEL">>
                                            ], [
                                              indexedArg264 \in {3} |->
                                                <<"value3_OF_MODEL">>
                                            ]
                                          >>[
                                            1
                                          ]
                                    ]}:
                                      parameter225
                                      -> IF Len(<<
                                        [
                                          indexedArg265 \in
                                            {<<<<TRUE>>, <<1>>>>} |->
                                            "value1_OF_MODEL"
                                        ], [
                                          indexedArg266 \in
                                            {<<<<FALSE>>, <<2>>>>} |->
                                            "value2_OF_MODEL"
                                        ], [
                                          indexedArg267 \in
                                            {<<<<TRUE>>, <<3>>>>} |->
                                            "value3_OF_MODEL"
                                        ]
                                      >>)
                                        >= Cardinality({ <<
                                            <<
                                              [ indexedArg268 \in {"1"} |-> 1 ]
                                            >>
                                          >>,
                                          <<
                                            <<
                                              [ indexedArg269 \in {"2"} |-> 2 ]
                                            >>
                                          >>,
                                          <<
                                            <<
                                              [ indexedArg270 \in {"3"} |-> 3 ]
                                            >>
                                          >> })
                                        <=> <<parameter225>>[1]
                                      THEN CASE (LET (*
                                          @type: ((Int, Str) => { field74: Int, field75: Set((Str -> Int)), field76: Bool });
                                        *)
                                        LocalOp273(parameter271, parameter272) ==
                                          [field74 |-> var0,
                                            field75 |->
                                              { [
                                                  indexedArg274 \in {"1"} |->
                                                    1
                                                ],
                                                [
                                                  indexedArg275 \in {"2"} |->
                                                    2
                                                ],
                                                [
                                                  indexedArg276 \in {"3"} |->
                                                    3
                                                ] },
                                            field76 |-> FALSE]
                                        IN
                                        LET (*
                                          @type: ((Int) => { field74: Int, field75: Set((Str -> Int)), field76: Bool });
                                        *)
                                        LocalOp278(parameter277) ==
                                          [field74 |-> 1,
                                            field75 |->
                                              { [
                                                  indexedArg279 \in {"1"} |->
                                                    1
                                                ],
                                                [
                                                  indexedArg280 \in {"2"} |->
                                                    2
                                                ],
                                                [
                                                  indexedArg281 \in {"3"} |->
                                                    3
                                                ] },
                                            field76 |-> parameter225]
                                        IN
                                        LET (*
                                          @type: (() => { field77: Set(Int), field78: (Bool -> Set(MODEL)) });
                                        *)
                                        LocalOp282 ==
                                          [field77 |-> { 1, 2, 3 },
                                            field78 |->
                                              [
                                                terminalArg283 \in
                                                  { TRUE, FALSE } |->
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" }
                                              ]]
                                        IN
                                        LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp284 == var0
                                        IN
                                        [field74 |-> 1,
                                          field75 |->
                                            { [ indexedArg285 \in {"1"} |-> 1 ],
                                              [ indexedArg286 \in {"2"} |-> 2 ],
                                              [ indexedArg287 \in {"3"} |-> 3 ] },
                                          field76 |-> FALSE])[
                                          "field76"
                                        ]
                                          -> Append(<<
                                            <<1, 2, 3>>, <<1, 2, 3>>, <<
                                              1, 2, 3
                                            >>, <<1, 2, 3>>
                                          >>, <<var0, 1, var0, 1, var0, 1>>)
                                        [] OTHER
                                          -> [field79 |->
                                              <<<<1>>, <<2>>, <<3>>>>][
                                            "field79"
                                          ]
                                      ELSE SubSeq((Head((label288 ::
                                        <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>))), var0,
                                      (Head(<<1, 2, 3>>) ^ var0))) EXCEPT
                                    ![<<
                                      <<[field80 |-> parameter225], FALSE>>, parameter225,
                                      var0, { {1}, {2}, {3} }, [
                                        terminalArg289 \in
                                          { <<1, "1">>, <<2, "2">>, <<3, "3">> } |->
                                          <<TRUE, FALSE>>
                                      ]
                                    >>[
                                      3
                                    ]] =
                                      <<1, 2, 3>>
                                ], <<1, 2, 3>>)), 1, var0))))[
                                1
                              ]] =
                              <<
                                [ indexedArg290 \in {TRUE} |-> "1" ], [
                                  indexedArg291 \in {FALSE} |->
                                    "2"
                                ], [ indexedArg292 \in {TRUE} |-> "3" ]
                              >>
                        ],
                      field59 |-> var1][
                      "field58"
                    ])[
                    var0
                  ], 1, var0)
                  ELSE <<
                    [ indexedArg297 \in {TRUE} |-> "1" ], [
                      indexedArg298 \in {FALSE} |->
                        "2"
                    ], [ indexedArg299 \in {TRUE} |-> "3" ]
                  >>))))[
                  FALSE
                ]
              IN
              1)
                + var0)
            ]
          IN
          LET (*
            @type: (({ field81: Bool, field82: Bool }, ((<<Seq(Int)>>) => Str)) => Seq(Set((Set(Seq(Str)) -> Set(Bool)))));
          *)
          LocalOp302(parameter300, parameter301(_)) ==
            <<
              {[ indexedArg303 \in {{<<"1">>}} |-> {TRUE} ]}, {[
                indexedArg304 \in {{<<"2">>}} |->
                  {FALSE}
              ]}, {[ indexedArg305 \in {{<<"3">>}} |-> {TRUE} ]}
            >>
          IN
          <<
            {[ indexedArg306 \in {{<<"1">>}} |-> {TRUE} ]}, {[
              indexedArg307 \in {{<<"2">>}} |->
                {FALSE}
            ]}, {[ indexedArg308 \in {{<<"3">>}} |-> {TRUE} ]}
          >>) EXCEPT
            ![1] =
              { [ indexedArg309 \in {{<<"1">>}} |-> {TRUE} ],
                [ indexedArg310 \in {{<<"2">>}} |-> {FALSE} ],
                [ indexedArg311 \in {{<<"3">>}} |-> {TRUE} ] }
        ] EXCEPT
          ![var0] =
            { [ indexedArg312 \in {{<<"1">>}} |-> {TRUE} ],
              [ indexedArg313 \in {{<<"2">>}} |-> {FALSE} ],
              [ indexedArg314 \in {{<<"3">>}} |-> {TRUE} ] }
      ]):
        step < 5
          /\ FALSE
          /\ FALSE
          /\ FALSE
          /\ FALSE
          /\ FALSE
          /\ FALSE
          /\ var0' = 1
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == step /= var0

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
