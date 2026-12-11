------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(Int);
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Int);
*)
Op1 ==
  Cardinality({ (CASE Head(<<>>)
        -> (1 + [field0 |-> 1]["field0"])
          % Len((LET (*
            @type: (((Str -> Str)) => <<(Set(MODEL) -> Str), <<MODEL, Bool>>, <<Seq(MODEL), { field1: Seq(MODEL), field2: Int }>>, Str>>);
          *)
          LocalOp3(parameter2) ==
            LET (*
              @type: (() => <<(Set(MODEL) -> Str), <<MODEL, Bool>>, <<Seq(MODEL), { field1: Seq(MODEL), field2: Int }>>, Str>>);
            *)
            LocalOp4 ==
              (Head((Head((Tail((Tail((SubSeq(<<
                <<
                  <<
                    <<
                      [ indexedArg5 \in {{"value1_OF_MODEL"}} |-> "1" ], <<
                        "value1_OF_MODEL", TRUE
                      >>, <<
                        <<"value1_OF_MODEL">>, [field1 |-> <<"value1_OF_MODEL">>,
                          field2 |-> 1]
                      >>, "1"
                    >>
                  >>
                >>, <<
                  <<
                    <<
                      [ indexedArg6 \in {{"value2_OF_MODEL"}} |-> "2" ], <<
                        "value2_OF_MODEL", FALSE
                      >>, <<
                        <<"value2_OF_MODEL">>, [field1 |-> <<"value2_OF_MODEL">>,
                          field2 |-> 2]
                      >>, "2"
                    >>
                  >>
                >>, <<
                  <<
                    <<
                      [ indexedArg7 \in {{"value3_OF_MODEL"}} |-> "3" ], <<
                        "value3_OF_MODEL", TRUE
                      >>, <<
                        <<"value3_OF_MODEL">>, [field1 |-> <<"value3_OF_MODEL">>,
                          field2 |-> 3]
                      >>, "3"
                    >>
                  >>
                >>
              >>, ((Cardinality({
                filtered8 \in
                  (LET (*
                    @type: (((Set({ field3: MODEL, field4: Int }) -> { field10: <<MODEL, Bool>>, field5: <<Int, Bool, Bool, MODEL, Int, Int, Str>>, field6: Int, field7: MODEL, field8: Set(Str), field9: MODEL }), <<MODEL>>) => Set(Bool));
                  *)
                  LocalOp11(parameter9, parameter10) ==
                    {(IF FALSE
                    THEN Cardinality({(label12 ::
                      (LET (*
                        @type: (() => (Seq({ field11: Str, field12: Bool, field13: Bool, field14: MODEL }) -> MODEL));
                      *)
                      LocalOp13 ==
                        [
                          arg14 \in
                            { (IF FALSE
                              THEN <<
                                [field11 |-> "1",
                                  field12 |-> TRUE,
                                  field13 |-> TRUE,
                                  field14 |-> "value1_OF_MODEL"], [field11 |->
                                    "2",
                                  field12 |-> FALSE,
                                  field13 |-> FALSE,
                                  field14 |-> "value2_OF_MODEL"]
                              >>
                              ELSE <<
                                [field11 |-> "1",
                                  field12 |-> TRUE,
                                  field13 |-> TRUE,
                                  field14 |-> "value1_OF_MODEL"], [field11 |->
                                    "2",
                                  field12 |-> FALSE,
                                  field13 |-> FALSE,
                                  field14 |-> "value2_OF_MODEL"]
                              >>),
                              (<<
                                [field11 |-> "1",
                                  field12 |-> TRUE,
                                  field13 |-> TRUE,
                                  field14 |-> "value1_OF_MODEL"], [field11 |->
                                    "2",
                                  field12 |-> FALSE,
                                  field13 |-> FALSE,
                                  field14 |-> "value2_OF_MODEL"]
                              >>
                                \o <<
                                  [field11 |-> "1",
                                    field12 |-> TRUE,
                                    field13 |-> TRUE,
                                    field14 |-> "value1_OF_MODEL"], [field11 |->
                                      "2",
                                    field12 |-> FALSE,
                                    field13 |-> FALSE,
                                    field14 |-> "value2_OF_MODEL"]
                                >>),
                              (CASE FALSE
                                  -> <<
                                    [field11 |-> "1",
                                      field12 |-> TRUE,
                                      field13 |-> TRUE,
                                      field14 |-> "value1_OF_MODEL"], [field11 |->
                                        "2",
                                      field12 |-> FALSE,
                                      field13 |-> FALSE,
                                      field14 |-> "value2_OF_MODEL"]
                                  >>
                                [] FALSE
                                  -> <<
                                    [field11 |-> "1",
                                      field12 |-> TRUE,
                                      field13 |-> TRUE,
                                      field14 |-> "value1_OF_MODEL"], [field11 |->
                                        "2",
                                      field12 |-> FALSE,
                                      field13 |-> FALSE,
                                      field14 |-> "value2_OF_MODEL"]
                                  >>
                                [] FALSE
                                  -> <<
                                    [field11 |-> "1",
                                      field12 |-> TRUE,
                                      field13 |-> TRUE,
                                      field14 |-> "value1_OF_MODEL"], [field11 |->
                                        "2",
                                      field12 |-> FALSE,
                                      field13 |-> FALSE,
                                      field14 |-> "value2_OF_MODEL"]
                                  >>
                                [] OTHER
                                  -> <<
                                    [field11 |-> "1",
                                      field12 |-> TRUE,
                                      field13 |-> TRUE,
                                      field14 |-> "value1_OF_MODEL"], [field11 |->
                                        "2",
                                      field12 |-> FALSE,
                                      field13 |-> FALSE,
                                      field14 |-> "value2_OF_MODEL"]
                                  >>),
                              [
                                terminalArg15 \in { 1, 2 } |->
                                  <<
                                    [field11 |-> "1",
                                      field12 |-> TRUE,
                                      field13 |-> TRUE,
                                      field14 |-> "value1_OF_MODEL"]
                                  >>
                              ][
                                1
                              ],
                              (IF FALSE
                              THEN <<
                                [field11 |-> "1",
                                  field12 |-> TRUE,
                                  field13 |-> TRUE,
                                  field14 |-> "value1_OF_MODEL"], [field11 |->
                                    "2",
                                  field12 |-> FALSE,
                                  field13 |-> FALSE,
                                  field14 |-> "value2_OF_MODEL"]
                              >>
                              ELSE <<
                                [field11 |-> "1",
                                  field12 |-> TRUE,
                                  field13 |-> TRUE,
                                  field14 |-> "value1_OF_MODEL"], [field11 |->
                                    "2",
                                  field12 |-> FALSE,
                                  field13 |-> FALSE,
                                  field14 |-> "value2_OF_MODEL"]
                              >>) } |->
                            parameter10[1]
                        ]
                      IN
                      [
                        terminalArg16 \in
                          { <<
                              [field11 |-> "1",
                                field12 |-> TRUE,
                                field13 |-> TRUE,
                                field14 |-> "value1_OF_MODEL"]
                            >>,
                            <<
                              [field11 |-> "2",
                                field12 |-> FALSE,
                                field13 |-> FALSE,
                                field14 |-> "value2_OF_MODEL"]
                            >>,
                            <<
                              [field11 |-> "3",
                                field12 |-> TRUE,
                                field13 |-> TRUE,
                                field14 |-> "value3_OF_MODEL"]
                            >> } |->
                          "default_OF_MODEL"
                      ]))})
                      < 1
                    ELSE FALSE)}
                  IN
                  { TRUE, FALSE }):
                  filtered8
              })
                * 1)
                ^ 1), 1)
                \o <<
                  <<
                    <<
                      <<
                        [ indexedArg17 \in {{"value1_OF_MODEL"}} |-> "1" ], <<
                          "value1_OF_MODEL", TRUE
                        >>, <<
                          <<"value1_OF_MODEL">>, [field1 |->
                              <<"value1_OF_MODEL">>,
                            field2 |-> 1]
                        >>, "1"
                      >>
                    >>
                  >>, <<
                    <<
                      <<
                        [ indexedArg18 \in {{"value2_OF_MODEL"}} |-> "2" ], <<
                          "value2_OF_MODEL", FALSE
                        >>, <<
                          <<"value2_OF_MODEL">>, [field1 |->
                              <<"value2_OF_MODEL">>,
                            field2 |-> 2]
                        >>, "2"
                      >>
                    >>
                  >>, <<
                    <<
                      <<
                        [ indexedArg19 \in {{"value3_OF_MODEL"}} |-> "3" ], <<
                          "value3_OF_MODEL", TRUE
                        >>, <<
                          <<"value3_OF_MODEL">>, [field1 |->
                              <<"value3_OF_MODEL">>,
                            field2 |-> 3]
                        >>, "3"
                      >>
                    >>
                  >>
                >>))
                \o <<
                  <<
                    <<
                      <<
                        [ indexedArg20 \in {{"value1_OF_MODEL"}} |-> "1" ], <<
                          "value1_OF_MODEL", TRUE
                        >>, <<
                          <<"value1_OF_MODEL">>, [field1 |->
                              <<"value1_OF_MODEL">>,
                            field2 |-> 1]
                        >>, "1"
                      >>
                    >>
                  >>, <<
                    <<
                      <<
                        [ indexedArg21 \in {{"value2_OF_MODEL"}} |-> "2" ], <<
                          "value2_OF_MODEL", FALSE
                        >>, <<
                          <<"value2_OF_MODEL">>, [field1 |->
                              <<"value2_OF_MODEL">>,
                            field2 |-> 2]
                        >>, "2"
                      >>
                    >>
                  >>, <<
                    <<
                      <<
                        [ indexedArg22 \in {{"value3_OF_MODEL"}} |-> "3" ], <<
                          "value3_OF_MODEL", TRUE
                        >>, <<
                          <<"value3_OF_MODEL">>, [field1 |->
                              <<"value3_OF_MODEL">>,
                            field2 |-> 3]
                        >>, "3"
                      >>
                    >>
                  >>
                >>)))))))[
                1
              ]
            IN
            <<
              [
                terminalArg23 \in { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } |->
                  ""
              ], <<"default_OF_MODEL", FALSE>>, <<
                <<"value1_OF_MODEL", "value2_OF_MODEL">>, [field1 |->
                    <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                  field2 |-> 1]
              >>, ""
            >>
          IN
          <<
            [
              terminalArg24 \in { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } |->
                ""
            ], <<"default_OF_MODEL", FALSE>>, <<
              <<"value1_OF_MODEL", "value2_OF_MODEL">>, [field1 |->
                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                field2 |-> 1]
            >>, ""
          >>)[
            3
          ][
            1
          ])),
    1,
    1,
    1,
    1,
    1 })

