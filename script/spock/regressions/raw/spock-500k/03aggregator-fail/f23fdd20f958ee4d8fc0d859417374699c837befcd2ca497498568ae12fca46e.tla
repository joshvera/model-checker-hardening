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
  @type: (() => MODEL);
*)
Op1 ==
  label2 ::
    (CHOOSE bound3 \in { "model4_OF_MODEL", "model5_OF_MODEL" }:
      (CHOOSE bound6 \in { (CHOOSE bound7 \in {(label8(bound3) ::
          (LET (*
            @type: (({ field1: ({ field2: Str, field3: Str } -> Set(Str)), field4: <<Set(Bool)>> }) => (MODEL -> (<<Seq(Seq(Str)), Set((MODEL -> Str))>> -> (Bool -> { field0: Int }))));
          *)
          LocalOp10(parameter9) ==
            (CHOOSE bound11 \in label12 ::
              ({ (label13 ::
                  (CASE (label14 ::
                      (CHOOSE bound15 \in {
                        filtered16 \in
                          (IF [field11 |-> FALSE]["field11"]
                          THEN [field12 |->
                              [field7 |-> {[field5 |-> 1]},
                                field8 |-> 1,
                                field9 |-> "",
                                field10 |-> [field6 |-> ""]],
                            field13 |-> <<TRUE>>][
                            "field12"
                          ]
                          ELSE LET (*
                            @type: ((Set(Str), { field14: <<{ field15: Int, field16: Str }, Bool, (Bool -> Str), Seq(Bool)>> }) => { field10: { field6: Str }, field7: Set({ field5: Int }), field8: Int, field9: Str });
                          *)
                          LocalOp19(parameter17, parameter18) ==
                            [field7 |-> {[field5 |-> 1]},
                              field8 |-> 1,
                              field9 |-> "",
                              field10 |-> [field6 |-> ""]]
                          IN
                          LET (*
                            @type: (() => Set(Set(Bool)));
                          *)
                          LocalOp20 == {{TRUE}}
                          IN
                          [
                            [field7 |-> {[field5 |-> 1]},
                              field8 |-> 1,
                              field9 |-> "",
                              field10 |-> [field6 |-> ""]] EXCEPT
                              !["field9"] = ""
                          ])[
                            "field7"
                          ]
                            \ (UNION ([
                              terminalArg21 \in {"1"} |->
                                {{[field5 |-> 1]}}
                            ][
                              (CHOOSE bound22 \in {""}:
                                label23(bound22) :: FALSE)
                            ])):
                          FALSE /= FALSE
                      }:
                        FALSE))[
                      "field5"
                    ]
                      * 1
                      >= 1
                      -> <<
                        bound3, [
                          terminalArg24 \in {"value1_OF_MODEL"} |->
                            [
                              terminalArg25 \in
                                {<<
                                  <<<<"1">>>>, {[
                                    indexedArg26 \in {"value1_OF_MODEL"} |->
                                      "1"
                                  ]}
                                >>} |->
                                [ terminalArg27 \in {TRUE} |-> [field0 |-> 1] ]
                            ]
                        ], 1, <<
                          "", [
                            terminalArg28 \in {TRUE} |->
                              "default_OF_MODEL"
                          ]
                        >>
                      >>)),
                <<
                  bound3, [
                    terminalArg29 \in {"value1_OF_MODEL"} |->
                      [
                        terminalArg30 \in
                          {<<
                            <<<<"1">>>>, {[
                              indexedArg31 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}
                          >>} |->
                          [ terminalArg32 \in {TRUE} |-> [field0 |-> 1] ]
                      ]
                  ], 1, <<
                    "", [ terminalArg33 \in {TRUE} |-> "default_OF_MODEL" ]
                  >>
                >>,
                <<
                  bound3, [
                    terminalArg34 \in {"value1_OF_MODEL"} |->
                      [
                        terminalArg35 \in
                          {<<
                            <<<<"1">>>>, {[
                              indexedArg36 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}
                          >>} |->
                          [ terminalArg37 \in {TRUE} |-> [field0 |-> 1] ]
                      ]
                  ], 1, <<
                    "", [ terminalArg38 \in {TRUE} |-> "default_OF_MODEL" ]
                  >>
                >>,
                <<
                  bound3, [
                    terminalArg39 \in {"value1_OF_MODEL"} |->
                      [
                        terminalArg40 \in
                          {<<
                            <<<<"1">>>>, {[
                              indexedArg41 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}
                          >>} |->
                          [ terminalArg42 \in {TRUE} |-> [field0 |-> 1] ]
                      ]
                  ], 1, <<
                    "", [ terminalArg43 \in {TRUE} |-> "default_OF_MODEL" ]
                  >>
                >>,
                <<
                  bound3, [
                    terminalArg44 \in {"value1_OF_MODEL"} |->
                      [
                        terminalArg45 \in
                          {<<
                            <<<<"1">>>>, {[
                              indexedArg46 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}
                          >>} |->
                          [ terminalArg47 \in {TRUE} |-> [field0 |-> 1] ]
                      ]
                  ], 1, <<
                    "", [ terminalArg48 \in {TRUE} |-> "default_OF_MODEL" ]
                  >>
                >>,
                <<
                  bound3, [
                    terminalArg49 \in {"value1_OF_MODEL"} |->
                      [
                        terminalArg50 \in
                          {<<
                            <<<<"1">>>>, {[
                              indexedArg51 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}
                          >>} |->
                          [ terminalArg52 \in {TRUE} |-> [field0 |-> 1] ]
                      ]
                  ], 1, <<
                    "", [ terminalArg53 \in {TRUE} |-> "default_OF_MODEL" ]
                  >>
                >>,
                <<
                  bound3, [
                    terminalArg54 \in {"value1_OF_MODEL"} |->
                      [
                        terminalArg55 \in
                          {<<
                            <<<<"1">>>>, {[
                              indexedArg56 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}
                          >>} |->
                          [ terminalArg57 \in {TRUE} |-> [field0 |-> 1] ]
                      ]
                  ], 1, <<
                    "", [ terminalArg58 \in {TRUE} |-> "default_OF_MODEL" ]
                  >>
                >> }
                \ { <<
                    "value1_OF_MODEL", [
                      indexedArg59 \in {"value1_OF_MODEL"} |->
                        [
                          indexedArg60 \in
                            {<<
                              <<<<"1">>>>, {[
                                indexedArg61 \in {"value1_OF_MODEL"} |->
                                  "1"
                              ]}
                            >>} |->
                            [ indexedArg62 \in {TRUE} |-> [field0 |-> 1] ]
                        ]
                    ], 1, <<
                      "1", [ indexedArg63 \in {TRUE} |-> "value1_OF_MODEL" ]
                    >>
                  >>,
                  <<
                    "value2_OF_MODEL", [
                      indexedArg64 \in {"value2_OF_MODEL"} |->
                        [
                          indexedArg65 \in
                            {<<
                              <<<<"2">>>>, {[
                                indexedArg66 \in {"value2_OF_MODEL"} |->
                                  "2"
                              ]}
                            >>} |->
                            [ indexedArg67 \in {FALSE} |-> [field0 |-> 2] ]
                        ]
                    ], 2, <<
                      "2", [ indexedArg68 \in {FALSE} |-> "value2_OF_MODEL" ]
                    >>
                  >>,
                  <<
                    "value3_OF_MODEL", [
                      indexedArg69 \in {"value3_OF_MODEL"} |->
                        [
                          indexedArg70 \in
                            {<<
                              <<<<"3">>>>, {[
                                indexedArg71 \in {"value3_OF_MODEL"} |->
                                  "3"
                              ]}
                            >>} |->
                            [ indexedArg72 \in {TRUE} |-> [field0 |-> 3] ]
                        ]
                    ], 3, <<
                      "3", [ indexedArg73 \in {TRUE} |-> "value3_OF_MODEL" ]
                    >>
                  >> }):
              FALSE)[
              2
            ]
          IN
          [
            terminalArg74 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
              [
                terminalArg75 \in
                  { <<
                      <<<<"1">>>>, {[
                        indexedArg76 \in {"value1_OF_MODEL"} |->
                          "1"
                      ]}
                    >>,
                    <<
                      <<<<"2">>>>, {[
                        indexedArg77 \in {"value2_OF_MODEL"} |->
                          "2"
                      ]}
                    >>,
                    <<
                      <<<<"3">>>>, {[
                        indexedArg78 \in {"value3_OF_MODEL"} |->
                          "3"
                      ]}
                    >> } |->
                  [ terminalArg79 \in {TRUE} |-> [field0 |-> 1] ]
              ]
          ])[
            bound3
          ])}:
          FALSE)[
          <<
            <<<<"1">>, <<"2">>, <<"3">>>>, { [
                indexedArg80 \in {"value1_OF_MODEL"} |->
                  "1"
              ],
              [ indexedArg81 \in {"value2_OF_MODEL"} |-> "2" ],
              [ indexedArg82 \in {"value3_OF_MODEL"} |-> "3" ] }
          >>
        ],
        [ terminalArg83 \in { TRUE, FALSE } |-> [field0 |-> 1] ],
        [ terminalArg84 \in { TRUE, FALSE } |-> [field0 |-> 1] ],
        [ terminalArg85 \in { TRUE, FALSE } |-> [field0 |-> 1] ],
        [ terminalArg86 \in { TRUE, FALSE } |-> [field0 |-> 1] ],
        [ terminalArg87 \in { TRUE, FALSE } |-> [field0 |-> 1] ] }:
        FALSE)[
        FALSE
      ][
        "field0"
      ]
        * 1
        > 1)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (-(-((IF IsFiniteSet({[
        arg88 \in
          { [field17 |-> <<"value1_OF_MODEL">>,
              field18 |-> <<"value1_OF_MODEL", "1">>,
              field19 |-> "value1_OF_MODEL"],
            [field17 |-> <<"value2_OF_MODEL">>,
              field18 |-> <<"value2_OF_MODEL", "2">>,
              field19 |-> "value2_OF_MODEL"],
            [field17 |-> <<"value3_OF_MODEL">>,
              field18 |-> <<"value3_OF_MODEL", "3">>,
              field19 |-> "value3_OF_MODEL"] } |->
          [
            <<>> EXCEPT
              ![label89(arg88) ::
                (LET (*
                  @type: (() => (Int -> MODEL));
                *)
                LocalOp90 ==
                  Head((Tail((Head(<<
                    <<[ indexedArg91 \in {1} |-> "value1_OF_MODEL" ]>>, <<
                      [ indexedArg92 \in {2} |-> "value2_OF_MODEL" ]
                    >>, <<[ indexedArg93 \in {3} |-> "value3_OF_MODEL" ]>>
                  >>)))))
                IN
                Head((SubSeq(((CASE \A q94 \in [
                    ([
                      (CHOOSE bound95 \in { <<
                          <<
                            [field21 |-> <<<<TRUE>>>>,
                              field22 |-> {<<<<"value1_OF_MODEL", "1">>>>}]
                          >>
                        >>,
                        <<
                          <<
                            [field21 |-> <<<<FALSE>>>>,
                              field22 |-> {<<<<"value2_OF_MODEL", "2">>>>}]
                          >>
                        >>,
                        <<
                          <<
                            [field21 |-> <<<<TRUE>>>>,
                              field22 |-> {<<<<"value3_OF_MODEL", "3">>>>}]
                          >>
                        >> }:
                        FALSE) EXCEPT
                        ![(0
                          + (IF FALSE
                          THEN CASE (LET (*
                                @type: ((MODEL) => Bool);
                              *)
                              LocalOp97(parameter96) ==
                                [field23 |-> "",
                                  field24 |-> "default_OF_MODEL",
                                  field25 |-> parameter96,
                                  field26 |-> <<<<1>>, <<2>>, <<3>>>>,
                                  field27 |->
                                    [
                                      terminalArg98 \in
                                        { [ indexedArg99 \in {"1"} |-> "1" ],
                                          [ indexedArg100 \in {"2"} |-> "2" ],
                                          [ indexedArg101 \in {"3"} |-> "3" ] } |->
                                        [
                                          terminalArg102 \in { TRUE, FALSE } |->
                                            1
                                        ]
                                    ],
                                  field28 |-> <<"default_OF_MODEL">>,
                                  field29 |->
                                    <<
                                      [field30 |-> "value1_OF_MODEL",
                                        field31 |-> "1"], [field30 |->
                                          "value2_OF_MODEL",
                                        field31 |-> "2"], [field30 |->
                                          "value3_OF_MODEL",
                                        field31 |-> "3"]
                                    >>]
                                  \in { [field23 |-> "1",
                                      field24 |-> "value1_OF_MODEL",
                                      field25 |-> "value1_OF_MODEL",
                                      field26 |-> <<<<1>>>>,
                                      field27 |->
                                        [
                                          indexedArg103 \in
                                            {[ indexedArg104 \in {"1"} |-> "1" ]} |->
                                            [ indexedArg105 \in {TRUE} |-> 1 ]
                                        ],
                                      field28 |-> <<"value1_OF_MODEL">>,
                                      field29 |->
                                        <<
                                          [field30 |-> "value1_OF_MODEL",
                                            field31 |-> "1"]
                                        >>],
                                    [field23 |-> "2",
                                      field24 |-> "value2_OF_MODEL",
                                      field25 |-> "value2_OF_MODEL",
                                      field26 |-> <<<<2>>>>,
                                      field27 |->
                                        [
                                          indexedArg106 \in
                                            {[ indexedArg107 \in {"2"} |-> "2" ]} |->
                                            [ indexedArg108 \in {FALSE} |-> 2 ]
                                        ],
                                      field28 |-> <<"value2_OF_MODEL">>,
                                      field29 |->
                                        <<
                                          [field30 |-> "value2_OF_MODEL",
                                            field31 |-> "2"]
                                        >>],
                                    [field23 |-> "3",
                                      field24 |-> "value3_OF_MODEL",
                                      field25 |-> "value3_OF_MODEL",
                                      field26 |-> <<<<3>>>>,
                                      field27 |->
                                        [
                                          indexedArg109 \in
                                            {[ indexedArg110 \in {"3"} |-> "3" ]} |->
                                            [ indexedArg111 \in {TRUE} |-> 3 ]
                                        ],
                                      field28 |-> <<"value3_OF_MODEL">>,
                                      field29 |->
                                        <<
                                          [field30 |-> "value3_OF_MODEL",
                                            field31 |-> "3"]
                                        >>] }
                              IN
                              LET (*
                                @type: ((Int, MODEL) => Set(Int));
                              *)
                              LocalOp114(parameter112, parameter113) ==
                                { parameter112, 1, parameter112 }
                              IN
                              LET (*
                                @type: (((Set(Seq(Bool)) -> Set(Str))) => Bool);
                              *)
                              LocalOp116(parameter115) ==
                                FALSE /\ FALSE /\ FALSE
                              IN
                              CASE FALSE -> FALSE [] FALSE -> FALSE)
                              -> 1
                          ELSE 1))
                          * 1] =
                          <<
                            [field21 |-> <<<<TRUE>>>>,
                              field22 |-> {<<<<"value1_OF_MODEL", "1">>>>}], [field21 |->
                                <<<<FALSE>>>>,
                              field22 |-> {<<<<"value2_OF_MODEL", "2">>>>}], [field21 |->
                                <<<<TRUE>>>>,
                              field22 |-> {<<<<"value3_OF_MODEL", "3">>>>}]
                          >>
                    ]
                      \o <<
                        <<
                          [field21 |-> <<<<TRUE>>>>,
                            field22 |-> {<<<<"value1_OF_MODEL", "1">>>>}]
                        >>, <<
                          [field21 |-> <<<<FALSE>>>>,
                            field22 |-> {<<<<"value2_OF_MODEL", "2">>>>}]
                        >>, <<
                          [field21 |-> <<<<TRUE>>>>,
                            field22 |-> {<<<<"value3_OF_MODEL", "3">>>>}]
                        >>
                      >>) EXCEPT
                      ![1] =
                        <<
                          [field21 |-> <<<<TRUE>>>>,
                            field22 |-> {<<<<"value1_OF_MODEL", "1">>>>}], [field21 |->
                              <<<<FALSE>>>>,
                            field22 |-> {<<<<"value2_OF_MODEL", "2">>>>}], [field21 |->
                              <<<<TRUE>>>>,
                            field22 |-> {<<<<"value3_OF_MODEL", "3">>>>}]
                        >>
                  ][
                    1
                  ][
                    1
                  ][
                    "field22"
                  ]:
                    FALSE
                    -> [
                      terminalArg117 \in
                        { [field20 |-> "1"],
                          [field20 |-> "2"],
                          [field20 |-> "3"] } |->
                        <<<<1>>, <<2>>, <<3>>>>
                    ])[
                  [field20 |-> ""]
                ][
                  1
                ]
                  \o <<1, 2, 3>>), 1, 1))))] =
                [
                  terminalArg118 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    <<"value1_OF_MODEL", "value2_OF_MODEL">>
                ]
          ][
            1
          ]
      ]})
      THEN <<1, 1>>
      ELSE <<1, 1>>)[
        2
      ]))
        <= 1)
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in (LET (*
            @type: (() => <<Set(Bool)>>);
          *)
          LocalOp119 ==
            LET (*
              @type: (() => <<Set(Bool)>>);
            *)
            LocalOp120 ==
              LET (*
                @type: (() => Str);
              *)
              LocalOp121 ==
                IF var0
                THEN ""
                ELSE Head((Head((CHOOSE bound122 \in { (CHOOSE bound123 \in { (CASE var0
                        -> CASE var0
                            -> ((IF (var0
                                <=> <<
                                    ((\A q124 \in { {<<1>>}, {<<2>>} }: FALSE)
                                      => var0), (SubSeq(<<TRUE, FALSE>>, 1, 1)
                                      \o [ <<TRUE, FALSE>> EXCEPT ![1] = FALSE ])
                                  >>[
                                    2
                                  ][
                                    65536
                                  ]
                                  \/ (label125 ::
                                    [
                                      (Head((CASE var0
                                          -> <<<<TRUE>>, <<FALSE>>>>))) EXCEPT
                                        ![1] =
                                          IsFiniteSet({<<
                                            [field33 |-> TRUE], [field33 |->
                                                FALSE]
                                          >>})
                                    ])[
                                    1
                                  ])
                                \notin { [field34 |->
                                      [
                                        (CASE FALSE -> <<var0>>
                                          [] OTHER -> <<FALSE>>) EXCEPT
                                          ![1] = var0
                                      ][
                                        1
                                      ],
                                    field35 |->
                                      CHOOSE bound126 \in label127 ::
                                        ({<<"1">>} \ {<<"1">>}):
                                        (Head(<<
                                          [field36 |-> TRUE, field37 |-> TRUE]
                                        >>))[
                                          "field36"
                                        ]][
                                    "field34"
                                  ],
                                  FALSE }
                                  \intersect { (var0
                                      => (label128 ::
                                        <<
                                          <<
                                            {"value1_OF_MODEL"}, [field38 |->
                                                <<1>>], [field39 |-> 1]
                                          >>
                                        >>[
                                          1
                                        ][
                                          1
                                        ])
                                        \subseteq {"model129_OF_MODEL"}),
                                    (CHOOSE bound130 \in {(label131 ::
                                      (1 \notin {1}
                                        => (LET (*
                                          @type: ((MODEL) => Bool);
                                        *)
                                        LocalOp133(parameter132) == var0
                                        IN
                                        LET (*
                                          @type: (() => (MODEL -> { field40: (Bool -> Str), field41: Str }));
                                        *)
                                        LocalOp134 ==
                                          [
                                            terminalArg135 \in
                                              {"value1_OF_MODEL"} |->
                                              [field40 |->
                                                  [
                                                    terminalArg136 \in {TRUE} |->
                                                      ""
                                                  ],
                                                field41 |-> ""]
                                          ]
                                        IN
                                        FALSE)))}:
                                      bound130) }
                            THEN <<>>
                            ELSE <<
                              <<<<[field32 |-> <<<<"1">>>>]>>>>, <<
                                <<[field32 |-> <<<<"2">>>>]>>
                              >>
                            >>)
                              \o <<>>)[
                              (IF (IF <<
                                [field42 |-> TRUE, field43 |-> <<1>>], [field42 |->
                                    FALSE,
                                  field43 |-> <<2>>]
                              >>[
                                ([
                                  [ arg137 \in {"default_OF_MODEL"} |-> <<1>> ] EXCEPT
                                    ![CASE [field44 |->
                                          <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>]
                                        \notin { [field44 |->
                                              <<"value1_OF_MODEL">>],
                                          [field44 |-> <<"value2_OF_MODEL">>] }
                                        -> "model138_OF_MODEL"
                                      [] var0
                                        -> <<
                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                        >>[
                                          1
                                        ]
                                      [] Head(<<TRUE, FALSE>>)
                                        -> [
                                          terminalArg139 \in { "1", "2" } |->
                                            "default_OF_MODEL"
                                        ][
                                          ""
                                        ]
                                      [] OTHER
                                        -> CASE FALSE -> "default_OF_MODEL"] =
                                      [
                                        terminalArg140 \in
                                          { [
                                              indexedArg141 \in {<<<<TRUE>>>>} |->
                                                {"1"}
                                            ],
                                            [
                                              indexedArg142 \in {<<<<FALSE>>>>} |->
                                                {"2"}
                                            ] } |->
                                          [field45 |-> var0, field46 |-> <<1>>]
                                      ][
                                        [
                                          terminalArg143 \in
                                            { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                                            {"1"}
                                        ]
                                      ][
                                        "field46"
                                      ]
                                ][
                                  (IF LET (*
                                    @type: ((MODEL) => (Int -> Str));
                                  *)
                                  LocalOp145(parameter144) ==
                                    [ terminalArg146 \in { 1, 2 } |-> "" ]
                                  IN
                                  FALSE
                                  THEN <<<<"default_OF_MODEL">>>>[1]
                                  ELSE <<<<"default_OF_MODEL">>>>[1])[
                                    1
                                  ]
                                ][
                                  1
                                ]
                                  - [
                                    [
                                      [
                                        [
                                          [
                                            [
                                              terminalArg152 \in
                                                { <<<<<<TRUE>>>>, "1">>,
                                                  <<<<<<FALSE>>>>, "2">> } |->
                                                [
                                                  terminalArg153 \in {1} |->
                                                    [field47 |-> <<"1">>,
                                                      field48 |-> <<1>>]
                                                ]
                                            ] EXCEPT
                                              ![<<<<<<TRUE>>, <<FALSE>>>>, "">>] =
                                                [
                                                  terminalArg147 \in { 1, 2 } |->
                                                    [field47 |-> <<"1">>,
                                                      field48 |-> <<1>>]
                                                ]
                                          ] EXCEPT
                                            ![<<<<<<TRUE>>, <<FALSE>>>>, "">>] =
                                              [
                                                terminalArg148 \in { 1, 2 } |->
                                                  [field47 |-> <<"1">>,
                                                    field48 |-> <<1>>]
                                              ]
                                        ] EXCEPT
                                          ![<<<<<<TRUE>>, <<FALSE>>>>, "">>] =
                                            [
                                              terminalArg149 \in { 1, 2 } |->
                                                [field47 |-> <<"1">>,
                                                  field48 |-> <<1>>]
                                            ]
                                      ] EXCEPT
                                        ![<<<<<<TRUE>>, <<FALSE>>>>, "">>] =
                                          [
                                            terminalArg150 \in { 1, 2 } |->
                                              [field47 |-> <<"1">>,
                                                field48 |-> <<1>>]
                                          ]
                                    ] EXCEPT
                                      ![<<<<<<TRUE>>, <<FALSE>>>>, "">>] =
                                        [
                                          terminalArg151 \in { 1, 2 } |->
                                            [field47 |-> <<"1">>,
                                              field48 |-> <<1>>]
                                        ]
                                  ][
                                    <<<<<<TRUE>>, <<FALSE>>>>, "">>
                                  ][
                                    (IF \A q154 \in { 1, 2 }: var0
                                    THEN 1 * 1
                                    ELSE 1 \div 1)
                                  ][
                                    "field48"
                                  ][
                                    0
                                  ])
                              ][
                                "field42"
                              ]
                              THEN (Head((Append((label155 ::
                                ((LET (*
                                  @type: ((<<MODEL, Str, Bool>>, Seq({ field49: <<Str>>, field50: MODEL, field51: Int })) => Seq(Seq(Str)));
                                *)
                                LocalOp158(parameter156, parameter157) ==
                                  LET (*
                                    @type: ((<<Str, Seq(MODEL)>>) => <<MODEL>>);
                                  *)
                                  LocalOp160(parameter159) ==
                                    <<"default_OF_MODEL">>
                                  IN
                                  LET (*
                                    @type: (() => Bool);
                                  *)
                                  LocalOp161 == FALSE
                                  IN
                                  LET (*
                                    @type: ((Seq(Bool), ((Str -> Seq(MODEL)) -> Seq(MODEL))) => Int);
                                  *)
                                  LocalOp164(parameter162, parameter163) == 1
                                  IN
                                  <<<<"1">>, <<"2">>>>
                                IN
                                SubSeq((LET (*
                                  @type: (() => Seq(Seq(Str)));
                                *)
                                LocalOp165 == <<<<"1">>, <<"2">>>>
                                IN
                                LET (*
                                  @type: (() => <<Bool, MODEL, Int, Seq(MODEL), { field52: <<Str>> }, Int, Seq((Bool -> Str)), Str>>);
                                *)
                                LocalOp166 ==
                                  <<
                                    var0, "default_OF_MODEL", 1, <<
                                      "value1_OF_MODEL", "value2_OF_MODEL"
                                    >>, [field52 |-> <<"">>], 1, <<
                                      [ indexedArg167 \in {TRUE} |-> "1" ], [
                                        indexedArg168 \in {FALSE} |->
                                          "2"
                                      ]
                                    >>, ""
                                  >>
                                IN
                                LET (*
                                  @type: ((Seq(<<Set(Int)>>)) => Seq(Seq(Str)));
                                *)
                                LocalOp170(parameter169) == <<<<"1">>, <<"2">>>>
                                IN
                                <<<<"1">>, <<"2">>>>), 1, 1)))), <<"1", "2">>))))[
                                1
                              ]
                              ELSE "")
                                \notin { "1", "2" }
                              THEN 1
                              ELSE 1)
                            ]
                              \o <<
                                <<[field32 |-> <<<<"1">>>>]>>, <<
                                  [field32 |-> <<<<"2">>>>]
                                >>
                              >>),
                    <<
                      <<[field32 |-> <<<<"1">>>>]>>, <<
                        [field32 |-> <<<<"2">>>>]
                      >>
                    >>,
                    <<
                      <<[field32 |-> <<<<"1">>>>]>>, <<
                        [field32 |-> <<<<"2">>>>]
                      >>
                    >>,
                    <<
                      <<[field32 |-> <<<<"1">>>>]>>, <<
                        [field32 |-> <<<<"2">>>>]
                      >>
                    >>,
                    <<
                      <<[field32 |-> <<<<"1">>>>]>>, <<
                        [field32 |-> <<<<"2">>>>]
                      >>
                    >> }
                    \intersect { <<<<[field32 |-> <<<<"1">>>>]>>>>,
                      <<<<[field32 |-> <<<<"2">>>>]>>>>,
                      <<<<[field32 |-> <<<<"3">>>>]>>>> }:
                    FALSE)[
                    1
                  ],
                  <<[field32 |-> <<<<"1">>, <<"2">>, <<"3">>>>]>>,
                  <<[field32 |-> <<<<"1">>, <<"2">>, <<"3">>>>]>>,
                  <<[field32 |-> <<<<"1">>, <<"2">>, <<"3">>>>]>>,
                  <<[field32 |-> <<<<"1">>, <<"2">>, <<"3">>>>]>>,
                  <<[field32 |-> <<<<"1">>, <<"2">>, <<"3">>>>]>> }
                  \intersect { <<[field32 |-> <<<<"1">>>>]>>,
                    <<[field32 |-> <<<<"2">>>>]>>,
                    <<[field32 |-> <<<<"3">>>>]>> }:
                  var0)[
                  1
                ][
                  "field32"
                ])))
              IN
              <<{ TRUE, FALSE }>>
            IN
            <<{ TRUE, FALSE }>>
          IN
          <<{ TRUE, FALSE }>>)[
            1
          ]
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == ~var0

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
