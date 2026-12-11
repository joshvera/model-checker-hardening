------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: (<<Int, Set(Str), Str, <<Int, Bool, MODEL>>, (Bool -> Bool), Set(Int)>> -> Bool);
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => MODEL);
*)
Op2 == "model3_OF_MODEL"

(*
  @type: (() => (MODEL -> Set({ field0: MODEL })));
*)
Op4 ==
  [
    [
      terminalArg18 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
        { [field0 |-> "value1_OF_MODEL"], [field0 |-> "value2_OF_MODEL"] }
    ] EXCEPT
      ![IF (label5 ::
        (label6 ::
          (CHOOSE bound7 \in {
            filtered8 \in
              { [field4 |-> "",
                  field5 |->
                    [
                      terminalArg9 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        [
                          terminalArg10 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            "default_OF_MODEL"
                        ]
                    ],
                  field6 |-> <<{TRUE}, {FALSE}>>,
                  field7 |->
                    [field3 |->
                        <<
                          <<
                            <<
                              [field2 |-> [field1 |-> TRUE]], [field2 |->
                                  [field1 |-> FALSE]]
                            >>
                          >>
                        >>],
                  field8 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }][
                  "field7"
                ][
                  "field3"
                ][
                  1
                ],
                (label11 ::
                  [field9 |->
                      <<
                        <<
                          [field2 |-> [field1 |-> TRUE]], [field2 |->
                              [field1 |-> FALSE]]
                        >>
                      >>])[
                  "field9"
                ],
                <<
                  (label12 ::
                    (Head((LET (*
                      @type: ((Seq(<<(Bool -> Int)>>), { field11: (Bool -> Seq(MODEL)) }, Int, Bool) => { field10: Seq(Seq({ field2: { field1: Bool } })) });
                    *)
                    LocalOp17(parameter13, parameter14, parameter15, parameter16) ==
                      [field10 |->
                          <<
                            <<[field2 |-> [field1 |-> TRUE]]>>, <<
                              [field2 |-> [field1 |-> FALSE]]
                            >>
                          >>]
                    IN
                    [field10 |->
                        <<
                          <<[field2 |-> [field1 |-> TRUE]]>>, <<
                            [field2 |-> [field1 |-> FALSE]]
                          >>
                        >>])[
                      "field10"
                    ])))
                >>,
                <<
                  <<
                    [field2 |-> [field1 |-> TRUE]], [field2 |->
                        [field1 |-> FALSE]]
                  >>
                >>,
                <<
                  <<
                    [field2 |-> [field1 |-> TRUE]], [field2 |->
                        [field1 |-> FALSE]]
                  >>
                >>,
                <<
                  <<
                    [field2 |-> [field1 |-> TRUE]], [field2 |->
                        [field1 |-> FALSE]]
                  >>
                >>,
                <<
                  <<
                    [field2 |-> [field1 |-> TRUE]], [field2 |->
                        [field1 |-> FALSE]]
                  >>
                >> }:
              FALSE
          }
            \union { <<<<[field2 |-> [field1 |-> TRUE]]>>>>,
              <<<<[field2 |-> [field1 |-> FALSE]]>>>> }:
            FALSE)[
            1
          ][
            1
          ][
            "field2"
          ]))
        \in { [field1 |-> TRUE], [field1 |-> FALSE] }
      THEN "default_OF_MODEL"
      ELSE "default_OF_MODEL"] =
        { [field0 |-> "value1_OF_MODEL"], [field0 |-> "value2_OF_MODEL"] }
  ]

