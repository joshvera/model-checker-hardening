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
                        (Head((SubSeq((Append(<<
                          <<1, TRUE, [field173 |-> <<TRUE>>]>>, <<
                            2, FALSE, [field173 |-> <<FALSE>>]
                          >>, <<3, TRUE, [field173 |-> <<TRUE>>]>>
                        >>, <<1, FALSE, [field173 |-> <<TRUE, FALSE>>]>>)
                          \o Append((Append((Tail((label278 ::
                            <<
                              (CHOOSE bound279 \in {}:
                                (LET (*
                                    @type: ((({ field176: Set(Int) } -> (<<Int, Int, MODEL, Bool, Str, Bool>> -> Set(Str))), MODEL, Int) => Str);
                                  *)
                                  LocalOp283(parameter280, parameter281, parameter282) ==
                                    ""
                                  IN
                                  LET (*
                                    @type: (() => Int);
                                  *)
                                  LocalOp284 == 1
                                  IN
                                  1)
                                    % Cardinality({ [
                                        indexedArg285 \in {"1"} |->
                                          TRUE
                                      ],
                                      [ indexedArg286 \in {"2"} |-> FALSE ],
                                      [ indexedArg287 \in {"3"} |-> TRUE ] })
                                    <= Head(<<1, 2, 3>>)
                                  /\ [field177 |-> <<FALSE>>]["field177"][1]
                                  /\ ~((IF FALSE THEN 1 ELSE 1)
                                    >= (IF FALSE THEN 1 ELSE 1))), [
                                (IF label288 :: TRUE
                                THEN (CASE FALSE
                                    -> <<
                                      [
                                        terminalArg289 \in
                                          { <<
                                              [
                                                indexedArg290 \in
                                                  {[
                                                    indexedArg291 \in {"1"} |->
                                                      1
                                                  ]} |->
                                                  "value1_OF_MODEL"
                                              ], {TRUE}
                                            >>,
                                            <<
                                              [
                                                indexedArg292 \in
                                                  {[
                                                    indexedArg293 \in {"2"} |->
                                                      2
                                                  ]} |->
                                                  "value2_OF_MODEL"
                                              ], {FALSE}
                                            >>,
                                            <<
                                              [
                                                indexedArg294 \in
                                                  {[
                                                    indexedArg295 \in {"3"} |->
                                                      3
                                                  ]} |->
                                                  "value3_OF_MODEL"
                                              ], {TRUE}
                                            >> } |->
                                          ""
                                      ], "default_OF_MODEL"
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg296 \in
                                          { <<
                                              [
                                                indexedArg297 \in
                                                  {[
                                                    indexedArg298 \in {"1"} |->
                                                      1
                                                  ]} |->
                                                  "value1_OF_MODEL"
                                              ], {TRUE}
                                            >>,
                                            <<
                                              [
                                                indexedArg299 \in
                                                  {[
                                                    indexedArg300 \in {"2"} |->
                                                      2
                                                  ]} |->
                                                  "value2_OF_MODEL"
                                              ], {FALSE}
                                            >>,
                                            <<
                                              [
                                                indexedArg301 \in
                                                  {[
                                                    indexedArg302 \in {"3"} |->
                                                      3
                                                  ]} |->
                                                  "value3_OF_MODEL"
                                              ], {TRUE}
                                            >> } |->
                                          ""
                                      ], "default_OF_MODEL"
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg303 \in
                                          { <<
                                              [
                                                indexedArg304 \in
                                                  {[
                                                    indexedArg305 \in {"1"} |->
                                                      1
                                                  ]} |->
                                                  "value1_OF_MODEL"
                                              ], {TRUE}
                                            >>,
                                            <<
                                              [
                                                indexedArg306 \in
                                                  {[
                                                    indexedArg307 \in {"2"} |->
                                                      2
                                                  ]} |->
                                                  "value2_OF_MODEL"
                                              ], {FALSE}
                                            >>,
                                            <<
                                              [
                                                indexedArg308 \in
                                                  {[
                                                    indexedArg309 \in {"3"} |->
                                                      3
                                                  ]} |->
                                                  "value3_OF_MODEL"
                                              ], {TRUE}
                                            >> } |->
                                          ""
                                      ], "default_OF_MODEL"
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg310 \in
                                          { <<
                                              [
                                                indexedArg311 \in
                                                  {[
                                                    indexedArg312 \in {"1"} |->
                                                      1
                                                  ]} |->
                                                  "value1_OF_MODEL"
                                              ], {TRUE}
                                            >>,
                                            <<
                                              [
                                                indexedArg313 \in
                                                  {[
                                                    indexedArg314 \in {"2"} |->
                                                      2
                                                  ]} |->
                                                  "value2_OF_MODEL"
                                              ], {FALSE}
                                            >>,
                                            <<
                                              [
                                                indexedArg315 \in
                                                  {[
                                                    indexedArg316 \in {"3"} |->
                                                      3
                                                  ]} |->
                                                  "value3_OF_MODEL"
                                              ], {TRUE}
                                            >> } |->
                                          ""
                                      ], "default_OF_MODEL"
                                    >>)[
                                  1
                                ]
                                ELSE LET (*
                                  @type: ((Str) => (Seq(Set(Int)) -> MODEL));
                                *)
                                LocalOp318(parameter317) ==
                                  CHOOSE bound319 \in { [
                                      indexedArg320 \in {<<{1}>>} |->
                                        "value1_OF_MODEL"
                                    ],
                                    [
                                      indexedArg321 \in {<<{2}>>} |->
                                        "value2_OF_MODEL"
                                    ],
                                    [
                                      indexedArg322 \in {<<{3}>>} |->
                                        "value3_OF_MODEL"
                                    ] }:
                                    FALSE
                                IN
                                Head(<<
                                  [
                                    indexedArg323 \in
                                      {<<
                                        [
                                          indexedArg324 \in
                                            {[ indexedArg325 \in {"1"} |-> 1 ]} |->
                                            "value1_OF_MODEL"
                                        ], {TRUE}
                                      >>} |->
                                      "1"
                                  ], [
                                    indexedArg326 \in
                                      {<<
                                        [
                                          indexedArg327 \in
                                            {[ indexedArg328 \in {"2"} |-> 2 ]} |->
                                            "value2_OF_MODEL"
                                        ], {FALSE}
                                      >>} |->
                                      "2"
                                  ], [
                                    indexedArg329 \in
                                      {<<
                                        [
                                          indexedArg330 \in
                                            {[ indexedArg331 \in {"3"} |-> 3 ]} |->
                                            "value3_OF_MODEL"
                                        ], {TRUE}
                                      >>} |->
                                      "3"
                                  ]
                                >>)) EXCEPT
                                  ![[field178 |->
                                      <<
                                        [
                                          terminalArg332 \in
                                            { [ indexedArg333 \in {"1"} |-> 1 ],
                                              [ indexedArg334 \in {"2"} |-> 2 ],
                                              [ indexedArg335 \in {"3"} |-> 3 ] } |->
                                            "default_OF_MODEL"
                                        ], { TRUE, FALSE }
                                      >>][
                                    "field178"
                                  ]] =
                                    (IF { [ indexedArg336 \in {TRUE} |-> <<1>> ],
                                      [ indexedArg337 \in {FALSE} |-> <<2>> ],
                                      [ indexedArg338 \in {TRUE} |-> <<3>> ] }
                                      /= { [
                                          indexedArg339 \in {TRUE} |->
                                            <<1>>
                                        ],
                                        [ indexedArg340 \in {FALSE} |-> <<2>> ],
                                        [ indexedArg341 \in {TRUE} |-> <<3>> ] }
                                    THEN [
                                      [
                                        terminalArg342 \in { "1", "2", "3" } |->
                                          ""
                                      ] EXCEPT
                                        ![""] = ""
                                    ]
                                    ELSE [
                                      terminalArg343 \in { {TRUE}, {FALSE} } |->
                                        [
                                          terminalArg344 \in { "1", "2", "3" } |->
                                            ""
                                        ]
                                    ][
                                      { TRUE, FALSE }
                                    ])[
                                      (Op2({<<
                                        [ indexedArg345 \in {"1"} |-> "1" ], [
                                          indexedArg346 \in {"2"} |->
                                            "2"
                                        ], [ indexedArg347 \in {"3"} |-> "3" ]
                                      >>}))
                                    ]
                              ][
                                <<
                                  [
                                    terminalArg348 \in
                                      { [ indexedArg349 \in {"1"} |-> 1 ],
                                        [ indexedArg350 \in {"2"} |-> 2 ],
                                        [ indexedArg351 \in {"3"} |-> 3 ] } |->
                                      "default_OF_MODEL"
                                  ], { TRUE, FALSE }
                                >>
                              ], (Head(<<
                                <<
                                  [
                                    indexedArg352 \in {TRUE} |->
                                      [
                                        indexedArg353 \in {{<<{TRUE}>>}} |->
                                          [
                                            indexedArg354 \in {<<<<<<TRUE>>>>>>} |->
                                              <<
                                                <<
                                                  1, TRUE, [field173 |->
                                                      <<TRUE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ], [
                                    indexedArg355 \in {FALSE} |->
                                      [
                                        indexedArg356 \in {{<<{FALSE}>>}} |->
                                          [
                                            indexedArg357 \in
                                              {<<<<<<FALSE>>>>>>} |->
                                              <<
                                                <<
                                                  2, FALSE, [field173 |->
                                                      <<FALSE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ], [
                                    indexedArg358 \in {TRUE} |->
                                      [
                                        indexedArg359 \in {{<<{TRUE}>>}} |->
                                          [
                                            indexedArg360 \in {<<<<<<TRUE>>>>>>} |->
                                              <<
                                                <<
                                                  3, TRUE, [field173 |->
                                                      <<TRUE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ]
                                >>[
                                  1
                                ], [
                                  arg361 \in { TRUE, FALSE } |->
                                    [
                                      terminalArg362 \in
                                        { {<<{TRUE}>>}, {<<{FALSE}>>} } |->
                                        [
                                          terminalArg363 \in {<<<<<<TRUE>>>>>>} |->
                                            <<
                                              <<
                                                1, TRUE, [field173 |-> <<TRUE>>]
                                              >>
                                            >>
                                        ]
                                    ]
                                ], [
                                  terminalArg364 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    [
                                      terminalArg365 \in {TRUE} |->
                                        [
                                          terminalArg366 \in {{<<{TRUE}>>}} |->
                                            [
                                              terminalArg367 \in
                                                {<<<<<<TRUE>>>>>>} |->
                                                <<
                                                  <<
                                                    1, TRUE, [field173 |->
                                                        <<TRUE>>]
                                                  >>
                                                >>
                                            ]
                                        ]
                                    ]
                                ][
                                  "default_OF_MODEL"
                                ], (Head(<<
                                  [
                                    indexedArg368 \in {TRUE} |->
                                      [
                                        indexedArg369 \in {{<<{TRUE}>>}} |->
                                          [
                                            indexedArg370 \in {<<<<<<TRUE>>>>>>} |->
                                              <<
                                                <<
                                                  1, TRUE, [field173 |->
                                                      <<TRUE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ], [
                                    indexedArg371 \in {FALSE} |->
                                      [
                                        indexedArg372 \in {{<<{FALSE}>>}} |->
                                          [
                                            indexedArg373 \in
                                              {<<<<<<FALSE>>>>>>} |->
                                              <<
                                                <<
                                                  2, FALSE, [field173 |->
                                                      <<FALSE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ], [
                                    indexedArg374 \in {TRUE} |->
                                      [
                                        indexedArg375 \in {{<<{TRUE}>>}} |->
                                          [
                                            indexedArg376 \in {<<<<<<TRUE>>>>>>} |->
                                              <<
                                                <<
                                                  3, TRUE, [field173 |->
                                                      <<TRUE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ]
                                >>)), [
                                  terminalArg377 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    [
                                      terminalArg378 \in {TRUE} |->
                                        [
                                          terminalArg379 \in {{<<{TRUE}>>}} |->
                                            [
                                              terminalArg380 \in
                                                {<<<<<<TRUE>>>>>>} |->
                                                <<
                                                  <<
                                                    1, TRUE, [field173 |->
                                                        <<TRUE>>]
                                                  >>
                                                >>
                                            ]
                                        ]
                                    ]
                                ][
                                  "default_OF_MODEL"
                                ], (label381 ::
                                  [
                                    terminalArg382 \in { TRUE, FALSE } |->
                                      [
                                        terminalArg383 \in {{<<{TRUE}>>}} |->
                                          [
                                            terminalArg384 \in
                                              {<<<<<<TRUE>>>>>>} |->
                                              <<
                                                <<
                                                  1, TRUE, [field173 |->
                                                      <<TRUE>>]
                                                >>
                                              >>
                                          ]
                                      ]
                                  ])
                              >>))[
                                (Head(((LET (*
                                  @type: ((<<({ field179: Int, field180: Bool, field181: MODEL, field182: Int, field183: Bool } -> <<Str>>)>>, { field184: ({ field185: Bool, field186: MODEL } -> (Bool -> Bool)) }, MODEL) => Str);
                                *)
                                LocalOp388(parameter385, parameter386, parameter387) ==
                                  ""
                                IN
                                Head((LET (*
                                  @type: (((Str -> Seq(Int))) => Int);
                                *)
                                LocalOp390(parameter389) == 1
                                IN
                                LET (*
                                  @type: (({ field187: Set(Seq(MODEL)) }) => Seq(Seq(Bool)));
                                *)
                                LocalOp392(parameter391) ==
                                  <<<<TRUE>>, <<FALSE>>>>
                                IN
                                LET (*@type: (() => Int); *) LocalOp393 == 1 IN
                                LET (*
                                  @type: ((<<{ field188: MODEL, field189: <<Int>>, field190: <<Int>> }>>) => Seq(Seq(Bool)));
                                *)
                                LocalOp395(parameter394) ==
                                  <<<<TRUE>>, <<FALSE>>>>
                                IN
                                LET (*
                                  @type: (() => Seq(Seq(Bool)));
                                *)
                                LocalOp396 == <<<<TRUE>>, <<FALSE>>>>
                                IN
                                LET (*
                                  @type: (() => Seq(Seq(Bool)));
                                *)
                                LocalOp397 == <<<<TRUE>>, <<FALSE>>>>
                                IN
                                LET (*@type: (() => Str); *) LocalOp398 == "" IN
                                <<<<TRUE>>, <<FALSE>>>>))))))
                              ][
                                ({ <<<<<<{TRUE}>>>>, <<<<{FALSE}>>>>>>[1][1],
                                  (label399 ::
                                    (CHOOSE bound400 \in { <<{TRUE}>>,
                                      <<{FALSE}>> }:
                                      FALSE)),
                                  (CHOOSE bound401 \in { <<{TRUE}>>,
                                    <<{TRUE}>>,
                                    <<{TRUE}>>,
                                    <<{TRUE}>>,
                                    <<{TRUE}>>,
                                    <<{TRUE}>> }:
                                    "default_OF_MODEL"
                                      \notin { "value1_OF_MODEL",
                                        "value2_OF_MODEL" }) }
                                  \union {<<{ TRUE, FALSE }>>})
                              ], (IF (CHOOSE bound402 \in { {[field191 |->
                                      <<
                                        [ indexedArg403 \in {TRUE} |-> "1" ], {"1"},
                                        [
                                          indexedArg404 \in {"1"} |->
                                            "value1_OF_MODEL"
                                        ], <<1>>, <<"value1_OF_MODEL">>
                                      >>]},
                                  {[field191 |->
                                      <<
                                        [ indexedArg405 \in {FALSE} |-> "2" ], {"2"},
                                        [
                                          indexedArg406 \in {"2"} |->
                                            "value2_OF_MODEL"
                                        ], <<2>>, <<"value2_OF_MODEL">>
                                      >>]},
                                  {[field191 |->
                                      <<
                                        [ indexedArg407 \in {TRUE} |-> "3" ], {"3"},
                                        [
                                          indexedArg408 \in {"3"} |->
                                            "value3_OF_MODEL"
                                        ], <<3>>, <<"value3_OF_MODEL">>
                                      >>]} }
                                  \ { {[field191 |->
                                        <<
                                          [ indexedArg409 \in {TRUE} |-> "1" ], {"1"},
                                          [
                                            indexedArg410 \in {"1"} |->
                                              "value1_OF_MODEL"
                                          ], <<1>>, <<"value1_OF_MODEL">>
                                        >>]},
                                    {[field191 |->
                                        <<
                                          [ indexedArg411 \in {FALSE} |-> "2" ],
                                          {"2"}, [
                                            indexedArg412 \in {"2"} |->
                                              "value2_OF_MODEL"
                                          ], <<2>>, <<"value2_OF_MODEL">>
                                        >>]},
                                    {[field191 |->
                                        <<
                                          [ indexedArg413 \in {TRUE} |-> "3" ], {"3"},
                                          [
                                            indexedArg414 \in {"3"} |->
                                              "value3_OF_MODEL"
                                          ], <<3>>, <<"value3_OF_MODEL">>
                                        >>]} }:
                                  "default_OF_MODEL" = "default_OF_MODEL")
                                  \subseteq { (Head(<<
                                      [field191 |->
                                          <<
                                            [ indexedArg415 \in {TRUE} |-> "1" ],
                                            {"1"}, [
                                              indexedArg416 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ], <<1>>, <<"value1_OF_MODEL">>
                                          >>], [field191 |->
                                          <<
                                            [
                                              indexedArg417 \in {FALSE} |->
                                                "2"
                                            ], {"2"}, [
                                              indexedArg418 \in {"2"} |->
                                                "value2_OF_MODEL"
                                            ], <<2>>, <<"value2_OF_MODEL">>
                                          >>], [field191 |->
                                          <<
                                            [ indexedArg419 \in {TRUE} |-> "3" ],
                                            {"3"}, [
                                              indexedArg420 \in {"3"} |->
                                                "value3_OF_MODEL"
                                            ], <<3>>, <<"value3_OF_MODEL">>
                                          >>]
                                    >>)),
                                    [field192 |-> FALSE,
                                      field193 |->
                                        [field191 |->
                                            <<
                                              [
                                                terminalArg421 \in
                                                  { TRUE, FALSE } |->
                                                  ""
                                              ], { "1", "2", "3" }, [
                                                terminalArg422 \in
                                                  { "1", "2", "3" } |->
                                                  "default_OF_MODEL"
                                              ], <<1, 2, 3>>, <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>
                                            >>]][
                                      "field193"
                                    ] }
                                \/ (IF FALSE THEN <<"">> ELSE <<"">>)[1] = ""
                                \/ -1 > 1
                              THEN [field175 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>]
                              ELSE [field175 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>])
                            >>)[
                            3
                          ][
                            <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
                          ])), <<1, FALSE, [field173 |-> <<TRUE, FALSE>>]>>)), <<
                            1, FALSE, [field173 |-> <<TRUE, FALSE>>]
                          >>)), 1, 1))))[
                          3
                        ]][
                      "field174"
                    ])
                    \in { [field173 |-> <<TRUE>>], [field173 |-> <<FALSE>>] }
                  -> <<
                    <<
                      [
                        indexedArg423 \in {<<"value1_OF_MODEL">>} |->
                          {"value1_OF_MODEL"}
                      ], [field171 |-> <<TRUE>>]
                    >>, <<
                      [
                        indexedArg424 \in {<<"value2_OF_MODEL">>} |->
                          {"value2_OF_MODEL"}
                      ], [field171 |-> <<FALSE>>]
                    >>
                  >>), <<
                [
                  terminalArg425 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    { "value1_OF_MODEL", "value2_OF_MODEL" }
                ], [field171 |-> <<TRUE, FALSE>>]
              >>)), <<
                [
                  terminalArg426 \in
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
  ((\E actionParam427 \in label428 ::
        { (IF [
            (IF FALSE
            THEN [
              <<FALSE, "", { "1", "2", "3" }, [field194 |-> FALSE]>>[4] EXCEPT
                !["field194"] =
                  LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp429 ==
                    Cardinality({ (CHOOSE bound430 \in {(Head((CASE [
                          terminalArg431 \in {{"1"}} |->
                            FALSE
                        ][
                          {
                            (""):
                              mapped432 \in
                                (SubSeq(<<{"1"}>>, (Cardinality({(CASE \E q433 \in
                                  {
                                    ({var0}):
                                      mapped434 \in
                                        {((LET (*
                                          @type: (() => Seq(Set(Str)));
                                        *)
                                        LocalOp436 == <<{var0}>>
                                        IN
                                        Tail((CHOOSE bound437 \in {<<
                                          [field196 |-> TRUE,
                                            field197 |-> TRUE,
                                            field198 |-> {"1"},
                                            field199 |->
                                              [ indexedArg438 \in {1} |-> TRUE ],
                                            field200 |-> "1"], [field195 |->
                                              <<{"1"}>>]
                                        >>}:
                                          FALSE)[
                                          2
                                        ][
                                          "field195"
                                        ])))},
                                      mapped435 \in
                                        (LET (*
                                          @type: ((Seq({ field201: Int })) => Str);
                                        *)
                                        LocalOp440(parameter439) ==
                                          IF (CASE TRUE
                                              \/ (CHOOSE bound441 \in {TRUE}:
                                                bound441)
                                              \/ FALSE = FALSE
                                              -> IF <<TRUE>>[1]
                                              THEN CASE FALSE
                                                  -> [field202 |->
                                                      "default_OF_MODEL",
                                                    field203 |->
                                                      "default_OF_MODEL",
                                                    field204 |->
                                                      "default_OF_MODEL",
                                                    field205 |-> <<FALSE>>]
                                              ELSE [
                                                [field202 |-> "default_OF_MODEL",
                                                  field203 |->
                                                    "default_OF_MODEL",
                                                  field204 |->
                                                    "default_OF_MODEL",
                                                  field205 |-> <<FALSE>>] EXCEPT
                                                  !["field203"] =
                                                    "default_OF_MODEL"
                                              ]
                                            [] OTHER
                                              -> [
                                                terminalArg442 \in {1} |->
                                                  [
                                                    terminalArg443 \in {1} |->
                                                      [field202 |->
                                                          "default_OF_MODEL",
                                                        field203 |->
                                                          "default_OF_MODEL",
                                                        field204 |->
                                                          "default_OF_MODEL",
                                                        field205 |-> <<FALSE>>]
                                                  ]
                                              ][
                                                1
                                              ][
                                                <<1>>[1]
                                              ])
                                            \notin {}
                                          THEN LET (*
                                            @type: ((Int, Set((Set(MODEL) -> Bool)), (Str -> { field206: { field207: Str } }), ((Set(Bool)) => <<Seq(Int), Seq(Str), { field208: MODEL, field209: Int }, Bool>>), ({ field210: <<Int>>, field211: <<Str, Bool, Bool>> } -> Set(<<Bool>>))) => { field212: Set(MODEL) });
                                          *)
                                          LocalOp449(parameter444, parameter445,
                                          parameter446, parameter447(_), parameter448) ==
                                            [
                                              (IF FALSE
                                              THEN <<
                                                [field212 |->
                                                    {"value1_OF_MODEL"}]
                                              >>
                                              ELSE <<
                                                [field212 |->
                                                    {"value1_OF_MODEL"}]
                                              >>)[
                                                1
                                              ] EXCEPT
                                                !["field212"] =
                                                  {
                                                    filtered450 \in
                                                      {
                                                        ("default_OF_MODEL"):
                                                          mapped451 \in
                                                            {<<
                                                              "1", <<
                                                                [field213 |->
                                                                    "1"]
                                                              >>, TRUE
                                                            >>},
                                                          mapped452 \in {1}
                                                      }:
                                                      1 > parameter444
                                                  }
                                            ]
                                          IN
                                          [
                                            (CHOOSE bound453 \in {<<"1">>}:
                                              FALSE) EXCEPT
                                              ![1 * 1] =
                                                CHOOSE bound454 \in {"1"}: FALSE
                                          ][
                                            (LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp455 ==
                                              Cardinality({<<TRUE>>})
                                            IN
                                            <<1>>[1])
                                          ]
                                          ELSE var0
                                        IN
                                        LET (*
                                          @type: ((Seq(MODEL), Str, Str, Int, MODEL, Set({ field214: Seq(Bool) }), Int) => Set(Set(Str)));
                                        *)
                                        LocalOp463(parameter456, parameter457, parameter458,
                                        parameter459, parameter460, parameter461,
                                        parameter462) ==
                                          LET (*
                                            @type: (() => Set(Set(Str)));
                                          *)
                                          LocalOp464 ==
                                            <<>>[
                                              (CHOOSE bound465 \in [
                                                terminalArg466 \in
                                                  {[
                                                    indexedArg467 \in {<<"1">>} |->
                                                      <<1>>
                                                  ]} |->
                                                  {1}
                                              ][
                                                [
                                                  terminalArg468 \in {<<"1">>} |->
                                                    <<1>>
                                                ]
                                              ]:
                                                [field215 |-> FALSE]["field215"])
                                            ][
                                              parameter459
                                            ]
                                          IN
                                          {}
                                        IN
                                        {
                                          ([field216 |-> FALSE,
                                            field217 |-> {"1"},
                                            field218 |-> <<TRUE>>][
                                            "field217"
                                          ]):
                                            mapped469 \in
                                              {{[
                                                [
                                                  [
                                                    [
                                                      (CASE FALSE
                                                          -> [
                                                            terminalArg475 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] FALSE
                                                          -> [
                                                            terminalArg476 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] FALSE
                                                          -> [
                                                            terminalArg477 \in
                                                              {1} |->
                                                              {1}
                                                          ]
                                                        [] OTHER
                                                          -> [
                                                            terminalArg478 \in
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
                                                        LocalOp470 == 1
                                                        IN
                                                        LET (*
                                                          @type: ((Int, Set(Str), Seq(<<Seq(Str)>>)) => Set(Int));
                                                        *)
                                                        LocalOp474(parameter471,
                                                        parameter472, parameter473) ==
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
                                    CASE (CASE FALSE -> "model479_OF_MODEL"
                                        [] OTHER
                                          -> IF (CHOOSE bound480 \in {1}: FALSE)
                                            + [ terminalArg481 \in {"1"} |-> 1 ][
                                              var0
                                            ]
                                            > (IF FALSE
                                            THEN <<
                                              "", [field219 |->
                                                  [field220 |->
                                                      "default_OF_MODEL"],
                                                field221 |-> FALSE,
                                                field222 |-> <<TRUE>>], 1
                                            >>
                                            ELSE <<
                                              var0, [field219 |->
                                                  [field220 |->
                                                      "default_OF_MODEL"],
                                                field221 |-> FALSE,
                                                field222 |-> <<TRUE>>], 1
                                            >>)[
                                              3
                                            ]
                                          THEN IF ~(1 > 1)
                                          THEN LET (*
                                            @type: ((Bool, Int, Bool) => { field223: (Bool -> { field224: Str, field225: Int }) });
                                          *)
                                          LocalOp485(parameter482, parameter483,
                                          parameter484) ==
                                            [field226 |->
                                                [field223 |->
                                                    [
                                                      terminalArg486 \in {TRUE} |->
                                                        [field224 |-> "",
                                                          field225 |->
                                                            parameter483]
                                                    ]],
                                              field227 |-> <<TRUE>>][
                                              "field226"
                                            ]
                                          IN
                                          LET (*
                                            @type: (() => (Str -> MODEL));
                                          *)
                                          LocalOp487 ==
                                            [field229 |-> [field228 |-> FALSE],
                                              field230 |-> "default_OF_MODEL",
                                              field231 |->
                                                [
                                                  terminalArg488 \in {"1"} |->
                                                    "default_OF_MODEL"
                                                ]][
                                              "field231"
                                            ]
                                          IN
                                          "model489_OF_MODEL"
                                          ELSE [
                                            terminalArg490 \in
                                              {<<"value1_OF_MODEL">>} |->
                                              [
                                                terminalArg491 \in {"1"} |->
                                                  "default_OF_MODEL"
                                              ]
                                          ][
                                            <<"value1_OF_MODEL">>
                                          ][
                                            <<
                                              var0, [field232 |->
                                                  [field233 |-> "",
                                                    field234 |-> var0,
                                                    field235 |->
                                                      "default_OF_MODEL",
                                                    field236 |-> 1]]
                                            >>[
                                              1
                                            ]
                                          ]
                                          ELSE [
                                            (Head(<<
                                              <<<<1>>, "value1_OF_MODEL">>
                                            >>)) EXCEPT
                                              ![2] =
                                                [field238 |->
                                                    {"value1_OF_MODEL"},
                                                  field239 |->
                                                    "default_OF_MODEL",
                                                  field240 |->
                                                    {[field237 |-> TRUE]}][
                                                  "field239"
                                                ]
                                          ][
                                            2
                                          ])
                                        \notin (CASE [
                                            [
                                              terminalArg492 \in
                                                {<<"value1_OF_MODEL", <<"1">>>>} |->
                                                <<TRUE>>
                                            ][
                                              <<"default_OF_MODEL", <<"1">>>>
                                            ] EXCEPT
                                              ![1] = FALSE
                                          ][
                                            1
                                          ]
                                            -> <<{"value1_OF_MODEL"}>>
                                          [] OTHER -> <<{"value1_OF_MODEL"}>>)[
                                          1
                                        ]
                                        -> FALSE
                                    -> [
                                      terminalArg493 \in {"value1_OF_MODEL"} |->
                                        <<"default_OF_MODEL">>
                                    ]
                                  [] FALSE
                                    -> [
                                      terminalArg494 \in {"value1_OF_MODEL"} |->
                                        <<"default_OF_MODEL">>
                                    ]
                                  [] OTHER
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
            ELSE [field194 |-> FALSE]) EXCEPT
              !["field194"] = FALSE
          ][
            "field194"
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
      \/ (\E actionParam496 \in Head((Append((IF (CASE FALSE
          -> CASE (label497 ::
              (LET (*
                @type: ((MODEL, (<<Seq(Int), Bool, MODEL, Seq(Bool), MODEL, Str>> -> Seq((Int -> Str))), (Set((Int -> MODEL)) -> MODEL), Int) => MODEL);
              *)
              LocalOp502(parameter498, parameter499, parameter500, parameter501) ==
                IF label503 :: (parameter498 = parameter498)
                THEN IF (LET (*
                  @type: (() => Str);
                *)
                LocalOp504 ==
                  CASE (IF ~((LET (*
                        @type: ((((<<(Bool -> Bool), { field242: Bool }>>) => Int), (Int -> Str)) => { field241: Bool });
                      *)
                      LocalOp507(parameter505(_), parameter506) ==
                        label508 ::
                          (label509 ::
                            (CASE \E q510 \in {{[
                                arg511 \in
                                  { [field246 |-> <<"value1_OF_MODEL">>],
                                    [field246 |-> <<"value2_OF_MODEL">>] } |->
                                  "default_OF_MODEL"
                              ][
                                (IF FALSE
                                THEN [field246 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>]
                                ELSE [field246 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>])
                              ]}}:
                                CHOOSE bound512 \in { (\E q513 \in q510:
                                    1 > parameter501),
                                  ({ TRUE, FALSE } \subseteq { TRUE, FALSE }
                                    /\ (CHOOSE bound514 \in { TRUE, FALSE }:
                                      FALSE)
                                    /\ (FALSE /\ FALSE)
                                    /\ (CASE FALSE -> FALSE
                                      [] FALSE -> FALSE
                                      [] FALSE -> FALSE)
                                    /\ FALSE
                                    /\ (CHOOSE bound515 \in { TRUE, FALSE }:
                                      bound515)
                                    /\ (IF FALSE THEN FALSE ELSE FALSE)),
                                  (LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp516 == var0
                                  IN
                                  Head(<<TRUE, FALSE>>)),
                                  ((label517(q510) :: 1) > Head(<<1, 2, 3>>)),
                                  (CASE { [
                                        indexedArg518 \in
                                          {[ indexedArg519 \in {1} |-> TRUE ]} |->
                                          "1"
                                      ],
                                      [
                                        indexedArg520 \in
                                          {[ indexedArg521 \in {2} |-> FALSE ]} |->
                                          "2"
                                      ],
                                      [
                                        indexedArg522 \in
                                          {[ indexedArg523 \in {3} |-> TRUE ]} |->
                                          "3"
                                      ] }
                                      = { [
                                          indexedArg524 \in
                                            {[ indexedArg525 \in {1} |-> TRUE ]} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg526 \in
                                            {[ indexedArg527 \in {2} |-> FALSE ]} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg528 \in
                                            {[ indexedArg529 \in {3} |-> TRUE ]} |->
                                            "3"
                                        ] }
                                      -> LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp530 == FALSE
                                      IN
                                      FALSE
                                    [] OTHER -> FALSE \/ FALSE) }:
                                  (CHOOSE bound531 \in { <<
                                      <<1, 2, 3>>, FALSE, parameter498, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound512, parameter498, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", var0
                                    >>,
                                    <<
                                      <<1, 2, 3>>, FALSE, parameter498, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound512, parameter498, <<
                                        TRUE, FALSE
                                      >>, "default_OF_MODEL", var0
                                    >> }:
                                    parameter501 >= 1)[
                                    2
                                  ]
                                -> [
                                  (CASE ~([field247 |->
                                        [
                                          terminalArg532 \in
                                            { <<"1">>, <<"2">>, <<"3">> } |->
                                            FALSE
                                        ]]
                                      \notin { [field247 |->
                                            [
                                              indexedArg533 \in {<<"1">>} |->
                                                TRUE
                                            ]],
                                        [field247 |->
                                            [
                                              indexedArg534 \in {<<"2">>} |->
                                                FALSE
                                            ]],
                                        [field247 |->
                                            [
                                              indexedArg535 \in {<<"3">>} |->
                                                TRUE
                                            ]] })
                                      -> label536 ::
                                        [
                                          <<
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE]
                                          >> EXCEPT
                                            ![1] =
                                              [field243 |->
                                                  <<[field241 |-> FALSE]>>,
                                                field244 |-> FALSE,
                                                field245 |-> FALSE]
                                        ]) EXCEPT
                                    ![1] =
                                      CASE <<<<1>>, <<2>>, <<3>>>>
                                          \in { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                                          => (\A q537 \in { <<
                                              <<<<1>>, {TRUE}>>
                                            >>,
                                            <<<<<<2>>, {FALSE}>>>>,
                                            <<<<<<3>>, {TRUE}>>>> }:
                                            FALSE)
                                          -> CHOOSE bound538 \in { [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE],
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE],
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE],
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE],
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE],
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE],
                                            [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE] }:
                                            parameter501 < 1
                                        [] ~FALSE
                                          -> [
                                            terminalArg539 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field248 |->
                                                  [field243 |->
                                                      <<[field241 |-> FALSE]>>,
                                                    field244 |-> FALSE,
                                                    field245 |-> FALSE],
                                                field249 |-> { TRUE, FALSE },
                                                field250 |-> ""]
                                          ][
                                            parameter498
                                          ][
                                            "field248"
                                          ]
                                        [] [
                                          terminalArg540 \in { "1", "2", "3" } |->
                                            [
                                              terminalArg541 \in
                                                { [field251 |-> <<1>>],
                                                  [field251 |-> <<2>>],
                                                  [field251 |-> <<3>>] } |->
                                                parameter501
                                            ]
                                        ][
                                          var0
                                        ]
                                          \notin [{ [field251 |-> <<1>>],
                                            [field251 |-> <<2>>],
                                            [field251 |-> <<3>>] }
                                            -> { 1, 2, 3 }]
                                          -> (<<
                                            [field243 |->
                                                <<[field241 |-> TRUE]>>,
                                              field244 |-> TRUE,
                                              field245 |-> TRUE], [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE]
                                          >>
                                            \o <<
                                              [field243 |->
                                                  <<[field241 |-> TRUE]>>,
                                                field244 |-> TRUE,
                                                field245 |-> TRUE], [field243 |->
                                                  <<[field241 |-> FALSE]>>,
                                                field244 |-> FALSE,
                                                field245 |-> FALSE]
                                            >>)[
                                            parameter501
                                          ]
                                        [] [field252 |-> "default_OF_MODEL",
                                          field253 |-> FALSE][
                                          "field253"
                                        ]
                                          <=> <<TRUE, FALSE>>[1]
                                          -> (Tail(<<
                                            [field243 |->
                                                <<[field241 |-> TRUE]>>,
                                              field244 |-> TRUE,
                                              field245 |-> TRUE], [field243 |->
                                                <<[field241 |-> FALSE]>>,
                                              field244 |-> FALSE,
                                              field245 |-> FALSE]
                                          >>))[
                                            (CHOOSE bound542 \in { 1, 2, 3 }:
                                              FALSE)
                                          ]
                                        [] OTHER
                                          -> (Head(<<
                                            [field254 |->
                                                [field243 |->
                                                    <<[field241 |-> TRUE]>>,
                                                  field244 |-> TRUE,
                                                  field245 |-> TRUE]], [field254 |->
                                                [field243 |->
                                                    <<[field241 |-> FALSE]>>,
                                                  field244 |-> FALSE,
                                                  field245 |-> FALSE]]
                                          >>))[
                                            "field254"
                                          ]
                                ][
                                  1
                                ]
                              [] OTHER
                                -> [field243 |->
                                    <<
                                      (Head(<<
                                        [field255 |-> 1,
                                          field256 |->
                                            [
                                              indexedArg543 \in {<<TRUE>>} |->
                                                [field241 |-> TRUE]
                                            ],
                                          field257 |-> 1,
                                          field258 |->
                                            [
                                              indexedArg544 \in
                                                {[
                                                  indexedArg545 \in {"1"} |->
                                                    "1"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field259 |-> "1",
                                          field260 |-> TRUE], [field255 |-> 2,
                                          field256 |->
                                            [
                                              indexedArg546 \in {<<FALSE>>} |->
                                                [field241 |-> FALSE]
                                            ],
                                          field257 |-> 2,
                                          field258 |->
                                            [
                                              indexedArg547 \in
                                                {[
                                                  indexedArg548 \in {"2"} |->
                                                    "2"
                                                ]} |->
                                                {FALSE}
                                            ],
                                          field259 |-> "2",
                                          field260 |-> FALSE], [field255 |-> 3,
                                          field256 |->
                                            [
                                              indexedArg549 \in {<<TRUE>>} |->
                                                [field241 |-> TRUE]
                                            ],
                                          field257 |-> 3,
                                          field258 |->
                                            [
                                              indexedArg550 \in
                                                {[
                                                  indexedArg551 \in {"3"} |->
                                                    "3"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field259 |-> "3",
                                          field260 |-> TRUE]
                                      >>))[
                                        "field256"
                                      ][
                                        (Append([
                                          <<TRUE, FALSE>> EXCEPT
                                            ![parameter501] = FALSE
                                        ], (IsFiniteSet({ <<{1}>>,
                                          <<{2}>>,
                                          <<{3}>> }))))
                                      ]
                                    >>,
                                  field244 |->
                                    parameter498
                                      /= [
                                        terminalArg552 \in { TRUE, FALSE } |->
                                          [
                                            terminalArg553 \in
                                              { <<"value1_OF_MODEL">>,
                                                <<"value2_OF_MODEL">> } |->
                                              parameter498
                                          ]
                                      ][
                                        (1 > parameter501)
                                      ][
                                        (Append(<<
                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                        >>, (IF FALSE
                                        THEN "default_OF_MODEL"
                                        ELSE parameter498)))
                                      ],
                                  field245 |->
                                    \A q554 \in IF 1 ^ parameter501
                                      >= <<1, 2, 3>>[1]
                                    THEN {(parameter501 \div 1)}
                                    ELSE {(CHOOSE bound555 \in { 1, 2, 3 }:
                                      FALSE)}:
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp556 == var0
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp557 ==
                                        CHOOSE bound558 \in {""}: FALSE
                                      IN
                                      IsFiniteSet({ 1, 2, 3 })])[
                              "field243"
                            ][
                              1
                            ])
                      IN
                      LET (*
                        @type: ((Seq(<<Str, { field261: Int }>>)) => (Seq(Int) -> Bool));
                      *)
                      LocalOp560(parameter559) ==
                        [ terminalArg561 \in { <<1>>, <<2>>, <<3>> } |-> FALSE ]
                      IN
                      LET (*
                        @type: (() => { field241: Bool });
                      *)
                      LocalOp562 == [field241 |-> FALSE]
                      IN
                      [field241 |-> FALSE])[
                        "field241"
                      ]
                      /\ FALSE)
                    THEN parameter501
                    ELSE 1)
                      >= parameter501
                      -> var0
                    [] FALSE -> ""
                    [] FALSE -> var0
                    [] OTHER -> ""
                IN
                [ terminalArg563 \in { TRUE, FALSE } |-> FALSE ])[
                  FALSE
                ]
                  => FALSE
                THEN "default_OF_MODEL"
                ELSE parameter498
                ELSE "default_OF_MODEL"
              IN
              LET (*@type: (() => MODEL); *) LocalOp564 == "default_OF_MODEL" IN
              "default_OF_MODEL"))
              /= "default_OF_MODEL"
              -> FALSE
        [] FALSE -> FALSE
        [] OTHER -> FALSE)
        <=> FALSE
      THEN <<{TRUE}, {FALSE}>>
      ELSE <<{TRUE}, {FALSE}>>), { TRUE, FALSE }))):
        \E actionParam565 \in { "value1_OF_MODEL", "value2_OF_MODEL" }:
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
