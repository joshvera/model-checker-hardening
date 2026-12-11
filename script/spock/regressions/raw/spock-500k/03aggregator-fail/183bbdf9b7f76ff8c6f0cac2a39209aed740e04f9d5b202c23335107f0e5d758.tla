------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(Int);
  *)
  var0

VARIABLE
  (*
    @type: MODEL;
  *)
  var1

VARIABLE
  (*
    @type: Str;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((((((MODEL -> Str) -> { field0: Bool, field1: MODEL })) => Seq(Bool)), (Int -> MODEL)) => (MODEL -> Bool));
*)
Op5(parameter3(_), parameter4) ==
  IF (Head((CHOOSE bound6 \in { [
      indexedArg7 \in
        {{[field4 |-> <<TRUE, "1", 1, TRUE, "1", "1">>,
          field5 |-> [ indexedArg8 \in {"value1_OF_MODEL"} |-> 1 ]]}} |->
        <<
          <<
            {"1"}, [ indexedArg9 \in {1} |-> {TRUE} ], <<
              [field2 |-> {"1"}, field3 |-> TRUE]
            >>, <<1>>
          >>
        >>
    ],
    [
      indexedArg10 \in
        {{[field4 |-> <<FALSE, "2", 2, FALSE, "2", "2">>,
          field5 |-> [ indexedArg11 \in {"value2_OF_MODEL"} |-> 2 ]]}} |->
        <<
          <<
            {"2"}, [ indexedArg12 \in {2} |-> {FALSE} ], <<
              [field2 |-> {"2"}, field3 |-> FALSE]
            >>, <<2>>
          >>
        >>
    ],
    [
      indexedArg13 \in
        {{[field4 |-> <<TRUE, "3", 3, TRUE, "3", "3">>,
          field5 |-> [ indexedArg14 \in {"value3_OF_MODEL"} |-> 3 ]]}} |->
        <<
          <<
            {"3"}, [ indexedArg15 \in {3} |-> {TRUE} ], <<
              [field2 |-> {"3"}, field3 |-> TRUE]
            >>, <<3>>
          >>
        >>
    ] }:
    (IF CHOOSE bound16 \in {([
      (Head((SubSeq(<<
        (Head(<<
          <<[ indexedArg17 \in {"1"} |-> <<{"1"}>> ]>>, <<
            [ indexedArg18 \in {"2"} |-> <<{"2"}>> ]
          >>, <<[ indexedArg19 \in {"3"} |-> <<{"3"}>> ]>>
        >>))[
          (IF ~TRUE
          THEN Len((label20(bound6) ::
            (IF LET (*
              @type: (() => Bool);
            *)
            LocalOp21 ==
              (LET (*
                @type: (({ field6: Bool }) => Int);
              *)
              LocalOp23(parameter22) ==
                (label24 :: <<1, 2, 3>>)[(CASE FALSE -> 1 [] OTHER -> 1)]
                  - Cardinality((DOMAIN ([field0 |-> FALSE,
                    field1 |-> "default_OF_MODEL"])))
              IN
              LET (*
                @type: (() => Int);
              *)
              LocalOp25 ==
                (LET (*
                  @type: (() => Seq(Int));
                *)
                LocalOp26 ==
                  [
                    terminalArg27 \in
                      { {[field7 |-> TRUE,
                          field8 |-> <<TRUE>>,
                          field9 |-> {"1"}]},
                        {[field7 |-> FALSE,
                          field8 |-> <<FALSE>>,
                          field9 |-> {"2"}]},
                        {[field7 |-> TRUE,
                          field8 |-> <<TRUE>>,
                          field9 |-> {"3"}]} } |->
                      <<1, 2, 3>>
                  ][
                    { [field7 |-> TRUE, field8 |-> <<TRUE>>, field9 |-> {"1"}],
                      [field7 |-> FALSE, field8 |-> <<FALSE>>, field9 |-> {"2"}],
                      [field7 |-> TRUE, field8 |-> <<TRUE>>, field9 |-> {"3"}] }
                  ]
                IN
                Head(<<>>))
              IN
              LET (*
                @type: (() => Int);
              *)
              LocalOp28 ==
                Len(<<
                  [
                    terminalArg29 \in
                      { [ indexedArg30 \in {1} |-> "value1_OF_MODEL" ],
                        [ indexedArg31 \in {2} |-> "value2_OF_MODEL" ],
                        [ indexedArg32 \in {3} |-> "value3_OF_MODEL" ] } |->
                      FALSE
                  ], "default_OF_MODEL", <<
                    "value1_OF_MODEL", "value2_OF_MODEL"
                  >>, <<"1", "2", "3">>
                >>[
                  3
                ])
                  \div Cardinality((1 .. 1))
              IN
              (Cardinality({ [ indexedArg33 \in {{"value1_OF_MODEL"}} |-> "1" ],
                [ indexedArg34 \in {{"value2_OF_MODEL"}} |-> "2" ],
                [ indexedArg35 \in {{"value3_OF_MODEL"}} |-> "3" ] })
                % 1 ^ 1)
                * 1)
                <= (label36 :: <<1, 2, 3>>[1]) ^ 2
                  \div [
                    (CASE FALSE
                        -> [
                          terminalArg37 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            1
                        ]
                      [] FALSE
                        -> [
                          terminalArg38 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            1
                        ]) EXCEPT
                      ![Head(<<"value1_OF_MODEL", "value2_OF_MODEL">>)] = 1 - 1
                  ][
                    (Head((CHOOSE bound39 \in { <<"value1_OF_MODEL">>,
                      <<"value2_OF_MODEL">> }:
                      FALSE)))
                  ]
            IN
            IsFiniteSet(({ (LET (*
                @type: (() => (Int -> MODEL));
              *)
              LocalOp40 == parameter4
              IN
              LET (*
                @type: (() => Set(({ field10: Str, field11: Int } -> Str)));
              *)
              LocalOp41 ==
                [field12 |-> 1,
                  field13 |->
                    { [
                        indexedArg42 \in {[field10 |-> "1", field11 |-> 1]} |->
                          "1"
                      ],
                      [
                        indexedArg43 \in {[field10 |-> "2", field11 |-> 2]} |->
                          "2"
                      ],
                      [
                        indexedArg44 \in {[field10 |-> "3", field11 |-> 3]} |->
                          "3"
                      ] }][
                  "field13"
                ]
              IN
              {[
                terminalArg45 \in
                  { [field10 |-> "1", field11 |-> 1],
                    [field10 |-> "2", field11 |-> 2],
                    [field10 |-> "3", field11 |-> 3] } |->
                  ""
              ]}),
              (CASE FALSE
                  -> [field14 |-> "default_OF_MODEL",
                    field15 |->
                      { [
                          indexedArg46 \in {[field10 |-> "1", field11 |-> 1]} |->
                            "1"
                        ],
                        [
                          indexedArg47 \in {[field10 |-> "2", field11 |-> 2]} |->
                            "2"
                        ],
                        [
                          indexedArg48 \in {[field10 |-> "3", field11 |-> 3]} |->
                            "3"
                        ] }]
                [] OTHER
                  -> [field14 |-> "default_OF_MODEL",
                    field15 |->
                      { [
                          indexedArg49 \in {[field10 |-> "1", field11 |-> 1]} |->
                            "1"
                        ],
                        [
                          indexedArg50 \in {[field10 |-> "2", field11 |-> 2]} |->
                            "2"
                        ],
                        [
                          indexedArg51 \in {[field10 |-> "3", field11 |-> 3]} |->
                            "3"
                        ] }])[
                "field15"
              ],
              [(label52 ::
                { [field10 |-> "1", field11 |-> 1],
                  [field10 |-> "2", field11 |-> 2],
                  [field10 |-> "3", field11 |-> 3] })
                -> {
                  (""):
                    mapped53 \in
                      { <<<<<<"value1_OF_MODEL">>, "1">>>>,
                        <<<<<<"value2_OF_MODEL">>, "2">>>>,
                        <<<<<<"value3_OF_MODEL">>, "3">>>> }
                }],
              {(CHOOSE bound54 \in { [
                  indexedArg55 \in {[field10 |-> "1", field11 |-> 1]} |->
                    "1"
                ],
                [ indexedArg56 \in {[field10 |-> "2", field11 |-> 2]} |-> "2" ],
                [ indexedArg57 \in {[field10 |-> "3", field11 |-> 3]} |-> "3" ] }:
                FALSE)} }
              \union (LET (*
                @type: ((Set(Int), MODEL, Str) => Set(Set(({ field10: Str, field11: Int } -> Str))));
              *)
              LocalOp61(parameter58, parameter59, parameter60) ==
                {{
                  ([
                    terminalArg70 \in
                      { [field10 |-> "1", field11 |-> 1],
                        [field10 |-> "2", field11 |-> 2],
                        [field10 |-> "3", field11 |-> 3] } |->
                      parameter60
                  ]):
                    mapped62 \in
                      { [
                          indexedArg64 \in {[field16 |-> <<TRUE>>]} |->
                            [field17 |-> "value1_OF_MODEL",
                              field18 |-> "1",
                              field19 |-> <<"value1_OF_MODEL">>,
                              field20 |->
                                [ indexedArg65 \in {"1"} |-> "value1_OF_MODEL" ],
                              field21 |-> [field22 |-> 1, field23 |-> TRUE]]
                        ],
                        [
                          indexedArg66 \in {[field16 |-> <<FALSE>>]} |->
                            [field17 |-> "value2_OF_MODEL",
                              field18 |-> "2",
                              field19 |-> <<"value2_OF_MODEL">>,
                              field20 |->
                                [ indexedArg67 \in {"2"} |-> "value2_OF_MODEL" ],
                              field21 |-> [field22 |-> 2, field23 |-> FALSE]]
                        ],
                        [
                          indexedArg68 \in {[field16 |-> <<TRUE>>]} |->
                            [field17 |-> "value3_OF_MODEL",
                              field18 |-> "3",
                              field19 |-> <<"value3_OF_MODEL">>,
                              field20 |->
                                [ indexedArg69 \in {"3"} |-> "value3_OF_MODEL" ],
                              field21 |-> [field22 |-> 3, field23 |-> TRUE]]
                        ] },
                    mapped63 \in { TRUE, FALSE }
                }}
              IN
              LET (*
                @type: (() => Set(Set(({ field10: Str, field11: Int } -> Str))));
              *)
              LocalOp71 ==
                {{
                  ([
                    terminalArg83 \in
                      { [field10 |-> "1", field11 |-> 1],
                        [field10 |-> "2", field11 |-> 2],
                        [field10 |-> "3", field11 |-> 3] } |->
                      ""
                  ]):
                    mapped72 \in
                      { <<
                          "1", [field24 |-> TRUE], <<"value1_OF_MODEL">>, [
                            indexedArg74 \in {[ indexedArg75 \in {"1"} |-> 1 ]} |->
                              "value1_OF_MODEL"
                          ], {"value1_OF_MODEL"}
                        >>,
                        <<
                          "2", [field24 |-> FALSE], <<"value2_OF_MODEL">>, [
                            indexedArg76 \in {[ indexedArg77 \in {"2"} |-> 2 ]} |->
                              "value2_OF_MODEL"
                          ], {"value2_OF_MODEL"}
                        >>,
                        <<
                          "3", [field24 |-> TRUE], <<"value3_OF_MODEL">>, [
                            indexedArg78 \in {[ indexedArg79 \in {"3"} |-> 3 ]} |->
                              "value3_OF_MODEL"
                          ], {"value3_OF_MODEL"}
                        >> },
                    mapped73 \in
                      { <<<<[ indexedArg80 \in {TRUE} |-> "1" ]>>>>,
                        <<<<[ indexedArg81 \in {FALSE} |-> "2" ]>>>>,
                        <<<<[ indexedArg82 \in {TRUE} |-> "3" ]>>>> }
                }}
              IN
              {{ [ indexedArg84 \in {[field10 |-> "1", field11 |-> 1]} |-> "1" ],
                [ indexedArg85 \in {[field10 |-> "2", field11 |-> 2]} |-> "2" ],
                [ indexedArg86 \in {[field10 |-> "3", field11 |-> 3]} |-> "3" ] }}
                \intersect (SUBSET ({ [
                    indexedArg87 \in {[field10 |-> "1", field11 |-> 1]} |->
                      "1"
                  ],
                  [
                    indexedArg88 \in {[field10 |-> "2", field11 |-> 2]} |->
                      "2"
                  ],
                  [
                    indexedArg89 \in {[field10 |-> "3", field11 |-> 3]} |->
                      "3"
                  ] })))))
            THEN LET (*
              @type: (() => Seq(Seq(Int)));
            *)
            LocalOp90 ==
              (label91 ::
                (LET (*
                  @type: ((Str, <<Str, Int, { field26: Seq(Int) }, MODEL>>) => { field25: Seq(Seq(Int)) });
                *)
                LocalOp94(parameter92, parameter93) ==
                  [
                    (IF FALSE
                    THEN [field25 |-> <<<<1>>, <<2>>, <<3>>>>]
                    ELSE [field25 |-> <<<<1>>, <<2>>, <<3>>>>]) EXCEPT
                      !["field25"] =
                        [ <<<<1>>, <<2>>, <<3>>>> EXCEPT ![1] = <<1, 2, 3>> ]
                  ]
                IN
                LET (*
                  @type: (() => { field25: Seq(Seq(Int)) });
                *)
                LocalOp95 ==
                  CASE [ terminalArg96 \in { TRUE, FALSE } |-> FALSE ][FALSE]
                      -> [field25 |-> <<<<1>>, <<2>>, <<3>>>>]
                    [] OTHER -> <<[field25 |-> <<<<1>>, <<2>>, <<3>>>>], "">>[1]
                IN
                (Tail(<<
                  [field25 |-> <<<<1>>>>], [field25 |-> <<<<2>>>>], [field25 |->
                      <<<<3>>>>]
                >>))[
                  <<1, 2, 3>>[1]
                ]))[
                "field25"
              ]
            IN
            (SubSeq(<<>>, (IF (IF FALSE
            THEN [
              terminalArg97 \in
                { <<<<[ indexedArg98 \in {"value1_OF_MODEL"} |-> 1 ]>>>>,
                  <<<<[ indexedArg99 \in {"value2_OF_MODEL"} |-> 2 ]>>>>,
                  <<<<[ indexedArg100 \in {"value3_OF_MODEL"} |-> 3 ]>>>> } |->
                FALSE
            ]
            ELSE [
              terminalArg101 \in
                { <<<<[ indexedArg102 \in {"value1_OF_MODEL"} |-> 1 ]>>>>,
                  <<<<[ indexedArg103 \in {"value2_OF_MODEL"} |-> 2 ]>>>>,
                  <<<<[ indexedArg104 \in {"value3_OF_MODEL"} |-> 3 ]>>>> } |->
                FALSE
            ])[
              (IF FALSE
              THEN <<
                <<[ indexedArg105 \in {"value1_OF_MODEL"} |-> 1 ]>>, <<
                  [ indexedArg106 \in {"value2_OF_MODEL"} |-> 2 ]
                >>, <<[ indexedArg107 \in {"value3_OF_MODEL"} |-> 3 ]>>
              >>
              ELSE <<
                <<[ indexedArg108 \in {"value1_OF_MODEL"} |-> 1 ]>>, <<
                  [ indexedArg109 \in {"value2_OF_MODEL"} |-> 2 ]
                >>, <<[ indexedArg110 \in {"value3_OF_MODEL"} |-> 3 ]>>
              >>)
            ]
            THEN -([field27 |-> "",
              field28 |-> 1,
              field29 |-> "default_OF_MODEL"][
              "field28"
            ])
            ELSE Head([
              terminalArg111 \in
                { <<[field30 |-> "1", field31 |-> "1"]>>,
                  <<[field30 |-> "2", field31 |-> "2"]>>,
                  <<[field30 |-> "3", field31 |-> "3"]>> } |->
                <<1, 2, 3>>
            ][
              <<
                [field30 |-> "1", field31 |-> "1"], [field30 |-> "2",
                  field31 |-> "2"], [field30 |-> "3", field31 |-> "3"]
              >>
            ])), (label112 ::
              (IF FALSE THEN [field32 |-> 1] ELSE [field32 |-> 1])["field32"])))[
              [
                (CHOOSE bound113 \in { <<1>>, <<2>>, <<3>> }
                  \union { <<1>>, <<2>>, <<3>> }:
                  [field33 |-> <<<<TRUE>>, <<FALSE>>>>,
                    field34 |-> "default_OF_MODEL",
                    field35 |-> FALSE][
                    "field35"
                  ]) EXCEPT
                  ![1] = (CHOOSE bound114 \in { <<1>>, <<2>>, <<3>> }: FALSE)[1]
              ][
                1
              ]
            ]
            ELSE (LET (*
              @type: (() => (Str -> Seq(Seq(Int))));
            *)
            LocalOp115 ==
              Head((CHOOSE bound116 \in DOMAIN ([
                terminalArg117 \in
                  { <<[ indexedArg118 \in {"1"} |-> <<<<1>>>> ]>>,
                    <<[ indexedArg119 \in {"2"} |-> <<<<2>>>> ]>>,
                    <<[ indexedArg120 \in {"3"} |-> <<<<3>>>> ]>> } |->
                  "default_OF_MODEL"
              ]):
                FALSE))
            IN
            LET (*
              @type: ((Int, <<Seq(Seq(Int)), <<MODEL>>>>, (Str -> (Seq(MODEL) -> Str))) => (Str -> Seq(Seq(Int))));
            *)
            LocalOp124(parameter121, parameter122, parameter123) ==
              [
                terminalArg125 \in { "1", "2", "3" } |->
                  <<<<1>>, <<2>>, <<3>>>>
              ]
            IN
            LET (*
              @type: (() => (Str -> Seq(Seq(Int))));
            *)
            LocalOp126 ==
              [
                terminalArg127 \in { "1", "2", "3" } |->
                  <<<<1>>, <<2>>, <<3>>>>
              ]
            IN
            LET (*
              @type: (({ field36: MODEL }, (Int -> Str), Bool, Seq(Set(Int)), <<Str>>, Bool, (Bool -> MODEL), Int) => (Str -> Seq(Seq(Int))));
            *)
            LocalOp136(parameter128, parameter129, parameter130, parameter131, parameter132,
            parameter133, parameter134, parameter135) ==
              [
                terminalArg137 \in { "1", "2", "3" } |->
                  <<<<1>>, <<2>>, <<3>>>>
              ]
            IN
            [ terminalArg138 \in { "1", "2", "3" } |-> <<<<1>>, <<2>>, <<3>>>> ])[
              ""
            ]))[
            1
          ])
            \div 1
          ELSE 1)
        ], [ terminalArg139 \in { "1", "2", "3" } |-> <<{"1"}, {"2"}, {"3"}>> ],
        [ terminalArg140 \in { "1", "2", "3" } |-> <<{"1"}, {"2"}, {"3"}>> ], [
          terminalArg141 \in { "1", "2", "3" } |->
            <<{"1"}, {"2"}, {"3"}>>
        ], [ terminalArg142 \in { "1", "2", "3" } |-> <<{"1"}, {"2"}, {"3"}>> ]
      >>, 1, 1)))) EXCEPT
        ![""] = <<{"1"}, {"2"}, {"3"}>>
    ][
      ""
    ][
      1
    ]
      \union { "1", "2", "3" }
      \subseteq { "1", "2", "3" })}
      \ { TRUE, FALSE }:
      bound16
    THEN [field2 |-> { "1", "2", "3" }, field3 |-> FALSE]
    ELSE [field2 |-> { "1", "2", "3" }, field3 |-> FALSE])[
      "field3"
    ])[
    { [field4 |-> <<TRUE, "1", 1, TRUE, "1", "1">>,
        field5 |-> [ indexedArg143 \in {"value1_OF_MODEL"} |-> 1 ]],
      [field4 |-> <<FALSE, "2", 2, FALSE, "2", "2">>,
        field5 |-> [ indexedArg144 \in {"value2_OF_MODEL"} |-> 2 ]],
      [field4 |-> <<TRUE, "3", 3, TRUE, "3", "3">>,
        field5 |-> [ indexedArg145 \in {"value3_OF_MODEL"} |-> 3 ]] }
  ]))[
    3
  ]
    /= <<
      [field2 |-> {"1"}, field3 |-> TRUE], [field2 |-> {"2"}, field3 |-> FALSE],
      [field2 |-> {"3"}, field3 |-> TRUE]
    >>
  THEN [ terminalArg146 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |-> FALSE ]
  ELSE [ terminalArg147 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |-> FALSE ]