(*
  @type: ((<<Seq((MODEL -> MODEL)), Seq(Str)>>) => Bool);
*)
Act33(actionArg32) ==
  var0'
      \in { (Len((LET (*
          @type: ((Int, <<(Seq(Int) -> { field17: Str }), Str>>, Seq(Seq(Int))) => Int);
        *)
        LocalOp37(parameter34, parameter35, parameter36) == parameter34
        IN
        LET (*
          @type: (() => Str);
        *)
        LocalOp38 ==
          label39 ::
            (label40 ::
              (Head([
                (LET (*
                  @type: ((Set(Bool)) => MODEL);
                *)
                LocalOp42(parameter41) == "default_OF_MODEL"
                IN
                LET (*
                  @type: (() => (MODEL -> Seq({ field18: Str })));
                *)
                LocalOp43 ==
                  CHOOSE bound44 \in { [
                      [
                        terminalArg53 \in {"value1_OF_MODEL"} |->
                          <<[field18 |-> "1"]>>
                      ] EXCEPT
                        ![CASE ~(<<
                            (Int
                              \intersect {((label45 :: var0)
                                ^ (Len((CHOOSE bound46 \in DOMAIN ([
                                  [
                                    terminalArg47 \in {<<{"value1_OF_MODEL"}>>} |->
                                      [field20 |->
                                          <<
                                            [
                                              indexedArg48 \in {TRUE} |->
                                                "value1_OF_MODEL"
                                            ]
                                          >>,
                                        field21 |->
                                          [
                                            terminalArg49 \in {"1"} |->
                                              "default_OF_MODEL"
                                          ]]
                                  ] EXCEPT
                                    ![<<{"value1_OF_MODEL"}>>] =
                                      [field20 |->
                                          <<
                                            [
                                              indexedArg50 \in {TRUE} |->
                                                "value1_OF_MODEL"
                                            ]
                                          >>,
                                        field21 |->
                                          [
                                            terminalArg51 \in {"1"} |->
                                              "default_OF_MODEL"
                                          ]]
                                ]):
                                  IsFiniteSet({var0})))
                                  - 1))}), <<{1}>>, [field19 |->
                                [ terminalArg52 \in {1} |-> <<TRUE>> ]], ""
                          >>[
                            3
                          ][
                            "field19"
                          ][
                            var0
                          ][
                            1
                          ]
                            => FALSE)
                            -> "default_OF_MODEL"] =
                          <<[field18 |-> "1"]>>
                    ],
                    [
                      terminalArg54 \in {"value1_OF_MODEL"} |->
                        <<[field18 |-> "1"]>>
                    ],
                    [
                      terminalArg55 \in {"value1_OF_MODEL"} |->
                        <<[field18 |-> "1"]>>
                    ],
                    [
                      terminalArg56 \in {"value1_OF_MODEL"} |->
                        <<[field18 |-> "1"]>>
                    ],
                    [
                      terminalArg57 \in {"value1_OF_MODEL"} |->
                        <<[field18 |-> "1"]>>
                    ],
                    [
                      terminalArg58 \in {"value1_OF_MODEL"} |->
                        <<[field18 |-> "1"]>>
                    ] }
                    \ { [
                        indexedArg59 \in {"value1_OF_MODEL"} |->
                          <<[field18 |-> "1"]>>
                      ],
                      [
                        indexedArg60 \in {"value2_OF_MODEL"} |->
                          <<[field18 |-> "2"]>>
                      ],
                      [
                        indexedArg61 \in {"value3_OF_MODEL"} |->
                          <<[field18 |-> "3"]>>
                      ] }:
                    FALSE
                IN
                [
                  terminalArg62 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                    <<[field18 |-> "1"], [field18 |-> "2"], [field18 |-> "3"]>>
                ])[
                  "default_OF_MODEL"
                ] EXCEPT
                  ![var0] = [field18 |-> ""]
              ])))[
              "field18"
            ]
        IN
        [field16 |-> <<1, 2, 3>>])[
          "field16"
        ])),
        1,
        var0,
        1,
        var0,
        1 }
    /\ UNCHANGED var1

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {
        (1):
          mapped63 \in {},
          mapped64 \in
            (label71 ::
              (IF <<{<<"1", "1">>}, {<<"2", "2">>}, {<<"3", "3">>}>>
                  = <<{<<"1", "1">>}, {<<"2", "2">>}, {<<"3", "3">>}>>
              THEN <<
                <<
                  [
                    terminalArg72 \in { {"1"}, {"2"}, {"3"} } |->
                      <<
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }, <<
                          { [
                              indexedArg73 \in
                                {[
                                  indexedArg74 \in {{TRUE}} |->
                                    [field23 |-> TRUE, field24 |-> TRUE]
                                ]} |->
                                [field25 |->
                                    [
                                      indexedArg75 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]]
                            ],
                            [
                              indexedArg76 \in
                                {[
                                  indexedArg77 \in {{FALSE}} |->
                                    [field23 |-> FALSE, field24 |-> FALSE]
                                ]} |->
                                [field25 |->
                                    [
                                      indexedArg78 \in {"value2_OF_MODEL"} |->
                                        2
                                    ]]
                            ],
                            [
                              indexedArg79 \in
                                {[
                                  indexedArg80 \in {{TRUE}} |->
                                    [field23 |-> TRUE, field24 |-> TRUE]
                                ]} |->
                                [field25 |->
                                    [
                                      indexedArg81 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]]
                            ] }
                        >>, { {"1"}, {"2"}, {"3"} }, 1
                      >>
                  ]
                >>
              >>
              ELSE <<
                <<
                  [
                    terminalArg82 \in { {"1"}, {"2"}, {"3"} } |->
                      <<
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }, <<
                          { [
                              indexedArg83 \in
                                {[
                                  indexedArg84 \in {{TRUE}} |->
                                    [field23 |-> TRUE, field24 |-> TRUE]
                                ]} |->
                                [field25 |->
                                    [
                                      indexedArg85 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]]
                            ],
                            [
                              indexedArg86 \in
                                {[
                                  indexedArg87 \in {{FALSE}} |->
                                    [field23 |-> FALSE, field24 |-> FALSE]
                                ]} |->
                                [field25 |->
                                    [
                                      indexedArg88 \in {"value2_OF_MODEL"} |->
                                        2
                                    ]]
                            ],
                            [
                              indexedArg89 \in
                                {[
                                  indexedArg90 \in {{TRUE}} |->
                                    [field23 |-> TRUE, field24 |-> TRUE]
                                ]} |->
                                [field25 |->
                                    [
                                      indexedArg91 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]]
                            ] }
                        >>, { {"1"}, {"2"}, {"3"} }, 1
                      >>
                  ]
                >>
              >>)[
                1
              ][
                1
              ][
                { "1", "2", "3" }
              ][
                2
              ])[
              1
            ],
          mapped65 \in { "1", "2", "3" },
          mapped66 \in
            { [
                indexedArg92 \in {1} |->
                  [ indexedArg93 \in {"value1_OF_MODEL"} |-> "1" ]
              ],
              [
                indexedArg94 \in {2} |->
                  [ indexedArg95 \in {"value2_OF_MODEL"} |-> "2" ]
              ],
              [
                indexedArg96 \in {3} |->
                  [ indexedArg97 \in {"value3_OF_MODEL"} |-> "3" ]
              ] },
          mapped67 \in
            { [ indexedArg98 \in {1} |-> <<"1", "value1_OF_MODEL", 1>> ],
              [ indexedArg99 \in {2} |-> <<"2", "value2_OF_MODEL", 2>> ],
              [ indexedArg100 \in {3} |-> <<"3", "value3_OF_MODEL", 3>> ] },
          mapped68 \in
            { [field26 |-> {<<"value1_OF_MODEL">>}],
              [field26 |-> {<<"value2_OF_MODEL">>}] },
          mapped69 \in
            { <<
                <<1>>, <<"value1_OF_MODEL">>, {[field27 |-> "value1_OF_MODEL"]}
              >>,
              <<
                <<2>>, <<"value2_OF_MODEL">>, {[field27 |-> "value2_OF_MODEL"]}
              >>,
              <<
                <<3>>, <<"value3_OF_MODEL">>, {[field27 |-> "value3_OF_MODEL"]}
              >> },
          mapped70 \in { TRUE, FALSE }
      }
    /\ var1
      = [
        terminalArg101 \in
          { <<
              1, {"1"}, "1", <<1, TRUE, "value1_OF_MODEL">>, [
                indexedArg102 \in {TRUE} |->
                  TRUE
              ], {1}
            >>,
            <<
              2, {"2"}, "2", <<2, FALSE, "value2_OF_MODEL">>, [
                indexedArg103 \in {FALSE} |->
                  FALSE
              ], {2}
            >>,
            <<
              3, {"3"}, "3", <<3, TRUE, "value3_OF_MODEL">>, [
                indexedArg104 \in {TRUE} |->
                  TRUE
              ], {3}
            >> } |->
          FALSE
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          = (label105 ::
            (IF (CASE <<
                (CHOOSE bound106 \in Head(<<
                  (Head(<<>>)), (LET (*
                    @type: (() => Set((Int -> (Set({ field30: Int }) -> { field29: Seq(Seq(MODEL)) }))));
                  *)
                  LocalOp107 ==
                    {
                      filtered108 \in
                        { (CHOOSE bound109 \in {[
                            terminalArg110 \in {1} |->
                              [
                                terminalArg111 \in {{[field30 |-> 1]}} |->
                                  [field29 |-> <<<<"value1_OF_MODEL">>>>]
                              ]
                          ]}:
                            (CHOOSE bound112 \in {(CASE [
                                (CHOOSE bound113 \in IF (Append(<<1>>, var0))[
                                  <<1>>[1]
                                ]
                                  >= -var0 % var0
                                THEN (<<{<<TRUE>>}>> \o <<<<{<<TRUE>>}>>>>[1])[
                                  ([field30 |-> var0]["field30"] \div (1 - var0))
                                ]
                                ELSE CASE [
                                    terminalArg114 \in {1} |->
                                      [
                                        terminalArg115 \in {"value1_OF_MODEL"} |->
                                          "default_OF_MODEL"
                                      ]
                                  ][
                                    1
                                  ]
                                    = [
                                      [
                                        [
                                          [
                                            [
                                              [
                                                terminalArg116 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "default_OF_MODEL"
                                              ] EXCEPT
                                                !["default_OF_MODEL"] =
                                                  "default_OF_MODEL"
                                            ] EXCEPT
                                              !["default_OF_MODEL"] =
                                                "default_OF_MODEL"
                                          ] EXCEPT
                                            !["default_OF_MODEL"] =
                                              "default_OF_MODEL"
                                        ] EXCEPT
                                          !["default_OF_MODEL"] =
                                            "default_OF_MODEL"
                                      ] EXCEPT
                                        !["default_OF_MODEL"] =
                                          "default_OF_MODEL"
                                    ]
                                    -> {}:
                                  label117(bound113, bound109) ::
                                    (FALSE \in UNION {{TRUE}})) EXCEPT
                                  ![var0] =
                                    TRUE
                                      <=> [field35 |->
                                          [ terminalArg118 \in {TRUE} |-> var0 ],
                                        field36 |->
                                          [
                                            terminalArg119 \in {1} |->
                                              <<FALSE>>
                                          ],
                                        field37 |->
                                          [
                                            terminalArg120 \in {"1"} |->
                                              [field34 |->
                                                  [field31 |-> FALSE,
                                                    field32 |->
                                                      "default_OF_MODEL",
                                                    field33 |-> FALSE]]
                                          ],
                                        field38 |-> {1},
                                        field39 |->
                                          [
                                            terminalArg121 \in {TRUE} |->
                                              FALSE
                                          ]][
                                        "field37"
                                      ][
                                        (IF FALSE THEN "" ELSE "")
                                      ][
                                        "field34"
                                      ][
                                        "field33"
                                      ]
                              ][
                                (LET (*
                                  @type: ((Set(Int), Int, Bool, { field40: Seq(<<Int, Int, MODEL>>) }, Seq((Int -> Bool)), <<Int>>, MODEL, Str) => Int);
                                *)
                                LocalOp130(parameter122, parameter123, parameter124,
                                parameter125, parameter126, parameter127, parameter128,
                                parameter129) ==
                                  var0
                                IN
                                [
                                  [
                                    terminalArg131 \in {{{[field41 |-> TRUE]}}} |->
                                      <<
                                        [
                                          indexedArg132 \in {<<<<TRUE>>>>} |->
                                            1
                                        ]
                                      >>
                                  ][
                                    {{[field41 |-> TRUE]}}
                                  ] EXCEPT
                                    ![<<1>>[1]] =
                                      [
                                        terminalArg133 \in {<<<<TRUE>>>>} |->
                                          var0
                                      ]
                                ][
                                  1
                                ][
                                  <<<<TRUE>>>>
                                ]
                                  \div var0)
                              ]
                                -> [
                                  terminalArg134 \in {"value1_OF_MODEL"} |->
                                    FALSE
                                ])}:
                              FALSE)[
                              "default_OF_MODEL"
                            ]),
                          [
                            terminalArg135 \in {1} |->
                              [
                                terminalArg136 \in {{[field30 |-> 1]}} |->
                                  [field29 |-> <<<<"value1_OF_MODEL">>>>]
                              ]
                          ],
                          [
                            terminalArg137 \in {1} |->
                              [
                                terminalArg138 \in {{[field30 |-> 1]}} |->
                                  [field29 |-> <<<<"value1_OF_MODEL">>>>]
                              ]
                          ],
                          [
                            terminalArg139 \in {1} |->
                              [
                                terminalArg140 \in {{[field30 |-> 1]}} |->
                                  [field29 |-> <<<<"value1_OF_MODEL">>>>]
                              ]
                          ] }:
                        FALSE
                    }
                  IN
                  { [
                      indexedArg141 \in {1} |->
                        [
                          indexedArg142 \in {{[field30 |-> 1]}} |->
                            [field29 |-> <<<<"value1_OF_MODEL">>>>]
                        ]
                    ],
                    [
                      indexedArg143 \in {2} |->
                        [
                          indexedArg144 \in {{[field30 |-> 2]}} |->
                            [field29 |-> <<<<"value2_OF_MODEL">>>>]
                        ]
                    ],
                    [
                      indexedArg145 \in {3} |->
                        [
                          indexedArg146 \in {{[field30 |-> 3]}} |->
                            [field29 |-> <<<<"value3_OF_MODEL">>>>]
                        ]
                    ] }), { [
                      indexedArg147 \in {1} |->
                        [
                          indexedArg148 \in {{[field30 |-> 1]}} |->
                            [field29 |-> <<<<"value1_OF_MODEL">>>>]
                        ]
                    ],
                    [
                      indexedArg149 \in {2} |->
                        [
                          indexedArg150 \in {{[field30 |-> 2]}} |->
                            [field29 |-> <<<<"value2_OF_MODEL">>>>]
                        ]
                    ],
                    [
                      indexedArg151 \in {3} |->
                        [
                          indexedArg152 \in {{[field30 |-> 3]}} |->
                            [field29 |-> <<<<"value3_OF_MODEL">>>>]
                        ]
                    ] }
                >>)
                  \intersect { [
                      indexedArg153 \in {1} |->
                        [
                          indexedArg154 \in {{[field30 |-> 1]}} |->
                            [field29 |-> <<<<"value1_OF_MODEL">>>>]
                        ]
                    ],
                    [
                      indexedArg155 \in {2} |->
                        [
                          indexedArg156 \in {{[field30 |-> 2]}} |->
                            [field29 |-> <<<<"value2_OF_MODEL">>>>]
                        ]
                    ],
                    [
                      indexedArg157 \in {3} |->
                        [
                          indexedArg158 \in {{[field30 |-> 3]}} |->
                            [field29 |-> <<<<"value3_OF_MODEL">>>>]
                        ]
                    ] }:
                  FALSE)[
                  1
                ], [
                  terminalArg159 \in
                    { {[field30 |-> 1]}, {[field30 |-> 2]}, {[field30 |-> 3]} } |->
                    [field29 |->
                        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>]
                ], [
                  terminalArg160 \in
                    { {[field30 |-> 1]}, {[field30 |-> 2]}, {[field30 |-> 3]} } |->
                    [field29 |->
                        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>]
                ], [
                  terminalArg161 \in
                    { {[field30 |-> 1]}, {[field30 |-> 2]}, {[field30 |-> 3]} } |->
                    [field29 |->
                        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>]
                ], [
                  terminalArg162 \in
                    { {[field30 |-> 1]}, {[field30 |-> 2]}, {[field30 |-> 3]} } |->
                    [field29 |->
                        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>]
                ]
              >>[
                var0
              ][
                { [field30 |-> 1], [field30 |-> 2], [field30 |-> 3] }
              ]
                = [field29 |-> <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>]
                -> <<TRUE, FALSE>>)[
              1
            ]
            THEN [
              terminalArg163 \in { TRUE, FALSE } |->
                [
                  terminalArg164 \in
                    { {<<"value1_OF_MODEL", <<TRUE>>>>},
                      {<<"value2_OF_MODEL", <<FALSE>>>>} } |->
                    [field28 |-> var0]
                ]
            ]
            ELSE [
              terminalArg165 \in { TRUE, FALSE } |->
                [
                  terminalArg166 \in
                    { {<<"value1_OF_MODEL", <<TRUE>>>>},
                      {<<"value2_OF_MODEL", <<FALSE>>>>} } |->
                    [field28 |-> 1]
                ]
            ]))[
            FALSE
          ][
            { <<"value1_OF_MODEL", <<TRUE>>>>, <<"value2_OF_MODEL", <<FALSE>>>> }
          ][
            "field28"
          ]
        /\ UNCHANGED var1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  { (CHOOSE bound19 \in {[
      terminalArg20 \in
        { <<<<<<TRUE>>>>, [field12 |-> [field13 |-> "1"]]>>,
          <<<<<<FALSE>>>>, [field12 |-> [field13 |-> "2"]]>>,
          <<<<<<TRUE>>>>, [field12 |-> [field13 |-> "3"]]>> } |->
        "default_OF_MODEL"
    ][
      (CHOOSE bound21 \in {(CASE Head((Head(((CASE {(Head(<<>>)
            <= (IF -var0
              > [
                (Head((LET (*
                  @type: (() => Bool);
                *)
                LocalOp22 ==
                  "model23_OF_MODEL"
                      /= (CHOOSE bound24 \in UNION ({ {[field14 |->
                            <<"default_OF_MODEL">>,
                          field15 |-> ""][
                          "field14"
                        ]},
                        ({<<"default_OF_MODEL">>} \ {<<"default_OF_MODEL">>}),
                        {(CASE FALSE -> <<"default_OF_MODEL">>
                          [] FALSE -> <<"default_OF_MODEL">>
                          [] FALSE -> <<"default_OF_MODEL">>
                          [] FALSE -> <<"default_OF_MODEL">>
                          [] FALSE -> <<"default_OF_MODEL">>
                          [] OTHER -> <<"default_OF_MODEL">>)},
                        {<<"default_OF_MODEL">>},
                        (CASE FALSE
                            -> [
                              terminalArg25 \in {1} |->
                                {<<"value1_OF_MODEL">>}
                            ])[
                          (CHOOSE bound26 \in {1}: FALSE)
                        ],
                        ((label27 :: {<<"value1_OF_MODEL">>})
                          \union (IF FALSE
                          THEN {<<"value1_OF_MODEL">>}
                          ELSE {<<"value1_OF_MODEL">>})) }):
                        [
                          terminalArg28 \in
                            { <<1, TRUE, 1, <<TRUE>>>>,
                              <<2, FALSE, 2, <<FALSE>>>>,
                              <<3, TRUE, 3, <<TRUE>>>> } |->
                            FALSE
                        ]
                          \in { [
                              indexedArg29 \in {<<1, TRUE, 1, <<TRUE>>>>} |->
                                TRUE
                            ],
                            [
                              indexedArg30 \in {<<2, FALSE, 2, <<FALSE>>>>} |->
                                FALSE
                            ],
                            [
                              indexedArg31 \in {<<3, TRUE, 3, <<TRUE>>>>} |->
                                TRUE
                            ] })[
                        1
                      ]
                IN
                <<<<<<1>>, <<2>>, <<3>>>>>>)[
                  1
                ])
                  \o <<1, 2, 3>>) EXCEPT
                  ![step] = 1
              ][
                var0
              ]
            THEN step
            ELSE 1))}
            \in { {TRUE}, {FALSE} }
            -> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>)
          \o <<<<<<TRUE>>>>, <<<<FALSE>>>>>>))))
          = <<FALSE>>
          -> <<<<<<TRUE, FALSE>>>>, [field12 |-> [field13 |-> ""]]>>)}:
        FALSE)
    ]}:
      FALSE),
    "default_OF_MODEL",
    "default_OF_MODEL",
    "default_OF_MODEL",
    "default_OF_MODEL",
    "default_OF_MODEL" }
    \notin { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }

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
