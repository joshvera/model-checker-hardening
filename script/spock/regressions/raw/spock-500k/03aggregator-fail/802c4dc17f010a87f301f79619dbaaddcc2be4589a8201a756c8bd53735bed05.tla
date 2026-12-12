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
              [
                terminalArg266 \in
                  { [ indexedArg267 \in {TRUE} |-> 1 ],
                    [ indexedArg268 \in {FALSE} |-> 2 ],
                    [ indexedArg269 \in {TRUE} |-> 3 ] } |->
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
                                        terminalArg189 \in
                                          { {"1"}, {"2"}, {"3"} } |->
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
                              (IsFiniteSet({ "value1_OF_MODEL",
                                "value2_OF_MODEL" }))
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
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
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
                          CHOOSE bound229 \in {[
                            [
                              terminalArg230 \in { "1", "2", "3" } |->
                                parameter163
                            ] EXCEPT
                              ![""] = "default_OF_MODEL"
                          ]}
                            \ {
                              (<<
                                [
                                  terminalArg232 \in { "1", "2", "3" } |->
                                    "default_OF_MODEL"
                                ]
                              >>[
                                1
                              ]):
                                mapped231 \in
                                  <<{ "value1_OF_MODEL", "value2_OF_MODEL" }>>[
                                    1
                                  ]
                            }:
                            \A q233 \in (label234(bound229) :: parameter226)
                              \intersect parameter226:
                              ~(FALSE)
                        IN
                        LocalOp200)
                          % Head((CASE actionArg159
                              -> [
                                <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>> EXCEPT
                                  ![1] = <<<<1>>, <<2>>, <<3>>>>
                              ][
                                (-24)
                              ][
                                (label235 ::
                                  (CASE actionArg159 -> 1 [] OTHER -> 1))
                              ]
                            [] FALSE
                              -> (<<
                                [ indexedArg236 \in {1} |-> <<1>> ], [
                                  indexedArg237 \in {2} |->
                                    <<2>>
                                ], [ indexedArg238 \in {3} |-> <<3>> ]
                              >>
                                \o <<
                                  [ indexedArg239 \in {1} |-> <<1>> ], [
                                    indexedArg240 \in {2} |->
                                      <<2>>
                                  ], [ indexedArg241 \in {3} |-> <<3>> ]
                                >>)[
                                [field139 |-> 1]["field139"]
                              ][
                                1
                              ]
                            [] OTHER -> <<1, 2, 3>>))), 1))[
                          1
                        ][
                          "field95"
                        ]
                      ][
                        1
                      ],
                      <<
                        [
                          indexedArg242 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ], [
                          indexedArg243 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ]
                      >>,
                      <<
                        [
                          indexedArg244 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ], [
                          indexedArg245 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ]
                      >>,
                      <<
                        [
                          indexedArg246 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ], [
                          indexedArg247 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ]
                      >>,
                      <<
                        [
                          indexedArg248 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ], [
                          indexedArg249 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ]
                      >> }
                      \subseteq { <<
                          [
                            indexedArg250 \in {"value1_OF_MODEL"} |->
                              "value1_OF_MODEL"
                          ]
                        >>,
                        <<
                          [
                            indexedArg251 \in {"value2_OF_MODEL"} |->
                              "value2_OF_MODEL"
                          ]
                        >> }
                    THEN actionArg159
                    ELSE FALSE
                    THEN <<TRUE, FALSE>>
                    ELSE <<TRUE, FALSE>>))
                      -> <<
                        <<<<[ indexedArg252 \in {TRUE} |-> 1 ]>>>>, <<
                          <<[ indexedArg253 \in {FALSE} |-> 2 ]>>
                        >>, <<<<[ indexedArg254 \in {TRUE} |-> 3 ]>>>>
                      >>
                    [] actionArg159
                      -> <<
                        <<<<[ indexedArg255 \in {TRUE} |-> 1 ]>>>>, <<
                          <<[ indexedArg256 \in {FALSE} |-> 2 ]>>
                        >>, <<<<[ indexedArg257 \in {TRUE} |-> 3 ]>>>>
                      >>
                    [] FALSE
                      -> <<
                        <<<<[ indexedArg258 \in {TRUE} |-> 1 ]>>>>, <<
                          <<[ indexedArg259 \in {FALSE} |-> 2 ]>>
                        >>, <<<<[ indexedArg260 \in {TRUE} |-> 3 ]>>>>
                      >>
                    [] OTHER
                      -> <<
                        <<<<[ indexedArg261 \in {TRUE} |-> 1 ]>>>>, <<
                          <<[ indexedArg262 \in {FALSE} |-> 2 ]>>
                        >>, <<<<[ indexedArg263 \in {TRUE} |-> 3 ]>>>>
                      >>)))))))] =
                  { "1", "2", "3" }
            ] EXCEPT
              ![[ terminalArg264 \in { TRUE, FALSE } |-> 1 ]] =
                { "1", "2", "3" }
          ] EXCEPT
            ![[ terminalArg265 \in { TRUE, FALSE } |-> 1 ]] = { "1", "2", "3" }
        ][
          [ terminalArg270 \in { TRUE, FALSE } |-> 1 ]
        ]),
      field67 |-> [ terminalArg271 \in { "1", "2", "3" } |-> var0 ],
      field68 |-> actionArg159,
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
          field80 |-> FALSE,
          field81 |-> 1],
      field82 |-> { [field83 |-> 1], [field83 |-> 2], [field83 |-> 3] },
      field84 |-> 1]})
  IN
  LET (*
    @type: (((Set(Set(Str)) -> Bool)) => Bool);
  *)
  LocalOp273(parameter272) == actionArg159
  IN
  LET (*@type: (() => Bool); *) LocalOp274 == FALSE IN actionArg159
  THEN [field65 |-> <<1, var0>>]
  ELSE [field65 |-> <<1, "">>])[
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
Act275 ==
  Act160(({[
    [
      [field140 |-> <<"1", "2", "3">>] EXCEPT
        !["field140"] =
          CASE <<>>[
              (Head((CHOOSE bound276 \in { (Head(<<
                  [field144 |->
                      CASE {
                          filtered277 \in
                            UNION ({
                              ({ 1, 2, 3 }):
                                mapped278 \in { TRUE, FALSE },
                                mapped279 \in
                                  { [
                                      indexedArg280 \in {"1"} |->
                                        [field145 |->
                                            [field146 |-> TRUE,
                                              field147 |-> TRUE]]
                                    ],
                                    [
                                      indexedArg281 \in {"2"} |->
                                        [field145 |->
                                            [field146 |-> FALSE,
                                              field147 |-> FALSE]]
                                    ],
                                    [
                                      indexedArg282 \in {"3"} |->
                                        [field145 |->
                                            [field146 |-> TRUE,
                                              field147 |-> TRUE]]
                                    ] }
                            }):
                            FALSE
                        }
                          \notin { {1}, {2}, {3} }
                          -> <<1, 2, 3>>], [field144 |-> <<1, 2, 3>>], [field144 |->
                      <<1, 2, 3>>]
                >>)),
                [field144 |-> <<1, 2, 3>>],
                [field144 |-> <<1, 2, 3>>],
                [field144 |-> <<1, 2, 3>>],
                [field144 |-> <<1, 2, 3>>] }:
                FALSE)[
                "field144"
              ]))
            ][
              1
            ]
              /= <<
                [field141 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
                  field142 |-> [ terminalArg283 \in { 1, 2, 3 } |-> 1 ],
                  field143 |-> var0], "default_OF_MODEL"
              >>
              -> <<"1", "2", "3">>
    ] EXCEPT
      !["field140"] = <<"1", "2", "3">>
  ]}
    /= { [field140 |-> <<"1">>], [field140 |-> <<"2">>], [field140 |-> <<"3">>] }))

(*
  @type: (() => Bool);
*)
Init == var0 = "s0" /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          = Head((IF [
            (IF FALSE
            THEN [
              <<FALSE, "", { "1", "2", "3" }, [field148 |-> FALSE]>>[4] EXCEPT
                !["field148"] =
                  LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp284 ==
                    Cardinality({ (CHOOSE bound285 \in { (Head((CASE [
                            terminalArg286 \in {{"1"}} |->
                              FALSE
                          ][
                            {
                              (""):
                                mapped287 \in
                                  (SubSeq(<<{"1"}>>, (Cardinality({(CASE \E q288 \in
                                    {
                                      ({var0}):
                                        mapped289 \in
                                          {((LET (*
                                            @type: (() => Seq(Set(Str)));
                                          *)
                                          LocalOp291 == <<{var0}>>
                                          IN
                                          Tail((CHOOSE bound292 \in LET (*
                                            @type: ((Seq({ field155: Int })) => Str);
                                          *)
                                          LocalOp294(parameter293) == var0
                                          IN
                                          {<<
                                            [field150 |-> TRUE,
                                              field151 |-> TRUE,
                                              field152 |-> {"1"},
                                              field153 |->
                                                [
                                                  indexedArg295 \in {1} |->
                                                    TRUE
                                                ],
                                              field154 |-> "1"], [field149 |->
                                                <<{"1"}>>]
                                          >>}:
                                            1 < 1)[
                                            2
                                          ][
                                            "field149"
                                          ])))},
                                        mapped290 \in
                                          [
                                            arg296 \in
                                              {[
                                                [
                                                  terminalArg297 \in
                                                    {<<<<1>>, TRUE>>} |->
                                                    [field159 |->
                                                        <<
                                                          [field156 |->
                                                              "default_OF_MODEL",
                                                            field157 |->
                                                              "default_OF_MODEL",
                                                            field158 |->
                                                              <<FALSE>>]
                                                        >>]
                                                ][
                                                  <<<<1>>, FALSE>>
                                                ][
                                                  "field159"
                                                ] EXCEPT
                                                  ![1] =
                                                    [
                                                      [
                                                        terminalArg298 \in
                                                          {{TRUE}} |->
                                                          [field156 |->
                                                              "default_OF_MODEL",
                                                            field157 |->
                                                              "default_OF_MODEL",
                                                            field158 |->
                                                              <<FALSE>>]
                                                      ][
                                                        {TRUE}
                                                      ] EXCEPT
                                                        !["field156"] =
                                                          LET (*
                                                            @type: ((((Int, Set((Str -> Int)), MODEL, MODEL, Seq((Int -> MODEL))) => Int)) => { field160: { field161: <<Bool>>, field162: (MODEL -> MODEL) }, field163: Seq(Bool), field164: Seq({ field165: Int, field166: MODEL, field167: Int }), field168: Bool });
                                                          *)
                                                          LocalOp300(parameter299(_,
                                                          _, _, _, _)) ==
                                                            [field160 |->
                                                                [field161 |->
                                                                    <<FALSE>>,
                                                                  field162 |->
                                                                    [
                                                                      terminalArg301 \in
                                                                        {"value1_OF_MODEL"} |->
                                                                        "default_OF_MODEL"
                                                                    ]],
                                                              field163 |->
                                                                <<TRUE>>,
                                                              field164 |->
                                                                <<
                                                                  [field165 |->
                                                                      1,
                                                                    field166 |->
                                                                      "value1_OF_MODEL",
                                                                    field167 |->
                                                                      1]
                                                                >>,
                                                              field168 |-> FALSE]
                                                          IN
                                                          LET (*
                                                            @type: (() => <<Set(Str), <<(MODEL -> Bool), Bool>>>>);
                                                          *)
                                                          LocalOp302 ==
                                                            <<
                                                              {"1"}, <<
                                                                [
                                                                  terminalArg303 \in
                                                                    {"value1_OF_MODEL"} |->
                                                                    FALSE
                                                                ], FALSE
                                                              >>
                                                            >>
                                                          IN
                                                          "default_OF_MODEL"
                                                    ]
                                              ][
                                                1
                                              ]} |->
                                              {({"1"}
                                                \union (LET (*
                                                  @type: (({ field173: MODEL }) => { field169: Int, field170: Set(Str), field171: <<<<Int, Str>>>>, field172: <<Str, Seq(Bool)>> });
                                                *)
                                                LocalOp305(parameter304) ==
                                                  [field169 |-> 1,
                                                    field170 |-> {"1"},
                                                    field171 |-> <<<<1, "">>>>,
                                                    field172 |->
                                                      <<var0, <<TRUE>>>>]
                                                IN
                                                [
                                                  [field169 |-> 1,
                                                    field170 |-> {"1"},
                                                    field171 |-> <<<<1, "">>>>,
                                                    field172 |->
                                                      <<var0, <<TRUE>>>>] EXCEPT
                                                    !["field169"] = 1
                                                ])[
                                                  "field170"
                                                ])}
                                          ][
                                            (IF DOMAIN ([
                                              terminalArg306 \in
                                                {"value1_OF_MODEL"} |->
                                                <<1>>
                                            ])
                                              /= [field176 |->
                                                  {"value1_OF_MODEL"},
                                                field177 |-> 1,
                                                field178 |->
                                                  <<
                                                    [field174 |-> "1",
                                                      field175 |->
                                                        "value1_OF_MODEL"]
                                                  >>][
                                                "field176"
                                              ]
                                              <=> TRUE
                                            THEN CHOOSE bound307 \in {(Head(<<
                                              <<
                                                <<TRUE>>, [
                                                  indexedArg308 \in
                                                    {[
                                                      indexedArg309 \in {<<1>>} |->
                                                        1
                                                    ]} |->
                                                    [field156 |->
                                                        "value1_OF_MODEL",
                                                      field157 |->
                                                        "value1_OF_MODEL",
                                                      field158 |-> <<TRUE>>]
                                                ]
                                              >>
                                            >>))}:
                                              FALSE
                                            ELSE CHOOSE bound310 \in {[
                                              terminalArg311 \in {<<TRUE>>} |->
                                                <<
                                                  <<TRUE>>, [
                                                    terminalArg312 \in
                                                      {[
                                                        indexedArg313 \in
                                                          {<<1>>} |->
                                                          1
                                                      ]} |->
                                                      [field156 |->
                                                          "default_OF_MODEL",
                                                        field157 |->
                                                          "default_OF_MODEL",
                                                        field158 |-> <<FALSE>>]
                                                  ]
                                                >>
                                            ][
                                              <<FALSE>>
                                            ]}:
                                              (Head(<<
                                                [
                                                  indexedArg314 \in {1} |->
                                                    TRUE
                                                ]
                                              >>))[
                                                [field179 |-> 1]["field179"]
                                              ])[
                                              2
                                            ][
                                              [
                                                arg315 \in
                                                  {(Append((SubSeq(<<<<1>>>>, 1,
                                                  1))[
                                                    (1 ^ 1)
                                                  ], ([
                                                    terminalArg316 \in {TRUE} |->
                                                      1
                                                  ][
                                                    FALSE
                                                  ]
                                                    \div Cardinality({"value1_OF_MODEL"}))))} |->
                                                  CHOOSE bound317 \in DOMAIN (SubSeq(<<
                                                    <<
                                                      [
                                                        indexedArg318 \in {"1"} |->
                                                          "1"
                                                      ]
                                                    >>
                                                  >>[
                                                    1
                                                  ], (Head(arg315)), (1 + 1))):
                                                    [field180 |->
                                                        [field182 |->
                                                            "default_OF_MODEL"][
                                                          "field182"
                                                        ],
                                                      field181 |-> bound317]
                                                      = (IF FALSE
                                                      THEN [
                                                        terminalArg319 \in
                                                          {{[field183 |->
                                                              [
                                                                indexedArg320 \in
                                                                  {"value1_OF_MODEL"} |->
                                                                  1
                                                              ]]}} |->
                                                          [field180 |->
                                                              "default_OF_MODEL",
                                                            field181 |-> 1]
                                                      ]
                                                      ELSE [
                                                        terminalArg321 \in
                                                          {{[field183 |->
                                                              [
                                                                indexedArg322 \in
                                                                  {"value1_OF_MODEL"} |->
                                                                  1
                                                              ]]}} |->
                                                          [field180 |->
                                                              "default_OF_MODEL",
                                                            field181 |->
                                                              bound317]
                                                      ])[
                                                        [
                                                          terminalArg323 \in
                                                            {TRUE} |->
                                                            {[field183 |->
                                                                [
                                                                  indexedArg324 \in
                                                                    {"value1_OF_MODEL"} |->
                                                                    1
                                                                ]]}
                                                        ][
                                                          FALSE
                                                        ]
                                                      ]
                                              ]
                                            ]
                                          ]
                                    }:
                                      LET (*
                                        @type: ((((Set((Int -> Str))) => Seq(<<Bool>>)), <<{ field184: <<Bool, Str>>, field185: Str, field186: Bool }, Seq(Str), Str, Seq(Str), { field187: { field188: MODEL }, field189: Bool, field190: Seq(Bool) }>>) => Int);
                                      *)
                                      LocalOp327(parameter325(_), parameter326) ==
                                        IF ~((CHOOSE bound328 \in LET (*
                                          @type: ((Bool) => { field191: (Bool -> { field192: Str, field193: Int }) });
                                        *)
                                        LocalOp330(parameter329) ==
                                          [field194 |->
                                              [field191 |->
                                                  [
                                                    terminalArg331 \in {TRUE} |->
                                                      [field192 |-> "",
                                                        field193 |-> 1]
                                                  ]]][
                                            "field194"
                                          ]
                                        IN
                                        LET (*
                                          @type: ((Bool) => Set(Set((Int -> Str))));
                                        *)
                                        LocalOp333(parameter332) ==
                                          {{[ indexedArg334 \in {1} |-> "1" ]}}
                                        IN
                                        LET (*
                                          @type: (((Seq(Set(MODEL)) -> Int), Str) => Set(Int));
                                        *)
                                        LocalOp337(parameter335, parameter336) ==
                                          [ terminalArg338 \in {"1"} |-> {1} ][
                                            parameter336
                                          ]
                                        IN
                                        <<{1}>>[1]:
                                          (\E q339 \in {{[field195 |->
                                              [field196 |-> "1",
                                                field197 |-> "1",
                                                field198 |-> "value1_OF_MODEL",
                                                field199 |-> 1]]}}:
                                            FALSE)
                                            <=> (FALSE <=> FALSE))
                                          \div (CASE FALSE
                                              -> [
                                                terminalArg340 \in {1} |->
                                                  1
                                              ]
                                            [] FALSE
                                              -> [
                                                terminalArg341 \in {1} |->
                                                  1
                                              ]
                                            [] OTHER
                                              -> [
                                                terminalArg342 \in {1} |->
                                                  1
                                              ])[
                                            (1 ^ 1)
                                          ]
                                            ^ Head((SubSeq(<<1>>, 1, 1)))
                                          > [
                                            [
                                              [
                                                [
                                                  [
                                                    terminalArg344 \in
                                                      {<<{[field200 |-> TRUE]}>>} |->
                                                      1
                                                  ] EXCEPT
                                                    ![[
                                                      (Head(<<
                                                        <<
                                                          {[field200 |-> TRUE]}
                                                        >>
                                                      >>)) EXCEPT
                                                        ![CHOOSE bound343 \in {1}:
                                                          FALSE] =
                                                          {[field200 |-> FALSE]}
                                                    ]] =
                                                      Len(<<<<1>>>>)
                                                ] EXCEPT
                                                  ![<<{[field200 |-> TRUE]}>>] =
                                                    1
                                              ] EXCEPT
                                                ![<<{[field200 |-> TRUE]}>>] = 1
                                            ] EXCEPT
                                              ![<<{[field200 |-> TRUE]}>>] = 1
                                          ][
                                            <<{[field200 |-> TRUE]}>>
                                          ])
                                        THEN 1
                                        ELSE 1
                                      IN
                                      LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp345 == FALSE
                                      IN
                                      LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp346 == FALSE
                                      IN
                                      LET (*
                                        @type: (() => (Bool -> Str));
                                      *)
                                      LocalOp347 ==
                                        [ terminalArg348 \in {TRUE} |-> "" ]
                                      IN
                                      FALSE
                                      -> [
                                        terminalArg349 \in {"value1_OF_MODEL"} |->
                                          <<"default_OF_MODEL">>
                                      ])[
                                    "default_OF_MODEL"
                                  ]})), 1))[
                                    1
                                  ]
                            }
                          ]
                            -> <<<<TRUE>>>>
                          [] OTHER -> <<<<TRUE>>>>))),
                        <<FALSE>>,
                        <<FALSE>>,
                        <<FALSE>>,
                        <<FALSE>> }:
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
            ELSE [field148 |-> FALSE]) EXCEPT
              !["field148"] = FALSE
          ][
            "field148"
          ]
          THEN <<"1", "2", "3">>
          ELSE <<"1", "2", "3">>))
        /\ step' = step + 1
        /\ FALSE)
      \/ (\E actionParam350 \in Head((Append((IF (CASE FALSE
          -> CASE (label351 ::
              (LET (*
                @type: ((MODEL, (<<Seq(Int), Bool, MODEL, Seq(Bool), MODEL, Str>> -> Seq((Int -> Str))), (Set((Int -> MODEL)) -> MODEL), Int) => MODEL);
              *)
              LocalOp356(parameter352, parameter353, parameter354, parameter355) ==
                IF label357 :: (parameter352 = parameter352)
                THEN IF (LET (*
                  @type: (() => Str);
                *)
                LocalOp358 ==
                  CASE (IF ~((LET (*
                        @type: ((((<<(Bool -> Bool), { field202: Bool }>>) => Int), (Int -> Str)) => { field201: Bool });
                      *)
                      LocalOp361(parameter359(_), parameter360) ==
                        label362 ::
                          (label363 ::
                            (CASE \E q364 \in {{[
                                arg365 \in
                                  { [field206 |-> <<"value1_OF_MODEL">>],
                                    [field206 |-> <<"value2_OF_MODEL">>] } |->
                                  parameter352
                              ][
                                (IF FALSE
                                THEN [field206 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>]
                                ELSE [field206 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>])
                              ]}}:
                                CHOOSE bound366 \in { (\E q367 \in q364:
                                    1 > parameter355),
                                  ({ TRUE, FALSE } \subseteq { TRUE, FALSE }
                                    /\ (CHOOSE bound368 \in { TRUE, FALSE }:
                                      FALSE)
                                    /\ (FALSE /\ FALSE)
                                    /\ (CASE FALSE -> FALSE
                                      [] FALSE -> FALSE
                                      [] FALSE -> FALSE)
                                    /\ FALSE
                                    /\ (CHOOSE bound369 \in { TRUE, FALSE }:
                                      bound369)
                                    /\ (IF FALSE THEN FALSE ELSE FALSE)),
                                  (LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp370 == var0
                                  IN
                                  Head(<<TRUE, FALSE>>)),
                                  ((label371(q364) :: 1) > Head(<<1, 2, 3>>)),
                                  (CASE { [
                                        indexedArg372 \in
                                          {[ indexedArg373 \in {1} |-> TRUE ]} |->
                                          "1"
                                      ],
                                      [
                                        indexedArg374 \in
                                          {[ indexedArg375 \in {2} |-> FALSE ]} |->
                                          "2"
                                      ],
                                      [
                                        indexedArg376 \in
                                          {[ indexedArg377 \in {3} |-> TRUE ]} |->
                                          "3"
                                      ] }
                                      = { [
                                          indexedArg378 \in
                                            {[ indexedArg379 \in {1} |-> TRUE ]} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg380 \in
                                            {[ indexedArg381 \in {2} |-> FALSE ]} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg382 \in
                                            {[ indexedArg383 \in {3} |-> TRUE ]} |->
                                            "3"
                                        ] }
                                      -> LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp384 == FALSE
                                      IN
                                      FALSE
                                    [] OTHER -> FALSE \/ FALSE) }:
                                  (CHOOSE bound385 \in { <<
                                      <<1, 2, 3>>, FALSE, "default_OF_MODEL", <<
                                        TRUE, FALSE
                                      >>, parameter352, ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound366, "default_OF_MODEL",
                                      <<TRUE, FALSE>>, parameter352, var0
                                    >>,
                                    <<
                                      <<1, 2, 3>>, FALSE, "default_OF_MODEL", <<
                                        TRUE, FALSE
                                      >>, parameter352, ""
                                    >>,
                                    <<
                                      <<1, 2, 3>>, bound366, "default_OF_MODEL",
                                      <<TRUE, FALSE>>, parameter352, var0
                                    >> }:
                                    parameter355 >= 1)[
                                    2
                                  ]
                                -> [
                                  (CASE ~([field207 |->
                                        [
                                          terminalArg386 \in
                                            { <<"1">>, <<"2">>, <<"3">> } |->
                                            FALSE
                                        ]]
                                      \notin { [field207 |->
                                            [
                                              indexedArg387 \in {<<"1">>} |->
                                                TRUE
                                            ]],
                                        [field207 |->
                                            [
                                              indexedArg388 \in {<<"2">>} |->
                                                FALSE
                                            ]],
                                        [field207 |->
                                            [
                                              indexedArg389 \in {<<"3">>} |->
                                                TRUE
                                            ]] })
                                      -> label390 ::
                                        [
                                          <<
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE]
                                          >> EXCEPT
                                            ![1] =
                                              [field203 |->
                                                  <<[field201 |-> FALSE]>>,
                                                field204 |-> FALSE,
                                                field205 |-> FALSE]
                                        ]) EXCEPT
                                    ![1] =
                                      CASE <<<<1>>, <<2>>, <<3>>>>
                                          \in { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                                          => (\A q391 \in { <<
                                              <<<<1>>, {TRUE}>>
                                            >>,
                                            <<<<<<2>>, {FALSE}>>>>,
                                            <<<<<<3>>, {TRUE}>>>> }:
                                            FALSE)
                                          -> CHOOSE bound392 \in { [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE],
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE],
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE],
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE],
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE],
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE],
                                            [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE] }:
                                            parameter355 < 1
                                        [] ~FALSE
                                          -> [
                                            terminalArg393 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [field208 |->
                                                  [field203 |->
                                                      <<[field201 |-> FALSE]>>,
                                                    field204 |-> FALSE,
                                                    field205 |-> FALSE],
                                                field209 |-> { TRUE, FALSE },
                                                field210 |-> ""]
                                          ][
                                            "default_OF_MODEL"
                                          ][
                                            "field208"
                                          ]
                                        [] [
                                          terminalArg394 \in { "1", "2", "3" } |->
                                            [
                                              terminalArg395 \in
                                                { [field211 |-> <<1>>],
                                                  [field211 |-> <<2>>],
                                                  [field211 |-> <<3>>] } |->
                                                parameter355
                                            ]
                                        ][
                                          var0
                                        ]
                                          \notin [{ [field211 |-> <<1>>],
                                            [field211 |-> <<2>>],
                                            [field211 |-> <<3>>] }
                                            -> { 1, 2, 3 }]
                                          -> (<<
                                            [field203 |->
                                                <<[field201 |-> TRUE]>>,
                                              field204 |-> TRUE,
                                              field205 |-> TRUE], [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE]
                                          >>
                                            \o <<
                                              [field203 |->
                                                  <<[field201 |-> TRUE]>>,
                                                field204 |-> TRUE,
                                                field205 |-> TRUE], [field203 |->
                                                  <<[field201 |-> FALSE]>>,
                                                field204 |-> FALSE,
                                                field205 |-> FALSE]
                                            >>)[
                                            parameter355
                                          ]
                                        [] [field212 |-> parameter352,
                                          field213 |-> FALSE][
                                          "field213"
                                        ]
                                          <=> <<TRUE, FALSE>>[1]
                                          -> (Tail(<<
                                            [field203 |->
                                                <<[field201 |-> TRUE]>>,
                                              field204 |-> TRUE,
                                              field205 |-> TRUE], [field203 |->
                                                <<[field201 |-> FALSE]>>,
                                              field204 |-> FALSE,
                                              field205 |-> FALSE]
                                          >>))[
                                            (CHOOSE bound396 \in { 1, 2, 3 }:
                                              FALSE)
                                          ]
                                        [] OTHER
                                          -> (Head(<<
                                            [field214 |->
                                                [field203 |->
                                                    <<[field201 |-> TRUE]>>,
                                                  field204 |-> TRUE,
                                                  field205 |-> TRUE]], [field214 |->
                                                [field203 |->
                                                    <<[field201 |-> FALSE]>>,
                                                  field204 |-> FALSE,
                                                  field205 |-> FALSE]]
                                          >>))[
                                            "field214"
                                          ]
                                ][
                                  1
                                ]
                              [] OTHER
                                -> [field203 |->
                                    <<
                                      (Head(<<
                                        [field215 |-> 1,
                                          field216 |->
                                            [
                                              indexedArg397 \in {<<TRUE>>} |->
                                                [field201 |-> TRUE]
                                            ],
                                          field217 |-> 1,
                                          field218 |->
                                            [
                                              indexedArg398 \in
                                                {[
                                                  indexedArg399 \in {"1"} |->
                                                    "1"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field219 |-> "1",
                                          field220 |-> TRUE], [field215 |-> 2,
                                          field216 |->
                                            [
                                              indexedArg400 \in {<<FALSE>>} |->
                                                [field201 |-> FALSE]
                                            ],
                                          field217 |-> 2,
                                          field218 |->
                                            [
                                              indexedArg401 \in
                                                {[
                                                  indexedArg402 \in {"2"} |->
                                                    "2"
                                                ]} |->
                                                {FALSE}
                                            ],
                                          field219 |-> "2",
                                          field220 |-> FALSE], [field215 |-> 3,
                                          field216 |->
                                            [
                                              indexedArg403 \in {<<TRUE>>} |->
                                                [field201 |-> TRUE]
                                            ],
                                          field217 |-> 3,
                                          field218 |->
                                            [
                                              indexedArg404 \in
                                                {[
                                                  indexedArg405 \in {"3"} |->
                                                    "3"
                                                ]} |->
                                                {TRUE}
                                            ],
                                          field219 |-> "3",
                                          field220 |-> TRUE]
                                      >>))[
                                        "field216"
                                      ][
                                        (Append([
                                          <<TRUE, FALSE>> EXCEPT
                                            ![parameter355] = FALSE
                                        ], (IsFiniteSet({ <<{1}>>,
                                          <<{2}>>,
                                          <<{3}>> }))))
                                      ]
                                    >>,
                                  field204 |->
                                    parameter352
                                      /= [
                                        terminalArg406 \in { TRUE, FALSE } |->
                                          [
                                            terminalArg407 \in
                                              { <<"value1_OF_MODEL">>,
                                                <<"value2_OF_MODEL">> } |->
                                              "default_OF_MODEL"
                                          ]
                                      ][
                                        (1 > parameter355)
                                      ][
                                        (Append(<<
                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                        >>, (IF FALSE
                                        THEN parameter352
                                        ELSE "default_OF_MODEL")))
                                      ],
                                  field205 |->
                                    \A q408 \in IF 1 ^ parameter355
                                      >= <<1, 2, 3>>[1]
                                    THEN {(parameter355 \div 1)}
                                    ELSE {(CHOOSE bound409 \in { 1, 2, 3 }:
                                      FALSE)}:
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp410 == var0
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp411 ==
                                        CHOOSE bound412 \in {""}: FALSE
                                      IN
                                      IsFiniteSet({ 1, 2, 3 })])[
                              "field203"
                            ][
                              1
                            ])
                      IN
                      LET (*
                        @type: ((Seq(<<Str, { field221: Int }>>)) => (Seq(Int) -> Bool));
                      *)
                      LocalOp414(parameter413) ==
                        [ terminalArg415 \in { <<1>>, <<2>>, <<3>> } |-> FALSE ]
                      IN
                      LET (*
                        @type: (() => { field201: Bool });
                      *)
                      LocalOp416 == [field201 |-> FALSE]
                      IN
                      [field201 |-> FALSE])[
                        "field201"
                      ]
                      /\ FALSE)
                    THEN parameter355
                    ELSE 1)
                      >= parameter355
                      -> var0
                    [] FALSE -> ""
                    [] FALSE -> var0
                    [] OTHER -> ""
                IN
                [ terminalArg417 \in { TRUE, FALSE } |-> FALSE ])[
                  FALSE
                ]
                  => FALSE
                THEN parameter352
                ELSE "default_OF_MODEL"
                ELSE parameter352
              IN
              LET (*@type: (() => MODEL); *) LocalOp418 == "default_OF_MODEL" IN
              "default_OF_MODEL"))
              /= "default_OF_MODEL"
              -> FALSE
        [] FALSE -> FALSE
        [] OTHER -> FALSE)
        <=> FALSE
      THEN <<{TRUE}, {FALSE}>>
      ELSE <<{TRUE}, {FALSE}>>), { TRUE, FALSE }))):
        \E actionParam419 \in { "value1_OF_MODEL", "value2_OF_MODEL" }:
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
