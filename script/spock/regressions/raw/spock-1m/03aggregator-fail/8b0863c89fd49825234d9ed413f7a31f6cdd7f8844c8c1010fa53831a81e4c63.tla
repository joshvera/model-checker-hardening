------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: <<<<Int, Int, MODEL, MODEL, Bool>>, Int>>, field1: Bool };
  *)
  var0

VARIABLE
  (*
    @type: MODEL;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (({ field2: Set((Bool -> Bool)) }, Int, Bool, Seq(Seq(MODEL))) => Str);
*)
Op6(parameter2, parameter3, parameter4, parameter5) ==
  Head((Tail(<<
    [
      <<>> EXCEPT
        ![label7 :: ((label8 :: <<>>)[(-parameter3)] - parameter3)] = ""
    ]
  >>[
    1
  ])))

(*
  @type: (() => Bool);
*)
Act9 ==
  var0'
    = [field0 |-> <<<<1, 1, var1, "default_OF_MODEL", FALSE>>, 1>>,
      field1 |-> FALSE]

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (IF [
        (CASE IF FALSE THEN FALSE ELSE FALSE
            -> CASE (IF label10 ::
                (CASE [
                    terminalArg11 \in
                      { <<
                          <<
                            {"1"}, {"1"}, 1, TRUE, [
                              indexedArg12 \in {"1"} |->
                                1
                            ], "1"
                          >>, [
                            indexedArg13 \in
                              {[ indexedArg14 \in {"1"} |-> "value1_OF_MODEL" ]} |->
                              "value1_OF_MODEL"
                          ], 1
                        >>,
                        <<
                          <<
                            {"2"}, {"2"}, 2, FALSE, [
                              indexedArg15 \in {"2"} |->
                                2
                            ], "2"
                          >>, [
                            indexedArg16 \in
                              {[ indexedArg17 \in {"2"} |-> "value2_OF_MODEL" ]} |->
                              "value2_OF_MODEL"
                          ], 2
                        >>,
                        <<
                          <<
                            {"3"}, {"3"}, 3, TRUE, [
                              indexedArg18 \in {"3"} |->
                                3
                            ], "3"
                          >>, [
                            indexedArg19 \in
                              {[ indexedArg20 \in {"3"} |-> "value3_OF_MODEL" ]} |->
                              "value3_OF_MODEL"
                          ], 3
                        >> } |->
                      <<<<TRUE>>, <<FALSE>>>>
                  ][
                    (LET (*
                      @type: (() => <<<<<<Set(Str), Set(Str), Int, Bool, (Str -> Int), Str>>, ((Str -> MODEL) -> MODEL), Int>>>>);
                    *)
                    LocalOp21 ==
                      CASE 0
                          ^ (Tail((Head((Head(((LET (*
                            @type: (({ field6: { field7: Bool } }) => Seq(<<Seq(Seq(Seq(Seq(Int)))), <<Seq(Str)>>>>));
                          *)
                          LocalOp23(parameter22) ==
                            LET (*
                              @type: (() => Seq(<<Seq(Seq(Seq(Seq(Int)))), <<Seq(Str)>>>>));
                            *)
                            LocalOp24 ==
                              <<
                                <<<<<<<<<<1>>>>>>>>, <<<<"1">>>>>>, <<
                                  <<<<<<<<2>>>>>>>>, <<<<"2">>>>
                                >>, <<<<<<<<<<3>>>>>>>>, <<<<"3">>>>>>
                              >>
                                \o <<
                                  <<<<<<<<<<1>>>>>>>>, <<<<"1">>>>>>, <<
                                    <<<<<<<<2>>>>>>>>, <<<<"2">>>>
                                  >>, <<<<<<<<<<3>>>>>>>>, <<<<"3">>>>>>
                                >>
                            IN
                            LocalOp24
                          IN
                          Head((LET (*
                            @type: (() => Seq(<<Seq(Seq(Seq(Seq(Int)))), <<Seq(Str)>>>>));
                          *)
                          LocalOp25 ==
                            LocalOp23((label26 ::
                              [field6 |-> [field7 |-> FALSE]]))
                          IN
                          CHOOSE bound27 \in IF FALSE
                          THEN { <<<<<<<<<<<<1>>>>>>>>, <<<<"1">>>>>>>>,
                            <<<<<<<<<<<<2>>>>>>>>, <<<<"2">>>>>>>>,
                            <<<<<<<<<<<<3>>>>>>>>, <<<<"3">>>>>>>> }
                          ELSE { <<<<<<<<<<<<1>>>>>>>>, <<<<"1">>>>>>>>,
                            <<<<<<<<<<<<2>>>>>>>>, <<<<"2">>>>>>>>,
                            <<<<<<<<<<<<3>>>>>>>>, <<<<"3">>>>>>>> }:
                            FALSE))))[
                            1
                          ]))))[
                            (((Cardinality({ (IF FALSE
                              THEN <<[field8 |-> FALSE]>>
                              ELSE <<[field8 |-> FALSE]>>)[
                                1
                              ],
                              [
                                terminalArg28 \in
                                  { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  } |->
                                  <<[field8 |-> TRUE], [field8 |-> FALSE]>>
                              ][
                                <<"default_OF_MODEL">>
                              ][
                                [field9 |-> 1]["field9"]
                              ],
                              [field8 |-> FALSE],
                              (LET (*
                                @type: (() => Str);
                              *)
                              LocalOp29 == label30 :: ""
                              IN
                              LET (*
                                @type: (() => { field8: Bool });
                              *)
                              LocalOp31 ==
                                [
                                  terminalArg32 \in { "1", "2", "3" } |->
                                    [field8 |-> FALSE]
                                ][
                                  ""
                                ]
                              IN
                              LET (*
                                @type: (() => <<Str, Str, Int, ({ field10: MODEL } -> Seq(MODEL))>>);
                              *)
                              LocalOp33 ==
                                CASE FALSE
                                    -> <<
                                      "", "", 1, [
                                        terminalArg34 \in
                                          { [field10 |-> "value1_OF_MODEL"],
                                            [field10 |-> "value2_OF_MODEL"] } |->
                                          <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>
                                      ]
                                    >>
                                  [] OTHER
                                    -> <<
                                      "", "", 1, [
                                        terminalArg35 \in
                                          { [field10 |-> "value1_OF_MODEL"],
                                            [field10 |-> "value2_OF_MODEL"] } |->
                                          <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>
                                      ]
                                    >>
                              IN
                              LET (*
                                @type: ((Int, Seq((Seq(Int) -> Int))) => { field8: Bool });
                              *)
                              LocalOp38(parameter36, parameter37) ==
                                IF FALSE
                                THEN [field8 |-> FALSE]
                                ELSE [field8 |-> FALSE]
                              IN
                              LET (*
                                @type: (() => { field8: Bool });
                              *)
                              LocalOp39 ==
                                [field11 |-> { <<1>>, <<2>>, <<3>> },
                                  field12 |-> [field8 |-> FALSE]][
                                  "field12"
                                ]
                              IN
                              LET (*
                                @type: (() => { field8: Bool });
                              *)
                              LocalOp40 ==
                                LET (*
                                  @type: (() => { field8: Bool });
                                *)
                                LocalOp41 == [field8 |-> FALSE]
                                IN
                                [field8 |-> FALSE]
                              IN
                              [field8 |-> FALSE]),
                              (IF 1 /= 1
                              THEN [field8 |-> FALSE]
                              ELSE CASE FALSE -> [field8 |-> FALSE]
                                [] FALSE -> [field8 |-> FALSE]
                                [] FALSE -> [field8 |-> FALSE]
                                [] OTHER -> [field8 |-> FALSE]),
                              (Head((label42 ::
                                <<[field8 |-> TRUE], [field8 |-> FALSE]>>))),
                              (CASE FALSE
                                  -> [field14 |-> "default_OF_MODEL",
                                    field15 |-> [field8 |-> FALSE],
                                    field16 |->
                                      [
                                        terminalArg43 \in { TRUE, FALSE } |->
                                          [field13 |-> ""]
                                      ]]
                                [] FALSE
                                  -> [field14 |-> "default_OF_MODEL",
                                    field15 |-> [field8 |-> FALSE],
                                    field16 |->
                                      [
                                        terminalArg44 \in { TRUE, FALSE } |->
                                          [field13 |-> ""]
                                      ]])[
                                "field15"
                              ] })
                              - -3)
                              * (CHOOSE bound45 \in {
                                (IF FALSE
                                THEN [
                                  terminalArg51 \in
                                    { <<"value1_OF_MODEL">>,
                                      <<"value2_OF_MODEL">> } |->
                                    1
                                ]
                                ELSE [
                                  terminalArg52 \in
                                    { <<"value1_OF_MODEL">>,
                                      <<"value2_OF_MODEL">> } |->
                                    1
                                ]):
                                  mapped46 \in
                                    (label47 ::
                                      { [field17 |-> 1,
                                          field18 |-> <<<<"1">>>>,
                                          field19 |-> {<<TRUE>>},
                                          field20 |->
                                            [
                                              indexedArg48 \in {<<TRUE>>} |->
                                                "value1_OF_MODEL"
                                            ]],
                                        [field17 |-> 2,
                                          field18 |-> <<<<"2">>>>,
                                          field19 |-> {<<FALSE>>},
                                          field20 |->
                                            [
                                              indexedArg49 \in {<<FALSE>>} |->
                                                "value2_OF_MODEL"
                                            ]],
                                        [field17 |-> 3,
                                          field18 |-> <<<<"3">>>>,
                                          field19 |-> {<<TRUE>>},
                                          field20 |->
                                            [
                                              indexedArg50 \in {<<TRUE>>} |->
                                                "value3_OF_MODEL"
                                            ]] })
                              }
                                \union (Head(<<
                                  {[
                                    indexedArg53 \in {<<"value1_OF_MODEL">>} |->
                                      1
                                  ]}, {[
                                    indexedArg54 \in {<<"value2_OF_MODEL">>} |->
                                      2
                                  ]}, {[
                                    indexedArg55 \in {<<"value3_OF_MODEL">>} |->
                                      3
                                  ]}
                                >>)
                                  \intersect (UNION ({ {[
                                      indexedArg56 \in {<<"value1_OF_MODEL">>} |->
                                        1
                                    ]},
                                    {[
                                      indexedArg57 \in {<<"value2_OF_MODEL">>} |->
                                        2
                                    ]},
                                    {[
                                      indexedArg58 \in {<<"value3_OF_MODEL">>} |->
                                        3
                                    ]} }))):
                                CHOOSE bound59 \in CASE FALSE => FALSE
                                    -> LET (*
                                      @type: (() => Seq({ field21: Str }));
                                    *)
                                    LocalOp60 ==
                                      <<
                                        [field21 |-> "1"], [field21 |-> "2"], [field21 |->
                                            "3"]
                                      >>
                                    IN
                                    LET (*
                                      @type: ((Set(<<Seq(Bool)>>)) => Set(Bool));
                                    *)
                                    LocalOp62(parameter61) == { TRUE, FALSE }
                                    IN
                                    { TRUE, FALSE }
                                  [] OTHER
                                    -> CASE FALSE -> { TRUE, FALSE }
                                      [] FALSE -> { TRUE, FALSE }:
                                  (bound59/\ FALSE/\ bound59/\ FALSE))[
                                (label63 ::
                                  <<
                                    [field24 |-> <<"", [field22 |-> FALSE]>>,
                                      field25 |->
                                        <<
                                          <<"value1_OF_MODEL">>, <<
                                            "value2_OF_MODEL"
                                          >>
                                        >>,
                                      field26 |->
                                        <<
                                          [field23 |-> TRUE], [field23 |-> FALSE]
                                        >>]
                                  >>[
                                    1
                                  ][
                                    "field25"
                                  ][
                                    (<<1, 2, 3>> \o <<1, 2, 3>>)[
                                      (CHOOSE bound64 \in { 1, 2, 3 }: FALSE)
                                    ]
                                  ])
                              ])
                              * (Head((label65 ::
                                (Head(<<
                                  <<
                                    [
                                      indexedArg66 \in {"value1_OF_MODEL"} |->
                                        <<1>>
                                    ]
                                  >>, <<
                                    [
                                      indexedArg67 \in {"value2_OF_MODEL"} |->
                                        <<2>>
                                    ]
                                  >>, <<
                                    [
                                      indexedArg68 \in {"value3_OF_MODEL"} |->
                                        <<3>>
                                    ]
                                  >>
                                >>[
                                  1
                                ]))[
                                  (label69 ::
                                    (LET (*
                                      @type: ((MODEL, MODEL, ((<<Set(Bool), Int, Set(Int)>>) => Set(Seq(Bool))), Str) => Str);
                                    *)
                                    LocalOp74(parameter70, parameter71, parameter72(_),
                                    parameter73) ==
                                      parameter73
                                    IN
                                    LET (*
                                      @type: ((Set({ field27: (Bool -> Str), field28: (Int -> MODEL) })) => MODEL);
                                    *)
                                    LocalOp76(parameter75) == "default_OF_MODEL"
                                    IN
                                    "default_OF_MODEL"))
                                ]))
                                % Len((LET (*
                                  @type: (() => { field29: Seq(Int) });
                                *)
                                LocalOp77 ==
                                  [
                                    <<
                                      [field29 |-> <<1>>], [field29 |-> <<2>>], [field29 |->
                                          <<3>>]
                                    >>[
                                      1
                                    ] EXCEPT
                                      !["field29"] =
                                        IF FALSE
                                        THEN <<1, 2, 3>>
                                        ELSE <<1, 2, 3>>
                                  ]
                                IN
                                [field29 |->
                                    LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp78 == "default_OF_MODEL"
                                    IN
                                    <<1, 2, 3>>])[
                                  "field29"
                                ])))
                          ]))[
                            (Len((Append(<<
                              { (FALSE
                                  <=> (CHOOSE bound79 \in { (Head(<<>>)),
                                    (1 % 1 > 1 % 1),
                                    ((LET (*
                                      @type: (() => Seq(Set(<<Bool>>)));
                                    *)
                                    LocalOp80 == <<{<<TRUE>>}>>
                                    IN
                                    LET (*
                                      @type: (({ field30: { field31: <<Str, Str, Int>> }, field32: Set(Set(Str)), field33: { field34: <<MODEL>> } }, <<Str, { field35: (Bool -> Str), field36: Int }>>) => ((<<Str>> -> <<Int, Bool, MODEL, MODEL, Str>>) -> { field37: { field38: Bool }, field39: Seq(Int), field40: Seq(Str) }));
                                    *)
                                    LocalOp83(parameter81, parameter82) ==
                                      [
                                        terminalArg84 \in
                                          {[
                                            indexedArg85 \in {<<"1">>} |->
                                              <<
                                                1, TRUE, "value1_OF_MODEL", "value1_OF_MODEL",
                                                "1"
                                              >>
                                          ]} |->
                                          [field37 |-> [field38 |-> FALSE],
                                            field39 |-> <<1>>,
                                            field40 |-> <<"1">>]
                                      ]
                                    IN
                                    LET (*
                                      @type: ((Int) => Seq(Set(<<Bool>>)));
                                    *)
                                    LocalOp87(parameter86) == <<{<<TRUE>>}>>
                                    IN
                                    <<{<<TRUE>>}>>)
                                      \notin {<<{<<TRUE>>}>>}) }:
                                    1 <= 1)),
                                FALSE,
                                FALSE,
                                FALSE }, { TRUE, FALSE }, { TRUE, FALSE }, { TRUE,
                                FALSE }, { TRUE, FALSE }
                            >>, { TRUE, FALSE }))))
                          ]
                          < 1
                          -> <<
                            <<
                              <<
                                { "1", "2", "3" }, { "1", "2", "3" }, 1, FALSE, [
                                  terminalArg88 \in { "1", "2", "3" } |->
                                    1
                                ], ""
                              >>, [
                                terminalArg89 \in
                                  { [
                                      indexedArg90 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ],
                                    [
                                      indexedArg91 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ],
                                    [
                                      indexedArg92 \in {"3"} |->
                                        "value3_OF_MODEL"
                                    ] } |->
                                  "default_OF_MODEL"
                              ], 1
                            >>
                          >>
                        [] OTHER
                          -> <<
                            <<
                              <<
                                { "1", "2", "3" }, { "1", "2", "3" }, 1, FALSE, [
                                  terminalArg93 \in { "1", "2", "3" } |->
                                    1
                                ], ""
                              >>, [
                                terminalArg94 \in
                                  { [
                                      indexedArg95 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ],
                                    [
                                      indexedArg96 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ],
                                    [
                                      indexedArg97 \in {"3"} |->
                                        "value3_OF_MODEL"
                                    ] } |->
                                  "default_OF_MODEL"
                              ], 1
                            >>
                          >>
                    IN
                    <<
                      <<
                        <<
                          { "1", "2", "3" }, { "1", "2", "3" }, 1, FALSE, [
                            terminalArg98 \in { "1", "2", "3" } |->
                              1
                          ], ""
                        >>, [
                          terminalArg99 \in
                            { [ indexedArg100 \in {"1"} |-> "value1_OF_MODEL" ],
                              [ indexedArg101 \in {"2"} |-> "value2_OF_MODEL" ],
                              [ indexedArg102 \in {"3"} |-> "value3_OF_MODEL" ] } |->
                            "default_OF_MODEL"
                        ], 1
                      >>
                    >>)[
                      1
                    ]
                  ][
                    1
                  ][
                    1
                  ]
                    => FALSE
                    -> FALSE)
              THEN 1
              ELSE 1)
                % 1
                < 1
                -> [field4 |-> 1, field5 |-> <<{ "1", "2", "3" }>>]
              [] FALSE -> [field4 |-> 1, field5 |-> <<{ "1", "2", "3" }>>]
          [] OTHER -> [field4 |-> 1, field5 |-> <<{ "1", "2", "3" }>>]) EXCEPT
          !["field5"] = <<{ "1", "2", "3" }>>
      ][
        "field4"
      ]
        ^ 1
        <= 1
      THEN [field3 |->
          { [field0 |->
                <<<<1, 1, "value1_OF_MODEL", "value1_OF_MODEL", TRUE>>, 1>>,
              field1 |-> TRUE],
            [field0 |->
                <<<<2, 2, "value2_OF_MODEL", "value2_OF_MODEL", FALSE>>, 2>>,
              field1 |-> FALSE],
            [field0 |->
                <<<<3, 3, "value3_OF_MODEL", "value3_OF_MODEL", TRUE>>, 3>>,
              field1 |-> TRUE] }]
      ELSE [field3 |->
          { [field0 |->
                <<<<1, 1, "value1_OF_MODEL", "value1_OF_MODEL", TRUE>>, 1>>,
              field1 |-> TRUE],
            [field0 |->
                <<<<2, 2, "value2_OF_MODEL", "value2_OF_MODEL", FALSE>>, 2>>,
              field1 |-> FALSE],
            [field0 |->
                <<<<3, 3, "value3_OF_MODEL", "value3_OF_MODEL", TRUE>>, 3>>,
              field1 |-> TRUE] }])[
        "field3"
      ]
    /\ var1 = "default_OF_MODEL"
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ "S7"
          \in { (LET (*
              @type: ((Set({ field41: MODEL })) => Bool);
            *)
            LocalOp104(parameter103) ==
              [
                [
                  [ terminalArg187 \in { TRUE, FALSE } |-> FALSE ] EXCEPT
                    ![\E q105 \in {
                      ([
                        [
                          terminalArg177 \in
                            { [field42 |->
                                  [
                                    indexedArg178 \in {1} |->
                                      "value1_OF_MODEL"
                                  ],
                                field43 |-> <<1>>],
                              [field42 |->
                                  [
                                    indexedArg179 \in {2} |->
                                      "value2_OF_MODEL"
                                  ],
                                field43 |-> <<2>>],
                              [field42 |->
                                  [
                                    indexedArg180 \in {3} |->
                                      "value3_OF_MODEL"
                                  ],
                                field43 |-> <<3>>] } |->
                            1
                        ] EXCEPT
                          ![IF [field44 |-> FALSE]["field44"]
                          THEN LET (*
                            @type: (() => { field42: (Int -> MODEL), field43: Seq(Int) });
                          *)
                          LocalOp107 ==
                            (CASE Len((CASE (CHOOSE bound108 \in {
                                  filtered109 \in
                                    { (CASE LET (*
                                          @type: ((Set(Set(Set(Bool)))) => Bool);
                                        *)
                                        LocalOp111(parameter110) ==
                                          Head((IF (CASE <<TRUE>>[1] -> {1}
                                            [] OTHER -> {1} \ {1})
                                            \notin SUBSET DOMAIN <<
                                              [field48 |-> ""]
                                            >>
                                          THEN <<
                                            <<
                                              <<
                                                1, 1, "default_OF_MODEL", mapped106,
                                                FALSE
                                              >>, 1
                                            >>[
                                              1
                                            ][
                                              5
                                            ]
                                          >>
                                          ELSE Tail((Head(<<
                                            [field49 |-> {{1}},
                                              field50 |-> <<TRUE>>]
                                          >>))[
                                            "field50"
                                          ])))
                                            => FALSE
                                        IN
                                        LET (*
                                          @type: (({ field51: (MODEL -> Str), field52: Str }) => Bool);
                                        *)
                                        LocalOp113(parameter112) ==
                                          Append((SubSeq((Tail(<<
                                            [
                                              indexedArg114 \in
                                                {"value1_OF_MODEL"} |->
                                                [field53 |-> "value1_OF_MODEL",
                                                  field54 |-> "1"]
                                            ]
                                          >>)), 0, (CASE Cardinality({1})
                                              >= (CHOOSE bound115 \in {1}: FALSE)
                                              -> LET (*
                                                @type: ((Int, ({ field55: (MODEL -> MODEL) } -> Bool), (<<<<Int>>, <<Int, MODEL>>, <<Str, Bool>>, Str, (Bool -> MODEL), Bool, Set(MODEL), Int>> -> Str)) => Bool);
                                              *)
                                              LocalOp119(parameter116, parameter117,
                                              parameter118) ==
                                                1 >= parameter116
                                              IN
                                              [field56 |-> 1]["field56"]
                                            [] ~(1 >= 1) -> 1
                                            [] \E q120 \in [
                                              terminalArg121 \in
                                                {[
                                                  indexedArg122 \in {"1"} |->
                                                    [
                                                      indexedArg123 \in {1} |->
                                                        TRUE
                                                    ]
                                                ]} |->
                                                {"value1_OF_MODEL"}
                                            ][
                                              [
                                                terminalArg124 \in {"1"} |->
                                                  [
                                                    terminalArg125 \in {1} |->
                                                      FALSE
                                                  ]
                                              ]
                                            ]:
                                              ~FALSE
                                              -> IF <<
                                                <<
                                                  [field57 |-> TRUE,
                                                    field58 |-> TRUE,
                                                    field59 |-> TRUE,
                                                    field60 |->
                                                      "value1_OF_MODEL"]
                                                >>, <<
                                                  {1}, {"value1_OF_MODEL"}, "", <<
                                                    FALSE, ""
                                                  >>
                                                >>, {"1"}, FALSE, 1
                                              >>[
                                                4
                                              ]
                                              THEN IF FALSE THEN 1 ELSE 1
                                              ELSE [field61 |-> 1]["field61"]))),
                                          (IF [field63 |-> "",
                                            field64 |->
                                              [field62 |-> {<<<<<<"1">>>>>>}]][
                                            "field64"
                                          ][
                                            "field62"
                                          ]
                                            \subseteq (LET (*
                                              @type: ((Str, Set(({ field65: Bool } -> <<MODEL, Str, Bool, Bool>>)), Int) => Set(Seq(<<<<Str>>>>)));
                                            *)
                                            LocalOp129(parameter126, parameter127,
                                            parameter128) ==
                                              {<<<<<<"1">>>>>>}
                                            IN
                                            LocalOp129("", {[
                                              indexedArg130 \in
                                                {[field65 |-> TRUE]} |->
                                                <<
                                                  "value1_OF_MODEL", "1", TRUE, TRUE
                                                >>
                                            ]}, 1))
                                          THEN Head([
                                            <<>> EXCEPT
                                              ![<<1>>[1]] =
                                                <<
                                                  [
                                                    terminalArg131 \in
                                                      {"value1_OF_MODEL"} |->
                                                      [field53 |-> var1,
                                                        field54 |-> ""]
                                                  ], <<
                                                    [field66 |->
                                                        "default_OF_MODEL"]
                                                  >>
                                                >>[
                                                  1
                                                ]
                                          ])
                                          ELSE CASE CHOOSE bound132 \in [field67 |->
                                                {TRUE}][
                                              "field67"
                                            ]:
                                              1 < 1
                                              -> (CASE FALSE
                                                  -> <<
                                                    [
                                                      terminalArg133 \in
                                                        {"value1_OF_MODEL"} |->
                                                        [field53 |-> mapped106,
                                                          field54 |-> ""]
                                                    ]
                                                  >>
                                                [] FALSE
                                                  -> <<
                                                    [
                                                      terminalArg134 \in
                                                        {"value1_OF_MODEL"} |->
                                                        [field53 |-> var1,
                                                          field54 |-> ""]
                                                    ]
                                                  >>
                                                [] FALSE
                                                  -> <<
                                                    [
                                                      terminalArg135 \in
                                                        {"value1_OF_MODEL"} |->
                                                        [field53 |->
                                                            "default_OF_MODEL",
                                                          field54 |-> ""]
                                                    ]
                                                  >>
                                                [] FALSE
                                                  -> <<
                                                    [
                                                      terminalArg136 \in
                                                        {"value1_OF_MODEL"} |->
                                                        [field53 |-> mapped106,
                                                          field54 |-> ""]
                                                    ]
                                                  >>
                                                [] OTHER
                                                  -> <<
                                                    [
                                                      terminalArg137 \in
                                                        {"value1_OF_MODEL"} |->
                                                        [field53 |-> var1,
                                                          field54 |-> ""]
                                                    ]
                                                  >>)[
                                                1
                                              ]))
                                            \in {(Head((SubSeq(<<
                                              (Head(<<
                                                <<
                                                  [
                                                    indexedArg138 \in
                                                      {"value1_OF_MODEL"} |->
                                                      [field53 |->
                                                          "value1_OF_MODEL",
                                                        field54 |-> "1"]
                                                  ]
                                                >>
                                              >>))
                                            >>, [
                                              [field68 |-> 1] EXCEPT
                                                !["field68"] = 1
                                            ][
                                              "field68"
                                            ], ((LET (*
                                              @type: (((Seq({ field69: Int }) -> { field70: Str, field71: Int, field72: { field73: MODEL, field74: Bool }, field75: Int }), Bool) => Int);
                                            *)
                                            LocalOp141(parameter139, parameter140) ==
                                              1
                                            IN
                                            Len(<<<<1>>>>)))))))}
                                        IN
                                        ~([field76 |-> "",
                                          field77 |-> {(1 - 1)},
                                          field78 |->
                                            LET (*
                                              @type: ((Bool) => Str);
                                            *)
                                            LocalOp143(parameter142) == "G"
                                            IN
                                            LET (*
                                              @type: ((Str) => <<Str>>);
                                            *)
                                            LocalOp145(parameter144) ==
                                              [
                                                terminalArg146 \in
                                                  {<<"1", {"1"}>>} |->
                                                  <<"">>
                                              ][
                                                <<parameter144, {"1"}>>
                                              ]
                                            IN
                                            LocalOp145("")][
                                          "field76"
                                        ]
                                          \notin [
                                            [
                                              terminalArg147 \in
                                                {{[
                                                  indexedArg148 \in {TRUE} |->
                                                    {1}
                                                ]}} |->
                                                [
                                                  terminalArg149 \in
                                                    {"value1_OF_MODEL"} |->
                                                    [field79 |-> {"1"}]
                                                ]
                                            ] EXCEPT
                                              ![{[
                                                indexedArg150 \in {TRUE} |->
                                                  {1}
                                              ]}] =
                                                [
                                                  terminalArg151 \in
                                                    {"value1_OF_MODEL"} |->
                                                    [field79 |-> {"1"}]
                                                ]
                                          ][
                                            {[
                                              terminalArg152 \in {TRUE} |->
                                                {1}
                                            ]}
                                          ][
                                            var1
                                          ][
                                            "field79"
                                          ])
                                          -> (-3)
                                            \div ((IF CASE \E q153 \in (Head(<<
                                                [
                                                  indexedArg154 \in
                                                    {[field80 |->
                                                        <<
                                                          <<1>>, [
                                                            indexedArg155 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ], 1
                                                        >>,
                                                      field81 |->
                                                        <<
                                                          [
                                                            indexedArg156 \in
                                                              {"value1_OF_MODEL"} |->
                                                              "1"
                                                          ]
                                                        >>,
                                                      field82 |-> "1",
                                                      field83 |-> {TRUE}]} |->
                                                    {[
                                                      indexedArg157 \in {TRUE} |->
                                                        "1"
                                                    ]}
                                                ]
                                              >>))[
                                                (CASE FALSE
                                                    -> [field80 |->
                                                        <<
                                                          <<1>>, [
                                                            terminalArg158 \in
                                                              {TRUE} |->
                                                              ""
                                                          ], 1
                                                        >>,
                                                      field81 |->
                                                        <<
                                                          [
                                                            terminalArg159 \in
                                                              {"value1_OF_MODEL"} |->
                                                              ""
                                                          ]
                                                        >>,
                                                      field82 |-> "",
                                                      field83 |-> {TRUE}])
                                              ]:
                                                TRUE
                                                -> IsFiniteSet({[field84 |->
                                                    [field85 |-> FALSE,
                                                      field86 |-> FALSE,
                                                      field87 |->
                                                        [field88 |-> 1,
                                                          field89 |-> 1,
                                                          field90 |-> 1,
                                                          field91 |-> 1],
                                                      field92 |-> <<FALSE>>]]})
                                              [] OTHER -> FALSE
                                            THEN 1
                                            ELSE 1)
                                              * 1)
                                        [] OTHER -> 1),
                                      1,
                                      1,
                                      1,
                                      1,
                                      1 }:
                                    FALSE
                                }:
                                  FALSE)
                                  <= 1
                                  -> [field46 |-> <<TRUE, FALSE>>,
                                    field47 |->
                                      <<
                                        [field45 |-> "value1_OF_MODEL"], [field45 |->
                                            "value2_OF_MODEL"]
                                      >>])[
                                "field46"
                              ])
                                \div 1
                                >= 1
                                -> <<
                                  [field42 |->
                                      [
                                        indexedArg160 \in {1} |->
                                          "value1_OF_MODEL"
                                      ],
                                    field43 |-> <<1>>], [field42 |->
                                      [
                                        indexedArg161 \in {2} |->
                                          "value2_OF_MODEL"
                                      ],
                                    field43 |-> <<2>>], [field42 |->
                                      [
                                        indexedArg162 \in {3} |->
                                          "value3_OF_MODEL"
                                      ],
                                    field43 |-> <<3>>]
                                >>
                              [] FALSE
                                -> <<
                                  [field42 |->
                                      [
                                        indexedArg163 \in {1} |->
                                          "value1_OF_MODEL"
                                      ],
                                    field43 |-> <<1>>], [field42 |->
                                      [
                                        indexedArg164 \in {2} |->
                                          "value2_OF_MODEL"
                                      ],
                                    field43 |-> <<2>>], [field42 |->
                                      [
                                        indexedArg165 \in {3} |->
                                          "value3_OF_MODEL"
                                      ],
                                    field43 |-> <<3>>]
                                >>
                              [] FALSE
                                -> <<
                                  [field42 |->
                                      [
                                        indexedArg166 \in {1} |->
                                          "value1_OF_MODEL"
                                      ],
                                    field43 |-> <<1>>], [field42 |->
                                      [
                                        indexedArg167 \in {2} |->
                                          "value2_OF_MODEL"
                                      ],
                                    field43 |-> <<2>>], [field42 |->
                                      [
                                        indexedArg168 \in {3} |->
                                          "value3_OF_MODEL"
                                      ],
                                    field43 |-> <<3>>]
                                >>
                              [] FALSE
                                -> <<
                                  [field42 |->
                                      [
                                        indexedArg169 \in {1} |->
                                          "value1_OF_MODEL"
                                      ],
                                    field43 |-> <<1>>], [field42 |->
                                      [
                                        indexedArg170 \in {2} |->
                                          "value2_OF_MODEL"
                                      ],
                                    field43 |-> <<2>>], [field42 |->
                                      [
                                        indexedArg171 \in {3} |->
                                          "value3_OF_MODEL"
                                      ],
                                    field43 |-> <<3>>]
                                >>
                              [] OTHER
                                -> <<
                                  [field42 |->
                                      [
                                        indexedArg172 \in {1} |->
                                          "value1_OF_MODEL"
                                      ],
                                    field43 |-> <<1>>], [field42 |->
                                      [
                                        indexedArg173 \in {2} |->
                                          "value2_OF_MODEL"
                                      ],
                                    field43 |-> <<2>>], [field42 |->
                                      [
                                        indexedArg174 \in {3} |->
                                          "value3_OF_MODEL"
                                      ],
                                    field43 |-> <<3>>]
                                >>)[
                              1
                            ]
                          IN
                          [field42 |->
                              [
                                terminalArg175 \in { 1, 2, 3 } |->
                                  "default_OF_MODEL"
                              ],
                            field43 |-> <<1, 2, 3>>]
                          ELSE [field42 |->
                              [ terminalArg176 \in { 1, 2, 3 } |-> mapped106 ],
                            field43 |-> <<1, 2, 3>>]] =
                            1
                      ]):
                        mapped106 \in {}
                    }
                      \intersect { [
                          indexedArg181 \in
                            {[field42 |->
                                [ indexedArg182 \in {1} |-> "value1_OF_MODEL" ],
                              field43 |-> <<1>>]} |->
                            1
                        ],
                        [
                          indexedArg183 \in
                            {[field42 |->
                                [ indexedArg184 \in {2} |-> "value2_OF_MODEL" ],
                              field43 |-> <<2>>]} |->
                            2
                        ],
                        [
                          indexedArg185 \in
                            {[field42 |->
                                [ indexedArg186 \in {3} |-> "value3_OF_MODEL" ],
                              field43 |-> <<3>>]} |->
                            3
                        ] }:
                      FALSE] =
                      FALSE
                ] EXCEPT
                  ![FALSE] = FALSE
              ]
                \notin { [ indexedArg188 \in {TRUE} |-> TRUE ],
                  [ indexedArg189 \in {FALSE} |-> FALSE ] }
            IN
            LET (*
              @type: ((Bool, Set(MODEL)) => Str);
            *)
            LocalOp192(parameter190, parameter191) == ""
            IN
            ""),
            "",
            "",
            "",
            "",
            "" }
        /\ var0'
          \in Head(<<
            {[field0 |->
                <<<<1, 1, "value1_OF_MODEL", "value1_OF_MODEL", TRUE>>, 1>>,
              field1 |-> TRUE]}, {[field0 |->
                <<<<2, 2, "value2_OF_MODEL", "value2_OF_MODEL", FALSE>>, 2>>,
              field1 |-> FALSE]}, {[field0 |->
                <<<<3, 3, "value3_OF_MODEL", "value3_OF_MODEL", TRUE>>, 3>>,
              field1 |-> TRUE]}
          >>)
        /\ UNCHANGED var1
        /\ step' = step + 1
        /\ FALSE
        /\ FALSE
        /\ FALSE
        /\ FALSE
        /\ FALSE
        /\ FALSE))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == step <= step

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
