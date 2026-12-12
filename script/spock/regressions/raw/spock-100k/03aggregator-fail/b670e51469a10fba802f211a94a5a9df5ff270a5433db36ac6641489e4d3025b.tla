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
  @type: (() => Bool);
*)
Act5 ==
  var0'
    \in { (CASE (CASE Head((Append((Head((IF label6 ::
            (CHOOSE bound7 \in CASE [
                [
                  terminalArg152 \in
                    { <<<<[ indexedArg153 \in {TRUE} |-> "1" ]>>, "1">>,
                      <<<<[ indexedArg154 \in {FALSE} |-> "2" ]>>, "2">>,
                      <<<<[ indexedArg155 \in {TRUE} |-> "3" ]>>, "3">> } |->
                    FALSE
                ] EXCEPT
                  ![[
                    (label8 ::
                      [
                        (label9 ::
                          (CHOOSE bound10 \in { (SubSeq((CASE Head(<<>>)
                                -> (label11 ::
                                  (CASE 1 > 1
                                      -> CASE FALSE
                                          -> <<
                                            [field4 |->
                                                <<
                                                  <<
                                                    <<
                                                      <<
                                                        <<"1">>, <<
                                                          <<
                                                            [
                                                              indexedArg12 \in
                                                                {TRUE} |->
                                                                "1"
                                                            ]
                                                          >>, "1"
                                                        >>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<"2">>, <<
                                                          <<
                                                            [
                                                              indexedArg13 \in
                                                                {FALSE} |->
                                                                "2"
                                                            ]
                                                          >>, "2"
                                                        >>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<"3">>, <<
                                                          <<
                                                            [
                                                              indexedArg14 \in
                                                                {TRUE} |->
                                                                "3"
                                                            ]
                                                          >>, "3"
                                                        >>
                                                      >>
                                                    >>
                                                  >>, FALSE
                                                >>]
                                          >>
                                    [] var0 /= ""
                                      -> <<
                                        <<
                                          [field4 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"1">>, <<
                                                        <<
                                                          [
                                                            indexedArg15 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]
                                                        >>, "1"
                                                      >>
                                                    >>
                                                  >>
                                                >>, TRUE
                                              >>]
                                        >>, <<
                                          [field4 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"2">>, <<
                                                        <<
                                                          [
                                                            indexedArg16 \in
                                                              {FALSE} |->
                                                              "2"
                                                          ]
                                                        >>, "2"
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >>]
                                        >>, <<
                                          [field4 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"3">>, <<
                                                        <<
                                                          [
                                                            indexedArg17 \in
                                                              {TRUE} |->
                                                              "3"
                                                          ]
                                                        >>, "3"
                                                      >>
                                                    >>
                                                  >>
                                                >>, TRUE
                                              >>]
                                        >>
                                      >>[
                                        1
                                      ]
                                    [] ~FALSE
                                      -> [
                                        terminalArg18 \in { "1", "2", "3" } |->
                                          <<
                                            [field4 |->
                                                <<
                                                  <<
                                                    <<
                                                      <<
                                                        <<"1">>, <<
                                                          <<
                                                            [
                                                              indexedArg19 \in
                                                                {TRUE} |->
                                                                "1"
                                                            ]
                                                          >>, "1"
                                                        >>
                                                      >>
                                                    >>
                                                  >>, FALSE
                                                >>]
                                          >>
                                      ][
                                        var0
                                      ]
                                    [] IsFiniteSet({ [field5 |->
                                          <<"value1_OF_MODEL">>,
                                        field6 |-> [field7 |-> 1],
                                        field8 |-> "1"],
                                      [field5 |-> <<"value2_OF_MODEL">>,
                                        field6 |-> [field7 |-> 2],
                                        field8 |-> "2"],
                                      [field5 |-> <<"value3_OF_MODEL">>,
                                        field6 |-> [field7 |-> 3],
                                        field8 |-> "3"] })
                                      -> [
                                        <<
                                          [field4 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"1">>, <<
                                                        <<
                                                          [
                                                            indexedArg20 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]
                                                        >>, "1"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"2">>, <<
                                                        <<
                                                          [
                                                            indexedArg21 \in
                                                              {FALSE} |->
                                                              "2"
                                                          ]
                                                        >>, "2"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"3">>, <<
                                                        <<
                                                          [
                                                            indexedArg22 \in
                                                              {TRUE} |->
                                                              "3"
                                                          ]
                                                        >>, "3"
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >>]
                                        >> EXCEPT
                                          ![1] =
                                            [field4 |->
                                                <<
                                                  <<
                                                    <<
                                                      <<
                                                        <<"1">>, <<
                                                          <<
                                                            [
                                                              indexedArg23 \in
                                                                {TRUE} |->
                                                                "1"
                                                            ]
                                                          >>, "1"
                                                        >>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<"2">>, <<
                                                          <<
                                                            [
                                                              indexedArg24 \in
                                                                {FALSE} |->
                                                                "2"
                                                            ]
                                                          >>, "2"
                                                        >>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<"3">>, <<
                                                          <<
                                                            [
                                                              indexedArg25 \in
                                                                {TRUE} |->
                                                                "3"
                                                            ]
                                                          >>, "3"
                                                        >>
                                                      >>
                                                    >>
                                                  >>, FALSE
                                                >>]
                                      ]
                                    [] OTHER
                                      -> IF FALSE
                                      THEN <<
                                        [field4 |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    <<"1">>, <<
                                                      <<
                                                        [
                                                          indexedArg26 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ]
                                                      >>, "1"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"2">>, <<
                                                      <<
                                                        [
                                                          indexedArg27 \in
                                                            {FALSE} |->
                                                            "2"
                                                        ]
                                                      >>, "2"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"3">>, <<
                                                      <<
                                                        [
                                                          indexedArg28 \in
                                                            {TRUE} |->
                                                            "3"
                                                        ]
                                                      >>, "3"
                                                    >>
                                                  >>
                                                >>
                                              >>, FALSE
                                            >>]
                                      >>
                                      ELSE <<
                                        [field4 |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    <<"1">>, <<
                                                      <<
                                                        [
                                                          indexedArg29 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ]
                                                      >>, "1"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"2">>, <<
                                                      <<
                                                        [
                                                          indexedArg30 \in
                                                            {FALSE} |->
                                                            "2"
                                                        ]
                                                      >>, "2"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"3">>, <<
                                                      <<
                                                        [
                                                          indexedArg31 \in
                                                            {TRUE} |->
                                                            "3"
                                                        ]
                                                      >>, "3"
                                                    >>
                                                  >>
                                                >>
                                              >>, FALSE
                                            >>]
                                      >>)[
                                    1
                                  ])[
                                  "field4"
                                ]
                              [] {}
                                \subseteq {(CHOOSE bound32 \in { (Append(<<
                                    {[field9 |-> 1]}
                                  >>, {[field9 |-> 1]})),
                                  <<<<{[field9 |-> 1]}>>>>[1],
                                  <<{[field9 |-> 1]}>> }:
                                  (FALSE \/ FALSE \/ FALSE))}
                                -> (Head((label33 ::
                                  <<
                                    [field10 |->
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"1">>, <<
                                                  <<
                                                    [
                                                      indexedArg34 \in {TRUE} |->
                                                        "1"
                                                    ]
                                                  >>, "1"
                                                >>
                                              >>
                                            >>
                                          >>, TRUE
                                        >>], [field10 |->
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"2">>, <<
                                                  <<
                                                    [
                                                      indexedArg35 \in {FALSE} |->
                                                        "2"
                                                    ]
                                                  >>, "2"
                                                >>
                                              >>
                                            >>
                                          >>, FALSE
                                        >>], [field10 |->
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"3">>, <<
                                                  <<
                                                    [
                                                      indexedArg36 \in {TRUE} |->
                                                        "3"
                                                    ]
                                                  >>, "3"
                                                >>
                                              >>
                                            >>
                                          >>, TRUE
                                        >>]
                                  >>)))[
                                  "field10"
                                ]
                              [] IsFiniteSet((IF LET (*
                                @type: ((MODEL) => Bool);
                              *)
                              LocalOp38(parameter37) ==
                                [field15 |->
                                    [
                                      terminalArg39 \in { 1, 2, 3 } |->
                                        [field11 |-> parameter37,
                                          field12 |-> FALSE,
                                          field13 |-> "",
                                          field14 |-> var0]
                                    ],
                                  field16 |-> 1,
                                  field17 |-> 1,
                                  field18 |->
                                    { [
                                        indexedArg40 \in {"value1_OF_MODEL"} |->
                                          1
                                      ],
                                      [
                                        indexedArg41 \in {"value2_OF_MODEL"} |->
                                          2
                                      ],
                                      [
                                        indexedArg42 \in {"value3_OF_MODEL"} |->
                                          3
                                      ] }][
                                  "field16"
                                ]
                                  >= (CASE FALSE -> 1 [] OTHER -> 1)
                              IN
                              LET (*
                                @type: ((Int, (({ field19: MODEL }) => Seq(MODEL))) => Bool);
                              *)
                              LocalOp45(parameter43, parameter44(_)) ==
                                IF FALSE \notin { TRUE, FALSE }
                                THEN LocalOp38("default_OF_MODEL")
                                ELSE CHOOSE bound46 \in { TRUE, FALSE }: bound46
                              IN
                              LET (*
                                @type: ((Int, Int, <<Bool>>) => Set(Set((Bool -> Bool))));
                              *)
                              LocalOp50(parameter47, parameter48, parameter49) ==
                                { (IF FALSE
                                  THEN {[ indexedArg51 \in {TRUE} |-> TRUE ]}
                                  ELSE {[ indexedArg52 \in {TRUE} |-> TRUE ]}),
                                  {
                                    ([ terminalArg54 \in {TRUE} |-> FALSE ]):
                                      mapped53 \in {"value1_OF_MODEL"}
                                  },
                                  {
                                    filtered55 \in
                                      {[ indexedArg56 \in {TRUE} |-> TRUE ]}:
                                      FALSE
                                  } }
                              IN
                              1 \div 1 > -1
                              THEN DOMAIN ([
                                <<
                                  FALSE, <<
                                    [field20 |->
                                        [
                                          terminalArg57 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            ""
                                        ],
                                      field21 |-> <<1, 2, 3>>]
                                  >>
                                >>[
                                  2
                                ] EXCEPT
                                  ![1] =
                                    CHOOSE bound58 \in { [field20 |->
                                          [
                                            indexedArg59 \in {"value1_OF_MODEL"} |->
                                              "1"
                                          ],
                                        field21 |-> <<1>>],
                                      [field20 |->
                                          [
                                            indexedArg60 \in {"value2_OF_MODEL"} |->
                                              "2"
                                          ],
                                        field21 |-> <<2>>],
                                      [field20 |->
                                          [
                                            indexedArg61 \in {"value3_OF_MODEL"} |->
                                              "3"
                                          ],
                                        field21 |-> <<3>>] }:
                                      FALSE
                              ])
                              ELSE { (-1 + 1 ^ 1),
                                (CASE 1 \notin {1}
                                    -> CHOOSE bound62 \in {1}: FALSE
                                  [] "default_OF_MODEL" /= "default_OF_MODEL"
                                    -> Len(<<
                                      <<
                                        "1", 1, "value1_OF_MODEL", "value1_OF_MODEL"
                                      >>
                                    >>)
                                  [] FALSE <=> FALSE -> 1 % 1
                                  [] \A q63 \in {<<[field22 |-> "1"]>>}: FALSE
                                    -> [ terminalArg64 \in {TRUE} |-> 1 ][FALSE]
                                  [] label65 :: FALSE
                                    -> CHOOSE bound66 \in {1}: FALSE
                                  [] OTHER -> 1 * 1),
                                1 }))
                                -> label67 ::
                                  (label68 ::
                                    (IF FALSE
                                    THEN <<
                                      <<
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"1">>, <<
                                                  <<
                                                    [
                                                      indexedArg69 \in {TRUE} |->
                                                        "1"
                                                    ]
                                                  >>, "1"
                                                >>
                                              >>
                                            >>
                                          >>, TRUE
                                        >>
                                      >>, <<
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"2">>, <<
                                                  <<
                                                    [
                                                      indexedArg70 \in {FALSE} |->
                                                        "2"
                                                    ]
                                                  >>, "2"
                                                >>
                                              >>
                                            >>
                                          >>, FALSE
                                        >>
                                      >>, <<
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"3">>, <<
                                                  <<
                                                    [
                                                      indexedArg71 \in {TRUE} |->
                                                        "3"
                                                    ]
                                                  >>, "3"
                                                >>
                                              >>
                                            >>
                                          >>, TRUE
                                        >>
                                      >>
                                    >>
                                    ELSE <<
                                      <<
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"1">>, <<
                                                  <<
                                                    [
                                                      indexedArg72 \in {TRUE} |->
                                                        "1"
                                                    ]
                                                  >>, "1"
                                                >>
                                              >>
                                            >>
                                          >>, TRUE
                                        >>
                                      >>, <<
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"2">>, <<
                                                  <<
                                                    [
                                                      indexedArg73 \in {FALSE} |->
                                                        "2"
                                                    ]
                                                  >>, "2"
                                                >>
                                              >>
                                            >>
                                          >>, FALSE
                                        >>
                                      >>, <<
                                        <<
                                          <<
                                            <<
                                              <<
                                                <<"3">>, <<
                                                  <<
                                                    [
                                                      indexedArg74 \in {TRUE} |->
                                                        "3"
                                                    ]
                                                  >>, "3"
                                                >>
                                              >>
                                            >>
                                          >>, TRUE
                                        >>
                                      >>
                                    >>)[
                                      (Len(<<
                                        <<
                                          <<TRUE>>, [field23 |-> {1},
                                            field24 |-> TRUE,
                                            field25 |-> TRUE,
                                            field26 |-> "value1_OF_MODEL"], <<
                                            1
                                          >>, "1"
                                        >>, <<
                                          <<FALSE>>, [field23 |-> {2},
                                            field24 |-> FALSE,
                                            field25 |-> FALSE,
                                            field26 |-> "value2_OF_MODEL"], <<
                                            2
                                          >>, "2"
                                        >>, <<
                                          <<TRUE>>, [field23 |-> {3},
                                            field24 |-> TRUE,
                                            field25 |-> TRUE,
                                            field26 |-> "value3_OF_MODEL"], <<
                                            3
                                          >>, "3"
                                        >>
                                      >>))
                                    ])[
                                    1
                                  ]
                              [] OTHER
                                -> CASE Head([field27 |-> <<TRUE, FALSE>>][
                                    "field27"
                                  ])
                                    -> (CASE CHOOSE bound75 \in { FALSE,
                                        FALSE,
                                        FALSE }:
                                        [
                                          terminalArg76 \in { 1, 2, 3 } |->
                                            FALSE
                                        ][
                                          1
                                        ]
                                        -> label77 ::
                                          (LET (*
                                            @type: (({ field31: Str, field32: MODEL, field33: Bool }, Str) => Set(Seq(Int)));
                                          *)
                                          LocalOp80(parameter78, parameter79) ==
                                            { <<1>>, <<2>>, <<3>> }
                                          IN
                                          LET (*
                                            @type: ((Set(Seq(Bool))) => { field34: Str });
                                          *)
                                          LocalOp82(parameter81) ==
                                            [field34 |-> var0]
                                          IN
                                          LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp83 == FALSE
                                          IN
                                          [field28 |->
                                              [
                                                terminalArg84 \in { 1, 2, 3 } |->
                                                  FALSE
                                              ],
                                            field29 |-> "",
                                            field30 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"1">>, <<
                                                        <<
                                                          [
                                                            indexedArg85 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]
                                                        >>, "1"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"2">>, <<
                                                        <<
                                                          [
                                                            indexedArg86 \in
                                                              {FALSE} |->
                                                              "2"
                                                          ]
                                                        >>, "2"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"3">>, <<
                                                        <<
                                                          [
                                                            indexedArg87 \in
                                                              {TRUE} |->
                                                              "3"
                                                          ]
                                                        >>, "3"
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >>])
                                      [] LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp88 == <<TRUE, FALSE>>[1]
                                      IN
                                      IsFiniteSet({ {[field35 |-> 1]},
                                        {[field35 |-> 2]},
                                        {[field35 |-> 3]} })
                                        -> IF FALSE
                                        THEN label89 ::
                                          [field28 |->
                                              [
                                                terminalArg90 \in { 1, 2, 3 } |->
                                                  FALSE
                                              ],
                                            field29 |-> var0,
                                            field30 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"1">>, <<
                                                        <<
                                                          [
                                                            indexedArg91 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]
                                                        >>, "1"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"2">>, <<
                                                        <<
                                                          [
                                                            indexedArg92 \in
                                                              {FALSE} |->
                                                              "2"
                                                          ]
                                                        >>, "2"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"3">>, <<
                                                        <<
                                                          [
                                                            indexedArg93 \in
                                                              {TRUE} |->
                                                              "3"
                                                          ]
                                                        >>, "3"
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >>]
                                        ELSE <<
                                          [field28 |->
                                              [ indexedArg94 \in {1} |-> TRUE ],
                                            field29 |-> "1",
                                            field30 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"1">>, <<
                                                        <<
                                                          [
                                                            indexedArg95 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]
                                                        >>, "1"
                                                      >>
                                                    >>
                                                  >>
                                                >>, TRUE
                                              >>], [field28 |->
                                              [ indexedArg96 \in {2} |-> FALSE ],
                                            field29 |-> "2",
                                            field30 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"2">>, <<
                                                        <<
                                                          [
                                                            indexedArg97 \in
                                                              {FALSE} |->
                                                              "2"
                                                          ]
                                                        >>, "2"
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >>], [field28 |->
                                              [ indexedArg98 \in {3} |-> TRUE ],
                                            field29 |-> "3",
                                            field30 |->
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"3">>, <<
                                                        <<
                                                          [
                                                            indexedArg99 \in
                                                              {TRUE} |->
                                                              "3"
                                                          ]
                                                        >>, "3"
                                                      >>
                                                    >>
                                                  >>
                                                >>, TRUE
                                              >>]
                                        >>[
                                          1
                                        ]
                                      [] (CHOOSE bound100 \in { "1", "2", "3" }:
                                        FALSE)
                                        \in {
                                          filtered101 \in { "1", "2", "3" }:
                                            FALSE
                                        }
                                        -> [field28 |->
                                            [
                                              [
                                                terminalArg102 \in { 1, 2, 3 } |->
                                                  FALSE
                                              ] EXCEPT
                                                ![1] = FALSE
                                            ],
                                          field29 |-> "z",
                                          field30 |->
                                            [
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<"1">>, <<
                                                        <<
                                                          [
                                                            indexedArg103 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]
                                                        >>, "1"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"2">>, <<
                                                        <<
                                                          [
                                                            indexedArg104 \in
                                                              {FALSE} |->
                                                              "2"
                                                          ]
                                                        >>, "2"
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<"3">>, <<
                                                        <<
                                                          [
                                                            indexedArg105 \in
                                                              {TRUE} |->
                                                              "3"
                                                          ]
                                                        >>, "3"
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >> EXCEPT
                                                ![1] =
                                                  <<
                                                    <<
                                                      <<
                                                        <<"1">>, <<
                                                          <<
                                                            [
                                                              indexedArg106 \in
                                                                {TRUE} |->
                                                                "1"
                                                            ]
                                                          >>, "1"
                                                        >>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<"2">>, <<
                                                          <<
                                                            [
                                                              indexedArg107 \in
                                                                {FALSE} |->
                                                                "2"
                                                            ]
                                                          >>, "2"
                                                        >>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<"3">>, <<
                                                          <<
                                                            [
                                                              indexedArg108 \in
                                                                {TRUE} |->
                                                                "3"
                                                            ]
                                                          >>, "3"
                                                        >>
                                                      >>
                                                    >>
                                                  >>
                                            ]]
                                      [] OTHER
                                        -> IF [
                                          terminalArg109 \in
                                            { <<
                                                [
                                                  indexedArg110 \in
                                                    {[
                                                      indexedArg111 \in {"1"} |->
                                                        "1"
                                                    ]} |->
                                                    <<"1">>
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg112 \in
                                                    {[
                                                      indexedArg113 \in {"2"} |->
                                                        "2"
                                                    ]} |->
                                                    <<"2">>
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg114 \in
                                                    {[
                                                      indexedArg115 \in {"3"} |->
                                                        "3"
                                                    ]} |->
                                                    <<"3">>
                                                ]
                                              >> } |->
                                            FALSE
                                        ][
                                          <<
                                            [
                                              terminalArg116 \in
                                                { [
                                                    indexedArg117 \in {"1"} |->
                                                      "1"
                                                  ],
                                                  [
                                                    indexedArg118 \in {"2"} |->
                                                      "2"
                                                  ],
                                                  [
                                                    indexedArg119 \in {"3"} |->
                                                      "3"
                                                  ] } |->
                                                <<"1">>
                                            ]
                                          >>
                                        ]
                                        THEN [field28 |->
                                            [
                                              terminalArg120 \in { 1, 2, 3 } |->
                                                FALSE
                                            ],
                                          field29 |-> "",
                                          field30 |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    <<"1">>, <<
                                                      <<
                                                        [
                                                          indexedArg121 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ]
                                                      >>, "1"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"2">>, <<
                                                      <<
                                                        [
                                                          indexedArg122 \in
                                                            {FALSE} |->
                                                            "2"
                                                        ]
                                                      >>, "2"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"3">>, <<
                                                      <<
                                                        [
                                                          indexedArg123 \in
                                                            {TRUE} |->
                                                            "3"
                                                        ]
                                                      >>, "3"
                                                    >>
                                                  >>
                                                >>
                                              >>, FALSE
                                            >>]
                                        ELSE [field28 |->
                                            [
                                              terminalArg124 \in { 1, 2, 3 } |->
                                                FALSE
                                            ],
                                          field29 |-> var0,
                                          field30 |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    <<"1">>, <<
                                                      <<
                                                        [
                                                          indexedArg125 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ]
                                                      >>, "1"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"2">>, <<
                                                      <<
                                                        [
                                                          indexedArg126 \in
                                                            {FALSE} |->
                                                            "2"
                                                        ]
                                                      >>, "2"
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<"3">>, <<
                                                      <<
                                                        [
                                                          indexedArg127 \in
                                                            {TRUE} |->
                                                            "3"
                                                        ]
                                                      >>, "3"
                                                    >>
                                                  >>
                                                >>
                                              >>, FALSE
                                            >>])[
                                      "field30"
                                    ]
                                  [] FALSE
                                    -> <<
                                      <<
                                        <<
                                          <<
                                            <<"1">>, <<
                                              <<
                                                [
                                                  indexedArg128 \in {TRUE} |->
                                                    "1"
                                                ]
                                              >>, "1"
                                            >>
                                          >>
                                        >>, <<
                                          <<
                                            <<"2">>, <<
                                              <<
                                                [
                                                  indexedArg129 \in {FALSE} |->
                                                    "2"
                                                ]
                                              >>, "2"
                                            >>
                                          >>
                                        >>, <<
                                          <<
                                            <<"3">>, <<
                                              <<
                                                [
                                                  indexedArg130 \in {TRUE} |->
                                                    "3"
                                                ]
                                              >>, "3"
                                            >>
                                          >>
                                        >>
                                      >>, FALSE
                                    >>
                                  [] FALSE
                                    -> <<
                                      <<
                                        <<
                                          <<
                                            <<"1">>, <<
                                              <<
                                                [
                                                  indexedArg131 \in {TRUE} |->
                                                    "1"
                                                ]
                                              >>, "1"
                                            >>
                                          >>
                                        >>, <<
                                          <<
                                            <<"2">>, <<
                                              <<
                                                [
                                                  indexedArg132 \in {FALSE} |->
                                                    "2"
                                                ]
                                              >>, "2"
                                            >>
                                          >>
                                        >>, <<
                                          <<
                                            <<"3">>, <<
                                              <<
                                                [
                                                  indexedArg133 \in {TRUE} |->
                                                    "3"
                                                ]
                                              >>, "3"
                                            >>
                                          >>
                                        >>
                                      >>, FALSE
                                    >>
                                  [] FALSE
                                    -> <<
                                      <<
                                        <<
                                          <<
                                            <<"1">>, <<
                                              <<
                                                [
                                                  indexedArg134 \in {TRUE} |->
                                                    "1"
                                                ]
                                              >>, "1"
                                            >>
                                          >>
                                        >>, <<
                                          <<
                                            <<"2">>, <<
                                              <<
                                                [
                                                  indexedArg135 \in {FALSE} |->
                                                    "2"
                                                ]
                                              >>, "2"
                                            >>
                                          >>
                                        >>, <<
                                          <<
                                            <<"3">>, <<
                                              <<
                                                [
                                                  indexedArg136 \in {TRUE} |->
                                                    "3"
                                                ]
                                              >>, "3"
                                            >>
                                          >>
                                        >>
                                      >>, FALSE
                                    >>)[
                              1
                            ], 1, 1)),
                            <<
                              <<
                                <<
                                  <<"1">>, <<
                                    <<[ indexedArg137 \in {TRUE} |-> "1" ]>>, "1"
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<"2">>, <<
                                    <<[ indexedArg138 \in {FALSE} |-> "2" ]>>, "2"
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<"3">>, <<
                                    <<[ indexedArg139 \in {TRUE} |-> "3" ]>>, "3"
                                  >>
                                >>
                              >>
                            >>,
                            <<
                              <<
                                <<
                                  <<"1">>, <<
                                    <<[ indexedArg140 \in {TRUE} |-> "1" ]>>, "1"
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<"2">>, <<
                                    <<[ indexedArg141 \in {FALSE} |-> "2" ]>>, "2"
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<"3">>, <<
                                    <<[ indexedArg142 \in {TRUE} |-> "3" ]>>, "3"
                                  >>
                                >>
                              >>
                            >>,
                            <<
                              <<
                                <<
                                  <<"1">>, <<
                                    <<[ indexedArg143 \in {TRUE} |-> "1" ]>>, "1"
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<"2">>, <<
                                    <<[ indexedArg144 \in {FALSE} |-> "2" ]>>, "2"
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<"3">>, <<
                                    <<[ indexedArg145 \in {TRUE} |-> "3" ]>>, "3"
                                  >>
                                >>
                              >>
                            >> }:
                            FALSE)) EXCEPT
                          ![1] =
                            <<
                              <<
                                <<"1">>, <<
                                  <<[ indexedArg146 \in {TRUE} |-> "1" ]>>, "1"
                                >>
                              >>, <<
                                <<"2">>, <<
                                  <<[ indexedArg147 \in {FALSE} |-> "2" ]>>, "2"
                                >>
                              >>, <<
                                <<"3">>, <<
                                  <<[ indexedArg148 \in {TRUE} |-> "3" ]>>, "3"
                                >>
                              >>
                            >>
                      ])[
                      1
                    ][
                      1
                    ] EXCEPT
                      ![2] =
                        <<
                          <<
                            [ indexedArg149 \in {TRUE} |-> "1" ], [
                              indexedArg150 \in {FALSE} |->
                                "2"
                            ], [ indexedArg151 \in {TRUE} |-> "3" ]
                          >>, ""
                        >>
                  ][
                    2
                  ]] =
                    FALSE
              ][
                <<
                  <<
                    [ indexedArg156 \in {TRUE} |-> "1" ], [
                      indexedArg157 \in {FALSE} |->
                        "2"
                    ], [ indexedArg158 \in {TRUE} |-> "3" ]
                  >>, var0
                >>
              ]
                -> { [field3 |-> TRUE], [field3 |-> FALSE] }
              [] FALSE -> { [field3 |-> TRUE], [field3 |-> FALSE] }
              [] OTHER -> { [field3 |-> TRUE], [field3 |-> FALSE] }:
              FALSE)[
              "field3"
            ]
          THEN <<<<TRUE>>, <<FALSE>>>>
          ELSE <<<<TRUE>>, <<FALSE>>>>))), FALSE)))
            -> ""
          [] FALSE -> var0)
          = ""
          -> var0
        [] OTHER -> ""),
      var0,
      "",
      var0,
      "" }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { <<"">>[1],
        "",
        (Head([
          (CASE Head((Head([
              (LET (*
                @type: (() => Seq(Seq(Bool)));
              *)
              LocalOp159 ==
                CASE (IF CHOOSE bound160 \in { <<
                      ((CHOOSE bound161 \in label162 ::
                        (UNION ((SubSeq(<<{{<<"value1_OF_MODEL">>}}>>, (IF (LET (*
                          @type: ((Seq({ field38: Bool, field39: Bool }), ((Int) => Bool), Str, Seq(<<Bool>>), Seq(Seq({ field40: Int, field41: Str }))) => { field36: Bool, field37: Set(Int) });
                        *)
                        LocalOp168(parameter163, parameter164(_), parameter165, parameter166,
                        parameter167) ==
                          CASE IsFiniteSet((label169 ::
                              (Head((Append((Append(<<
                                [field42 |-> TRUE,
                                  field43 |->
                                    {<<[ indexedArg170 \in {TRUE} |-> TRUE ]>>}]
                              >>, [field42 |-> FALSE,
                                field43 |->
                                  {<<[ indexedArg171 \in {TRUE} |-> TRUE ]>>}])),
                              <<
                                [field42 |-> TRUE,
                                  field43 |->
                                    {<<[ indexedArg172 \in {TRUE} |-> TRUE ]>>}]
                              >>[
                                1
                              ])))))[
                              "field43"
                            ])
                              -> [field36 |->
                                  (label173 ::
                                      (CHOOSE bound174 \in {<<FALSE>>}:
                                        <<[field44 |-> [field45 |-> TRUE]]>>
                                          \in {<<
                                            [field44 |-> [field45 |-> TRUE]]
                                          >>}))[
                                      1
                                    ],
                                field37 |-> {1}]
                            [] \A q175 \in {((LET (*
                              @type: ((Bool) => MODEL);
                            *)
                            LocalOp177(parameter176) == "default_OF_MODEL"
                            IN
                            LET (*
                              @type: (() => <<Int>>);
                            *)
                            LocalOp178 ==
                              Head([field46 |-> <<<<1>>>>]["field46"])
                            IN
                            LET (*
                              @type: (() => Set(Seq(Str)));
                            *)
                            LocalOp179 ==
                              {
                                ([ <<"1">> EXCEPT ![1] = parameter165 ]):
                                  mapped180 \in
                                    [
                                      terminalArg183 \in
                                        {<<{"value1_OF_MODEL"}>>} |->
                                        {<<"value1_OF_MODEL">>}
                                    ][
                                      <<{"value1_OF_MODEL"}>>
                                    ],
                                  mapped181 \in
                                    DOMAIN ([
                                      terminalArg184 \in
                                        {[field47 |-> "1", field48 |-> <<"1">>]} |->
                                        1
                                    ]),
                                  mapped182 \in
                                    (CHOOSE bound185 \in {{"1"}}: FALSE)
                              }
                            IN
                            <<[ indexedArg186 \in {<<1>>} |-> 1 ]>>[1][<<1>>])
                              * (Cardinality({FALSE}) * Len(<<1>>)))}:
                              [field49 |-> "default_OF_MODEL"]
                                \notin {[
                                  [
                                    <<[field49 |-> "default_OF_MODEL"]>> EXCEPT
                                      ![1] = [field49 |-> "default_OF_MODEL"]
                                  ] EXCEPT
                                    ![1] =
                                      <<[field49 |-> "default_OF_MODEL"]>>[1]
                                ][
                                  1
                                ]}
                              -> CHOOSE bound187 \in {
                                ([
                                  [
                                    (CASE \E q205 \in {1}: FALSE
                                        -> <<
                                          mapped188, [field36 |-> FALSE,
                                            field37 |-> {1}]
                                        >>[
                                          2
                                        ]) EXCEPT
                                      !["field37"] =
                                        {1}
                                          \intersect DOMAIN ([
                                            terminalArg206 \in {1} |->
                                              [field51 |-> "default_OF_MODEL"]
                                          ])
                                  ] EXCEPT
                                    !["field36"] =
                                      \E q207 \in <<{1}>>[1]: mapped188
                                ]):
                                  mapped188 \in
                                    (IF label190 :: ((FALSE))
                                    THEN {TRUE}
                                    ELSE DOMAIN (CASE Head(<<TRUE>>)
                                        -> [field50 |->
                                            [
                                              terminalArg191 \in {TRUE} |->
                                                <<<<{"1"}>>>>
                                            ]][
                                          "field50"
                                        ]
                                      [] CHOOSE bound192 \in {TRUE}: bound192
                                        -> <<
                                          [
                                            terminalArg193 \in {TRUE} |->
                                              <<<<{"1"}>>>>
                                          ]
                                        >>[
                                          1
                                        ]
                                      [] FALSE /\ FALSE
                                        -> CHOOSE bound194 \in {[
                                          indexedArg195 \in {TRUE} |->
                                            <<<<{"1"}>>>>
                                        ]}:
                                          FALSE
                                      [] ~FALSE
                                        -> <<
                                          [
                                            indexedArg196 \in {TRUE} |->
                                              <<<<{"1"}>>>>
                                          ]
                                        >>[
                                          1
                                        ]
                                      [] FALSE <=> FALSE
                                        -> IF FALSE
                                        THEN [
                                          terminalArg197 \in {TRUE} |->
                                            <<<<{"1"}>>>>
                                        ]
                                        ELSE [
                                          terminalArg198 \in {TRUE} |->
                                            <<<<{"1"}>>>>
                                        ]
                                      [] IsFiniteSet({<<"value1_OF_MODEL">>})
                                        -> CASE FALSE
                                            -> [
                                              terminalArg199 \in {TRUE} |->
                                                <<<<{"1"}>>>>
                                            ]
                                      [] LET (*
                                        @type: ((((MODEL) => Set(Set(Str)))) => Bool);
                                      *)
                                      LocalOp201(parameter200(_)) == FALSE
                                      IN
                                      FALSE
                                        -> CASE FALSE
                                            -> [
                                              terminalArg202 \in {TRUE} |->
                                                <<<<{"1"}>>>>
                                            ]
                                      [] 1 > 1
                                        -> <<
                                          [
                                            indexedArg203 \in {TRUE} |->
                                              <<<<{"1"}>>>>
                                          ]
                                        >>[
                                          1
                                        ]
                                      [] OTHER
                                        -> [
                                          [
                                            terminalArg204 \in {TRUE} |->
                                              <<<<{"1"}>>>>
                                          ] EXCEPT
                                            ![FALSE] = <<<<{"1"}>>>>
                                        ])),
                                  mapped189 \in {<<"value1_OF_MODEL">>}
                              }:
                                (CASE FALSE
                                    -> [field52 |-> <<"">>,
                                      field53 |->
                                        [
                                          terminalArg208 \in
                                            {<<"value1_OF_MODEL">>} |->
                                            <<1, <<TRUE>>>>
                                        ]]
                                  [] OTHER
                                    -> [field52 |-> <<parameter165>>,
                                      field53 |->
                                        [
                                          terminalArg209 \in
                                            {<<"value1_OF_MODEL">>} |->
                                            <<1, <<TRUE>>>>
                                        ]])[
                                  "field53"
                                ][
                                  <<"value1_OF_MODEL">>
                                ][
                                  2
                                ][
                                  (IF (label210(bound187) ::
                                    [
                                      terminalArg211 \in
                                        {[
                                          indexedArg212 \in
                                            {<<
                                              {TRUE}, "1", <<"1">>, [field54 |->
                                                  TRUE]
                                            >>} |->
                                            "value1_OF_MODEL"
                                        ]} |->
                                        [
                                          terminalArg213 \in {{TRUE}} |->
                                            FALSE
                                        ]
                                    ][
                                      [
                                        terminalArg214 \in
                                          {<<
                                            {TRUE}, "1", <<"1">>, [field54 |->
                                                TRUE]
                                          >>} |->
                                          "default_OF_MODEL"
                                      ]
                                    ])[
                                    {("" \in {"1"})}
                                  ]
                                  THEN 1
                                    % (<<1>>[1]
                                      + [
                                        terminalArg215 \in {"value1_OF_MODEL"} |->
                                          1
                                      ][
                                        "default_OF_MODEL"
                                      ])
                                  ELSE 1)
                                ]
                        IN
                        [field36 |-> FALSE, field37 |-> {1}])[
                          "field36"
                        ]
                        THEN 1
                        ELSE 1), 1))[
                          1
                        ])):
                        FALSE)
                        /= <<"value1_OF_MODEL">>), FALSE, FALSE, FALSE, FALSE, FALSE,
                      FALSE
                    >>[
                      1
                    ],
                    FALSE,
                    FALSE }:
                    bound160
                  THEN 1
                  ELSE 1)
                    >= 1
                    -> <<<<TRUE>>, <<FALSE>>>>
                  [] OTHER -> <<<<TRUE>>, <<FALSE>>>>
              IN
              LET (*
                @type: ((Bool, Str) => Seq((Seq(Str) -> Seq(Bool))));
              *)
              LocalOp218(parameter216, parameter217) ==
                <<
                  [ indexedArg219 \in {<<"1">>} |-> <<TRUE>> ], [
                    indexedArg220 \in {<<"2">>} |->
                      <<FALSE>>
                  ], [ indexedArg221 \in {<<"3">>} |-> <<TRUE>> ]
                >>
              IN
              <<<<TRUE>>, <<FALSE>>>>) EXCEPT
                ![1] = <<TRUE, FALSE>>
            ])))
              -> <<<<"1", "2", "3">>>>
            [] OTHER -> <<<<"1", "2", "3">>>>) EXCEPT
            ![1] = <<"1", "2", "3">>
        ][
          1
        ])) }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam222 \in { (TRUE
          => (\E q223 \in DOMAIN ([
            terminalArg224 \in
              { [
                  indexedArg225 \in {"1"} |->
                    <<TRUE, TRUE, <<TRUE>>, <<TRUE>>, {1}>>
                ],
                [
                  indexedArg226 \in {"2"} |->
                    <<FALSE, FALSE, <<FALSE>>, <<FALSE>>, {2}>>
                ],
                [
                  indexedArg227 \in {"3"} |->
                    <<TRUE, TRUE, <<TRUE>>, <<TRUE>>, {3}>>
                ] } |->
              var0
          ]):
            { [field55 |->
                  label228(q223) ::
                    [ terminalArg229 \in { 1, 2 } |-> "" ][
                      (CASE ~(\A q230 \in {var0}:
                          {[
                            (CHOOSE bound231 \in {(CASE Cardinality({ (Head([
                                  [field62 |->
                                      <<
                                        <<
                                          <<
                                            <<<<"1", 1, "1">>>>, <<
                                              [field61 |->
                                                  <<
                                                    [
                                                      indexedArg232 \in
                                                        {[field60 |-> TRUE]} |->
                                                        "value1_OF_MODEL"
                                                    ]
                                                  >>]
                                            >>
                                          >>, {[
                                            indexedArg233 \in
                                              {"value1_OF_MODEL"} |->
                                              TRUE
                                          ]}
                                        >>
                                      >>,
                                    field63 |-> <<<<TRUE>>>>][
                                    "field62"
                                  ][
                                    (1 + 1)
                                  ][
                                    1
                                  ] EXCEPT
                                    ![2] =
                                      [
                                        (LET (*
                                          @type: ((({ field64: MODEL } -> MODEL)) => Str);
                                        *)
                                        LocalOp235(parameter234) == var0
                                        IN
                                        LET (*
                                          @type: (() => Seq({ field61: <<({ field60: Bool } -> MODEL)>> }));
                                        *)
                                        LocalOp236 ==
                                          LET (*
                                            @type: ((Int, Set(MODEL), <<Str>>, Seq(Str)) => Int);
                                          *)
                                          LocalOp241(parameter237, parameter238,
                                          parameter239, parameter240) ==
                                            parameter237
                                          IN
                                          LET (*
                                            @type: (() => MODEL);
                                          *)
                                          LocalOp242 == "default_OF_MODEL"
                                          IN
                                          LET (*
                                            @type: ((((Set(MODEL) -> (MODEL -> MODEL)) -> Seq(<<Bool>>))) => Str);
                                          *)
                                          LocalOp244(parameter243) == var0
                                          IN
                                          <<
                                            [field61 |->
                                                <<
                                                  [
                                                    indexedArg245 \in
                                                      {[field60 |-> TRUE]} |->
                                                      "value1_OF_MODEL"
                                                  ]
                                                >>]
                                          >>
                                        IN
                                        IF FALSE
                                        THEN <<
                                          [field61 |->
                                              <<
                                                [
                                                  indexedArg246 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "value1_OF_MODEL"
                                                ]
                                              >>]
                                        >>
                                        ELSE <<
                                          [field61 |->
                                              <<
                                                [
                                                  indexedArg247 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "value1_OF_MODEL"
                                                ]
                                              >>]
                                        >>) EXCEPT
                                          ![Len((Head(<<<<TRUE>>>>)))] =
                                            (Head(<<
                                              [
                                                indexedArg248 \in {"1"} |->
                                                  [field61 |->
                                                      <<
                                                        [
                                                          indexedArg249 \in
                                                            {[field60 |-> TRUE]} |->
                                                            "value1_OF_MODEL"
                                                        ]
                                                      >>]
                                              ]
                                            >>))[
                                              var0
                                            ]
                                      ]
                                ][
                                  2
                                ]))[
                                  "field61"
                                ][
                                  1
                                ],
                                (Head((CASE (CHOOSE bound250 \in {[field65 |-> 1,
                                    field66 |->
                                      <<1, <<1>>, <<TRUE, <<TRUE>>>>, <<TRUE>>>>]}:
                                    FALSE)[
                                    "field66"
                                  ][
                                    1
                                  ]
                                    - Len((<<
                                      {[field67 |-> TRUE, field68 |-> TRUE]}, [field69 |->
                                          ""], <<{"1"}>>
                                    >>[
                                      3
                                    ]
                                      \o <<>>))
                                    < (LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp251 ==
                                      Cardinality({[field70 |->
                                          "default_OF_MODEL",
                                        field71 |->
                                          {[ indexedArg252 \in {"1"} |-> TRUE ]}][
                                        "field70"
                                      ]})
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp253 ==
                                      (LET (*
                                        @type: (() => Int);
                                      *)
                                      LocalOp254 == Head(<<1>>)
                                      IN
                                      <<
                                        [
                                          terminalArg255 \in
                                            {[
                                              indexedArg256 \in {{{TRUE}}} |->
                                                "value1_OF_MODEL"
                                            ]} |->
                                            1
                                        ]
                                      >>[
                                        1
                                      ])[
                                        (CHOOSE bound257 \in [{{{TRUE}}}
                                          -> {"value1_OF_MODEL"}]:
                                          <<"value1_OF_MODEL">>
                                            \notin {<<"value1_OF_MODEL">>})
                                      ]
                                    IN
                                    CASE (label258(q230) ::
                                        [field74 |-> <<<<"1">>>>,
                                          field75 |-> FALSE,
                                          field76 |->
                                            [
                                              terminalArg259 \in
                                                {[field72 |-> "value1_OF_MODEL",
                                                  field73 |-> "value1_OF_MODEL"]} |->
                                                FALSE
                                            ]])[
                                        "field75"
                                      ]
                                        -> Head(<<1>>)
                                      [] (LET (*
                                        @type: (() => Int);
                                      *)
                                      LocalOp260 == 1
                                      IN
                                      1)
                                        <= (LET (*
                                          @type: (() => Str);
                                        *)
                                        LocalOp261 == q230
                                        IN
                                        1)
                                        -> Cardinality((label262(q230) :: {"1"}))
                                      [] OTHER -> (CASE FALSE -> 1) \div 2)
                                    -> [
                                      (LET (*
                                        @type: ((Seq(MODEL), Set(MODEL), Str, (Set({ field77: Int, field78: MODEL }) -> Str)) => <<Bool>>);
                                      *)
                                      LocalOp267(parameter263, parameter264, parameter265,
                                      parameter266) ==
                                        (Head((Head(<<
                                          <<
                                            [field79 |-> 1,
                                              field80 |-> <<TRUE>>]
                                          >>
                                        >>))))[
                                          "field80"
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => Seq(<<({ field60: Bool } -> MODEL), Seq(Str)>>));
                                      *)
                                      LocalOp268 ==
                                        IF CASE 1 < 1 -> 1 <= 1
                                          [] Head(<<TRUE>>)
                                            -> LET (*
                                              @type: ((Int) => Set(MODEL));
                                            *)
                                            LocalOp270(parameter269) ==
                                              {"value1_OF_MODEL"}
                                            IN
                                            FALSE
                                          [] OTHER -> 1 < 1
                                        THEN [
                                          <<
                                            <<
                                              [
                                                indexedArg271 \in
                                                  {[field60 |-> TRUE]} |->
                                                  "value1_OF_MODEL"
                                              ], <<"1">>
                                            >>
                                          >> EXCEPT
                                            ![1] =
                                              <<
                                                [
                                                  terminalArg272 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "default_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                        ]
                                          \o <<
                                            <<
                                              <<
                                                [
                                                  indexedArg273 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "value1_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>
                                          >>[
                                            1
                                          ]
                                        ELSE (IF FALSE
                                        THEN [field81 |->
                                            <<
                                              <<
                                                [
                                                  indexedArg274 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "value1_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>]
                                        ELSE [field81 |->
                                            <<
                                              <<
                                                [
                                                  indexedArg275 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "value1_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>])[
                                          "field81"
                                        ]
                                      IN
                                      label276(q230) ::
                                        <<
                                          <<
                                            [
                                              indexedArg277 \in
                                                {[field60 |-> TRUE]} |->
                                                "value1_OF_MODEL"
                                            ], <<"1">>
                                          >>
                                        >>) EXCEPT
                                        ![(-1) * Head(<<1>>)] =
                                          IF (\E q278 \in {"default_OF_MODEL"}:
                                            IF FALSE THEN FALSE ELSE FALSE)
                                            => (Head(<<<<TRUE>>>>))[1]
                                          THEN CHOOSE bound279 \in CHOOSE bound280 \in
                                          {{<<
                                            [
                                              indexedArg281 \in
                                                {[field60 |-> TRUE]} |->
                                                "value1_OF_MODEL"
                                            ], <<"1">>
                                          >>}}:
                                            1 <= 1:
                                            <<1>>[1] \notin {1} \ {1}
                                          ELSE (IF FALSE => FALSE
                                          THEN LET (*
                                            @type: ((Bool) => <<Str, Bool, <<({ field60: Bool } -> MODEL), Seq(Str)>>>>);
                                          *)
                                          LocalOp283(parameter282) ==
                                            <<
                                              var0, FALSE, <<
                                                [
                                                  terminalArg284 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "default_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>
                                          IN
                                          LET (*
                                            @type: (() => (Bool -> (Set(Bool) -> (Int -> MODEL))));
                                          *)
                                          LocalOp285 ==
                                            [
                                              terminalArg286 \in {TRUE} |->
                                                [
                                                  terminalArg287 \in {{TRUE}} |->
                                                    [
                                                      terminalArg288 \in {1} |->
                                                        "default_OF_MODEL"
                                                    ]
                                                ]
                                            ]
                                          IN
                                          LET (*
                                            @type: (() => (MODEL -> Set(Int)));
                                          *)
                                          LocalOp289 ==
                                            [
                                              terminalArg290 \in
                                                {"value1_OF_MODEL"} |->
                                                {1}
                                            ]
                                          IN
                                          LET (*
                                            @type: (() => <<Str, Bool, <<({ field60: Bool } -> MODEL), Seq(Str)>>>>);
                                          *)
                                          LocalOp291 ==
                                            <<
                                              "", FALSE, <<
                                                [
                                                  terminalArg292 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "default_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>
                                          IN
                                          LET (*
                                            @type: ((Str) => <<Str, Bool, <<({ field60: Bool } -> MODEL), Seq(Str)>>>>);
                                          *)
                                          LocalOp294(parameter293) ==
                                            <<
                                              q230, FALSE, <<
                                                [
                                                  terminalArg295 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "default_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>
                                          IN
                                          LET (*
                                            @type: ((MODEL) => <<Str, Bool, <<({ field60: Bool } -> MODEL), Seq(Str)>>>>);
                                          *)
                                          LocalOp297(parameter296) ==
                                            <<
                                              var0, FALSE, <<
                                                [
                                                  terminalArg298 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "default_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>
                                          IN
                                          LET (*
                                            @type: (() => <<Str, Bool, <<({ field60: Bool } -> MODEL), Seq(Str)>>>>);
                                          *)
                                          LocalOp299 ==
                                            <<
                                              "", FALSE, <<
                                                [
                                                  terminalArg300 \in
                                                    {[field60 |-> TRUE]} |->
                                                    "default_OF_MODEL"
                                                ], <<"1">>
                                              >>
                                            >>
                                          IN
                                          <<
                                            q230, FALSE, <<
                                              [
                                                terminalArg301 \in
                                                  {[field60 |-> TRUE]} |->
                                                  "default_OF_MODEL"
                                              ], <<"1">>
                                            >>
                                          >>
                                          ELSE IF FALSE
                                          THEN <<
                                            var0, FALSE, <<
                                              [
                                                terminalArg302 \in
                                                  {[field60 |-> TRUE]} |->
                                                  "default_OF_MODEL"
                                              ], <<"1">>
                                            >>
                                          >>
                                          ELSE <<
                                            "", FALSE, <<
                                              [
                                                terminalArg303 \in
                                                  {[field60 |-> TRUE]} |->
                                                  "default_OF_MODEL"
                                              ], <<"1">>
                                            >>
                                          >>)[
                                            3
                                          ]
                                    ]
                                  [] FALSE <=> FALSE => FALSE
                                    -> <<
                                      <<
                                        [
                                          indexedArg304 \in {[field60 |-> TRUE]} |->
                                            "value1_OF_MODEL"
                                        ], <<"1">>
                                      >>
                                    >>
                                  [] FALSE
                                    -> <<
                                      <<
                                        [
                                          indexedArg305 \in {[field60 |-> TRUE]} |->
                                            "value1_OF_MODEL"
                                        ], <<"1">>
                                      >>
                                    >>
                                  [] FALSE
                                    -> <<
                                      <<
                                        [
                                          indexedArg306 \in {[field60 |-> TRUE]} |->
                                            "value1_OF_MODEL"
                                        ], <<"1">>
                                      >>
                                    >>
                                  [] OTHER
                                    -> <<
                                      <<
                                        [
                                          indexedArg307 \in {[field60 |-> TRUE]} |->
                                            "value1_OF_MODEL"
                                        ], <<"1">>
                                      >>
                                    >>)))[
                                  1
                                ] })
                                >= 1
                                -> <<
                                  [field56 |-> q230,
                                    field57 |-> FALSE,
                                    field58 |-> var0,
                                    field59 |-> ""]
                                >>
                              [] OTHER
                                -> <<
                                  [field56 |-> q230,
                                    field57 |-> FALSE,
                                    field58 |-> var0,
                                    field59 |-> ""]
                                >>)}:
                              FALSE) EXCEPT
                              ![1] =
                                [field56 |-> q230,
                                  field57 |-> FALSE,
                                  field58 |-> var0,
                                  field59 |-> ""]
                          ][
                            1
                          ]}
                            \intersect { [field56 |-> "1",
                                field57 |-> TRUE,
                                field58 |-> "1",
                                field59 |-> "1"],
                              [field56 |-> "2",
                                field57 |-> FALSE,
                                field58 |-> "2",
                                field59 |-> "2"] }
                            /= { [field56 |-> "1",
                                field57 |-> TRUE,
                                field58 |-> "1",
                                field59 |-> "1"],
                              [field56 |-> "2",
                                field57 |-> FALSE,
                                field58 |-> "2",
                                field59 |-> "2"] })
                          -> 1
                        [] FALSE -> 1
                        [] FALSE -> 1
                        [] OTHER -> 1)
                    ]],
              [field55 |-> var0],
              [field55 |-> ""],
              [field55 |-> var0],
              [field55 |-> ""],
              [field55 |-> var0] }
              \ { [field55 |-> "1"], [field55 |-> "2"], [field55 |-> "3"] }
              = { [field55 |-> "1"], [field55 |-> "2"], [field55 |-> "3"] })),
        FALSE,
        FALSE,
        FALSE }:
        \E actionParam308 \in { [field82 |-> TRUE], [field82 |-> FALSE] }:
          step < 5 /\ var0' = "" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (LET (*
    @type: (((Str -> ((Int -> Str) -> <<Int, Str, Int>>)), ((Bool, (Set(MODEL) -> Int), Set({ field0: Str, field1: Str })) => <<Str, Bool, { field2: Bool }>>)) => Str);
  *)
  LocalOp3(parameter1, parameter2(_, _, _)) == var0
  IN
  [ terminalArg4 \in { "1", "2", "3" } |-> FALSE ])[
    var0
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
