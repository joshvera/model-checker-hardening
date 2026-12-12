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
            terminalArg268 \in
              { [ indexedArg269 \in {TRUE} |-> 1 ],
                [ indexedArg270 \in {FALSE} |-> 2 ],
                [ indexedArg271 \in {TRUE} |-> 3 ] } |->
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
                            [field135 |-> "", field136 |-> var0, field137 |-> 1]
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
                          [
                            (LET (*
                              @type: ((<<Bool, (Str -> { field163: Int })>>) => (Str -> MODEL));
                            *)
                            LocalOp252(parameter251) ==
                              [
                                terminalArg253 \in { "1", "2", "3" } |->
                                  "default_OF_MODEL"
                              ]
                            IN
                            [
                              terminalArg254 \in { "1", "2", "3" } |->
                                parameter163
                            ]) EXCEPT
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
                                  @type: ((Set(Str)) => { field143: Int, field144: Int, field145: { field146: MODEL, field147: { field148: Int, field149: Int } }, field150: Int });
                                *)
                                LocalOp239(parameter238) ==
                                  <<
                                    [field143 |-> 1,
                                      field144 |-> 1,
                                      field145 |->
                                        [field146 |-> "value1_OF_MODEL",
                                          field147 |->
                                            [field148 |-> 1, field149 |-> 1]],
                                      field150 |-> 1], [field143 |-> 2,
                                      field144 |-> 2,
                                      field145 |->
                                        [field146 |-> "value2_OF_MODEL",
                                          field147 |->
                                            [field148 |-> 2, field149 |-> 2]],
                                      field150 |-> 2], [field143 |-> 3,
                                      field144 |-> 3,
                                      field145 |->
                                        [field146 |-> "value3_OF_MODEL",
                                          field147 |->
                                            [field148 |-> 3, field149 |-> 3]],
                                      field150 |-> 3]
                                  >>[
                                    1
                                  ]
                                IN
                                LET (*
                                  @type: (() => { field139: MODEL, field140: <<(Str -> Str), Str, Set(Bool)>> });
                                *)
                                LocalOp240 ==
                                  <<
                                    "", [field151 |-> "default_OF_MODEL",
                                      field152 |-> var0,
                                      field153 |-> { TRUE, FALSE }], FALSE, [field139 |->
                                        parameter163,
                                      field140 |->
                                        <<
                                          [
                                            terminalArg241 \in { "1", "2", "3" } |->
                                              ""
                                          ], var0, { TRUE, FALSE }
                                        >>], [field154 |-> "",
                                      field155 |->
                                        [field156 |-> var0, field157 |-> 1],
                                      field158 |-> { "1", "2", "3" }]
                                  >>[
                                    4
                                  ]
                                IN
                                LET (*
                                  @type: (() => { field139: MODEL, field140: <<(Str -> Str), Str, Set(Bool)>> });
                                *)
                                LocalOp242 ==
                                  [field139 |-> "default_OF_MODEL",
                                    field140 |->
                                      <<
                                        [
                                          terminalArg243 \in { "1", "2", "3" } |->
                                            ""
                                        ], var0, { TRUE, FALSE }
                                      >>]
                                IN
                                [field139 |-> parameter163,
                                  field140 |->
                                    <<
                                      [
                                        terminalArg244 \in { "1", "2", "3" } |->
                                          ""
                                      ], var0, { TRUE, FALSE }
                                    >>])[
                                  "field139"
                                ]
                          ] EXCEPT
                            ![var0] =
                              parameter161((SubSeq(<<
                                "value1_OF_MODEL", "value2_OF_MODEL"
                              >>, 1, 1))[
                                (1 % 1)
                              ])
                        ] EXCEPT
                          ![LET (*
                            @type: (({ field159: { field160: (MODEL -> Str) }, field161: <<Set(MODEL), Set(MODEL), (Int -> Int), Str>>, field162: MODEL }, <<MODEL>>, Bool, Seq(<<MODEL>>)) => Str);
                          *)
                          LocalOp249(parameter245, parameter246, parameter247, parameter248) ==
                            IF actionArg159
                            THEN CHOOSE bound250 \in { "1", "2", "3" }:
                              actionArg159
                            ELSE IF FALSE THEN "" ELSE var0
                          IN
                          <<<<"1", "2", "3">>>>[1][(IF FALSE THEN 1 ELSE 1)]] =
                            parameter163
                      ]
                    IN
                    1)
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
                      indexedArg255 \in {"value1_OF_MODEL"} |->
                        "value1_OF_MODEL"
                    ], [
                      indexedArg256 \in {"value2_OF_MODEL"} |->
                        "value2_OF_MODEL"
                    ]
                  >>,
                  <<
                    [
                      indexedArg257 \in {"value1_OF_MODEL"} |->
                        "value1_OF_MODEL"
                    ], [
                      indexedArg258 \in {"value2_OF_MODEL"} |->
                        "value2_OF_MODEL"
                    ]
                  >>,
                  <<
                    [
                      indexedArg259 \in {"value1_OF_MODEL"} |->
                        "value1_OF_MODEL"
                    ], [
                      indexedArg260 \in {"value2_OF_MODEL"} |->
                        "value2_OF_MODEL"
                    ]
                  >>,
                  <<
                    [
                      indexedArg261 \in {"value1_OF_MODEL"} |->
                        "value1_OF_MODEL"
                    ], [
                      indexedArg262 \in {"value2_OF_MODEL"} |->
                        "value2_OF_MODEL"
                    ]
                  >> }
                  \subseteq { <<
                      [
                        indexedArg263 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ]
                    >>,
                    <<
                      [
                        indexedArg264 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ]
                    >> }
                THEN FALSE
                ELSE actionArg159
                THEN <<TRUE, FALSE>>
                ELSE <<TRUE, FALSE>>))
                  -> <<
                    <<<<[ indexedArg265 \in {TRUE} |-> 1 ]>>>>, <<
                      <<[ indexedArg266 \in {FALSE} |-> 2 ]>>
                    >>, <<<<[ indexedArg267 \in {TRUE} |-> 3 ]>>>>
                  >>)))))))] =
              { "1", "2", "3" }
        ][
          [ terminalArg272 \in { TRUE, FALSE } |-> 1 ]
        ]),
      field67 |-> [ terminalArg273 \in { "1", "2", "3" } |-> "" ],
      field68 |-> FALSE,
      field69 |-> "default_OF_MODEL",
      field70 |->
        <<
          [field71 |-> "value1_OF_MODEL",
            field72 |-> "value1_OF_MODEL",
            field73 |-> "value1_OF_MODEL"], [field71 |-> "value2_OF_MODEL",
            field72 |-> "value2_OF_MODEL",
            field73 |-> "value2_OF_MODEL"]
        >>,
      field74 |->
        [field75 |-> [field76 |-> parameter163, field77 |-> var0],
          field78 |-> <<1, 2, 3>>,
          field79 |-> { 1, 2, 3 },
          field80 |-> actionArg159,
          field81 |-> 1],
      field82 |-> { [field83 |-> 1], [field83 |-> 2], [field83 |-> 3] },
      field84 |-> 1]})
  IN
  FALSE
  THEN [field65 |-> <<1, "">>]
  ELSE [field65 |-> <<1, var0>>])[
    "field65"
  ][
    1
  ]
    < 1
  THEN var0' = ""
  ELSE var0' = ""

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in DOMAIN (LET (*
        @type: (({ field168: ((Int -> Int) -> Bool), field169: Bool, field170: Set(Bool) }) => Set({ field171: Seq(Bool) }));
      *)
      LocalOp275(parameter274) ==
        { (CHOOSE bound276 \in {[field172 |->
              (Append((Append((CASE (label277 ::
                    [field174 |->
                        (Head(<<
                          (Head((LET (*
                            @type: (() => Str);
                          *)
                          LocalOp278 ==
                            CASE <<TRUE, FALSE>>[
                                ((label279 ::
                                  (IF Head([
                                    [
                                      terminalArg280 \in
                                        { [
                                            indexedArg281 \in {{1}} |->
                                              <<<<"value1_OF_MODEL">>, <<1>>>>
                                          ],
                                          [
                                            indexedArg282 \in {{2}} |->
                                              <<<<"value2_OF_MODEL">>, <<2>>>>
                                          ],
                                          [
                                            indexedArg283 \in {{3}} |->
                                              <<<<"value3_OF_MODEL">>, <<3>>>>
                                          ] } |->
                                        <<TRUE, FALSE>>
                                    ][
                                      [
                                        terminalArg284 \in { {1}, {2}, {3} } |->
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
                                    [field177 |->
                                        [field175 |-> FALSE,
                                          field176 |->
                                            [
                                              terminalArg285 \in
                                                { <<"value1_OF_MODEL">>,
                                                  <<"value2_OF_MODEL">> } |->
                                                1
                                            ]]] EXCEPT
                                      !["field177"] =
                                        [field175 |-> FALSE,
                                          field176 |->
                                            [
                                              terminalArg286 \in
                                                { <<"value1_OF_MODEL">>,
                                                  <<"value2_OF_MODEL">> } |->
                                                1
                                            ]]
                                  ][
                                    "field177"
                                  ]
                                  ELSE [field175 |-> FALSE,
                                    field176 |->
                                      [
                                        terminalArg287 \in
                                          { <<"value1_OF_MODEL">>,
                                            <<"value2_OF_MODEL">> } |->
                                          1
                                      ]]))[
                                  "field176"
                                ][
                                  (label288 ::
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
                                -> CHOOSE bound289 \in { ((LET (*
                                    @type: ((Bool) => Set(MODEL));
                                  *)
                                  LocalOp368(parameter367) ==
                                    {"default_OF_MODEL"}
                                  IN
                                  SubSeq((IF \E q290 \in {(Head(<<1, 2, 3>>))}:
                                    [
                                      terminalArg291 \in
                                        { [ indexedArg292 \in {1} |-> 1 ],
                                          [ indexedArg293 \in {2} |-> 2 ],
                                          [ indexedArg294 \in {3} |-> 3 ] } |->
                                        FALSE
                                    ][
                                      [ terminalArg295 \in { 1, 2, 3 } |-> 1 ]
                                    ]
                                      <=> (\E q296 \in { "1", "2", "3" }: FALSE)
                                  THEN IF label297 :: TRUE
                                  THEN (CASE FALSE
                                      -> <<
                                        [
                                          terminalArg298 \in
                                            { <<
                                                [
                                                  indexedArg299 \in {1} |->
                                                    [field178 |->
                                                        "value1_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg300 \in {2} |->
                                                    [field178 |->
                                                        "value2_OF_MODEL",
                                                      field179 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg301 \in {3} |->
                                                    [field178 |->
                                                        "value3_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>
                                    [] FALSE
                                      -> <<
                                        [
                                          terminalArg302 \in
                                            { <<
                                                [
                                                  indexedArg303 \in {1} |->
                                                    [field178 |->
                                                        "value1_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg304 \in {2} |->
                                                    [field178 |->
                                                        "value2_OF_MODEL",
                                                      field179 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg305 \in {3} |->
                                                    [field178 |->
                                                        "value3_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>
                                    [] FALSE
                                      -> <<
                                        [
                                          terminalArg306 \in
                                            { <<
                                                [
                                                  indexedArg307 \in {1} |->
                                                    [field178 |->
                                                        "value1_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg308 \in {2} |->
                                                    [field178 |->
                                                        "value2_OF_MODEL",
                                                      field179 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg309 \in {3} |->
                                                    [field178 |->
                                                        "value3_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >> } |->
                                            <<"1", "2">>
                                        ], "default_OF_MODEL"
                                      >>
                                    [] FALSE
                                      -> <<
                                        [
                                          terminalArg310 \in
                                            { <<
                                                [
                                                  indexedArg311 \in {1} |->
                                                    [field178 |->
                                                        "value1_OF_MODEL",
                                                      field179 |-> TRUE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg312 \in {2} |->
                                                    [field178 |->
                                                        "value2_OF_MODEL",
                                                      field179 |-> FALSE]
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg313 \in {3} |->
                                                    [field178 |->
                                                        "value3_OF_MODEL",
                                                      field179 |-> TRUE]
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
                                  LocalOp315(parameter314) ==
                                    CHOOSE bound316 \in { [
                                        indexedArg317 \in {<<{1}>>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg318 \in {<<{2}>>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg319 \in {<<{3}>>} |->
                                          "value3_OF_MODEL"
                                      ] }:
                                      FALSE
                                  IN
                                  Head(<<
                                    [
                                      indexedArg320 \in
                                        {<<
                                          [
                                            indexedArg321 \in {1} |->
                                              [field178 |-> "value1_OF_MODEL",
                                                field179 |-> TRUE]
                                          ]
                                        >>} |->
                                        <<"1">>
                                    ], [
                                      indexedArg322 \in
                                        {<<
                                          [
                                            indexedArg323 \in {2} |->
                                              [field178 |-> "value2_OF_MODEL",
                                                field179 |-> FALSE]
                                          ]
                                        >>} |->
                                        <<"2">>
                                    ], [
                                      indexedArg324 \in
                                        {<<
                                          [
                                            indexedArg325 \in {3} |->
                                              [field178 |-> "value3_OF_MODEL",
                                                field179 |-> TRUE]
                                          ]
                                        >>} |->
                                        <<"3">>
                                    ]
                                  >>)
                                  ELSE IF 1 \div 1 /= 1 % 1
                                  THEN CASE CHOOSE bound326 \in { TRUE, FALSE }:
                                      bound326
                                      -> [
                                        terminalArg327 \in
                                          { <<
                                              [
                                                indexedArg328 \in {1} |->
                                                  [field178 |->
                                                      "value1_OF_MODEL",
                                                    field179 |-> TRUE]
                                              ]
                                            >>,
                                            <<
                                              [
                                                indexedArg329 \in {2} |->
                                                  [field178 |->
                                                      "value2_OF_MODEL",
                                                    field179 |-> FALSE]
                                              ]
                                            >>,
                                            <<
                                              [
                                                indexedArg330 \in {3} |->
                                                  [field178 |->
                                                      "value3_OF_MODEL",
                                                    field179 |-> TRUE]
                                              ]
                                            >> } |->
                                          <<"1", "2">>
                                      ]
                                  ELSE (CHOOSE bound331 \in { <<
                                      [
                                        indexedArg332 \in
                                          {<<
                                            [
                                              indexedArg333 \in {1} |->
                                                [field178 |-> "value1_OF_MODEL",
                                                  field179 |-> TRUE]
                                            ]
                                          >>} |->
                                          <<"1">>
                                      ], "value1_OF_MODEL"
                                    >>,
                                    <<
                                      [
                                        indexedArg334 \in
                                          {<<
                                            [
                                              indexedArg335 \in {2} |->
                                                [field178 |-> "value2_OF_MODEL",
                                                  field179 |-> FALSE]
                                            ]
                                          >>} |->
                                          <<"2">>
                                      ], "value2_OF_MODEL"
                                    >>,
                                    <<
                                      [
                                        indexedArg336 \in
                                          {<<
                                            [
                                              indexedArg337 \in {3} |->
                                                [field178 |-> "value3_OF_MODEL",
                                                  field179 |-> TRUE]
                                            ]
                                          >>} |->
                                          <<"3">>
                                      ], "value3_OF_MODEL"
                                    >> }:
                                    FALSE)[
                                    1
                                  ])[
                                    (Append(((LET (*
                                      @type: ((Str) => Seq((Int -> { field178: MODEL, field179: Bool })));
                                    *)
                                    LocalOp339(parameter338) ==
                                      LET (*
                                        @type: ((Set({ field180: Str })) => Seq((Int -> { field178: MODEL, field179: Bool })));
                                      *)
                                      LocalOp341(parameter340) ==
                                        <<
                                          [
                                            indexedArg342 \in {1} |->
                                              [field178 |-> "value1_OF_MODEL",
                                                field179 |-> TRUE]
                                          ], [
                                            indexedArg343 \in {2} |->
                                              [field178 |-> "value2_OF_MODEL",
                                                field179 |-> FALSE]
                                          ], [
                                            indexedArg344 \in {3} |->
                                              [field178 |-> "value3_OF_MODEL",
                                                field179 |-> TRUE]
                                          ]
                                        >>
                                      IN
                                      <<
                                        [
                                          indexedArg345 \in {1} |->
                                            [field178 |-> "value1_OF_MODEL",
                                              field179 |-> TRUE]
                                        ], [
                                          indexedArg346 \in {2} |->
                                            [field178 |-> "value2_OF_MODEL",
                                              field179 |-> FALSE]
                                        ], [
                                          indexedArg347 \in {3} |->
                                            [field178 |-> "value3_OF_MODEL",
                                              field179 |-> TRUE]
                                        ]
                                      >>
                                    IN
                                    SubSeq((LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp348 ==
                                      LET (*
                                        @type: ((Bool) => { field181: (MODEL -> Set(Int)) });
                                      *)
                                      LocalOp350(parameter349) ==
                                        [field181 |->
                                            [
                                              terminalArg351 \in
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
                                    LocalOp353(parameter352) ==
                                      <<
                                        "", [
                                          terminalArg354 \in
                                            { [field182 |-> 1,
                                                field183 |-> TRUE,
                                                field184 |-> "value1_OF_MODEL",
                                                field185 |-> 1,
                                                field186 |-> TRUE],
                                              [field182 |-> 2,
                                                field183 |-> FALSE,
                                                field184 |-> "value2_OF_MODEL",
                                                field185 |-> 2,
                                                field186 |-> FALSE],
                                              [field182 |-> 3,
                                                field183 |-> TRUE,
                                                field184 |-> "value3_OF_MODEL",
                                                field185 |-> 3,
                                                field186 |-> TRUE] } |->
                                            <<parameter352>>
                                        ], FALSE
                                      >>[
                                        3
                                      ]
                                    IN
                                    [
                                      <<
                                        [
                                          indexedArg355 \in {1} |->
                                            [field178 |-> "value1_OF_MODEL",
                                              field179 |-> TRUE]
                                        ], [
                                          indexedArg356 \in {2} |->
                                            [field178 |-> "value2_OF_MODEL",
                                              field179 |-> FALSE]
                                        ], [
                                          indexedArg357 \in {3} |->
                                            [field178 |-> "value3_OF_MODEL",
                                              field179 |-> TRUE]
                                        ]
                                      >> EXCEPT
                                        ![1] =
                                          [
                                            terminalArg358 \in { 1, 2, 3 } |->
                                              [field178 |-> "default_OF_MODEL",
                                                field179 |-> FALSE]
                                          ]
                                    ]), (LET (*
                                      @type: (() => (Int -> Int));
                                    *)
                                    LocalOp359 ==
                                      [ terminalArg360 \in { 1, 2, 3 } |-> 1 ]
                                    IN
                                    [ terminalArg361 \in { 1, 2, 3 } |-> 1 ])[
                                      (1 \div 1)
                                    ], 3))), [
                                      terminalArg362 \in { 1, 2, 3 } |->
                                        [field178 |-> "default_OF_MODEL",
                                          field179 |-> FALSE]
                                    ]))
                                  ], (61
                                    - (CHOOSE bound363 \in {
                                      filtered364 \in { <<1>>, <<2>>, <<3>> }:
                                        FALSE
                                    }:
                                      label365(bound363) :: FALSE)[
                                      (Cardinality({[field187 |->
                                          "default_OF_MODEL",
                                        field188 |->
                                          <<<<FALSE, "default_OF_MODEL", "">>>>]}))
                                    ]
                                      ^ (IF FALSE
                                      THEN Len((CASE FALSE -> <<1, 2, 3>>
                                        [] FALSE -> <<1, 2, 3>>
                                        [] FALSE -> <<1, 2, 3>>
                                        [] FALSE -> <<1, 2, 3>>
                                        [] OTHER -> <<1, 2, 3>>))
                                      ELSE (CHOOSE bound366 \in { [field189 |->
                                            1,
                                          field190 |-> 1],
                                        [field189 |-> 2, field190 |-> 2],
                                        [field189 |-> 3, field190 |-> 3] }:
                                        FALSE)[
                                        "field189"
                                      ])), (LET (*
                                    @type: ((({ field191: Str, field192: { field193: MODEL, field194: Bool }, field195: Set(Str), field196: (Str -> MODEL), field197: Seq(Int), field198: Seq(MODEL) } -> Seq((MODEL -> Bool))), Set(Str), Int) => Int);
                                  *)
                                  LocalOp372(parameter369, parameter370, parameter371) ==
                                    parameter371
                                  IN
                                  LET (*
                                    @type: ((Bool, <<((MODEL -> MODEL) -> Str)>>) => Int);
                                  *)
                                  LocalOp375(parameter373, parameter374) ==
                                    Head([field199 |-> <<1, 2, 3>>,
                                      field200 |-> FALSE,
                                      field201 |-> parameter373,
                                      field202 |-> FALSE][
                                      "field199"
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
                            <<<<1, TRUE, [field173 |-> <<TRUE>>]>>>>, <<
                              <<2, FALSE, [field173 |-> <<FALSE>>]>>
                            >>, <<<<3, TRUE, [field173 |-> <<TRUE>>]>>>>
                          >>)[
                            1
                          ]))
                        >>))[
                          3
                        ]][
                      "field174"
                    ])
                    \in { [field173 |-> <<TRUE>>], [field173 |-> <<FALSE>>] }
                  -> <<
                    <<
                      [
                        indexedArg376 \in {<<"value1_OF_MODEL">>} |->
                          {"value1_OF_MODEL"}
                      ], [field171 |-> <<TRUE>>]
                    >>, <<
                      [
                        indexedArg377 \in {<<"value2_OF_MODEL">>} |->
                          {"value2_OF_MODEL"}
                      ], [field171 |-> <<FALSE>>]
                    >>
                  >>), <<
                [
                  terminalArg378 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    { "value1_OF_MODEL", "value2_OF_MODEL" }
                ], [field171 |-> <<TRUE, FALSE>>]
              >>)), <<
                [
                  terminalArg379 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    { "value1_OF_MODEL", "value2_OF_MODEL" }
                ], [field171 |-> <<TRUE, FALSE>>]
              >>))[
                1
              ][
                2
              ]]}:
            FALSE)[
            "field172"
          ],
          [field171 |-> <<TRUE, FALSE>>],
          [field171 |-> <<TRUE, FALSE>>] }
      IN
      [field165 |-> 1,
        field166 |-> [field164 |-> { "1", "2", "3" }],
        field167 |-> "default_OF_MODEL"])
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam380 \in label381 ::
        { (IF [
            (IF FALSE
            THEN [
              <<FALSE, "", { "1", "2", "3" }, [field203 |-> FALSE]>>[4] EXCEPT
                !["field203"] =
                  LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp382 ==
                    Cardinality({ (CHOOSE bound383 \in {(Head((CASE [
                          terminalArg384 \in {{"1"}} |->
                            FALSE
                        ][
                          {
                            (var0):
                              mapped385 \in
                                (SubSeq(<<{"1"}>>, (Cardinality({(CASE \E q386 \in
                                  {
                                    ({var0}):
                                      mapped387 \in
                                        {((LET (*
                                          @type: (() => Seq(Set(Str)));
                                        *)
                                        LocalOp389 == <<{var0}>>
                                        IN
                                        Tail((CHOOSE bound390 \in {<<
                                          [field205 |-> TRUE,
                                            field206 |-> TRUE,
                                            field207 |-> {"1"},
                                            field208 |->
                                              [ indexedArg391 \in {1} |-> TRUE ],
                                            field209 |-> "1"], [field204 |->
                                              <<{"1"}>>]
                                        >>}:
                                          FALSE)[
                                          2
                                        ][
                                          "field204"
                                        ])))},
                                      mapped388 \in
                                        (LET (*
                                          @type: ((Seq({ field210: Int })) => Str);
                                        *)
                                        LocalOp393(parameter392) ==
                                          IF (CASE TRUE
                                              \/ (CHOOSE bound394 \in {TRUE}:
                                                bound394)
                                              \/ FALSE = FALSE
                                              -> IF <<TRUE>>[1]
                                              THEN CASE FALSE
                                                  -> [field211 |->
                                                      "default_OF_MODEL",
                                                    field212 |->
                                                      "default_OF_MODEL",
                                                    field213 |->
                                                      "default_OF_MODEL",
                                                    field214 |-> <<FALSE>>]
                                              ELSE [
                                                [field211 |-> "default_OF_MODEL",
                                                  field212 |->
                                                    "default_OF_MODEL",
                                                  field213 |->
                                                    "default_OF_MODEL",
                                                  field214 |-> <<FALSE>>] EXCEPT
                                                  !["field212"] =
                                                    "default_OF_MODEL"
                                              ]
                                            [] OTHER
                                              -> [
                                                terminalArg395 \in {1} |->
                                                  [
                                                    terminalArg396 \in {1} |->
                                                      [field211 |->
                                                          "default_OF_MODEL",
                                                        field212 |->
                                                          "default_OF_MODEL",
                                                        field213 |->
                                                          "default_OF_MODEL",
                                                        field214 |-> <<FALSE>>]
                                                  ]
                                              ][
                                                1
                                              ][
                                                <<1>>[1]
                                              ])
                                            \notin {}
                                          THEN LET (*
                                            @type: ((Int, Set((Set(MODEL) -> Bool)), (Str -> { field215: { field216: Str } }), ((Set(Bool)) => <<Seq(Int), Seq(Str), { field217: MODEL, field218: Int }, Bool>>), ({ field219: <<Int>>, field220: <<Str, Bool, Bool>> } -> Set(<<Bool>>))) => { field221: Set(MODEL) });
                                          *)
                                          LocalOp402(parameter397, parameter398,
                                          parameter399, parameter400(_), parameter401) ==
                                            [
                                              (IF FALSE
                                              THEN <<
                                                [field221 |->
                                                    {"value1_OF_MODEL"}]
                                              >>
                                              ELSE <<
                                                [field221 |->
                                                    {"value1_OF_MODEL"}]
                                              >>)[
                                                1
                                              ] EXCEPT
                                                !["field221"] =
                                                  {
                                                    filtered403 \in
                                                      {
                                                        ("default_OF_MODEL"):
                                                          mapped404 \in
                                                            {<<
                                                              "1", <<
                                                                [field222 |->
                                                                    "1"]
                                                              >>, TRUE
                                                            >>},
                                                          mapped405 \in {1}
                                                      }:
                                                      parameter397 > 1
                                                  }
                                            ]
                                          IN
                                          [
                                            (CHOOSE bound406 \in {<<"1">>}:
                                              FALSE) EXCEPT
                                              ![1 * 1] =
                                                CHOOSE bound407 \in {"1"}: FALSE
                                          ][
                                            (LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp408 ==
                                              Cardinality({<<TRUE>>})
                                            IN
                                            <<1>>[1])
                                          ]
                                          ELSE var0
                                        IN
                                        LET (*
                                          @type: ((Seq(MODEL), Str, Str, Int, MODEL, Set({ field223: Seq(Bool) }), Int) => Set(Set(Str)));
                                        *)
                                        LocalOp416(parameter409, parameter410, parameter411,
                                        parameter412, parameter413, parameter414,
                                        parameter415) ==
                                          LET (*
                                            @type: (() => Set(Set(Str)));
                                          *)
                                          LocalOp417 ==
                                            <<>>[
                                              (CHOOSE bound418 \in [
                                                terminalArg419 \in
                                                  {[
                                                    indexedArg420 \in {<<"1">>} |->
                                                      <<1>>
                                                  ]} |->
                                                  {1}
                                              ][
                                                [
                                                  terminalArg421 \in {<<"1">>} |->
                                                    <<1>>
                                                ]
                                              ]:
                                                [field224 |-> FALSE]["field224"])
                                            ][
                                              parameter415
                                            ]
                                          IN
                                          {}
                                        IN
                                        {
                                          ([field225 |-> FALSE,
                                            field226 |-> {"1"},
                                            field227 |-> <<TRUE>>][
                                            "field226"
                                          ]):
                                            mapped422 \in
                                              {{[
                                                [
                                                  [
                                                    [
                                                      (CASE FALSE
                                                          -> [
                                                            terminalArg428 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] FALSE
                                                          -> [
                                                            terminalArg429 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] FALSE
                                                          -> [
                                                            terminalArg430 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] OTHER
                                                          -> [
                                                            terminalArg431 \in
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
                                                        LocalOp423 == 1
                                                        IN
                                                        LET (*
                                                          @type: ((Int, Set(Str), Seq(<<Seq(Str)>>)) => Set(Int));
                                                        *)
                                                        LocalOp427(parameter424,
                                                        parameter425, parameter426) ==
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
                                    CASE (CASE FALSE -> "model432_OF_MODEL"
                                        [] OTHER
                                          -> IF (CHOOSE bound433 \in {1}: FALSE)
                                            + [ terminalArg434 \in {"1"} |-> 1 ][
                                              var0
                                            ]
                                            > (IF FALSE
                                            THEN <<
                                              "", [field228 |->
                                                  [field229 |->
                                                      "default_OF_MODEL"],
                                                field230 |-> FALSE,
                                                field231 |-> <<TRUE>>], 1
                                            >>
                                            ELSE <<
                                              var0, [field228 |->
                                                  [field229 |->
                                                      "default_OF_MODEL"],
                                                field230 |-> FALSE,
                                                field231 |-> <<TRUE>>], 1
                                            >>)[
                                              3
                                            ]
                                          THEN IF ~(1 > 1)
                                          THEN LET (*
                                            @type: ((Bool, Int, Bool) => { field232: (Bool -> { field233: Str, field234: Int }) });
                                          *)
                                          LocalOp438(parameter435, parameter436,
                                          parameter437) ==
                                            [field235 |->
                                                [field232 |->
                                                    [
                                                      terminalArg439 \in {TRUE} |->
                                                        [field233 |-> "",
                                                          field234 |-> 1]
                                                    ]]][
                                              "field235"
                                            ]
                                          IN
                                          LET (*
                                            @type: ((Bool) => Set(Set((Int -> Str))));
                                          *)
                                          LocalOp441(parameter440) ==
                                            {{[ indexedArg442 \in {1} |-> "1" ]}}
                                          IN
                                          LET (*
                                            @type: (((Seq(Set(MODEL)) -> Int), Str) => MODEL);
                                          *)
                                          LocalOp445(parameter443, parameter444) ==
                                            [
                                              terminalArg446 \in {"1"} |->
                                                "default_OF_MODEL"
                                            ][
                                              var0
                                            ]
                                          IN
                                          CASE FALSE -> "default_OF_MODEL"
                                            [] FALSE -> "default_OF_MODEL"
                                          ELSE "default_OF_MODEL"
                                          ELSE CASE [
                                              terminalArg447 \in {TRUE} |->
                                                [
                                                  terminalArg448 \in {TRUE} |->
                                                    1
                                                ]
                                            ][
                                              FALSE
                                            ]
                                              \notin {[
                                                terminalArg449 \in {TRUE} |->
                                                  1
                                              ]}
                                              -> (IF FALSE
                                              THEN <<
                                                <<
                                                  {1}, "default_OF_MODEL", "default_OF_MODEL",
                                                  <<1>>, 1
                                                >>, "default_OF_MODEL", [field236 |->
                                                    [field237 |-> ""]], "default_OF_MODEL"
                                              >>
                                              ELSE <<
                                                <<
                                                  {1}, "default_OF_MODEL", "default_OF_MODEL",
                                                  <<1>>, 1
                                                >>, "default_OF_MODEL", [field236 |->
                                                    [field237 |-> var0]], "default_OF_MODEL"
                                              >>)[
                                                4
                                              ]
                                            [] [
                                              <<FALSE, FALSE>> EXCEPT
                                                ![2] = FALSE
                                            ][
                                              1
                                            ]
                                              -> CHOOSE bound450 \in {"value1_OF_MODEL"}:
                                                FALSE
                                            [] OTHER -> "default_OF_MODEL")
                                        \notin {"value1_OF_MODEL"}
                                        -> FALSE
                                    -> [
                                      terminalArg451 \in {"value1_OF_MODEL"} |->
                                        <<"default_OF_MODEL">>
                                    ]
                                  [] FALSE
                                    -> [
                                      terminalArg452 \in {"value1_OF_MODEL"} |->
                                        <<"default_OF_MODEL">>
                                    ]
                                  [] OTHER
                                    -> [
                                      terminalArg453 \in {"value1_OF_MODEL"} |->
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
                        [] FALSE -> <<<<TRUE>>>>
                        [] FALSE -> <<<<TRUE>>>>)))}:
                        FALSE),
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>>,
                      <<FALSE>> })
                      <= 1
                  IN
                  FALSE
            ]
            ELSE [field203 |-> FALSE]) EXCEPT
              !["field203"] = FALSE
          ][
            "field203"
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
      \/ (\E actionParam454 \in Head((Append((IF (CASE FALSE
          -> CASE (label455 ::
              (LET (*
                @type: ((MODEL, (<<Seq(Int), Bool, MODEL, Seq(Bool), MODEL, Str>> -> Seq((Int -> Str))), (Set((Int -> MODEL)) -> MODEL), Int) => MODEL);
              *)
              LocalOp460(parameter456, parameter457, parameter458, parameter459) ==
                IF label461 :: (parameter456 = parameter456)
                THEN IF (LET (*
                  @type: (() => Str);
                *)
                LocalOp462 ==
                  CASE (IF ~((LET (*
                        @type: ((((<<(Bool -> Bool), { field239: Bool }>>) => Int), (Int -> Str)) => { field238: Bool });
                      *)
                      LocalOp465(parameter463(_), parameter464) ==
                        label466 ::
                          (label467 ::
                            (CASE \E q468 \in {{[
                                arg469 \in
                                  { [field243 |-> <<"value1_OF_MODEL">>],
                                    [field243 |-> <<"value2_OF_MODEL">>] } |->
                                  "default_OF_MODEL"
                              ][
                                (IF FALSE
                                THEN [field243 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>]
                                ELSE [field243 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>])
                              ]}}:
                                CHOOSE bound470 \in { (\E q471 \in q468:
                                    parameter459 > 1),
                                  ({ TRUE, FALSE } \subseteq { TRUE, FALSE }
                                    /\ (CHOOSE bound472 \in { TRUE, FALSE }:
                                      FALSE)
                                    /\ (FALSE /\ FALSE)
                                    /\ (CASE FALSE -> FALSE
                                      [] FALSE -> FALSE
                                      [] FALSE -> FALSE)
                                    /\ FALSE
                                    /\ (CHOOSE bound473 \in { TRUE, FALSE }:
                                      bound473)
                                    /\ (IF FALSE THEN FALSE ELSE FALSE)),
                                  (LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp474 == var0
                                  IN
                                  Head(<<TRUE, FALSE>>)),
                                  ((label475(q468) :: parameter459)
                                    > Head(<<1, 2, 3>>)),
                                  (CASE { [
                                        indexedArg476 \in
                                          {[ indexedArg477 \in {1} |-> TRUE ]} |->
                                          "1"
                                      ],
                                      [
                                        indexedArg478 \in
                                          {[ indexedArg479 \in {2} |-> FALSE ]} |->
                                          "2"
                                      ],
                                      [
                                        indexedArg480 \in
                                          {[ indexedArg481 \in {3} |-> TRUE ]} |->
                                          "3"
                                      ] }
                                      = { [
                                          indexedArg482 \in
                                            {[ indexedArg483 \in {1} |-> TRUE ]} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg484 \in
                                            {[ indexedArg485 \in {2} |-> FALSE ]} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg486 \in
                                            {[ indexedArg487 \in {3} |-> TRUE ]} |->
                                            "3"
                                        ] }
                                      -> LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp488 == FALSE
                                      IN
                                      FALSE
                                    [] OTHER -> FALSE \/ FALSE) }:
                                  (CHOOSE bound489 \in { <<
                                      <<1, 2, 3>>, FALSE, parameter456, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound470, parameter456, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", var0
                                    >>,
                                    <<
                                      <<1, 2, 3>>, FALSE, parameter456, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound470, parameter456, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", var0
                                    >> }:
                                    1 >= parameter459)[
                                    2
                                  ]
                                -> [
                                  (CASE ~([field244 |->
                                        [
                                          terminalArg490 \in
                                            { <<"1">>, <<"2">>, <<"3">> } |->
                                            FALSE
                                        ]]
                                      \notin { [field244 |->
                                            [
                                              indexedArg491 \in {<<"1">>} |->
                                                TRUE
                                            ]],
                                        [field244 |->
                                            [
                                              indexedArg492 \in {<<"2">>} |->
                                                FALSE
                                            ]],
                                        [field244 |->
                                            [
                                              indexedArg493 \in {<<"3">>} |->
                                                TRUE
                                            ]] })
                                      -> label494 ::
                                        [
                                          <<
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE]
                                          >> EXCEPT
                                            ![1] =
                                              [field240 |->
                                                  <<[field238 |-> FALSE]>>,
                                                field241 |-> FALSE,
                                                field242 |-> FALSE]
                                        ]) EXCEPT
                                    ![1] =
                                      CASE <<<<1>>, <<2>>, <<3>>>>
                                          \in { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                                          => (\A q495 \in { <<
                                              <<<<1>>, {TRUE}>>
                                            >>,
                                            <<<<<<2>>, {FALSE}>>>>,
                                            <<<<<<3>>, {TRUE}>>>> }:
                                            FALSE)
                                          -> CHOOSE bound496 \in { [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE],
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE],
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE],
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE],
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE],
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE],
                                            [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE] }:
                                            1 < parameter459
                                        [] ~FALSE
                                          -> [
                                            terminalArg497 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field245 |->
                                                  [field240 |->
                                                      <<[field238 |-> FALSE]>>,
                                                    field241 |-> FALSE,
                                                    field242 |-> FALSE],
                                                field246 |-> { TRUE, FALSE },
                                                field247 |-> ""]
                                          ][
                                            parameter456
                                          ][
                                            "field245"
                                          ]
                                        [] [
                                          terminalArg498 \in { "1", "2", "3" } |->
                                            [
                                              terminalArg499 \in
                                                { [field248 |-> <<1>>],
                                                  [field248 |-> <<2>>],
                                                  [field248 |-> <<3>>] } |->
                                                1
                                            ]
                                        ][
                                          var0
                                        ]
                                          \notin [{ [field248 |-> <<1>>],
                                            [field248 |-> <<2>>],
                                            [field248 |-> <<3>>] }
                                            -> { 1, 2, 3 }]
                                          -> (<<
                                            [field240 |->
                                                <<[field238 |-> TRUE]>>,
                                              field241 |-> TRUE,
                                              field242 |-> TRUE], [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE]
                                          >>
                                            \o <<
                                              [field240 |->
                                                  <<[field238 |-> TRUE]>>,
                                                field241 |-> TRUE,
                                                field242 |-> TRUE], [field240 |->
                                                  <<[field238 |-> FALSE]>>,
                                                field241 |-> FALSE,
                                                field242 |-> FALSE]
                                            >>)[
                                            parameter459
                                          ]
                                        [] [field249 |-> "default_OF_MODEL",
                                          field250 |-> FALSE][
                                          "field250"
                                        ]
                                          <=> <<TRUE, FALSE>>[parameter459]
                                          -> (Tail(<<
                                            [field240 |->
                                                <<[field238 |-> TRUE]>>,
                                              field241 |-> TRUE,
                                              field242 |-> TRUE], [field240 |->
                                                <<[field238 |-> FALSE]>>,
                                              field241 |-> FALSE,
                                              field242 |-> FALSE]
                                          >>))[
                                            (CHOOSE bound500 \in { 1, 2, 3 }:
                                              FALSE)
                                          ]
                                        [] OTHER
                                          -> (Head(<<
                                            [field251 |->
                                                [field240 |->
                                                    <<[field238 |-> TRUE]>>,
                                                  field241 |-> TRUE,
                                                  field242 |-> TRUE]], [field251 |->
                                                [field240 |->
                                                    <<[field238 |-> FALSE]>>,
                                                  field241 |-> FALSE,
                                                  field242 |-> FALSE]]
                                          >>))[
                                            "field251"
                                          ]
                                ][
                                  1
                                ]
                              [] OTHER
                                -> [field240 |->
                                    <<
                                      (Head(<<
                                        [field252 |-> 1,
                                          field253 |->
                                            [
                                              indexedArg501 \in {<<TRUE>>} |->
                                                [field238 |-> TRUE]
                                            ],
                                          field254 |-> 1,
                                          field255 |->
                                            [
                                              indexedArg502 \in
                                                {[
                                                  indexedArg503 \in {"1"} |->
                                                    "1"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field256 |-> "1",
                                          field257 |-> TRUE], [field252 |-> 2,
                                          field253 |->
                                            [
                                              indexedArg504 \in {<<FALSE>>} |->
                                                [field238 |-> FALSE]
                                            ],
                                          field254 |-> 2,
                                          field255 |->
                                            [
                                              indexedArg505 \in
                                                {[
                                                  indexedArg506 \in {"2"} |->
                                                    "2"
                                                ]} |->
                                                {FALSE}
                                            ],
                                          field256 |-> "2",
                                          field257 |-> FALSE], [field252 |-> 3,
                                          field253 |->
                                            [
                                              indexedArg507 \in {<<TRUE>>} |->
                                                [field238 |-> TRUE]
                                            ],
                                          field254 |-> 3,
                                          field255 |->
                                            [
                                              indexedArg508 \in
                                                {[
                                                  indexedArg509 \in {"3"} |->
                                                    "3"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field256 |-> "3",
                                          field257 |-> TRUE]
                                      >>))[
                                        "field253"
                                      ][
                                        (Append([
                                          <<TRUE, FALSE>> EXCEPT
                                            ![1] = FALSE
                                        ], (IsFiniteSet({ <<{1}>>,
                                          <<{2}>>,
                                          <<{3}>> }))))
                                      ]
                                    >>,
                                  field241 |->
                                    parameter456
                                      /= [
                                        terminalArg510 \in { TRUE, FALSE } |->
                                          [
                                            terminalArg511 \in
                                              { <<"value1_OF_MODEL">>,
                                                <<"value2_OF_MODEL">> } |->
                                              parameter456
                                          ]
                                      ][
                                        (parameter459 > 1)
                                      ][
                                        (Append(<<
                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                        >>, (IF FALSE
                                        THEN "default_OF_MODEL"
                                        ELSE parameter456)))
                                      ],
                                  field242 |->
                                    \A q512 \in IF parameter459 ^ 1
                                      >= <<1, 2, 3>>[parameter459]
                                    THEN {(1 \div parameter459)}
                                    ELSE {(CHOOSE bound513 \in { 1, 2, 3 }:
                                      FALSE)}:
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp514 == var0
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp515 ==
                                        CHOOSE bound516 \in {""}: FALSE
                                      IN
                                      IsFiniteSet({ 1, 2, 3 })])[
                              "field240"
                            ][
                              1
                            ])
                      IN
                      LET (*
                        @type: ((Seq(<<Str, { field258: Int }>>)) => (Seq(Int) -> Bool));
                      *)
                      LocalOp518(parameter517) ==
                        [ terminalArg519 \in { <<1>>, <<2>>, <<3>> } |-> FALSE ]
                      IN
                      LET (*
                        @type: (() => { field238: Bool });
                      *)
                      LocalOp520 == [field238 |-> FALSE]
                      IN
                      [field238 |-> FALSE])[
                        "field238"
                      ]
                      /\ FALSE)
                    THEN 1
                    ELSE parameter459)
                      >= 1
                      -> var0
                    [] FALSE -> ""
                    [] FALSE -> var0
                    [] OTHER -> ""
                IN
                [ terminalArg521 \in { TRUE, FALSE } |-> FALSE ])[
                  FALSE
                ]
                  => FALSE
                THEN "default_OF_MODEL"
                ELSE parameter456
                ELSE "default_OF_MODEL"
              IN
              LET (*@type: (() => MODEL); *) LocalOp522 == "default_OF_MODEL" IN
              "default_OF_MODEL"))
              /= "default_OF_MODEL"
              -> FALSE
        [] FALSE -> FALSE
        [] OTHER -> FALSE)
        <=> FALSE
      THEN <<{TRUE}, {FALSE}>>
      ELSE <<{TRUE}, {FALSE}>>), { TRUE, FALSE }))):
        \E actionParam523 \in { "value1_OF_MODEL", "value2_OF_MODEL" }:
          step < 5
            /\ FALSE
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
