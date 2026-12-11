------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: <<{ field0: Set(Str), field1: <<MODEL>>, field2: Seq(Str) }, MODEL, Str, Int, Set({ field3: Bool, field4: Str })>>;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (((<<Set(Str)>> -> <<Seq(Str)>>), Set(Int)) => Str);
*)
Op3(parameter1, parameter2) ==
  LET (*
    @type: (() => Str);
  *)
  LocalOp4 ==
    (Append(<<"1", "2", "3">>, ""))[
      (Len((IF (LET (*@type: (() => Str); *) LocalOp5 == "" IN
      Head((LET (*
        @type: (() => MODEL);
      *)
      LocalOp6 ==
        LET (*
          @type: (() => MODEL);
        *)
        LocalOp7 ==
          (label8 ::
            (CASE (CHOOSE bound9 \in UNION (IF Cardinality((DOMAIN (CHOOSE bound10 \in
                { (CHOOSE bound11 \in UNION {(Head(<<
                    {[
                      terminalArg12 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        <<"value1_OF_MODEL", "value2_OF_MODEL">>
                    ]}
                  >>))}:
                    (LET (*
                      @type: ((Bool, MODEL) => Seq({ field5: Bool }));
                    *)
                    LocalOp15(parameter13, parameter14) == <<>>
                    IN
                    label16(bound11) ::
                      (Head((CHOOSE bound17 \in { <<<<TRUE>>>>, <<<<FALSE>>>> }:
                        FALSE))))[
                      1
                    ]),
                  [
                    terminalArg18 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<"value1_OF_MODEL", "value2_OF_MODEL">>
                  ],
                  [
                    arg19 \in {"default_OF_MODEL"} |->
                      Tail([field6 |->
                          [
                            terminalArg20 \in
                              { [field7 |-> 1,
                                  field8 |-> {"value1_OF_MODEL"},
                                  field9 |-> "value1_OF_MODEL"],
                                [field7 |-> 2,
                                  field8 |-> {"value2_OF_MODEL"},
                                  field9 |-> "value2_OF_MODEL"],
                                [field7 |-> 3,
                                  field8 |-> {"value3_OF_MODEL"},
                                  field9 |-> "value3_OF_MODEL"] } |->
                              [
                                terminalArg21 \in { <<"1">>, <<"2">>, <<"3">> } |->
                                  <<"value1_OF_MODEL">>
                              ]
                          ][
                            [field7 |-> 1,
                              field8 |->
                                { "value1_OF_MODEL", "value2_OF_MODEL" },
                              field9 |-> arg19]
                          ]][
                        "field6"
                      ][
                        (Head(<<
                          <<
                            [field10 |-> "value1_OF_MODEL",
                              field11 |-> TRUE,
                              field12 |-> TRUE,
                              field13 |-> {"value1_OF_MODEL"}], {{"1"}}, <<1>>, <<
                              <<"1">>
                            >>
                          >>, <<
                            [field10 |-> "value2_OF_MODEL",
                              field11 |-> FALSE,
                              field12 |-> FALSE,
                              field13 |-> {"value2_OF_MODEL"}], {{"2"}}, <<2>>, <<
                              <<"2">>
                            >>
                          >>, <<
                            [field10 |-> "value3_OF_MODEL",
                              field11 |-> TRUE,
                              field12 |-> TRUE,
                              field13 |-> {"value3_OF_MODEL"}], {{"3"}}, <<3>>, <<
                              <<"3">>
                            >>
                          >>
                        >>))[
                          4
                        ][
                          1
                        ]
                      ])
                  ],
                  (Tail((label22 ::
                    (IF \A q23 \in { <<"1", "1">>, <<"2", "2">>, <<"3", "3">> }:
                      FALSE
                    THEN <<>>
                    ELSE IF FALSE
                    THEN <<
                      [
                        indexedArg24 \in {{<<1>>}} |->
                          [
                            indexedArg25 \in {"value1_OF_MODEL"} |->
                              <<"value1_OF_MODEL">>
                          ]
                      ], [
                        indexedArg26 \in {{<<2>>}} |->
                          [
                            indexedArg27 \in {"value2_OF_MODEL"} |->
                              <<"value2_OF_MODEL">>
                          ]
                      ], [
                        indexedArg28 \in {{<<3>>}} |->
                          [
                            indexedArg29 \in {"value3_OF_MODEL"} |->
                              <<"value3_OF_MODEL">>
                          ]
                      ]
                    >>
                    ELSE <<
                      [
                        indexedArg30 \in {{<<1>>}} |->
                          [
                            indexedArg31 \in {"value1_OF_MODEL"} |->
                              <<"value1_OF_MODEL">>
                          ]
                      ], [
                        indexedArg32 \in {{<<2>>}} |->
                          [
                            indexedArg33 \in {"value2_OF_MODEL"} |->
                              <<"value2_OF_MODEL">>
                          ]
                      ], [
                        indexedArg34 \in {{<<3>>}} |->
                          [
                            indexedArg35 \in {"value3_OF_MODEL"} |->
                              <<"value3_OF_MODEL">>
                          ]
                      ]
                    >>))))[
                    (LET (*
                      @type: ((Int) => Seq(Int));
                    *)
                    LocalOp37(parameter36) ==
                      CHOOSE bound38 \in { <<1>>, <<2>>, <<3>> }
                        \ { <<1>>, <<2>>, <<3>> }:
                        [
                          terminalArg39 \in
                            { <<[field14 |-> "value1_OF_MODEL"]>>,
                              <<[field14 |-> "value2_OF_MODEL"]>> } |->
                            [field15 |-> ""]
                        ]
                          \in { [
                              indexedArg40 \in
                                {<<[field14 |-> "value1_OF_MODEL"]>>} |->
                                [field15 |-> "1"]
                            ],
                            [
                              indexedArg41 \in
                                {<<[field14 |-> "value2_OF_MODEL"]>>} |->
                                [field15 |-> "2"]
                            ],
                            [
                              indexedArg42 \in
                                {<<[field14 |-> "value3_OF_MODEL"]>>} |->
                                [field15 |-> "3"]
                            ] }
                    IN
                    (LET (*
                      @type: (() => MODEL);
                    *)
                    LocalOp43 == "default_OF_MODEL"
                    IN
                    SubSeq(<<1, 2, 3>>, [field16 |-> 1, field17 |-> ""][
                      "field16"
                    ], [field18 |-> 1]["field18"])))[
                      (label44 ::
                        [field20 |->
                            [
                              terminalArg45 \in { "1", "2", "3" } |->
                                [field19 |-> 1]
                            ],
                          field21 |-> 1])[
                        "field21"
                      ]
                    ]
                  ][
                    {[
                      (Append(((CHOOSE bound46 \in { <<1>>, <<2>>, <<3>> }:
                        FALSE)
                        \o SubSeq(<<1, 2, 3>>, 1, 1)), (-3))) EXCEPT
                        ![(-1 + <<1>>[1]) \div (<<1, 2, 3>>[1] % 1 * 1)] =
                          (1 \div 1 % <<1>>[1]) \div (-(<<1, "">>[1]))
                    ]}
                  ] }:
                  FALSE)))
                  >= (CASE IsFiniteSet({{ (Head((LET (*
                        @type: (({ field35: Set(Seq(Int)), field36: { field37: { field38: MODEL }, field39: Seq(Int), field40: Str, field41: <<Bool, MODEL, Str, Int, Int>>, field42: { field43: Bool }, field44: { field45: Bool } }, field46: Bool }) => { field31: { field30: Set(Str) }, field32: Bool, field33: <<Bool>>, field34: { field26: { field23: { field24: Int }, field25: Int }, field27: Seq({ field22: <<Str>> }), field28: Bool, field29: MODEL } });
                      *)
                      LocalOp48(parameter47) ==
                        [field31 |-> [field30 |-> { "1", "2", "3" }],
                          field32 |-> FALSE,
                          field33 |-> <<FALSE>>,
                          field34 |->
                            [field26 |->
                                [field23 |-> [field24 |-> 1], field25 |-> 1],
                              field27 |->
                                <<
                                  [field22 |-> <<"1">>], [field22 |-> <<"2">>], [field22 |->
                                      <<"3">>]
                                >>,
                              field28 |-> FALSE,
                              field29 |-> "default_OF_MODEL"]]
                      IN
                      [field31 |-> [field30 |-> { "1", "2", "3" }],
                        field32 |-> FALSE,
                        field33 |-> <<FALSE>>,
                        field34 |->
                          [field26 |->
                              [field23 |-> [field24 |-> 1], field25 |-> 1],
                            field27 |->
                              <<
                                [field22 |-> <<"1">>], [field22 |-> <<"2">>], [field22 |->
                                    <<"3">>]
                              >>,
                            field28 |-> FALSE,
                            field29 |-> "default_OF_MODEL"]])[
                        "field34"
                      ][
                        "field27"
                      ]))[
                        "field22"
                      ],
                      (Head(<<<<"1">>, <<"2">>, <<"3">>>>)),
                      <<"">>,
                      (CASE IF [
                          terminalArg49 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            [field47 |->
                                { "value1_OF_MODEL", "value2_OF_MODEL" }]
                        ]
                          \in (label50 ::
                            {[
                              terminalArg51 \in
                                { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                [field47 |->
                                    { "value1_OF_MODEL", "value2_OF_MODEL" }]
                            ]})
                        THEN ("" \in { "1", "2", "3" } => 1 < 1)
                          => Head((CASE FALSE -> <<TRUE, FALSE>>
                            [] OTHER -> <<TRUE, FALSE>>))
                        ELSE (label52 :: 0) > (1 % 1) + (1 % 1)
                          -> LET (*
                            @type: ((<<<<Str>>, Str>>) => <<Str>>);
                          *)
                          LocalOp54(parameter53) ==
                            <<<<"1">>, <<"2">>, <<"3">>>>[1]
                          IN
                          <<"">>
                        [] OTHER -> <<"">>),
                      <<"">>,
                      <<"">>,
                      <<"">> }})
                      -> <<1>>)[
                    1
                  ]
              THEN { {<<[ indexedArg55 \in {1} |-> <<<<1, TRUE, TRUE>>>> ]>>},
                {<<[ indexedArg56 \in {2} |-> <<<<2, FALSE, FALSE>>>> ]>>},
                {<<[ indexedArg57 \in {3} |-> <<<<3, TRUE, TRUE>>>> ]>>} }
              ELSE { {<<[ indexedArg58 \in {1} |-> <<<<1, TRUE, TRUE>>>> ]>>},
                {<<[ indexedArg59 \in {2} |-> <<<<2, FALSE, FALSE>>>> ]>>},
                {<<[ indexedArg60 \in {3} |-> <<<<3, TRUE, TRUE>>>> ]>>} }):
                FALSE)[
                1
              ][
                1
              ][
                1
              ][
                2
              ]
                <=> FALSE
                -> <<"value1_OF_MODEL", "value2_OF_MODEL">>))[
            1
          ]
        IN
        LET (*@type: (() => Str); *) LocalOp61 == "" IN "default_OF_MODEL"
      IN
      LET (*@type: (() => Seq(Int)); *) LocalOp62 == <<1, 2, 3>> IN
      LET (*@type: (() => Seq(Int)); *) LocalOp63 == <<1, 2, 3>> IN <<1, 2, 3>>)))
        > 1
      THEN <<
        <<[ indexedArg64 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ]>>, <<
          [ indexedArg65 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ]
        >>
      >>
      ELSE <<
        <<[ indexedArg66 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ]>>, <<
          [ indexedArg67 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ]
        >>
      >>)[
        1
      ]))
    ]
  IN
  ""

(*
  @type: ((((Seq(Seq(MODEL))) => Set({ field48: Bool }))) => (Seq(Int) -> (Int -> <<Bool, Bool, MODEL, Bool>>)));
*)
Op69(parameter68(_)) ==
  [
    terminalArg70 \in { <<1>>, <<2>>, <<3>> } |->
      [
        terminalArg71 \in { 1, 2, 3 } |->
          <<FALSE, FALSE, "default_OF_MODEL", FALSE>>
      ]
  ]

(*
  @type: (() => Bool);
*)
Act218 ==
  var0'
    = <<
      [field0 |-> { "1", "2", "3" },
        field1 |-> <<"default_OF_MODEL">>,
        field2 |-> <<"1", "2", "3">>], "default_OF_MODEL", "", 1, { [field3 |->
            TRUE,
          field4 |-> "1"],
        [field3 |-> FALSE, field4 |-> "2"],
        [field3 |-> TRUE, field4 |-> "3"] }
    >>

(*
  @type: (() => Bool);
*)
Act219 ==
  var0'
    = <<
      [field0 |-> { "1", "2", "3" },
        field1 |-> <<"default_OF_MODEL">>,
        field2 |-> <<"1", "2", "3">>], "default_OF_MODEL", "", 1, { [field3 |->
            TRUE,
          field4 |-> "1"],
        [field3 |-> FALSE, field4 |-> "2"],
        [field3 |-> TRUE, field4 |-> "3"] }
    >>

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (CASE IsFiniteSet({(CASE CHOOSE bound220 \in BOOLEAN: bound220
            -> CASE (IF Head((LET (*
                  @type: (() => Seq(Seq(Bool)));
                *)
                LocalOp221 ==
                  Append((label222 ::
                    (Append((SubSeq((label223 ::
                      ((LET (*
                        @type: (() => Seq(Seq({ field108: Seq(Seq(Bool)) })));
                      *)
                      LocalOp224 ==
                        CASE (IF 1
                            >= Len((label225 ::
                              (IF [
                                terminalArg226 \in { TRUE, FALSE } |->
                                  FALSE
                              ][
                                (1 > 1)
                              ]
                              THEN IF { 1, 2, 3 } \subseteq { 1, 2, 3 }
                              THEN <<
                                { TRUE, FALSE }, { "1", "2", "3" }, "default_OF_MODEL",
                                [
                                  terminalArg227 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    <<
                                      <<
                                        [field109 |-> "1"], [field109 |-> "2"], [field109 |->
                                            "3"]
                                      >>
                                    >>
                                ]
                              >>[
                                4
                              ]
                              ELSE [
                                [
                                  [
                                    terminalArg228 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<
                                        <<
                                          [field109 |-> "1"], [field109 |-> "2"],
                                          [field109 |-> "3"]
                                        >>
                                      >>
                                  ] EXCEPT
                                    !["default_OF_MODEL"] =
                                      <<
                                        <<
                                          [field109 |-> "1"], [field109 |-> "2"],
                                          [field109 |-> "3"]
                                        >>
                                      >>
                                ] EXCEPT
                                  !["default_OF_MODEL"] =
                                    <<
                                      <<
                                        [field109 |-> "1"], [field109 |-> "2"], [field109 |->
                                            "3"]
                                      >>
                                    >>
                              ]
                              ELSE [
                                arg229 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" }
                                    \ { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  IF FALSE
                                  THEN <<
                                    <<
                                      [field109 |-> "1"], [field109 |-> "2"], [field109 |->
                                          "3"]
                                    >>
                                  >>
                                  ELSE <<
                                    <<
                                      [field109 |-> "1"], [field109 |-> "2"], [field109 |->
                                          "3"]
                                    >>
                                  >>
                              ])[
                                "model230_OF_MODEL"
                              ][
                                1
                              ]))
                          THEN <<<<1, FALSE>>, "">>[1]
                          ELSE IF Head((CASE CHOOSE bound231 \in {
                              (IF (CHOOSE bound234 \in { <<<<1>>>>,
                                <<<<2>>>>,
                                <<<<3>>>> }:
                                FALSE)
                                = <<<<1, 2, 3>>>>
                              THEN ~FALSE
                                <=> { <<{<<"1">>}>>,
                                  <<{<<"2">>}>>,
                                  <<{<<"3">>}>> }
                                  \subseteq { <<{<<"1">>}>>,
                                    <<{<<"2">>}>>,
                                    <<{<<"3">>}>> }
                              ELSE FALSE):
                                mapped232 \in
                                  Head(<<
                                    <<
                                      <<
                                        {[field110 |-> "value1_OF_MODEL",
                                          field111 |->
                                            <<
                                              1, <<TRUE>>, [field112 |-> "1",
                                                field113 |-> "1"], {"1"}, 1
                                            >>,
                                          field114 |-> 1,
                                          field115 |->
                                            [field116 |-> <<"1", TRUE, "1">>]]},
                                        {[field110 |-> "value2_OF_MODEL",
                                          field111 |->
                                            <<
                                              2, <<FALSE>>, [field112 |-> "2",
                                                field113 |-> "2"], {"2"}, 2
                                            >>,
                                          field114 |-> 2,
                                          field115 |->
                                            [field116 |-> <<"2", FALSE, "2">>]]},
                                        {[field110 |-> "value3_OF_MODEL",
                                          field111 |->
                                            <<
                                              3, <<TRUE>>, [field112 |-> "3",
                                                field113 |-> "3"], {"3"}, 3
                                            >>,
                                          field114 |-> 3,
                                          field115 |->
                                            [field116 |-> <<"3", TRUE, "3">>]]}
                                      >>, [
                                        terminalArg233 \in { 1, 2, 3 } |->
                                          <<
                                            "default_OF_MODEL", "default_OF_MODEL",
                                            1
                                          >>
                                      ]
                                    >>
                                  >>[
                                    1
                                  ][
                                    1
                                  ])
                            }:
                              <<[ terminalArg235 \in { "1", "2", "3" } |-> 1 ]>>[
                                1
                              ][
                                ""
                              ]
                                - ((1 + 1) - 1 ^ 1)
                                /= 1
                              -> <<<<TRUE>>, <<FALSE>>>>[46341]
                            [] (CHOOSE bound236 \in DOMAIN Head(<<
                              <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                            >>):
                              FALSE)
                              < [field117 |-> 1,
                                field118 |->
                                  <<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>][
                                "field117"
                              ]
                              -> IF ~((CHOOSE bound237 \in Head(<<
                                {<<TRUE, TRUE, <<"1">>>>}, {<<
                                  FALSE, FALSE, <<"2">>
                                >>}, {<<TRUE, TRUE, <<"3">>>>}
                              >>):
                                label238(bound237) :: FALSE)[
                                1
                              ])
                              THEN LET (*
                                @type: (() => Seq(Bool));
                              *)
                              LocalOp239 ==
                                CHOOSE bound240 \in { <<TRUE, FALSE>>,
                                  (LET (*
                                    @type: (() => Bool);
                                  *)
                                  LocalOp241 == FALSE
                                  IN
                                  <<TRUE, FALSE>>),
                                  (Tail(<<TRUE, FALSE>>)),
                                  (label242 :: <<TRUE, FALSE>>),
                                  (LET (*
                                    @type: (() => <<(Bool -> Seq(Int)), Set(MODEL), Str>>);
                                  *)
                                  LocalOp243 ==
                                    <<
                                      [
                                        terminalArg244 \in { TRUE, FALSE } |->
                                          <<1, 2, 3>>
                                      ], { "value1_OF_MODEL", "value2_OF_MODEL" },
                                      ""
                                    >>
                                  IN
                                  LET (*
                                    @type: (() => MODEL);
                                  *)
                                  LocalOp245 == "default_OF_MODEL"
                                  IN
                                  <<TRUE, FALSE>>),
                                  (<<TRUE, FALSE>> \o <<TRUE, FALSE>>) }:
                                  CASE FALSE\/ FALSE\/ FALSE\/ FALSE -> TRUE
                                    [] OTHER -> FALSE
                              IN
                              LET (*
                                @type: (() => { field119: Str });
                              *)
                              LocalOp246 ==
                                (Head((Tail(<<
                                  [field120 |-> [field119 |-> "1"],
                                    field121 |-> <<<<"1">>, TRUE>>], [field120 |->
                                      [field119 |-> "2"],
                                    field121 |-> <<<<"2">>, FALSE>>], [field120 |->
                                      [field119 |-> "3"],
                                    field121 |-> <<<<"3">>, TRUE>>]
                                >>))))[
                                  "field120"
                                ]
                              IN
                              LET (*
                                @type: ((Int) => Set({ field122: <<Int>> }));
                              *)
                              LocalOp248(parameter247) ==
                                {
                                  filtered249 \in
                                    {(LET (*
                                      @type: ((Set(<<Bool>>)) => MODEL);
                                    *)
                                    LocalOp251(parameter250) ==
                                      "default_OF_MODEL"
                                    IN
                                    [field122 |-> <<parameter247>>])}:
                                    \A q252 \in { FALSE,
                                      FALSE,
                                      FALSE,
                                      FALSE,
                                      FALSE,
                                      FALSE }:
                                      q252 \/ FALSE
                                }
                              IN
                              (IF FALSE \/ FALSE
                              THEN SubSeq(<<<<TRUE>>, <<FALSE>>>>, 1, 1)
                              ELSE <<<<TRUE>>, <<FALSE>>>>)[
                                (Len([field123 |->
                                    <<
                                      [
                                        indexedArg253 \in {<<TRUE>>} |->
                                          <<"value1_OF_MODEL">>
                                      ], [
                                        indexedArg254 \in {<<FALSE>>} |->
                                          <<"value2_OF_MODEL">>
                                      ]
                                    >>,
                                  field124 |-> "default_OF_MODEL",
                                  field125 |-> { <<1>>, <<2>>, <<3>> }][
                                  "field123"
                                ]))
                              ]
                              ELSE (LET (*
                                @type: ((Bool) => Seq(Seq(Bool)));
                              *)
                              LocalOp256(parameter255) ==
                                IF LET (*
                                  @type: ((Set(Set(Int))) => { field126: <<MODEL, (Int -> Bool)>>, field127: (Int -> Bool), field128: Seq(Set(Bool)), field129: Set(Seq(Str)), field130: (Set(MODEL) -> Set(Bool)) });
                                *)
                                LocalOp258(parameter257) ==
                                  [field126 |->
                                      <<
                                        "default_OF_MODEL", [
                                          terminalArg259 \in { 1, 2, 3 } |->
                                            parameter255
                                        ]
                                      >>,
                                    field127 |->
                                      [
                                        terminalArg260 \in { 1, 2, 3 } |->
                                          FALSE
                                      ],
                                    field128 |-> <<{TRUE}, {FALSE}>>,
                                    field129 |-> { <<"1">>, <<"2">>, <<"3">> },
                                    field130 |->
                                      [
                                        terminalArg261 \in
                                          { {"value1_OF_MODEL"},
                                            {"value2_OF_MODEL"} } |->
                                          { TRUE, FALSE }
                                      ]]
                                IN
                                parameter255
                                THEN <<<<TRUE>>, <<FALSE>>>>
                                  \o <<<<TRUE>>, <<FALSE>>>>
                                ELSE LET (*
                                  @type: (() => (Bool -> MODEL));
                                *)
                                LocalOp262 ==
                                  [
                                    terminalArg263 \in { TRUE, FALSE } |->
                                      "default_OF_MODEL"
                                  ]
                                IN
                                LET (*
                                  @type: (({ field131: Bool, field132: { field133: Bool, field134: Int }, field135: Set(Seq(Str)), field136: Bool }, (Set(Bool) -> Bool), Bool, { field137: Bool }, { field138: Set(Seq(Str)) }) => <<Bool>>);
                                *)
                                LocalOp269(parameter264, parameter265, parameter266,
                                parameter267, parameter268) ==
                                  <<parameter266>>
                                IN
                                LET (*
                                  @type: (() => MODEL);
                                *)
                                LocalOp270 == "default_OF_MODEL"
                                IN
                                <<<<TRUE>>, <<FALSE>>>>
                              IN
                              <<
                                [field139 |-> <<TRUE, FALSE>>]["field139"], [
                                  terminalArg271 \in
                                    { {{[
                                        indexedArg272 \in {"value1_OF_MODEL"} |->
                                          1
                                      ]}},
                                      {{[
                                        indexedArg273 \in {"value2_OF_MODEL"} |->
                                          2
                                      ]}},
                                      {{[
                                        indexedArg274 \in {"value3_OF_MODEL"} |->
                                          3
                                      ]}} } |->
                                    <<TRUE, FALSE>>
                                ][
                                  { {[
                                      indexedArg275 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]},
                                    {[
                                      indexedArg276 \in {"value2_OF_MODEL"} |->
                                        2
                                    ]},
                                    {[
                                      indexedArg277 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]} }
                                ], [field142 |-> <<TRUE, FALSE>>,
                                  field143 |->
                                    <<
                                      [field140 |-> "value1_OF_MODEL",
                                        field141 |-> "value1_OF_MODEL"], [field140 |->
                                          "value2_OF_MODEL",
                                        field141 |-> "value2_OF_MODEL"]
                                    >>][
                                  "field142"
                                ], <<TRUE, FALSE>>
                              >>)[
                                1
                              ]))
                          THEN <<1, FALSE>>
                          ELSE <<1, FALSE>>)
                            \in { <<1, TRUE>>, <<2, FALSE>>, <<3, TRUE>> }
                            -> <<
                              <<[field108 |-> <<<<TRUE>>>>]>>, <<
                                [field108 |-> <<<<FALSE>>>>]
                              >>
                            >>
                          [] FALSE
                            -> <<
                              <<[field108 |-> <<<<TRUE>>>>]>>, <<
                                [field108 |-> <<<<FALSE>>>>]
                              >>
                            >>
                          [] FALSE
                            -> <<
                              <<[field108 |-> <<<<TRUE>>>>]>>, <<
                                [field108 |-> <<<<FALSE>>>>]
                              >>
                            >>
                          [] OTHER
                            -> <<
                              <<[field108 |-> <<<<TRUE>>>>]>>, <<
                                [field108 |-> <<<<FALSE>>>>]
                              >>
                            >>
                      IN
                      Tail(<<
                        <<[field108 |-> <<<<TRUE>>>>]>>, <<
                          [field108 |-> <<<<FALSE>>>>]
                        >>
                      >>)))), 1, 1))[
                      1
                    ], [field108 |-> <<<<TRUE>>, <<FALSE>>>>]))[
                      1
                    ])[
                    "field108"
                  ], <<TRUE, FALSE>>)
                    \o <<<<TRUE>>, <<FALSE>>>>
                IN
                <<<<TRUE>>, <<FALSE>>>>)[
                  1
                ])
                THEN FALSE
                ELSE FALSE)
                -> <<
                  {[ indexedArg278 \in {1} |-> "value1_OF_MODEL" ]}, {[
                    indexedArg279 \in {2} |->
                      "value2_OF_MODEL"
                  ]}, {[ indexedArg280 \in {3} |-> "value3_OF_MODEL" ]}
                >>
              [] FALSE
                -> <<
                  {[ indexedArg281 \in {1} |-> "value1_OF_MODEL" ]}, {[
                    indexedArg282 \in {2} |->
                      "value2_OF_MODEL"
                  ]}, {[ indexedArg283 \in {3} |-> "value3_OF_MODEL" ]}
                >>
          [] OTHER
            -> <<
              {[ indexedArg284 \in {1} |-> "value1_OF_MODEL" ]}, {[
                indexedArg285 \in {2} |->
                  "value2_OF_MODEL"
              ]}, {[ indexedArg286 \in {3} |-> "value3_OF_MODEL" ]}
            >>)})
          -> <<
            [field0 |-> { "1", "2", "3" },
              field1 |-> <<"default_OF_MODEL">>,
              field2 |-> <<"1", "2", "3">>], "default_OF_MODEL", "", 1, { [field3 |->
                  TRUE,
                field4 |-> "1"],
              [field3 |-> FALSE, field4 |-> "2"],
              [field3 |-> TRUE, field4 |-> "3"] }
          >>
        [] FALSE
          -> <<
            [field0 |-> { "1", "2", "3" },
              field1 |-> <<"default_OF_MODEL">>,
              field2 |-> <<"1", "2", "3">>], "default_OF_MODEL", "", 1, { [field3 |->
                  TRUE,
                field4 |-> "1"],
              [field3 |-> FALSE, field4 |-> "2"],
              [field3 |-> TRUE, field4 |-> "3"] }
          >>
        [] FALSE
          -> <<
            [field0 |-> { "1", "2", "3" },
              field1 |-> <<"default_OF_MODEL">>,
              field2 |-> <<"1", "2", "3">>], "default_OF_MODEL", "", 1, { [field3 |->
                  TRUE,
                field4 |-> "1"],
              [field3 |-> FALSE, field4 |-> "2"],
              [field3 |-> TRUE, field4 |-> "3"] }
          >>)
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in (CHOOSE bound287 \in {({
            (<<
              [field0 |-> { "1", "2", "3" },
                field1 |-> <<"default_OF_MODEL">>,
                field2 |-> <<"1", "2", "3">>], "default_OF_MODEL", "", 1, { [field3 |->
                    TRUE,
                  field4 |-> "1"],
                [field3 |-> FALSE, field4 |-> "2"],
                [field3 |-> TRUE, field4 |-> "3"] }
            >>):
              mapped288 \in
                (LET (*
                  @type: ((<<Set({ field144: Str }), Int, MODEL, { field145: <<Str, Bool, Int>> }, { field146: Str }>>, Seq(Set(Bool))) => Seq(Str));
                *)
                LocalOp291(parameter289, parameter290) ==
                  CHOOSE bound292 \in { (Append((Tail([
                      <<
                        [field0 |-> {"1"},
                          field1 |-> <<"value1_OF_MODEL">>,
                          field2 |-> <<"1">>], [field0 |-> {"2"},
                          field1 |-> <<"value2_OF_MODEL">>,
                          field2 |-> <<"2">>], [field0 |-> {"3"},
                          field1 |-> <<"value3_OF_MODEL">>,
                          field2 |-> <<"3">>]
                      >>[
                        (CHOOSE bound293 \in { (CHOOSE bound294 \in { (Head((label295 ::
                              (label296 :: <<>>)))),
                            [
                              [
                                (LET (*
                                  @type: (({ field148: ({ field149: MODEL, field150: MODEL } -> Int) }, Bool, Set(Seq(<<Int, Bool>>)), Str, Seq(<<MODEL, Bool, Str, (Bool -> Str)>>)) => Seq(Int));
                                *)
                                LocalOp302(parameter297, parameter298, parameter299,
                                parameter300, parameter301) ==
                                  <<<<1>>>>[1]
                                IN
                                LET (*
                                  @type: ((<<<<{ field151: Str }>>>>) => MODEL);
                                *)
                                LocalOp304(parameter303) ==
                                  [
                                    (IF (IF (label305 ::
                                      ((LET (*
                                        @type: (({ field152: Bool }, (Str -> Seq(Seq(MODEL))), Int, Str, Int) => (<<Set(Str)>> -> <<Seq(Str)>>));
                                      *)
                                      LocalOp311(parameter306, parameter307, parameter308,
                                      parameter309, parameter310) ==
                                        Head(<<
                                          [
                                            indexedArg312 \in {<<{"1"}>>} |->
                                              <<<<"1">>>>
                                          ]
                                        >>)
                                      IN
                                      Op3((LET (*
                                        @type: (() => (<<Set(Str)>> -> <<Seq(Str)>>));
                                      *)
                                      LocalOp313 ==
                                        CHOOSE bound314 \in {[
                                          indexedArg315 \in {<<{"1"}>>} |->
                                            <<<<"1">>>>
                                        ]}:
                                          FALSE
                                      IN
                                      LET (*
                                        @type: (() => { field153: Set(Int) });
                                      *)
                                      LocalOp316 ==
                                        LET (*
                                          @type: (() => { field153: Set(Int) });
                                        *)
                                        LocalOp317 == [field153 |-> {1}]
                                        IN
                                        LET (*
                                          @type: (() => (Seq(Set(Int)) -> (Int -> { field154: Bool, field155: Str })));
                                        *)
                                        LocalOp318 ==
                                          [
                                            terminalArg319 \in {<<{1}>>} |->
                                              [
                                                terminalArg320 \in {1} |->
                                                  [field154 |-> FALSE,
                                                    field155 |-> ""]
                                              ]
                                          ]
                                        IN
                                        LET (*
                                          @type: ((Int) => (Str -> Set({ field156: Bool })));
                                        *)
                                        LocalOp322(parameter321) ==
                                          [
                                            terminalArg323 \in {"1"} |->
                                              {[field156 |-> TRUE]}
                                          ]
                                        IN
                                        [field153 |-> {1}]
                                      IN
                                      LET (*
                                        @type: ((Str, ((Str, ((Str -> Str) -> Bool), <<{ field157: Bool }, <<Bool>>, (Bool -> Str)>>) => Int)) => Set(Seq(Bool)));
                                      *)
                                      LocalOp326(parameter324, parameter325(_, _,
                                      _)) ==
                                        { filtered327 \in {<<TRUE>>}: FALSE }
                                      IN
                                      LET (*
                                        @type: (((Seq(MODEL) -> (Bool -> Bool))) => (<<Set(Str)>> -> <<Seq(Str)>>));
                                      *)
                                      LocalOp329(parameter328) ==
                                        [
                                          [
                                            [
                                              terminalArg330 \in {<<{"1"}>>} |->
                                                <<<<"1">>>>
                                            ] EXCEPT
                                              ![<<{"1"}>>] = <<<<"1">>>>
                                          ] EXCEPT
                                            ![<<{"1"}>>] = <<<<"1">>>>
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => (<<Set(Str)>> -> <<Seq(Str)>>));
                                      *)
                                      LocalOp331 ==
                                        [
                                          [
                                            terminalArg332 \in {<<{"1"}>>} |->
                                              <<<<"1">>>>
                                          ] EXCEPT
                                            ![<<{"1"}>>] = <<<<"1">>>>
                                        ]
                                      IN
                                      LocalOp313), (Head((SubSeq(<<{1}>>, 1, 1))))))))
                                      \notin {(CHOOSE bound333 \in <<
                                        {TRUE}, [field158 |-> <<FALSE>>,
                                          field159 |->
                                            [ terminalArg334 \in {TRUE} |-> "" ],
                                          field160 |-> "",
                                          field161 |-> FALSE,
                                          field162 |-> <<1>>], {"1"}
                                      >>[
                                        3
                                      ]:
                                        FALSE)}
                                        \union {(IF FALSE
                                        THEN [field163 |-> "",
                                          field164 |-> <<1>>]
                                        ELSE [field163 |-> "",
                                          field164 |-> <<1>>])[
                                          "field163"
                                        ]}
                                    THEN (IF ~((FALSE/\ FALSE/\ FALSE/\ FALSE))
                                    THEN LET (*
                                      @type: (() => <<Str, Bool, Int>>);
                                    *)
                                    LocalOp335 ==
                                      label336 ::
                                        [ <<"", FALSE, 1>> EXCEPT ![3] = 1 ]
                                    IN
                                    LET (*
                                      @type: ((Bool, Str, Set(Int)) => (MODEL -> (Str -> Set(Str))));
                                    *)
                                    LocalOp340(parameter337, parameter338, parameter339) ==
                                      [
                                        <<
                                          "default_OF_MODEL", "default_OF_MODEL",
                                          "default_OF_MODEL", [
                                            terminalArg341 \in
                                              {"value1_OF_MODEL"} |->
                                              [
                                                terminalArg342 \in {"1"} |->
                                                  {"1"}
                                              ]
                                          ], <<
                                            [field165 |-> 1,
                                              field166 |-> "default_OF_MODEL"], <<
                                              parameter337
                                            >>
                                          >>
                                        >> EXCEPT
                                          ![3] = "default_OF_MODEL"
                                      ][
                                        4
                                      ]
                                    IN
                                    LET (*
                                      @type: ((Set((Str -> MODEL))) => <<Str, Bool, Int>>);
                                    *)
                                    LocalOp344(parameter343) ==
                                      LET (*
                                        @type: ((((Bool, Bool) => Bool)) => Str);
                                      *)
                                      LocalOp346(parameter345(_, _)) ==
                                        [
                                          terminalArg347 \in {"value1_OF_MODEL"} |->
                                            ""
                                        ][
                                          "default_OF_MODEL"
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => <<Set({ field167: Str, field168: Bool, field169: Int })>>);
                                      *)
                                      LocalOp348 ==
                                        LET (*
                                          @type: ((Str, Str, Set(MODEL)) => Seq(<<Int>>));
                                        *)
                                        LocalOp352(parameter349, parameter350, parameter351) ==
                                          <<<<1>>>>
                                        IN
                                        LET (*
                                          @type: (() => Seq(Bool));
                                        *)
                                        LocalOp353 == <<TRUE>>
                                        IN
                                        LET (*
                                          @type: ((Set(Str), { field170: Seq(Str), field171: Int }) => Set(Seq(<<Str, MODEL, Bool, MODEL>>)));
                                        *)
                                        LocalOp356(parameter354, parameter355) ==
                                          {<<
                                            <<
                                              "1", "value1_OF_MODEL", TRUE, "value1_OF_MODEL"
                                            >>
                                          >>}
                                        IN
                                        LET (*
                                          @type: ((({ field172: { field173: MODEL } } -> Set(Int))) => <<Set({ field167: Str, field168: Bool, field169: Int })>>);
                                        *)
                                        LocalOp358(parameter357) ==
                                          <<
                                            {[field167 |-> "1",
                                              field168 |-> TRUE,
                                              field169 |-> 1]}
                                          >>
                                        IN
                                        LET (*
                                          @type: (((Int -> { field174: { field175: MODEL }, field176: MODEL }), Int, <<{ field177: Seq(MODEL) }>>, Seq(Seq({ field178: Bool }))) => <<Set({ field167: Str, field168: Bool, field169: Int })>>);
                                        *)
                                        LocalOp363(parameter359, parameter360, parameter361,
                                        parameter362) ==
                                          <<
                                            {[field167 |-> "1",
                                              field168 |-> TRUE,
                                              field169 |-> 1]}
                                          >>
                                        IN
                                        LET (*
                                          @type: (() => <<Set({ field167: Str, field168: Bool, field169: Int })>>);
                                        *)
                                        LocalOp364 ==
                                          <<
                                            {[field167 |-> "1",
                                              field168 |-> TRUE,
                                              field169 |-> 1]}
                                          >>
                                        IN
                                        LET (*
                                          @type: (() => <<Set({ field167: Str, field168: Bool, field169: Int })>>);
                                        *)
                                        LocalOp365 ==
                                          <<
                                            {[field167 |-> "1",
                                              field168 |-> TRUE,
                                              field169 |-> 1]}
                                          >>
                                        IN
                                        LET (*
                                          @type: ((<<Seq((Str -> MODEL))>>) => <<{ field179: Bool }>>);
                                        *)
                                        LocalOp367(parameter366) ==
                                          <<[field179 |-> FALSE]>>
                                        IN
                                        <<
                                          {[field167 |-> "1",
                                            field168 |-> TRUE,
                                            field169 |-> 1]}
                                        >>
                                      IN
                                      LET (*
                                        @type: ((Str) => MODEL);
                                      *)
                                      LocalOp369(parameter368) ==
                                        CHOOSE bound370 \in {"value1_OF_MODEL"}:
                                          FALSE
                                      IN
                                      LET (*
                                        @type: (() => Seq((Seq(Str) -> (Str -> Str))));
                                      *)
                                      LocalOp371 ==
                                        IF FALSE
                                        THEN <<
                                          [
                                            indexedArg372 \in {<<"1">>} |->
                                              [
                                                indexedArg373 \in {"1"} |->
                                                  "1"
                                              ]
                                          ]
                                        >>
                                        ELSE <<
                                          [
                                            indexedArg374 \in {<<"1">>} |->
                                              [
                                                indexedArg375 \in {"1"} |->
                                                  "1"
                                              ]
                                          ]
                                        >>
                                      IN
                                      LET (*
                                        @type: ((Set(Str), Str) => <<Str, Bool, Int>>);
                                      *)
                                      LocalOp378(parameter376, parameter377) ==
                                        [field145 |-> <<parameter377, FALSE, 1>>][
                                          "field145"
                                        ]
                                      IN
                                      [field145 |-> <<"", FALSE, 1>>][
                                        "field145"
                                      ]
                                    IN
                                    label379 :: <<"", FALSE, 1>>
                                    ELSE label380 ::
                                      (label381 ::
                                        [field145 |-> <<"", FALSE, 1>>][
                                          "field145"
                                        ]))[
                                      2
                                    ]
                                    ELSE CHOOSE bound382 \in (CASE (IF FALSE
                                      THEN <<
                                        [field180 |->
                                            [ indexedArg383 \in {TRUE} |-> "1" ]]
                                      >>
                                      ELSE <<
                                        [field180 |->
                                            [ indexedArg384 \in {TRUE} |-> "1" ]]
                                      >>)
                                        = <<
                                          <<
                                            [field180 |->
                                                [
                                                  indexedArg385 \in {TRUE} |->
                                                    "1"
                                                ]]
                                          >>
                                        >>[
                                          1
                                        ]
                                        -> [
                                          (Append(parameter290, {TRUE})) EXCEPT
                                            ![IF FALSE THEN 1 ELSE 1] = {FALSE}
                                        ]
                                      [] 1 + 1 < (label386 :: 1)
                                        -> (LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp387 == 1
                                        IN
                                        LET (*
                                          @type: ((Seq(((Str -> Bool) -> Int)), Bool, MODEL, Str) => (MODEL -> Seq(Set(Bool))));
                                        *)
                                        LocalOp392(parameter388, parameter389, parameter390,
                                        parameter391) ==
                                          [
                                            terminalArg393 \in
                                              {"value1_OF_MODEL"} |->
                                              <<{TRUE}>>
                                          ]
                                        IN
                                        [
                                          terminalArg394 \in {"value1_OF_MODEL"} |->
                                            parameter290
                                        ])[
                                          (IF FALSE
                                          THEN "default_OF_MODEL"
                                          ELSE "default_OF_MODEL")
                                        ]
                                      [] LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp395 == 1 <= 1
                                      IN
                                      label396 :: FALSE
                                        -> IF label397 :: FALSE
                                        THEN label398 :: <<{TRUE}>>
                                        ELSE <<{TRUE}>>
                                      [] IF [
                                        terminalArg399 \in {"value1_OF_MODEL"} |->
                                          <<<<"default_OF_MODEL">>>>
                                      ]
                                        = [
                                          terminalArg400 \in {"value1_OF_MODEL"} |->
                                            <<<<"default_OF_MODEL">>>>
                                        ]
                                      THEN <<TRUE>>[1]
                                      ELSE <<TRUE>>[1]
                                        -> Tail(<<
                                          parameter290, {"value1_OF_MODEL"}
                                        >>[
                                          1
                                        ])
                                      [] \A q401 \in {""}:
                                        CHOOSE bound402 \in {TRUE}: FALSE
                                        -> CHOOSE bound403 \in label404 ::
                                          {<<{TRUE}>>}:
                                          label405(bound403) :: FALSE)[
                                      ((CHOOSE bound406 \in {1}:
                                        FALSE \/ FALSE \/ FALSE)
                                        + (IF Head(<<TRUE>>) THEN 1 ^ 1 ELSE 0))
                                    ]:
                                      CASE \A q407 \in {<<
                                          <<
                                            [
                                              indexedArg408 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ]
                                          >>
                                        >>[
                                          1
                                        ]}:
                                          IsFiniteSet({{{TRUE}}})
                                          -> CHOOSE bound409 \in DOMAIN ([
                                            terminalArg410 \in {TRUE} |->
                                              ""
                                          ]):
                                            bound409
                                        [] FALSE -> bound382
                                        [] FALSE -> bound382
                                        [] FALSE -> bound382
                                        [] OTHER -> FALSE)
                                      <=> FALSE
                                    THEN [
                                      terminalArg411 \in {TRUE} |->
                                        "default_OF_MODEL"
                                    ]
                                    ELSE [
                                      terminalArg412 \in {TRUE} |->
                                        "default_OF_MODEL"
                                    ]) EXCEPT
                                      ![FALSE] = "default_OF_MODEL"
                                  ][
                                    FALSE
                                  ]
                                IN
                                LET (*
                                  @type: (((MODEL -> Str)) => Str);
                                *)
                                LocalOp414(parameter413) == ""
                                IN
                                [field147 |-> 1]) EXCEPT
                                  !["field147"] = 1
                              ] EXCEPT
                                !["field147"] = 1
                            ],
                            [field147 |-> 1] }:
                            FALSE),
                          [field147 |-> 1],
                          [field147 |-> 1],
                          [field147 |-> 1],
                          [field147 |-> 1],
                          [field147 |-> 1],
                          [field147 |-> 1] }:
                          FALSE)[
                          "field147"
                        ]
                      ] EXCEPT
                        !["field1"] = <<"default_OF_MODEL">>
                    ][
                      "field2"
                    ])), "")),
                    <<"1", "2", "3">>,
                    <<"1", "2", "3">> }
                    \union { <<"1">>, <<"2">>, <<"3">> }:
                    FALSE
                IN
                LET (*
                  @type: (() => Set(Set(Bool)));
                *)
                LocalOp415 == { {TRUE}, {FALSE} }
                IN
                LET (*
                  @type: (() => Set(Set(Bool)));
                *)
                LocalOp416 == { {TRUE}, {FALSE} }
                IN
                LET (*
                  @type: (((({ field181: Str, field182: { field183: Str, field184: Int, field185: Bool }, field186: Seq(Bool) }, Str, Str) => Int), Str) => Set(Set(Bool)));
                *)
                LocalOp419(parameter417(_, _, _), parameter418) ==
                  { {TRUE}, {FALSE} }
                IN
                LET (*
                  @type: ((Seq({ field187: (Str -> Int) })) => Int);
                *)
                LocalOp421(parameter420) == 1
                IN
                LET (*
                  @type: (({ field188: { field189: Str }, field190: { field191: Seq(Int), field192: (Str -> Int), field193: MODEL, field194: Set(Str) } }, Bool) => (Str -> Bool));
                *)
                LocalOp424(parameter422, parameter423) ==
                  [ terminalArg425 \in { "1", "2", "3" } |-> parameter423 ]
                IN
                LET (*
                  @type: (() => Set((Bool -> MODEL)));
                *)
                LocalOp426 ==
                  { [ indexedArg427 \in {TRUE} |-> "value1_OF_MODEL" ],
                    [ indexedArg428 \in {FALSE} |-> "value2_OF_MODEL" ] }
                IN
                LET (*
                  @type: (() => MODEL);
                *)
                LocalOp429 == "default_OF_MODEL"
                IN
                { {TRUE}, {FALSE} })
          }
            \ { <<
                [field0 |-> {"1"},
                  field1 |-> <<"value1_OF_MODEL">>,
                  field2 |-> <<"1">>], "value1_OF_MODEL", "1", 1, {[field3 |->
                    TRUE,
                  field4 |-> "1"]}
              >>,
              <<
                [field0 |-> {"2"},
                  field1 |-> <<"value2_OF_MODEL">>,
                  field2 |-> <<"2">>], "value2_OF_MODEL", "2", 2, {[field3 |->
                    FALSE,
                  field4 |-> "2"]}
              >>,
              <<
                [field0 |-> {"3"},
                  field1 |-> <<"value3_OF_MODEL">>,
                  field2 |-> <<"3">>], "value3_OF_MODEL", "3", 3, {[field3 |->
                    TRUE,
                  field4 |-> "3"]}
              >> })}:
            FALSE)
        /\ step' = step + 1
        /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  LET (*
    @type: (() => Bool);
  *)
  LocalOp72 ==
    (LET (*
      @type: (() => Seq(<<Int>>));
    *)
    LocalOp73 ==
      (LET (*
        @type: ((<<<<Bool>>, (Int -> Set(Bool)), Set(Str), Seq(Str), MODEL, Set(MODEL), MODEL>>, MODEL, Set(<<(Int -> Bool), Int, Set(MODEL), MODEL>>)) => <<Seq(<<Int>>)>>);
      *)
      LocalOp77(parameter74, parameter75, parameter76) ==
        (LET (*
          @type: (() => (MODEL -> Str));
        *)
        LocalOp78 ==
          (LET (*
            @type: ((Int, MODEL, (Seq(<<Bool, Int, Str>>) -> Int)) => (Set(Str) -> <<(MODEL -> Str)>>));
          *)
          LocalOp82(parameter79, parameter80, parameter81) ==
            LET (*
              @type: (() => (Set(Str) -> <<(MODEL -> Str)>>));
            *)
            LocalOp83 ==
              (CASE CASE CHOOSE bound84 \in { (CASE IsFiniteSet({ (Head((Tail((Append(<<
                          [
                            indexedArg85 \in {"value1_OF_MODEL"} |->
                              <<
                                <<
                                  [
                                    indexedArg86 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]
                                >>
                              >>
                          ]
                        >>, [
                          (CHOOSE bound87 \in [
                            <<
                              {[
                                indexedArg88 \in {"value1_OF_MODEL"} |->
                                  <<
                                    <<
                                      [
                                        indexedArg89 \in {"value1_OF_MODEL"} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>
                                  >>
                              ]}
                            >> EXCEPT
                              ![<<1>>[parameter79]] =
                                {[
                                  terminalArg90 \in {"value1_OF_MODEL"} |->
                                    <<
                                      <<
                                        [
                                          terminalArg91 \in {"value1_OF_MODEL"} |->
                                            parameter75
                                        ]
                                      >>
                                    >>
                                ]}
                          ][
                            (Head(<<<<{<<TRUE, "1">>}, 1>>>>))[2]
                          ]:
                            TRUE) EXCEPT
                            ![<<parameter75>>[1]] =
                              ((CHOOSE bound92 \in {<<
                                <<
                                  <<
                                    [
                                      indexedArg93 \in {"value1_OF_MODEL"} |->
                                        "value1_OF_MODEL"
                                    ]
                                  >>
                                >>
                              >>}:
                                \A q94 \in {{[field54 |-> 1]}}: FALSE)
                                \o SubSeq((<<
                                  <<
                                    <<
                                      [
                                        indexedArg95 \in {"value1_OF_MODEL"} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>
                                  >>
                                >>
                                  \o <<
                                    <<
                                      <<
                                        [
                                          indexedArg96 \in {"value1_OF_MODEL"} |->
                                            "value1_OF_MODEL"
                                        ]
                                      >>
                                    >>
                                  >>), step, (IF FALSE THEN step ELSE 1)))[
                                step
                              ]
                        ]))))))[
                          [
                            (Head(((CHOOSE bound97 \in {
                              filtered98 \in
                                {[
                                  terminalArg99 \in {"1"} |->
                                    <<<<"value1_OF_MODEL">>>>
                                ]}:
                                [ terminalArg100 \in {1} |-> FALSE ][
                                  parameter79
                                ]
                            }:
                              [
                                terminalArg101 \in
                                  {<<
                                    [
                                      indexedArg102 \in
                                        {[field55 |-> TRUE, field56 |-> "1"]} |->
                                        [field57 |-> 1]
                                    ], 1, TRUE
                                  >>} |->
                                  "default_OF_MODEL"
                              ][
                                <<
                                  [
                                    terminalArg103 \in
                                      {[field55 |-> TRUE, field56 |-> "1"]} |->
                                      [field57 |-> step]
                                  ], 1, FALSE
                                >>
                              ]
                                /= parameter75)[
                              <<>>[parameter79]
                            ]
                              \o <<<<>>>>))) EXCEPT
                              ![CASE ((LET (*
                                  @type: ((MODEL) => (Str -> { field59: Str, field60: (Int -> Bool), field61: Int }));
                                *)
                                LocalOp105(parameter104) ==
                                  label106 ::
                                    (IF FALSE
                                    THEN [
                                      terminalArg107 \in {"1"} |->
                                        [field59 |-> "",
                                          field60 |->
                                            [ terminalArg108 \in {1} |-> FALSE ],
                                          field61 |-> step]
                                    ]
                                    ELSE [
                                      terminalArg109 \in {"1"} |->
                                        [field59 |-> "",
                                          field60 |->
                                            [ terminalArg110 \in {1} |-> FALSE ],
                                          field61 |-> 1]
                                    ])
                                IN
                                Head((LET (*
                                  @type: ((<<{ field62: Set(Str) }, { field63: <<MODEL>> }>>) => Int);
                                *)
                                LocalOp112(parameter111) ==
                                  Len(<<"value1_OF_MODEL">>)
                                IN
                                LET (*
                                  @type: ((Str, { field64: { field65: MODEL }, field66: Str, field67: Int, field68: ({ field69: MODEL } -> (Bool -> Int)), field70: Seq(Str), field71: MODEL }, Set(Set(Seq(Bool))), Int, <<Int>>, ((Bool) => Set(<<MODEL>>))) => MODEL);
                                *)
                                LocalOp119(parameter113, parameter114, parameter115,
                                parameter116, parameter117, parameter118(_)) ==
                                  CHOOSE bound120 \in [field72 |-> parameter80,
                                    field73 |->
                                      <<
                                        <<TRUE>>, parameter75, "default_OF_MODEL"
                                      >>,
                                    field74 |-> {"value1_OF_MODEL"}][
                                    "field74"
                                  ]:
                                    [field75 |-> FALSE]["field75"]
                                IN
                                LET (*
                                  @type: ((((Int) => Set({ field76: MODEL }))) => MODEL);
                                *)
                                LocalOp122(parameter121(_)) ==
                                  <<<<"value1_OF_MODEL">>>>[parameter79][
                                    (Len(<<"value1_OF_MODEL">>))
                                  ]
                                IN
                                LET (*
                                  @type: ((Int, ({ field77: <<Bool, Str>>, field78: Str } -> Int)) => Seq(<<(Int -> Int)>>));
                                *)
                                LocalOp125(parameter123, parameter124) ==
                                  CASE FALSE => FALSE
                                      -> <<
                                        <<<<[ indexedArg126 \in {1} |-> 1 ]>>>>
                                      >>[
                                        1
                                      ]
                                    [] OTHER
                                      -> IF FALSE
                                      THEN <<
                                        <<[ indexedArg127 \in {1} |-> 1 ]>>
                                      >>
                                      ELSE <<
                                        <<[ indexedArg128 \in {1} |-> 1 ]>>
                                      >>
                                IN
                                LET (*
                                  @type: ((Bool, (Set(MODEL) -> Set(Int))) => { field79: <<Str, Str>>, field80: MODEL, field81: <<Seq(Bool), <<Str>>>>, field82: { field83: Int, field84: Bool, field85: Int, field86: (Str -> Int), field87: MODEL }, field88: Str, field89: Bool });
                                *)
                                LocalOp131(parameter129, parameter130) ==
                                  [field91 |->
                                      <<
                                        [field90 |-> <<"", "">>], [field79 |->
                                            <<"", "">>,
                                          field80 |-> parameter80,
                                          field81 |-> <<<<TRUE>>, <<"">>>>,
                                          field82 |->
                                            [field83 |-> step,
                                              field84 |-> parameter129,
                                              field85 |-> 1,
                                              field86 |->
                                                [
                                                  terminalArg132 \in {"1"} |->
                                                    parameter79
                                                ],
                                              field87 |-> parameter75],
                                          field88 |-> "",
                                          field89 |-> FALSE]
                                      >>,
                                    field92 |-> {{1}},
                                    field93 |-> step,
                                    field94 |-> <<1>>][
                                    "field91"
                                  ][
                                    2
                                  ]
                                IN
                                <<>>))))[
                                  (LET (*
                                    @type: (() => (Bool -> { field95: Seq(<<Int, MODEL, Int, { field58: (Bool -> Bool) }, Str, <<Str>>>>) }));
                                  *)
                                  LocalOp133 ==
                                    [
                                      terminalArg134 \in {TRUE} |->
                                        [field95 |->
                                            <<
                                              <<
                                                1, "value1_OF_MODEL", 1, [field58 |->
                                                    [
                                                      indexedArg135 \in {TRUE} |->
                                                        TRUE
                                                    ]], "1", <<"1">>
                                              >>
                                            >>]
                                    ]
                                  IN
                                  [
                                    terminalArg136 \in {TRUE} |->
                                      [field95 |->
                                          <<
                                            <<
                                              1, "value1_OF_MODEL", 1, [field58 |->
                                                  [
                                                    indexedArg137 \in {TRUE} |->
                                                      TRUE
                                                  ]], "1", <<"1">>
                                            >>
                                          >>]
                                  ])[
                                    (1 < parameter79)
                                  ][
                                    "field95"
                                  ][
                                    (LET (*
                                      @type: ((Set(Set({ field96: Str })), Str, Seq((<<MODEL, Str, Str, MODEL>> -> Seq(Str))), Set((MODEL -> (MODEL -> MODEL)))) => Bool);
                                    *)
                                    LocalOp142(parameter138, parameter139, parameter140,
                                    parameter141) ==
                                      \A q143 \in {"default_OF_MODEL"}:
                                        CASE FALSE -> FALSE
                                          [] FALSE -> FALSE
                                          [] FALSE -> FALSE
                                          [] FALSE -> FALSE
                                    IN
                                    LET (*
                                      @type: ((Int, Str, Bool) => Seq(Seq(<<Bool, Str>>)));
                                    *)
                                    LocalOp147(parameter144, parameter145, parameter146) ==
                                      Append(<<<<<<<<TRUE, "1">>>>>>>>[
                                        parameter144
                                      ], (IF parameter146
                                      THEN <<<<TRUE, "1">>>>
                                      ELSE <<<<TRUE, "1">>>>))
                                    IN
                                    256)
                                  ]
                                ]
                                  -> 4
                                [] (label148 ::
                                  (CHOOSE bound149 \in [
                                    [
                                      [
                                        terminalArg152 \in
                                          {[field99 |-> "value1_OF_MODEL"]} |->
                                          {[field97 |->
                                              [
                                                indexedArg153 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ],
                                            field98 |-> 1]}
                                      ] EXCEPT
                                        ![[field99 |-> parameter80]] =
                                          {[field97 |->
                                              [
                                                indexedArg150 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ],
                                            field98 |-> 1]}
                                    ] EXCEPT
                                      ![[field99 |-> parameter75]] =
                                        {[field97 |->
                                            [
                                              indexedArg151 \in
                                                {"value1_OF_MODEL"} |->
                                                TRUE
                                            ],
                                          field98 |-> 1]}
                                  ][
                                    [field99 |-> "default_OF_MODEL"]
                                  ]:
                                    [ arg154 \in {{TRUE}} |-> FALSE ][
                                      <<{TRUE}>>[1]
                                    ]))
                                  \notin [
                                    [
                                      [
                                        terminalArg157 \in
                                          {[ indexedArg158 \in {TRUE} |-> 1 ]} |->
                                          {[field97 |->
                                              [
                                                indexedArg159 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ],
                                            field98 |-> 1]}
                                      ] EXCEPT
                                        ![[
                                          terminalArg155 \in {TRUE} |->
                                            parameter79
                                        ]] =
                                          {[field97 |->
                                              [
                                                indexedArg156 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ],
                                            field98 |-> 1]}
                                    ] EXCEPT
                                      ![LET (*
                                        @type: ((((MODEL, Set({ field100: MODEL })) => { field101: Set(MODEL) }), Seq((Int -> <<Str>>)), MODEL, <<(Str -> Bool), <<Set(Bool)>>>>, { field102: MODEL }, Str, Str, Int) => Int);
                                      *)
                                      LocalOp168(parameter160(_, _), parameter161,
                                      parameter162, parameter163, parameter164, parameter165,
                                      parameter166, parameter167) ==
                                        1
                                      IN
                                      LET (*
                                        @type: (() => (Bool -> Int));
                                      *)
                                      LocalOp169 ==
                                        [ terminalArg170 \in {TRUE} |-> 1 ]
                                      IN
                                      LET (*
                                        @type: (() => (Bool -> Int));
                                      *)
                                      LocalOp171 ==
                                        [
                                          terminalArg172 \in {TRUE} |->
                                            parameter79
                                        ]
                                      IN
                                      [ terminalArg173 \in {TRUE} |-> step ]] =
                                        <<
                                          {[field97 |->
                                              [
                                                indexedArg174 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ],
                                            field98 |-> 1]}
                                        >>[
                                          1
                                        ]
                                  ][
                                    [
                                      (CASE FALSE
                                          -> [
                                            terminalArg175 \in {TRUE} |->
                                              parameter79
                                          ]
                                        [] FALSE
                                          -> [
                                            terminalArg176 \in {TRUE} |->
                                              step
                                          ]
                                        [] FALSE
                                          -> [ terminalArg177 \in {TRUE} |-> 1 ]
                                        [] FALSE
                                          -> [
                                            terminalArg178 \in {TRUE} |->
                                              parameter79
                                          ]) EXCEPT
                                        ![{"1"} \notin {{"1"}}] = step - 1
                                    ]
                                  ]
                                    \intersect ({<<
                                      {[ indexedArg179 \in {1} |-> "1" ]}, [field97 |->
                                          [
                                            terminalArg180 \in
                                              {"value1_OF_MODEL"} |->
                                              FALSE
                                          ],
                                        field98 |-> parameter79]
                                    >>[
                                      2
                                    ]}
                                      \intersect ({[field97 |->
                                          [
                                            terminalArg181 \in
                                              {"value1_OF_MODEL"} |->
                                              FALSE
                                          ],
                                        field98 |-> step]}
                                        \union <<
                                          {[field97 |->
                                              [
                                                indexedArg182 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ],
                                            field98 |-> 1]}, <<parameter80>>
                                        >>[
                                          1
                                        ]))
                                  -> 1
                                [] OTHER -> parameter79] =
                                parameter75
                          ][
                            step
                          ]
                        ],
                        <<
                          <<
                            [
                              terminalArg183 \in {"value1_OF_MODEL"} |->
                                "default_OF_MODEL"
                            ]
                          >>
                        >>,
                        <<
                          <<
                            [
                              terminalArg184 \in {"value1_OF_MODEL"} |->
                                parameter80
                            ]
                          >>
                        >>,
                        <<
                          <<
                            [
                              terminalArg185 \in {"value1_OF_MODEL"} |->
                                parameter75
                            ]
                          >>
                        >>,
                        <<
                          <<
                            [
                              terminalArg186 \in {"value1_OF_MODEL"} |->
                                "default_OF_MODEL"
                            ]
                          >>
                        >> })
                        -> FALSE
                      [] FALSE -> FALSE),
                    FALSE,
                    FALSE,
                    FALSE,
                    FALSE,
                    FALSE,
                    FALSE }:
                    FALSE
                    -> FALSE
                  [] OTHER -> FALSE
                  -> [field51 |-> { 1, 2, 3 },
                    field52 |-> <<{ "1", "2", "3" }, "", FALSE>>,
                    field53 |->
                      <<
                        [field49 |-> <<1, <<TRUE, FALSE>>, "">>,
                          field50 |->
                            [
                              terminalArg187 \in { {"1"}, {"2"}, {"3"} } |->
                                <<
                                  [
                                    terminalArg188 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      ""
                                  ]
                                >>
                            ]]
                      >>]
                [] OTHER
                  -> [field51 |-> { 1, 2, 3 },
                    field52 |-> <<{ "1", "2", "3" }, "", FALSE>>,
                    field53 |->
                      <<
                        [field49 |-> <<parameter79, <<TRUE, FALSE>>, "">>,
                          field50 |->
                            [
                              terminalArg189 \in { {"1"}, {"2"}, {"3"} } |->
                                <<
                                  [
                                    terminalArg190 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      ""
                                  ]
                                >>
                            ]]
                      >>])[
                "field53"
              ][
                1
              ][
                "field50"
              ]
            IN
            [
              terminalArg191 \in { {"1"}, {"2"}, {"3"} } |->
                <<
                  [
                    terminalArg192 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      ""
                  ]
                >>
            ]
          IN
          LET (*
            @type: ((Bool) => Seq(Bool));
          *)
          LocalOp194(parameter193) == <<TRUE, FALSE>>
          IN
          LET (*
            @type: ((((Set(Set(Str)), Set(Bool), Bool) => Int)) => Bool);
          *)
          LocalOp196(parameter195(_, _, _)) == FALSE
          IN
          LET (*@type: (() => MODEL); *) LocalOp197 == parameter75 IN
          LET (*
            @type: ((MODEL, Str) => Set({ field103: { field104: Str, field105: Int } }));
          *)
          LocalOp200(parameter198, parameter199) ==
            { [field103 |-> [field104 |-> "1", field105 |-> 1]],
              [field103 |-> [field104 |-> "2", field105 |-> 2]],
              [field103 |-> [field104 |-> "3", field105 |-> 3]] }
          IN
          [
            terminalArg201 \in { {"1"}, {"2"}, {"3"} } |->
              <<
                [
                  terminalArg202 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                    ""
                ]
              >>
          ])[
            { "1", "2", "3" }
          ][
            1
          ]
        IN
        <<
          { "1", "2", "3" }, <<
            <<<<<<1>>, <<2>>, <<3>>>>>>, <<{"1"}, {"2"}, {"3"}>>
          >>, 1
        >>)[
          2
        ][
          1
        ]
      IN
      <<<<<<1>>, <<2>>, <<3>>>>>>)[
        1
      ]
    IN
    Head(<<<<1>>, <<2>>, <<3>>>>))
      \notin { <<1>>, <<2>>, <<3>> }
  IN
  LET (*
    @type: ((Seq(Bool), (Seq(Str) -> (Str -> Int))) => Str);
  *)
  LocalOp205(parameter203, parameter204) == ""
  IN
  LET (*
    @type: ((Bool, Int, Int, Seq(Str), MODEL, Bool) => { field106: ({ field107: Bool } -> <<Int, Str>>) });
  *)
  LocalOp212(parameter206, parameter207, parameter208, parameter209, parameter210,
  parameter211) ==
    [field106 |->
        [
          terminalArg213 \in { [field107 |-> TRUE], [field107 |-> FALSE] } |->
            <<step, "">>
        ]]
  IN
  LET (*@type: (() => Int); *) LocalOp214 == 1 IN
  LET (*
    @type: ((Seq(MODEL), MODEL) => Bool);
  *)
  LocalOp217(parameter215, parameter216) == FALSE
  IN
  FALSE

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