(*
  @type: (() => Bool);
*)
Act73 == var0' \in {var0}

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {{}}
        \intersect { Int,
          { 1, 2, 3 },
          {(Len(<<
            <<
              "1", 1, {<<"1">>}, [ indexedArg74 \in {"1"} |-> TRUE ], <<
                <<TRUE>>
              >>, "value1_OF_MODEL"
            >>, <<
              "2", 2, {<<"2">>}, [ indexedArg75 \in {"2"} |-> FALSE ], <<
                <<FALSE>>
              >>, "value2_OF_MODEL"
            >>, <<
              "3", 3, {<<"3">>}, [ indexedArg76 \in {"3"} |-> TRUE ], <<
                <<TRUE>>
              >>, "value3_OF_MODEL"
            >>
          >>))},
          {(1
            \div (CASE 1
                >= 1
                  \div (label77 ::
                    [
                      <<
                        (SubSeq((Append((SubSeq(<<
                          (label78 ::
                            (LET (*
                              @type: ((((MODEL -> Bool) -> Bool)) => <<(MODEL -> <<Bool, MODEL>>), { field39: Seq({ field38: Int }) }>>);
                            *)
                            LocalOp80(parameter79) ==
                              [field40 |->
                                  <<
                                    [
                                      [
                                        terminalArg94 \in
                                          { [ indexedArg95 \in {"1"} |-> TRUE ],
                                            [ indexedArg96 \in {"2"} |-> FALSE ],
                                            [ indexedArg97 \in {"3"} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ] EXCEPT
                                        ![IF FALSE <=> FALSE
                                        THEN LET (*
                                          @type: (() => (Str -> Bool));
                                        *)
                                        LocalOp81 ==
                                          [
                                            terminalArg82 \in { "1", "2", "3" } |->
                                              FALSE
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => Seq(Seq(Bool)));
                                        *)
                                        LocalOp83 == <<<<TRUE>>, <<FALSE>>>>
                                        IN
                                        LET (*
                                          @type: (() => (Str -> Bool));
                                        *)
                                        LocalOp84 ==
                                          [
                                            terminalArg85 \in { "1", "2", "3" } |->
                                              FALSE
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => Set(Int));
                                        *)
                                        LocalOp86 == { 1, 2, 3 }
                                        IN
                                        LET (*
                                          @type: ((Int, <<Seq((Bool -> MODEL))>>) => Bool);
                                        *)
                                        LocalOp89(parameter87, parameter88) ==
                                          FALSE
                                        IN
                                        LET (*
                                          @type: (() => (Str -> Bool));
                                        *)
                                        LocalOp90 ==
                                          [
                                            terminalArg91 \in { "1", "2", "3" } |->
                                              FALSE
                                          ]
                                        IN
                                        [
                                          terminalArg92 \in { "1", "2", "3" } |->
                                            FALSE
                                        ]
                                        ELSE [
                                          terminalArg93 \in { "1", "2", "3" } |->
                                            FALSE
                                        ]] =
                                          "default_OF_MODEL"
                                    ]
                                  >>[
                                    1
                                  ],
                                field41 |->
                                  [
                                    terminalArg98 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      <<
                                        [
                                          terminalArg99 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            <<FALSE, "default_OF_MODEL">>
                                        ], [field39 |->
                                            <<
                                              [field38 |-> 1], [field38 |-> 2], [field38 |->
                                                  3]
                                            >>]
                                      >>
                                  ]][
                                "field41"
                              ][
                                "default_OF_MODEL"
                              ]
                            IN
                            <<
                              [
                                terminalArg100 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  <<FALSE, "default_OF_MODEL">>
                              ], [field39 |->
                                  <<
                                    [field38 |-> 1], [field38 |-> 2], [field38 |->
                                        3]
                                  >>]
                            >>)[
                              2
                            ])
                        >>, 1, 1)), [field39 |->
                            <<
                              [field38 |-> 1], [field38 |-> 2], [field38 |-> 3]
                            >>])), 1, 1))[
                          1
                        ][
                          "field39"
                        ][
                          1
                        ], [
                          terminalArg101 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            "default_OF_MODEL"
                        ], "", [
                          terminalArg102 \in
                            { <<1, TRUE, TRUE>>,
                              <<2, FALSE, FALSE>>,
                              <<3, TRUE, TRUE>> } |->
                            1
                        ]
                      >> EXCEPT
                        ![3] = ""
                    ][
                      1
                    ][
                      "field38"
                    ])
                -> <<1>>)[
              1
            ]
              ^ 1)},
          { 1, 2, 3 } }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam103 \in label104 ::
        [
          arg105 \in
            { (Head((Head((CHOOSE bound106 \in (Head((label107 ::
                (Head([
                  [
                    (IF (label108 ::
                      ({ (LET (*
                          @type: (() => Set(Int));
                        *)
                        LocalOp109 == var0
                        IN
                        [
                          arg110 \in
                            { [
                                (IF FALSE
                                THEN LET (*
                                  @type: ((Bool, Bool, (Set(MODEL) -> { field46: Set(Int) })) => Str);
                                *)
                                LocalOp114(parameter111, parameter112, parameter113) ==
                                  [
                                    [
                                      (Head((Tail(<<<<"1">>>>)))) EXCEPT
                                        ![(label115 :: <<1>>)[
                                          [
                                            terminalArg116 \in
                                              {[field47 |->
                                                  <<{"value1_OF_MODEL"}>>]} |->
                                              1
                                          ][
                                            [field47 |-> <<{"value1_OF_MODEL"}>>]
                                          ]
                                        ]] =
                                          <<
                                            [field48 |->
                                                [field49 |-> parameter112]], <<
                                              {TRUE}, [field50 |-> ""], 1, ""
                                            >>, <<"">>
                                          >>[
                                            3
                                          ][
                                            1
                                          ]
                                    ] EXCEPT
                                      ![(LET (*
                                        @type: (() => Int);
                                      *)
                                      LocalOp117 == <<1>>[1]
                                      IN
                                      -1)
                                        * ([
                                          terminalArg118 \in {"value1_OF_MODEL"} |->
                                            1
                                        ][
                                          "default_OF_MODEL"
                                        ]
                                          % (label119 :: 1))] =
                                        ""
                                  ][
                                    ((CHOOSE bound120 \in {}:
                                      [ terminalArg121 \in {TRUE} |-> FALSE ][
                                        parameter111
                                      ])[
                                      3
                                    ]
                                      \div (CASE Tail(<<"1">>) /= <<>>
                                          -> Op1 - (label122 :: 1)))
                                  ]
                                IN
                                LET (*
                                  @type: (() => (<<MODEL>> -> (MODEL -> Int)));
                                *)
                                LocalOp123 ==
                                  Head(<<
                                    [
                                      (label124 ::
                                        [
                                          terminalArg125 \in {"1"} |->
                                            [
                                              terminalArg126 \in
                                                {<<"value1_OF_MODEL">>} |->
                                                [
                                                  terminalArg127 \in
                                                    {"value1_OF_MODEL"} |->
                                                    1
                                                ]
                                            ]
                                        ])[
                                        "xI"
                                      ] EXCEPT
                                        ![CHOOSE bound128 \in [
                                          terminalArg129 \in
                                            {<<<<<<"value1_OF_MODEL">>>>>>} |->
                                            {<<"value1_OF_MODEL">>}
                                        ][
                                          <<<<<<"value1_OF_MODEL">>>>>>
                                        ]:
                                          1 >= 1] =
                                          [
                                            [
                                              terminalArg130 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ] EXCEPT
                                              ![CASE FALSE -> "default_OF_MODEL"
                                                [] FALSE -> "default_OF_MODEL"] =
                                                LET (*
                                                  @type: ((Int) => Int);
                                                *)
                                                LocalOp132(parameter131) ==
                                                  parameter131
                                                IN
                                                LET (*
                                                  @type: ((<<{ field52: Set(Str) }>>) => Int);
                                                *)
                                                LocalOp134(parameter133) == 1
                                                IN
                                                LET (*
                                                  @type: (() => Int);
                                                *)
                                                LocalOp135 == 1
                                                IN
                                                LET (*
                                                  @type: (() => MODEL);
                                                *)
                                                LocalOp136 == "default_OF_MODEL"
                                                IN
                                                1
                                          ]
                                    ]
                                  >>)
                                IN
                                LET (*
                                  @type: ((((Seq({ field53: MODEL }), Int) => Int), ((Set(<<Str>>)) => Set(<<Bool, MODEL, Bool, Int>>)), MODEL) => (<<MODEL>> -> (MODEL -> Int)));
                                *)
                                LocalOp140(parameter137(_, _), parameter138(_), parameter139) ==
                                  LET (*
                                    @type: ((((Bool, Int) => Set(Seq(Int)))) => Int);
                                  *)
                                  LocalOp142(parameter141(_, _)) ==
                                    Len(((CHOOSE bound143 \in LET (*
                                      @type: (() => Bool);
                                    *)
                                    LocalOp144 == FALSE
                                    IN
                                    LET (*
                                      @type: (() => Set(Seq(Seq(Int))));
                                    *)
                                    LocalOp145 == {<<<<1>>>>}
                                    IN
                                    LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp146 == parameter139
                                    IN
                                    {<<<<1>>>>}:
                                      [
                                        terminalArg147 \in {"value1_OF_MODEL"} |->
                                          FALSE
                                      ][
                                        "default_OF_MODEL"
                                      ])
                                      \o (IF ~FALSE
                                      THEN Append(<<<<1>>>>, <<1>>)
                                      ELSE Head(<<<<<<1>>>>>>))))
                                  IN
                                  LET (*
                                    @type: (({ field54: Str, field55: { field56: Int } }) => (<<MODEL>> -> (MODEL -> Int)));
                                  *)
                                  LocalOp149(parameter148) ==
                                    [field57 |->
                                        [
                                          terminalArg150 \in {1} |->
                                            <<
                                              [
                                                terminalArg151 \in
                                                  {<<"value1_OF_MODEL">>} |->
                                                  [
                                                    terminalArg152 \in
                                                      {"value1_OF_MODEL"} |->
                                                      1
                                                  ]
                                              ]
                                            >>
                                        ][
                                          1
                                        ]][
                                      "field57"
                                    ][
                                      1
                                    ]
                                  IN
                                  LET (*
                                    @type: (() => (Bool -> { field58: Str }));
                                  *)
                                  LocalOp153 ==
                                    [
                                      (CHOOSE bound154 \in {(LET (*
                                        @type: ((Str, (Set(MODEL) -> MODEL)) => <<<<<<Str, Bool, MODEL>>, <<Bool, Str>>, Bool, Bool>>, Seq(Bool)>>);
                                      *)
                                      LocalOp157(parameter155, parameter156) ==
                                        <<
                                          <<
                                            <<"", FALSE, parameter139>>, <<
                                              FALSE, parameter155
                                            >>, FALSE, FALSE
                                          >>, <<TRUE>>
                                        >>
                                      IN
                                      LET (*
                                        @type: ((Seq(MODEL)) => (Set((Int -> Bool)) -> Set(Int)));
                                      *)
                                      LocalOp159(parameter158) ==
                                        [
                                          terminalArg160 \in
                                            {{[ indexedArg161 \in {1} |-> TRUE ]}} |->
                                            var0
                                        ]
                                      IN
                                      [
                                        terminalArg162 \in {TRUE} |->
                                          [field58 |-> ""]
                                      ])}:
                                        (LET (*
                                          @type: (({ field59: { field60: Set(Str), field61: Str }, field62: { field63: Set(Str), field64: <<MODEL, Int, MODEL>> }, field65: MODEL }, Int) => Str);
                                        *)
                                        LocalOp165(parameter163, parameter164) ==
                                          ""
                                        IN
                                        [
                                          terminalArg166 \in {{<<"1", <<1>>>>}} |->
                                            FALSE
                                        ])[
                                          {<<"1", <<1>>>>}
                                        ]) EXCEPT
                                        ![FALSE] = [field58 |-> ""]
                                    ]
                                  IN
                                  [
                                    terminalArg167 \in {<<"value1_OF_MODEL">>} |->
                                      [
                                        terminalArg168 \in {"value1_OF_MODEL"} |->
                                          1
                                      ]
                                  ]
                                IN
                                [
                                  terminalArg169 \in {<<"value1_OF_MODEL">>} |->
                                    [
                                      terminalArg170 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]
                                ]
                                ELSE [
                                  terminalArg171 \in {<<"value1_OF_MODEL">>} |->
                                    [
                                      terminalArg172 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]
                                ]) EXCEPT
                                  ![<<"default_OF_MODEL">>] =
                                    [
                                      terminalArg173 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]
                              ],
                              [
                                terminalArg174 \in {<<"value1_OF_MODEL">>} |->
                                  [
                                    terminalArg175 \in {"value1_OF_MODEL"} |->
                                      1
                                  ]
                              ],
                              [
                                terminalArg176 \in {<<"value1_OF_MODEL">>} |->
                                  [
                                    terminalArg177 \in {"value1_OF_MODEL"} |->
                                      1
                                  ]
                              ],
                              [
                                terminalArg178 \in {<<"value1_OF_MODEL">>} |->
                                  [
                                    terminalArg179 \in {"value1_OF_MODEL"} |->
                                      1
                                  ]
                              ] } |->
                            ""
                        ]),
                        [
                          terminalArg180 \in
                            { [
                                indexedArg181 \in {<<"value1_OF_MODEL">>} |->
                                  [
                                    indexedArg182 \in {"value1_OF_MODEL"} |->
                                      1
                                  ]
                              ],
                              [
                                indexedArg183 \in {<<"value2_OF_MODEL">>} |->
                                  [
                                    indexedArg184 \in {"value2_OF_MODEL"} |->
                                      2
                                  ]
                              ],
                              [
                                indexedArg185 \in {<<"value3_OF_MODEL">>} |->
                                  [
                                    indexedArg186 \in {"value3_OF_MODEL"} |->
                                      3
                                  ]
                              ] } |->
                            ""
                        ] }
                        \intersect { [
                            indexedArg187 \in
                              {[
                                indexedArg188 \in {<<"value1_OF_MODEL">>} |->
                                  [
                                    indexedArg189 \in {"value1_OF_MODEL"} |->
                                      1
                                  ]
                              ]} |->
                              "1"
                          ],
                          [
                            indexedArg190 \in
                              {[
                                indexedArg191 \in {<<"value2_OF_MODEL">>} |->
                                  [
                                    indexedArg192 \in {"value2_OF_MODEL"} |->
                                      2
                                  ]
                              ]} |->
                              "2"
                          ],
                          [
                            indexedArg193 \in
                              {[
                                indexedArg194 \in {<<"value3_OF_MODEL">>} |->
                                  [
                                    indexedArg195 \in {"value3_OF_MODEL"} |->
                                      3
                                  ]
                              ]} |->
                              "3"
                          ] }))
                      \subseteq { [
                          indexedArg196 \in
                            {[
                              indexedArg197 \in {<<"value1_OF_MODEL">>} |->
                                [ indexedArg198 \in {"value1_OF_MODEL"} |-> 1 ]
                            ]} |->
                            "1"
                        ],
                        [
                          indexedArg199 \in
                            {[
                              indexedArg200 \in {<<"value2_OF_MODEL">>} |->
                                [ indexedArg201 \in {"value2_OF_MODEL"} |-> 2 ]
                            ]} |->
                            "2"
                        ],
                        [
                          indexedArg202 \in
                            {[
                              indexedArg203 \in {<<"value3_OF_MODEL">>} |->
                                [ indexedArg204 \in {"value3_OF_MODEL"} |-> 3 ]
                            ]} |->
                            "3"
                        ] }
                    THEN <<
                      [
                        indexedArg205 \in {{<<1, "value1_OF_MODEL">>}} |->
                          <<[field45 |-> {<<<<"1">>>>}]>>
                      ], [
                        indexedArg206 \in {{<<2, "value2_OF_MODEL">>}} |->
                          <<[field45 |-> {<<<<"2">>>>}]>>
                      ], [
                        indexedArg207 \in {{<<3, "value3_OF_MODEL">>}} |->
                          <<[field45 |-> {<<<<"3">>>>}]>>
                      ]
                    >>
                    ELSE <<
                      [
                        indexedArg208 \in {{<<1, "value1_OF_MODEL">>}} |->
                          <<[field45 |-> {<<<<"1">>>>}]>>
                      ], [
                        indexedArg209 \in {{<<2, "value2_OF_MODEL">>}} |->
                          <<[field45 |-> {<<<<"2">>>>}]>>
                      ], [
                        indexedArg210 \in {{<<3, "value3_OF_MODEL">>}} |->
                          <<[field45 |-> {<<<<"3">>>>}]>>
                      ]
                    >>) EXCEPT
                      ![1] =
                        [
                          terminalArg211 \in
                            { {<<1, "value1_OF_MODEL">>},
                              {<<2, "value2_OF_MODEL">>},
                              {<<3, "value3_OF_MODEL">>} } |->
                            <<
                              [field45 |-> {<<<<"1">>>>}], [field45 |->
                                  {<<<<"2">>>>}], [field45 |-> {<<<<"3">>>>}]
                            >>
                        ]
                  ] EXCEPT
                    ![1] =
                      [
                        terminalArg212 \in
                          { {<<1, "value1_OF_MODEL">>},
                            {<<2, "value2_OF_MODEL">>},
                            {<<3, "value3_OF_MODEL">>} } |->
                          <<
                            [field45 |-> {<<<<"1">>>>}], [field45 |->
                                {<<<<"2">>>>}], [field45 |-> {<<<<"3">>>>}]
                          >>
                      ]
                ])))[
                { <<1, "value1_OF_MODEL">>,
                  <<2, "value2_OF_MODEL">>,
                  <<3, "value3_OF_MODEL">> }
              ]))[
                "field45"
              ]:
                FALSE))))),
              "",
              "",
              "",
              "" } |->
            [field42 |-> <<1>>,
              field43 |->
                [
                  terminalArg213 \in { <<TRUE>>, <<FALSE>> } |->
                    "default_OF_MODEL"
                ],
              field44 |-> { TRUE, FALSE }]
        ][
          ""
        ][
          "field44"
        ]:
        step < 5 /\ var0' = { 1, 2, 3 } /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (CHOOSE bound25 \in label26 ::
    {(Head(((LET (*
      @type: (() => Seq(<<{ field15: MODEL, field16: Bool }>>));
    *)
    LocalOp27 ==
      CASE (IF (Head((CHOOSE bound28 \in {(label29 ::
          (IF Head(<<TRUE, FALSE>>)
          THEN LET (*
            @type: (() => Bool);
          *)
          LocalOp30 ==
            \E q31 \in {[
              (IF IF step
                > (LET (*
                  @type: ((Set(Set(Bool))) => Int);
                *)
                LocalOp33(parameter32) == step
                IN
                LET (*
                  @type: (() => <<<<(Str -> Int), Str>>>>);
                *)
                LocalOp34 ==
                  [
                    arg35 \in { "", "", "", "", "" } |->
                      [
                        terminalArg36 \in
                          { [field21 |->
                                <<[field22 |-> 1, field23 |-> 1], <<"1">>>>],
                            [field21 |->
                                <<[field22 |-> 2, field23 |-> 2], <<"2">>>>],
                            [field21 |->
                                <<[field22 |-> 3, field23 |-> 3], <<"3">>>>] } |->
                          <<
                            <<
                              [ terminalArg37 \in { "1", "2", "3" } |-> step ], arg35
                            >>
                          >>
                      ][
                        [field21 |->
                            <<
                              [field22 |-> 1, field23 |-> step], <<
                                "1", "2", "3"
                              >>
                            >>]
                      ]
                  ][
                    (label38 ::
                      [
                        terminalArg39 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          ""
                      ])[
                      <<
                        FALSE, "default_OF_MODEL", 1, [
                          terminalArg40 \in { <<"1">>, <<"2">>, <<"3">> } |->
                            FALSE
                        ]
                      >>[
                        2
                      ]
                    ]
                  ]
                IN
                [ terminalArg41 \in { "1", "2", "3" } |-> step ][
                  (<<"1", "2", "3">> \o <<"1", "2", "3">>)[step]
                ])
              THEN { (Head([
                  (Tail(<<
                    [
                      indexedArg42 \in {<<1>>} |->
                        [field24 |-> "value1_OF_MODEL"]
                    ], [
                      indexedArg43 \in {<<2>>} |->
                        [field24 |-> "value2_OF_MODEL"]
                    ], [
                      indexedArg44 \in {<<3>>} |->
                        [field24 |-> "value3_OF_MODEL"]
                    ]
                  >>)) EXCEPT
                    ![LET (*
                      @type: ((<<{ field25: <<Bool>> }, { field26: (Str -> Str) }, Bool, { field27: (Int -> Bool), field28: Set(Bool), field29: Int }>>, MODEL, { field30: Set(MODEL) }, ((Int, Seq(Seq(MODEL)), { field31: { field32: Int }, field33: Bool, field34: <<MODEL, Bool, Int, Str, Bool>> }) => Seq({ field35: Str, field36: MODEL, field37: Bool }))) => Int);
                    *)
                    LocalOp49(parameter45, parameter46, parameter47, parameter48(_,
                    _, _)) ==
                      1
                    IN
                    LET (*
                      @type: ((<<Int, Str, Str, Bool, Bool, Str>>) => Int);
                    *)
                    LocalOp51(parameter50) == step
                    IN
                    1] =
                      [
                        terminalArg52 \in { <<1>>, <<2>>, <<3>> } |->
                          [field24 |-> "default_OF_MODEL"]
                      ]
                ])),
                [
                  terminalArg53 \in { <<1>>, <<2>>, <<3>> } |->
                    [field24 |-> "default_OF_MODEL"]
                ],
                [
                  terminalArg54 \in { <<1>>, <<2>>, <<3>> } |->
                    [field24 |-> "default_OF_MODEL"]
                ] }
                \notin { {[
                    indexedArg55 \in {<<1>>} |->
                      [field24 |-> "value1_OF_MODEL"]
                  ]},
                  {[
                    indexedArg56 \in {<<2>>} |->
                      [field24 |-> "value2_OF_MODEL"]
                  ]},
                  {[
                    indexedArg57 \in {<<3>>} |->
                      [field24 |-> "value3_OF_MODEL"]
                  ]} }
              ELSE FALSE
              THEN <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>
              ELSE <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>) EXCEPT
                ![step] = { "value1_OF_MODEL", "value2_OF_MODEL" }
            ]}:
              FALSE
          IN
          <<
            [field20 |->
                <<
                  TRUE, <<
                    <<
                      "value1_OF_MODEL", TRUE, <<[field19 |-> TRUE]>>, {<<
                        "value1_OF_MODEL"
                      >>}, [ indexedArg58 \in {TRUE} |-> "1" ]
                    >>
                  >>
                >>], [field20 |->
                <<
                  FALSE, <<
                    <<
                      "value2_OF_MODEL", FALSE, <<[field19 |-> FALSE]>>, {<<
                        "value2_OF_MODEL"
                      >>}, [ indexedArg59 \in {FALSE} |-> "2" ]
                    >>
                  >>
                >>], [field20 |->
                <<
                  TRUE, <<
                    <<
                      "value3_OF_MODEL", TRUE, <<[field19 |-> TRUE]>>, {<<
                        "value3_OF_MODEL"
                      >>}, [ indexedArg60 \in {TRUE} |-> "3" ]
                    >>
                  >>
                >>]
          >>
          ELSE <<
            [field20 |->
                <<
                  TRUE, <<
                    <<
                      "value1_OF_MODEL", TRUE, <<[field19 |-> TRUE]>>, {<<
                        "value1_OF_MODEL"
                      >>}, [ indexedArg61 \in {TRUE} |-> "1" ]
                    >>
                  >>
                >>], [field20 |->
                <<
                  FALSE, <<
                    <<
                      "value2_OF_MODEL", FALSE, <<[field19 |-> FALSE]>>, {<<
                        "value2_OF_MODEL"
                      >>}, [ indexedArg62 \in {FALSE} |-> "2" ]
                    >>
                  >>
                >>], [field20 |->
                <<
                  TRUE, <<
                    <<
                      "value3_OF_MODEL", TRUE, <<[field19 |-> TRUE]>>, {<<
                        "value3_OF_MODEL"
                      >>}, [ indexedArg63 \in {TRUE} |-> "3" ]
                    >>
                  >>
                >>]
          >>)[
            1
          ][
            "field20"
          ])[
          2
        ]}:
          FALSE)))[
          2
        ]
        THEN [
          terminalArg64 \in
            { [
                indexedArg65 \in {[field17 |-> <<TRUE>>, field18 |-> <<1>>]} |->
                  {"value1_OF_MODEL"}
              ],
              [
                indexedArg66 \in {[field17 |-> <<FALSE>>, field18 |-> <<2>>]} |->
                  {"value2_OF_MODEL"}
              ],
              [
                indexedArg67 \in {[field17 |-> <<TRUE>>, field18 |-> <<3>>]} |->
                  {"value3_OF_MODEL"}
              ] } |->
            FALSE
        ]
        ELSE [
          terminalArg68 \in
            { [
                indexedArg69 \in {[field17 |-> <<TRUE>>, field18 |-> <<1>>]} |->
                  {"value1_OF_MODEL"}
              ],
              [
                indexedArg70 \in {[field17 |-> <<FALSE>>, field18 |-> <<2>>]} |->
                  {"value2_OF_MODEL"}
              ],
              [
                indexedArg71 \in {[field17 |-> <<TRUE>>, field18 |-> <<3>>]} |->
                  {"value3_OF_MODEL"}
              ] } |->
            FALSE
        ])[
          [
            terminalArg72 \in
              { [field17 |-> <<TRUE>>, field18 |-> <<1>>],
                [field17 |-> <<FALSE>>, field18 |-> <<2>>],
                [field17 |-> <<TRUE>>, field18 |-> <<3>>] } |->
              { "value1_OF_MODEL", "value2_OF_MODEL" }
          ]
        ]
          -> <<
            <<[field15 |-> "value1_OF_MODEL", field16 |-> TRUE]>>, <<
              [field15 |-> "value2_OF_MODEL", field16 |-> FALSE]
            >>
          >>
    IN
    Tail(<<
      <<[field15 |-> "value1_OF_MODEL", field16 |-> TRUE]>>, <<
        [field15 |-> "value2_OF_MODEL", field16 |-> FALSE]
      >>
    >>)))))[
      1
    ]}:
    FALSE)[
    "field16"
  ]
    <=> FALSE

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