(*
  @type: (() => Str);
*)
Op148 ==
  label149 ::
    (LET (*
      @type: (((Int -> Str), Set(Int)) => Int);
    *)
    LocalOp152(parameter150, parameter151) ==
      CHOOSE bound153 \in LET (*
        @type: (() => MODEL);
      *)
      LocalOp154 ==
        CASE (CHOOSE bound155 \in {(CASE IF CASE FALSE
                -> CASE \A q156 \in IF CHOOSE bound157 \in (Head([
                    (CASE 0
                        >= [
                          [
                            arg158 \in
                              { (CASE FALSE <=> FALSE
                                    -> IF FALSE
                                    THEN [
                                      terminalArg159 \in { TRUE, FALSE } |->
                                        FALSE
                                    ]
                                    ELSE [
                                      terminalArg160 \in { TRUE, FALSE } |->
                                        FALSE
                                    ]
                                  [] 1 > 1
                                    -> LET (*
                                      @type: (() => (Bool -> Bool));
                                    *)
                                    LocalOp161 ==
                                      [
                                        terminalArg162 \in { TRUE, FALSE } |->
                                          FALSE
                                      ]
                                    IN
                                    LET (*
                                      @type: (() => Seq(MODEL));
                                    *)
                                    LocalOp163 ==
                                      <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                    IN
                                    LET (*
                                      @type: ((Int, ((Int) => <<MODEL>>), MODEL) => Int);
                                    *)
                                    LocalOp167(parameter164, parameter165(_), parameter166) ==
                                      parameter164
                                    IN
                                    [
                                      terminalArg168 \in { TRUE, FALSE } |->
                                        FALSE
                                    ])[
                                  (CHOOSE bound169 \in CASE FALSE
                                      -> { TRUE, FALSE }
                                    [] FALSE -> { TRUE, FALSE }
                                    [] OTHER -> { TRUE, FALSE }:
                                    bound169)
                                ],
                                (CHOOSE bound170 \in { [field41 |->
                                      [ indexedArg171 \in {"1"} |-> TRUE ]],
                                  [field41 |->
                                      [ indexedArg172 \in {"2"} |-> FALSE ]],
                                  [field41 |->
                                      [ indexedArg173 \in {"3"} |-> TRUE ]] }:
                                  FALSE)[
                                  "field41"
                                ][
                                  (CHOOSE bound174 \in Head(<<
                                    {"1"}, {"2"}, {"3"}
                                  >>):
                                    FALSE => FALSE)
                                ],
                                (IsFiniteSet((label175 :: { TRUE, FALSE }))),
                                (label176 :: ((IF FALSE THEN 1 ELSE 1) > 1 + 1)),
                                (1 \div 1 <= (label177 :: 1)
                                  \/ IsFiniteSet((CHOOSE bound178 \in { {"1"},
                                    {"2"},
                                    {"3"} }:
                                    FALSE))
                                  \/ (CASE FALSE -> 1
                                    [] FALSE -> 1
                                    [] FALSE -> 1
                                    [] FALSE -> 1
                                    [] OTHER -> 1)
                                    = Cardinality(parameter151)),
                                TRUE }
                                \ (LET (*
                                  @type: (() => Set(Bool));
                                *)
                                LocalOp179 ==
                                  IF TRUE
                                  THEN IF 1 <= 1
                                  THEN <<
                                    [
                                      terminalArg180 \in { {"1"}, {"2"}, {"3"} } |->
                                        [
                                          terminalArg181 \in { 1, 2, 3 } |->
                                            "default_OF_MODEL"
                                        ]
                                    ], { TRUE, FALSE }
                                  >>[
                                    2
                                  ]
                                  ELSE label182 :: { TRUE, FALSE }
                                  ELSE DOMAIN ([
                                    terminalArg183 \in { TRUE, FALSE } |->
                                      FALSE
                                  ])
                                    \intersect { FALSE, FALSE }
                                IN
                                LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp184 ==
                                  IF (LET (*
                                    @type: (() => (MODEL -> Bool));
                                  *)
                                  LocalOp185 ==
                                    [
                                      terminalArg186 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        FALSE
                                    ]
                                  IN
                                  [
                                    terminalArg187 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      FALSE
                                  ])[
                                    "default_OF_MODEL"
                                  ]
                                  THEN ""
                                  ELSE CHOOSE bound188 \in Head(<<
                                    {"1"}, {"2"}, {"3"}
                                  >>):
                                    FALSE
                                IN
                                LET (*
                                  @type: (() => Set(Bool));
                                *)
                                LocalOp189 == BOOLEAN
                                IN
                                LET (*
                                  @type: (() => Set(Bool));
                                *)
                                LocalOp190 ==
                                  (UNION DOMAIN ([
                                    terminalArg191 \in { {TRUE}, {FALSE} } |->
                                      ""
                                  ]))
                                    \intersect (CHOOSE bound192 \in { [
                                        indexedArg193 \in {[field42 |-> "1"]} |->
                                          {TRUE}
                                      ],
                                      [
                                        indexedArg194 \in {[field42 |-> "2"]} |->
                                          {FALSE}
                                      ],
                                      [
                                        indexedArg195 \in {[field42 |-> "3"]} |->
                                          {TRUE}
                                      ] }:
                                      FALSE)[
                                      (Head(<<
                                        [field42 |-> "1"], [field42 |-> "2"], [field42 |->
                                            "3"]
                                      >>))
                                    ]
                                IN
                                (CHOOSE bound196 \in {
                                  filtered197 \in { {TRUE}, {FALSE} }:
                                    FALSE
                                }:
                                  1 >= 1)
                                  \union (IF { "value1_OF_MODEL",
                                    "value2_OF_MODEL" }
                                    \notin { {"value1_OF_MODEL"},
                                      {"value2_OF_MODEL"} }
                                  THEN UNION ({ {TRUE}, {FALSE} })
                                  ELSE DOMAIN ([
                                    terminalArg198 \in { TRUE, FALSE } |->
                                      { [ indexedArg199 \in {{1}} |-> {"1"} ],
                                        [ indexedArg200 \in {{2}} |-> {"2"} ],
                                        [ indexedArg201 \in {{3}} |-> {"3"} ] }
                                  ]))) |->
                              <<
                                (LET (*
                                  @type: (() => (Set(Seq(Int)) -> Int));
                                *)
                                LocalOp202 ==
                                  [
                                    terminalArg203 \in
                                      { {<<1>>}, {<<2>>}, {<<3>>} } |->
                                      1
                                  ]
                                IN
                                LET (*
                                  @type: ((Int, MODEL) => (Set(Seq(Int)) -> Int));
                                *)
                                LocalOp206(parameter204, parameter205) ==
                                  [
                                    terminalArg207 \in
                                      { {<<1>>}, {<<2>>}, {<<3>>} } |->
                                      1
                                  ]
                                IN
                                [
                                  terminalArg208 \in
                                    { {<<1>>}, {<<2>>}, {<<3>>} } |->
                                    1
                                ])[
                                  { <<1>>, <<2>>, <<3>> }
                                ]
                              >>[
                                1
                              ]
                          ] EXCEPT
                            ![FALSE] = 1
                        ][
                          FALSE
                        ]
                          + 1
                        -> [
                          terminalArg209 \in { <<1>>, <<2>>, <<3>> } |->
                            [field39 |-> "",
                              field40 |-> <<<<{TRUE}>>, <<{FALSE}>>>>]
                        ])[
                      <<1>>
                    ] EXCEPT
                      !["field40"] = <<<<{TRUE}>>, <<{FALSE}>>>>
                  ][
                    "field40"
                  ]))[
                    1
                  ]:
                    FALSE
                  THEN { "1", "2", "3" }
                  ELSE { "1", "2", "3" }:
                    FALSE
                    -> FALSE
            THEN FALSE
            ELSE FALSE
              -> [field37 |-> "default_OF_MODEL", field38 |-> 1])[
            "field38"
          ]}:
            FALSE)
            <= 1
            -> "default_OF_MODEL"
      IN
      { 1, 2, 3 }:
        FALSE
    IN
    "")

