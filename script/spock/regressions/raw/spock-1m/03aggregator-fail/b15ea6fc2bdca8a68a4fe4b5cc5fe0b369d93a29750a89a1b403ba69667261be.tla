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
  @type: (({ field0: <<Int, (Str -> Str)>>, field1: Str }, Set({ field2: { field3: Bool } }), { field4: Str, field5: (Str -> Bool) }) => Bool);
*)
Act5(actionArg2, actionArg3, actionArg4) ==
  var0'
    \in (LET (*
      @type: ((Set((Str -> Set(Int)))) => Seq(Set(Str)));
    *)
    LocalOp7(parameter6) ==
      [
        (Tail((Head((CHOOSE bound8 \in { (CHOOSE bound9 \in { (CHOOSE bound10 \in
            { [field6 |-> <<<<<<<<{"1"}>>>>>>>>,
                field7 |-> [ terminalArg11 \in {"1"} |-> "default_OF_MODEL" ]][
                "field6"
              ],
              ((LET (*
                @type: ((((Seq(Seq(Bool))) => Seq(Bool)), <<Int, { field8: Seq(Int) }>>, Str) => Set(MODEL));
              *)
              LocalOp15(parameter12(_), parameter13, parameter14) ==
                (CASE CHOOSE bound16 \in CASE {(CHOOSE bound17 \in CHOOSE bound18 \in
                    LET (*
                      @type: (({ field14: Seq(Int) }, Bool) => Set(Set({ field10: (Int -> Bool), field11: MODEL, field12: Str, field13: Set(Bool), field9: MODEL })));
                    *)
                    LocalOp21(parameter19, parameter20) ==
                      {(label22 ::
                        ({
                          filtered23 \in
                            [
                              terminalArg24 \in {"1"} |->
                                <<
                                  [
                                    indexedArg25 \in
                                      {[
                                        indexedArg26 \in {TRUE} |->
                                          <<[field15 |-> 1]>>
                                      ]} |->
                                      {[field9 |-> "value1_OF_MODEL",
                                        field10 |->
                                          [ indexedArg27 \in {1} |-> TRUE ],
                                        field11 |-> "value1_OF_MODEL",
                                        field12 |-> "1",
                                        field13 |-> {TRUE}]}
                                  ]
                                >>
                            ][
                              parameter14
                            ][
                              <<1>>[1]
                            ][
                              <<
                                [
                                  terminalArg28 \in {TRUE} |->
                                    <<[field15 |-> 1]>>
                                ]
                              >>[
                                <<1>>[1]
                              ]
                            ]:
                            [field3 |-> \A q29 \in {TRUE}: q29]["field3"]
                        }
                          \intersect ({[field9 |-> Head(<<"default_OF_MODEL">>),
                            field10 |->
                              LET (*
                                @type: ((MODEL, MODEL, Str, Int, Bool) => (Int -> Bool));
                              *)
                              LocalOp35(parameter30, parameter31, parameter32, parameter33,
                              parameter34) ==
                                label36 ::
                                  [ terminalArg37 \in {1} |-> parameter20 ]
                              IN
                              [
                                terminalArg38 \in {TRUE} |->
                                  [ terminalArg39 \in {1} |-> parameter20 ]
                              ][
                                FALSE
                              ],
                            field11 |->
                              [field16 |-> "default_OF_MODEL"]["field16"],
                            field12 |-> (SubSeq(<<"1">>, 1, 1))[<<1>>[1]],
                            field13 |-> {(1 >= 1)}]}
                            \ [
                              arg40 \in
                                <<
                                  {<<
                                    <<
                                      "1", [field17 |-> "value1_OF_MODEL",
                                        field18 |-> 1,
                                        field19 |-> 1], [field20 |-> TRUE,
                                        field21 |-> TRUE]
                                    >>
                                  >>}
                                >>[
                                  1
                                ] |->
                                IF parameter20
                                THEN {[field9 |-> "value1_OF_MODEL",
                                  field10 |-> [ indexedArg41 \in {1} |-> TRUE ],
                                  field11 |-> "value1_OF_MODEL",
                                  field12 |-> "1",
                                  field13 |-> {TRUE}]}
                                ELSE {[field9 |-> "value1_OF_MODEL",
                                  field10 |-> [ indexedArg42 \in {1} |-> TRUE ],
                                  field11 |-> "value1_OF_MODEL",
                                  field12 |-> "1",
                                  field13 |-> {TRUE}]}
                            ][
                              (LET (*
                                @type: ((((MODEL) => MODEL), MODEL) => Int);
                              *)
                              LocalOp45(parameter43(_), parameter44) ==
                                CASE FALSE -> 1 [] parameter20 -> 1
                              IN
                              LET (*
                                @type: (() => <<<<Str, { field17: MODEL, field18: Int, field19: Int }, { field20: Bool, field21: Bool }>>>>);
                              *)
                              LocalOp46 ==
                                <<
                                  <<
                                    var0, [field17 |-> "default_OF_MODEL",
                                      field18 |-> 1,
                                      field19 |-> 1], [field20 |-> FALSE,
                                      field21 |-> parameter20]
                                  >>
                                >>
                              IN
                              <<
                                <<
                                  "", [field17 |-> "default_OF_MODEL",
                                    field18 |-> 1,
                                    field19 |-> 1], [field20 |-> FALSE,
                                    field21 |-> parameter20]
                                >>
                              >>)
                            ])))}
                    IN
                    {{[field9 |-> "value1_OF_MODEL",
                      field10 |-> [ indexedArg47 \in {1} |-> TRUE ],
                      field11 |-> "value1_OF_MODEL",
                      field12 |-> "1",
                      field13 |-> {TRUE}]}}:
                      FALSE:
                      FALSE)}
                      /= {[field9 |-> "value1_OF_MODEL",
                        field10 |-> [ indexedArg48 \in {1} |-> TRUE ],
                        field11 |-> "value1_OF_MODEL",
                        field12 |-> "1",
                        field13 |-> {TRUE}]}
                      -> {TRUE}:
                    FALSE
                    -> [ terminalArg49 \in {"1"} |-> {"value1_OF_MODEL"} ])[
                  parameter14
                ]
              IN
              Append(<<<<<<<<{"1"}>>>>>>>>, <<<<<<{"1"}>>>>>>))),
              <<<<<<<<{"1"}>>>>>>>> }:
              FALSE),
            <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>>,
            <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>> }:
            FALSE),
          <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>>,
          <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>>,
          <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>>,
          <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>>,
          <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>> }:
          FALSE)[
          1
        ])))) EXCEPT
          ![1] = <<{"1"}, {"2"}, {"3"}>>
      ][
        1
      ]
    IN
    Head(<<{"1"}, {"2"}, {"3"}>>))

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (Head(<<
        <<
          { (Head((label50 :: <<"1", "2", "3">>))),
            (LET (*
              @type: ((Str) => (Bool -> { field28: Str, field29: { field22: Bool, field23: (Bool -> Str), field24: <<Bool>>, field25: Set(Bool), field26: MODEL, field27: Str } }));
            *)
            LocalOp52(parameter51) ==
              [
                [
                  terminalArg66 \in { TRUE, FALSE } |->
                    [field28 |-> "",
                      field29 |->
                        [field22 |-> FALSE,
                          field23 |->
                            [ terminalArg67 \in {TRUE} |-> parameter51 ],
                          field24 |-> <<FALSE>>,
                          field25 |-> {TRUE},
                          field26 |-> "default_OF_MODEL",
                          field27 |-> ""]]
                ] EXCEPT
                  ![~Head((CHOOSE bound53 \in { <<>>,
                    <<TRUE>>,
                    (LET (*
                      @type: ((Str, Int) => Set({ field30: Seq(MODEL) }));
                    *)
                    LocalOp56(parameter54, parameter55) ==
                      (Head((CHOOSE bound57 \in {(LET (*
                        @type: (((Seq((Bool -> Bool)) -> (<<Str>> -> <<Bool, Bool, MODEL>>))) => { field31: Seq(Seq(Set({ field30: Seq(MODEL) }))) });
                      *)
                      LocalOp59(parameter58) ==
                        IF (<<
                            (label60 ::
                              [field33 |-> FALSE,
                                field34 |->
                                  [
                                    terminalArg61 \in
                                      {<<
                                        <<"value1_OF_MODEL", <<TRUE>>>>, {{"1"}}
                                      >>} |->
                                      [field32 |-> FALSE]
                                  ],
                                field35 |-> parameter51])[
                              "field34"
                            ][
                              (label62 ::
                                <<<<"default_OF_MODEL", <<TRUE>>>>, {{"1"}}>>)
                            ]
                          >>[
                            1
                          ][
                            "field32"
                          ]
                            => ~([
                                terminalArg63 \in
                                  {[field36 |-> {"value1_OF_MODEL"},
                                    field37 |-> <<"value1_OF_MODEL">>]} |->
                                  <<FALSE>>
                              ][
                                [field36 |-> {"value1_OF_MODEL"},
                                  field37 |-> <<"value1_OF_MODEL">>]
                              ][
                                1
                              ]))
                        THEN [field31 |->
                            <<<<{[field30 |-> <<"value1_OF_MODEL">>]}>>>>]
                        ELSE [field31 |->
                            <<<<{[field30 |-> <<"value1_OF_MODEL">>]}>>>>]
                      IN
                      [field31 |-> <<<<{[field30 |-> <<"value1_OF_MODEL">>]}>>>>])}:
                        FALSE)[
                        "field31"
                      ]))[
                        parameter55
                      ]
                    IN
                    <<
                      "default_OF_MODEL", [
                        terminalArg64 \in {"1"} |->
                          <<<<TRUE>>, 1>>
                      ]
                    >>)[
                      2
                    ][
                      ""
                    ][
                      1
                    ] }:
                    FALSE))] =
                    [field28 |-> parameter51,
                      field29 |->
                        [field22 |-> FALSE,
                          field23 |->
                            [ terminalArg65 \in { TRUE, FALSE } |-> "" ],
                          field24 |-> <<FALSE>>,
                          field25 |-> { TRUE, FALSE },
                          field26 |-> "default_OF_MODEL",
                          field27 |-> parameter51]]
              ]
            IN
            [
              terminalArg68 \in { TRUE, FALSE } |->
                [field28 |-> "",
                  field29 |->
                    [field22 |-> FALSE,
                      field23 |-> [ terminalArg69 \in {TRUE} |-> "" ],
                      field24 |-> <<FALSE>>,
                      field25 |-> {TRUE},
                      field26 |-> "default_OF_MODEL",
                      field27 |-> ""]]
            ])[
              FALSE
            ][
              "field28"
            ],
            "" }
        >>, <<{ "1", "2", "3" }>>, <<{ "1", "2", "3" }>>, <<{ "1", "2", "3" }>>,
        <<{ "1", "2", "3" }>>, <<{ "1", "2", "3" }>>, <<{ "1", "2", "3" }>>
      >>))[
        1
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (var0'
            = (IF CHOOSE bound70 \in [
              arg71 \in
                IF Head(<<1, 2, 3>>)
                  < Head((Append((LET (*
                    @type: ((Str, Seq(Bool), Bool) => Seq(Seq(Int)));
                  *)
                  LocalOp75(parameter72, parameter73, parameter74) ==
                    (LET (*
                      @type: ((((Seq(Set(Str))) => (Seq(Str) -> Str)), MODEL, (({ field38: (Bool -> Bool), field39: Set(MODEL), field40: (Int -> Str), field41: Int, field42: Int }) => (Seq(Bool) -> <<MODEL, Str>>)), Str) => <<Seq(Seq(Int))>>);
                    *)
                    LocalOp80(parameter76(_), parameter77, parameter78(_), parameter79) ==
                      label81 ::
                        (IF (CHOOSE bound82 \in CASE parameter74
                            -> (CASE parameter74
                                -> CASE parameter74
                                    -> Tail((Append((SubSeq(<<
                                      <<<<{1}>>>>, <<<<{2}>>>>, <<<<{3}>>>>
                                    >>[
                                      1
                                    ], <<1>>[1], (1 \div 1))), ((LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp83 == parameter77
                                    IN
                                    Append((LET (*
                                      @type: ((Str, { field43: <<Bool, Int>>, field44: <<<<Str>>>>, field45: Str, field46: <<Int, <<Bool, Bool, Int, Bool>>, Int>> }) => Int);
                                    *)
                                    LocalOp86(parameter84, parameter85) == 1
                                    IN
                                    LET (*
                                      @type: (({ field47: Bool }, Bool, Bool) => <<Int, Seq(Seq(Str)), Int>>);
                                    *)
                                    LocalOp90(parameter87, parameter88, parameter89) ==
                                      <<1, <<<<"1">>, <<"2">>, <<"3">>>>, 1>>
                                    IN
                                    LET (*
                                      @type: (((Str -> <<Set(Bool)>>), { field48: <<Set(Str)>> }) => Seq(Set(Int)));
                                    *)
                                    LocalOp93(parameter91, parameter92) ==
                                      <<{1}, {2}, {3}>>
                                    IN
                                    <<{1}, {2}, {3}>>), <<{1}, {2}, {3}>>[1])))))[
                                      (label94 ::
                                        ((1 - 1)
                                          \div [
                                            terminalArg95 \in { "1", "2", "3" } |->
                                              1
                                          ][
                                            parameter79
                                          ]))
                                    ])
                                  [] 0 > 2
                                    -> label96 ::
                                      (label97 ::
                                        (label98 ::
                                          (CHOOSE bound99 \in { <<
                                              [
                                                indexedArg100 \in {"1"} |->
                                                  [field49 |-> "1"]
                                              ], <<{1}>>
                                            >>,
                                            <<
                                              [
                                                indexedArg101 \in {"2"} |->
                                                  [field49 |-> "2"]
                                              ], <<{2}>>
                                            >>,
                                            <<
                                              [
                                                indexedArg102 \in {"3"} |->
                                                  [field49 |-> "3"]
                                              ], <<{3}>>
                                            >> }:
                                            parameter74)))[
                                        2
                                      ]
                                  [] OTHER -> <<{1}, {2}, {3}>>)[
                              (CASE [field50 |->
                                    LET (*
                                      @type: (() => Str);
                                    *)
                                    LocalOp103 ==
                                      [field53 |-> parameter72,
                                        field54 |->
                                          { [
                                              indexedArg104 \in {1} |->
                                                "value1_OF_MODEL"
                                            ],
                                            [
                                              indexedArg105 \in {2} |->
                                                "value2_OF_MODEL"
                                            ],
                                            [
                                              indexedArg106 \in {3} |->
                                                "value3_OF_MODEL"
                                            ] },
                                        field55 |-> FALSE][
                                        "field53"
                                      ]
                                    IN
                                    parameter79,
                                  field51 |->
                                    Append(<<
                                      <<"value1_OF_MODEL">>, <<
                                        "value2_OF_MODEL"
                                      >>
                                    >>, <<"value1_OF_MODEL", "value2_OF_MODEL">>)
                                      \o (<<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>
                                        \o <<
                                          <<"value1_OF_MODEL">>, <<
                                            "value2_OF_MODEL"
                                          >>
                                        >>),
                                  field52 |->
                                    LET (*
                                      @type: ((Int) => (Str -> Bool));
                                    *)
                                    LocalOp108(parameter107) ==
                                      [
                                        arg109 \in { "1", "2", "3" } |->
                                          parameter74
                                      ]
                                    IN
                                    LET (*
                                      @type: (() => (Str -> Bool));
                                    *)
                                    LocalOp110 == LocalOp108(1)
                                    IN
                                    <<
                                      [
                                        terminalArg111 \in { "1", "2", "3" } |->
                                          FALSE
                                      ]
                                    >>[
                                      1
                                    ]][
                                  "field52"
                                ][
                                  (CASE (CHOOSE bound112 \in { { [field56 |->
                                            [
                                              indexedArg113 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg114 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg115 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] },
                                      { [field56 |->
                                            [
                                              indexedArg116 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg117 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg118 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] },
                                      { [field56 |->
                                            [
                                              indexedArg119 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg120 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg121 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] },
                                      { [field56 |->
                                            [
                                              indexedArg122 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg123 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg124 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] },
                                      { [field56 |->
                                            [
                                              indexedArg125 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg126 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg127 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] },
                                      { [field56 |->
                                            [
                                              indexedArg128 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg129 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg130 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] },
                                      { [field56 |->
                                            [
                                              indexedArg131 \in
                                                {"value1_OF_MODEL"} |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> "1"],
                                        [field56 |->
                                            [
                                              indexedArg132 \in
                                                {"value2_OF_MODEL"} |->
                                                2
                                            ],
                                          field57 |-> 2,
                                          field58 |-> "2"],
                                        [field56 |->
                                            [
                                              indexedArg133 \in
                                                {"value3_OF_MODEL"} |->
                                                3
                                            ],
                                          field57 |-> 3,
                                          field58 |-> "3"] } }:
                                      parameter74)
                                      \subseteq { (Head(<<
                                          [field56 |->
                                              [
                                                indexedArg134 \in
                                                  {"value1_OF_MODEL"} |->
                                                  1
                                              ],
                                            field57 |-> 1,
                                            field58 |-> "1"], [field56 |->
                                              [
                                                indexedArg135 \in
                                                  {"value2_OF_MODEL"} |->
                                                  2
                                              ],
                                            field57 |-> 2,
                                            field58 |-> "2"], [field56 |->
                                              [
                                                indexedArg136 \in
                                                  {"value3_OF_MODEL"} |->
                                                  3
                                              ],
                                            field57 |-> 3,
                                            field58 |-> "3"]
                                        >>)),
                                        [field59 |->
                                            [field56 |->
                                                [
                                                  terminalArg137 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    1
                                                ],
                                              field57 |-> 1,
                                              field58 |-> var0]][
                                          "field59"
                                        ],
                                        [field56 |->
                                            [
                                              terminalArg138 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> ""],
                                        (LET (*
                                          @type: (() => { field56: (MODEL -> Int), field57: Int, field58: Str });
                                        *)
                                        LocalOp139 ==
                                          [field56 |->
                                              [
                                                terminalArg140 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ],
                                            field57 |-> 1,
                                            field58 |-> parameter79]
                                        IN
                                        LET (*
                                          @type: (({ field60: MODEL }, Bool) => { field56: (MODEL -> Int), field57: Int, field58: Str });
                                        *)
                                        LocalOp143(parameter141, parameter142) ==
                                          [field56 |->
                                              [
                                                terminalArg144 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ],
                                            field57 |-> 1,
                                            field58 |-> parameter72]
                                        IN
                                        LET (*
                                          @type: (() => { field61: Str, field62: Seq(Str), field63: { field64: (Str -> Bool) } });
                                        *)
                                        LocalOp145 ==
                                          [field61 |-> var0,
                                            field62 |-> <<"1", "2", "3">>,
                                            field63 |->
                                              [field64 |->
                                                  [
                                                    terminalArg146 \in
                                                      { "1", "2", "3" } |->
                                                      parameter74
                                                  ]]]
                                        IN
                                        LET (*
                                          @type: (() => { field65: (Int -> Set(Str)), field66: MODEL });
                                        *)
                                        LocalOp147 ==
                                          [field65 |->
                                              [
                                                terminalArg148 \in { 1, 2, 3 } |->
                                                  { "1", "2", "3" }
                                              ],
                                            field66 |-> "default_OF_MODEL"]
                                        IN
                                        [field56 |->
                                            [
                                              terminalArg149 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> ""]),
                                        (Head(<<
                                          [field56 |->
                                              [
                                                indexedArg150 \in
                                                  {"value1_OF_MODEL"} |->
                                                  1
                                              ],
                                            field57 |-> 1,
                                            field58 |-> "1"], [field56 |->
                                              [
                                                indexedArg151 \in
                                                  {"value2_OF_MODEL"} |->
                                                  2
                                              ],
                                            field57 |-> 2,
                                            field58 |-> "2"], [field56 |->
                                              [
                                                indexedArg152 \in
                                                  {"value3_OF_MODEL"} |->
                                                  3
                                              ],
                                            field57 |-> 3,
                                            field58 |-> "3"]
                                        >>)),
                                        (label153 ::
                                          [field56 |->
                                              [
                                                terminalArg154 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ],
                                            field57 |-> 1,
                                            field58 |-> parameter79]),
                                        [field56 |->
                                            [
                                              terminalArg155 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                1
                                            ],
                                          field57 |-> 1,
                                          field58 |-> parameter72] }
                                      -> parameter72
                                    [] [field67 |->
                                        Head(<<
                                          <<
                                            1, {1}, [field68 |-> "1",
                                              field69 |-> 1,
                                              field70 |-> 1], "1"
                                          >>, <<
                                            2, {2}, [field68 |-> "2",
                                              field69 |-> 2,
                                              field70 |-> 2], "2"
                                          >>, <<
                                            3, {3}, [field68 |-> "3",
                                              field69 |-> 3,
                                              field70 |-> 3], "3"
                                          >>
                                        >>),
                                      field71 |->
                                        IF FALSE
                                        THEN [field72 |->
                                            [
                                              terminalArg156 \in { 1, 2, 3 } |->
                                                parameter74
                                            ],
                                          field73 |-> var0,
                                          field74 |-> 1]
                                        ELSE [field72 |->
                                            [
                                              terminalArg157 \in { 1, 2, 3 } |->
                                                FALSE
                                            ],
                                          field73 |-> "",
                                          field74 |-> 1],
                                      field75 |-> parameter74]
                                      /= (LET (*
                                        @type: (() => Seq({ field67: <<Int, Set(Int), { field68: Str, field69: Int, field70: Int }, Str>>, field71: { field72: (Int -> Bool), field73: Str, field74: Int }, field75: Bool }));
                                      *)
                                      LocalOp158 ==
                                        <<
                                          [field67 |->
                                              <<
                                                1, {1}, [field68 |-> "1",
                                                  field69 |-> 1,
                                                  field70 |-> 1], "1"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg159 \in {1} |->
                                                      TRUE
                                                  ],
                                                field73 |-> "1",
                                                field74 |-> 1],
                                            field75 |-> TRUE], [field67 |->
                                              <<
                                                2, {2}, [field68 |-> "2",
                                                  field69 |-> 2,
                                                  field70 |-> 2], "2"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg160 \in {2} |->
                                                      FALSE
                                                  ],
                                                field73 |-> "2",
                                                field74 |-> 2],
                                            field75 |-> FALSE], [field67 |->
                                              <<
                                                3, {3}, [field68 |-> "3",
                                                  field69 |-> 3,
                                                  field70 |-> 3], "3"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg161 \in {3} |->
                                                      TRUE
                                                  ],
                                                field73 |-> "3",
                                                field74 |-> 3],
                                            field75 |-> TRUE]
                                        >>
                                      IN
                                      LET (*
                                        @type: ((Seq(Str), Int, Int) => Int);
                                      *)
                                      LocalOp165(parameter162, parameter163, parameter164) ==
                                        parameter164
                                      IN
                                      LET (*
                                        @type: (() => Seq({ field67: <<Int, Set(Int), { field68: Str, field69: Int, field70: Int }, Str>>, field71: { field72: (Int -> Bool), field73: Str, field74: Int }, field75: Bool }));
                                      *)
                                      LocalOp166 ==
                                        <<
                                          [field67 |->
                                              <<
                                                1, {1}, [field68 |-> "1",
                                                  field69 |-> 1,
                                                  field70 |-> 1], "1"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg167 \in {1} |->
                                                      TRUE
                                                  ],
                                                field73 |-> "1",
                                                field74 |-> 1],
                                            field75 |-> TRUE], [field67 |->
                                              <<
                                                2, {2}, [field68 |-> "2",
                                                  field69 |-> 2,
                                                  field70 |-> 2], "2"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg168 \in {2} |->
                                                      FALSE
                                                  ],
                                                field73 |-> "2",
                                                field74 |-> 2],
                                            field75 |-> FALSE], [field67 |->
                                              <<
                                                3, {3}, [field68 |-> "3",
                                                  field69 |-> 3,
                                                  field70 |-> 3], "3"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg169 \in {3} |->
                                                      TRUE
                                                  ],
                                                field73 |-> "3",
                                                field74 |-> 3],
                                            field75 |-> TRUE]
                                        >>
                                      IN
                                      LET (*
                                        @type: (() => Seq({ field67: <<Int, Set(Int), { field68: Str, field69: Int, field70: Int }, Str>>, field71: { field72: (Int -> Bool), field73: Str, field74: Int }, field75: Bool }));
                                      *)
                                      LocalOp170 ==
                                        <<
                                          [field67 |->
                                              <<
                                                1, {1}, [field68 |-> "1",
                                                  field69 |-> 1,
                                                  field70 |-> 1], "1"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg171 \in {1} |->
                                                      TRUE
                                                  ],
                                                field73 |-> "1",
                                                field74 |-> 1],
                                            field75 |-> TRUE], [field67 |->
                                              <<
                                                2, {2}, [field68 |-> "2",
                                                  field69 |-> 2,
                                                  field70 |-> 2], "2"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg172 \in {2} |->
                                                      FALSE
                                                  ],
                                                field73 |-> "2",
                                                field74 |-> 2],
                                            field75 |-> FALSE], [field67 |->
                                              <<
                                                3, {3}, [field68 |-> "3",
                                                  field69 |-> 3,
                                                  field70 |-> 3], "3"
                                              >>,
                                            field71 |->
                                              [field72 |->
                                                  [
                                                    indexedArg173 \in {3} |->
                                                      TRUE
                                                  ],
                                                field73 |-> "3",
                                                field74 |-> 3],
                                            field75 |-> TRUE]
                                        >>
                                      IN
                                      <<
                                        [field67 |->
                                            <<
                                              1, {1}, [field68 |-> "1",
                                                field69 |-> 1,
                                                field70 |-> 1], "1"
                                            >>,
                                          field71 |->
                                            [field72 |->
                                                [
                                                  indexedArg174 \in {1} |->
                                                    TRUE
                                                ],
                                              field73 |-> "1",
                                              field74 |-> 1],
                                          field75 |-> TRUE], [field67 |->
                                            <<
                                              2, {2}, [field68 |-> "2",
                                                field69 |-> 2,
                                                field70 |-> 2], "2"
                                            >>,
                                          field71 |->
                                            [field72 |->
                                                [
                                                  indexedArg175 \in {2} |->
                                                    FALSE
                                                ],
                                              field73 |-> "2",
                                              field74 |-> 2],
                                          field75 |-> FALSE], [field67 |->
                                            <<
                                              3, {3}, [field68 |-> "3",
                                                field69 |-> 3,
                                                field70 |-> 3], "3"
                                            >>,
                                          field71 |->
                                            [field72 |->
                                                [
                                                  indexedArg176 \in {3} |->
                                                    TRUE
                                                ],
                                              field73 |-> "3",
                                              field74 |-> 3],
                                          field75 |-> TRUE]
                                      >>)[
                                        1
                                      ]
                                      -> parameter79)
                                ]
                                  => parameter74
                                  -> 1)
                            ]:
                          FALSE)
                          > 1
                        THEN <<<<<<<<1>>, <<2>>, <<3>>>>>>>>
                        ELSE <<<<<<<<1>>, <<2>>, <<3>>>>>>>>)[
                          1
                        ]
                    IN
                    <<<<<<1>>, <<2>>, <<3>>>>>>)[
                      1
                    ]
                  IN
                  <<<<1>>, <<2>>, <<3>>>>)[
                    1
                  ], 1)))
                    \div 1
                THEN { 1, 2, 3 }
                ELSE { 1, 2, 3 } |->
                { TRUE, FALSE }
            ][
              1
            ]:
              bound70
            THEN <<
              <<<<<<"1">>>>, {<<"1">>}>>, <<<<<<"2">>>>, {<<"2">>}>>, <<
                <<<<"3">>>>, {<<"3">>}
              >>
            >>
            ELSE <<
              <<<<<<"1">>>>, {<<"1">>}>>, <<<<<<"2">>>>, {<<"2">>}>>, <<
                <<<<"3">>>>, {<<"3">>}
              >>
            >>)[
              1
            ][
              1
            ][
              1
            ][
              1
            ]
          \/ var0' = "")
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == [ terminalArg1 \in { "1", "2", "3" } |-> FALSE ][var0]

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
