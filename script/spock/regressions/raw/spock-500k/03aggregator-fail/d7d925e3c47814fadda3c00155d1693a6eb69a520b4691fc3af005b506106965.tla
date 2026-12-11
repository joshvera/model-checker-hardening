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
  @type: ((Set(Seq((Str -> Str)))) => Str);
*)
Op2(parameter1) ==
  (label3 ::
    [
      (CASE CASE ((label4 ::
            <<
              (Head(<<
                [
                  indexedArg5 \in {[field5 |-> {"1"}]} |->
                    <<
                      <<
                        [
                          indexedArg6 \in {1} |->
                            <<<<TRUE>>, {"value1_OF_MODEL"}, {TRUE}>>
                        ]
                      >>
                    >>
                ], [
                  indexedArg7 \in {[field5 |-> {"2"}]} |->
                    <<
                      <<
                        [
                          indexedArg8 \in {2} |->
                            <<<<FALSE>>, {"value2_OF_MODEL"}, {FALSE}>>
                        ]
                      >>
                    >>
                ], [
                  indexedArg9 \in {[field5 |-> {"3"}]} |->
                    <<
                      <<
                        [
                          indexedArg10 \in {3} |->
                            <<<<TRUE>>, {"value3_OF_MODEL"}, {TRUE}>>
                        ]
                      >>
                    >>
                ]
              >>)), [
                arg11 \in
                  { ((LET (*
                      @type: ((<<Str, MODEL>>) => Int);
                    *)
                    LocalOp13(parameter12) ==
                      LET (*
                        @type: (() => Int);
                      *)
                      LocalOp14 ==
                        [
                          [ terminalArg83 \in { "1", "2", "3" } |-> 1 ] EXCEPT
                            ![""] =
                              (IF \E q15 \in {[
                                terminalArg16 \in
                                  { <<[ indexedArg17 \in {TRUE} |-> "1" ]>>,
                                    <<[ indexedArg18 \in {FALSE} |-> "2" ]>>,
                                    <<[ indexedArg19 \in {TRUE} |-> "3" ]>> } |->
                                  [field6 |-> "",
                                    field7 |-> 1,
                                    field8 |->
                                      [
                                        terminalArg20 \in {"value1_OF_MODEL"} |->
                                          FALSE
                                      ]]
                              ]}:
                                (IF IF LET (*
                                  @type: ((Bool, <<Bool, Int, Set(MODEL)>>) => Bool);
                                *)
                                LocalOp23(parameter21, parameter22) ==
                                  parameter21
                                IN
                                (CHOOSE bound24 \in { "1", "2", "3" }: FALSE)
                                  \notin {""}
                                THEN IsFiniteSet((DOMAIN parameter12))
                                  \/ (IsFiniteSet({ TRUE, FALSE })
                                    => [field9 |-> "default_OF_MODEL",
                                      field10 |-> <<"", { 1, 2, 3 }>>,
                                      field11 |-> FALSE]
                                      /= [field9 |-> "default_OF_MODEL",
                                        field10 |-> <<"", { 1, 2, 3 }>>,
                                        field11 |-> FALSE])
                                  \/ (LET (*
                                    @type: ((MODEL, Seq(Set(Int)), ((Int) => (Seq(MODEL) -> { field12: MODEL }))) => Str);
                                  *)
                                  LocalOp28(parameter25, parameter26, parameter27(_)) ==
                                    ""
                                  IN
                                  "")
                                    = <<"1", "2", "3">>[1]
                                ELSE [
                                    terminalArg29 \in
                                      { [field13 |-> <<<<"1", TRUE>>>>,
                                          field14 |-> 1,
                                          field15 |->
                                            [field16 |->
                                                [
                                                  indexedArg30 \in {TRUE} |->
                                                    "value1_OF_MODEL"
                                                ]]],
                                        [field13 |-> <<<<"2", FALSE>>>>,
                                          field14 |-> 2,
                                          field15 |->
                                            [field16 |->
                                                [
                                                  indexedArg31 \in {FALSE} |->
                                                    "value2_OF_MODEL"
                                                ]]],
                                        [field13 |-> <<<<"3", TRUE>>>>,
                                          field14 |-> 3,
                                          field15 |->
                                            [field16 |->
                                                [
                                                  indexedArg32 \in {TRUE} |->
                                                    "value3_OF_MODEL"
                                                ]]] } |->
                                      FALSE
                                  ][
                                    [field13 |-> <<<<"", FALSE>>>>,
                                      field14 |-> 1,
                                      field15 |->
                                        [field16 |->
                                            [
                                              terminalArg33 \in { TRUE, FALSE } |->
                                                "default_OF_MODEL"
                                            ]]]
                                  ]
                                  => (LET (*
                                    @type: (() => Int);
                                  *)
                                  LocalOp34 == 1
                                  IN
                                  1)
                                    > <<1, 2, 3>>[1]
                                THEN CASE IsFiniteSet({<<<<<<TRUE, FALSE>>>>>>})
                                    -> (Tail(<<
                                      <<
                                        <<
                                          TRUE, [ indexedArg35 \in {1} |-> "1" ]
                                        >>
                                      >>, <<
                                        <<
                                          FALSE, [
                                            indexedArg36 \in {2} |->
                                              "2"
                                          ]
                                        >>
                                      >>, <<
                                        <<
                                          TRUE, [ indexedArg37 \in {3} |-> "3" ]
                                        >>
                                      >>
                                    >>)
                                      \o (LET (*
                                        @type: (() => (Str -> <<MODEL>>));
                                      *)
                                      LocalOp38 ==
                                        [
                                          terminalArg39 \in { "1", "2", "3" } |->
                                            <<"default_OF_MODEL">>
                                        ]
                                      IN
                                      <<
                                        <<
                                          <<
                                            TRUE, [
                                              indexedArg40 \in {1} |->
                                                "1"
                                            ]
                                          >>
                                        >>, <<
                                          <<
                                            FALSE, [
                                              indexedArg41 \in {2} |->
                                                "2"
                                            ]
                                          >>
                                        >>, <<
                                          <<
                                            TRUE, [
                                              indexedArg42 \in {3} |->
                                                "3"
                                            ]
                                          >>
                                        >>
                                      >>))[
                                      (Len(<<
                                        [
                                          indexedArg43 \in {1} |->
                                            "value1_OF_MODEL"
                                        ], [
                                          indexedArg44 \in {2} |->
                                            "value2_OF_MODEL"
                                        ], [
                                          indexedArg45 \in {3} |->
                                            "value3_OF_MODEL"
                                        ]
                                      >>)
                                        ^ (1 % 1))
                                    ]
                                  [] (IF FALSE
                                  THEN [field17 |-> FALSE]
                                  ELSE [field17 |-> FALSE])[
                                    "field17"
                                  ]
                                    <=> 1 ^ 1 > -1
                                    -> <<
                                      <<
                                        FALSE, [
                                          terminalArg46 \in { 1, 2, 3 } |->
                                            ""
                                        ]
                                      >>
                                    >>
                                  [] LET (*
                                    @type: (() => Bool);
                                  *)
                                  LocalOp47 ==
                                    Head((CHOOSE bound48 \in { <<TRUE>>,
                                      <<FALSE>> }:
                                      FALSE))
                                  IN
                                  LET (*
                                    @type: ((MODEL) => Str);
                                  *)
                                  LocalOp50(parameter49) == ""
                                  IN
                                  (CHOOSE bound51 \in { 1, 2, 3 }: FALSE)
                                    < Len(<<"1", "2", "3">>)
                                    -> (CHOOSE bound52 \in DOMAIN ([
                                      terminalArg53 \in
                                        { <<
                                            <<
                                              <<
                                                TRUE, [
                                                  indexedArg54 \in {1} |->
                                                    "1"
                                                ]
                                              >>
                                            >>
                                          >>,
                                          <<
                                            <<
                                              <<
                                                FALSE, [
                                                  indexedArg55 \in {2} |->
                                                    "2"
                                                ]
                                              >>
                                            >>
                                          >>,
                                          <<
                                            <<
                                              <<
                                                TRUE, [
                                                  indexedArg56 \in {3} |->
                                                    "3"
                                                ]
                                              >>
                                            >>
                                          >> } |->
                                        <<[field18 |-> 1]>>
                                    ]):
                                      1 > 1)[
                                      1
                                    ]
                                  [] <<FALSE>>[1]
                                    -> Head((Tail([
                                      <<
                                        <<
                                          <<
                                            TRUE, [
                                              indexedArg57 \in {1} |->
                                                "1"
                                            ]
                                          >>
                                        >>, <<
                                          <<
                                            FALSE, [
                                              indexedArg58 \in {2} |->
                                                "2"
                                            ]
                                          >>
                                        >>, <<
                                          <<
                                            TRUE, [
                                              indexedArg59 \in {3} |->
                                                "3"
                                            ]
                                          >>
                                        >>
                                      >> EXCEPT
                                        ![1] =
                                          <<
                                            <<
                                              FALSE, [
                                                terminalArg60 \in { 1, 2, 3 } |->
                                                  ""
                                              ]
                                            >>
                                          >>
                                    ])))
                                  [] Head(<<
                                      [
                                        indexedArg61 \in
                                          {[
                                            indexedArg62 \in {<<1, TRUE, 1>>} |->
                                              <<"value1_OF_MODEL">>
                                          ]} |->
                                          1
                                      ], [
                                        indexedArg63 \in
                                          {[
                                            indexedArg64 \in {<<2, FALSE, 2>>} |->
                                              <<"value2_OF_MODEL">>
                                          ]} |->
                                          2
                                      ], [
                                        indexedArg65 \in
                                          {[
                                            indexedArg66 \in {<<3, TRUE, 3>>} |->
                                              <<"value3_OF_MODEL">>
                                          ]} |->
                                          3
                                      ]
                                    >>)
                                      = [
                                        terminalArg67 \in { "1", "2", "3" } |->
                                          [
                                            terminalArg68 \in
                                              {[
                                                indexedArg69 \in
                                                  {<<1, TRUE, 1>>} |->
                                                  <<"value1_OF_MODEL">>
                                              ]} |->
                                              1
                                          ]
                                      ][
                                        ""
                                      ]
                                    -> <<
                                      <<
                                        FALSE, [
                                          terminalArg70 \in { 1, 2, 3 } |->
                                            ""
                                        ]
                                      >>
                                    >>
                                  [] <<
                                    <<
                                      [field19 |->
                                          [
                                            indexedArg71 \in
                                              {[field20 |-> "value1_OF_MODEL"]} |->
                                              <<"value1_OF_MODEL">>
                                          ],
                                        field21 |-> TRUE]
                                    >>, <<
                                      [field19 |->
                                          [
                                            indexedArg72 \in
                                              {[field20 |-> "value2_OF_MODEL"]} |->
                                              <<"value2_OF_MODEL">>
                                          ],
                                        field21 |-> FALSE]
                                    >>
                                  >>[
                                    1
                                  ][
                                    1
                                  ]
                                    \notin {<<
                                      [field22 |-> { TRUE, FALSE },
                                        field23 |-> FALSE,
                                        field24 |-> FALSE,
                                        field25 |-> { "1", "2", "3" },
                                        field26 |-> [field27 |-> ""],
                                        field28 |->
                                          <<
                                            "default_OF_MODEL", "default_OF_MODEL",
                                            "default_OF_MODEL"
                                          >>,
                                        field29 |->
                                          [
                                            terminalArg73 \in { "1", "2", "3" } |->
                                              "default_OF_MODEL"
                                          ]], [field19 |->
                                          [
                                            terminalArg74 \in
                                              { [field20 |-> "value1_OF_MODEL"],
                                                [field20 |-> "value2_OF_MODEL"] } |->
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>
                                          ],
                                        field21 |-> FALSE]
                                    >>[
                                      2
                                    ]}
                                    -> (SubSeq([field30 |->
                                        <<
                                          <<
                                            <<
                                              TRUE, [
                                                indexedArg75 \in {1} |->
                                                  "1"
                                              ]
                                            >>
                                          >>, <<
                                            <<
                                              FALSE, [
                                                indexedArg76 \in {2} |->
                                                  "2"
                                              ]
                                            >>
                                          >>, <<
                                            <<
                                              TRUE, [
                                                indexedArg77 \in {3} |->
                                                  "3"
                                              ]
                                            >>
                                          >>
                                        >>][
                                      "field30"
                                    ], (1 % 1), [field31 |-> 1]["field31"]))[
                                      (Len([
                                        terminalArg78 \in
                                          { <<
                                              [
                                                indexedArg79 \in
                                                  {<<"value1_OF_MODEL">>} |->
                                                  [field32 |-> "value1_OF_MODEL",
                                                    field33 |-> TRUE]
                                              ], TRUE, TRUE
                                            >>,
                                            <<
                                              [
                                                indexedArg80 \in
                                                  {<<"value2_OF_MODEL">>} |->
                                                  [field32 |-> "value2_OF_MODEL",
                                                    field33 |-> FALSE]
                                              ], FALSE, FALSE
                                            >> } |->
                                          <<"1", "2">>
                                      ][
                                        <<
                                          [
                                            terminalArg81 \in
                                              { <<"value1_OF_MODEL">>,
                                                <<"value2_OF_MODEL">> } |->
                                              [field32 |-> "default_OF_MODEL",
                                                field33 |-> FALSE]
                                          ], FALSE, FALSE
                                        >>
                                      ]))
                                    ]
                                ELSE CASE (IF FALSE
                                  THEN [field35 |-> FALSE,
                                    field36 |->
                                      { [field34 |-> TRUE], [field34 |-> FALSE] }]
                                  ELSE [field35 |-> FALSE,
                                    field36 |->
                                      { [field34 |-> TRUE], [field34 |-> FALSE] }])[
                                    "field35"
                                  ]
                                    -> <<
                                      <<
                                        FALSE, [
                                          terminalArg82 \in { 1, 2, 3 } |->
                                            ""
                                        ]
                                      >>
                                    >>)[
                                  1
                                ][
                                  1
                                ]
                              THEN 1
                              ELSE 1)
                                \div 1
                        ][
                          ""
                        ]
                      IN
                      1
                    IN
                    Head(<<
                      [field5 |-> {"1"}], [field5 |-> {"2"}], [field5 |-> {"3"}]
                    >>))),
                    [field5 |-> { "1", "2", "3" }],
                    [field5 |-> { "1", "2", "3" }],
                    [field5 |-> { "1", "2", "3" }],
                    [field5 |-> { "1", "2", "3" }],
                    [field5 |-> { "1", "2", "3" }] } |->
                  <<
                    <<
                      [
                        indexedArg84 \in {1} |->
                          <<<<TRUE>>, {"value1_OF_MODEL"}, {TRUE}>>
                      ], [
                        indexedArg85 \in {2} |->
                          <<<<FALSE>>, {"value2_OF_MODEL"}, {FALSE}>>
                      ], [
                        indexedArg86 \in {3} |->
                          <<<<TRUE>>, {"value3_OF_MODEL"}, {TRUE}>>
                      ]
                    >>
                  >>
              ]
            >>[
              1
            ][
              [field5 |-> { "1", "2", "3" }]
            ][
              1
            ])[
            1
          ]
            \notin { [
                indexedArg87 \in {1} |->
                  <<<<TRUE>>, {"value1_OF_MODEL"}, {TRUE}>>
              ],
              [
                indexedArg88 \in {2} |->
                  <<<<FALSE>>, {"value2_OF_MODEL"}, {FALSE}>>
              ],
              [
                indexedArg89 \in {3} |->
                  <<<<TRUE>>, {"value3_OF_MODEL"}, {TRUE}>>
              ] })
            \notin { TRUE, FALSE }
            -> FALSE
          -> [
            terminalArg90 \in
              { [field3 |-> TRUE, field4 |-> "1"],
                [field3 |-> FALSE, field4 |-> "2"],
                [field3 |-> TRUE, field4 |-> "3"] } |->
              [field2 |-> [field0 |-> <<"default_OF_MODEL">>, field1 |-> ""]]
          ])[
        [field3 |-> FALSE, field4 |-> ""]
      ] EXCEPT
        !["field2"] = [field0 |-> <<"default_OF_MODEL">>, field1 |-> ""]
    ])[
    "field2"
  ][
    "field1"
  ]