(*
  @type: (() => Bool);
*)
Act296 ==
  (var2'
        \in ((label297 ::
          { var2,
            (CHOOSE bound298 \in Head(<<{"1"}, {"2"}, {"3"}>>):
              [
                [
                  (Head((SubSeq((IF \E q299 \in LET (*
                    @type: (() => Set((Bool -> MODEL)));
                  *)
                  LocalOp300 ==
                    { (Head((IF CHOOSE bound301 \in {(Head((label302 ::
                        (label303 :: var0)))
                        ^ ((IF (SubSeq(<<
                          <<
                            [
                              indexedArg304 \in {"value1_OF_MODEL"} |->
                                [ indexedArg305 \in {1} |-> "value1_OF_MODEL" ]
                            ]
                          >>
                        >>[
                          1
                        ], (CASE FALSE -> 1 [] FALSE -> 1 [] OTHER -> 1), [
                          terminalArg306 \in {<<"1">>} |->
                            1
                        ][
                          <<"1">>
                        ])
                          \o (CASE <<TRUE>>[1]
                              -> [field73 |->
                                  <<
                                    [
                                      indexedArg307 \in {"value1_OF_MODEL"} |->
                                        [
                                          indexedArg308 \in {1} |->
                                            "value1_OF_MODEL"
                                        ]
                                    ]
                                  >>][
                                "field73"
                              ]
                            [] label309 :: FALSE
                              -> Tail(<<
                                [
                                  indexedArg310 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg311 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]
                                ]
                              >>)
                            [] FALSE
                              -> [
                                <<
                                  [
                                    indexedArg312 \in {"value1_OF_MODEL"} |->
                                      [
                                        indexedArg313 \in {1} |->
                                          "value1_OF_MODEL"
                                      ]
                                  ]
                                >> EXCEPT
                                  ![1] =
                                    [
                                      terminalArg314 \in {"value1_OF_MODEL"} |->
                                        [
                                          terminalArg315 \in {1} |->
                                            "default_OF_MODEL"
                                        ]
                                    ]
                              ]
                            [] <<FALSE>>[1]
                              -> Append(<<
                                [
                                  indexedArg316 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg317 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]
                                ]
                              >>, [
                                terminalArg318 \in {"value1_OF_MODEL"} |->
                                  [ terminalArg319 \in {1} |-> var1 ]
                              ])
                            [] FALSE
                              -> label320 ::
                                <<
                                  [
                                    indexedArg321 \in {"value1_OF_MODEL"} |->
                                      [
                                        indexedArg322 \in {1} |->
                                          "value1_OF_MODEL"
                                      ]
                                  ]
                                >>
                            [] FALSE \notin {TRUE}
                              -> label323 ::
                                <<
                                  [
                                    indexedArg324 \in {"value1_OF_MODEL"} |->
                                      [
                                        indexedArg325 \in {1} |->
                                          "value1_OF_MODEL"
                                      ]
                                  ]
                                >>
                            [] \A q326 \in {{<<"value1_OF_MODEL">>}}: FALSE
                              -> Tail(<<
                                [
                                  indexedArg327 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg328 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]
                                ]
                              >>)
                            [] FALSE /\ FALSE -> <<>>))[
                          1
                        ]
                          = (CASE label329 :: (0 <= Head(var0))
                              -> [field74 |->
                                  <<
                                    [
                                      indexedArg330 \in {"value1_OF_MODEL"} |->
                                        [
                                          indexedArg331 \in {1} |->
                                            "value1_OF_MODEL"
                                        ]
                                    ]
                                  >>][
                                "field74"
                              ][
                                1
                              ]
                            [] [field0 |-> FALSE, field1 |-> "default_OF_MODEL"][
                              "field0"
                            ]
                              -> [
                                arg332 \in
                                  {
                                    (var1):
                                      mapped333 \in {""},
                                      mapped334 \in
                                        {<<TRUE>>} \intersect {<<TRUE>>}
                                  } |->
                                  label335(arg332) ::
                                    [
                                      terminalArg336 \in {TRUE} |->
                                        [
                                          terminalArg337 \in {1} |->
                                            "default_OF_MODEL"
                                        ]
                                    ][
                                      FALSE
                                    ]
                              ]
                            [] OTHER
                              -> (label338 ::
                                <<
                                  [
                                    terminalArg339 \in {"value1_OF_MODEL"} |->
                                      [ terminalArg340 \in {1} |-> var1 ]
                                  ], FALSE, <<FALSE>>, FALSE
                                >>)[
                                1
                              ])
                        THEN CASE -(1 ^ 1) + <<[field75 |-> 1]>>[1]["field75"]
                            \notin {[
                              [field76 |-> FALSE, field77 |-> 1] EXCEPT
                                !["field76"] = FALSE
                            ][
                              "field77"
                            ]}
                            -> (SubSeq((Head([
                              <<<<<<<<TRUE, 1>>>>>>>> EXCEPT
                                ![1] = <<<<<<TRUE, 1>>>>>>
                            ])), (Len([
                              terminalArg341 \in {<<TRUE>>} |->
                                <<[field78 |-> TRUE]>>
                            ][
                              <<TRUE>>
                            ])), (Cardinality({ filtered342 \in {"1"}: FALSE }))))[
                              (Len(<<>>))
                            ]
                          [] OTHER
                            -> <<
                              (LET (*
                                @type: (() => Seq({ field79: <<Bool, Int>>, field80: MODEL, field81: Seq(<<Int, Str, Str, Str>>), field82: Bool }));
                              *)
                              LocalOp343 ==
                                <<
                                  [field79 |-> <<TRUE, 1>>,
                                    field80 |-> "value1_OF_MODEL",
                                    field81 |-> <<<<1, "1", "1", "1">>>>,
                                    field82 |-> TRUE]
                                >>
                              IN
                              <<
                                [field79 |-> <<TRUE, 1>>,
                                  field80 |-> "value1_OF_MODEL",
                                  field81 |-> <<<<1, "1", "1", "1">>>>,
                                  field82 |-> TRUE]
                              >>)[
                                (1 \div 1)
                              ][
                                "field79"
                              ]
                            >>
                        ELSE LET (*
                          @type: (() => <<<<Bool, Int>>>>);
                        *)
                        LocalOp344 ==
                          CHOOSE bound345 \in {<<<<TRUE, 1>>>>}:
                            (CASE FALSE -> FALSE) \/ 1 >= 1
                              <=> (\A q346 \in {1}: IsFiniteSet({<<<<"1">>>>}))
                        IN
                        LET (*
                          @type: ((Int, Int) => <<<<Bool, Int>>>>);
                        *)
                        LocalOp349(parameter347, parameter348) ==
                          Head(<<<<<<TRUE, 1>>>>>>)
                        IN
                        LET (*
                          @type: (() => <<<<Bool, Int>>>>);
                        *)
                        LocalOp350 ==
                          (LET (*
                            @type: (() => { field89: <<<<Int, MODEL, Str, MODEL, Int>>, Bool, <<Int>>>>, field90: { field83: { field84: Bool } }, field91: Seq({ field85: Int, field86: Int }), field92: <<<<Bool, Int>>>>, field93: { field87: Int }, field94: Set({ field88: MODEL }) });
                          *)
                          LocalOp351 ==
                            [field89 |->
                                <<
                                  <<1, "default_OF_MODEL", bound298, var1, 1>>, FALSE,
                                  <<1>>
                                >>,
                              field90 |-> [field83 |-> [field84 |-> FALSE]],
                              field91 |-> <<[field85 |-> 1, field86 |-> 1]>>,
                              field92 |-> <<<<FALSE, 1>>>>,
                              field93 |-> [field87 |-> 1],
                              field94 |-> {[field88 |-> "value1_OF_MODEL"]}]
                          IN
                          LET (*
                            @type: ((Set(Bool), { field95: <<Seq(Int)>>, field96: (MODEL -> (MODEL -> Bool)), field97: Set(Set(Bool)) }) => { field89: <<<<Int, MODEL, Str, MODEL, Int>>, Bool, <<Int>>>>, field90: { field83: { field84: Bool } }, field91: Seq({ field85: Int, field86: Int }), field92: <<<<Bool, Int>>>>, field93: { field87: Int }, field94: Set({ field88: MODEL }) });
                          *)
                          LocalOp354(parameter352, parameter353) ==
                            label355 ::
                              [field98 |-> <<1, <<TRUE>>>>,
                                field99 |->
                                  [field89 |->
                                      <<
                                        <<1, "default_OF_MODEL", var2, var1, 1>>,
                                        FALSE, <<1>>
                                      >>,
                                    field90 |->
                                      [field83 |-> [field84 |-> FALSE]],
                                    field91 |->
                                      <<[field85 |-> 1, field86 |-> 1]>>,
                                    field92 |-> <<<<FALSE, 1>>>>,
                                    field93 |-> [field87 |-> 1],
                                    field94 |->
                                      {[field88 |-> "value1_OF_MODEL"]}]][
                                "field99"
                              ]
                          IN
                          <<
                            [field89 |->
                                <<
                                  <<1, "default_OF_MODEL", "", var1, 1>>, FALSE,
                                  <<1>>
                                >>,
                              field90 |-> [field83 |-> [field84 |-> FALSE]],
                              field91 |-> <<[field85 |-> 1, field86 |-> 1]>>,
                              field92 |-> <<<<FALSE, 1>>>>,
                              field93 |-> [field87 |-> 1],
                              field94 |-> {[field88 |-> "value1_OF_MODEL"]}]
                          >>[
                            (CASE FALSE -> 1)
                          ])[
                            "field92"
                          ]
                        IN
                        LET (*
                          @type: (({ field100: ({ field101: Bool } -> Str), field102: { field103: Str, field104: Bool, field105: <<Bool, Int, MODEL>>, field106: (MODEL -> Bool) }, field107: { field108: (Str -> Int) } }) => <<<<Bool, Int>>>>);
                        *)
                        LocalOp357(parameter356) == Head(<<<<<<FALSE, 1>>>>>>)
                        IN
                        LET (*@type: (() => Bool); *) LocalOp358 == FALSE IN
                        <<<<FALSE, 1>>>>)[
                          1
                        ][
                          2
                        ]
                          \div 1)
                        >= 1)}:
                        FALSE
                      THEN <<
                        <<
                          <<[ indexedArg359 \in {TRUE} |-> "value1_OF_MODEL" ]>>
                        >>, bound298, FALSE
                      >>
                      ELSE <<
                        <<
                          <<[ indexedArg360 \in {TRUE} |-> "value1_OF_MODEL" ]>>
                        >>, var2, FALSE
                      >>)[
                        1
                      ][
                        1
                      ])),
                      [ terminalArg361 \in {TRUE} |-> "default_OF_MODEL" ],
                      [ terminalArg362 \in {TRUE} |-> var1 ],
                      [ terminalArg363 \in {TRUE} |-> "default_OF_MODEL" ],
                      [ terminalArg364 \in {TRUE} |-> var1 ],
                      [ terminalArg365 \in {TRUE} |-> "default_OF_MODEL" ],
                      [ terminalArg366 \in {TRUE} |-> var1 ] }
                  IN
                  LET (*
                    @type: (() => Set((Bool -> MODEL)));
                  *)
                  LocalOp367 ==
                    { [ indexedArg368 \in {TRUE} |-> "value1_OF_MODEL" ],
                      [ indexedArg369 \in {FALSE} |-> "value2_OF_MODEL" ] }
                  IN
                  LET (*
                    @type: ((Bool, (<<Seq(Bool)>> -> ((Int -> MODEL) -> MODEL)), Set(Seq(Int))) => Set((Bool -> MODEL)));
                  *)
                  LocalOp373(parameter370, parameter371, parameter372) ==
                    { [ indexedArg374 \in {TRUE} |-> "value1_OF_MODEL" ],
                      [ indexedArg375 \in {FALSE} |-> "value2_OF_MODEL" ] }
                  IN
                  LET (*
                    @type: (() => Set((Bool -> MODEL)));
                  *)
                  LocalOp376 ==
                    { [ indexedArg377 \in {TRUE} |-> "value1_OF_MODEL" ],
                      [ indexedArg378 \in {FALSE} |-> "value2_OF_MODEL" ] }
                  IN
                  { [ indexedArg379 \in {TRUE} |-> "value1_OF_MODEL" ],
                    [ indexedArg380 \in {FALSE} |-> "value2_OF_MODEL" ] }:
                    FALSE
                  THEN <<<<1, TRUE>>, <<2, FALSE>>, <<3, TRUE>>>>
                  ELSE <<<<1, TRUE>>, <<2, FALSE>>, <<3, TRUE>>>>), 1, 1)))) EXCEPT
                    ![1] = 1
                ] EXCEPT
                  ![2] = FALSE
              ][
                2
              ]),
            "",
            var2,
            "",
            var2,
            "" })
          \ { "1", "2", "3" })
          \ { "1", "2", "3" }
      /\ UNCHANGED var0)
    \/ (var0' \in { <<1>>, <<2>>, <<3>> } /\ UNCHANGED var2)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (CASE FALSE
          -> CASE ~(\E q381 \in { (~(~(UNION {[
                (IF (label382 ::
                  <<
                    <<
                      <<
                        [field110 |-> 1,
                          field111 |->
                            [
                              indexedArg383 \in
                                {<<<<[field109 |-> "1"]>>, {TRUE}>>} |->
                                <<
                                  [
                                    indexedArg384 \in
                                      {<<
                                        [
                                          indexedArg385 \in {1} |->
                                            [ indexedArg386 \in {TRUE} |-> 1 ]
                                        ]
                                      >>} |->
                                      TRUE
                                  ]
                                >>
                            ],
                          field112 |-> "1",
                          field113 |-> {"1"}], TRUE, <<"value1_OF_MODEL">>, "1"
                      >>, <<
                        [field110 |-> 2,
                          field111 |->
                            [
                              indexedArg387 \in
                                {<<<<[field109 |-> "2"]>>, {FALSE}>>} |->
                                <<
                                  [
                                    indexedArg388 \in
                                      {<<
                                        [
                                          indexedArg389 \in {2} |->
                                            [ indexedArg390 \in {FALSE} |-> 2 ]
                                        ]
                                      >>} |->
                                      FALSE
                                  ]
                                >>
                            ],
                          field112 |-> "2",
                          field113 |-> {"2"}], FALSE, <<"value2_OF_MODEL">>, "2"
                      >>, <<
                        [field110 |-> 3,
                          field111 |->
                            [
                              indexedArg391 \in
                                {<<<<[field109 |-> "3"]>>, {TRUE}>>} |->
                                <<
                                  [
                                    indexedArg392 \in
                                      {<<
                                        [
                                          indexedArg393 \in {3} |->
                                            [ indexedArg394 \in {TRUE} |-> 3 ]
                                        ]
                                      >>} |->
                                      TRUE
                                  ]
                                >>
                            ],
                          field112 |-> "3",
                          field113 |-> {"3"}], TRUE, <<"value3_OF_MODEL">>, "3"
                      >>
                    >>[
                      (Cardinality((label395 ::
                        { (CASE [field114 |-> 1]["field114"]
                              - (CASE FALSE -> 1 [] FALSE -> 1 [] OTHER -> 1)
                              < (CHOOSE bound396 \in DOMAIN <<
                                [field115 |-> TRUE]
                              >>:
                                <<TRUE>>[1])
                              -> IF (CASE FALSE -> FALSE)
                                /\ (LET (*
                                  @type: (() => <<Str, Bool>>);
                                *)
                                LocalOp397 == <<"", FALSE>>
                                IN
                                LET (*
                                  @type: (() => Bool);
                                *)
                                LocalOp398 == FALSE
                                IN
                                FALSE)
                              THEN [
                                arg399 \in {1} \union {1} |->
                                  [
                                    terminalArg400 \in
                                      {<<<<<<"value1_OF_MODEL">>>>>>} |->
                                      <<
                                        {"value1_OF_MODEL"}, "", arg399, "default_OF_MODEL",
                                        FALSE
                                      >>
                                  ][
                                    <<<<<<"value1_OF_MODEL">>>>>>
                                  ]
                              ]
                              ELSE IF 1 <= 1
                              THEN [
                                [
                                  terminalArg401 \in {1} |->
                                    <<
                                      {"value1_OF_MODEL"}, "", 1, "default_OF_MODEL",
                                      FALSE
                                    >>
                                ] EXCEPT
                                  ![1] =
                                    <<
                                      {"value1_OF_MODEL"}, "", 1, "default_OF_MODEL",
                                      FALSE
                                    >>
                              ]
                              ELSE <<
                                <<<<TRUE>>>>, [
                                  terminalArg402 \in {1} |->
                                    <<
                                      {"value1_OF_MODEL"}, "", 1, "default_OF_MODEL",
                                      FALSE
                                    >>
                                ], [
                                  terminalArg403 \in {{1}} |->
                                    [field116 |-> "",
                                      field117 |-> FALSE,
                                      field118 |-> 1,
                                      field119 |-> FALSE,
                                      field120 |-> FALSE]
                                ], {1}
                              >>[
                                2
                              ]
                            [] OTHER
                              -> [field121 |->
                                  [
                                    terminalArg404 \in {1} |->
                                      <<
                                        {"value1_OF_MODEL"}, "", 1, "default_OF_MODEL",
                                        FALSE
                                      >>
                                  ],
                                field122 |-> "default_OF_MODEL"][
                                "field121"
                              ])[
                            (Len(<<
                              <<<<[field123 |-> TRUE, field124 |-> TRUE]>>>>
                            >>))
                          ][
                            2
                          ],
                          (CASE (LET (*
                              @type: ((Seq(Str)) => { field125: <<<<MODEL, Bool>>, Bool, Set(Bool), { field126: MODEL }, (Bool -> Int), Int>> });
                            *)
                            LocalOp406(parameter405) ==
                              (CHOOSE bound407 \in {<<
                                [field125 |->
                                    <<
                                      <<"value1_OF_MODEL", TRUE>>, TRUE, {TRUE},
                                      [field126 |-> "value1_OF_MODEL"], [
                                        indexedArg408 \in {TRUE} |->
                                          1
                                      ], 1
                                    >>]
                              >>}
                                \ {<<
                                  [field125 |->
                                      <<
                                        <<"value1_OF_MODEL", TRUE>>, TRUE, {TRUE},
                                        [field126 |-> "value1_OF_MODEL"], [
                                          indexedArg409 \in {TRUE} |->
                                            1
                                        ], 1
                                      >>]
                                >>}:
                                1 <= 1)[
                                1
                              ]
                            IN
                            (CASE \E q410 \in {<<"value1_OF_MODEL">>}: FALSE
                                -> <<
                                  "default_OF_MODEL", <<
                                    [ terminalArg411 \in {"1"} |-> FALSE ]
                                  >>
                                >>[
                                  2
                                ]
                              [] <<1, FALSE>>[2]
                                -> Head(<<
                                  <<[ indexedArg412 \in {"1"} |-> TRUE ]>>
                                >>)
                              [] OTHER
                                -> [field127 |->
                                    <<[ terminalArg413 \in {"1"} |-> FALSE ]>>][
                                  "field127"
                                ])[
                              1
                            ])[
                              (IF CHOOSE bound414 \in (Tail(<<{TRUE}>>))[
                                [field130 |-> [field128 |-> FALSE],
                                  field131 |-> 1,
                                  field132 |-> 1,
                                  field133 |->
                                    <<
                                      {1}, <<TRUE>>, "default_OF_MODEL", [field129 |->
                                          ""]
                                    >>][
                                  "field132"
                                ]
                              ]:
                                bound414 /\ 1 >= 1
                              THEN Op148
                              ELSE CASE CASE IF FALSE THEN FALSE ELSE FALSE
                                    -> FALSE
                                  [] FALSE -> 1 >= 1
                                  -> (LET (*
                                    @type: ((Str, Seq(Set(MODEL)), <<MODEL, Set(Bool)>>) => Seq(Str));
                                  *)
                                  LocalOp418(parameter415, parameter416, parameter417) ==
                                    <<"1">>
                                  IN
                                  LET (*
                                    @type: (({ field134: (Seq(Int) -> <<Bool>>), field135: <<{ field136: MODEL }, Int>> }, Int, <<Str>>, { field137: Str, field138: MODEL, field139: Seq(<<Bool>>) }) => Set(Seq(Str)));
                                  *)
                                  LocalOp423(parameter419, parameter420, parameter421,
                                  parameter422) ==
                                    {<<"1">>}
                                  IN
                                  LET (*
                                    @type: ((Set(Set(<<Int, MODEL, MODEL, Bool, Bool>>))) => Seq(Str));
                                  *)
                                  LocalOp425(parameter424) == <<"1">>
                                  IN
                                  <<"1">>)[
                                    (CASE FALSE -> 1)
                                  ]
                                [] IsFiniteSet({[field140 |-> {1}]})
                                  -> IF 1 > 1
                                  THEN IF FALSE THEN "" ELSE ""
                                  ELSE ""
                                [] OTHER -> label426 :: <<"">>[1])
                            ]
                              -> label427 :: ""
                            [] \A q428 \in (Head(<<
                              <<
                                [field141 |-> {"1"},
                                  field142 |->
                                    <<
                                      {1}, 1, 1, [
                                        indexedArg429 \in {"1"} |->
                                          TRUE
                                      ], {[
                                        indexedArg430 \in {"value1_OF_MODEL"} |->
                                          <<"value1_OF_MODEL">>
                                      ]}
                                    >>]
                              >>
                            >>[
                              1
                            ]))[
                              "field142"
                            ][
                              5
                            ]:
                              IsFiniteSet((IF 1 > 1
                                => (CHOOSE bound431 \in {TRUE}: bound431)
                              THEN CHOOSE bound432 \in CASE FALSE
                                  -> {{[
                                    indexedArg433 \in
                                      {<<[field143 |-> "1", field144 |-> 1]>>} |->
                                      [field145 |-> 1,
                                        field146 |-> {"value1_OF_MODEL"}]
                                  ]}}
                                [] FALSE
                                  -> {{[
                                    indexedArg434 \in
                                      {<<[field143 |-> "1", field144 |-> 1]>>} |->
                                      [field145 |-> 1,
                                        field146 |-> {"value1_OF_MODEL"}]
                                  ]}}
                                [] OTHER
                                  -> {{[
                                    indexedArg435 \in
                                      {<<[field143 |-> "1", field144 |-> 1]>>} |->
                                      [field145 |-> 1,
                                        field146 |-> {"value1_OF_MODEL"}]
                                  ]}}:
                                1 > 1
                              ELSE Head((Append(<<
                                {[
                                  indexedArg436 \in
                                    {<<[field143 |-> "1", field144 |-> 1]>>} |->
                                    [field145 |-> 1,
                                      field146 |-> {"value1_OF_MODEL"}]
                                ]}
                              >>, {[
                                indexedArg437 \in
                                  {<<[field143 |-> "1", field144 |-> 1]>>} |->
                                  [field145 |-> 1,
                                    field146 |-> {"value1_OF_MODEL"}]
                              ]})))))
                              -> ""
                            [] <<
                              (IF (\E q438 \in {[
                                  indexedArg439 \in {1} |->
                                    [
                                      indexedArg440 \in {[field147 |-> "1"]} |->
                                        [
                                          indexedArg441 \in {TRUE} |->
                                            "value1_OF_MODEL"
                                        ]
                                    ]
                                ]}:
                                  FALSE)
                              THEN Head(<<TRUE>>)
                              ELSE (Append(<<TRUE>>, FALSE))[
                                <<
                                  [field148 |->
                                      [field149 |-> "", field150 |-> 1]], 1, {{"1"}}
                                >>[
                                  2
                                ]
                              ])
                            >>[
                              1
                            ]
                              -> ""
                            [] TRUE -> ""),
                          (label442 ::
                            (label443 :: (IF <<TRUE>>[1] THEN "" ELSE ""))),
                          "",
                          "" })))
                    ][
                      1
                    ][
                      "field111"
                    ][
                      <<
                        <<
                          [field109 |-> "1"], [field109 |-> "2"], [field109 |->
                              "3"]
                        >>, { TRUE, FALSE }
                      >>
                    ], <<
                      [
                        terminalArg444 \in
                          { <<
                              [
                                indexedArg445 \in {1} |->
                                  [ indexedArg446 \in {TRUE} |-> 1 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg447 \in {2} |->
                                  [ indexedArg448 \in {FALSE} |-> 2 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg449 \in {3} |->
                                  [ indexedArg450 \in {TRUE} |-> 3 ]
                              ]
                            >> } |->
                          FALSE
                      ]
                    >>, <<
                      [
                        terminalArg451 \in
                          { <<
                              [
                                indexedArg452 \in {1} |->
                                  [ indexedArg453 \in {TRUE} |-> 1 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg454 \in {2} |->
                                  [ indexedArg455 \in {FALSE} |-> 2 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg456 \in {3} |->
                                  [ indexedArg457 \in {TRUE} |-> 3 ]
                              ]
                            >> } |->
                          FALSE
                      ]
                    >>, <<
                      [
                        terminalArg458 \in
                          { <<
                              [
                                indexedArg459 \in {1} |->
                                  [ indexedArg460 \in {TRUE} |-> 1 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg461 \in {2} |->
                                  [ indexedArg462 \in {FALSE} |-> 2 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg463 \in {3} |->
                                  [ indexedArg464 \in {TRUE} |-> 3 ]
                              ]
                            >> } |->
                          FALSE
                      ]
                    >>, <<
                      [
                        terminalArg465 \in
                          { <<
                              [
                                indexedArg466 \in {1} |->
                                  [ indexedArg467 \in {TRUE} |-> 1 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg468 \in {2} |->
                                  [ indexedArg469 \in {FALSE} |-> 2 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg470 \in {3} |->
                                  [ indexedArg471 \in {TRUE} |-> 3 ]
                              ]
                            >> } |->
                          FALSE
                      ]
                    >>, <<
                      [
                        terminalArg472 \in
                          { <<
                              [
                                indexedArg473 \in {1} |->
                                  [ indexedArg474 \in {TRUE} |-> 1 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg475 \in {2} |->
                                  [ indexedArg476 \in {FALSE} |-> 2 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg477 \in {3} |->
                                  [ indexedArg478 \in {TRUE} |-> 3 ]
                              ]
                            >> } |->
                          FALSE
                      ]
                    >>
                  >>)[
                  1
                ][
                  1
                ][
                  <<
                    [
                      indexedArg479 \in {1} |->
                        [ indexedArg480 \in {TRUE} |-> 1 ]
                    ], [
                      indexedArg481 \in {2} |->
                        [ indexedArg482 \in {FALSE} |-> 2 ]
                    ], [
                      indexedArg483 \in {3} |->
                        [ indexedArg484 \in {TRUE} |-> 3 ]
                    ]
                  >>
                ]
                THEN <<
                  { "value1_OF_MODEL", "value2_OF_MODEL" }, <<
                    <<"", "">>, 1, 1, { "1", "2", "3" }
                  >>
                >>
                ELSE <<
                  { "value1_OF_MODEL", "value2_OF_MODEL" }, <<
                    <<"", "">>, 1, 1, { "1", "2", "3" }
                  >>
                >>) EXCEPT
                  ![2] = <<<<"", "">>, 1, 1, { "1", "2", "3" }>>
              ][
                1
              ]}
                \subseteq { "value1_OF_MODEL", "value2_OF_MODEL" }))),
              FALSE }:
              FALSE)
              -> <<<<1>>, <<2>>, <<3>>>>
        [] FALSE -> <<<<1>>, <<2>>, <<3>>>>
        [] OTHER -> <<<<1>>, <<2>>, <<3>>>>)[
        1
      ]
    /\ var1 \in { "value1_OF_MODEL", "value2_OF_MODEL" }
    /\ var2 = ""
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ FALSE
        /\ var0'
          = Append(var0, ([field151 |-> 1]["field151"]
            - ((Head((CASE Head(var0) /= 1
                -> (Head([
                  (Append([
                    (LET (*
                      @type: ((Seq(Str)) => { field152: MODEL, field153: (<<Bool, Str>> -> Int) });
                    *)
                    LocalOp486(parameter485) ==
                      [field152 |-> label487 :: "default_OF_MODEL",
                        field153 |->
                          CHOOSE bound488 \in {(CASE ((LET (*
                              @type: ((((MODEL -> Str) -> { field0: Bool, field1: MODEL })) => Seq(Bool));
                            *)
                            Lambda490(parameter489) == <<TRUE, FALSE>>
                            IN
                            Op5(Lambda490, [
                              arg491 \in
                                DOMAIN ((LET (*
                                  @type: ((Set(<<Set(Str)>>), Bool) => { field154: (Int -> Int) });
                                *)
                                LocalOp494(parameter492, parameter493) ==
                                  IF parameter493
                                  THEN [field154 |->
                                      LET (*
                                        @type: (() => (Int -> Int));
                                      *)
                                      LocalOp495 ==
                                        <<
                                          [field157 |->
                                              [
                                                terminalArg496 \in { 1, 2, 3 } |->
                                                  1
                                              ],
                                            field158 |->
                                              [
                                                terminalArg497 \in
                                                  { [field155 |-> "1",
                                                      field156 |->
                                                        "value1_OF_MODEL"],
                                                    [field155 |-> "2",
                                                      field156 |->
                                                        "value2_OF_MODEL"],
                                                    [field155 |-> "3",
                                                      field156 |->
                                                        "value3_OF_MODEL"] } |->
                                                  { TRUE, FALSE }
                                              ]]
                                        >>[
                                          1
                                        ][
                                          "field157"
                                        ]
                                      IN
                                      <<
                                        [
                                          indexedArg498 \in
                                            {<<
                                              {[field159 |-> "1",
                                                field160 |-> "1"]}
                                            >>} |->
                                            [ indexedArg499 \in {1} |-> 1 ]
                                        ], [
                                          indexedArg500 \in
                                            {<<
                                              {[field159 |-> "2",
                                                field160 |-> "2"]}
                                            >>} |->
                                            [ indexedArg501 \in {2} |-> 2 ]
                                        ], [
                                          indexedArg502 \in
                                            {<<
                                              {[field159 |-> "3",
                                                field160 |-> "3"]}
                                            >>} |->
                                            [ indexedArg503 \in {3} |-> 3 ]
                                        ]
                                      >>[
                                        1
                                      ][
                                        [
                                          terminalArg504 \in
                                            { {<<1>>}, {<<2>>}, {<<3>>} } |->
                                            <<
                                              {[field159 |-> "1",
                                                field160 |-> "1"]}, {[field159 |->
                                                  "2",
                                                field160 |-> "2"]}, {[field159 |->
                                                  "3",
                                                field160 |-> "3"]}
                                            >>
                                        ][
                                          { <<1>>, <<2>>, <<3>> }
                                        ]
                                      ]]
                                  ELSE IF CASE parameter493
                                      -> CHOOSE bound505 \in BOOLEAN:
                                        IF FALSE THEN bound505 ELSE parameter493
                                    [] parameter493 -> parameter493
                                  THEN [
                                    <<
                                      <<
                                        [
                                          indexedArg506 \in {TRUE} |->
                                            "value1_OF_MODEL"
                                        ], [
                                          indexedArg507 \in {FALSE} |->
                                            "value2_OF_MODEL"
                                        ]
                                      >>, [field161 |-> 1, field162 |-> var2], [field163 |->
                                          var1,
                                        field164 |->
                                          [
                                            terminalArg508 \in { TRUE, FALSE } |->
                                              FALSE
                                          ],
                                        field165 |-> <<1, 2, 3>>], <<
                                        [field154 |->
                                            [ indexedArg509 \in {1} |-> 1 ]], [field154 |->
                                            [ indexedArg510 \in {2} |-> 2 ]], [field154 |->
                                            [ indexedArg511 \in {3} |-> 3 ]]
                                      >>, "default_OF_MODEL", 1
                                    >>[
                                      4
                                    ][
                                      (1 * 1)
                                    ] EXCEPT
                                      !["field154"] =
                                        [ terminalArg512 \in { 1, 2, 3 } |-> 1 ]
                                  ]
                                  ELSE [field154 |->
                                      CASE IF parameter493
                                        THEN FALSE
                                        ELSE parameter493
                                          -> IF FALSE
                                          THEN [
                                            terminalArg513 \in { 1, 2, 3 } |->
                                              1
                                          ]
                                          ELSE [
                                            terminalArg514 \in { 1, 2, 3 } |->
                                              1
                                          ]
                                        [] parameter493 \in { TRUE, FALSE }
                                          -> [
                                            terminalArg515 \in
                                              { [
                                                  indexedArg516 \in {<<1>>} |->
                                                    [field166 |->
                                                        [
                                                          indexedArg517 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ],
                                                      field167 |->
                                                        <<"value1_OF_MODEL">>,
                                                      field168 |->
                                                        "value1_OF_MODEL",
                                                      field169 |-> 1]
                                                ],
                                                [
                                                  indexedArg518 \in {<<2>>} |->
                                                    [field166 |->
                                                        [
                                                          indexedArg519 \in
                                                            {FALSE} |->
                                                            "2"
                                                        ],
                                                      field167 |->
                                                        <<"value2_OF_MODEL">>,
                                                      field168 |->
                                                        "value2_OF_MODEL",
                                                      field169 |-> 2]
                                                ],
                                                [
                                                  indexedArg520 \in {<<3>>} |->
                                                    [field166 |->
                                                        [
                                                          indexedArg521 \in
                                                            {TRUE} |->
                                                            "3"
                                                        ],
                                                      field167 |->
                                                        <<"value3_OF_MODEL">>,
                                                      field168 |->
                                                        "value3_OF_MODEL",
                                                      field169 |-> 3]
                                                ] } |->
                                              [
                                                terminalArg522 \in { 1, 2, 3 } |->
                                                  1
                                              ]
                                          ][
                                            [
                                              terminalArg523 \in
                                                { <<1>>, <<2>>, <<3>> } |->
                                                [field166 |->
                                                    [
                                                      terminalArg524 \in
                                                        { TRUE, FALSE } |->
                                                        ""
                                                    ],
                                                  field167 |->
                                                    <<
                                                      "value1_OF_MODEL", "value2_OF_MODEL"
                                                    >>,
                                                  field168 |-> var1,
                                                  field169 |-> 1]
                                            ]
                                          ]
                                        [] parameter493
                                          -> <<
                                            [ indexedArg525 \in {1} |-> 1 ], [
                                              indexedArg526 \in {2} |->
                                                2
                                            ], [ indexedArg527 \in {3} |-> 3 ]
                                          >>[
                                            1
                                          ]
                                        [] FALSE => parameter493
                                          -> <<
                                            [
                                              terminalArg528 \in { 1, 2, 3 } |->
                                                1
                                            ]
                                          >>[
                                            1
                                          ]
                                        [] OTHER
                                          -> <<
                                            [ indexedArg529 \in {1} |-> 1 ], [
                                              indexedArg530 \in {2} |->
                                                2
                                            ], [ indexedArg531 \in {3} |-> 3 ]
                                          >>[
                                            1
                                          ]]
                                IN
                                LET (*
                                  @type: ((Bool, <<(<<Str, MODEL, MODEL, Bool>> -> Int), { field170: MODEL, field171: (MODEL -> MODEL), field172: Int }, Seq(Set(Bool)), ((Str -> Str) -> (Str -> MODEL))>>, MODEL) => Set(MODEL));
                                *)
                                LocalOp535(parameter532, parameter533, parameter534) ==
                                  DOMAIN Head([
                                    (Head(<<
                                      <<
                                        <<
                                          [
                                            indexedArg536 \in
                                              {"value1_OF_MODEL"} |->
                                              [field173 |-> "1",
                                                field174 |->
                                                  <<"value1_OF_MODEL">>,
                                                field175 |-> "1",
                                                field176 |-> 1,
                                                field177 |-> <<TRUE>>,
                                                field178 |->
                                                  [
                                                    indexedArg537 \in
                                                      {[
                                                        indexedArg538 \in {"1"} |->
                                                          "value1_OF_MODEL"
                                                      ]} |->
                                                      [field179 |->
                                                          "value1_OF_MODEL"]
                                                  ],
                                                field180 |-> "value1_OF_MODEL",
                                                field181 |-> "1"]
                                          ]
                                        >>, <<
                                          [
                                            indexedArg539 \in
                                              {"value2_OF_MODEL"} |->
                                              [field173 |-> "2",
                                                field174 |->
                                                  <<"value2_OF_MODEL">>,
                                                field175 |-> "2",
                                                field176 |-> 2,
                                                field177 |-> <<FALSE>>,
                                                field178 |->
                                                  [
                                                    indexedArg540 \in
                                                      {[
                                                        indexedArg541 \in {"2"} |->
                                                          "value2_OF_MODEL"
                                                      ]} |->
                                                      [field179 |->
                                                          "value2_OF_MODEL"]
                                                  ],
                                                field180 |-> "value2_OF_MODEL",
                                                field181 |-> "2"]
                                          ]
                                        >>, <<
                                          [
                                            indexedArg542 \in
                                              {"value3_OF_MODEL"} |->
                                              [field173 |-> "3",
                                                field174 |->
                                                  <<"value3_OF_MODEL">>,
                                                field175 |-> "3",
                                                field176 |-> 3,
                                                field177 |-> <<TRUE>>,
                                                field178 |->
                                                  [
                                                    indexedArg543 \in
                                                      {[
                                                        indexedArg544 \in {"3"} |->
                                                          "value3_OF_MODEL"
                                                      ]} |->
                                                      [field179 |->
                                                          "value3_OF_MODEL"]
                                                  ],
                                                field180 |-> "value3_OF_MODEL",
                                                field181 |-> "3"]
                                          ]
                                        >>
                                      >>, FALSE
                                    >>[
                                      1
                                    ])) EXCEPT
                                      ![CHOOSE bound545 \in Int:
                                        Head(<<TRUE, FALSE>>)] =
                                        IF parameter532
                                        THEN [
                                          terminalArg546 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            [field173 |-> var2,
                                              field174 |->
                                                <<"default_OF_MODEL">>,
                                              field175 |-> "",
                                              field176 |-> 1,
                                              field177 |-> <<TRUE, FALSE>>,
                                              field178 |->
                                                [
                                                  terminalArg547 \in
                                                    { [
                                                        indexedArg548 \in {"1"} |->
                                                          "value1_OF_MODEL"
                                                      ],
                                                      [
                                                        indexedArg549 \in {"2"} |->
                                                          "value2_OF_MODEL"
                                                      ],
                                                      [
                                                        indexedArg550 \in {"3"} |->
                                                          "value3_OF_MODEL"
                                                      ] } |->
                                                    [field179 |-> parameter534]
                                                ],
                                              field180 |-> var1,
                                              field181 |-> var2]
                                        ]
                                        ELSE [
                                          [
                                            terminalArg551 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field173 |-> "",
                                                field174 |->
                                                  <<"default_OF_MODEL">>,
                                                field175 |-> var2,
                                                field176 |-> 1,
                                                field177 |-> <<TRUE, FALSE>>,
                                                field178 |->
                                                  [
                                                    terminalArg552 \in
                                                      { [
                                                          indexedArg553 \in
                                                            {"1"} |->
                                                            "value1_OF_MODEL"
                                                        ],
                                                        [
                                                          indexedArg554 \in
                                                            {"2"} |->
                                                            "value2_OF_MODEL"
                                                        ],
                                                        [
                                                          indexedArg555 \in
                                                            {"3"} |->
                                                            "value3_OF_MODEL"
                                                        ] } |->
                                                      [field179 |-> parameter534]
                                                  ],
                                                field180 |-> var1,
                                                field181 |-> ""]
                                          ] EXCEPT
                                            !["default_OF_MODEL"] =
                                              [field173 |-> var2,
                                                field174 |-> <<parameter534>>,
                                                field175 |-> "",
                                                field176 |-> 1,
                                                field177 |-> <<TRUE, FALSE>>,
                                                field178 |->
                                                  [
                                                    terminalArg556 \in
                                                      { [
                                                          indexedArg557 \in
                                                            {"1"} |->
                                                            "value1_OF_MODEL"
                                                        ],
                                                        [
                                                          indexedArg558 \in
                                                            {"2"} |->
                                                            "value2_OF_MODEL"
                                                        ],
                                                        [
                                                          indexedArg559 \in
                                                            {"3"} |->
                                                            "value3_OF_MODEL"
                                                        ] } |->
                                                      [field179 |-> var1]
                                                  ],
                                                field180 |-> "default_OF_MODEL",
                                                field181 |-> var2]
                                        ]
                                  ])
                                IN
                                [
                                  terminalArg560 \in { "1", "2", "3" } |->
                                    [field154 |->
                                        [ terminalArg561 \in { 1, 2, 3 } |-> 1 ]]
                                ][
                                  var2
                                ])[
                                  "field154"
                                ]) |->
                                var1
                            ])))[
                              var1
                            ]
                              -> Append((IF (Head([
                                [
                                  terminalArg563 \in { "1", "2", "3" } |->
                                    <<
                                      [field182 |-> 1], [field182 |-> 2], [field182 |->
                                          3]
                                    >>
                                ] EXCEPT
                                  ![Op148] =
                                    (CHOOSE bound562 \in { [field184 |->
                                          [field183 |-> <<[field182 |-> 1]>>]],
                                      [field184 |->
                                          [field183 |-> <<[field182 |-> 2]>>]],
                                      [field184 |->
                                          [field183 |-> <<[field182 |-> 3]>>]] }:
                                      FALSE)[
                                      "field184"
                                    ][
                                      "field183"
                                    ]
                              ][
                                var2
                              ]))[
                                "field182"
                              ]
                                % Len((Head(<<>>))[1])
                                \in { [field188 |->
                                      (CASE \E q564 \in [
                                          [field190 |->
                                              { <<
                                                  <<1, {1}, <<TRUE, TRUE, 1>>>>
                                                >>,
                                                <<
                                                  <<
                                                    2, {2}, <<FALSE, FALSE, 2>>
                                                  >>
                                                >>,
                                                <<
                                                  <<3, {3}, <<TRUE, TRUE, 3>>>>
                                                >> }] EXCEPT
                                            !["field190"] =
                                              { <<
                                                  <<1, {1}, <<TRUE, TRUE, 1>>>>
                                                >>,
                                                <<
                                                  <<
                                                    2, {2}, <<FALSE, FALSE, 2>>
                                                  >>
                                                >>,
                                                <<
                                                  <<3, {3}, <<TRUE, TRUE, 3>>>>
                                                >> }
                                        ][
                                          "field190"
                                        ]:
                                          {"default_OF_MODEL"}
                                            \in {{ "value1_OF_MODEL",
                                              "value2_OF_MODEL" }}
                                          -> [
                                            var0 EXCEPT
                                              ![LET (*
                                                @type: (() => Int);
                                              *)
                                              LocalOp565 ==
                                                Cardinality({ 1, 2, 3 })
                                              IN
                                              LET (*
                                                @type: (() => MODEL);
                                              *)
                                              LocalOp566 == var1
                                              IN
                                              LET (*
                                                @type: ((Set((Int -> Bool))) => Seq(Seq(Seq(MODEL))));
                                              *)
                                              LocalOp568(parameter567) ==
                                                <<
                                                  <<<<"value1_OF_MODEL">>>>, <<
                                                    <<"value2_OF_MODEL">>
                                                  >>
                                                >>
                                              IN
                                              1] =
                                                Len([field192 |->
                                                    <<
                                                      <<[field191 |-> "1"]>>, <<
                                                        [field191 |-> "2"]
                                                      >>, <<[field191 |-> "3"]>>
                                                    >>][
                                                  "field192"
                                                ])
                                          ]
                                        [] [field193 |->
                                            [
                                              terminalArg569 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                FALSE
                                            ]][
                                          "field193"
                                        ][
                                          (CHOOSE bound570 \in { "value1_OF_MODEL",
                                            "value2_OF_MODEL" }:
                                            FALSE)
                                        ]
                                          -> var0
                                        [] FALSE -> <<1, 2, 3>>
                                        [] OTHER -> var0)[
                                        1
                                      ],
                                    field189 |-> ""][
                                    "field188"
                                  ],
                                  1,
                                  1,
                                  1,
                                  1,
                                  1 }
                              THEN <<
                                [ indexedArg571 \in {<<TRUE, "1">>} |-> 1 ], [
                                  indexedArg572 \in {<<FALSE, "2">>} |->
                                    2
                                ], [ indexedArg573 \in {<<TRUE, "3">>} |-> 3 ]
                              >>
                              ELSE <<
                                [ indexedArg574 \in {<<TRUE, "1">>} |-> 1 ], [
                                  indexedArg575 \in {<<FALSE, "2">>} |->
                                    2
                                ], [ indexedArg576 \in {<<TRUE, "3">>} |-> 3 ]
                              >>), [
                                terminalArg577 \in
                                  { <<TRUE, "1">>, <<FALSE, "2">>, <<TRUE, "3">>
                                  } |->
                                  1
                              ])
                            [] OTHER
                              -> <<
                                [ indexedArg578 \in {<<TRUE, "1">>} |-> 1 ], [
                                  indexedArg579 \in {<<FALSE, "2">>} |->
                                    2
                                ], [ indexedArg580 \in {<<TRUE, "3">>} |-> 3 ]
                              >>)[
                            1
                          ]}:
                            FALSE]
                    IN
                    [
                      terminalArg581 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        <<<<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>>>
                    ])[
                      "default_OF_MODEL"
                    ] EXCEPT
                      ![1] = <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ][
                    1
                  ], <<<<1>>, <<2>>, <<3>>>>)) EXCEPT
                    ![1] = <<<<1>>, <<2>>, <<3>>>>
                ]))[
                  1
                ]
              [] FALSE -> <<1, 2, 3>>
              [] FALSE -> var0))
              - 1)
              - 1)
            + 1))
        /\ var1' \in { "value1_OF_MODEL", "value2_OF_MODEL" }
        /\ var2' \in { "1", "2", "3" }
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  LET (*
    @type: (() => <<MODEL>>);
  *)
  LocalOp210 ==
    (IF <<TRUE, FALSE>>[
      ((LET (*
        @type: ((Seq(Bool)) => Set(Int));
      *)
      LocalOp212(parameter211) ==
        IF (CHOOSE bound213 \in (label214 ::
          (CASE (IF (CHOOSE bound215 \in UNION ((CASE var0
                /= Append(var0, (Cardinality({ <<
                    [
                      (CHOOSE bound216 \in {
                        filtered217 \in
                          { [field47 |->
                                [
                                  indexedArg218 \in {"value1_OF_MODEL"} |->
                                    "value1_OF_MODEL"
                                ],
                              field48 |-> "value1_OF_MODEL"],
                            [field47 |->
                                [
                                  indexedArg219 \in {"value2_OF_MODEL"} |->
                                    "value2_OF_MODEL"
                                ],
                              field48 |-> "value2_OF_MODEL"] }
                            \intersect { [field47 |->
                                  [
                                    indexedArg220 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ],
                                field48 |-> "value1_OF_MODEL"],
                              [field47 |->
                                  [
                                    indexedArg221 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ],
                                field48 |-> "value2_OF_MODEL"] }:
                          LET (*
                            @type: ((MODEL) => Bool);
                          *)
                          LocalOp223(parameter222) == FALSE
                          IN
                          LET (*
                            @type: ((((Str, Int) => <<Seq(Str)>>)) => Bool);
                          *)
                          LocalOp225(parameter224(_, _)) == FALSE
                          IN
                          FALSE
                      }:
                        step > 1 /\ step > 1) EXCEPT
                        !["field48"] = var1
                    ]
                  >>[
                    1
                  ],
                  ((LET (*
                    @type: (({ field49: { field50: Int, field51: Seq(MODEL), field52: Seq(Bool) }, field53: MODEL, field54: Str, field55: Set(Str) }, MODEL, Seq(Str), Str) => Int);
                  *)
                  LocalOp230(parameter226, parameter227, parameter228, parameter229) ==
                    LET (*
                      @type: (() => MODEL);
                    *)
                    LocalOp231 ==
                      (CHOOSE bound232 \in { [
                          indexedArg233 \in
                            {[ indexedArg234 \in {"1"} |-> TRUE ]} |->
                            <<"value1_OF_MODEL">>
                        ],
                        [
                          indexedArg235 \in
                            {[ indexedArg236 \in {"2"} |-> FALSE ]} |->
                            <<"value2_OF_MODEL">>
                        ],
                        [
                          indexedArg237 \in
                            {[ indexedArg238 \in {"3"} |-> TRUE ]} |->
                            <<"value3_OF_MODEL">>
                        ] }:
                        FALSE)[
                        [ arg239 \in { "1", "2", "3" } |-> FALSE ]
                      ][
                        1
                      ]
                    IN
                    LET (*
                      @type: (((MODEL -> (Bool -> <<MODEL>>))) => Set(<<Int>>));
                    *)
                    LocalOp241(parameter240) ==
                      {(label242 ::
                        <<
                          step, [field56 |->
                              <<"value1_OF_MODEL", "value2_OF_MODEL">>], <<1>>
                        >>)[
                        3
                      ]}
                    IN
                    LET (*
                      @type: (({ field57: (Bool -> (Int -> MODEL)), field58: Bool }) => <<{ field59: Seq(Bool) }>>);
                    *)
                    LocalOp244(parameter243) ==
                      CASE { [field60 |->
                              [field61 |->
                                  [
                                    indexedArg245 \in {"value1_OF_MODEL"} |->
                                      TRUE
                                  ],
                                field62 |-> "value1_OF_MODEL",
                                field63 |-> "1"]],
                          [field60 |->
                              [field61 |->
                                  [
                                    indexedArg246 \in {"value2_OF_MODEL"} |->
                                      FALSE
                                  ],
                                field62 |-> "value2_OF_MODEL",
                                field63 |-> "2"]],
                          [field60 |->
                              [field61 |->
                                  [
                                    indexedArg247 \in {"value3_OF_MODEL"} |->
                                      TRUE
                                  ],
                                field62 |-> "value3_OF_MODEL",
                                field63 |-> "3"]] }
                          \subseteq { [field60 |->
                                [field61 |->
                                    [
                                      indexedArg248 \in {"value1_OF_MODEL"} |->
                                        TRUE
                                    ],
                                  field62 |-> "value1_OF_MODEL",
                                  field63 |-> "1"]],
                            [field60 |->
                                [field61 |->
                                    [
                                      indexedArg249 \in {"value2_OF_MODEL"} |->
                                        FALSE
                                    ],
                                  field62 |-> "value2_OF_MODEL",
                                  field63 |-> "2"]],
                            [field60 |->
                                [field61 |->
                                    [
                                      indexedArg250 \in {"value3_OF_MODEL"} |->
                                        TRUE
                                    ],
                                  field62 |-> "value3_OF_MODEL",
                                  field63 |-> "3"]] }
                          -> [
                            terminalArg251 \in { "1", "2", "3" } |->
                              <<[field59 |-> parameter211]>>
                          ][
                            var2
                          ]
                        [] OTHER -> <<<<[field59 |-> <<TRUE, FALSE>>]>>>>[1]
                    IN
                    step
                  IN
                  Head((LET (*
                    @type: (() => Seq(Seq(MODEL)));
                  *)
                  LocalOp252 ==
                    (CHOOSE bound253 \in {<<
                      <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
                    >>}:
                      step > step)[
                      1
                    ]
                  IN
                  Append(<<
                    [field47 |->
                        [
                          indexedArg254 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ],
                      field48 |-> "value1_OF_MODEL"], [field47 |->
                        [
                          indexedArg255 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ],
                      field48 |-> "value2_OF_MODEL"]
                  >>, (Head(<<>>))))))),
                  (IF CHOOSE bound256 \in DOMAIN ([
                    arg257 \in (SubSeq(<<{TRUE}, {FALSE}>>, step, 1))[step] |->
                      { [field64 |-> var2],
                        [field64 |-> ""],
                        [field64 |-> var2],
                        [field64 |-> ""],
                        [field64 |-> var2] }
                        \ [
                          terminalArg258 \in { 1, 2, 3 } |->
                            { [field64 |-> "1"],
                              [field64 |-> "2"],
                              [field64 |-> "3"] }
                        ][
                          step
                        ]
                  ]):
                    step > -(CASE bound256 -> <<1>>[1] [] OTHER -> Len(var0))
                  THEN LET (*
                    @type: ((Seq(Bool), Bool, Bool) => { field47: (MODEL -> MODEL), field48: MODEL });
                  *)
                  LocalOp262(parameter259, parameter260, parameter261) ==
                    IF FALSE
                    THEN <<
                      [field47 |->
                          [
                            terminalArg263 \in
                              { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                              var1
                          ],
                        field48 |-> "default_OF_MODEL"]
                    >>[
                      1
                    ]
                    ELSE (SubSeq(<<>>, step, (step - 1)))[
                      [
                        arg264 \in
                          { <<
                              [
                                indexedArg265 \in {<<"value1_OF_MODEL">>} |->
                                  [ indexedArg266 \in {1} |-> 1 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg267 \in {<<"value2_OF_MODEL">>} |->
                                  [ indexedArg268 \in {2} |-> 2 ]
                              ]
                            >>,
                            <<
                              [
                                indexedArg269 \in {<<"value3_OF_MODEL">>} |->
                                  [ indexedArg270 \in {3} |-> 3 ]
                              ]
                            >> } |->
                          step
                      ][
                        (Append(<<
                          [
                            indexedArg271 \in {<<"value1_OF_MODEL">>} |->
                              [ indexedArg272 \in {1} |-> 1 ]
                          ], [
                            indexedArg273 \in {<<"value2_OF_MODEL">>} |->
                              [ indexedArg274 \in {2} |-> 2 ]
                          ], [
                            indexedArg275 \in {<<"value3_OF_MODEL">>} |->
                              [ indexedArg276 \in {3} |-> 3 ]
                          ]
                        >>, [
                          terminalArg277 \in
                            { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                            [ terminalArg278 \in { 1, 2, 3 } |-> 1 ]
                        ]))
                      ]
                    ]
                  IN
                  [field47 |->
                      [
                        terminalArg279 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          var1
                      ],
                    field48 |-> "default_OF_MODEL"]
                  ELSE (Head((Head([
                    <<
                      <<
                        <<
                          "1", [field47 |->
                              [
                                indexedArg280 \in {"value1_OF_MODEL"} |->
                                  "value1_OF_MODEL"
                              ],
                            field48 |-> "value1_OF_MODEL"], "1"
                        >>
                      >>, <<
                        <<
                          "2", [field47 |->
                              [
                                indexedArg281 \in {"value2_OF_MODEL"} |->
                                  "value2_OF_MODEL"
                              ],
                            field48 |-> "value2_OF_MODEL"], "2"
                        >>
                      >>, <<
                        <<
                          "3", [field47 |->
                              [
                                indexedArg282 \in {"value3_OF_MODEL"} |->
                                  "value3_OF_MODEL"
                              ],
                            field48 |-> "value3_OF_MODEL"], "3"
                        >>
                      >>
                    >> EXCEPT
                      ![step % 1] = <<>>
                  ]))))[
                    2
                  ]),
                  (Head(<<
                    [field47 |->
                        [
                          indexedArg283 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ],
                      field48 |-> "value1_OF_MODEL"], [field47 |->
                        [
                          indexedArg284 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ],
                      field48 |-> "value2_OF_MODEL"]
                  >>)),
                  [field47 |->
                      [
                        terminalArg285 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          var1
                      ],
                    field48 |-> "default_OF_MODEL"] })
                  + (step
                    % (CHOOSE bound286 \in {step}:
                      { (Op148),
                        var2,
                        (LET (*
                          @type: (() => Set(Set({ field66: Bool, field67: Bool })));
                        *)
                        LocalOp287 ==
                          { { [field66 |-> TRUE, field67 |-> TRUE],
                              [field66 |-> FALSE, field67 |-> FALSE] },
                            { [field66 |-> TRUE, field67 |-> TRUE],
                              [field66 |-> FALSE, field67 |-> FALSE] },
                            { [field66 |-> TRUE, field67 |-> TRUE],
                              [field66 |-> FALSE, field67 |-> FALSE] },
                            { [field66 |-> TRUE, field67 |-> TRUE],
                              [field66 |-> FALSE, field67 |-> FALSE] } }
                        IN
                        LET (*
                          @type: (() => Bool);
                        *)
                        LocalOp288 == FALSE\/ FALSE\/ FALSE\/ FALSE
                        IN
                        LET (*
                          @type: ((<<(Str -> Str), { field68: Set(Str), field69: Bool, field70: Set(Int) }, Seq({ field71: Int }), MODEL, MODEL, Seq(Str)>>, Bool) => Set(Str));
                        *)
                        LocalOp291(parameter289, parameter290) ==
                          DOMAIN ([field66 |-> FALSE, field67 |-> parameter290])
                        IN
                        Head(<<
                          [field65 |-> <<"1">>], [field65 |-> <<"2">>], [field65 |->
                              <<"3">>]
                        >>))[
                          "field65"
                        ][
                          1
                        ] }
                        \subseteq (LET (*
                          @type: ((Set(MODEL), (({ field72: Str }) => Seq(Bool))) => Set(Str));
                        *)
                        LocalOp294(parameter292, parameter293(_)) ==
                          { var2, <<"1", "2", "3">>[bound286], "", var2, "" }
                        IN
                        { "1", "2", "3" })))))
                  \o <<1, 2, 3>>
                -> [
                  terminalArg295 \in { 1, 2, 3 } |->
                    { {<<<<"1">>>>}, {<<<<"2">>>>}, {<<<<"3">>>>} }
                ])[
              1
            ]):
              FALSE)
              \in { <<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>> }
            THEN [field45 |-> step, field46 |-> var1]
            ELSE [field45 |-> 1, field46 |-> "default_OF_MODEL"])[
              "field45"
            ]
              >= step
              -> [field43 |-> { "1", "2", "3" }, field44 |-> var1]
            [] FALSE
              -> [field43 |-> { "1", "2", "3" }, field44 |-> "default_OF_MODEL"]
            [] FALSE -> [field43 |-> { "1", "2", "3" }, field44 |-> var1]))[
          "field43"
        ]:
          FALSE)
          = var2
        THEN { 1, 2, 3 }
        ELSE { 1, 2, 3 }
      IN
      1)
        % step)
    ]
    THEN <<<<"default_OF_MODEL">>>>
    ELSE <<<<var1>>>>)[
      1
    ]
  IN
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
