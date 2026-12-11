------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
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
Act99 ==
  var0'
      \in {([ terminalArg100 \in { "1", "2", "3" } |-> var0 ][
          (Head((IF 1073741824
              <= Len((IF label101 ::
                ((IF (CASE var0
                    -> (<<>>
                      \o SubSeq((SubSeq((IF label102 ::
                        (LET (*
                          @type: ((Set(Set(Seq(MODEL)))) => Seq(Seq({ field30: Str, field31: MODEL, field32: Bool, field33: Bool, field34: Str, field35: MODEL, field36: MODEL })));
                        *)
                        LocalOp104(parameter103) ==
                          CHOOSE bound105 \in { ((<<
                              <<
                                [field30 |-> "1",
                                  field31 |-> "value1_OF_MODEL",
                                  field32 |-> TRUE,
                                  field33 |-> TRUE,
                                  field34 |-> "1",
                                  field35 |-> "value1_OF_MODEL",
                                  field36 |-> "value1_OF_MODEL"]
                              >>, <<
                                [field30 |-> "2",
                                  field31 |-> "value2_OF_MODEL",
                                  field32 |-> FALSE,
                                  field33 |-> FALSE,
                                  field34 |-> "2",
                                  field35 |-> "value2_OF_MODEL",
                                  field36 |-> "value2_OF_MODEL"]
                              >>, <<
                                [field30 |-> "3",
                                  field31 |-> "value3_OF_MODEL",
                                  field32 |-> TRUE,
                                  field33 |-> TRUE,
                                  field34 |-> "3",
                                  field35 |-> "value3_OF_MODEL",
                                  field36 |-> "value3_OF_MODEL"]
                              >>
                            >>
                              \o <<
                                <<
                                  [field30 |-> "1",
                                    field31 |-> "value1_OF_MODEL",
                                    field32 |-> TRUE,
                                    field33 |-> TRUE,
                                    field34 |-> "1",
                                    field35 |-> "value1_OF_MODEL",
                                    field36 |-> "value1_OF_MODEL"]
                                >>, <<
                                  [field30 |-> "2",
                                    field31 |-> "value2_OF_MODEL",
                                    field32 |-> FALSE,
                                    field33 |-> FALSE,
                                    field34 |-> "2",
                                    field35 |-> "value2_OF_MODEL",
                                    field36 |-> "value2_OF_MODEL"]
                                >>, <<
                                  [field30 |-> "3",
                                    field31 |-> "value3_OF_MODEL",
                                    field32 |-> TRUE,
                                    field33 |-> TRUE,
                                    field34 |-> "3",
                                    field35 |-> "value3_OF_MODEL",
                                    field36 |-> "value3_OF_MODEL"]
                                >>
                              >>)
                              \o [field37 |->
                                  <<
                                    <<
                                      [field30 |-> "1",
                                        field31 |-> "value1_OF_MODEL",
                                        field32 |-> TRUE,
                                        field33 |-> TRUE,
                                        field34 |-> "1",
                                        field35 |-> "value1_OF_MODEL",
                                        field36 |-> "value1_OF_MODEL"]
                                    >>, <<
                                      [field30 |-> "2",
                                        field31 |-> "value2_OF_MODEL",
                                        field32 |-> FALSE,
                                        field33 |-> FALSE,
                                        field34 |-> "2",
                                        field35 |-> "value2_OF_MODEL",
                                        field36 |-> "value2_OF_MODEL"]
                                    >>, <<
                                      [field30 |-> "3",
                                        field31 |-> "value3_OF_MODEL",
                                        field32 |-> TRUE,
                                        field33 |-> TRUE,
                                        field34 |-> "3",
                                        field35 |-> "value3_OF_MODEL",
                                        field36 |-> "value3_OF_MODEL"]
                                    >>
                                  >>,
                                field38 |-> 1][
                                "field37"
                              ]),
                            (Tail((CASE FALSE
                                -> <<
                                  <<
                                    [field30 |-> "1",
                                      field31 |-> "value1_OF_MODEL",
                                      field32 |-> TRUE,
                                      field33 |-> TRUE,
                                      field34 |-> "1",
                                      field35 |-> "value1_OF_MODEL",
                                      field36 |-> "value1_OF_MODEL"]
                                  >>, <<
                                    [field30 |-> "2",
                                      field31 |-> "value2_OF_MODEL",
                                      field32 |-> FALSE,
                                      field33 |-> FALSE,
                                      field34 |-> "2",
                                      field35 |-> "value2_OF_MODEL",
                                      field36 |-> "value2_OF_MODEL"]
                                  >>, <<
                                    [field30 |-> "3",
                                      field31 |-> "value3_OF_MODEL",
                                      field32 |-> TRUE,
                                      field33 |-> TRUE,
                                      field34 |-> "3",
                                      field35 |-> "value3_OF_MODEL",
                                      field36 |-> "value3_OF_MODEL"]
                                  >>
                                >>))) }:
                            (label106(bound105) :: (1 < 1))
                              <=> Head((CASE var0 -> <<TRUE, FALSE>>
                                [] FALSE -> <<TRUE, FALSE>>
                                [] var0 -> <<TRUE, FALSE>>
                                [] FALSE -> <<TRUE, FALSE>>))
                        IN
                        LET (*
                          @type: (() => Str);
                        *)
                        LocalOp107 ==
                          [field43 |->
                              IF var0
                              THEN [field39 |-> "",
                                field40 |-> FALSE,
                                field41 |->
                                  [
                                    terminalArg108 \in { <<1>>, <<2>>, <<3>> } |->
                                      ""
                                  ],
                                field42 |-> { <<1>>, <<2>>, <<3>> }]
                              ELSE [field39 |-> "",
                                field40 |-> var0,
                                field41 |->
                                  [
                                    terminalArg109 \in { <<1>>, <<2>>, <<3>> } |->
                                      ""
                                  ],
                                field42 |-> { <<1>>, <<2>>, <<3>> }]][
                            "field43"
                          ][
                            "field39"
                          ]
                        IN
                        Head((CASE Head(<<<<TRUE>>, <<FALSE>>>>[1])
                            -> <<
                              <<<<1>>, <<TRUE>>>>, <<<<2>>, <<FALSE>>>>, <<
                                <<3>>, <<TRUE>>
                              >>
                            >>
                          [] 1 % 1
                            >= (LET (*
                              @type: (() => Bool);
                            *)
                            LocalOp110 == FALSE
                            IN
                            LET (*
                              @type: (() => { field44: Seq(Set(Int)) });
                            *)
                            LocalOp111 == [field44 |-> <<{1}, {2}, {3}>>]
                            IN
                            LET (*
                              @type: ((Seq((Str -> Str)), Str, { field45: Bool }) => Str);
                            *)
                            LocalOp115(parameter112, parameter113, parameter114) ==
                              parameter113
                            IN
                            1)
                            -> Append((CHOOSE bound116 \in { <<
                                <<<<1>>, <<TRUE>>>>
                              >>,
                              <<<<<<2>>, <<FALSE>>>>>>,
                              <<<<<<3>>, <<TRUE>>>>>> }:
                              var0), [
                              terminalArg117 \in { 1, 2, 3 } |->
                                <<<<1, 2, 3>>, <<TRUE, FALSE>>>>
                            ][
                              1
                            ]))))[
                          2
                        ][
                          (IF <<>>[
                            ([
                              terminalArg118 \in
                                { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                1
                            ][
                              "default_OF_MODEL"
                            ]
                              \div Len(<<
                                <<
                                  [field47 |-> 1,
                                    field48 |->
                                      [ indexedArg119 \in {TRUE} |-> "1" ]], <<
                                    [ indexedArg120 \in {TRUE} |-> "1" ]
                                  >>
                                >>, <<
                                  [field47 |-> 2,
                                    field48 |->
                                      [ indexedArg121 \in {FALSE} |-> "2" ]], <<
                                    [ indexedArg122 \in {FALSE} |-> "2" ]
                                  >>
                                >>, <<
                                  [field47 |-> 3,
                                    field48 |->
                                      [ indexedArg123 \in {TRUE} |-> "3" ]], <<
                                    [ indexedArg124 \in {TRUE} |-> "3" ]
                                  >>
                                >>
                              >>)
                              % (1 \div 1
                                + [field53 |->
                                    <<
                                      [field49 |-> "value1_OF_MODEL"], [field49 |->
                                          "value2_OF_MODEL"]
                                    >>,
                                  field54 |->
                                    [
                                      terminalArg125 \in { "1", "2", "3" } |->
                                        [field50 |-> FALSE,
                                          field51 |-> 1,
                                          field52 |-> 1]
                                    ],
                                  field55 |-> 1][
                                  "field55"
                                ]))
                          ]
                          THEN <<>>[
                            (CHOOSE bound126 \in { 1, 2, 3 }:
                              Head(<<TRUE, FALSE>>))
                          ][
                            "field57"
                          ]
                          ELSE (label127 ::
                            (LET (*
                              @type: (({ field60: Seq(Bool) }) => (Int -> { field46: Int }));
                            *)
                            LocalOp129(parameter128) ==
                              label130 ::
                                [
                                  terminalArg131 \in { 1, 2, 3 } |->
                                    [field46 |-> 1]
                                ]
                            IN
                            CASE var0
                                -> [
                                  terminalArg132 \in { 1, 2, 3 } |->
                                    [field46 |-> 1]
                                ]
                              [] OTHER
                                -> [
                                  terminalArg133 \in { 1, 2, 3 } |->
                                    [field46 |-> 1]
                                ]))[
                            (LET (*
                              @type: (() => Int);
                            *)
                            LocalOp134 ==
                              IF 1 > 1
                              THEN CASE FALSE -> 1 [] var0 -> 1 [] OTHER -> 1
                              ELSE 1 - 1
                            IN
                            CHOOSE bound135 \in { 1, 1, 1, 1 }: var0)
                          ])[
                            "field46"
                          ]
                        ]
                      THEN <<
                        "", <<
                          <<{"value1_OF_MODEL"}, 1, "1">>, <<
                            {"value2_OF_MODEL"}, 2, "2"
                          >>, <<{"value3_OF_MODEL"}, 3, "3">>
                        >>
                      >>
                      ELSE CASE var0
                          => (\A q136 \in {
                            (Head(<<
                              {[ indexedArg146 \in {1} |-> <<"1">> ]}, {[
                                indexedArg147 \in {2} |->
                                  <<"2">>
                              ]}, {[ indexedArg148 \in {3} |-> <<"3">> ]}
                            >>)):
                              mapped137 \in
                                { [
                                    terminalArg140 \in { "1", "2", "3" } |->
                                      ""
                                  ][
                                    ""
                                  ],
                                  [
                                    terminalArg141 \in { "1", "2", "3" } |->
                                      ""
                                  ][
                                    ""
                                  ],
                                  (Head(<<"1", "2", "3">>)),
                                  (CHOOSE bound142 \in { "1", "2", "3" }: FALSE),
                                  <<"1", "2", "3">>[1],
                                  (CHOOSE bound143 \in { "1", "2", "3" }: var0) }
                                  \union (IF 1 >= 1
                                  THEN { "", "", "", "", "", "" }
                                  ELSE { "", "", "", "" }),
                              mapped138 \in
                                { (-(1 \div 1)),
                                  1,
                                  (CASE var0 -> IF FALSE THEN 1 ELSE 1),
                                  (Head(<<1, 2, 3>>) % 1),
                                  (Head([ <<1, 2, 3>> EXCEPT ![1] = 1 ])) },
                              mapped139 \in
                                (CHOOSE bound144 \in {{ var0,
                                  FALSE,
                                  var0,
                                  FALSE,
                                  var0 }}:
                                  [
                                    terminalArg145 \in { "1", "2", "3" } |->
                                      <<TRUE, FALSE>>
                                  ][
                                    ""
                                  ][
                                    (Head(<<1, 2, 3>>))
                                  ])
                          }
                            \ { {[ indexedArg149 \in {1} |-> <<"1">> ]},
                              {[ indexedArg150 \in {2} |-> <<"2">> ]},
                              {[ indexedArg151 \in {3} |-> <<"3">> ]} }:
                            FALSE)
                          -> <<
                            "", <<
                              <<{"value1_OF_MODEL"}, 1, "1">>, <<
                                {"value2_OF_MODEL"}, 2, "2"
                              >>, <<{"value3_OF_MODEL"}, 3, "3">>
                            >>
                          >>
                        [] var0
                          -> <<
                            "", <<
                              <<{"value1_OF_MODEL"}, 1, "1">>, <<
                                {"value2_OF_MODEL"}, 2, "2"
                              >>, <<{"value3_OF_MODEL"}, 3, "3">>
                            >>
                          >>
                        [] OTHER
                          -> <<
                            "", <<
                              <<{"value1_OF_MODEL"}, 1, "1">>, <<
                                {"value2_OF_MODEL"}, 2, "2"
                              >>, <<{"value3_OF_MODEL"}, 3, "3">>
                            >>
                          >>)[
                        2
                      ], 1, 1)), 1, 1))[
                      1
                    ][
                      2
                    ]
                  [] FALSE -> 1
                  [] OTHER -> 1)
                  < 1
                THEN 1
                ELSE 1)
                  * 1
                  > 1)
              THEN <<"value1_OF_MODEL", "value2_OF_MODEL">>
              ELSE <<"value1_OF_MODEL", "value2_OF_MODEL">>))
          THEN [field28 |-> <<"1", "2", "3">>, field29 |-> var0]
          ELSE [field28 |-> <<"1", "2", "3">>, field29 |-> FALSE])[
            "field28"
          ]))
        ])}
    \/ var0' = FALSE

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = ((CASE [field61 |-> 1]["field61"] ^ 5043575
            <= Cardinality((IF (LET (*
              @type: (() => Seq(<<<<Str, Bool, Int>>, MODEL, (MODEL -> Bool), Seq(MODEL)>>));
            *)
            LocalOp152 ==
              CASE \E q153 \in IF (Head((Head((Tail((Append((CHOOSE bound154 \in
                { (CASE (LET (*
                      @type: (() => (Int -> Int));
                    *)
                    LocalOp155 ==
                      CHOOSE bound156 \in DOMAIN ([
                        arg157 \in {} |->
                          "default_OF_MODEL"
                      ])
                        \intersect { <<
                            1, FALSE, <<
                              "default_OF_MODEL", [
                                terminalArg158 \in { 1, 2 } |->
                                  1
                              ], <<"">>, <<FALSE, FALSE, "default_OF_MODEL">>, {
                              [field65 |-> 1,
                                  field66 |-> "1",
                                  field67 |-> "value1_OF_MODEL",
                                  field68 |-> "1"],
                                [field65 |-> 2,
                                  field66 |-> "2",
                                  field67 |-> "value2_OF_MODEL",
                                  field68 |-> "2"] }, { "value1_OF_MODEL",
                                "value2_OF_MODEL" }
                            >>
                          >>[
                            3
                          ][
                            2
                          ],
                          [
                            (CHOOSE bound159 \in { [
                                indexedArg160 \in {1} |->
                                  1
                              ],
                              [ indexedArg161 \in {2} |-> 2 ] }:
                              FALSE) EXCEPT
                              ![Cardinality({ <<1, "value1_OF_MODEL">>,
                                <<2, "value2_OF_MODEL">> })] =
                                IF FALSE THEN 1 ELSE 1
                          ],
                          (IF CHOOSE bound162 \in { TRUE, FALSE }: FALSE
                          THEN [ arg163 \in { 1, 2 } |-> arg163 ]
                          ELSE Head(<<
                            [ indexedArg164 \in {1} |-> 1 ], [
                              indexedArg165 \in {2} |->
                                2
                            ]
                          >>)),
                          [
                            (label166 :: [ terminalArg167 \in { 1, 2 } |-> 1 ]) EXCEPT
                              ![Cardinality({ TRUE, FALSE })] =
                                LET (*
                                  @type: (() => Bool);
                                *)
                                LocalOp168 == FALSE
                                IN
                                1
                          ] }:
                        FALSE
                    IN
                    LET (*
                      @type: ((Int, MODEL, Set(Seq(MODEL))) => Set(Bool));
                    *)
                    LocalOp172(parameter169, parameter170, parameter171) ==
                      { (Head((Head((IF FALSE THEN <<<<1>>>> ELSE <<<<1>>>>))))
                          < parameter169),
                        (((CHOOSE bound173 \in {1}: FALSE) < -1
                            \/ 1 ^ parameter169 <= Cardinality({1}))
                          /\ {(CASE FALSE
                              -> [field69 |->
                                  {[field70 |-> 1,
                                    field71 |-> TRUE,
                                    field72 |-> 1]}]
                            [] FALSE
                              -> [field69 |->
                                  {[field70 |-> 1,
                                    field71 |-> TRUE,
                                    field72 |-> 1]}]
                            [] FALSE
                              -> [field69 |->
                                  {[field70 |-> 1,
                                    field71 |-> TRUE,
                                    field72 |-> 1]}]
                            [] FALSE
                              -> [field69 |->
                                  {[field70 |-> 1,
                                    field71 |-> TRUE,
                                    field72 |-> 1]}]
                            [] FALSE
                              -> [field69 |->
                                  {[field70 |-> 1,
                                    field71 |-> TRUE,
                                    field72 |-> 1]}]
                            [] OTHER
                              -> [field69 |->
                                  {[field70 |-> 1,
                                    field71 |-> TRUE,
                                    field72 |-> 1]}])}
                            \subseteq (CHOOSE bound174 \in UNION {{{[field69 |->
                                {[field70 |-> 1,
                                  field71 |-> TRUE,
                                  field72 |-> 1]}]}}}:
                              \E q175 \in {1}: FALSE)
                          /\ (IF label176 :: FALSE
                          THEN parameter170
                          ELSE parameter170)
                            \in {parameter170}),
                        (parameter169 < -1),
                        (IsFiniteSet({(CASE <<parameter170, FALSE>>[2]
                            -> [field73 |-> "", field74 |-> 1])})),
                        (IsFiniteSet(<<
                          [
                            terminalArg177 \in
                              {[
                                indexedArg178 \in {TRUE} |->
                                  [
                                    indexedArg179 \in {<<"value1_OF_MODEL">>} |->
                                      [field76 |-> 1, field77 |-> TRUE]
                                  ]
                              ]} |->
                              {<<[field75 |-> "value1_OF_MODEL"]>>}
                          ][
                            [
                              terminalArg180 \in {TRUE} |->
                                [
                                  terminalArg181 \in {<<"value1_OF_MODEL">>} |->
                                    [field76 |-> parameter169,
                                      field77 |-> FALSE]
                                ]
                            ]
                          ]
                        >>[
                          parameter169
                        ])),
                        (IsFiniteSet({<<<<"default_OF_MODEL">>[1]>>})),
                        (<<({"value1_OF_MODEL"} \subseteq {"value1_OF_MODEL"})>>[
                          1
                        ]
                          => {
                              (""):
                                mapped182 \in
                                  {[field78 |-> {<<"value1_OF_MODEL">>}]},
                                mapped183 \in {"value1_OF_MODEL"}
                            }
                              /= DOMAIN ([field81 |->
                                  [field79 |-> <<parameter170>>,
                                    field80 |->
                                      [
                                        terminalArg184 \in {"value1_OF_MODEL"} |->
                                          "default_OF_MODEL"
                                      ]]])) }
                    IN
                    <<
                      (IF (CHOOSE bound185 \in DOMAIN <<<<1>>>>:
                        { <<1>>, <<2>>, <<3>> }
                          \subseteq { <<1>>, <<2>>, <<3>> })
                        <= Cardinality({})
                      THEN <<>>
                      ELSE IF (IF FALSE THEN 1 ELSE 1)
                        < Cardinality({ "value1_OF_MODEL", "value2_OF_MODEL" })
                      THEN (LET (*
                        @type: ((MODEL) => Seq(Seq(Bool)));
                      *)
                      LocalOp187(parameter186) == <<<<TRUE>>, <<FALSE>>>>
                      IN
                      <<<<TRUE>>, <<FALSE>>>>)
                        \o Append(<<<<TRUE>>, <<FALSE>>>>, <<TRUE, FALSE>>)
                      ELSE <<<<FALSE, FALSE, FALSE, FALSE, FALSE, FALSE>>>>)
                    >>)[
                      1
                    ][
                      ((Head(<<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>))[1][1] % 1)
                    ][
                      1
                    ]
                      -> [
                        terminalArg188 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                      ]),
                  [
                    terminalArg189 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ],
                  [
                    terminalArg190 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ],
                  [
                    terminalArg191 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ],
                  [
                    terminalArg192 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ],
                  [
                    terminalArg193 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ],
                  [
                    terminalArg194 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                  ] }:
                  FALSE)[
                  "default_OF_MODEL"
                ], <<<<1>>, <<2>>, <<3>>>>))))))))[
                  1
                ]
                  \div 1
                  < 1
                THEN { {"1"}, {"2"}, {"3"} }
                ELSE { {"1"}, {"2"}, {"3"} }:
                  FALSE
                  -> <<
                    <<
                      <<"1", TRUE, 1>>, "value1_OF_MODEL", [
                        indexedArg195 \in {"value1_OF_MODEL"} |->
                          TRUE
                      ], <<"value1_OF_MODEL">>
                    >>, <<
                      <<"2", FALSE, 2>>, "value2_OF_MODEL", [
                        indexedArg196 \in {"value2_OF_MODEL"} |->
                          FALSE
                      ], <<"value2_OF_MODEL">>
                    >>, <<
                      <<"3", TRUE, 3>>, "value3_OF_MODEL", [
                        indexedArg197 \in {"value3_OF_MODEL"} |->
                          TRUE
                      ], <<"value3_OF_MODEL">>
                    >>
                  >>
                [] FALSE
                  -> <<
                    <<
                      <<"1", TRUE, 1>>, "value1_OF_MODEL", [
                        indexedArg198 \in {"value1_OF_MODEL"} |->
                          TRUE
                      ], <<"value1_OF_MODEL">>
                    >>, <<
                      <<"2", FALSE, 2>>, "value2_OF_MODEL", [
                        indexedArg199 \in {"value2_OF_MODEL"} |->
                          FALSE
                      ], <<"value2_OF_MODEL">>
                    >>, <<
                      <<"3", TRUE, 3>>, "value3_OF_MODEL", [
                        indexedArg200 \in {"value3_OF_MODEL"} |->
                          TRUE
                      ], <<"value3_OF_MODEL">>
                    >>
                  >>
            IN
            LET (*
              @type: ((Int) => { field62: <<(Str -> MODEL), Bool>>, field63: MODEL, field64: <<Bool, MODEL>> });
            *)
            LocalOp202(parameter201) ==
              [field62 |->
                  <<
                    [
                      terminalArg203 \in { "1", "2", "3" } |->
                        "default_OF_MODEL"
                    ], FALSE
                  >>,
                field63 |-> "default_OF_MODEL",
                field64 |-> <<FALSE, "default_OF_MODEL">>]
            IN
            LET (*
              @type: ((((Set(MODEL), { field83: MODEL, field84: { field85: Str }, field86: { field87: Str }, field88: Int }, { field89: { field90: Str, field91: Bool } }) => Str), ((Bool) => Str), ((<<Bool>>, Int, Set(Int)) => Bool)) => <<Seq(Str)>>);
            *)
            LocalOp207(parameter204(_, _, _), parameter205(_), parameter206(_, _,
            _)) ==
              <<<<"1", "2", "3">>>>
            IN
            [field62 |->
                <<
                  [
                    terminalArg208 \in { "1", "2", "3" } |->
                      "default_OF_MODEL"
                  ], FALSE
                >>,
              field63 |-> "default_OF_MODEL",
              field64 |-> <<FALSE, "default_OF_MODEL">>])[
              "field64"
            ][
              1
            ]
            THEN <<
              { <<"value1_OF_MODEL", "value1_OF_MODEL", TRUE, 1>>,
                <<"value2_OF_MODEL", "value2_OF_MODEL", FALSE, 2>>,
                <<"value3_OF_MODEL", "value3_OF_MODEL", TRUE, 3>> }
            >>
            ELSE <<
              { <<"value1_OF_MODEL", "value1_OF_MODEL", TRUE, 1>>,
                <<"value2_OF_MODEL", "value2_OF_MODEL", FALSE, 2>>,
                <<"value3_OF_MODEL", "value3_OF_MODEL", TRUE, 3>> }
            >>)[
              1
            ])
            -> FALSE
          [] FALSE -> FALSE)
        \/ FALSE)
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0
        /\ (IF var0
        THEN IF (label209 ::
          (IF <<
            [
              terminalArg210 \in { 1, 2, 3 } |->
                [field98 |-> <<1, "default_OF_MODEL">>,
                  field99 |-> { 1, 2, 3 },
                  field100 |-> 1,
                  field101 |-> var0,
                  field102 |-> "default_OF_MODEL",
                  field103 |->
                    [field92 |-> "",
                      field93 |->
                        [field94 |-> 1, field95 |-> FALSE, field96 |-> 1],
                      field97 |-> <<"1", "2", "3">>]]
            ], "default_OF_MODEL", var0, <<
              {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
            >>
          >>[
            1
          ][
            [field104 |-> <<"default_OF_MODEL">>, field105 |-> 1]["field105"]
          ][
            "field101"
          ]
          THEN (LET (*
            @type: (((MODEL -> Set(Int)), Set(Int)) => <<<<<<MODEL>>>>, MODEL>>);
          *)
          LocalOp213(parameter211, parameter212) ==
            Head((CASE ~FALSE
                -> CASE { (label214 ::
                      (CASE (CASE (CASE CHOOSE bound215 \in {(Head(<<
                              [
                                indexedArg216 \in
                                  {[field108 |-> "value1_OF_MODEL"]} |->
                                  [field107 |-> [field106 |-> TRUE]]
                              ], [
                                indexedArg217 \in
                                  {[field108 |-> "value2_OF_MODEL"]} |->
                                  [field107 |-> [field106 |-> FALSE]]
                              ]
                            >>))[
                              [field108 |-> "model218_OF_MODEL"]
                            ][
                              "field107"
                            ][
                              "field106"
                            ]}:
                              TRUE
                              -> "default_OF_MODEL"
                            [] \A q219 \in { (<<
                                (LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp220 == [field115 |-> ""]["field115"]
                                IN
                                (CHOOSE bound221 \in CASE (CHOOSE bound222 \in CASE FALSE
                                      -> parameter212:
                                    CASE var0 -> FALSE
                                      [] var0 -> FALSE
                                      [] var0 -> FALSE)
                                    <= (CASE var0 -> 1) - 1 * 1
                                    -> {(CHOOSE bound223 \in { <<
                                        <<
                                          <<
                                            [field109 |-> "value1_OF_MODEL",
                                              field110 |-> {1},
                                              field111 |->
                                                [
                                                  indexedArg224 \in
                                                    {[field112 |->
                                                        "value1_OF_MODEL",
                                                      field113 |->
                                                        "value1_OF_MODEL"]} |->
                                                    "1"
                                                ],
                                              field114 |-> "1"]
                                          >>
                                        >>
                                      >>,
                                      <<
                                        <<
                                          <<
                                            [field109 |-> "value1_OF_MODEL",
                                              field110 |-> {1},
                                              field111 |->
                                                [
                                                  indexedArg225 \in
                                                    {[field112 |->
                                                        "value1_OF_MODEL",
                                                      field113 |->
                                                        "value1_OF_MODEL"]} |->
                                                    "1"
                                                ],
                                              field114 |-> "1"]
                                          >>
                                        >>
                                      >>,
                                      <<
                                        <<
                                          <<
                                            [field109 |-> "value1_OF_MODEL",
                                              field110 |-> {1},
                                              field111 |->
                                                [
                                                  indexedArg226 \in
                                                    {[field112 |->
                                                        "value1_OF_MODEL",
                                                      field113 |->
                                                        "value1_OF_MODEL"]} |->
                                                    "1"
                                                ],
                                              field114 |-> "1"]
                                          >>
                                        >>
                                      >> }:
                                      var0)}
                                  [] OTHER
                                    -> {[
                                      terminalArg227 \in
                                        { [
                                            indexedArg228 \in
                                              {"value1_OF_MODEL"} |->
                                              1
                                          ],
                                          [
                                            indexedArg229 \in
                                              {"value2_OF_MODEL"} |->
                                              2
                                          ],
                                          [
                                            indexedArg230 \in
                                              {"value3_OF_MODEL"} |->
                                              3
                                          ] } |->
                                        [
                                          terminalArg231 \in {"1"} |->
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> {1},
                                                    field111 |->
                                                      [
                                                        indexedArg232 \in
                                                          {[field112 |->
                                                              "value1_OF_MODEL",
                                                            field113 |->
                                                              "value1_OF_MODEL"]} |->
                                                          "1"
                                                      ],
                                                    field114 |-> "1"]
                                                >>
                                              >>
                                            >>
                                        ]
                                    ][
                                      [
                                        terminalArg233 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          1
                                      ]
                                    ][
                                      ""
                                    ]}:
                                  (CHOOSE bound234 \in CHOOSE bound235 \in { {[field116 |->
                                        [ indexedArg236 \in {1} |-> TRUE ],
                                      field117 |-> "value1_OF_MODEL"]},
                                    {[field116 |->
                                        [ indexedArg237 \in {2} |-> FALSE ],
                                      field117 |-> "value2_OF_MODEL"]},
                                    {[field116 |->
                                        [ indexedArg238 \in {3} |-> TRUE ],
                                      field117 |-> "value3_OF_MODEL"]} }:
                                    FALSE:
                                    1 > 1)[
                                    "field116"
                                  ][
                                    (Cardinality({ ({TRUE} \subseteq {TRUE}),
                                      (var0 => FALSE),
                                      (CASE var0 -> FALSE
                                        [] var0 -> FALSE
                                        [] OTHER -> var0) }))
                                  ])[
                                  (-2)
                                ][
                                  1
                                ])[
                                  1
                                ]
                              >>
                                \o (LET (*
                                  @type: (() => Seq({ field109: MODEL, field110: Set(Int), field111: ({ field112: MODEL, field113: MODEL } -> Str), field114: Str }));
                                *)
                                LocalOp239 ==
                                  Head((Head((Head((IF CHOOSE bound240 \in {(\A q241 \in
                                  { [
                                      terminalArg242 \in {<<<<TRUE>>>>} |->
                                        <<
                                          [field118 |-> 1,
                                            field119 |-> FALSE,
                                            field120 |-> "default_OF_MODEL"], ""
                                        >>
                                    ],
                                    [
                                      terminalArg243 \in {<<<<TRUE>>>>} |->
                                        <<
                                          [field118 |-> 1,
                                            field119 |-> var0,
                                            field120 |-> "default_OF_MODEL"], ""
                                        >>
                                    ],
                                    [
                                      terminalArg244 \in {<<<<TRUE>>>>} |->
                                        <<
                                          [field118 |-> 1,
                                            field119 |-> FALSE,
                                            field120 |-> "default_OF_MODEL"], ""
                                        >>
                                    ] }:
                                    CASE var0 -> FALSE)}:
                                    { [
                                        [
                                          terminalArg245 \in {"value1_OF_MODEL"} |->
                                            {<<1>>}
                                        ] EXCEPT
                                          !["default_OF_MODEL"] = {<<1>>}
                                      ],
                                      [
                                        terminalArg246 \in {"value1_OF_MODEL"} |->
                                          {<<1>>}
                                      ],
                                      [
                                        [
                                          terminalArg247 \in {"value1_OF_MODEL"} |->
                                            {<<1>>}
                                        ] EXCEPT
                                          !["default_OF_MODEL"] = {<<1>>}
                                      ] }
                                      \subseteq {[
                                        [
                                          terminalArg248 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            {<<1>>}
                                        ] EXCEPT
                                          !["default_OF_MODEL"] =
                                            { <<1>>, <<2>>, <<3>> }
                                      ]}
                                  THEN IF CHOOSE bound249 \in { TRUE, FALSE }:
                                    (CHOOSE bound250 \in { "value1_OF_MODEL",
                                      "value2_OF_MODEL" }:
                                      FALSE)
                                      \notin (LET (*
                                        @type: (() => Set(MODEL));
                                      *)
                                      LocalOp251 ==
                                        { "value1_OF_MODEL", "value2_OF_MODEL" }
                                      IN
                                      { "value1_OF_MODEL", "value2_OF_MODEL" })
                                  THEN [
                                    terminalArg252 \in
                                      { <<"1">>, <<"2">>, <<"3">> } |->
                                      <<
                                        <<
                                          <<
                                            <<
                                              [field109 |-> "value1_OF_MODEL",
                                                field110 |-> {1},
                                                field111 |->
                                                  [
                                                    indexedArg253 \in
                                                      {[field112 |->
                                                          "value1_OF_MODEL",
                                                        field113 |->
                                                          "value1_OF_MODEL"]} |->
                                                      "1"
                                                  ],
                                                field114 |-> "1"]
                                            >>
                                          >>
                                        >>
                                      >>
                                  ]
                                  ELSE IF var0
                                  THEN [
                                    [
                                      [
                                        [
                                          [
                                            [
                                              terminalArg266 \in
                                                { <<"1">>, <<"2">>, <<"3">> } |->
                                                <<
                                                  <<
                                                    <<
                                                      <<
                                                        [field109 |->
                                                            "value1_OF_MODEL",
                                                          field110 |-> {1},
                                                          field111 |->
                                                            [
                                                              indexedArg267 \in
                                                                {[field112 |->
                                                                    "value1_OF_MODEL",
                                                                  field113 |->
                                                                    "value1_OF_MODEL"]} |->
                                                                "1"
                                                            ],
                                                          field114 |-> "1"]
                                                      >>
                                                    >>
                                                  >>
                                                >>
                                            ] EXCEPT
                                              ![<<"">>] =
                                                <<
                                                  <<
                                                    <<
                                                      <<
                                                        [field109 |->
                                                            "value1_OF_MODEL",
                                                          field110 |-> {1},
                                                          field111 |->
                                                            [
                                                              indexedArg254 \in
                                                                {[field112 |->
                                                                    "value1_OF_MODEL",
                                                                  field113 |->
                                                                    "value1_OF_MODEL"]} |->
                                                                "1"
                                                            ],
                                                          field114 |-> "1"]
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<
                                                        [field109 |->
                                                            "value2_OF_MODEL",
                                                          field110 |-> {2},
                                                          field111 |->
                                                            [
                                                              indexedArg255 \in
                                                                {[field112 |->
                                                                    "value2_OF_MODEL",
                                                                  field113 |->
                                                                    "value2_OF_MODEL"]} |->
                                                                "2"
                                                            ],
                                                          field114 |-> "2"]
                                                      >>
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<
                                                        [field109 |->
                                                            "value3_OF_MODEL",
                                                          field110 |-> {3},
                                                          field111 |->
                                                            [
                                                              indexedArg256 \in
                                                                {[field112 |->
                                                                    "value3_OF_MODEL",
                                                                  field113 |->
                                                                    "value3_OF_MODEL"]} |->
                                                                "3"
                                                            ],
                                                          field114 |-> "3"]
                                                      >>
                                                    >>
                                                  >>
                                                >>
                                          ] EXCEPT
                                            ![<<"">>] =
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      [field109 |->
                                                          "value1_OF_MODEL",
                                                        field110 |-> {1},
                                                        field111 |->
                                                          [
                                                            indexedArg257 \in
                                                              {[field112 |->
                                                                  "value1_OF_MODEL",
                                                                field113 |->
                                                                  "value1_OF_MODEL"]} |->
                                                              "1"
                                                          ],
                                                        field114 |-> "1"]
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<
                                                      [field109 |->
                                                          "value2_OF_MODEL",
                                                        field110 |-> {2},
                                                        field111 |->
                                                          [
                                                            indexedArg258 \in
                                                              {[field112 |->
                                                                  "value2_OF_MODEL",
                                                                field113 |->
                                                                  "value2_OF_MODEL"]} |->
                                                              "2"
                                                          ],
                                                        field114 |-> "2"]
                                                    >>
                                                  >>
                                                >>, <<
                                                  <<
                                                    <<
                                                      [field109 |->
                                                          "value3_OF_MODEL",
                                                        field110 |-> {3},
                                                        field111 |->
                                                          [
                                                            indexedArg259 \in
                                                              {[field112 |->
                                                                  "value3_OF_MODEL",
                                                                field113 |->
                                                                  "value3_OF_MODEL"]} |->
                                                              "3"
                                                          ],
                                                        field114 |-> "3"]
                                                    >>
                                                  >>
                                                >>
                                              >>
                                        ] EXCEPT
                                          ![<<"">>] =
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    [field109 |->
                                                        "value1_OF_MODEL",
                                                      field110 |-> {1},
                                                      field111 |->
                                                        [
                                                          indexedArg260 \in
                                                            {[field112 |->
                                                                "value1_OF_MODEL",
                                                              field113 |->
                                                                "value1_OF_MODEL"]} |->
                                                            "1"
                                                        ],
                                                      field114 |-> "1"]
                                                  >>
                                                >>
                                              >>, <<
                                                <<
                                                  <<
                                                    [field109 |->
                                                        "value2_OF_MODEL",
                                                      field110 |-> {2},
                                                      field111 |->
                                                        [
                                                          indexedArg261 \in
                                                            {[field112 |->
                                                                "value2_OF_MODEL",
                                                              field113 |->
                                                                "value2_OF_MODEL"]} |->
                                                            "2"
                                                        ],
                                                      field114 |-> "2"]
                                                  >>
                                                >>
                                              >>, <<
                                                <<
                                                  <<
                                                    [field109 |->
                                                        "value3_OF_MODEL",
                                                      field110 |-> {3},
                                                      field111 |->
                                                        [
                                                          indexedArg262 \in
                                                            {[field112 |->
                                                                "value3_OF_MODEL",
                                                              field113 |->
                                                                "value3_OF_MODEL"]} |->
                                                            "3"
                                                        ],
                                                      field114 |-> "3"]
                                                  >>
                                                >>
                                              >>
                                            >>
                                      ] EXCEPT
                                        ![<<"">>] =
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> {1},
                                                    field111 |->
                                                      [
                                                        indexedArg263 \in
                                                          {[field112 |->
                                                              "value1_OF_MODEL",
                                                            field113 |->
                                                              "value1_OF_MODEL"]} |->
                                                          "1"
                                                      ],
                                                    field114 |-> "1"]
                                                >>
                                              >>
                                            >>, <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value2_OF_MODEL",
                                                    field110 |-> {2},
                                                    field111 |->
                                                      [
                                                        indexedArg264 \in
                                                          {[field112 |->
                                                              "value2_OF_MODEL",
                                                            field113 |->
                                                              "value2_OF_MODEL"]} |->
                                                          "2"
                                                      ],
                                                    field114 |-> "2"]
                                                >>
                                              >>
                                            >>, <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value3_OF_MODEL",
                                                    field110 |-> {3},
                                                    field111 |->
                                                      [
                                                        indexedArg265 \in
                                                          {[field112 |->
                                                              "value3_OF_MODEL",
                                                            field113 |->
                                                              "value3_OF_MODEL"]} |->
                                                          "3"
                                                      ],
                                                    field114 |-> "3"]
                                                >>
                                              >>
                                            >>
                                          >>
                                    ] EXCEPT
                                      ![<<<<"1">>, <<"2">>, <<"3">>>>[1]] =
                                        LET (*
                                          @type: (() => Seq(Seq(Seq(Seq({ field109: MODEL, field110: Set(Int), field111: ({ field112: MODEL, field113: MODEL } -> Str), field114: Str })))));
                                        *)
                                        LocalOp268 ==
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> {1},
                                                    field111 |->
                                                      [
                                                        indexedArg269 \in
                                                          {[field112 |->
                                                              "value1_OF_MODEL",
                                                            field113 |->
                                                              "value1_OF_MODEL"]} |->
                                                          "1"
                                                      ],
                                                    field114 |-> "1"]
                                                >>
                                              >>
                                            >>, <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value2_OF_MODEL",
                                                    field110 |-> {2},
                                                    field111 |->
                                                      [
                                                        indexedArg270 \in
                                                          {[field112 |->
                                                              "value2_OF_MODEL",
                                                            field113 |->
                                                              "value2_OF_MODEL"]} |->
                                                          "2"
                                                      ],
                                                    field114 |-> "2"]
                                                >>
                                              >>
                                            >>, <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value3_OF_MODEL",
                                                    field110 |-> {3},
                                                    field111 |->
                                                      [
                                                        indexedArg271 \in
                                                          {[field112 |->
                                                              "value3_OF_MODEL",
                                                            field113 |->
                                                              "value3_OF_MODEL"]} |->
                                                          "3"
                                                      ],
                                                    field114 |-> "3"]
                                                >>
                                              >>
                                            >>
                                          >>
                                        IN
                                        LET (*
                                          @type: ((Seq({ field121: Set(Str) }), { field122: Str }) => Seq(Seq(Seq(Seq({ field109: MODEL, field110: Set(Int), field111: ({ field112: MODEL, field113: MODEL } -> Str), field114: Str })))));
                                        *)
                                        LocalOp274(parameter272, parameter273) ==
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> {1},
                                                    field111 |->
                                                      [
                                                        indexedArg275 \in
                                                          {[field112 |->
                                                              "value1_OF_MODEL",
                                                            field113 |->
                                                              "value1_OF_MODEL"]} |->
                                                          "1"
                                                      ],
                                                    field114 |-> "1"]
                                                >>
                                              >>
                                            >>, <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value2_OF_MODEL",
                                                    field110 |-> {2},
                                                    field111 |->
                                                      [
                                                        indexedArg276 \in
                                                          {[field112 |->
                                                              "value2_OF_MODEL",
                                                            field113 |->
                                                              "value2_OF_MODEL"]} |->
                                                          "2"
                                                      ],
                                                    field114 |-> "2"]
                                                >>
                                              >>
                                            >>, <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value3_OF_MODEL",
                                                    field110 |-> {3},
                                                    field111 |->
                                                      [
                                                        indexedArg277 \in
                                                          {[field112 |->
                                                              "value3_OF_MODEL",
                                                            field113 |->
                                                              "value3_OF_MODEL"]} |->
                                                          "3"
                                                      ],
                                                    field114 |-> "3"]
                                                >>
                                              >>
                                            >>
                                          >>
                                        IN
                                        LET (*
                                          @type: ((MODEL) => Set(Str));
                                        *)
                                        LocalOp279(parameter278) ==
                                          { "1", "2", "3" }
                                        IN
                                        LET (*
                                          @type: (((({ field123: (Str -> Str), field124: Str }, <<Str, { field125: MODEL, field126: Bool }, Int, Seq(Int)>>, <<(MODEL -> MODEL), Str>>, Int, { field127: Seq(MODEL), field128: { field129: Int } }) => (Bool -> Seq(Bool))), { field130: { field131: Seq(Bool), field132: MODEL }, field133: { field134: (Bool -> MODEL) } }) => Int);
                                        *)
                                        LocalOp282(parameter280(_, _, _, _, _), parameter281) ==
                                          1
                                        IN
                                        <<
                                          <<
                                            <<
                                              <<
                                                [field109 |-> "value1_OF_MODEL",
                                                  field110 |-> {1},
                                                  field111 |->
                                                    [
                                                      indexedArg283 \in
                                                        {[field112 |->
                                                            "value1_OF_MODEL",
                                                          field113 |->
                                                            "value1_OF_MODEL"]} |->
                                                        "1"
                                                    ],
                                                  field114 |-> "1"]
                                              >>
                                            >>
                                          >>, <<
                                            <<
                                              <<
                                                [field109 |-> "value2_OF_MODEL",
                                                  field110 |-> {2},
                                                  field111 |->
                                                    [
                                                      indexedArg284 \in
                                                        {[field112 |->
                                                            "value2_OF_MODEL",
                                                          field113 |->
                                                            "value2_OF_MODEL"]} |->
                                                        "2"
                                                    ],
                                                  field114 |-> "2"]
                                              >>
                                            >>
                                          >>, <<
                                            <<
                                              <<
                                                [field109 |-> "value3_OF_MODEL",
                                                  field110 |-> {3},
                                                  field111 |->
                                                    [
                                                      indexedArg285 \in
                                                        {[field112 |->
                                                            "value3_OF_MODEL",
                                                          field113 |->
                                                            "value3_OF_MODEL"]} |->
                                                        "3"
                                                    ],
                                                  field114 |-> "3"]
                                              >>
                                            >>
                                          >>
                                        >>
                                  ]
                                  ELSE CHOOSE bound286 \in DOMAIN ([
                                    terminalArg287 \in
                                      { [
                                          indexedArg288 \in {<<"1">>} |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    [field109 |->
                                                        "value1_OF_MODEL",
                                                      field110 |-> {1},
                                                      field111 |->
                                                        [
                                                          indexedArg289 \in
                                                            {[field112 |->
                                                                "value1_OF_MODEL",
                                                              field113 |->
                                                                "value1_OF_MODEL"]} |->
                                                            "1"
                                                        ],
                                                      field114 |-> "1"]
                                                  >>
                                                >>
                                              >>
                                            >>
                                        ],
                                        [
                                          indexedArg290 \in {<<"2">>} |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    [field109 |->
                                                        "value2_OF_MODEL",
                                                      field110 |-> {2},
                                                      field111 |->
                                                        [
                                                          indexedArg291 \in
                                                            {[field112 |->
                                                                "value2_OF_MODEL",
                                                              field113 |->
                                                                "value2_OF_MODEL"]} |->
                                                            "2"
                                                        ],
                                                      field114 |-> "2"]
                                                  >>
                                                >>
                                              >>
                                            >>
                                        ],
                                        [
                                          indexedArg292 \in {<<"3">>} |->
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    [field109 |->
                                                        "value3_OF_MODEL",
                                                      field110 |-> {3},
                                                      field111 |->
                                                        [
                                                          indexedArg293 \in
                                                            {[field112 |->
                                                                "value3_OF_MODEL",
                                                              field113 |->
                                                                "value3_OF_MODEL"]} |->
                                                            "3"
                                                        ],
                                                      field114 |-> "3"]
                                                  >>
                                                >>
                                              >>
                                            >>
                                        ] } |->
                                      "default_OF_MODEL"
                                  ]):
                                    1 < 1
                                  ELSE CHOOSE bound294 \in label295 ::
                                    (IF FALSE
                                    THEN <<
                                      {[
                                        indexedArg296 \in {<<"1">>} |->
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> {1},
                                                    field111 |->
                                                      [
                                                        indexedArg297 \in
                                                          {[field112 |->
                                                              "value1_OF_MODEL",
                                                            field113 |->
                                                              "value1_OF_MODEL"]} |->
                                                          "1"
                                                      ],
                                                    field114 |-> "1"]
                                                >>
                                              >>
                                            >>
                                          >>
                                      ]}, {[
                                        indexedArg298 \in {<<"2">>} |->
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value2_OF_MODEL",
                                                    field110 |-> {2},
                                                    field111 |->
                                                      [
                                                        indexedArg299 \in
                                                          {[field112 |->
                                                              "value2_OF_MODEL",
                                                            field113 |->
                                                              "value2_OF_MODEL"]} |->
                                                          "2"
                                                      ],
                                                    field114 |-> "2"]
                                                >>
                                              >>
                                            >>
                                          >>
                                      ]}, {[
                                        indexedArg300 \in {<<"3">>} |->
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value3_OF_MODEL",
                                                    field110 |-> {3},
                                                    field111 |->
                                                      [
                                                        indexedArg301 \in
                                                          {[field112 |->
                                                              "value3_OF_MODEL",
                                                            field113 |->
                                                              "value3_OF_MODEL"]} |->
                                                          "3"
                                                      ],
                                                    field114 |-> "3"]
                                                >>
                                              >>
                                            >>
                                          >>
                                      ]}
                                    >>
                                    ELSE <<
                                      {[
                                        indexedArg302 \in {<<"1">>} |->
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> {1},
                                                    field111 |->
                                                      [
                                                        indexedArg303 \in
                                                          {[field112 |->
                                                              "value1_OF_MODEL",
                                                            field113 |->
                                                              "value1_OF_MODEL"]} |->
                                                          "1"
                                                      ],
                                                    field114 |-> "1"]
                                                >>
                                              >>
                                            >>
                                          >>
                                      ]}, {[
                                        indexedArg304 \in {<<"2">>} |->
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value2_OF_MODEL",
                                                    field110 |-> {2},
                                                    field111 |->
                                                      [
                                                        indexedArg305 \in
                                                          {[field112 |->
                                                              "value2_OF_MODEL",
                                                            field113 |->
                                                              "value2_OF_MODEL"]} |->
                                                          "2"
                                                      ],
                                                    field114 |-> "2"]
                                                >>
                                              >>
                                            >>
                                          >>
                                      ]}, {[
                                        indexedArg306 \in {<<"3">>} |->
                                          <<
                                            <<
                                              <<
                                                <<
                                                  [field109 |->
                                                      "value3_OF_MODEL",
                                                    field110 |-> {3},
                                                    field111 |->
                                                      [
                                                        indexedArg307 \in
                                                          {[field112 |->
                                                              "value3_OF_MODEL",
                                                            field113 |->
                                                              "value3_OF_MODEL"]} |->
                                                          "3"
                                                      ],
                                                    field114 |-> "3"]
                                                >>
                                              >>
                                            >>
                                          >>
                                      ]}
                                    >>)[
                                      (1 \div 1)
                                    ]:
                                    CHOOSE bound308 \in {(1 /= 1)}: ~bound308)[
                                    <<"">>
                                  ])))))
                                IN
                                <<
                                  [field109 |-> "value1_OF_MODEL",
                                    field110 |-> {1},
                                    field111 |->
                                      [
                                        indexedArg309 \in
                                          {[field112 |-> "value1_OF_MODEL",
                                            field113 |-> "value1_OF_MODEL"]} |->
                                          "1"
                                      ],
                                    field114 |-> "1"], [field109 |->
                                      "value2_OF_MODEL",
                                    field110 |-> {2},
                                    field111 |->
                                      [
                                        indexedArg310 \in
                                          {[field112 |-> "value2_OF_MODEL",
                                            field113 |-> "value2_OF_MODEL"]} |->
                                          "2"
                                      ],
                                    field114 |-> "2"], [field109 |->
                                      "value3_OF_MODEL",
                                    field110 |-> {3},
                                    field111 |->
                                      [
                                        indexedArg311 \in
                                          {[field112 |-> "value3_OF_MODEL",
                                            field113 |-> "value3_OF_MODEL"]} |->
                                          "3"
                                      ],
                                    field114 |-> "3"]
                                >>))[
                                ((1 - 1) ^ 1)
                              ],
                              [field109 |-> "default_OF_MODEL",
                                field110 |-> { 1, 2, 3 },
                                field111 |->
                                  [
                                    terminalArg312 \in
                                      { [field112 |-> "value1_OF_MODEL",
                                          field113 |-> "value1_OF_MODEL"],
                                        [field112 |-> "value2_OF_MODEL",
                                          field113 |-> "value2_OF_MODEL"] } |->
                                      ""
                                  ],
                                field114 |-> ""],
                              [field109 |-> "default_OF_MODEL",
                                field110 |-> parameter212,
                                field111 |->
                                  [
                                    terminalArg313 \in
                                      { [field112 |-> "value1_OF_MODEL",
                                          field113 |-> "value1_OF_MODEL"],
                                        [field112 |-> "value2_OF_MODEL",
                                          field113 |-> "value2_OF_MODEL"] } |->
                                      ""
                                  ],
                                field114 |-> ""],
                              [field109 |-> "default_OF_MODEL",
                                field110 |-> { 1, 2, 3 },
                                field111 |->
                                  [
                                    terminalArg314 \in
                                      { [field112 |-> "value1_OF_MODEL",
                                          field113 |-> "value1_OF_MODEL"],
                                        [field112 |-> "value2_OF_MODEL",
                                          field113 |-> "value2_OF_MODEL"] } |->
                                      ""
                                  ],
                                field114 |-> ""],
                              [field109 |-> "default_OF_MODEL",
                                field110 |-> parameter212,
                                field111 |->
                                  [
                                    terminalArg315 \in
                                      { [field112 |-> "value1_OF_MODEL",
                                          field113 |-> "value1_OF_MODEL"],
                                        [field112 |-> "value2_OF_MODEL",
                                          field113 |-> "value2_OF_MODEL"] } |->
                                      ""
                                  ],
                                field114 |-> ""] }:
                              var0
                              -> "default_OF_MODEL")
                            = "default_OF_MODEL"
                            -> "default_OF_MODEL"
                          [] FALSE -> "default_OF_MODEL"
                          [] var0 -> "default_OF_MODEL"
                          [] FALSE -> "default_OF_MODEL"
                          [] OTHER -> "default_OF_MODEL")
                          \notin { "value1_OF_MODEL", "value2_OF_MODEL" }
                          => var0
                          -> ""
                        [] FALSE -> "")),
                    "",
                    "",
                    "" }
                    \subseteq { "1", "2", "3" }
                    -> <<
                      <<<<<<"value1_OF_MODEL">>>>, "value1_OF_MODEL">>, <<
                        <<<<"value2_OF_MODEL">>>>, "value2_OF_MODEL"
                      >>
                    >>
                  [] var0
                    -> <<
                      <<<<<<"value1_OF_MODEL">>>>, "value1_OF_MODEL">>, <<
                        <<<<"value2_OF_MODEL">>>>, "value2_OF_MODEL"
                      >>
                    >>
              [] OTHER
                -> <<
                  <<<<<<"value1_OF_MODEL">>>>, "value1_OF_MODEL">>, <<
                    <<<<"value2_OF_MODEL">>>>, "value2_OF_MODEL"
                  >>
                >>))
          IN
          <<"value1_OF_MODEL", "value2_OF_MODEL">>)[
            1
          ]
          ELSE "default_OF_MODEL"))
          /= "default_OF_MODEL"
        THEN var0' = FALSE
        ELSE var0' \in { TRUE, FALSE }
        ELSE var0' \in { TRUE, FALSE })
        /\ step' = step + 1
        /\ FALSE
        /\ var0
        /\ FALSE
        /\ var0
        /\ FALSE)
      \/ (\E actionParam316 \in {
        filtered317 \in
          {
            filtered318 \in
              { <<
                  [
                    terminalArg319 \in
                      { [ indexedArg320 \in {"1"} |-> "1" ],
                        [ indexedArg321 \in {"2"} |-> "2" ],
                        [ indexedArg322 \in {"3"} |-> "3" ] } |->
                      { "value1_OF_MODEL", "value2_OF_MODEL" }
                  ]
                >>,
                <<
                  [
                    arg323 \in
                      CASE <<
                          (LET (*
                            @type: ((Seq(<<(MODEL -> Str), Int, Int>>)) => Bool);
                          *)
                          LocalOp325(parameter324) == var0
                          IN
                          \A q326 \in UNION {{ (CHOOSE bound327 \in (IF var0
                            THEN Head([
                              arg328 \in
                                { (DOMAIN (IF ~(CASE (((CASE var0
                                        -> <<<<<<"1">>>>>>)
                                      \o (CHOOSE bound329 \in {<<<<<<"1">>>>>>}:
                                        FALSE))[
                                      (CHOOSE bound330 \in {
                                        filtered331 \in {1}:
                                          var0
                                      }:
                                        label332(bound330) :: FALSE)
                                    ][
                                      (1
                                        * Len(<<
                                          [
                                            indexedArg333 \in {<<1>>} |->
                                              <<TRUE>>
                                          ]
                                        >>)
                                          ^ (1 * 1))
                                    ]
                                      \in {((LET (*
                                        @type: (({ field138: Set(Int) }, (Str -> Bool), MODEL) => Bool);
                                      *)
                                      LocalOp337(parameter334, parameter335, parameter336) ==
                                        \A q338 \in {TRUE}: var0
                                      IN
                                      Tail((LET (*
                                        @type: (() => Seq(Str));
                                      *)
                                      LocalOp339 == <<<<"1">>>>[1]
                                      IN
                                      <<"">>))))})
                                      /= ((CHOOSE bound340 \in {<<1>>}
                                        \union {
                                          (<<1>>):
                                            mapped341 \in
                                              {[field139 |-> "value1_OF_MODEL"]}
                                        }:
                                        ~([ terminalArg342 \in {"1"} |-> FALSE ][
                                          ""
                                        ]))[
                                        (1 - (CASE var0 -> 1))
                                      ]
                                        > 1)
                                      -> {(CHOOSE bound343 \in {
                                        (Head((CASE var0 -> <<"1">>))):
                                          mapped344 \in
                                            UNION ({{"1"}} \intersect {{"1"}}),
                                          mapped345 \in
                                            {[
                                              [
                                                terminalArg346 \in
                                                  {<<
                                                    [
                                                      indexedArg347 \in {TRUE} |->
                                                        "1"
                                                    ]
                                                  >>} |->
                                                  <<"value1_OF_MODEL">>
                                              ] EXCEPT
                                                ![<<
                                                  [
                                                    indexedArg348 \in {TRUE} |->
                                                      "1"
                                                  ]
                                                >>] =
                                                  <<"value1_OF_MODEL">>
                                            ]}
                                      }:
                                        (IF [field141 |-> "",
                                          field142 |-> FALSE,
                                          field143 |-> var0][
                                          "field142"
                                        ]
                                        THEN [
                                          terminalArg349 \in {<<"1">>} |->
                                            [field140 |-> bound343]
                                        ][
                                          <<"1">>
                                        ]
                                        ELSE <<[field140 |-> ""]>>[1])
                                          = [
                                            (LET (*
                                              @type: (() => Set(MODEL));
                                            *)
                                            LocalOp350 == {"value1_OF_MODEL"}
                                            IN
                                            LET (*
                                              @type: (() => (MODEL -> Str));
                                            *)
                                            LocalOp351 ==
                                              [
                                                terminalArg352 \in
                                                  {"value1_OF_MODEL"} |->
                                                  bound343
                                              ]
                                            IN
                                            [field140 |-> ""]) EXCEPT
                                              !["field140"] = bound343
                                          ])}
                                        \in {
                                          filtered353 \in
                                            [field144 |-> FALSE,
                                              field145 |->
                                                [
                                                  terminalArg354 \in
                                                    {<<
                                                      <<
                                                        <<1>>, "value1_OF_MODEL"
                                                      >>, <<1>>, {TRUE}
                                                    >>} |->
                                                    {{"1"}}
                                                ],
                                              field146 |-> 1,
                                              field147 |-> {1},
                                              field148 |-> var0,
                                              field149 |-> {"1"}][
                                              "field145"
                                            ][
                                              <<
                                                (Head(<<
                                                  <<<<1>>, "value1_OF_MODEL">>
                                                >>)), <<<<1>>>>[1], {FALSE}
                                              >>
                                            ]
                                              \intersect (SUBSET {(IF var0
                                              THEN ""
                                              ELSE "")}):
                                            (CASE var0
                                                -> SubSeq((CHOOSE bound355 \in {<<
                                                  TRUE
                                                >>}:
                                                  FALSE), (CASE var0 -> 1
                                                  [] FALSE -> 1
                                                  [] var0 -> 1
                                                  [] FALSE -> 1), (1 - 1))
                                              [] OTHER
                                                -> Tail(<<
                                                  <<TRUE>>, "default_OF_MODEL"
                                                >>[
                                                  1
                                                ]))[
                                              ([
                                                terminalArg356 \in {TRUE} |->
                                                  1
                                              ][
                                                var0
                                              ]
                                                - -1
                                                + ((IF FALSE THEN 1 ELSE 1) + -1))
                                            ]
                                        })
                                  THEN (LET (*
                                    @type: (() => { field151: <<{ field152: Int, field153: MODEL }>> });
                                  *)
                                  LocalOp357 == (Head(<<>>))["field154"]
                                  IN
                                  LET (*
                                    @type: (() => <<({ field136: MODEL, field137: Set(Str) } -> (Str -> <<(Str -> Str)>>)), <<Bool, MODEL, { field150: Int }>>>>);
                                  *)
                                  LocalOp358 ==
                                    LET (*
                                      @type: ((((<<Int, Int>> -> Bool) -> MODEL), Str) => <<({ field136: MODEL, field137: Set(Str) } -> (Str -> <<(Str -> Str)>>)), <<Bool, MODEL, { field150: Int }>>>>);
                                    *)
                                    LocalOp361(parameter359, parameter360) ==
                                      CASE {(Head((IF var0
                                        THEN <<<<1>>>>
                                        ELSE <<<<1>>>>)))}
                                          \subseteq (CASE [field155 |-> <<TRUE>>][
                                              "field155"
                                            ][
                                              [
                                                terminalArg362 \in {<<TRUE>>} |->
                                                  1
                                              ][
                                                <<TRUE>>
                                              ]
                                            ]
                                              -> {<<1>>}
                                            [] var0
                                              \/ (\A q363 \in {"value1_OF_MODEL"}:
                                                FALSE)
                                              -> {<<1>>})
                                          -> <<
                                            [
                                              terminalArg364 \in
                                                {[field136 |-> "value1_OF_MODEL",
                                                  field137 |-> {"1"}]} |->
                                                [
                                                  terminalArg365 \in {"1"} |->
                                                    <<
                                                      [
                                                        terminalArg366 \in {"1"} |->
                                                          parameter360
                                                      ]
                                                    >>
                                                ]
                                            ], <<
                                              var0, "default_OF_MODEL", [field150 |->
                                                  1]
                                            >>
                                          >>
                                        [] OTHER
                                          -> <<
                                            [
                                              terminalArg367 \in
                                                {[field136 |-> "value1_OF_MODEL",
                                                  field137 |-> {"1"}]} |->
                                                [
                                                  terminalArg368 \in {"1"} |->
                                                    <<
                                                      [
                                                        terminalArg369 \in {"1"} |->
                                                          ""
                                                      ]
                                                    >>
                                                ]
                                            ], <<
                                              FALSE, "default_OF_MODEL", [field150 |->
                                                  1]
                                            >>
                                          >>
                                    IN
                                    <<
                                      [
                                        terminalArg370 \in
                                          {[field136 |-> "value1_OF_MODEL",
                                            field137 |-> {"1"}]} |->
                                          [
                                            terminalArg371 \in {"1"} |->
                                              <<
                                                [
                                                  terminalArg372 \in {"1"} |->
                                                    ""
                                                ]
                                              >>
                                          ]
                                      ], <<
                                        var0, "default_OF_MODEL", [field150 |->
                                            1]
                                      >>
                                    >>
                                  IN
                                  <<
                                    [
                                      terminalArg373 \in
                                        {[field136 |-> "value1_OF_MODEL",
                                          field137 |-> {"1"}]} |->
                                        [
                                          terminalArg374 \in {"1"} |->
                                            <<
                                              [
                                                terminalArg375 \in {"1"} |->
                                                  ""
                                              ]
                                            >>
                                        ]
                                    ], <<
                                      FALSE, "default_OF_MODEL", [field150 |-> 1]
                                    >>
                                  >>)[
                                    1
                                  ]
                                  ELSE [
                                    terminalArg376 \in
                                      {[field136 |-> "value1_OF_MODEL",
                                        field137 |-> {"1"}]} |->
                                      [
                                        terminalArg377 \in {"1"} |->
                                          <<
                                            [ terminalArg378 \in {"1"} |-> "" ]
                                          >>
                                      ]
                                  ])),
                                  {[field136 |-> "value1_OF_MODEL",
                                    field137 |-> {"1"}]},
                                  {[field136 |-> "value1_OF_MODEL",
                                    field137 |-> {"1"}]},
                                  {[field136 |-> "value1_OF_MODEL",
                                    field137 |-> {"1"}]},
                                  {[field136 |-> "value1_OF_MODEL",
                                    field137 |-> {"1"}]} } |->
                                <<<<{"1"}>>, <<{"2"}>>, <<{"3"}>>>>
                            ][
                              { [field136 |-> "value1_OF_MODEL",
                                  field137 |-> {"1"}],
                                [field136 |-> "value2_OF_MODEL",
                                  field137 |-> {"2"}],
                                [field136 |-> "value3_OF_MODEL",
                                  field137 |-> {"3"}] }
                            ])
                            ELSE <<{ "1", "2", "3" }>>)[
                              1
                            ]:
                              var0),
                            "",
                            "",
                            "" }}:
                            FALSE), [field135 |->
                              [
                                terminalArg379 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  "default_OF_MODEL"
                              ]]
                        >>
                          = <<
                            var0, [field135 |->
                                [
                                  terminalArg380 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    "default_OF_MODEL"
                                ]]
                          >>
                          -> { [ indexedArg381 \in {"1"} |-> "1" ],
                            [ indexedArg382 \in {"2"} |-> "2" ],
                            [ indexedArg383 \in {"3"} |-> "3" ] }
                        [] FALSE
                          -> { [ indexedArg384 \in {"1"} |-> "1" ],
                            [ indexedArg385 \in {"2"} |-> "2" ],
                            [ indexedArg386 \in {"3"} |-> "3" ] }
                        [] OTHER
                          -> { [ indexedArg387 \in {"1"} |-> "1" ],
                            [ indexedArg388 \in {"2"} |-> "2" ],
                            [ indexedArg389 \in {"3"} |-> "3" ] } |->
                      { "value1_OF_MODEL", "value2_OF_MODEL" }
                  ]
                >> }:
              var0
          }
            \intersect { <<
                [
                  indexedArg390 \in {[ indexedArg391 \in {"1"} |-> "1" ]} |->
                    {"value1_OF_MODEL"}
                ]
              >>,
              <<
                [
                  indexedArg392 \in {[ indexedArg393 \in {"2"} |-> "2" ]} |->
                    {"value2_OF_MODEL"}
                ]
              >>,
              <<
                [
                  indexedArg394 \in {[ indexedArg395 \in {"3"} |-> "3" ]} |->
                    {"value3_OF_MODEL"}
                ]
              >> }:
          FALSE
      }:
        \E actionParam396 \in { <<<<"value1_OF_MODEL">>>>,
          <<<<"value2_OF_MODEL">>>> }:
          step < 5 /\ var0' = FALSE /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (IF var0
  THEN <<[ terminalArg1 \in { TRUE, FALSE } |-> <<TRUE, FALSE>> ]>>[1]
  ELSE LET (*
    @type: (() => <<(Seq(Bool) -> { field0: Bool })>>);
  *)
  LocalOp2 ==
    (IF step >= step
    THEN <<
      (label3 ::
        [
          [
            terminalArg95 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
              <<
                <<
                  [
                    terminalArg96 \in { <<TRUE>>, <<FALSE>> } |->
                      [field0 |-> FALSE]
                  ]
                >>
              >>
          ] EXCEPT
            ![(Head((Head((CASE \A q4 \in { ((CASE -27881 > step
                    <=> <<<<TRUE>>, <<FALSE>>>>[
                      (Len((Head((CHOOSE bound5 \in { (Head((CHOOSE bound6 \in {}:
                          { var0, FALSE, var0 } \subseteq { FALSE, var0, FALSE })))[
                          (label7 ::
                            (CHOOSE bound8 \in { <<[field1 |-> 1]>>,
                              <<[field1 |-> 2]>>,
                              <<[field1 |-> 3]>> }:
                              var0))[
                            (Len(<<"value1_OF_MODEL", "value2_OF_MODEL">>)
                              - Head(<<1, 2, 3>>))
                          ][
                            "field1"
                          ]
                        ],
                        (Head((IF (LET (*
                          @type: (() => { field4: <<Int>> });
                        *)
                        LocalOp9 == [field4 |-> <<step>>]
                        IN
                        [field2 |->
                            <<
                              [
                                terminalArg10 \in { 1, 2, 3 } |->
                                  "default_OF_MODEL"
                              ]
                            >>,
                          field3 |-> ""])
                          /= [field5 |-> 1,
                            field6 |-> "default_OF_MODEL",
                            field7 |->
                              [field2 |->
                                  <<
                                    [
                                      terminalArg11 \in { 1, 2, 3 } |->
                                        "default_OF_MODEL"
                                    ]
                                  >>,
                                field3 |-> ""]][
                            "field7"
                          ]
                        THEN <<
                          (IF FALSE
                          THEN [
                            terminalArg12 \in {"value1_OF_MODEL"} |->
                              <<<<"value1_OF_MODEL">>>>
                          ]
                          ELSE [
                            terminalArg13 \in {"value1_OF_MODEL"} |->
                              <<<<"value1_OF_MODEL">>>>
                          ]), [
                            terminalArg14 \in {"value1_OF_MODEL"} |->
                              <<<<"value1_OF_MODEL">>>>
                          ]
                        >>
                        ELSE (Head(<<
                          <<
                            <<
                              [
                                indexedArg15 \in {"value1_OF_MODEL"} |->
                                  <<<<"value1_OF_MODEL">>>>
                              ]
                            >>
                          >>, <<
                            <<
                              [
                                indexedArg16 \in {"value2_OF_MODEL"} |->
                                  <<<<"value2_OF_MODEL">>>>
                              ]
                            >>
                          >>
                        >>))[
                          (Cardinality({ [
                              indexedArg17 \in
                                {[
                                  indexedArg18 \in
                                    {[
                                      indexedArg19 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]} |->
                                    "value1_OF_MODEL"
                                ]} |->
                                1
                            ],
                            [
                              indexedArg20 \in
                                {[
                                  indexedArg21 \in
                                    {[
                                      indexedArg22 \in {2} |->
                                        "value2_OF_MODEL"
                                    ]} |->
                                    "value2_OF_MODEL"
                                ]} |->
                                2
                            ],
                            [
                              indexedArg23 \in
                                {[
                                  indexedArg24 \in
                                    {[
                                      indexedArg25 \in {3} |->
                                        "value3_OF_MODEL"
                                    ]} |->
                                    "value3_OF_MODEL"
                                ]} |->
                                3
                            ] }))
                        ])))[
                          (CASE var0
                              -> Append(<<
                                [
                                  indexedArg26 \in {"value1_OF_MODEL"} |->
                                    "value1_OF_MODEL"
                                ], [
                                  indexedArg27 \in {"value2_OF_MODEL"} |->
                                    "value2_OF_MODEL"
                                ]
                              >>, [
                                terminalArg28 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  "default_OF_MODEL"
                              ])
                            [] step > 1
                              -> label29 ::
                                <<
                                  [
                                    indexedArg30 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ], [
                                    indexedArg31 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]
                                >>)[
                            (-Cardinality({ <<"1">>, <<"2">>, <<"3">> }))
                          ][
                            ((LET (*
                              @type: (() => Set((MODEL -> Str)));
                            *)
                            LocalOp32 ==
                              { [ indexedArg33 \in {"value1_OF_MODEL"} |-> "1" ],
                                [ indexedArg34 \in {"value2_OF_MODEL"} |-> "2" ],
                                [ indexedArg35 \in {"value3_OF_MODEL"} |-> "3" ]
                              }
                            IN
                            Head((LET (*
                              @type: (((({ field10: MODEL, field8: Seq(Str), field9: Seq(Bool) }) => MODEL)) => Bool);
                            *)
                            LocalOp37(parameter36(_)) == var0
                            IN
                            LET (*
                              @type: ((Seq(Str), Int) => (Bool -> Str));
                            *)
                            LocalOp40(parameter38, parameter39) ==
                              [ terminalArg41 \in { TRUE, FALSE } |-> "" ]
                            IN
                            <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>))))[
                              1
                            ]
                          ]
                        ],
                        (IF var0
                        THEN [
                          (LET (*
                            @type: ((<<<<Seq(MODEL)>>, MODEL>>) => Str);
                          *)
                          LocalOp43(parameter42) == ""
                          IN
                          LET (*
                            @type: (() => <<(Bool -> MODEL), Seq(Seq(Seq(MODEL)))>>);
                          *)
                          LocalOp44 ==
                            <<
                              [
                                terminalArg45 \in { TRUE, FALSE } |->
                                  "default_OF_MODEL"
                              ], <<
                                <<<<"value1_OF_MODEL">>>>, <<
                                  <<"value2_OF_MODEL">>
                                >>
                              >>
                            >>
                          IN
                          LET (*
                            @type: ((Set(Int), ((Str -> <<Str, MODEL, Bool, Bool, Int, Bool>>) -> Str), (((MODEL -> MODEL) -> Int) -> Str)) => (Str -> { field11: Str }));
                          *)
                          LocalOp49(parameter46, parameter47, parameter48) ==
                            [
                              terminalArg50 \in { "1", "2", "3" } |->
                                [field11 |-> ""]
                            ]
                          IN
                          <<
                            [
                              terminalArg51 \in { TRUE, FALSE } |->
                                "default_OF_MODEL"
                            ], <<
                              <<<<"value1_OF_MODEL">>>>, <<
                                <<"value2_OF_MODEL">>
                              >>
                            >>
                          >>) EXCEPT
                            ![2] =
                              Tail(<<
                                <<<<"value1_OF_MODEL">>>>, <<
                                  <<"value2_OF_MODEL">>
                                >>
                              >>)
                        ][
                          2
                        ][
                          (LET (*
                            @type: (() => Set((Int -> Str)));
                          *)
                          LocalOp52 ==
                            CASE FALSE <=> var0
                                -> { [ terminalArg53 \in {1} |-> "" ],
                                  [ terminalArg54 \in {1} |-> "" ],
                                  [ terminalArg55 \in {1} |-> "" ] }
                          IN
                          LET (*
                            @type: ((<<Seq(<<Str, Str, Int, Int>>), { field12: Set(Bool), field13: Int, field14: MODEL }, <<MODEL>>, { field15: { field16: Int, field17: Int, field18: MODEL, field19: Int, field20: Str, field21: Bool } }, (Seq(Bool) -> Seq(Str))>>) => Int);
                          *)
                          LocalOp57(parameter56) == step
                          IN
                          (label58 :: <<step>>)[1])
                        ]
                        ELSE SubSeq((Append([
                          terminalArg59 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            <<<<"value1_OF_MODEL">>>>
                        ][
                          "default_OF_MODEL"
                        ], <<
                          "default_OF_MODEL", "default_OF_MODEL", "default_OF_MODEL"
                        >>)), step, (IF { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                          \notin { {<<<<1>>>>}, {<<<<2>>>>}, {<<<<3>>>>} }
                        THEN 32768
                        ELSE [
                          terminalArg60 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            1
                        ][
                          "default_OF_MODEL"
                        ]))
                          \o (IF label61 ::
                            (\E q62 \in { "value1_OF_MODEL", "value2_OF_MODEL" }:
                              FALSE)
                          THEN <<>>
                          ELSE SubSeq((Head(<<
                            <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>>
                          >>)), (label63 :: step), (CASE var0 -> 1)))),
                        <<
                          (Tail((CHOOSE bound64 \in (CASE FALSE
                              -> <<{<<"value1_OF_MODEL">>}, "default_OF_MODEL">>
                            [] var0
                              -> <<{<<"value1_OF_MODEL">>}, "default_OF_MODEL">>)[
                            1
                          ]:
                            var0))), [field22 |->
                              <<<<<<"value1_OF_MODEL">>>>>>[1]][
                            "field22"
                          ][
                            [
                              (IF FALSE
                              THEN [ terminalArg65 \in {1} |-> step ]
                              ELSE [ terminalArg66 \in {1} |-> 1 ]) EXCEPT
                                ![label67 :: step] = step
                            ][
                              step
                            ]
                          ], (label68 ::
                            (label69 ::
                              [
                                terminalArg70 \in
                                  {<<
                                    TRUE, [
                                      indexedArg71 \in {[field23 |-> TRUE]} |->
                                        <<
                                          "value1_OF_MODEL", "value1_OF_MODEL", "1"
                                        >>
                                    ], 1, [field24 |-> TRUE], [field25 |->
                                        [ indexedArg72 \in {1} |-> 1 ],
                                      field26 |-> {"value1_OF_MODEL"},
                                      field27 |->
                                        [
                                          indexedArg73 \in {"value1_OF_MODEL"} |->
                                            TRUE
                                        ]], "1"
                                  >>} |->
                                  [
                                    terminalArg74 \in {"value1_OF_MODEL"} |->
                                      <<"value1_OF_MODEL">>
                                  ]
                              ][
                                <<
                                  var0, [
                                    terminalArg75 \in {[field23 |-> TRUE]} |->
                                      <<
                                        "default_OF_MODEL", "default_OF_MODEL", ""
                                      >>
                                  ], 1, [field24 |-> FALSE], [field25 |->
                                      [ terminalArg76 \in {1} |-> step ],
                                    field26 |-> {"value1_OF_MODEL"},
                                    field27 |->
                                      [
                                        terminalArg77 \in {"value1_OF_MODEL"} |->
                                          var0
                                      ]], ""
                                >>
                              ]))[
                            "default_OF_MODEL"
                          ]
                        >>,
                        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                        <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>> }:
                        FALSE)))))
                    ][
                      1
                    ]
                    -> { {{1}}, {{2}}, {{3}} }
                  [] OTHER -> { {{1}}, {{2}}, {{3}} })
                  \union { {{1}}, {{2}}, {{3}} }),
                { {{1}}, {{2}}, {{3}} },
                { {{1}}, {{2}}, {{3}} } }:
                var0
                -> <<
                  <<
                    <<
                      [
                        indexedArg78 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg79 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] FALSE
                -> <<
                  <<
                    <<
                      [
                        indexedArg80 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg81 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] var0
                -> <<
                  <<
                    <<
                      [
                        indexedArg82 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg83 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] FALSE
                -> <<
                  <<
                    <<
                      [
                        indexedArg84 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg85 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] var0
                -> <<
                  <<
                    <<
                      [
                        indexedArg86 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg87 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] FALSE
                -> <<
                  <<
                    <<
                      [
                        indexedArg88 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg89 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] var0
                -> <<
                  <<
                    <<
                      [
                        indexedArg90 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg91 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>
              [] FALSE
                -> <<
                  <<
                    <<
                      [
                        indexedArg92 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>
                  >>, <<
                    <<
                      [
                        indexedArg93 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>
                  >>
                >>)))))[
              step
            ][
              "default_OF_MODEL"
            ]] =
              <<
                <<
                  [
                    terminalArg94 \in { <<TRUE>>, <<FALSE>> } |->
                      [field0 |-> var0]
                  ]
                >>
              >>
        ])[
        "default_OF_MODEL"
      ]
    >>
    ELSE <<
      <<
        <<[ terminalArg97 \in { <<TRUE>>, <<FALSE>> } |-> [field0 |-> var0] ]>>
      >>
    >>)[
      1
    ][
      1
    ]
  IN
  [ terminalArg98 \in { TRUE, FALSE } |-> <<TRUE, FALSE>> ])[
    FALSE
  ][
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