(*
  @type: ((Bool) => Bool);
*)
Act160(actionArg159) ==
  IF (IF LET (*
    @type: ((((MODEL) => MODEL), Seq(<<<<MODEL, MODEL>>>>), MODEL) => Bool);
  *)
  LocalOp164(parameter161(_), parameter162, parameter163) ==
    IsFiniteSet({[field66 |->
        IsFiniteSet([
          [
            [
              terminalArg289 \in
                { [ indexedArg290 \in {TRUE} |-> 1 ],
                  [ indexedArg291 \in {FALSE} |-> 2 ],
                  [ indexedArg292 \in {TRUE} |-> 3 ] } |->
                { "1", "2", "3" }
            ] EXCEPT
              ![Head((Head((Head((label165 ::
                (CASE Head((IF IF { (LET (*
                      @type: (() => Set(Seq(Seq(MODEL))));
                    *)
                    LocalOp166 ==
                      {(LET (*
                        @type: (() => <<Seq(Seq(MODEL))>>);
                      *)
                      LocalOp167 ==
                        label168 ::
                          (CASE { {[
                                  indexedArg169 \in {"value1_OF_MODEL"} |->
                                    TRUE
                                ]},
                                {[
                                  indexedArg170 \in {"value2_OF_MODEL"} |->
                                    FALSE
                                ]} }
                                = { {[
                                    indexedArg171 \in {"value1_OF_MODEL"} |->
                                      TRUE
                                  ]},
                                  {[
                                    indexedArg172 \in {"value2_OF_MODEL"} |->
                                      FALSE
                                  ]} }
                              -> LET (*
                                @type: (() => Seq((MODEL -> <<MODEL, Str, Str>>)));
                              *)
                              LocalOp173 ==
                                <<
                                  [
                                    terminalArg174 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<parameter163, var0, "">>
                                  ], [
                                    terminalArg175 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<"default_OF_MODEL", var0, "">>
                                  ], [
                                    terminalArg176 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<parameter163, var0, "">>
                                  ], [
                                    terminalArg177 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<"default_OF_MODEL", var0, "">>
                                  ], [
                                    terminalArg178 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<parameter163, var0, "">>
                                  ]
                                >>
                              IN
                              <<
                                [
                                  indexedArg179 \in {TRUE} |->
                                    <<<<<<"value1_OF_MODEL">>>>>>
                                ], [
                                  indexedArg180 \in {FALSE} |->
                                    <<<<<<"value2_OF_MODEL">>>>>>
                                ]
                              >>[
                                1
                              ]
                            [] actionArg159
                              -> (LET (*
                                @type: ((Bool) => Str);
                              *)
                              LocalOp182(parameter181) == var0
                              IN
                              [
                                terminalArg183 \in
                                  { [
                                      indexedArg184 \in {"1"} |->
                                        <<"value1_OF_MODEL", "1">>
                                    ],
                                    [
                                      indexedArg185 \in {"2"} |->
                                        <<"value2_OF_MODEL", "2">>
                                    ],
                                    [
                                      indexedArg186 \in {"3"} |->
                                        <<"value3_OF_MODEL", "3">>
                                    ] } |->
                                  [
                                    terminalArg187 \in { TRUE, FALSE } |->
                                      <<
                                        <<
                                          <<"value1_OF_MODEL">>, <<
                                            "value2_OF_MODEL"
                                          >>
                                        >>
                                      >>
                                  ]
                              ])[
                                [field88 |-> [field85 |-> 1],
                                  field89 |->
                                    [
                                      terminalArg188 \in { "1", "2", "3" } |->
                                        <<"default_OF_MODEL", "">>
                                    ],
                                  field90 |->
                                    [
                                      terminalArg189 \in { {"1"}, {"2"}, {"3"} } |->
                                        { TRUE, FALSE }
                                    ],
                                  field91 |->
                                    [field86 |-> { 1, 2, 3 },
                                      field87 |-> parameter163],
                                  field92 |-> <<"1", "2", "3">>,
                                  field93 |-> <<1, 2, 3>>,
                                  field94 |-> { "1", "2", "3" }][
                                  "field89"
                                ]
                              ])[
                            (IsFiniteSet({ "value1_OF_MODEL", "value2_OF_MODEL" }))
                          ]
                      IN
                      <<<<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>>>)[
                        1
                      ]}
                    IN
                    label190 :: (label191 :: <<>>))[
                      (SubSeq((Head((Append((label192 ::
                        (LET (*
                          @type: ((MODEL, Str) => <<Seq(Seq({ field95: Int }))>>);
                        *)
                        LocalOp195(parameter193, parameter194) ==
                          label196 ::
                            <<
                              <<
                                <<[field95 |-> 1]>>, <<[field95 |-> 2]>>, <<
                                  [field95 |-> 3]
                                >>
                              >>
                            >>
                        IN
                        <<
                          <<
                            <<[field95 |-> 1]>>, <<[field95 |-> 2]>>, <<
                              [field95 |-> 3]
                            >>
                          >>
                        >>)[
                          1
                        ]), ((IF parameter163
                        /= Head(<<"value1_OF_MODEL", "value2_OF_MODEL">>)
                      THEN <<
                        (label197 :: [field95 |-> 1]), (IF FALSE
                        THEN [field95 |-> 1]
                        ELSE [field95 |-> 1])
                      >>
                      ELSE Head([field96 |->
                          <<
                            <<[field95 |-> 1]>>, <<[field95 |-> 2]>>, <<
                              [field95 |-> 3]
                            >>
                          >>][
                        "field96"
                      ]))
                        \o [field97 |-> 1,
                          field98 |->
                            <<
                              <<
                                <<[field95 |-> 1]>>, <<[field95 |-> 2]>>, <<
                                  [field95 |-> 3]
                                >>
                              >>
                            >>][
                          "field98"
                        ][
                          1
                        ][
                          (CHOOSE bound198 \in {
                            (1):
                              mapped199 \in { "1", "2", "3" }
                          }:
                            actionArg159)
                        ]))))), ((LET (*
                        @type: (() => Int);
                      *)
                      LocalOp200 ==
                        (CASE CASE label201 :: actionArg159 -> ~FALSE
                            [] actionArg159 \notin { TRUE, FALSE }
                              -> <<TRUE, FALSE>>[1]
                            [] OTHER
                              -> [field101 |->
                                  <<
                                    <<"1", TRUE, 1>>, <<"2", FALSE, 2>>, <<
                                      "3", TRUE, 3
                                    >>
                                  >>,
                                field102 |-> [field99 |-> 1],
                                field103 |-> FALSE,
                                field104 |-> <<1>>,
                                field105 |->
                                  <<
                                    [ indexedArg202 \in {"1"} |-> 1 ], [
                                      indexedArg203 \in {"2"} |->
                                        2
                                    ], [ indexedArg204 \in {"3"} |-> 3 ]
                                  >>,
                                field106 |-> { <<1>>, <<2>>, <<3>> },
                                field107 |-> var0,
                                field108 |-> [field100 |-> ""]][
                                "field103"
                              ]
                            -> (LET (*
                              @type: ((Str) => <<{ field109: Str, field110: { field111: Bool, field112: MODEL, field113: MODEL } }, Int, Str, (Set(Int) -> (MODEL -> Bool))>>);
                            *)
                            LocalOp206(parameter205) ==
                              <<
                                [field109 |-> "",
                                  field110 |->
                                    [field111 |-> actionArg159,
                                      field112 |-> "default_OF_MODEL",
                                      field113 |-> parameter163]], 1, parameter205,
                                [
                                  terminalArg207 \in { {1}, {2}, {3} } |->
                                    [
                                      terminalArg208 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        FALSE
                                    ]
                                ]
                              >>
                            IN
                            LET (*
                              @type: ((Int, Int) => MODEL);
                            *)
                            LocalOp211(parameter209, parameter210) ==
                              "default_OF_MODEL"
                            IN
                            LET (*
                              @type: (() => Set(Bool));
                            *)
                            LocalOp212 == { TRUE, FALSE }
                            IN
                            <<
                              [field109 |-> var0,
                                field110 |->
                                  [field111 |-> actionArg159,
                                    field112 |-> parameter163,
                                    field113 |-> "default_OF_MODEL"]], 1, "", [
                                terminalArg213 \in { {1}, {2}, {3} } |->
                                  [
                                    terminalArg214 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      FALSE
                                  ]
                              ]
                            >>)[
                              2
                            ])
                          + (CHOOSE bound215 \in 1 .. 1 \ {1}:
                            [field114 |-> actionArg159,
                              field115 |-> { "1", "2", "3" }][
                              "field114"
                            ]
                              <=> [field124 |-> [field116 |-> parameter163],
                                field125 |->
                                  [field117 |-> FALSE,
                                    field118 |-> <<TRUE, FALSE>>,
                                    field119 |-> bound215,
                                    field120 |-> actionArg159,
                                    field121 |-> 1,
                                    field122 |-> bound215,
                                    field123 |-> FALSE],
                                field126 |-> actionArg159][
                                "field126"
                              ])
                      IN
                      LET (*
                        @type: (() => Int);
                      *)
                      LocalOp216 ==
                        [
                          terminalArg217 \in
                            { [
                                indexedArg218 \in
                                  {[field133 |-> "1", field134 |-> TRUE]} |->
                                  [field135 |-> "1",
                                    field136 |-> "1",
                                    field137 |-> 1]
                              ],
                              [
                                indexedArg219 \in
                                  {[field133 |-> "2", field134 |-> FALSE]} |->
                                  [field135 |-> "2",
                                    field136 |-> "2",
                                    field137 |-> 2]
                              ],
                              [
                                indexedArg220 \in
                                  {[field133 |-> "3", field134 |-> TRUE]} |->
                                  [field135 |-> "3",
                                    field136 |-> "3",
                                    field137 |-> 3]
                              ] } |->
                            [
                              terminalArg221 \in { TRUE, FALSE } |->
                                [field131 |->
                                    [
                                      terminalArg222 \in { {TRUE}, {FALSE} } |->
                                        [field127 |-> FALSE,
                                          field128 |-> "default_OF_MODEL",
                                          field129 |-> var0,
                                          field130 |-> parameter163]
                                    ],
                                  field132 |-> 1]
                            ]
                        ][
                          [
                            terminalArg223 \in
                              { [field133 |-> "1", field134 |-> TRUE],
                                [field133 |-> "2", field134 |-> FALSE],
                                [field133 |-> "3", field134 |-> TRUE] } |->
                              [field135 |-> "",
                                field136 |-> var0,
                                field137 |-> 1]
                          ]
                        ][
                          (Head(<<TRUE, FALSE>>))
                        ][
                          "field132"
                        ]
                          \div Len((IF label224 :: actionArg159
                          THEN <<
                            <<"1", TRUE, "1">>, <<"2", FALSE, "2">>, <<
                              "3", TRUE, "3"
                            >>
                          >>
                            \o <<
                              <<"1", TRUE, "1">>, <<"2", FALSE, "2">>, <<
                                "3", TRUE, "3"
                              >>
                            >>
                          ELSE SubSeq(<<
                            <<"1", TRUE, "1">>, <<"2", FALSE, "2">>, <<
                              "3", TRUE, "3"
                            >>
                          >>, 1, 1)))
                      IN
                      LET (*
                        @type: ((Bool, Set(Set(Str)), ((MODEL, Int) => ({ field138: Str } -> Str))) => (Str -> MODEL));
                      *)
                      LocalOp228(parameter225, parameter226, parameter227(_, _)) ==
                        [
                          [
                            (LET (*
                              @type: ((Bool, Int, Int) => (Str -> MODEL));
                            *)
                            LocalOp247(parameter244, parameter245, parameter246) ==
                              (Append(<<
                                [
                                  indexedArg248 \in {"1"} |->
                                    "value1_OF_MODEL"
                                ], [
                                  indexedArg249 \in {"2"} |->
                                    "value2_OF_MODEL"
                                ], [
                                  indexedArg250 \in {"3"} |->
                                    "value3_OF_MODEL"
                                ]
                              >>, [
                                terminalArg251 \in { "1", "2", "3" } |->
                                  parameter163
                              ]))[
                                (parameter246 * 1)
                              ]
                            IN
                            LET (*
                              @type: (() => Bool);
                            *)
                            LocalOp252 ==
                              LET (*
                                @type: (() => Bool);
                              *)
                              LocalOp253 ==
                                <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                  = <<"value1_OF_MODEL", "value2_OF_MODEL">>
                              IN
                              Head(<<TRUE, FALSE>>)
                            IN
                            CASE 1 < 1
                                -> [
                                  arg254 \in { "1", "2", "3" } |->
                                    "default_OF_MODEL"
                                ]
                              [] 1 < 1
                                -> CHOOSE bound255 \in { [
                                    indexedArg256 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [
                                    indexedArg257 \in {"2"} |->
                                      "value2_OF_MODEL"
                                  ],
                                  [
                                    indexedArg258 \in {"3"} |->
                                      "value3_OF_MODEL"
                                  ] }:
                                  parameter225) EXCEPT
                              ![var0] =
                                (LET (*
                                  @type: (({ field141: Int }, { field142: Seq(Seq(Bool)) }, Bool, Seq(MODEL), Str) => { field139: MODEL, field140: <<(Str -> Str), Str, Set(Bool)>> });
                                *)
                                LocalOp234(parameter229, parameter230, parameter231,
                                parameter232, parameter233) ==
                                  <<
                                    [field139 |-> "value1_OF_MODEL",
                                      field140 |->
                                        <<
                                          [ indexedArg235 \in {"1"} |-> "1" ], "1",
                                          {TRUE}
                                        >>], [field139 |-> "value2_OF_MODEL",
                                      field140 |->
                                        <<
                                          [ indexedArg236 \in {"2"} |-> "2" ], "2",
                                          {FALSE}
                                        >>], [field139 |-> "value3_OF_MODEL",
                                      field140 |->
                                        <<
                                          [ indexedArg237 \in {"3"} |-> "3" ], "3",
                                          {TRUE}
                                        >>]
                                  >>[
                                    1
                                  ]
                                IN
                                LET (*
                                  @type: ((Set(Str)) => { field143: Int, field144: Int, field145: (MODEL -> (Int -> Int)), field146: MODEL });
                                *)
                                LocalOp239(parameter238) ==
                                  [
                                    terminalArg240 \in { TRUE, FALSE } |->
                                      [field143 |-> 1,
                                        field144 |-> 1,
                                        field145 |->
                                          [
                                            terminalArg241 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [
                                                terminalArg242 \in { 1, 2, 3 } |->
                                                  1
                                              ]
                                          ],
                                        field146 |-> "default_OF_MODEL"]
                                  ][
                                    FALSE
                                  ]
                                IN
                                [field139 |-> parameter163,
                                  field140 |->
                                    <<
                                      [
                                        terminalArg243 \in { "1", "2", "3" } |->
                                          ""
                                      ], var0, { TRUE, FALSE }
                                    >>])[
                                  "field139"
                                ]
                          ] EXCEPT
                            ![""] = "default_OF_MODEL"
                        ]
                      IN
                      CHOOSE bound259 \in { (CASE FALSE -> 1 % 1
                          [] OTHER -> 1 % 1),
                        [field147 |-> 1]["field147"],
                        1,
                        1,
                        1 }:
                        actionArg159)
                        % 1), 1))[
                        1
                      ][
                        "field95"
                      ]
                    ][
                      1
                    ],
                    <<
                      [
                        indexedArg260 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ], [
                        indexedArg261 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>,
                    <<
                      [
                        indexedArg262 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ], [
                        indexedArg263 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>,
                    <<
                      [
                        indexedArg264 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ], [
                        indexedArg265 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >>,
                    <<
                      [
                        indexedArg266 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ], [
                        indexedArg267 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >> }
                    \subseteq { <<
                        [
                          indexedArg268 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ]
                      >>,
                      <<
                        [
                          indexedArg269 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ]
                      >> }
                  THEN FALSE
                  ELSE actionArg159
                  THEN <<TRUE, FALSE>>
                  ELSE <<TRUE, FALSE>>))
                    -> <<
                      <<<<[ indexedArg270 \in {TRUE} |-> 1 ]>>>>, <<
                        <<[ indexedArg271 \in {FALSE} |-> 2 ]>>
                      >>, <<<<[ indexedArg272 \in {TRUE} |-> 3 ]>>>>
                    >>
                  [] FALSE
                    -> <<
                      <<<<[ indexedArg273 \in {TRUE} |-> 1 ]>>>>, <<
                        <<[ indexedArg274 \in {FALSE} |-> 2 ]>>
                      >>, <<<<[ indexedArg275 \in {TRUE} |-> 3 ]>>>>
                    >>
                  [] actionArg159
                    -> <<
                      <<<<[ indexedArg276 \in {TRUE} |-> 1 ]>>>>, <<
                        <<[ indexedArg277 \in {FALSE} |-> 2 ]>>
                      >>, <<<<[ indexedArg278 \in {TRUE} |-> 3 ]>>>>
                    >>
                  [] FALSE
                    -> <<
                      <<<<[ indexedArg279 \in {TRUE} |-> 1 ]>>>>, <<
                        <<[ indexedArg280 \in {FALSE} |-> 2 ]>>
                      >>, <<<<[ indexedArg281 \in {TRUE} |-> 3 ]>>>>
                    >>
                  [] actionArg159
                    -> <<
                      <<<<[ indexedArg282 \in {TRUE} |-> 1 ]>>>>, <<
                        <<[ indexedArg283 \in {FALSE} |-> 2 ]>>
                      >>, <<<<[ indexedArg284 \in {TRUE} |-> 3 ]>>>>
                    >>
                  [] OTHER
                    -> <<
                      <<<<[ indexedArg285 \in {TRUE} |-> 1 ]>>>>, <<
                        <<[ indexedArg286 \in {FALSE} |-> 2 ]>>
                      >>, <<<<[ indexedArg287 \in {TRUE} |-> 3 ]>>>>
                    >>)))))))] =
                { "1", "2", "3" }
          ] EXCEPT
            ![[ terminalArg288 \in { TRUE, FALSE } |-> 1 ]] = { "1", "2", "3" }
        ][
          [ terminalArg293 \in { TRUE, FALSE } |-> 1 ]
        ]),
      field67 |-> [ terminalArg294 \in { "1", "2", "3" } |-> var0 ],
      field68 |-> FALSE,
      field69 |-> parameter163,
      field70 |->
        <<
          [field71 |-> "value1_OF_MODEL",
            field72 |-> "value1_OF_MODEL",
            field73 |-> "value1_OF_MODEL"], [field71 |-> "value2_OF_MODEL",
            field72 |-> "value2_OF_MODEL",
            field73 |-> "value2_OF_MODEL"]
        >>,
      field74 |->
        [field75 |-> [field76 |-> "default_OF_MODEL", field77 |-> ""],
          field78 |-> <<1, 2, 3>>,
          field79 |-> { 1, 2, 3 },
          field80 |-> actionArg159,
          field81 |-> 1],
      field82 |-> { [field83 |-> 1], [field83 |-> 2], [field83 |-> 3] },
      field84 |-> 1]})
  IN
  LET (*
    @type: ((((MODEL -> Int) -> Bool), ((MODEL) => <<Int>>)) => Bool);
  *)
  LocalOp297(parameter295, parameter296(_)) == FALSE
  IN
  actionArg159
  THEN [field65 |-> <<1, var0>>]
  ELSE [field65 |-> <<1, "">>])[
    "field65"
  ][
    1
  ]
    < 1
  THEN var0' \in { "1", "2", "3" }
  ELSE var0' = ""

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in DOMAIN (LET (*
        @type: (({ field152: ((Int -> Int) -> Bool), field153: Bool, field154: Set(Bool) }) => Set({ field155: Seq(Bool) }));
      *)
      LocalOp299(parameter298) ==
        { (CHOOSE bound300 \in {[field156 |->
              (Append((Append((CASE (label301 ::
                    [field158 |->
                        (Head(<<
                          (Head((LET (*
                            @type: (() => Str);
                          *)
                          LocalOp302 ==
                            CASE <<TRUE, FALSE>>[
                                ((label303 ::
                                  (IF Head([
                                    [
                                      terminalArg304 \in
                                        { [
                                            indexedArg305 \in {{1}} |->
                                              <<<<"value1_OF_MODEL">>, <<1>>>>
                                          ],
                                          [
                                            indexedArg306 \in {{2}} |->
                                              <<<<"value2_OF_MODEL">>, <<2>>>>
                                          ],
                                          [
                                            indexedArg307 \in {{3}} |->
                                              <<<<"value3_OF_MODEL">>, <<3>>>>
                                          ] } |->
                                        <<TRUE, FALSE>>
                                    ][
                                      [
                                        terminalArg308 \in { {1}, {2}, {3} } |->
                                          <<
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>, <<1, 2, 3>>
                                          >>
                                      ]
                                    ] EXCEPT
                                      ![-1] = FALSE <=> FALSE
                                  ])
                                  THEN [
                                    [field161 |->
                                        [field159 |-> FALSE,
                                          field160 |->
                                            [
                                              terminalArg309 \in
                                                { <<"value1_OF_MODEL">>,
                                                  <<"value2_OF_MODEL">> } |->
                                                1
                                            ]]] EXCEPT
                                      !["field161"] =
                                        [field159 |-> FALSE,
                                          field160 |->
                                            [
                                              terminalArg310 \in
                                                { <<"value1_OF_MODEL">>,
                                                  <<"value2_OF_MODEL">> } |->
                                                1
                                            ]]
                                  ][
                                    "field161"
                                  ]
                                  ELSE [field159 |-> FALSE,
                                    field160 |->
                                      [
                                        terminalArg311 \in
                                          { <<"value1_OF_MODEL">>,
                                            <<"value2_OF_MODEL">> } |->
                                          1
                                      ]]))[
                                  "field160"
                                ][
                                  (label312 ::
                                    (Tail((Append((Head((<<
                                      <<<<"value1_OF_MODEL">>>>, <<
                                        <<"value2_OF_MODEL">>
                                      >>
                                    >>
                                      \o <<
                                        <<<<"value1_OF_MODEL">>>>, <<
                                          <<"value2_OF_MODEL">>
                                        >>
                                      >>))), (CASE FALSE
                                        -> <<<<"default_OF_MODEL">>>>
                                      [] FALSE -> <<<<"default_OF_MODEL">>>>)[
                                      1
                                    ])))))[
                                    (Len(<<>>))
                                  ]
                                ]
                                  - 1)
                              ]
                                -> CHOOSE bound313 \in { ((LET (*
                                    @type: ((Bool) => Set(MODEL));
                                  *)
                                  LocalOp392(parameter391) ==
                                    {"default_OF_MODEL"}
                                  IN
                                  SubSeq((IF \E q314 \in {(Head(<<1, 2, 3>>))}:
                                    [
                                      terminalArg315 \in
                                        { [ indexedArg316 \in {1} |-> 1 ],
                                          [ indexedArg317 \in {2} |-> 2 ],
                                          [ indexedArg318 \in {3} |-> 3 ] } |->
                                        FALSE
                                    ][
                                      [ terminalArg319 \in { 1, 2, 3 } |-> 1 ]
                                    ]
                                      <=> (\E q320 \in { "1", "2", "3" }: FALSE)
                                  THEN IF label321 :: TRUE
                                  THEN (CASE FALSE
                                      -> <<
                                        [
                                          terminalArg322 \in
                                            { <<
                                                [
                                                  indexedArg323 \in {1} |->
                                                    [field162 |->
                                                        "value1_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg324 \in {2} |->
                                                    [field162 |->
                                                        "value2_OF_MODEL",
                                                      field163 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg325 \in {3} |->
                                                    [field162 |->
                                                        "value3_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>
                                    [] FALSE
                                      -> <<
                                        [
                                          terminalArg326 \in
                                            { <<
                                                [
                                                  indexedArg327 \in {1} |->
                                                    [field162 |->
                                                        "value1_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg328 \in {2} |->
                                                    [field162 |->
                                                        "value2_OF_MODEL",
                                                      field163 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg329 \in {3} |->
                                                    [field162 |->
                                                        "value3_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>
                                    [] FALSE
                                      -> <<
                                        [
                                          terminalArg330 \in
                                            { <<
                                                [
                                                  indexedArg331 \in {1} |->
                                                    [field162 |->
                                                        "value1_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg332 \in {2} |->
                                                    [field162 |->
                                                        "value2_OF_MODEL",
                                                      field163 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg333 \in {3} |->
                                                    [field162 |->
                                                        "value3_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>
                                    [] FALSE
                                      -> <<
                                        [
                                          terminalArg334 \in
                                            { <<
                                                [
                                                  indexedArg335 \in {1} |->
                                                    [field162 |->
                                                        "value1_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg336 \in {2} |->
                                                    [field162 |->
                                                        "value2_OF_MODEL",
                                                      field163 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg337 \in {3} |->
                                                    [field162 |->
                                                        "value3_OF_MODEL",
                                                      field163 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>)[
                                    1
                                  ]
                                  ELSE LET (*
                                    @type: ((Str) => (Seq(Set(Int)) -> MODEL));
                                  *)
                                  LocalOp339(parameter338) ==
                                    CHOOSE bound340 \in { [
                                        indexedArg341 \in {<<{1}>>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg342 \in {<<{2}>>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg343 \in {<<{3}>>} |->
                                          "value3_OF_MODEL"
                                      ] }:
                                      FALSE
                                  IN
                                  Head(<<
                                    [
                                      indexedArg344 \in
                                        {<<
                                          [
                                            indexedArg345 \in {1} |->
                                              [field162 |-> "value1_OF_MODEL",
                                                field163 |-> TRUE]
                                          ]
                                        >>} |->
                                        <<"1">>
                                    ], [
                                      indexedArg346 \in
                                        {<<
                                          [
                                            indexedArg347 \in {2} |->
                                              [field162 |-> "value2_OF_MODEL",
                                                field163 |-> FALSE]
                                          ]
                                        >>} |->
                                        <<"2">>
                                    ], [
                                      indexedArg348 \in
                                        {<<
                                          [
                                            indexedArg349 \in {3} |->
                                              [field162 |-> "value3_OF_MODEL",
                                                field163 |-> TRUE]
                                          ]
                                        >>} |->
                                        <<"3">>
                                    ]
                                  >>)
                                  ELSE IF 1 \div 1 /= 1 % 1
                                  THEN CASE CHOOSE bound350 \in { TRUE, FALSE }:
                                      FALSE
                                      -> [
                                        terminalArg351 \in
                                          { <<
                                              [
                                                indexedArg352 \in {1} |->
                                                  [field162 |->
                                                      "value1_OF_MODEL",
                                                    field163 |-> TRUE]
                                              ]
                                            >>,
                                            <<
                                              [
                                                indexedArg353 \in {2} |->
                                                  [field162 |->
                                                      "value2_OF_MODEL",
                                                    field163 |-> FALSE]
                                              ]
                                            >>,
                                            <<
                                              [
                                                indexedArg354 \in {3} |->
                                                  [field162 |->
                                                      "value3_OF_MODEL",
                                                    field163 |-> TRUE]
                                              ]
                                            >> } |->
                                          <<"1", "2">>
                                      ]
                                  ELSE (CHOOSE bound355 \in { <<
                                      [
                                        indexedArg356 \in
                                          {<<
                                            [
                                              indexedArg357 \in {1} |->
                                                [field162 |-> "value1_OF_MODEL",
                                                  field163 |-> TRUE]
                                            ]
                                          >>} |->
                                          <<"1">>
                                      ], "value1_OF_MODEL"
                                    >>,
                                    <<
                                      [
                                        indexedArg358 \in
                                          {<<
                                            [
                                              indexedArg359 \in {2} |->
                                                [field162 |-> "value2_OF_MODEL",
                                                  field163 |-> FALSE]
                                            ]
                                          >>} |->
                                          <<"2">>
                                      ], "value2_OF_MODEL"
                                    >>,
                                    <<
                                      [
                                        indexedArg360 \in
                                          {<<
                                            [
                                              indexedArg361 \in {3} |->
                                                [field162 |-> "value3_OF_MODEL",
                                                  field163 |-> TRUE]
                                            ]
                                          >>} |->
                                          <<"3">>
                                      ], "value3_OF_MODEL"
                                    >> }:
                                    FALSE)[
                                    1
                                  ])[
                                    (Append(((LET (*
                                      @type: ((Str) => Seq((Int -> { field162: MODEL, field163: Bool })));
                                    *)
                                    LocalOp363(parameter362) ==
                                      LET (*
                                        @type: ((Set({ field164: Str })) => Seq((Int -> { field162: MODEL, field163: Bool })));
                                      *)
                                      LocalOp365(parameter364) ==
                                        <<
                                          [
                                            indexedArg366 \in {1} |->
                                              [field162 |-> "value1_OF_MODEL",
                                                field163 |-> TRUE]
                                          ], [
                                            indexedArg367 \in {2} |->
                                              [field162 |-> "value2_OF_MODEL",
                                                field163 |-> FALSE]
                                          ], [
                                            indexedArg368 \in {3} |->
                                              [field162 |-> "value3_OF_MODEL",
                                                field163 |-> TRUE]
                                          ]
                                        >>
                                      IN
                                      <<
                                        [
                                          indexedArg369 \in {1} |->
                                            [field162 |-> "value1_OF_MODEL",
                                              field163 |-> TRUE]
                                        ], [
                                          indexedArg370 \in {2} |->
                                            [field162 |-> "value2_OF_MODEL",
                                              field163 |-> FALSE]
                                        ], [
                                          indexedArg371 \in {3} |->
                                            [field162 |-> "value3_OF_MODEL",
                                              field163 |-> TRUE]
                                        ]
                                      >>
                                    IN
                                    SubSeq((LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp372 ==
                                      LET (*
                                        @type: ((Bool) => { field165: (MODEL -> Set(Int)) });
                                      *)
                                      LocalOp374(parameter373) ==
                                        [field165 |->
                                            [
                                              terminalArg375 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                { 1, 2, 3 }
                                            ]]
                                      IN
                                      "default_OF_MODEL"
                                    IN
                                    LET (*
                                      @type: ((Str) => Bool);
                                    *)
                                    LocalOp377(parameter376) ==
                                      <<
                                        "", [
                                          terminalArg378 \in
                                            { [field166 |-> 1,
                                                field167 |-> TRUE,
                                                field168 |-> "value1_OF_MODEL",
                                                field169 |-> 1,
                                                field170 |-> TRUE],
                                              [field166 |-> 2,
                                                field167 |-> FALSE,
                                                field168 |-> "value2_OF_MODEL",
                                                field169 |-> 2,
                                                field170 |-> FALSE],
                                              [field166 |-> 3,
                                                field167 |-> TRUE,
                                                field168 |-> "value3_OF_MODEL",
                                                field169 |-> 3,
                                                field170 |-> TRUE] } |->
                                            <<parameter376>>
                                        ], FALSE
                                      >>[
                                        3
                                      ]
                                    IN
                                    [
                                      <<
                                        [
                                          indexedArg379 \in {1} |->
                                            [field162 |-> "value1_OF_MODEL",
                                              field163 |-> TRUE]
                                        ], [
                                          indexedArg380 \in {2} |->
                                            [field162 |-> "value2_OF_MODEL",
                                              field163 |-> FALSE]
                                        ], [
                                          indexedArg381 \in {3} |->
                                            [field162 |-> "value3_OF_MODEL",
                                              field163 |-> TRUE]
                                        ]
                                      >> EXCEPT
                                        ![1] =
                                          [
                                            terminalArg382 \in { 1, 2, 3 } |->
                                              [field162 |-> "default_OF_MODEL",
                                                field163 |-> FALSE]
                                          ]
                                    ]), (LET (*
                                      @type: (() => (Int -> Int));
                                    *)
                                    LocalOp383 ==
                                      [ terminalArg384 \in { 1, 2, 3 } |-> 1 ]
                                    IN
                                    [ terminalArg385 \in { 1, 2, 3 } |-> 1 ])[
                                      (1 \div 1)
                                    ], 3))), [
                                      terminalArg386 \in { 1, 2, 3 } |->
                                        [field162 |-> "default_OF_MODEL",
                                          field163 |-> FALSE]
                                    ]))
                                  ], (61
                                    - (CHOOSE bound387 \in {
                                      filtered388 \in { <<1>>, <<2>>, <<3>> }:
                                        FALSE
                                    }:
                                      label389(bound387) :: FALSE)[
                                      (Cardinality({[field171 |->
                                          "default_OF_MODEL",
                                        field172 |->
                                          <<<<FALSE, "default_OF_MODEL", "">>>>]}))
                                    ]
                                      ^ (IF FALSE
                                      THEN Len((CASE FALSE -> <<1, 2, 3>>
                                        [] FALSE -> <<1, 2, 3>>
                                        [] FALSE -> <<1, 2, 3>>
                                        [] FALSE -> <<1, 2, 3>>
                                        [] OTHER -> <<1, 2, 3>>))
                                      ELSE (CHOOSE bound390 \in { [field173 |->
                                            1,
                                          field174 |-> 1],
                                        [field173 |-> 2, field174 |-> 2],
                                        [field173 |-> 3, field174 |-> 3] }:
                                        FALSE)[
                                        "field173"
                                      ])), (LET (*
                                    @type: ((({ field175: Str, field176: { field177: MODEL, field178: Bool }, field179: Set(Str), field180: (Str -> MODEL), field181: Seq(Int), field182: Seq(MODEL) } -> Seq((MODEL -> Bool))), Set(Str), Int) => Int);
                                  *)
                                  LocalOp396(parameter393, parameter394, parameter395) ==
                                    parameter395
                                  IN
                                  LET (*
                                    @type: ((Bool, <<((MODEL -> MODEL) -> Str)>>) => Int);
                                  *)
                                  LocalOp399(parameter397, parameter398) ==
                                    Head([field183 |-> <<1, 2, 3>>,
                                      field184 |-> parameter397,
                                      field185 |-> FALSE,
                                      field186 |-> parameter397][
                                      "field183"
                                    ])
                                  IN
                                  1))))[
                                    1
                                  ],
                                  "",
                                  "" }:
                                  FALSE
                          IN
                          <<
                            <<<<1, TRUE, [field157 |-> <<TRUE>>]>>>>, <<
                              <<2, FALSE, [field157 |-> <<FALSE>>]>>
                            >>, <<<<3, TRUE, [field157 |-> <<TRUE>>]>>>>
                          >>)[
                            1
                          ]))
                        >>))[
                          3
                        ]][
                      "field158"
                    ])
                    \in { [field157 |-> <<TRUE>>], [field157 |-> <<FALSE>>] }
                  -> <<
                    <<
                      [
                        indexedArg400 \in {<<"value1_OF_MODEL">>} |->
                          {"value1_OF_MODEL"}
                      ], [field155 |-> <<TRUE>>]
                    >>, <<
                      [
                        indexedArg401 \in {<<"value2_OF_MODEL">>} |->
                          {"value2_OF_MODEL"}
                      ], [field155 |-> <<FALSE>>]
                    >>
                  >>), <<
                [
                  terminalArg402 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    { "value1_OF_MODEL", "value2_OF_MODEL" }
                ], [field155 |-> <<TRUE, FALSE>>]
              >>)), <<
                [
                  terminalArg403 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    { "value1_OF_MODEL", "value2_OF_MODEL" }
                ], [field155 |-> <<TRUE, FALSE>>]
              >>))[
                1
              ][
                2
              ]]}:
            FALSE)[
            "field156"
          ],
          [field155 |-> <<TRUE, FALSE>>],
          [field155 |-> <<TRUE, FALSE>>] }
      IN
      [field149 |-> 1,
        field150 |-> [field148 |-> { "1", "2", "3" }],
        field151 |-> "default_OF_MODEL"])
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam404 \in label405 ::
        { (IF [
            (IF FALSE
            THEN [
              <<FALSE, "", { "1", "2", "3" }, [field187 |-> FALSE]>>[4] EXCEPT
                !["field187"] =
                  LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp406 ==
                    Cardinality({ (CHOOSE bound407 \in {(Head((CASE [
                          terminalArg408 \in {{"1"}} |->
                            FALSE
                        ][
                          {
                            (""):
                              mapped409 \in
                                (SubSeq(<<{"1"}>>, (Cardinality({(CASE \E q410 \in
                                  {
                                    ({var0}):
                                      mapped411 \in
                                        {((LET (*
                                          @type: (() => Seq(Set(Str)));
                                        *)
                                        LocalOp413 == <<{var0}>>
                                        IN
                                        Tail((CHOOSE bound414 \in {<<
                                          [field189 |-> TRUE,
                                            field190 |-> TRUE,
                                            field191 |-> {"1"},
                                            field192 |->
                                              [ indexedArg415 \in {1} |-> TRUE ],
                                            field193 |-> "1"], [field188 |->
                                              <<{"1"}>>]
                                        >>}:
                                          FALSE)[
                                          2
                                        ][
                                          "field188"
                                        ])))},
                                      mapped412 \in
                                        (LET (*
                                          @type: ((Seq({ field194: Int })) => Str);
                                        *)
                                        LocalOp417(parameter416) ==
                                          IF (CASE TRUE
                                              \/ (CHOOSE bound418 \in {TRUE}:
                                                FALSE)
                                              \/ FALSE = FALSE
                                              -> IF <<TRUE>>[1]
                                              THEN CASE FALSE
                                                  -> [field195 |->
                                                      "default_OF_MODEL",
                                                    field196 |->
                                                      "default_OF_MODEL",
                                                    field197 |->
                                                      "default_OF_MODEL",
                                                    field198 |-> <<FALSE>>]
                                              ELSE [
                                                [field195 |-> "default_OF_MODEL",
                                                  field196 |->
                                                    "default_OF_MODEL",
                                                  field197 |->
                                                    "default_OF_MODEL",
                                                  field198 |-> <<FALSE>>] EXCEPT
                                                  !["field196"] =
                                                    "default_OF_MODEL"
                                              ]
                                            [] OTHER
                                              -> [
                                                terminalArg419 \in {1} |->
                                                  [
                                                    terminalArg420 \in {1} |->
                                                      [field195 |->
                                                          "default_OF_MODEL",
                                                        field196 |->
                                                          "default_OF_MODEL",
                                                        field197 |->
                                                          "default_OF_MODEL",
                                                        field198 |-> <<FALSE>>]
                                                  ]
                                              ][
                                                1
                                              ][
                                                <<1>>[1]
                                              ])
                                            \notin {}
                                          THEN LET (*
                                            @type: ((Int, Set((Set(MODEL) -> Bool)), (Str -> { field199: { field200: Str } }), ((Set(Bool)) => <<Seq(Int), Seq(Str), { field201: MODEL, field202: Int }, Bool>>), ({ field203: <<Int>>, field204: <<Str, Bool, Bool>> } -> Set(<<Bool>>))) => { field205: Set(MODEL) });
                                          *)
                                          LocalOp426(parameter421, parameter422,
                                          parameter423, parameter424(_), parameter425) ==
                                            [
                                              (IF FALSE
                                              THEN <<
                                                [field205 |->
                                                    {"value1_OF_MODEL"}]
                                              >>
                                              ELSE <<
                                                [field205 |->
                                                    {"value1_OF_MODEL"}]
                                              >>)[
                                                1
                                              ] EXCEPT
                                                !["field205"] =
                                                  {
                                                    filtered427 \in
                                                      {
                                                        ("default_OF_MODEL"):
                                                          mapped428 \in
                                                            {<<
                                                              "1", <<
                                                                [field206 |->
                                                                    "1"]
                                                              >>, TRUE
                                                            >>},
                                                          mapped429 \in {1}
                                                      }:
                                                      parameter421 > 1
                                                  }
                                            ]
                                          IN
                                          [
                                            (CHOOSE bound430 \in {<<"1">>}:
                                              FALSE) EXCEPT
                                              ![1 * 1] =
                                                CHOOSE bound431 \in {"1"}: FALSE
                                          ][
                                            (LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp432 ==
                                              Cardinality({<<TRUE>>})
                                            IN
                                            <<1>>[1])
                                          ]
                                          ELSE var0
                                        IN
                                        LET (*
                                          @type: ((Seq(MODEL), Str, Str, Int, MODEL, Set({ field207: Seq(Bool) }), Int) => Set(Set(Str)));
                                        *)
                                        LocalOp440(parameter433, parameter434, parameter435,
                                        parameter436, parameter437, parameter438,
                                        parameter439) ==
                                          LET (*
                                            @type: (() => Set(Set(Str)));
                                          *)
                                          LocalOp441 ==
                                            <<>>[
                                              (CHOOSE bound442 \in [
                                                terminalArg443 \in
                                                  {[
                                                    indexedArg444 \in {<<"1">>} |->
                                                      <<1>>
                                                  ]} |->
                                                  {1}
                                              ][
                                                [
                                                  terminalArg445 \in {<<"1">>} |->
                                                    <<1>>
                                                ]
                                              ]:
                                                [field208 |-> FALSE]["field208"])
                                            ][
                                              parameter436
                                            ]
                                          IN
                                          {}
                                        IN
                                        {
                                          ([field209 |-> FALSE,
                                            field210 |-> {"1"},
                                            field211 |-> <<TRUE>>][
                                            "field210"
                                          ]):
                                            mapped446 \in
                                              {{[
                                                [
                                                  [
                                                    [
                                                      (CASE FALSE
                                                          -> [
                                                            terminalArg452 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] FALSE
                                                          -> [
                                                            terminalArg453 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] FALSE
                                                          -> [
                                                            terminalArg454 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] OTHER
                                                          -> [
                                                            terminalArg455 \in
                                                              {1} |->
                                                              {1}
                                                          ]) EXCEPT
                                                        ![Head(<<1>>)] =
                                                          DOMAIN <<1>>
                                                    ] EXCEPT
                                                      ![Head(<<1>>)] =
                                                        LET (*
                                                          @type: (() => Int);
                                                        *)
                                                        LocalOp447 == 1
                                                        IN
                                                        LET (*
                                                          @type: ((Int, Set(Str), Seq(<<Seq(Str)>>)) => Set(Int));
                                                        *)
                                                        LocalOp451(parameter448,
                                                        parameter449, parameter450) ==
                                                          {1}
                                                        IN
                                                        {1}
                                                  ] EXCEPT
                                                    ![<<1>>[1]] = {1}
                                                ] EXCEPT
                                                  ![IF FALSE THEN 1 ELSE 1] =
                                                    {1}
                                              ]}}
                                        })
                                  }:
                                    CASE (CASE IF <<
                                          [
                                            indexedArg456 \in
                                              {[
                                                indexedArg457 \in {1} |->
                                                  <<"1">>
                                              ]} |->
                                              <<TRUE>>
                                          ]
                                        >>[
                                          1
                                        ][
                                          (LET (*
                                            @type: (() => Str);
                                          *)
                                          LocalOp458 == var0
                                          IN
                                          LET (*
                                            @type: ((Bool, Str, Seq(Int), Str, Str) => (Int -> Seq(Str)));
                                          *)
                                          LocalOp464(parameter459, parameter460,
                                          parameter461, parameter462, parameter463) ==
                                            [
                                              terminalArg465 \in {1} |->
                                                <<"1">>
                                            ]
                                          IN
                                          [ terminalArg466 \in {1} |-> <<"1">> ])
                                        ][
                                          (IF 1 <= 1 THEN 1 - 1 ELSE 1 + 1)
                                        ]
                                        THEN ~FALSE
                                        ELSE (CASE \A q467 \in {<<<<TRUE>>>>}:
                                            FALSE
                                            -> [
                                              [
                                                [
                                                  terminalArg472 \in
                                                    {<<
                                                      [
                                                        indexedArg473 \in {1} |->
                                                          1
                                                      ]
                                                    >>} |->
                                                    [
                                                      terminalArg474 \in {TRUE} |->
                                                        [field212 |-> "",
                                                          field213 |-> 1]
                                                    ]
                                                ] EXCEPT
                                                  ![<<
                                                    [
                                                      indexedArg468 \in {1} |->
                                                        1
                                                    ]
                                                  >>] =
                                                    [
                                                      terminalArg469 \in {TRUE} |->
                                                        [field212 |-> "",
                                                          field213 |-> 1]
                                                    ]
                                              ] EXCEPT
                                                ![<<
                                                  [
                                                    indexedArg470 \in {1} |->
                                                      1
                                                  ]
                                                >>] =
                                                  [
                                                    terminalArg471 \in {TRUE} |->
                                                      [field212 |-> var0,
                                                        field213 |-> 1]
                                                  ]
                                            ]
                                          [] [field216 |-> FALSE,
                                            field217 |->
                                              [field214 |->
                                                  <<"default_OF_MODEL", var0>>,
                                                field215 |-> "default_OF_MODEL"],
                                            field218 |-> "default_OF_MODEL"][
                                            "field216"
                                          ]
                                            -> [
                                              terminalArg475 \in {"1"} |->
                                                [
                                                  terminalArg476 \in
                                                    {<<
                                                      [
                                                        indexedArg477 \in {1} |->
                                                          1
                                                      ]
                                                    >>} |->
                                                    [
                                                      terminalArg478 \in {TRUE} |->
                                                        [field212 |-> "",
                                                          field213 |-> 1]
                                                    ]
                                                ]
                                            ][
                                              var0
                                            ]
                                          [] OTHER
                                            -> [
                                              terminalArg479 \in
                                                {"value1_OF_MODEL"} |->
                                                [
                                                  terminalArg480 \in
                                                    {<<
                                                      [
                                                        indexedArg481 \in {1} |->
                                                          1
                                                      ]
                                                    >>} |->
                                                    [
                                                      terminalArg482 \in {TRUE} |->
                                                        [field212 |-> "",
                                                          field213 |-> 1]
                                                    ]
                                                ]
                                            ][
                                              "default_OF_MODEL"
                                            ])
                                          /= [
                                            [
                                              arg483 \in
                                                {<<
                                                  [
                                                    indexedArg484 \in {1} |->
                                                      1
                                                  ]
                                                >>} |->
                                                [
                                                  terminalArg485 \in {TRUE} |->
                                                    [field212 |-> var0,
                                                      field213 |-> 1]
                                                ]
                                            ] EXCEPT
                                              ![<<
                                                [ indexedArg486 \in {1} |-> 1 ]
                                              >>
                                                \o <<
                                                  [
                                                    indexedArg487 \in {1} |->
                                                      1
                                                  ]
                                                >>] =
                                                [
                                                  [
                                                    [
                                                      [
                                                        [
                                                          [
                                                            terminalArg488 \in
                                                              {TRUE} |->
                                                              [field212 |-> var0,
                                                                field213 |-> 1]
                                                          ] EXCEPT
                                                            ![FALSE] =
                                                              [field212 |-> "",
                                                                field213 |-> 1]
                                                        ] EXCEPT
                                                          ![FALSE] =
                                                            [field212 |-> var0,
                                                              field213 |-> 1]
                                                      ] EXCEPT
                                                        ![FALSE] =
                                                          [field212 |-> "",
                                                            field213 |-> 1]
                                                    ] EXCEPT
                                                      ![FALSE] =
                                                        [field212 |-> var0,
                                                          field213 |-> 1]
                                                  ] EXCEPT
                                                    ![FALSE] =
                                                      [field212 |-> "",
                                                        field213 |-> 1]
                                                ]
                                          ]
                                          -> LET (*
                                            @type: (() => MODEL);
                                          *)
                                          LocalOp489 == "model490_OF_MODEL"
                                          IN
                                          LET (*
                                            @type: (() => MODEL);
                                          *)
                                          LocalOp491 ==
                                            CASE (CASE FALSE -> 1)
                                                > [field220 |->
                                                    {"value1_OF_MODEL"},
                                                  field221 |-> 1,
                                                  field222 |->
                                                    {[field219 |-> TRUE]}][
                                                  "field221"
                                                ]
                                                -> "default_OF_MODEL"
                                              [] FALSE -> "default_OF_MODEL"
                                              [] FALSE -> "default_OF_MODEL"
                                              [] FALSE -> "default_OF_MODEL"
                                              [] FALSE -> "default_OF_MODEL"
                                          IN
                                          LET (*
                                            @type: ((Str) => MODEL);
                                          *)
                                          LocalOp493(parameter492) ==
                                            "default_OF_MODEL"
                                          IN
                                          "default_OF_MODEL"
                                        [] FALSE -> "default_OF_MODEL"
                                        [] FALSE -> "default_OF_MODEL"
                                        [] FALSE -> "default_OF_MODEL"
                                        [] FALSE -> "default_OF_MODEL"
                                        [] OTHER -> "default_OF_MODEL")
                                        \notin {"value1_OF_MODEL"}
                                        -> FALSE
                                    -> [
                                      terminalArg494 \in {"value1_OF_MODEL"} |->
                                        <<"default_OF_MODEL">>
                                    ]
                                  [] FALSE
                                    -> [
                                      terminalArg495 \in {"value1_OF_MODEL"} |->
                                        <<"default_OF_MODEL">>
                                    ])[
                                  "default_OF_MODEL"
                                ]})), 1))[
                                  1
                                ]
                          }
                        ]
                          -> <<<<TRUE>>>>
                        [] FALSE -> <<<<TRUE>>>>
                        [] OTHER -> <<<<TRUE>>>>)))}:
                        FALSE),
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>> })
                      <= 1
                  IN
                  LET (*
                    @type: ((Int) => Bool);
                  *)
                  LocalOp497(parameter496) == FALSE
                  IN
                  FALSE
            ]
            ELSE [field187 |-> FALSE]) EXCEPT
              !["field187"] = FALSE
          ][
            "field187"
          ]
          THEN <<1, 2, 3>>
          ELSE <<1, 2, 3>>),
          <<1, 2, 3>>,
          <<1, 2, 3>>,
          <<1, 2, 3>>,
          <<1, 2, 3>>,
          <<1, 2, 3>>,
          <<1, 2, 3>> }:
        step < 5
          /\ var0' = ""
          /\ step' = step + 1
          /\ FALSE)
      \/ (\E actionParam498 \in Head((Append((IF (CASE FALSE
          -> CASE (label499 ::
              (LET (*
                @type: ((MODEL, (<<Seq(Int), Bool, MODEL, Seq(Bool), MODEL, Str>> -> Seq((Int -> Str))), (Set((Int -> MODEL)) -> MODEL), Int) => MODEL);
              *)
              LocalOp504(parameter500, parameter501, parameter502, parameter503) ==
                IF label505 :: (parameter500 = parameter500)
                THEN IF (LET (*
                  @type: (() => Str);
                *)
                LocalOp506 ==
                  CASE (IF ~((LET (*
                        @type: ((((<<(Bool -> Bool), { field224: Bool }>>) => Int), (Int -> Str)) => { field223: Bool });
                      *)
                      LocalOp509(parameter507(_), parameter508) ==
                        label510 ::
                          (label511 ::
                            (CASE \E q512 \in {{[
                                arg513 \in
                                  { [field228 |-> <<"value1_OF_MODEL">>],
                                    [field228 |-> <<"value2_OF_MODEL">>] } |->
                                  parameter500
                              ][
                                (IF FALSE
                                THEN [field228 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>]
                                ELSE [field228 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>])
                              ]}}:
                                CHOOSE bound514 \in { (\E q515 \in q512:
                                    1 > parameter503),
                                  ({ TRUE, FALSE } \subseteq { TRUE, FALSE }
                                    /\ (CHOOSE bound516 \in { TRUE, FALSE }:
                                      bound516)
                                    /\ (FALSE /\ FALSE)
                                    /\ (CASE FALSE -> FALSE
                                      [] FALSE -> FALSE
                                      [] FALSE -> FALSE)
                                    /\ FALSE
                                    /\ (CHOOSE bound517 \in { TRUE, FALSE }:
                                      FALSE)
                                    /\ (IF FALSE THEN FALSE ELSE FALSE)),
                                  (LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp518 == var0
                                  IN
                                  Head(<<TRUE, FALSE>>)),
                                  ((label519(q512) :: 1) > Head(<<1, 2, 3>>)),
                                  (CASE { [
                                        indexedArg520 \in
                                          {[ indexedArg521 \in {1} |-> TRUE ]} |->
                                          "1"
                                      ],
                                      [
                                        indexedArg522 \in
                                          {[ indexedArg523 \in {2} |-> FALSE ]} |->
                                          "2"
                                      ],
                                      [
                                        indexedArg524 \in
                                          {[ indexedArg525 \in {3} |-> TRUE ]} |->
                                          "3"
                                      ] }
                                      = { [
                                          indexedArg526 \in
                                            {[ indexedArg527 \in {1} |-> TRUE ]} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg528 \in
                                            {[ indexedArg529 \in {2} |-> FALSE ]} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg530 \in
                                            {[ indexedArg531 \in {3} |-> TRUE ]} |->
                                            "3"
                                        ] }
                                      -> LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp532 == FALSE
                                      IN
                                      FALSE
                                    [] OTHER -> FALSE \/ FALSE) }:
                                  (CHOOSE bound533 \in { <<
                                      <<1, 2, 3>>, bound514, "default_OF_MODEL",
                                      <<TRUE, FALSE>>, parameter500, ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, FALSE, "default_OF_MODEL", <<
                                        TRUE, FALSE
                                      >>, parameter500, var0
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound514, "default_OF_MODEL",
                                      <<TRUE, FALSE>>, parameter500, ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, FALSE, "default_OF_MODEL", <<
                                        TRUE, FALSE
                                      >>, parameter500, var0
                                    >> }:
                                    parameter503 >= 1)[
                                    2
                                  ]
                                -> [
                                  (CASE ~([field229 |->
                                        [
                                          terminalArg534 \in
                                            { <<"1">>, <<"2">>, <<"3">> } |->
                                            FALSE
                                        ]]
                                      \notin { [field229 |->
                                            [
                                              indexedArg535 \in {<<"1">>} |->
                                                TRUE
                                            ]],
                                        [field229 |->
                                            [
                                              indexedArg536 \in {<<"2">>} |->
                                                FALSE
                                            ]],
                                        [field229 |->
                                            [
                                              indexedArg537 \in {<<"3">>} |->
                                                TRUE
                                            ]] })
                                      -> label538 ::
                                        [
                                          <<
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE]
                                          >> EXCEPT
                                            ![1] =
                                              [field225 |->
                                                  <<[field223 |-> FALSE]>>,
                                                field226 |-> FALSE,
                                                field227 |-> FALSE]
                                        ]) EXCEPT
                                    ![1] =
                                      CASE <<<<1>>, <<2>>, <<3>>>>
                                          \in { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                                          => (\A q539 \in { <<
                                              <<<<1>>, {TRUE}>>
                                            >>,
                                            <<<<<<2>>, {FALSE}>>>>,
                                            <<<<<<3>>, {TRUE}>>>> }:
                                            FALSE)
                                          -> CHOOSE bound540 \in { [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE],
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE],
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE],
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE],
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE],
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE],
                                            [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE] }:
                                            parameter503 < 1
                                        [] ~FALSE
                                          -> [
                                            terminalArg541 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field230 |->
                                                  [field225 |->
                                                      <<[field223 |-> FALSE]>>,
                                                    field226 |-> FALSE,
                                                    field227 |-> FALSE],
                                                field231 |-> { TRUE, FALSE },
                                                field232 |-> ""]
                                          ][
                                            "default_OF_MODEL"
                                          ][
                                            "field230"
                                          ]
                                        [] [
                                          terminalArg542 \in { "1", "2", "3" } |->
                                            [
                                              terminalArg543 \in
                                                { [field233 |-> <<1>>],
                                                  [field233 |-> <<2>>],
                                                  [field233 |-> <<3>>] } |->
                                                parameter503
                                            ]
                                        ][
                                          var0
                                        ]
                                          \notin [{ [field233 |-> <<1>>],
                                            [field233 |-> <<2>>],
                                            [field233 |-> <<3>>] }
                                            -> { 1, 2, 3 }]
                                          -> (<<
                                            [field225 |->
                                                <<[field223 |-> TRUE]>>,
                                              field226 |-> TRUE,
                                              field227 |-> TRUE], [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE]
                                          >>
                                            \o <<
                                              [field225 |->
                                                  <<[field223 |-> TRUE]>>,
                                                field226 |-> TRUE,
                                                field227 |-> TRUE], [field225 |->
                                                  <<[field223 |-> FALSE]>>,
                                                field226 |-> FALSE,
                                                field227 |-> FALSE]
                                            >>)[
                                            parameter503
                                          ]
                                        [] [field234 |-> parameter500,
                                          field235 |-> FALSE][
                                          "field235"
                                        ]
                                          <=> <<TRUE, FALSE>>[1]
                                          -> (Tail(<<
                                            [field225 |->
                                                <<[field223 |-> TRUE]>>,
                                              field226 |-> TRUE,
                                              field227 |-> TRUE], [field225 |->
                                                <<[field223 |-> FALSE]>>,
                                              field226 |-> FALSE,
                                              field227 |-> FALSE]
                                          >>))[
                                            (CHOOSE bound544 \in { 1, 2, 3 }:
                                              FALSE)
                                          ]
                                        [] OTHER
                                          -> (Head(<<
                                            [field236 |->
                                                [field225 |->
                                                    <<[field223 |-> TRUE]>>,
                                                  field226 |-> TRUE,
                                                  field227 |-> TRUE]], [field236 |->
                                                [field225 |->
                                                    <<[field223 |-> FALSE]>>,
                                                  field226 |-> FALSE,
                                                  field227 |-> FALSE]]
                                          >>))[
                                            "field236"
                                          ]
                                ][
                                  1
                                ]
                              [] OTHER
                                -> [field225 |->
                                    <<
                                      (Head(<<
                                        [field237 |-> 1,
                                          field238 |->
                                            [
                                              indexedArg545 \in {<<TRUE>>} |->
                                                [field223 |-> TRUE]
                                            ],
                                          field239 |-> 1,
                                          field240 |->
                                            [
                                              indexedArg546 \in
                                                {[
                                                  indexedArg547 \in {"1"} |->
                                                    "1"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field241 |-> "1",
                                          field242 |-> TRUE], [field237 |-> 2,
                                          field238 |->
                                            [
                                              indexedArg548 \in {<<FALSE>>} |->
                                                [field223 |-> FALSE]
                                            ],
                                          field239 |-> 2,
                                          field240 |->
                                            [
                                              indexedArg549 \in
                                                {[
                                                  indexedArg550 \in {"2"} |->
                                                    "2"
                                                ]} |->
                                                {FALSE}
                                            ],
                                          field241 |-> "2",
                                          field242 |-> FALSE], [field237 |-> 3,
                                          field238 |->
                                            [
                                              indexedArg551 \in {<<TRUE>>} |->
                                                [field223 |-> TRUE]
                                            ],
                                          field239 |-> 3,
                                          field240 |->
                                            [
                                              indexedArg552 \in
                                                {[
                                                  indexedArg553 \in {"3"} |->
                                                    "3"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field241 |-> "3",
                                          field242 |-> TRUE]
                                      >>))[
                                        "field238"
                                      ][
                                        (Append([
                                          <<TRUE, FALSE>> EXCEPT
                                            ![parameter503] = FALSE
                                        ], (IsFiniteSet({ <<{1}>>,
                                          <<{2}>>,
                                          <<{3}>> }))))
                                      ]
                                    >>,
                                  field226 |->
                                    parameter500
                                      /= [
                                        terminalArg554 \in { TRUE, FALSE } |->
                                          [
                                            terminalArg555 \in
                                              { <<"value1_OF_MODEL">>,
                                                <<"value2_OF_MODEL">> } |->
                                              "default_OF_MODEL"
                                          ]
                                      ][
                                        (1 > parameter503)
                                      ][
                                        (Append(<<
                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                        >>, (IF FALSE
                                        THEN parameter500
                                        ELSE "default_OF_MODEL")))
                                      ],
                                  field227 |->
                                    \A q556 \in IF 1 ^ parameter503
                                      >= <<1, 2, 3>>[1]
                                    THEN {(parameter503 \div 1)}
                                    ELSE {(CHOOSE bound557 \in { 1, 2, 3 }:
                                      FALSE)}:
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp558 == var0
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp559 ==
                                        CHOOSE bound560 \in {""}: FALSE
                                      IN
                                      IsFiniteSet({ 1, 2, 3 })])[
                              "field225"
                            ][
                              1
                            ])
                      IN
                      LET (*
                        @type: ((Seq(<<Str, { field243: Int }>>)) => (Seq(Int) -> Bool));
                      *)
                      LocalOp562(parameter561) ==
                        [ terminalArg563 \in { <<1>>, <<2>>, <<3>> } |-> FALSE ]
                      IN
                      LET (*
                        @type: (() => { field223: Bool });
                      *)
                      LocalOp564 == [field223 |-> FALSE]
                      IN
                      [field223 |-> FALSE])[
                        "field223"
                      ]
                      /\ FALSE)
                    THEN parameter503
                    ELSE 1)
                      >= parameter503
                      -> var0
                    [] FALSE -> ""
                    [] FALSE -> var0
                    [] OTHER -> ""
                IN
                [ terminalArg565 \in { TRUE, FALSE } |-> FALSE ])[
                  FALSE
                ]
                  => FALSE
                THEN parameter500
                ELSE "default_OF_MODEL"
                ELSE parameter500
              IN
              LET (*@type: (() => MODEL); *) LocalOp566 == "default_OF_MODEL" IN
              "default_OF_MODEL"))
              /= "default_OF_MODEL"
              -> FALSE
        [] FALSE -> FALSE
        [] OTHER -> FALSE)
        <=> FALSE
      THEN <<{TRUE}, {FALSE}>>
      ELSE <<{TRUE}, {FALSE}>>), { TRUE, FALSE }))):
        \E actionParam567 \in { "value1_OF_MODEL", "value2_OF_MODEL" }:
          step < 5
            /\ actionParam498
            /\ var0' = ""
            /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  step
    < (CASE (Cardinality((IF FALSE
      THEN { (Head([field41 |->
            UNION (label91 ::
              (UNION ({ {(label92 :: {})},
                { (Head((CASE LET (*
                      @type: (() => Bool);
                    *)
                    LocalOp93 ==
                      \A q94 \in { [
                          indexedArg95 \in
                            {[
                              indexedArg96 \in {<<TRUE>>} |->
                                <<"value1_OF_MODEL", 1, "1">>
                            ]} |->
                            TRUE
                        ],
                        [
                          indexedArg97 \in
                            {[
                              indexedArg98 \in {<<FALSE>>} |->
                                <<"value2_OF_MODEL", 2, "2">>
                            ]} |->
                            FALSE
                        ],
                        [
                          indexedArg99 \in
                            {[
                              indexedArg100 \in {<<TRUE>>} |->
                                <<"value3_OF_MODEL", 3, "3">>
                            ]} |->
                            TRUE
                        ] }:
                        [
                          arg101 \in
                            { ((CASE \E q102 \in LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp103 == var0
                                IN
                                UNION Head(<<
                                  {{{{[field46 |-> "value1_OF_MODEL"]}}}}
                                >>):
                                  q94[
                                    [
                                      <<
                                        [
                                          terminalArg104 \in {<<TRUE>>} |->
                                            <<"default_OF_MODEL", step, var0>>
                                        ], <<1>>, FALSE
                                      >> EXCEPT
                                        ![2] = <<1>>
                                    ][
                                      1
                                    ]
                                  ]
                                  -> <<"value1_OF_MODEL">>
                                [] OTHER
                                  -> (CASE IF FALSE THEN FALSE ELSE FALSE
                                      -> <<
                                        [field47 |->
                                            <<<<"value1_OF_MODEL">>, 1, TRUE>>,
                                          field48 |-> TRUE]
                                      >>[
                                        1
                                      ]
                                    [] OTHER
                                      -> CHOOSE bound105 \in {[field47 |->
                                          <<<<"value1_OF_MODEL">>, 1, TRUE>>,
                                        field48 |-> TRUE]}:
                                        FALSE)[
                                    "field47"
                                  ][
                                    1
                                  ])
                                \o (IF IsFiniteSet((IF (CHOOSE bound106 \in {TRUE}:
                                    bound106)
                                THEN UNION (CHOOSE bound107 \in {{{TRUE}}}:
                                  FALSE)
                                ELSE {(\E q108 \in {{"1"}}: FALSE)}))
                                THEN Tail((IF <<
                                  [ indexedArg109 \in {1} |-> "1" ]
                                >>
                                  \notin {<<[ indexedArg110 \in {1} |-> "1" ]>>}
                                THEN LET (*
                                  @type: (() => (Set(({ field49: Str, field50: Int } -> Bool)) -> Seq(MODEL)));
                                *)
                                LocalOp111 ==
                                  [
                                    terminalArg112 \in
                                      {{[
                                        indexedArg113 \in
                                          {[field49 |-> "1", field50 |-> 1]} |->
                                          TRUE
                                      ]}} |->
                                      <<"value1_OF_MODEL">>
                                  ]
                                IN
                                LET (*
                                  @type: (() => (Set(({ field49: Str, field50: Int } -> Bool)) -> Seq(MODEL)));
                                *)
                                LocalOp114 ==
                                  [
                                    terminalArg115 \in
                                      {{[
                                        indexedArg116 \in
                                          {[field49 |-> "1", field50 |-> 1]} |->
                                          TRUE
                                      ]}} |->
                                      <<"value1_OF_MODEL">>
                                  ]
                                IN
                                [
                                  terminalArg117 \in
                                    {{[
                                      indexedArg118 \in
                                        {[field49 |-> "1", field50 |-> 1]} |->
                                        TRUE
                                    ]}} |->
                                    <<"value1_OF_MODEL">>
                                ]
                                ELSE [
                                  [
                                    terminalArg119 \in
                                      {{[
                                        indexedArg120 \in
                                          {[field49 |-> "1", field50 |-> 1]} |->
                                          TRUE
                                      ]}} |->
                                      <<"value1_OF_MODEL">>
                                  ] EXCEPT
                                    ![{[
                                      indexedArg121 \in
                                        {[field49 |-> "1", field50 |-> 1]} |->
                                        TRUE
                                    ]}] =
                                      <<"value1_OF_MODEL">>
                                ])[
                                  {(LET (*
                                    @type: ((Int, Str) => ({ field49: Str, field50: Int } -> Bool));
                                  *)
                                  LocalOp124(parameter122, parameter123) ==
                                    [
                                      terminalArg125 \in
                                        {[field49 |-> "1", field50 |-> 1]} |->
                                        FALSE
                                    ]
                                  IN
                                  [
                                    terminalArg126 \in
                                      {[field49 |-> "1", field50 |-> 1]} |->
                                      FALSE
                                  ])}
                                ])
                                ELSE [
                                  [
                                    terminalArg127 \in {"value1_OF_MODEL"} |->
                                      [field51 |-> {{"1"}},
                                        field52 |->
                                          [
                                            terminalArg128 \in {"1"} |->
                                              <<"value1_OF_MODEL">>
                                          ]]
                                  ] EXCEPT
                                    !["default_OF_MODEL"] =
                                      [field51 |-> {{"1"}},
                                        field52 |->
                                          [
                                            terminalArg129 \in {"1"} |->
                                              <<"value1_OF_MODEL">>
                                          ]]
                                ][
                                  "model130_OF_MODEL"
                                ][
                                  "field52"
                                ][
                                  var0
                                ])),
                              (Append([
                                (LET (*
                                  @type: ((Str) => Seq(Set((Int -> Int))));
                                *)
                                LocalOp132(parameter131) ==
                                  <<{[ indexedArg133 \in {1} |-> 1 ]}>>
                                IN
                                LET (*
                                  @type: (() => <<MODEL, Bool>>);
                                *)
                                LocalOp134 ==
                                  label135 ::
                                    <<<<"default_OF_MODEL", FALSE>>>>[1]
                                IN
                                IF <<
                                  step, 1, [field53 |-> FALSE,
                                    field54 |-> <<1>>]
                                >>
                                  \notin {<<
                                    1, 1, [field53 |-> TRUE, field54 |-> <<1>>]
                                  >>}
                                THEN CHOOSE bound136 \in {<<"value1_OF_MODEL">>}:
                                  FALSE
                                ELSE [field55 |-> <<"value1_OF_MODEL">>,
                                  field56 |-> step][
                                  "field55"
                                ]) EXCEPT
                                  ![step] =
                                    (Head([
                                      <<<<"value1_OF_MODEL">>>> EXCEPT
                                        ![1] = <<"value1_OF_MODEL">>
                                    ]))[
                                      (CASE CASE FALSE -> FALSE
                                          [] OTHER -> FALSE
                                          -> 256
                                        [] step = 1
                                          -> [field58 |-> step,
                                            field59 |->
                                              [field57 |-> "default_OF_MODEL"]][
                                            "field58"
                                          ]
                                        [] OTHER -> 1 ^ step)
                                    ]
                              ], (label137(q94) ::
                                (IF [ terminalArg138 \in {1} |-> FALSE ][
                                  <<1>>[1]
                                ]
                                THEN [
                                  terminalArg139 \in {"1"} |->
                                    [field60 |-> "default_OF_MODEL"]
                                ][
                                  ""
                                ][
                                  "field60"
                                ]
                                ELSE IF step >= 1
                                THEN "model140_OF_MODEL"
                                ELSE "model141_OF_MODEL")))
                                \o (label142(q94) ::
                                  (IF \A q143 \in {
                                    (var0):
                                      mapped144 \in {[field61 |-> <<"1">>]}
                                  }
                                    \ {""}:
                                    CASE step <= 1 -> FALSE => FALSE
                                      [] \A q145 \in {{1}}: FALSE
                                        -> LET (*
                                          @type: ((Set(Set(<<Bool, Bool>>))) => { field62: MODEL });
                                        *)
                                        LocalOp147(parameter146) ==
                                          [field62 |-> "default_OF_MODEL"]
                                        IN
                                        LET (*
                                          @type: ((Str) => Bool);
                                        *)
                                        LocalOp149(parameter148) == FALSE
                                        IN
                                        FALSE
                                      [] IsFiniteSet({TRUE}) -> <<TRUE>>[step]
                                      [] LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp150 == FALSE
                                      IN
                                      FALSE
                                        -> [
                                          terminalArg151 \in
                                            {<<
                                              "value1_OF_MODEL", 1, "1", <<"1">>,
                                              <<1>>
                                            >>} |->
                                            FALSE
                                        ]
                                          = [
                                            terminalArg152 \in
                                              {<<
                                                "value1_OF_MODEL", 1, "1", <<
                                                  "1"
                                                >>, <<1>>
                                              >>} |->
                                              FALSE
                                          ]
                                  THEN (Tail(<<<<"value1_OF_MODEL">>>>))[
                                    (Head([
                                      terminalArg153 \in
                                        {<<
                                          <<<<1>>>>, "value1_OF_MODEL", "1", "1",
                                          {{1}}
                                        >>} |->
                                        <<1>>
                                    ][
                                      <<
                                        <<<<1>>>>, "default_OF_MODEL", var0, "",
                                        {{1}}
                                      >>
                                    ]))
                                  ]
                                  ELSE Append((SubSeq((Append(<<
                                    "value1_OF_MODEL"
                                  >>, "default_OF_MODEL")), 1, step)), "default_OF_MODEL")))),
                              <<"value1_OF_MODEL">> } |->
                            FALSE
                        ][
                          <<"value1_OF_MODEL", "value2_OF_MODEL">>
                        ]
                          <=> FALSE
                    IN
                    LET (*
                      @type: ((Set(Set(Seq(Bool))), Bool) => { field63: Str, field64: (Seq(MODEL) -> (Int -> Str)) });
                    *)
                    LocalOp156(parameter154, parameter155) ==
                      [field63 |-> var0,
                        field64 |->
                          [
                            terminalArg157 \in
                              { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                              [ terminalArg158 \in {1} |-> "" ]
                          ]]
                    IN
                    FALSE
                      -> <<
                        var0, <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>, [field45 |->
                            ""]
                      >>
                    [] OTHER
                      -> <<
                        var0, <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>, [field45 |->
                            ""]
                      >>)[
                    2
                  ])),
                  { "value1_OF_MODEL", "value2_OF_MODEL" },
                  { "value1_OF_MODEL", "value2_OF_MODEL" },
                  { "value1_OF_MODEL", "value2_OF_MODEL" },
                  { "value1_OF_MODEL", "value2_OF_MODEL" } } }))),
          field42 |->
            <<1, <<"value1_OF_MODEL", "value2_OF_MODEL">>, "default_OF_MODEL">>,
          field43 |-> step,
          field44 |->
            <<
              <<
                [field37 |-> <<"1">>,
                  field38 |-> [field39 |-> "1", field40 |-> TRUE]]
              >>, <<
                [field37 |-> <<"2">>,
                  field38 |-> [field39 |-> "2", field40 |-> FALSE]]
              >>, <<
                [field37 |-> <<"3">>,
                  field38 |-> [field39 |-> "3", field40 |-> TRUE]]
              >>
            >>][
          "field44"
        ])
          \o <<
            [field37 |-> <<"1">>,
              field38 |-> [field39 |-> "1", field40 |-> TRUE]], [field37 |->
                <<"2">>,
              field38 |-> [field39 |-> "2", field40 |-> FALSE]], [field37 |->
                <<"3">>,
              field38 |-> [field39 |-> "3", field40 |-> TRUE]]
          >>),
        <<
          [field37 |-> <<"1">>, field38 |-> [field39 |-> "1", field40 |-> TRUE]],
          [field37 |-> <<"2">>,
            field38 |-> [field39 |-> "2", field40 |-> FALSE]], [field37 |->
              <<"3">>,
            field38 |-> [field39 |-> "3", field40 |-> TRUE]]
        >> }
      ELSE { <<
          [field37 |-> <<"1">>, field38 |-> [field39 |-> "1", field40 |-> TRUE]]
        >>,
        <<
          [field37 |-> <<"2">>,
            field38 |-> [field39 |-> "2", field40 |-> FALSE]]
        >>,
        <<
          [field37 |-> <<"3">>, field38 |-> [field39 |-> "3", field40 |-> TRUE]]
        >> }))
        >= 1)
        \in { TRUE, FALSE }
        <=> FALSE
        -> step
      [] FALSE -> 1
      [] FALSE -> step
      [] FALSE -> 1
      [] FALSE -> step
      [] OTHER -> 1)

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
