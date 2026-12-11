------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(({ field0: Int } -> MODEL));
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((MODEL) => Bool);
*)
Op2(parameter1) ==
  ([
    [field1 |-> 1, field2 |-> "", field3 |-> { 1, 2, 3 }] EXCEPT
      !["field3"] = Int
  ][
    "field1"
  ]
    + (LET (*
      @type: ((MODEL, ((({ field4: Str, field5: Int, field6: Int } -> Set(Bool))) => <<Seq(Bool), Str>>)) => <<<<MODEL>>, Set(Set(Bool))>>);
    *)
    LocalOp5(parameter3, parameter4(_)) ==
      label6 ::
        (CASE (Head((CHOOSE bound7 \in { (LET (*
              @type: (() => (Seq(Seq(Bool)) -> Seq(<<Seq(Bool), { field7: Seq((MODEL -> Int)), field8: Seq((Int -> Bool)) }>>)));
            *)
            LocalOp8 ==
              Head((Head((Head((IF TRUE
              THEN Head(<<
                [
                  terminalArg9 \in { "1", "2" } |->
                    <<
                      <<
                        TRUE, <<
                          <<
                            [
                              indexedArg10 \in {<<<<TRUE>>>>} |->
                                <<
                                  <<
                                    <<TRUE>>, [field7 |->
                                        <<
                                          [
                                            indexedArg11 \in {"value1_OF_MODEL"} |->
                                              1
                                          ]
                                        >>,
                                      field8 |->
                                        <<[ indexedArg12 \in {1} |-> TRUE ]>>]
                                  >>
                                >>
                            ]
                          >>
                        >>
                      >>
                    >>
                ], (Head(<<
                  (CASE parameter3 \in {"value1_OF_MODEL"}
                      -> <<
                        [field9 |->
                            [
                              terminalArg13 \in {"1"} |->
                                <<
                                  <<
                                    TRUE, <<
                                      <<
                                        [
                                          indexedArg14 \in {<<<<TRUE>>>>} |->
                                            <<
                                              <<
                                                <<TRUE>>, [field7 |->
                                                    <<
                                                      [
                                                        indexedArg15 \in
                                                          {"value1_OF_MODEL"} |->
                                                          1
                                                      ]
                                                    >>,
                                                  field8 |->
                                                    <<
                                                      [
                                                        indexedArg16 \in {1} |->
                                                          TRUE
                                                      ]
                                                    >>]
                                              >>
                                            >>
                                        ]
                                      >>
                                    >>
                                  >>
                                >>
                            ]]
                      >>[
                        1
                      ]
                    [] OTHER
                      -> IF FALSE
                      THEN [field9 |->
                          [
                            terminalArg17 \in {"1"} |->
                              <<
                                <<
                                  TRUE, <<
                                    <<
                                      [
                                        indexedArg18 \in {<<<<TRUE>>>>} |->
                                          <<
                                            <<
                                              <<TRUE>>, [field7 |->
                                                  <<
                                                    [
                                                      indexedArg19 \in
                                                        {"value1_OF_MODEL"} |->
                                                        1
                                                    ]
                                                  >>,
                                                field8 |->
                                                  <<
                                                    [
                                                      indexedArg20 \in {1} |->
                                                        TRUE
                                                    ]
                                                  >>]
                                            >>
                                          >>
                                      ]
                                    >>
                                  >>
                                >>
                              >>
                          ]]
                      ELSE [field9 |->
                          [
                            terminalArg21 \in {"1"} |->
                              <<
                                <<
                                  TRUE, <<
                                    <<
                                      [
                                        indexedArg22 \in {<<<<TRUE>>>>} |->
                                          <<
                                            <<
                                              <<TRUE>>, [field7 |->
                                                  <<
                                                    [
                                                      indexedArg23 \in
                                                        {"value1_OF_MODEL"} |->
                                                        1
                                                    ]
                                                  >>,
                                                field8 |->
                                                  <<
                                                    [
                                                      indexedArg24 \in {1} |->
                                                        TRUE
                                                    ]
                                                  >>]
                                            >>
                                          >>
                                      ]
                                    >>
                                  >>
                                >>
                              >>
                          ]])[
                    "field9"
                  ], (IF IsFiniteSet({parameter1})
                  THEN label25 ::
                    <<
                      [
                        terminalArg26 \in {"1"} |->
                          <<
                            <<
                              TRUE, <<
                                <<
                                  [
                                    indexedArg27 \in {<<<<TRUE>>>>} |->
                                      <<
                                        <<
                                          <<TRUE>>, [field7 |->
                                              <<
                                                [
                                                  indexedArg28 \in
                                                    {"value1_OF_MODEL"} |->
                                                    1
                                                ]
                                              >>,
                                            field8 |->
                                              <<
                                                [
                                                  indexedArg29 \in {1} |->
                                                    TRUE
                                                ]
                                              >>]
                                        >>
                                      >>
                                  ]
                                >>
                              >>
                            >>
                          >>
                      ]
                    >>[
                      1
                    ]
                  ELSE [
                    terminalArg30 \in {"1"} |->
                      [field10 |->
                          [
                            terminalArg31 \in {"1"} |->
                              <<
                                <<
                                  TRUE, <<
                                    <<
                                      [
                                        indexedArg32 \in {<<<<TRUE>>>>} |->
                                          <<
                                            <<
                                              <<TRUE>>, [field7 |->
                                                  <<
                                                    [
                                                      indexedArg33 \in
                                                        {"value1_OF_MODEL"} |->
                                                        1
                                                    ]
                                                  >>,
                                                field8 |->
                                                  <<
                                                    [
                                                      indexedArg34 \in {1} |->
                                                        TRUE
                                                    ]
                                                  >>]
                                            >>
                                          >>
                                      ]
                                    >>
                                  >>
                                >>
                              >>
                          ],
                        field11 |-> FALSE]
                  ][
                    ""
                  ][
                    "field10"
                  ])
                >>)), (CASE IF FALSE
                  THEN FALSE /= ((FALSE) \notin BOOLEAN)
                  ELSE FALSE
                    -> [
                      terminalArg35 \in { "1", "2" } |->
                        <<
                          <<
                            TRUE, <<
                              <<
                                [
                                  indexedArg36 \in {<<<<TRUE>>>>} |->
                                    <<
                                      <<
                                        <<TRUE>>, [field7 |->
                                            <<
                                              [
                                                indexedArg37 \in
                                                  {"value1_OF_MODEL"} |->
                                                  1
                                              ]
                                            >>,
                                          field8 |->
                                            <<
                                              [ indexedArg38 \in {1} |-> TRUE ]
                                            >>]
                                      >>
                                    >>
                                ]
                              >>
                            >>
                          >>
                        >>
                    ]), [
                  terminalArg39 \in { "1", "2" } |->
                    <<
                      <<
                        TRUE, <<
                          <<
                            [
                              indexedArg40 \in {<<<<TRUE>>>>} |->
                                <<
                                  <<
                                    <<TRUE>>, [field7 |->
                                        <<
                                          [
                                            indexedArg41 \in {"value1_OF_MODEL"} |->
                                              1
                                          ]
                                        >>,
                                      field8 |->
                                        <<[ indexedArg42 \in {1} |-> TRUE ]>>]
                                  >>
                                >>
                            ]
                          >>
                        >>
                      >>
                    >>
                ]
              >>)
              ELSE [
                terminalArg43 \in { "1", "2", "3" } |->
                  <<
                    <<
                      TRUE, <<
                        <<
                          [
                            indexedArg44 \in {<<<<TRUE>>>>} |->
                              <<
                                <<
                                  <<TRUE>>, [field7 |->
                                      <<
                                        [
                                          indexedArg45 \in {"value1_OF_MODEL"} |->
                                            1
                                        ]
                                      >>,
                                    field8 |->
                                      <<[ indexedArg46 \in {1} |-> TRUE ]>>]
                                >>
                              >>
                          ]
                        >>
                      >>
                    >>, <<
                      FALSE, <<
                        <<
                          [
                            indexedArg47 \in {<<<<FALSE>>>>} |->
                              <<
                                <<
                                  <<FALSE>>, [field7 |->
                                      <<
                                        [
                                          indexedArg48 \in {"value2_OF_MODEL"} |->
                                            2
                                        ]
                                      >>,
                                    field8 |->
                                      <<[ indexedArg49 \in {2} |-> FALSE ]>>]
                                >>
                              >>
                          ]
                        >>
                      >>
                    >>, <<
                      TRUE, <<
                        <<
                          [
                            indexedArg50 \in {<<<<TRUE>>>>} |->
                              <<
                                <<
                                  <<TRUE>>, [field7 |->
                                      <<
                                        [
                                          indexedArg51 \in {"value3_OF_MODEL"} |->
                                            3
                                        ]
                                      >>,
                                    field8 |->
                                      <<[ indexedArg52 \in {3} |-> TRUE ]>>]
                                >>
                              >>
                          ]
                        >>
                      >>
                    >>
                  >>
              ])[
                ""
              ]))[
                2
              ])))
            IN
            [
              terminalArg53 \in { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                <<
                  <<
                    <<TRUE>>, [field7 |->
                        <<[ indexedArg54 \in {"value1_OF_MODEL"} |-> 1 ]>>,
                      field8 |-> <<[ indexedArg55 \in {1} |-> TRUE ]>>]
                  >>, <<
                    <<FALSE>>, [field7 |->
                        <<[ indexedArg56 \in {"value2_OF_MODEL"} |-> 2 ]>>,
                      field8 |-> <<[ indexedArg57 \in {2} |-> FALSE ]>>]
                  >>, <<
                    <<TRUE>>, [field7 |->
                        <<[ indexedArg58 \in {"value3_OF_MODEL"} |-> 3 ]>>,
                      field8 |-> <<[ indexedArg59 \in {3} |-> TRUE ]>>]
                  >>
                >>
            ])[
              <<<<TRUE>>, <<FALSE>>>>
            ][
              1
            ][
              2
            ],
            [field7 |->
                <<
                  [ indexedArg60 \in {"value1_OF_MODEL"} |-> 1 ], [
                    indexedArg61 \in {"value2_OF_MODEL"} |->
                      2
                  ], [ indexedArg62 \in {"value3_OF_MODEL"} |-> 3 ]
                >>,
              field8 |->
                <<
                  [ indexedArg63 \in {1} |-> TRUE ], [
                    indexedArg64 \in {2} |->
                      FALSE
                  ], [ indexedArg65 \in {3} |-> TRUE ]
                >>],
            [field7 |->
                <<
                  [ indexedArg66 \in {"value1_OF_MODEL"} |-> 1 ], [
                    indexedArg67 \in {"value2_OF_MODEL"} |->
                      2
                  ], [ indexedArg68 \in {"value3_OF_MODEL"} |-> 3 ]
                >>,
              field8 |->
                <<
                  [ indexedArg69 \in {1} |-> TRUE ], [
                    indexedArg70 \in {2} |->
                      FALSE
                  ], [ indexedArg71 \in {3} |-> TRUE ]
                >>],
            [field7 |->
                <<
                  [ indexedArg72 \in {"value1_OF_MODEL"} |-> 1 ], [
                    indexedArg73 \in {"value2_OF_MODEL"} |->
                      2
                  ], [ indexedArg74 \in {"value3_OF_MODEL"} |-> 3 ]
                >>,
              field8 |->
                <<
                  [ indexedArg75 \in {1} |-> TRUE ], [
                    indexedArg76 \in {2} |->
                      FALSE
                  ], [ indexedArg77 \in {3} |-> TRUE ]
                >>],
            [field7 |->
                <<
                  [ indexedArg78 \in {"value1_OF_MODEL"} |-> 1 ], [
                    indexedArg79 \in {"value2_OF_MODEL"} |->
                      2
                  ], [ indexedArg80 \in {"value3_OF_MODEL"} |-> 3 ]
                >>,
              field8 |->
                <<
                  [ indexedArg81 \in {1} |-> TRUE ], [
                    indexedArg82 \in {2} |->
                      FALSE
                  ], [ indexedArg83 \in {3} |-> TRUE ]
                >>],
            [field7 |->
                <<
                  [ indexedArg84 \in {"value1_OF_MODEL"} |-> 1 ], [
                    indexedArg85 \in {"value2_OF_MODEL"} |->
                      2
                  ], [ indexedArg86 \in {"value3_OF_MODEL"} |-> 3 ]
                >>,
              field8 |->
                <<
                  [ indexedArg87 \in {1} |-> TRUE ], [
                    indexedArg88 \in {2} |->
                      FALSE
                  ], [ indexedArg89 \in {3} |-> TRUE ]
                >>] }:
            FALSE)[
            "field8"
          ]))[
            1
          ]
            -> <<<<"default_OF_MODEL">>, { {TRUE}, {FALSE} }>>)
    IN
    <<
      <<
        <<"value1_OF_MODEL", 1>>, <<"value2_OF_MODEL", 2>>, <<
          "value3_OF_MODEL", 3
        >>
      >>
    >>)[
      1
    ][
      1
    ][
      2
    ]
      \div 1)
    - 1
    >= 1

(*
  @type: ((<<{ field30: Bool, field31: Int, field32: MODEL }, { field33: { field34: Int }, field35: { field36: Str } }, Seq({ field37: Str, field38: Str })>>) => Bool);
*)
Act136(actionArg135) ==
  var0'
    = (CASE <<
        (<<
          [field39 |-> 1,
            field40 |-> TRUE,
            field41 |-> <<1>>,
            field42 |-> {"value1_OF_MODEL"}], [field39 |-> 2,
            field40 |-> FALSE,
            field41 |-> <<2>>,
            field42 |-> {"value2_OF_MODEL"}], [field39 |-> 3,
            field40 |-> TRUE,
            field41 |-> <<3>>,
            field42 |-> {"value3_OF_MODEL"}]
        >>
          \notin { (IF Head((Head((IF [field0 |-> 1]["field0"]
              <= (CASE (LET (*
                  @type: (() => ({ field43: <<Int, Bool, Str, Bool, MODEL, Str>>, field44: MODEL, field45: <<Int>>, field46: { field47: Str } } -> Int));
                *)
                LocalOp137 ==
                  [
                    [
                      terminalArg160 \in
                        { [field43 |->
                              <<1, TRUE, "1", TRUE, "value1_OF_MODEL", "1">>,
                            field44 |-> "value1_OF_MODEL",
                            field45 |-> <<1>>,
                            field46 |-> [field47 |-> "1"]],
                          [field43 |->
                              <<2, FALSE, "2", FALSE, "value2_OF_MODEL", "2">>,
                            field44 |-> "value2_OF_MODEL",
                            field45 |-> <<2>>,
                            field46 |-> [field47 |-> "2"]],
                          [field43 |->
                              <<3, TRUE, "3", TRUE, "value3_OF_MODEL", "3">>,
                            field44 |-> "value3_OF_MODEL",
                            field45 |-> <<3>>,
                            field46 |-> [field47 |-> "3"]] } |->
                        1
                    ] EXCEPT
                      ![<<
                        (LET (*
                          @type: (() => Set(MODEL));
                        *)
                        LocalOp138 ==
                          { (LET (*
                              @type: (({ field51: Bool }, Str, MODEL) => MODEL);
                            *)
                            LocalOp142(parameter139, parameter140, parameter141) ==
                              (SubSeq((Head((CHOOSE bound143 \in LET (*
                                @type: (() => { field52: Int });
                              *)
                              LocalOp144 ==
                                [
                                  (label145 ::
                                    (CASE CHOOSE bound146 \in LET (*
                                        @type: (((Bool -> { field53: <<Str, MODEL, Bool, Bool>>, field54: MODEL })) => Str);
                                      *)
                                      LocalOp148(parameter147) == parameter140
                                      IN
                                      {TRUE}:
                                        <<TRUE>>[1]
                                        -> Head([
                                          terminalArg149 \in {<<1>>} |->
                                            <<[field52 |-> 1]>>
                                        ][
                                          <<1>>
                                        ]))) EXCEPT
                                    !["field52"] =
                                      Head((<<<<1>>, 1>>[1] \o Append(<<1>>, 1)))
                                        * (LET (*
                                          @type: (() => <<(Set(Str) -> MODEL)>>);
                                        *)
                                        LocalOp150 ==
                                          Head(<<
                                            <<
                                              [
                                                indexedArg151 \in {{"1"}} |->
                                                  "value1_OF_MODEL"
                                              ]
                                            >>
                                          >>)
                                        IN
                                        Len((Append(<<1>>, 1))))
                                ]
                              IN
                              [
                                [field55 |->
                                    LET (*
                                      @type: ((Set(MODEL)) => { field58: <<Int, <<Str>>, Int, (Bool -> Int)>>, field59: Seq((Bool -> Int)), field60: (Int -> Set(MODEL)), field61: Str, field62: Seq(Seq(Int)), field63: Str });
                                    *)
                                    LocalOp153(parameter152) ==
                                      [field58 |->
                                          <<
                                            1, <<"">>, 1, [
                                              terminalArg154 \in {TRUE} |->
                                                1
                                            ]
                                          >>,
                                        field59 |->
                                          <<[ indexedArg155 \in {TRUE} |-> 1 ]>>,
                                        field60 |->
                                          [
                                            terminalArg156 \in {1} |->
                                              parameter152
                                          ],
                                        field61 |-> parameter140,
                                        field62 |-> <<<<1>>>>,
                                        field63 |-> ""]
                                    IN
                                    LET (*
                                      @type: ((((Int) => MODEL)) => <<Set(Seq(Seq(MODEL)))>>);
                                    *)
                                    LocalOp158(parameter157(_)) ==
                                      <<{<<<<"value1_OF_MODEL">>>>}>>
                                    IN
                                    <<{<<<<"value1_OF_MODEL">>>>}>>,
                                  field56 |-> FALSE,
                                  field57 |-> FALSE] EXCEPT
                                  !["field56"] = FALSE
                              ][
                                "field55"
                              ][
                                1
                              ]:
                                FALSE))), 1, 1))[
                                1
                              ]
                            IN
                            "default_OF_MODEL"),
                            "default_OF_MODEL",
                            "default_OF_MODEL" }
                        IN
                        <<"default_OF_MODEL", <<1, 2, 3>>>>)[
                          2
                        ], "default_OF_MODEL", [field48 |->
                            [ terminalArg159 \in { "1", "2", "3" } |-> 1 ],
                          field49 |-> <<TRUE, FALSE>>,
                          field50 |-> 1], [field43 |->
                            <<1, FALSE, "", FALSE, "default_OF_MODEL", "">>,
                          field44 |-> "default_OF_MODEL",
                          field45 |-> <<1>>,
                          field46 |-> [field47 |-> ""]], FALSE, { 1, 2, 3 }
                      >>[
                        4
                      ]] =
                        1
                  ]
                IN
                Op2("default_OF_MODEL"))
                  -> 1)
            THEN <<<<TRUE>>, <<FALSE>>>>
            ELSE <<<<TRUE>>, <<FALSE>>>>))))
            THEN <<
              [field39 |-> 1,
                field40 |-> TRUE,
                field41 |-> <<1>>,
                field42 |-> {"value1_OF_MODEL"}], [field39 |-> 2,
                field40 |-> FALSE,
                field41 |-> <<2>>,
                field42 |-> {"value2_OF_MODEL"}], [field39 |-> 3,
                field40 |-> TRUE,
                field41 |-> <<3>>,
                field42 |-> {"value3_OF_MODEL"}]
            >>
            ELSE <<
              [field39 |-> 1,
                field40 |-> TRUE,
                field41 |-> <<1>>,
                field42 |-> {"value1_OF_MODEL"}], [field39 |-> 2,
                field40 |-> FALSE,
                field41 |-> <<2>>,
                field42 |-> {"value2_OF_MODEL"}], [field39 |-> 3,
                field40 |-> TRUE,
                field41 |-> <<3>>,
                field42 |-> {"value3_OF_MODEL"}]
            >>),
            <<
              [field39 |-> 1,
                field40 |-> TRUE,
                field41 |-> <<1>>,
                field42 |-> {"value1_OF_MODEL"}], [field39 |-> 2,
                field40 |-> FALSE,
                field41 |-> <<2>>,
                field42 |-> {"value2_OF_MODEL"}], [field39 |-> 3,
                field40 |-> TRUE,
                field41 |-> <<3>>,
                field42 |-> {"value3_OF_MODEL"}]
            >>,
            <<
              [field39 |-> 1,
                field40 |-> TRUE,
                field41 |-> <<1>>,
                field42 |-> {"value1_OF_MODEL"}], [field39 |-> 2,
                field40 |-> FALSE,
                field41 |-> <<2>>,
                field42 |-> {"value2_OF_MODEL"}], [field39 |-> 3,
                field40 |-> TRUE,
                field41 |-> <<3>>,
                field42 |-> {"value3_OF_MODEL"}]
            >>,
            <<
              [field39 |-> 1,
                field40 |-> TRUE,
                field41 |-> <<1>>,
                field42 |-> {"value1_OF_MODEL"}], [field39 |-> 2,
                field40 |-> FALSE,
                field41 |-> <<2>>,
                field42 |-> {"value2_OF_MODEL"}], [field39 |-> 3,
                field40 |-> TRUE,
                field41 |-> <<3>>,
                field42 |-> {"value3_OF_MODEL"}]
            >> }
            \ { <<
                [field39 |-> 1,
                  field40 |-> TRUE,
                  field41 |-> <<1>>,
                  field42 |-> {"value1_OF_MODEL"}]
              >>,
              <<
                [field39 |-> 2,
                  field40 |-> FALSE,
                  field41 |-> <<2>>,
                  field42 |-> {"value2_OF_MODEL"}]
              >>,
              <<
                [field39 |-> 3,
                  field40 |-> TRUE,
                  field41 |-> <<3>>,
                  field42 |-> {"value3_OF_MODEL"}]
              >> }), FALSE, FALSE, FALSE, FALSE
      >>[
        1
      ]
        -> var0)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (CASE Op2((LET (*
          @type: (() => Set(MODEL));
        *)
        LocalOp161 ==
          { (Head((label162 :: <<"value1_OF_MODEL", "value2_OF_MODEL">>))),
            "model163_OF_MODEL",
            (CHOOSE bound164 \in {}:
              -2
                <= (-((label165(bound164) ::
                  (LET (*
                    @type: (() => Seq((MODEL -> Str)));
                  *)
                  LocalOp166 ==
                    Tail([
                      (label167 ::
                        [
                          arg168 \in
                            DOMAIN ([
                              terminalArg169 \in { TRUE, FALSE } |->
                                { TRUE, FALSE }
                            ]) |->
                            [
                              [
                                terminalArg170 \in { <<"1">>, <<"2">>, <<"3">> } |->
                                  <<
                                    <<"default_OF_MODEL">>, <<
                                      [
                                        indexedArg171 \in {"value1_OF_MODEL"} |->
                                          "1"
                                      ], [
                                        indexedArg172 \in {"value2_OF_MODEL"} |->
                                          "2"
                                      ], [
                                        indexedArg173 \in {"value3_OF_MODEL"} |->
                                          "3"
                                      ]
                                    >>, 1
                                  >>
                              ][
                                [
                                  arg174 \in
                                    CHOOSE bound175 \in {{(<<<<1>>>>[1][1]
                                      > [field71 |-> <<1, 2, 3>>]["field71"][
                                        (label176(arg168) :: 1)
                                      ])}}
                                      \ { (UNION {(Head((Append(<<{TRUE}>>, {TRUE}))))}),
                                        {arg168},
                                        {(Head([field72 |-> <<TRUE>>]["field72"]))},
                                        {(Head((IF FALSE
                                        THEN <<TRUE>>
                                        ELSE <<TRUE>>))
                                          <=> ~([field73 |-> arg168]["field73"]))},
                                        {(label177(arg168) :: arg168)},
                                        (CASE <<
                                            {"value1_OF_MODEL"}, "default_OF_MODEL",
                                            [
                                              terminalArg178 \in
                                                {<<"value1_OF_MODEL">>} |->
                                                FALSE
                                            ]
                                          >>[
                                            1
                                          ]
                                            \notin {{"value1_OF_MODEL"}}
                                            -> <<{TRUE}>>)[
                                          1
                                        ],
                                        {TRUE} }:
                                      arg168 |->
                                    <<"1", "2", "3">>
                                ][
                                  FALSE
                                ]
                              ] EXCEPT
                                ![1] = <<"default_OF_MODEL">>
                            ]
                        ]) EXCEPT
                        ![FALSE] =
                          <<
                            <<"default_OF_MODEL">>, <<
                              [ indexedArg179 \in {"value1_OF_MODEL"} |-> "1" ],
                              [ indexedArg180 \in {"value2_OF_MODEL"} |-> "2" ],
                              [ indexedArg181 \in {"value3_OF_MODEL"} |-> "3" ]
                            >>, 1
                          >>
                    ][
                      FALSE
                    ][
                      2
                    ])
                  IN
                  [field69 |-> 1,
                    field70 |->
                      [field65 |->
                          [
                            terminalArg182 \in
                              { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                              1
                          ],
                        field66 |-> [field67 |-> "default_OF_MODEL"],
                        field68 |-> <<TRUE, FALSE>>]]))[
                  "field69"
                ]
                  ^ 1))
                  * 1
                <=> FALSE)[
              1
            ],
            "default_OF_MODEL",
            "default_OF_MODEL",
            "default_OF_MODEL" }
        IN
        [field64 |-> "default_OF_MODEL"])[
          "field64"
        ])
          -> { {[ indexedArg183 \in {[field0 |-> 1]} |-> "value1_OF_MODEL" ]},
            {[ indexedArg184 \in {[field0 |-> 2]} |-> "value2_OF_MODEL" ]},
            {[ indexedArg185 \in {[field0 |-> 3]} |-> "value3_OF_MODEL" ]} })
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam186 \in { (CHOOSE bound187 \in {
          ([field74 |-> "",
            field75 |->
              <<
                <<1>>, mapped189, "default_OF_MODEL", [
                  terminalArg266 \in { TRUE, FALSE } |->
                    1
                ], ""
              >>,
            field76 |-> <<{<<"1">>}, {<<"2">>}, {<<"3">>}>>,
            field77 |->
              [ terminalArg267 \in { {"1"}, {"2"}, {"3"} } |-> mapped189 ]]):
            mapped188 \in {},
            mapped189 \in
              {(CASE Op2((Head((label190 ::
                  (IF CHOOSE bound191 \in Head((CHOOSE bound192 \in UNION ({
                    filtered193 \in
                      { {},
                        (CASE IF label194 ::
                            ([
                              terminalArg195 \in { "1", "2", "3" } |->
                                [
                                  terminalArg196 \in
                                    { [field80 |-> "value1_OF_MODEL",
                                        field81 |-> "1"],
                                      [field80 |-> "value2_OF_MODEL",
                                        field81 |-> "2"] } |->
                                    [field82 |-> FALSE]
                                ]
                            ]
                              \in { (label197 ::
                                  [
                                    terminalArg198 \in {"1"} |->
                                      [
                                        terminalArg199 \in
                                          {[field80 |-> "value1_OF_MODEL",
                                            field81 |-> "1"]} |->
                                          [field82 |-> FALSE]
                                      ]
                                  ]),
                                (IF ((CHOOSE bound200 \in {<<1>>}:
                                    FALSE \notin {TRUE})[
                                    1
                                  ]
                                    < [
                                      [
                                        arg201 \in
                                          {<<
                                            "1", [field83 |-> 1], [
                                              indexedArg202 \in {TRUE} |->
                                                {"value1_OF_MODEL"}
                                            ]
                                          >>} |->
                                          1
                                      ] EXCEPT
                                        ![CASE FALSE
                                            -> <<
                                              "", [field83 |-> 1], [
                                                terminalArg203 \in {TRUE} |->
                                                  {"value1_OF_MODEL"}
                                              ]
                                            >>
                                          [] FALSE
                                            -> <<
                                              "", [field83 |-> 1], [
                                                terminalArg204 \in {TRUE} |->
                                                  {"value1_OF_MODEL"}
                                              ]
                                            >>] =
                                          1 % 1
                                    ][
                                      (label205 ::
                                        <<
                                          "", [field83 |-> 1], [
                                            terminalArg206 \in {TRUE} |->
                                              {"value1_OF_MODEL"}
                                          ]
                                        >>)
                                    ]
                                    => (CASE Head(<<TRUE>>)
                                        -> [field86 |->
                                            <<
                                              [field84 |-> 1,
                                                field85 |-> <<FALSE>>], FALSE
                                            >>])[
                                      "field86"
                                    ][
                                      2
                                    ])
                                  \/ (label207 ::
                                    ((CASE 1 * 1 < 1 - 1
                                          -> (LET (*
                                            @type: (() => Seq({ field87: Bool, field88: { field89: MODEL, field90: Bool }, field91: (Str -> Str) }));
                                          *)
                                          LocalOp208 ==
                                            <<
                                              [field87 |-> TRUE,
                                                field88 |->
                                                  [field89 |-> "value1_OF_MODEL",
                                                    field90 |-> TRUE],
                                                field91 |->
                                                  [
                                                    indexedArg209 \in {"1"} |->
                                                      "1"
                                                  ]]
                                            >>
                                          IN
                                          <<"1">>)
                                            \notin UNION {{<<"1">>}})))
                                THEN CASE [
                                    (IF \E q210 \in {
                                      (<<
                                        [field94 |->
                                            [ terminalArg212 \in {"1"} |-> 1 ]]
                                      >>):
                                        mapped211 \in
                                          {<<<<{"value1_OF_MODEL"}>>>>}
                                    }:
                                      "default_OF_MODEL" = "default_OF_MODEL"
                                    THEN CHOOSE bound213 \in {[field92 |->
                                        "default_OF_MODEL",
                                      field93 |-> ""]}:
                                      1 >= 1
                                    ELSE CHOOSE bound214 \in label215 ::
                                      {[field92 |-> "value1_OF_MODEL",
                                        field93 |-> "1"]}:
                                      \E q216 \in {1}: FALSE) EXCEPT
                                      !["field92"] =
                                        Head(((LET (*
                                          @type: ((Set({ field95: Int })) => { field96: <<Int, Seq(Bool), <<Str>>, Bool>> });
                                        *)
                                        LocalOp218(parameter217) ==
                                          [field96 |->
                                              <<1, <<TRUE>>, <<"">>, FALSE>>]
                                        IN
                                        SubSeq(<<"value1_OF_MODEL">>, (CASE FALSE
                                            -> 1), (Len(<<
                                          [
                                            indexedArg219 \in {"1"} |->
                                              {<<TRUE>>}
                                          ]
                                        >>))))))
                                  ]
                                    /= (LET (*
                                      @type: (() => { field92: MODEL, field93: Str });
                                    *)
                                    LocalOp220 ==
                                      LET (*
                                        @type: ((((Bool -> (Str -> Int)) -> MODEL)) => { field92: MODEL, field93: Str });
                                      *)
                                      LocalOp222(parameter221) ==
                                        [
                                          [field97 |-> 1,
                                            field98 |->
                                              [field92 |-> "default_OF_MODEL",
                                                field93 |-> ""]] EXCEPT
                                            !["field98"] =
                                              [field92 |-> "default_OF_MODEL",
                                                field93 |-> ""]
                                        ][
                                          "field98"
                                        ]
                                      IN
                                      [field100 |->
                                          [
                                            terminalArg223 \in {<<TRUE>>} |->
                                              FALSE
                                          ],
                                        field101 |->
                                          [field92 |-> "default_OF_MODEL",
                                            field93 |-> ""],
                                        field102 |-> {[field99 |-> 1]}][
                                        "field101"
                                      ]
                                    IN
                                    LET (*
                                      @type: ((Str) => { field92: MODEL, field93: Str });
                                    *)
                                    LocalOp225(parameter224) ==
                                      Head(<<
                                        [field92 |-> "value1_OF_MODEL",
                                          field93 |-> "1"]
                                      >>)
                                    IN
                                    (CHOOSE bound226 \in {[field103 |-> 1,
                                      field104 |-> {TRUE},
                                      field105 |-> <<"1">>,
                                      field106 |->
                                        [field92 |-> "value1_OF_MODEL",
                                          field93 |-> "1"]]}:
                                      FALSE)[
                                      "field106"
                                    ])
                                    -> LET (*
                                      @type: ((MODEL, Seq(Set(Int))) => Bool);
                                    *)
                                    LocalOp229(parameter227, parameter228) ==
                                      FALSE
                                    IN
                                    CHOOSE bound230 \in {[field110 |->
                                        <<
                                          [
                                            terminalArg231 \in {"1"} |->
                                              [
                                                terminalArg232 \in
                                                  {[field80 |->
                                                      "value1_OF_MODEL",
                                                    field81 |-> "1"]} |->
                                                  [field82 |-> FALSE]
                                              ]
                                          ], FALSE, [
                                            terminalArg233 \in {"1"} |->
                                              [field107 |-> "",
                                                field108 |-> "default_OF_MODEL"]
                                          ], [field109 |-> ""]
                                        >>][
                                      "field110"
                                    ][
                                      1
                                    ]}:
                                      {""}
                                        \intersect [
                                          terminalArg234 \in {<<"1">>} |->
                                            {"1"}
                                        ][
                                          <<"">>
                                        ]
                                        \subseteq {(CASE FALSE -> ""
                                          [] OTHER -> "")}
                                ELSE CHOOSE bound235 \in [
                                  arg236 \in {"default_OF_MODEL"} |->
                                    [
                                      terminalArg237 \in {<<"value1_OF_MODEL">>} |->
                                        <<
                                          <<
                                            [field111 |-> TRUE,
                                              field112 |-> "value1_OF_MODEL",
                                              field113 |-> "value1_OF_MODEL",
                                              field114 |-> "1",
                                              field115 |-> TRUE,
                                              field116 |-> 1]
                                          >>, {[
                                            indexedArg238 \in {"1"} |->
                                              [
                                                indexedArg239 \in
                                                  {[field80 |->
                                                      "value1_OF_MODEL",
                                                    field81 |-> "1"]} |->
                                                  [field82 |-> TRUE]
                                              ]
                                          ]}, [field117 |->
                                              [ terminalArg240 \in {1} |-> 1 ],
                                            field118 |-> ""], <<
                                            [field119 |-> "1",
                                              field120 |-> "value1_OF_MODEL"]
                                          >>, [
                                            terminalArg241 \in {{TRUE}} |->
                                              {1}
                                          ]
                                        >>
                                    ][
                                      <<"default_OF_MODEL">>
                                    ]
                                ][
                                  "default_OF_MODEL"
                                ][
                                  2
                                ]
                                  \ ({[
                                    [
                                      [
                                        terminalArg242 \in {"1"} |->
                                          [
                                            terminalArg243 \in
                                              {[field80 |-> "value1_OF_MODEL",
                                                field81 |-> "1"]} |->
                                              [field82 |-> FALSE]
                                          ]
                                      ] EXCEPT
                                        ![""] =
                                          [
                                            terminalArg244 \in
                                              {[field80 |-> "value1_OF_MODEL",
                                                field81 |-> "1"]} |->
                                              [field82 |-> FALSE]
                                          ]
                                    ] EXCEPT
                                      ![[
                                        terminalArg245 \in
                                          {{[
                                            indexedArg246 \in
                                              {[
                                                indexedArg247 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ]} |->
                                              {"1"}
                                          ]}} |->
                                          ""
                                      ][
                                        {[
                                          indexedArg248 \in
                                            {[
                                              indexedArg249 \in
                                                {"value1_OF_MODEL"} |->
                                                TRUE
                                            ]} |->
                                            {"1"}
                                        ]}
                                      ]] =
                                        [
                                          [
                                            terminalArg250 \in
                                              {[field80 |-> "value1_OF_MODEL",
                                                field81 |-> "1"]} |->
                                              [field82 |-> FALSE]
                                          ] EXCEPT
                                            ![[field80 |-> "default_OF_MODEL",
                                              field81 |-> ""]] =
                                              [field82 |-> FALSE]
                                        ]
                                  ]}
                                    \intersect (LET (*
                                      @type: (() => Set((Str -> ({ field80: MODEL, field81: Str } -> { field82: Bool }))));
                                    *)
                                    LocalOp251 ==
                                      {[
                                        terminalArg252 \in {"1"} |->
                                          [
                                            terminalArg253 \in
                                              {[field80 |-> "value1_OF_MODEL",
                                                field81 |-> "1"]} |->
                                              [field82 |-> FALSE]
                                          ]
                                      ]}
                                    IN
                                    {[
                                      indexedArg254 \in {"1"} |->
                                        [
                                          indexedArg255 \in
                                            {[field80 |-> "value1_OF_MODEL",
                                              field81 |-> "1"]} |->
                                            [field82 |-> TRUE]
                                        ]
                                    ]})):
                                  FALSE),
                                [
                                  terminalArg256 \in {"1"} |->
                                    [
                                      terminalArg257 \in
                                        {[field80 |-> "value1_OF_MODEL",
                                          field81 |-> "1"]} |->
                                        [field82 |-> FALSE]
                                    ]
                                ],
                                [
                                  terminalArg258 \in {"1"} |->
                                    [
                                      terminalArg259 \in
                                        {[field80 |-> "value1_OF_MODEL",
                                          field81 |-> "1"]} |->
                                        [field82 |-> FALSE]
                                    ]
                                ],
                                [
                                  terminalArg260 \in {"1"} |->
                                    [
                                      terminalArg261 \in
                                        {[field80 |-> "value1_OF_MODEL",
                                          field81 |-> "1"]} |->
                                        [field82 |-> FALSE]
                                    ]
                                ],
                                [
                                  terminalArg262 \in {"1"} |->
                                    [
                                      terminalArg263 \in
                                        {[field80 |-> "value1_OF_MODEL",
                                          field81 |-> "1"]} |->
                                        [field82 |-> FALSE]
                                    ]
                                ],
                                [
                                  terminalArg264 \in {"1"} |->
                                    [
                                      terminalArg265 \in
                                        {[field80 |-> "value1_OF_MODEL",
                                          field81 |-> "1"]} |->
                                        [field82 |-> FALSE]
                                    ]
                                ] })
                          THEN FALSE
                          ELSE FALSE
                            -> { <<{TRUE}>>, <<{FALSE}>> }) }:
                      FALSE
                  }):
                    FALSE)):
                    bound191
                  THEN <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
                  ELSE <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>))))[
                  1
                ])
                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>)[
                1
              ]}
        }:
          FALSE)[
          "field76"
        ][
          1
        ],
        { <<"1">>, <<"2">>, <<"3">> },
        { <<"1">>, <<"2">>, <<"3">> },
        { <<"1">>, <<"2">>, <<"3">> } }:
        step < 5
          /\ var0'
            = { [ indexedArg268 \in {[field0 |-> 1]} |-> "value1_OF_MODEL" ],
              [ indexedArg269 \in {[field0 |-> 2]} |-> "value2_OF_MODEL" ],
              [ indexedArg270 \in {[field0 |-> 3]} |-> "value3_OF_MODEL" ] }
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  ((LET (*
    @type: ((Int) => Seq({ field12: MODEL }));
  *)
  LocalOp91(parameter90) ==
    CASE FALSE
        -> [
          [
            (LET (*
              @type: (() => Seq({ field12: MODEL }));
            *)
            LocalOp92 ==
              <<
                [field12 |-> "value1_OF_MODEL"], [field12 |-> "value2_OF_MODEL"]
              >>
            IN
            <<
              (IF [field0 |-> parameter90]["field0"]
                < (LET (*
                  @type: (() => Seq(<<{ field13: Seq(Int) }, Str>>));
                *)
                LocalOp93 ==
                  <<
                    <<[field13 |-> <<1>>], "1">>, <<[field13 |-> <<2>>], "2">>, <<
                      [field13 |-> <<3>>], "3"
                    >>
                  >>
                IN
                Len((LET (*
                  @type: (() => Seq(Seq({ field14: MODEL })));
                *)
                LocalOp94 ==
                  [
                    (label95 ::
                      [
                        (LET (*
                          @type: (() => Seq(Seq({ field14: MODEL })));
                        *)
                        LocalOp96 ==
                          (LET (*
                            @type: (() => Seq(Seq({ field14: MODEL })));
                          *)
                          LocalOp97 ==
                            <<
                              (IF Op2((IF "model98_OF_MODEL"
                                /= (IF [field20 |-> <<FALSE>>,
                                  field21 |->
                                    [
                                      terminalArg99 \in
                                        { [field18 |-> 1, field19 |-> 1],
                                          [field18 |-> 2, field19 |-> 2],
                                          [field18 |-> 3, field19 |-> 3] } |->
                                        ""
                                    ]][
                                  "field20"
                                ][
                                  1
                                ]
                                  <=> (label100 ::
                                    ([
                                      terminalArg101 \in { {"1"}, {"2"}, {"3"} } |->
                                        <<
                                          <<1, 2, 3>>, [
                                            terminalArg102 \in { TRUE, FALSE } |->
                                              step
                                          ]
                                        >>
                                    ]
                                      \notin { [
                                          indexedArg103 \in {{"1"}} |->
                                            <<
                                              <<1>>, [
                                                indexedArg104 \in {TRUE} |->
                                                  1
                                              ]
                                            >>
                                        ],
                                        [
                                          indexedArg105 \in {{"2"}} |->
                                            <<
                                              <<2>>, [
                                                indexedArg106 \in {FALSE} |->
                                                  2
                                              ]
                                            >>
                                        ],
                                        [
                                          indexedArg107 \in {{"3"}} |->
                                            <<
                                              <<3>>, [
                                                indexedArg108 \in {TRUE} |->
                                                  3
                                              ]
                                            >>
                                        ] }))
                                THEN label109 ::
                                  <<
                                    <<
                                      <<
                                        "default_OF_MODEL", [
                                          terminalArg110 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            FALSE
                                        ], [field22 |-> FALSE], { 1, 2, 3 }
                                      >>, [field16 |-> "default_OF_MODEL",
                                        field17 |->
                                          [field15 |-> { TRUE, FALSE }]], "default_OF_MODEL"
                                    >>
                                  >>[
                                    1
                                  ][
                                    2
                                  ]
                                ELSE CASE (label111 :: 1)
                                    \in { parameter90,
                                      step,
                                      1,
                                      parameter90,
                                      step }
                                    -> CASE [
                                        terminalArg112 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          <<"default_OF_MODEL">>
                                      ]
                                        \in { [
                                            indexedArg113 \in
                                              {"value1_OF_MODEL"} |->
                                              <<"value1_OF_MODEL">>
                                          ],
                                          [
                                            indexedArg114 \in
                                              {"value2_OF_MODEL"} |->
                                              <<"value2_OF_MODEL">>
                                          ] }
                                        -> [field16 |-> "default_OF_MODEL",
                                          field17 |->
                                            [field15 |-> { TRUE, FALSE }]]
                                  [] 1 <= parameter90 => TRUE
                                    -> label115 ::
                                      [field23 |->
                                          [field16 |-> "default_OF_MODEL",
                                            field17 |->
                                              [field15 |-> { TRUE, FALSE }]]][
                                        "field23"
                                      ]
                                  [] <<
                                    [
                                      indexedArg116 \in
                                        {[field24 |-> "value1_OF_MODEL"]} |->
                                        TRUE
                                    ], [
                                      indexedArg117 \in
                                        {[field24 |-> "value2_OF_MODEL"]} |->
                                        FALSE
                                    ]
                                  >>[
                                    step
                                  ]
                                    \in { [
                                        terminalArg118 \in
                                          { [field24 |-> "value1_OF_MODEL"],
                                            [field24 |-> "value2_OF_MODEL"] } |->
                                          FALSE
                                      ],
                                      [
                                        terminalArg119 \in
                                          { [field24 |-> "value1_OF_MODEL"],
                                            [field24 |-> "value2_OF_MODEL"] } |->
                                          FALSE
                                      ] }
                                    -> (IF FALSE
                                    THEN [field25 |->
                                        [field16 |-> "default_OF_MODEL",
                                          field17 |->
                                            [field15 |-> { TRUE, FALSE }]]]
                                    ELSE [field25 |->
                                        [field16 |-> "default_OF_MODEL",
                                          field17 |->
                                            [field15 |-> { TRUE, FALSE }]]])[
                                      "field25"
                                    ]
                                  [] OTHER
                                    -> (LET (*
                                      @type: ((Set(<<Int>>), (MODEL -> { field26: Str }), MODEL) => { field16: MODEL, field17: { field15: Set(Bool) } });
                                    *)
                                    LocalOp123(parameter120, parameter121, parameter122) ==
                                      Head(<<
                                        [field16 |-> "value1_OF_MODEL",
                                          field17 |-> [field15 |-> {TRUE}]], [field16 |->
                                            "value2_OF_MODEL",
                                          field17 |-> [field15 |-> {FALSE}]]
                                      >>)
                                    IN
                                    LET (*
                                      @type: ((<<Set(MODEL), MODEL>>) => { field16: MODEL, field17: { field15: Set(Bool) } });
                                    *)
                                    LocalOp125(parameter124) ==
                                      CHOOSE bound126 \in { [field16 |->
                                            "value1_OF_MODEL",
                                          field17 |-> [field15 |-> {TRUE}]],
                                        [field16 |-> "value2_OF_MODEL",
                                          field17 |-> [field15 |-> {FALSE}]] }:
                                        FALSE
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp127 == 1 % parameter90
                                    IN
                                    LET (*
                                      @type: ((<<<<<<Str>>, { field27: Int }>>>>, Int) => { field16: MODEL, field17: { field15: Set(Bool) } });
                                    *)
                                    LocalOp130(parameter128, parameter129) ==
                                      [field28 |-> <<"">>,
                                        field29 |->
                                          [field16 |-> "default_OF_MODEL",
                                            field17 |->
                                              [field15 |-> { TRUE, FALSE }]]][
                                        "field29"
                                      ]
                                    IN
                                    LET (*
                                      @type: ((<<Seq((MODEL -> Int)), MODEL, Int>>) => { field16: MODEL, field17: { field15: Set(Bool) } });
                                    *)
                                    LocalOp132(parameter131) ==
                                      [field16 |-> "default_OF_MODEL",
                                        field17 |->
                                          [field15 |-> { TRUE, FALSE }]]
                                    IN
                                    [field16 |-> "default_OF_MODEL",
                                      field17 |-> [field15 |-> { TRUE, FALSE }]]))[
                                  "field16"
                                ]
                              THEN "default_OF_MODEL"
                              ELSE "default_OF_MODEL"))
                              THEN <<
                                [field14 |-> "value1_OF_MODEL"], [field14 |->
                                    "value2_OF_MODEL"]
                              >>
                              ELSE <<
                                [field14 |-> "value1_OF_MODEL"], [field14 |->
                                    "value2_OF_MODEL"]
                              >>), <<
                                [field14 |-> "value1_OF_MODEL"], [field14 |->
                                    "value2_OF_MODEL"]
                              >>
                            >>
                          IN
                          Append(<<
                            <<[field14 |-> "value1_OF_MODEL"]>>, <<
                              [field14 |-> "value2_OF_MODEL"]
                            >>
                          >>, <<
                            [field14 |-> "value1_OF_MODEL"], [field14 |->
                                "value2_OF_MODEL"]
                          >>))
                        IN
                        <<
                          <<[field14 |-> "value1_OF_MODEL"]>>, <<
                            [field14 |-> "value2_OF_MODEL"]
                          >>
                        >>) EXCEPT
                          ![step] =
                            <<
                              [field14 |-> "value1_OF_MODEL"], [field14 |->
                                  "value2_OF_MODEL"]
                            >>
                      ]) EXCEPT
                      ![1] =
                        <<
                          [field14 |-> "value1_OF_MODEL"], [field14 |->
                              "value2_OF_MODEL"]
                        >>
                  ]
                IN
                <<
                  <<[field13 |-> <<1>>], "1">>, <<[field13 |-> <<2>>], "2">>, <<
                    [field13 |-> <<3>>], "3"
                  >>
                >>)))
              THEN [
                terminalArg133 \in
                  { {{"value1_OF_MODEL"}}, {{"value2_OF_MODEL"}} } |->
                  <<
                    [field12 |-> "value1_OF_MODEL"], [field12 |->
                        "value2_OF_MODEL"]
                  >>
              ]
              ELSE [
                terminalArg134 \in
                  { {{"value1_OF_MODEL"}}, {{"value2_OF_MODEL"}} } |->
                  <<
                    [field12 |-> "value1_OF_MODEL"], [field12 |->
                        "value2_OF_MODEL"]
                  >>
              ])[
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }
              ], FALSE, <<{ TRUE, FALSE }, { 1, 2, 3 }, "">>
            >>[
              1
            ]) EXCEPT
              ![parameter90] = [field12 |-> "default_OF_MODEL"]
          ] EXCEPT
            ![step] = [field12 |-> "default_OF_MODEL"]
        ]
  IN
  <<[field12 |-> "value1_OF_MODEL"], [field12 |-> "value2_OF_MODEL"]>>)
    \o <<[field12 |-> "value1_OF_MODEL"], [field12 |-> "value2_OF_MODEL"]>>)[
    1
  ][
    "field12"
  ]
    = "default_OF_MODEL"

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
