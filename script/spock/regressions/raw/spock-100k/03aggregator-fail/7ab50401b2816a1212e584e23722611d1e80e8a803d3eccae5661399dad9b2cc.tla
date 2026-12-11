------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(<<Set(Str), { field0: MODEL, field1: Int, field2: MODEL }>>);
  *)
  var0

VARIABLE
  (*
    @type: Str;
  *)
  var1

VARIABLE
  (*
    @type: Bool;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (label3 ::
        (DOMAIN (label4 ::
          <<
            [
              indexedArg5 \in
                {<<
                  {"1"}, [field0 |-> "value1_OF_MODEL",
                    field1 |-> 1,
                    field2 |-> "value1_OF_MODEL"]
                >>} |->
                TRUE
            ], [
              indexedArg6 \in
                {<<
                  {"2"}, [field0 |-> "value2_OF_MODEL",
                    field1 |-> 2,
                    field2 |-> "value2_OF_MODEL"]
                >>} |->
                FALSE
            ], [
              indexedArg7 \in
                {<<
                  {"3"}, [field0 |-> "value3_OF_MODEL",
                    field1 |-> 3,
                    field2 |-> "value3_OF_MODEL"]
                >>} |->
                TRUE
            ]
          >>[
            (LET (*@type: (() => Seq(Int)); *) LocalOp8 == Tail(<<1, 2, 3>>) IN
            LET (*
              @type: ((Set(Set(MODEL))) => MODEL);
            *)
            LocalOp10(parameter9) ==
              IF (IF (Tail((Append([
                (Head([field5 |->
                    <<[field4 |-> <<TRUE>>], [field4 |-> <<FALSE>>]>>,
                  field6 |-> { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }][
                  "field5"
                ])) EXCEPT
                  !["field4"] =
                    CHOOSE bound11 \in ([
                      arg12 \in
                        { [
                            (IF (\A q13 \in ({ (IF IsFiniteSet(<<
                                (Head(<<
                                  {<<
                                    [field14 |-> [field15 |-> "1"],
                                      field16 |-> <<"1">>]
                                  >>}, {<<
                                    [field14 |-> [field15 |-> "2"],
                                      field16 |-> <<"2">>]
                                  >>}, {<<
                                    [field14 |-> [field15 |-> "3"],
                                      field16 |-> <<"3">>]
                                  >>}
                                >>)), (Len(<<
                                  [ indexedArg14 \in {"1"} |-> TRUE ], [
                                    indexedArg15 \in {"2"} |->
                                      FALSE
                                  ], [ indexedArg16 \in {"3"} |-> TRUE ]
                                >>))
                              >>[
                                1
                              ])
                              THEN (IF Head(<<
                                "value1_OF_MODEL", "value2_OF_MODEL"
                              >>)
                                \notin DOMAIN ([
                                  terminalArg17 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    "default_OF_MODEL"
                                ])
                              THEN [
                                [
                                  terminalArg18 \in { "1", "2", "3" } |->
                                    [
                                      terminalArg19 \in
                                        {{[ indexedArg20 \in {"1"} |-> "1" ]}} |->
                                        ""
                                    ]
                                ] EXCEPT
                                  ![""] =
                                    [
                                      terminalArg21 \in
                                        { {[ indexedArg22 \in {"1"} |-> "1" ]},
                                          {[ indexedArg23 \in {"2"} |-> "2" ]},
                                          {[ indexedArg24 \in {"3"} |-> "3" ]} } |->
                                        ""
                                    ]
                              ][
                                <<"1", "2", "3">>[1]
                              ]
                              ELSE (CASE FALSE
                                  -> [field17 |-> "",
                                    field18 |->
                                      [
                                        terminalArg25 \in
                                          { {[ indexedArg26 \in {"1"} |-> "1" ]},
                                            {[ indexedArg27 \in {"2"} |-> "2" ]},
                                            {[ indexedArg28 \in {"3"} |-> "3" ]}
                                          } |->
                                          ""
                                      ]]
                                [] OTHER
                                  -> [field17 |-> "",
                                    field18 |->
                                      [
                                        terminalArg29 \in
                                          { {[ indexedArg30 \in {"1"} |-> "1" ]},
                                            {[ indexedArg31 \in {"2"} |-> "2" ]},
                                            {[ indexedArg32 \in {"3"} |-> "3" ]}
                                          } |->
                                          ""
                                      ]])[
                                "field18"
                              ])[
                                (Head(<<
                                  <<{[ indexedArg33 \in {"1"} |-> "1" ]}>>, <<
                                    {[ indexedArg34 \in {"2"} |-> "2" ]}
                                  >>, <<{[ indexedArg35 \in {"3"} |-> "3" ]}>>
                                >>)
                                  \o SubSeq(<<
                                    {[ indexedArg36 \in {"1"} |-> "1" ]}, {[
                                      indexedArg37 \in {"2"} |->
                                        "2"
                                    ]}, {[ indexedArg38 \in {"3"} |-> "3" ]}
                                  >>, 1, 1))[
                                  (LET (*
                                    @type: ((Int) => Int);
                                  *)
                                  LocalOp40(parameter39) ==
                                    LET (*
                                      @type: (({ field19: <<Str, Seq(Bool), { field20: Bool }>>, field21: Set(MODEL) }, Bool, Set(Seq((Bool -> Int)))) => <<{ field22: <<Int, Bool, MODEL, Bool>>, field23: Str }>>);
                                    *)
                                    LocalOp44(parameter41, parameter42, parameter43) ==
                                      <<
                                        [field22 |->
                                            <<
                                              parameter39, parameter42, "default_OF_MODEL",
                                              FALSE
                                            >>,
                                          field23 |-> ""]
                                      >>
                                    IN
                                    LET (*
                                      @type: (({ field24: ({ field25: Str, field26: MODEL } -> Int) }) => Int);
                                    *)
                                    LocalOp46(parameter45) == 1
                                    IN
                                    parameter39
                                  IN
                                  LET (*
                                    @type: ((Set(Set(Seq(Bool))), Int) => <<Seq(<<Str>>), Str, (<<Str>> -> MODEL), Int, Bool>>);
                                  *)
                                  LocalOp49(parameter47, parameter48) ==
                                    <<
                                      <<<<"1">>, <<"2">>, <<"3">>>>, "", [
                                        terminalArg50 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          "default_OF_MODEL"
                                      ], 1, FALSE
                                    >>
                                  IN
                                  LET (*
                                    @type: ((({ field27: Seq(Int) } -> Int), Str, <<Set(Int)>>, Int) => Bool);
                                  *)
                                  LocalOp55(parameter51, parameter52, parameter53,
                                  parameter54) ==
                                    FALSE
                                  IN
                                  LET (*@type: (() => Int); *) LocalOp56 == 1 IN
                                  1)
                                ]
                              ]
                              ELSE Head(((IF FALSE
                              THEN <<
                                1, <<
                                  <<1, 2, 3>>, [
                                    terminalArg57 \in { TRUE, FALSE } |->
                                      1
                                  ], { 1, 2, 3 }, 1, [field28 |-> 1,
                                    field29 |-> FALSE]
                                >>, [
                                  terminalArg58 \in { "1", "2", "3" } |->
                                    ""
                                ], <<"1", "2", "3">>, [
                                  terminalArg59 \in
                                    { [ indexedArg60 \in {1} |-> "1" ],
                                      [ indexedArg61 \in {2} |-> "2" ],
                                      [ indexedArg62 \in {3} |-> "3" ] } |->
                                    [ terminalArg63 \in {"1"} |-> "" ]
                                ]
                              >>
                              ELSE <<
                                1, <<
                                  <<1, 2, 3>>, [
                                    terminalArg64 \in { TRUE, FALSE } |->
                                      1
                                  ], { 1, 2, 3 }, 1, [field28 |-> 1,
                                    field29 |-> FALSE]
                                >>, [
                                  terminalArg65 \in { "1", "2", "3" } |->
                                    ""
                                ], <<"1", "2", "3">>, [
                                  terminalArg66 \in
                                    { [ indexedArg67 \in {1} |-> "1" ],
                                      [ indexedArg68 \in {2} |-> "2" ],
                                      [ indexedArg69 \in {3} |-> "3" ] } |->
                                    [ terminalArg70 \in {"1"} |-> "" ]
                                ]
                              >>)[
                                4
                              ]
                                \o ([field30 |-> <<"1", "2", "3">>]["field30"]
                                  \o Head(<<<<"1">>, <<"2">>, <<"3">>>>))))),
                              (LET (*
                                @type: (() => Str);
                              *)
                              LocalOp71 ==
                                CASE CASE <<
                                      "default_OF_MODEL", <<
                                        [
                                          indexedArg72 \in {1} |->
                                            "value1_OF_MODEL"
                                        ], [
                                          indexedArg73 \in {2} |->
                                            "value2_OF_MODEL"
                                        ], [
                                          indexedArg74 \in {3} |->
                                            "value3_OF_MODEL"
                                        ]
                                      >>, <<"default_OF_MODEL">>
                                    >>[
                                      1
                                    ]
                                      \notin Head(<<
                                        {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                      >>)
                                      -> \E q75 \in LET (*
                                        @type: ((Int) => MODEL);
                                      *)
                                      LocalOp77(parameter76) ==
                                        "default_OF_MODEL"
                                      IN
                                      LET (*
                                        @type: ((<<Int, Int, (Seq(Int) -> Str), Bool>>, Seq(Set({ field31: MODEL }))) => Set(Int));
                                      *)
                                      LocalOp80(parameter78, parameter79) ==
                                        { 1, 2, 3 }
                                      IN
                                      LET (*
                                        @type: (({ field32: Set({ field33: MODEL }) }) => Set(Int));
                                      *)
                                      LocalOp82(parameter81) == { 1, 2, 3 }
                                      IN
                                      LET (*
                                        @type: ((Set(<<{ field34: MODEL }>>)) => Set(Int));
                                      *)
                                      LocalOp84(parameter83) == { 1, 2, 3 }
                                      IN
                                      LET (*
                                        @type: (() => Set(Int));
                                      *)
                                      LocalOp85 == { 1, 2, 3 }
                                      IN
                                      { 1, 2, 3 }:
                                        FALSE <=> FALSE
                                    [] [field35 |-> { TRUE, FALSE }]["field35"]
                                      = <<{ TRUE, FALSE }, FALSE>>[1]
                                      -> [ <<TRUE, FALSE>> EXCEPT ![1] = FALSE ][
                                        (CHOOSE bound86 \in { 1, 2, 3 }: FALSE)
                                      ]
                                    [] CASE ~FALSE
                                        -> CHOOSE bound87 \in { TRUE, FALSE }:
                                          bound87
                                      [] OTHER -> <<TRUE, FALSE>>[1]
                                      -> [
                                        terminalArg88 \in
                                          { [field36 |-> "value1_OF_MODEL",
                                              field37 |-> <<"value1_OF_MODEL">>,
                                              field38 |->
                                                [field39 |-> {1},
                                                  field40 |-> "1",
                                                  field41 |-> "value1_OF_MODEL",
                                                  field42 |-> TRUE],
                                              field43 |-> <<<<TRUE>>>>,
                                              field44 |->
                                                [field45 |-> TRUE,
                                                  field46 |-> "1"]],
                                            [field36 |-> "value2_OF_MODEL",
                                              field37 |-> <<"value2_OF_MODEL">>,
                                              field38 |->
                                                [field39 |-> {2},
                                                  field40 |-> "2",
                                                  field41 |-> "value2_OF_MODEL",
                                                  field42 |-> FALSE],
                                              field43 |-> <<<<FALSE>>>>,
                                              field44 |->
                                                [field45 |-> FALSE,
                                                  field46 |-> "2"]],
                                            [field36 |-> "value3_OF_MODEL",
                                              field37 |-> <<"value3_OF_MODEL">>,
                                              field38 |->
                                                [field39 |-> {3},
                                                  field40 |-> "3",
                                                  field41 |-> "value3_OF_MODEL",
                                                  field42 |-> TRUE],
                                              field43 |-> <<<<TRUE>>>>,
                                              field44 |->
                                                [field45 |-> TRUE,
                                                  field46 |-> "3"]] } |->
                                          FALSE
                                      ][
                                        <<
                                          [field36 |-> "default_OF_MODEL",
                                            field37 |->
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>,
                                            field38 |->
                                              [field39 |-> { 1, 2, 3 },
                                                field40 |-> "",
                                                field41 |-> "default_OF_MODEL",
                                                field42 |-> FALSE],
                                            field43 |-> <<<<TRUE>>, <<FALSE>>>>,
                                            field44 |->
                                              [field45 |-> FALSE,
                                                field46 |-> ""]]
                                        >>[
                                          1
                                        ]
                                      ]
                                    -> <<
                                      [field50 |->
                                          [field47 |-> 1,
                                            field48 |-> "1",
                                            field49 |-> "1"]], [field50 |->
                                          [field47 |-> 2,
                                            field48 |-> "2",
                                            field49 |-> "2"]], [field50 |->
                                          [field47 |-> 3,
                                            field48 |-> "3",
                                            field49 |-> "3"]]
                                    >>[
                                      1
                                    ][
                                      "field50"
                                    ][
                                      "field48"
                                    ]
                                  [] LET (*
                                    @type: ((Seq(Bool)) => Bool);
                                  *)
                                  LocalOp90(parameter89) ==
                                    (IF FALSE
                                    THEN [
                                      terminalArg91 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        { <<"value1_OF_MODEL">>,
                                          <<"value2_OF_MODEL">> }
                                    ]
                                    ELSE [
                                      terminalArg92 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        { <<"value1_OF_MODEL">>,
                                          <<"value2_OF_MODEL">> }
                                    ])
                                      /= (IF FALSE
                                      THEN [
                                        terminalArg93 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          { <<"value1_OF_MODEL">>,
                                            <<"value2_OF_MODEL">> }
                                      ]
                                      ELSE [
                                        terminalArg94 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          { <<"value1_OF_MODEL">>,
                                            <<"value2_OF_MODEL">> }
                                      ])
                                  IN
                                  [ terminalArg95 \in { "1", "2", "3" } |-> 1 ][
                                    ""
                                  ]
                                    >= 1 * 1
                                    -> Head((Append((IF FALSE
                                    THEN <<"1", "2", "3">>
                                    ELSE <<"1", "2", "3">>), <<"">>[1])))
                                  [] FALSE
                                    -> CHOOSE bound96 \in { (Head(<<"1">>)),
                                      "",
                                      "" }:
                                      CHOOSE bound97 \in <<{TRUE}, {FALSE}>>[1]:
                                        [
                                          terminalArg98 \in
                                            { <<{TRUE}>>, <<{FALSE}>> } |->
                                            FALSE
                                        ][
                                          <<{TRUE}, {FALSE}>>
                                        ]
                                  [] FALSE
                                    /\ 5 <= 1 \div 1
                                    /\ (LET (*
                                      @type: (() => Set(Str));
                                    *)
                                    LocalOp99 == <<{"1"}, {"2"}, {"3"}>>[1]
                                    IN
                                    <<TRUE, FALSE>>[1])
                                    /\ [
                                      [field53 |->
                                          [field51 |-> FALSE,
                                            field52 |->
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }],
                                        field54 |-> FALSE] EXCEPT
                                        !["field54"] = FALSE
                                    ][
                                      "field54"
                                    ]
                                    /\ FALSE
                                    -> (Head((IF FALSE
                                    THEN <<<<"1">>, <<"2">>, <<"3">>>>
                                    ELSE <<<<"1">>, <<"2">>, <<"3">>>>)))[
                                      1
                                    ]
                                  [] OTHER
                                    -> [
                                      [
                                        terminalArg100 \in
                                          { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                                          <<"">>
                                      ][
                                        <<<<TRUE>>, <<FALSE>>>>
                                      ] EXCEPT
                                        ![1] = ""
                                    ][
                                      1
                                    ]
                              IN
                              LET (*
                                @type: ((Str) => MODEL);
                              *)
                              LocalOp102(parameter101) == "default_OF_MODEL"
                              IN
                              ""),
                              "",
                              "",
                              "",
                              "" }
                              \intersect { "1", "2", "3" })
                              \ { "1", "2", "3" }:
                              FALSE)
                              => FALSE
                            THEN [field7 |->
                                <<
                                  [field8 |-> "",
                                    field9 |-> FALSE,
                                    field10 |-> 1], [field11 |-> ""], [field12 |->
                                      ""], "", "", [field13 |-> ""], <<
                                    "1", "2", "3"
                                  >>, 1
                                >>]
                            ELSE [field7 |->
                                <<
                                  [field8 |-> "",
                                    field9 |-> FALSE,
                                    field10 |-> 1], [field11 |-> ""], [field12 |->
                                      ""], "", "", [field13 |-> ""], <<
                                    "1", "2", "3"
                                  >>, 1
                                >>]) EXCEPT
                              !["field7"] =
                                <<
                                  [field8 |-> "",
                                    field9 |-> FALSE,
                                    field10 |-> 1], [field11 |-> ""], [field12 |->
                                      ""], "", "", [field13 |-> ""], <<
                                    "1", "2", "3"
                                  >>, 1
                                >>
                          ],
                          [field7 |->
                              <<
                                [field8 |-> "", field9 |-> FALSE, field10 |-> 1],
                                [field11 |-> ""], [field12 |-> ""], "", "", [field13 |->
                                    ""], <<"1", "2", "3">>, 1
                              >>] } |->
                        <<{<<TRUE>>}, {<<FALSE>>}>>
                    ][
                      [field7 |->
                          <<
                            [field8 |-> "", field9 |-> FALSE, field10 |-> 1], [field11 |->
                                ""], [field12 |-> ""], "", "", [field13 |-> ""],
                            <<"1", "2", "3">>, 1
                          >>]
                    ]
                      \o <<{<<TRUE>>}, {<<FALSE>>}>>)[
                      1
                    ]:
                      FALSE
              ][
                "field4"
              ], FALSE))))[
                1
              ]
              THEN [field3 |-> FALSE]
              ELSE [field3 |-> FALSE])[
                "field3"
              ]
              THEN "default_OF_MODEL"
              ELSE "default_OF_MODEL"
            IN
            <<1, 2, 3>>)[
              1
            ]
          ])))
    /\ var1 = ""
    /\ var2 \in { TRUE, FALSE }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam103 \in {
        ({ {[field55 |-> "value1_OF_MODEL"]}, {[field55 |-> "value2_OF_MODEL"]} }):
          mapped104 \in {},
          mapped105 \in
            {
              filtered106 \in
                { { ((LET (*
                      @type: ((Str) => Set(<<<<Int>>, Str, Int>>));
                    *)
                    LocalOp108(parameter107) == {}
                    IN
                    <<
                      [field56 |->
                          [field57 |-> TRUE,
                            field58 |-> TRUE,
                            field59 |-> "value1_OF_MODEL",
                            field60 |-> "value1_OF_MODEL",
                            field61 |-> 1]], [field56 |->
                          [field57 |-> FALSE,
                            field58 |-> FALSE,
                            field59 |-> "value2_OF_MODEL",
                            field60 |-> "value2_OF_MODEL",
                            field61 |-> 2]], [field56 |->
                          [field57 |-> TRUE,
                            field58 |-> TRUE,
                            field59 |-> "value3_OF_MODEL",
                            field60 |-> "value3_OF_MODEL",
                            field61 |-> 3]]
                    >>)
                      \notin { (IF Head((Append([ arg109 \in {} |-> <<TRUE>> ][
                          (Tail((CASE var2 -> <<1>>
                            [] OTHER
                              -> SubSeq((CHOOSE bound110 \in {(label111 ::
                                [
                                  <<>> EXCEPT
                                    ![(CHOOSE bound112 \in {(Append(<<
                                      (CASE var2
                                          -> (IF \E q113 \in {{<<1>>}}: var2
                                          THEN LET (*
                                            @type: ((Bool, (({ field62: <<Bool>> }) => { field63: (Bool -> MODEL), field64: Str, field65: Bool, field66: Seq(Bool) })) => Seq(Seq(Seq(Seq(Int)))));
                                          *)
                                          LocalOp116(parameter114, parameter115(_)) ==
                                            <<<<<<<<1>>>>>>>>
                                          IN
                                          LET (*
                                            @type: (() => Seq(Seq(Seq(Seq(Int)))));
                                          *)
                                          LocalOp117 == <<<<<<<<1>>>>>>>>
                                          IN
                                          LET (*
                                            @type: (() => Seq(Seq(Seq(Seq(Int)))));
                                          *)
                                          LocalOp118 == <<<<<<<<1>>>>>>>>
                                          IN
                                          LET (*
                                            @type: ((Bool) => Seq(Seq(Seq(Seq(Int)))));
                                          *)
                                          LocalOp120(parameter119) ==
                                            <<<<<<<<1>>>>>>>>
                                          IN
                                          <<<<<<<<1>>>>>>>>
                                          ELSE Tail(<<<<<<<<1>>>>>>>>))[
                                            ((1 - 1) \div (1 \div 1))
                                          ])[
                                        (label121 ::
                                          (CASE var2
                                              -> 2
                                                * Cardinality({[field67 |-> "1"]})))
                                      ]
                                    >>[
                                      (-0)
                                    ], (Tail([
                                      (IF var2
                                      THEN label122 ::
                                        <<
                                          [field68 |->
                                              [
                                                terminalArg123 \in
                                                  {<<"value1_OF_MODEL">>} |->
                                                  {"value1_OF_MODEL"}
                                              ],
                                            field69 |-> <<1>>]
                                        >>
                                      ELSE CHOOSE bound124 \in {<<
                                        [field68 |->
                                            [
                                              terminalArg125 \in
                                                {<<"value1_OF_MODEL">>} |->
                                                {"value1_OF_MODEL"}
                                            ],
                                          field69 |-> <<1>>]
                                      >>}:
                                        <<FALSE>>[1]) EXCEPT
                                        ![1] =
                                          [
                                            terminalArg126 \in
                                              {<<
                                                [
                                                  indexedArg127 \in {{1}} |->
                                                    <<"1", 1, 1, TRUE, 1>>
                                                ]
                                              >>} |->
                                              <<
                                                [
                                                  terminalArg128 \in
                                                    {"value1_OF_MODEL"} |->
                                                    [field68 |->
                                                        [
                                                          terminalArg129 \in
                                                            {<<
                                                              "value1_OF_MODEL"
                                                            >>} |->
                                                            {"value1_OF_MODEL"}
                                                        ],
                                                      field69 |-> <<1>>]
                                                ]
                                              >>
                                          ][
                                            <<
                                              [
                                                terminalArg130 \in {{1}} |->
                                                  <<var1, 1, 1, var2, 1>>
                                              ]
                                            >>
                                          ][
                                            1
                                          ][
                                            (CASE Head(<<TRUE>>)
                                                -> [
                                                  terminalArg131 \in {1} |->
                                                    "default_OF_MODEL"
                                                ][
                                                  1
                                                ]
                                              [] \A q132 \in {[field70 |->
                                                  "value1_OF_MODEL"]}:
                                                FALSE
                                                -> [
                                                  terminalArg133 \in {TRUE} |->
                                                    "default_OF_MODEL"
                                                ][
                                                  var2
                                                ]
                                              [] OTHER
                                                -> <<"value1_OF_MODEL">>[1])
                                          ]
                                    ][
                                      1
                                    ][
                                      "field69"
                                    ]))))}:
                                      (label134(bound112) ::
                                        (Head(((LET (*
                                          @type: (() => { field72: ((MODEL -> MODEL) -> Str), field73: MODEL });
                                        *)
                                        LocalOp135 ==
                                          label136 ::
                                            (CHOOSE bound137 \in {[field72 |->
                                                [
                                                  terminalArg138 \in
                                                    {[
                                                      indexedArg139 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "value1_OF_MODEL"
                                                    ]} |->
                                                    ""
                                                ],
                                              field73 |-> "default_OF_MODEL"]}:
                                              FALSE <=> var2)
                                        IN
                                        LET (*
                                          @type: (() => Seq(Set(<<Bool>>)));
                                        *)
                                        LocalOp140 ==
                                          (IF 1 >= 1
                                          THEN <<[field74 |-> <<{<<TRUE>>}>>]>>[
                                            1
                                          ]
                                          ELSE IF FALSE
                                          THEN [field74 |-> <<{<<TRUE>>}>>]
                                          ELSE [field74 |-> <<{<<TRUE>>}>>])[
                                            "field74"
                                          ]
                                        IN
                                        <<>>)
                                          \o <<<<<<[field71 |-> {{"1"}}]>>>>>>[
                                            1
                                          ]))))[
                                        (label141(bound112) ::
                                          (SubSeq(<<
                                            <<
                                              [
                                                indexedArg142 \in {1} |->
                                                  <<1>>
                                              ]
                                            >>
                                          >>[
                                            1
                                          ], (1 % 1), 5)
                                            \o <<>>)[
                                            (IF CASE 1 > 1
                                                -> var2 \/ FALSE \/ var2
                                              [] FALSE \notin {TRUE}
                                                -> IF var2 THEN FALSE ELSE var2
                                              [] \A q143 \in {[
                                                indexedArg144 \in
                                                  {[field75 |-> "1",
                                                    field76 |->
                                                      [
                                                        indexedArg145 \in
                                                          {"value1_OF_MODEL"} |->
                                                          "1"
                                                      ]]} |->
                                                  1
                                              ]}:
                                                FALSE
                                                -> <<
                                                  [field77 |-> TRUE,
                                                    field78 |-> {"1"},
                                                    field79 |-> <<"1", 1, "1">>]
                                                >>
                                                  \notin {<<
                                                    [field77 |-> TRUE,
                                                      field78 |-> {"1"},
                                                      field79 |->
                                                        <<"1", 1, "1">>]
                                                  >>}
                                              [] OTHER -> 1 <= 1
                                            THEN LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp146 == 1 ^ 1
                                            IN
                                            LET (*
                                              @type: ((Str) => Int);
                                            *)
                                            LocalOp148(parameter147) == -1
                                            IN
                                            [ terminalArg149 \in {1} |-> 1 ][1]
                                            ELSE <<1>>[1] + (1 + 1))
                                          ][
                                            (LET (*
                                              @type: ((({ field80: Set(Int), field81: Seq(MODEL) } -> Set(Bool))) => Int);
                                            *)
                                            LocalOp151(parameter150) ==
                                              Head(<<>>)
                                            IN
                                            LET (*
                                              @type: ((Seq(Set(<<MODEL, MODEL>>)), <<Seq(Bool)>>, <<Int>>) => Int);
                                            *)
                                            LocalOp155(parameter152, parameter153,
                                            parameter154) ==
                                              (LET (*
                                                @type: (((({ field83: Str }) => Bool), Seq(((Bool -> Str) -> (Bool -> MODEL))), <<Bool, { field84: (Int -> Int) }, <<Bool>>>>, <<Set(MODEL)>>) => (Bool -> Str));
                                              *)
                                              LocalOp160(parameter156(_), parameter157,
                                              parameter158, parameter159) ==
                                                [
                                                  [
                                                    terminalArg161 \in {TRUE} |->
                                                      ""
                                                  ] EXCEPT
                                                    ![var2] = var1
                                                ]
                                              IN
                                              LET (*
                                                @type: (() => Int);
                                              *)
                                              LocalOp162 == 1 % 1
                                              IN
                                              Head(<<[field82 |-> 1]>>))[
                                                "field82"
                                              ]
                                            IN
                                            1)
                                          ])[
                                          1
                                        ]
                                      ]
                                        = [field71 |-> {{"1"}}])[
                                      1
                                    ][
                                      1
                                    ]] =
                                      1
                                ])}:
                                FALSE), 1, 1))))
                        ], var2)))
                        THEN <<
                          [field56 |->
                              [field57 |-> TRUE,
                                field58 |-> TRUE,
                                field59 |-> "value1_OF_MODEL",
                                field60 |-> "value1_OF_MODEL",
                                field61 |-> 1]]
                        >>
                        ELSE <<
                          [field56 |->
                              [field57 |-> TRUE,
                                field58 |-> TRUE,
                                field59 |-> "value1_OF_MODEL",
                                field60 |-> "value1_OF_MODEL",
                                field61 |-> 1]]
                        >>),
                        <<
                          [field56 |->
                              [field57 |-> TRUE,
                                field58 |-> TRUE,
                                field59 |-> "value1_OF_MODEL",
                                field60 |-> "value1_OF_MODEL",
                                field61 |-> 1]]
                        >>,
                        <<
                          [field56 |->
                              [field57 |-> TRUE,
                                field58 |-> TRUE,
                                field59 |-> "value1_OF_MODEL",
                                field60 |-> "value1_OF_MODEL",
                                field61 |-> 1]]
                        >> }),
                    FALSE,
                    var2 },
                  { TRUE, FALSE },
                  { TRUE, FALSE },
                  { TRUE, FALSE },
                  { TRUE, FALSE },
                  { TRUE, FALSE },
                  { TRUE, FALSE } }
                  \union { {TRUE}, {FALSE} }:
                FALSE
            }
      }
        \ { {{[field55 |-> "value1_OF_MODEL"]}},
          {{[field55 |-> "value2_OF_MODEL"]}} }:
        step < 5
          /\ var2
          /\ FALSE
          /\ var1' \in { "1", "2", "3" }
          /\ UNCHANGED (<<var0, var2>>)
          /\ step' = step + 1
          /\ var2))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv == step < 1

(*
  @type: (() => Bool);
*)
Fairness == TRUE

(*
  @type: (() => Bool);
*)
Spec == Init /\ []([Next]_(<<var0, var1, var2, step>>)) /\ Fairness

(*
  @type: (() => Bool);
*)
Prop == TRUE

(*
  @type: (() => Bool);
*)
Liveness == Fairness => Prop

================================================================================
