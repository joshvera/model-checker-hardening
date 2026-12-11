------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(MODEL);
  *)
  var0

VARIABLE
  (*
    @type: Bool;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, Bool, <<(Set(Bool) -> Int)>>) => (((MODEL -> Bool) -> Int) -> Set({ field0: Bool, field1: Bool })));
*)
Op5(parameter2, parameter3, parameter4) ==
  [
    arg6 \in
      {}
        \ (IF parameter3
        THEN (CHOOSE bound7 \in IF IF parameter2
        THEN \E q8 \in {(Head(((LET (*
          @type: ((Str, <<(<<Int>> -> Str)>>, Bool, Set((Set(Str) -> (Bool -> Bool))), Set(Seq(MODEL))) => Seq(<<MODEL>>));
        *)
        LocalOp14(parameter9, parameter10, parameter11, parameter12, parameter13) ==
          label15 ::
            (CASE Head((IF parameter11
              THEN Append((IF parameter3
              THEN IF parameter2
              THEN (CHOOSE bound16 \in (Head((Tail(<<
                <<
                  {<<
                    [
                      indexedArg17 \in {TRUE} |->
                        [
                          indexedArg18 \in
                            {<<
                              <<
                                [field4 |-> "1",
                                  field5 |-> 1,
                                  field6 |-> TRUE,
                                  field7 |-> "value1_OF_MODEL",
                                  field8 |-> TRUE,
                                  field9 |-> "value1_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<TRUE>>>>>>>>
                        ]
                    ]
                  >>}
                >>, <<
                  {<<
                    [
                      indexedArg19 \in {FALSE} |->
                        [
                          indexedArg20 \in
                            {<<
                              <<
                                [field4 |-> "2",
                                  field5 |-> 2,
                                  field6 |-> FALSE,
                                  field7 |-> "value2_OF_MODEL",
                                  field8 |-> FALSE,
                                  field9 |-> "value2_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<FALSE>>>>>>>>
                        ]
                    ]
                  >>}
                >>, <<
                  {<<
                    [
                      indexedArg21 \in {TRUE} |->
                        [
                          indexedArg22 \in
                            {<<
                              <<
                                [field4 |-> "3",
                                  field5 |-> 3,
                                  field6 |-> TRUE,
                                  field7 |-> "value3_OF_MODEL",
                                  field8 |-> TRUE,
                                  field9 |-> "value3_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<TRUE>>>>>>>>
                        ]
                    ]
                  >>}
                >>
              >>))))[
                (Cardinality({ 1, 2, 3 }) \div [field10 |-> 1]["field10"])
              ]:
                <<<<<<TRUE>>, "1">>, <<<<FALSE>>, "2">>, <<<<TRUE>>, "3">>>>[1][
                  1
                ][
                  ((LET (*
                    @type: (({ field11: <<Str, (Str -> Str), Bool>>, field12: (Bool -> Str), field13: Set(Seq(MODEL)) }, (Str -> MODEL)) => Int);
                  *)
                  LocalOp25(parameter23, parameter24) == 1
                  IN
                  1)
                    * [field14 |-> 1]["field14"])
                ])[
                (CHOOSE bound26 \in (CHOOSE bound27 \in { { 1, 2, 3 },
                  { 1, 2, 3 },
                  { 1, 2, 3 },
                  { 1, 2, 3 },
                  { 1, 2, 3 } }:
                  parameter3 <=> FALSE)
                  \ { (1 ^ 1),
                    (IF parameter11 THEN 1 ELSE 1),
                    (Len(<<<<1>>, <<2>>, <<3>>>>)),
                    (1 % 1),
                    1,
                    (Head(<<1, 2, 3>>)),
                    (1 \div 1) }:
                  (label28(bound26) :: { {TRUE}, {FALSE} })
                    \subseteq { {
                        (parameter2):
                          mapped29 \in
                            { [
                                indexedArg31 \in {"value1_OF_MODEL"} |->
                                  <<{TRUE}, {TRUE}>>
                              ],
                              [
                                indexedArg32 \in {"value2_OF_MODEL"} |->
                                  <<{FALSE}, {FALSE}>>
                              ] },
                          mapped30 \in { "value1_OF_MODEL", "value2_OF_MODEL" }
                      },
                      (CASE parameter3 -> { TRUE, FALSE }
                        [] FALSE -> { TRUE, FALSE }
                        [] parameter11 -> { TRUE, FALSE }) })
              ]
              ELSE CASE parameter2
                  -> CHOOSE bound33 \in IF IsFiniteSet(<<
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                  >>[
                    1
                  ])
                  THEN { [
                      indexedArg34 \in {TRUE} |->
                        [
                          indexedArg35 \in
                            {<<
                              <<
                                [field4 |-> "1",
                                  field5 |-> 1,
                                  field6 |-> TRUE,
                                  field7 |-> "value1_OF_MODEL",
                                  field8 |-> TRUE,
                                  field9 |-> "value1_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<TRUE>>>>>>>>
                        ]
                    ],
                    [
                      indexedArg36 \in {FALSE} |->
                        [
                          indexedArg37 \in
                            {<<
                              <<
                                [field4 |-> "2",
                                  field5 |-> 2,
                                  field6 |-> FALSE,
                                  field7 |-> "value2_OF_MODEL",
                                  field8 |-> FALSE,
                                  field9 |-> "value2_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<FALSE>>>>>>>>
                        ]
                    ],
                    [
                      indexedArg38 \in {TRUE} |->
                        [
                          indexedArg39 \in
                            {<<
                              <<
                                [field4 |-> "3",
                                  field5 |-> 3,
                                  field6 |-> TRUE,
                                  field7 |-> "value3_OF_MODEL",
                                  field8 |-> TRUE,
                                  field9 |-> "value3_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<TRUE>>>>>>>>
                        ]
                    ] }
                  ELSE { [
                      indexedArg40 \in {TRUE} |->
                        [
                          indexedArg41 \in
                            {<<
                              <<
                                [field4 |-> "1",
                                  field5 |-> 1,
                                  field6 |-> TRUE,
                                  field7 |-> "value1_OF_MODEL",
                                  field8 |-> TRUE,
                                  field9 |-> "value1_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<TRUE>>>>>>>>
                        ]
                    ],
                    [
                      indexedArg42 \in {FALSE} |->
                        [
                          indexedArg43 \in
                            {<<
                              <<
                                [field4 |-> "2",
                                  field5 |-> 2,
                                  field6 |-> FALSE,
                                  field7 |-> "value2_OF_MODEL",
                                  field8 |-> FALSE,
                                  field9 |-> "value2_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<FALSE>>>>>>>>
                        ]
                    ],
                    [
                      indexedArg44 \in {TRUE} |->
                        [
                          indexedArg45 \in
                            {<<
                              <<
                                [field4 |-> "3",
                                  field5 |-> 3,
                                  field6 |-> TRUE,
                                  field7 |-> "value3_OF_MODEL",
                                  field8 |-> TRUE,
                                  field9 |-> "value3_OF_MODEL"]
                              >>
                            >>} |->
                            <<<<<<<<TRUE>>>>>>>>
                        ]
                    ] }:
                    parameter2
              ELSE [
                terminalArg46 \in { TRUE, FALSE } |->
                  [
                    terminalArg47 \in
                      { <<
                          <<
                            [field4 |-> "1",
                              field5 |-> 1,
                              field6 |-> TRUE,
                              field7 |-> "value1_OF_MODEL",
                              field8 |-> TRUE,
                              field9 |-> "value1_OF_MODEL"]
                          >>
                        >>,
                        <<
                          <<
                            [field4 |-> "2",
                              field5 |-> 2,
                              field6 |-> FALSE,
                              field7 |-> "value2_OF_MODEL",
                              field8 |-> FALSE,
                              field9 |-> "value2_OF_MODEL"]
                          >>
                        >>,
                        <<
                          <<
                            [field4 |-> "3",
                              field5 |-> 3,
                              field6 |-> TRUE,
                              field7 |-> "value3_OF_MODEL",
                              field8 |-> TRUE,
                              field9 |-> "value3_OF_MODEL"]
                          >>
                        >> } |->
                      <<<<<<<<TRUE>>>>, <<<<FALSE>>>>>>>>
                  ]
              ])[
                parameter3
              ][
                <<
                  <<
                    [field4 |-> "1",
                      field5 |-> 1,
                      field6 |-> TRUE,
                      field7 |-> "value1_OF_MODEL",
                      field8 |-> TRUE,
                      field9 |-> "value1_OF_MODEL"]
                  >>, <<
                    [field4 |-> "2",
                      field5 |-> 2,
                      field6 |-> FALSE,
                      field7 |-> "value2_OF_MODEL",
                      field8 |-> FALSE,
                      field9 |-> "value2_OF_MODEL"]
                  >>, <<
                    [field4 |-> "3",
                      field5 |-> 3,
                      field6 |-> TRUE,
                      field7 |-> "value3_OF_MODEL",
                      field8 |-> TRUE,
                      field9 |-> "value3_OF_MODEL"]
                  >>
                >>
              ][
                1
              ], <<<<TRUE>>, <<FALSE>>>>)
              ELSE <<<<<<TRUE>>>>, <<<<FALSE>>>>>>)[
                1
              ][
                1
              ])
                -> [field3 |-> <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>])[
              "field3"
            ]
        IN
        Append(<<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, <<
          "default_OF_MODEL"
        >>)))))}:
          FALSE
        ELSE parameter2
        THEN { [field2 |-> <<{<<1>>}>>],
          [field2 |-> <<{<<2>>}>>],
          [field2 |-> <<{<<3>>}>>] }
        ELSE { [field2 |-> <<{<<1>>}>>],
          [field2 |-> <<{<<2>>}>>],
          [field2 |-> <<{<<3>>}>>] }:
          parameter3)[
          "field2"
        ]
        ELSE <<{ <<1>>, <<2>>, <<3>> }>>)[
          1
        ] |->
      [
        terminalArg48 \in
          { [
              indexedArg49 \in
                {[ indexedArg50 \in {"value1_OF_MODEL"} |-> TRUE ]} |->
                1
            ],
            [
              indexedArg51 \in
                {[ indexedArg52 \in {"value2_OF_MODEL"} |-> FALSE ]} |->
                2
            ],
            [
              indexedArg53 \in
                {[ indexedArg54 \in {"value3_OF_MODEL"} |-> TRUE ]} |->
                3
            ] } |->
          { [field0 |-> TRUE, field1 |-> TRUE],
            [field0 |-> FALSE, field1 |-> FALSE] }
      ]
  ][
    <<1, 2, 3>>
  ]

(*
  @type: (() => Bool);
*)
Act55 == var0' = {}

(*
  @type: ((Str, Seq(Int)) => Bool);
*)
Act58(actionArg56, actionArg57) ==
  var0'
    = { (IF (LET (*
        @type: (() => Set(Int));
      *)
      LocalOp59 ==
        (LET (*
          @type: ((MODEL) => Set(Str));
        *)
        LocalOp61(parameter60) ==
          { <<
              (LET (*
                @type: (({ field18: Seq(MODEL) }) => Str);
              *)
              LocalOp63(parameter62) ==
                [
                  arg64 \in
                    CHOOSE bound65 \in {{(LET (*
                      @type: ((Int, Seq(Int)) => Set(Seq((Int -> MODEL))));
                    *)
                    LocalOp68(parameter66, parameter67) ==
                      {<<
                        (Head((Tail(((CHOOSE bound69 \in {<<
                          [
                            indexedArg70 \in {TRUE} |->
                              [
                                indexedArg71 \in {"value1_OF_MODEL"} |->
                                  [ indexedArg72 \in {1} |-> "value1_OF_MODEL" ]
                              ]
                          ]
                        >>}:
                          CASE parameter66 >= 1 -> var1 [] OTHER -> FALSE)
                          \o [
                            [
                              <<
                                {[field19 |-> "1",
                                  field20 |-> TRUE,
                                  field21 |-> "1",
                                  field22 |-> "1"]}, <<
                                  [
                                    indexedArg73 \in {TRUE} |->
                                      [
                                        indexedArg74 \in {"value1_OF_MODEL"} |->
                                          [
                                            indexedArg75 \in {1} |->
                                              "value1_OF_MODEL"
                                          ]
                                      ]
                                  ]
                                >>
                              >> EXCEPT
                                ![2] =
                                  <<
                                    [
                                      indexedArg76 \in {TRUE} |->
                                        [
                                          indexedArg77 \in {"value1_OF_MODEL"} |->
                                            [
                                              indexedArg78 \in {1} |->
                                                "value1_OF_MODEL"
                                            ]
                                        ]
                                    ]
                                  >>
                            ] EXCEPT
                              ![1] =
                                {
                                  filtered79 \in
                                    {[field19 |-> "1",
                                      field20 |-> TRUE,
                                      field21 |-> "1",
                                      field22 |-> "1"]}:
                                    var1
                                }
                          ][
                            2
                          ])))))[
                          (LET (*
                            @type: (() => { field23: MODEL, field24: { field25: Seq(Int), field26: Bool, field27: Str, field28: Seq(Str), field29: Set(Bool), field30: <<Int, Str, Int, Str, Int>> } });
                          *)
                          LocalOp80 ==
                            Head(<<
                              [
                                <<
                                  [field23 |-> parameter60,
                                    field24 |->
                                      [field25 |-> parameter67,
                                        field26 |-> FALSE,
                                        field27 |-> actionArg56,
                                        field28 |-> <<"1">>,
                                        field29 |-> {TRUE},
                                        field30 |->
                                          <<
                                            parameter66, "", 1, actionArg56, parameter66
                                          >>]]
                                >> EXCEPT
                                  ![1] =
                                    LET (*
                                      @type: ((Seq(Set((Str -> Int))), ((Str -> { field31: Int }) -> MODEL)) => { field32: MODEL });
                                    *)
                                    LocalOp83(parameter81, parameter82) ==
                                      [field32 |-> "default_OF_MODEL"]
                                    IN
                                    LET (*
                                      @type: (({ field33: Str }) => { field23: MODEL, field24: { field25: Seq(Int), field26: Bool, field27: Str, field28: Seq(Str), field29: Set(Bool), field30: <<Int, Str, Int, Str, Int>> } });
                                    *)
                                    LocalOp85(parameter84) ==
                                      [field23 |-> parameter60,
                                        field24 |->
                                          [field25 |-> actionArg57,
                                            field26 |-> var1,
                                            field27 |-> "",
                                            field28 |-> <<"1">>,
                                            field29 |-> {TRUE},
                                            field30 |->
                                              <<
                                                1, actionArg56, parameter66, "",
                                                1
                                              >>]]
                                    IN
                                    LET (*
                                      @type: (() => { field23: MODEL, field24: { field25: Seq(Int), field26: Bool, field27: Str, field28: Seq(Str), field29: Set(Bool), field30: <<Int, Str, Int, Str, Int>> } });
                                    *)
                                    LocalOp86 ==
                                      [field23 |-> "default_OF_MODEL",
                                        field24 |->
                                          [field25 |-> <<1>>,
                                            field26 |-> FALSE,
                                            field27 |-> actionArg56,
                                            field28 |-> <<"1">>,
                                            field29 |-> {TRUE},
                                            field30 |->
                                              <<
                                                parameter66, "", 1, actionArg56,
                                                parameter66
                                              >>]]
                                    IN
                                    [field23 |-> parameter60,
                                      field24 |->
                                        [field25 |-> parameter67,
                                          field26 |-> var1,
                                          field27 |-> "",
                                          field28 |-> <<"1">>,
                                          field29 |-> {TRUE},
                                          field30 |->
                                            <<
                                              1, actionArg56, parameter66, "", 1
                                            >>]]
                              ][
                                1
                              ]
                            >>)
                          IN
                          Head((Head(<<>>)))
                            >= ((LET (*
                              @type: (({ field34: Seq(<<Int, Int, MODEL>>), field35: Int }) => ((MODEL -> Bool) -> Int));
                            *)
                            LocalOp88(parameter87) ==
                              [
                                terminalArg89 \in
                                  {[
                                    indexedArg90 \in {"value1_OF_MODEL"} |->
                                      TRUE
                                  ]} |->
                                  parameter66
                              ]
                            IN
                            [
                              terminalArg91 \in
                                {[
                                  indexedArg92 \in {"value1_OF_MODEL"} |->
                                    TRUE
                                ]} |->
                                1
                            ])[
                              [
                                terminalArg93 \in {{[field36 |-> {1}]}} |->
                                  [
                                    terminalArg94 \in {"value1_OF_MODEL"} |->
                                      FALSE
                                  ]
                              ][
                                {[field36 |-> {1}]}
                              ]
                            ]
                              * (IF <<<<{"1"}>>>> /= <<<<{"1"}>>>>
                              THEN parameter66 % 1
                              ELSE parameter66))
                              ^ ((IF CHOOSE bound95 \in {TRUE}: FALSE
                              THEN CHOOSE bound96 \in {1}: FALSE
                              ELSE parameter66)
                                % (CHOOSE bound97 \in {}: var1 => FALSE)))
                        ][
                          parameter60
                        ]
                      >>}
                    IN
                    label98 ::
                      (Seq({(CHOOSE bound99 \in {
                        filtered100 \in
                          (CASE var1
                              -> Head((Tail((IF IsFiniteSet({[
                                indexedArg101 \in {1} |->
                                  <<TRUE>>
                              ]})
                              THEN SubSeq(<<
                                {[ indexedArg102 \in {1} |-> "value1_OF_MODEL" ]}
                              >>, 1, 1)
                              ELSE CASE var1
                                  -> <<
                                    {[
                                      indexedArg103 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]}
                                  >>
                                [] FALSE
                                  -> <<
                                    {[
                                      indexedArg104 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]}
                                  >>
                                [] var1
                                  -> <<
                                    {[
                                      indexedArg105 \in {1} |->
                                        "value1_OF_MODEL"
                                    ]}
                                  >>))))
                            [] OTHER
                              -> [field37 |->
                                  [
                                    <<
                                      {[
                                        indexedArg106 \in {1} |->
                                          "value1_OF_MODEL"
                                      ]}
                                    >> EXCEPT
                                      ![1] =
                                        {[
                                          indexedArg107 \in {1} |->
                                            "value1_OF_MODEL"
                                        ]}
                                  ][
                                    actionArg57[1]
                                  ]][
                                "field37"
                              ]):
                          Cardinality({
                            (mapped111):
                              mapped108 \in UNION {var0},
                              mapped109 \in
                                {(CHOOSE bound113 \in {<<<<"value1_OF_MODEL">>>>}:
                                  FALSE)},
                              mapped110 \in UNION {{1}},
                              mapped111 \in
                                ({"value1_OF_MODEL"} \union var0)
                                  \ <<{"value1_OF_MODEL"}>>[1],
                              mapped112 \in
                                {(label114(filtered100) ::
                                  [field38 |-> <<{"1"}>>])}
                          })
                            >= Head(actionArg57)
                      }:
                        var1 <=> FALSE)})))}}:
                      var1 |->
                    [ terminalArg115 \in {"1"} |-> actionArg56 ]
                ][
                  {<<[ indexedArg116 \in {1} |-> "value1_OF_MODEL" ]>>}
                ][
                  ""
                ]
              IN
              actionArg56)
            >>[
              1
            ],
            "",
            actionArg56,
            "",
            actionArg56,
            "" }
        IN
        [field17 |->
            [
              terminalArg117 \in { TRUE, FALSE } |->
                <<
                  [field15 |-> <<{ 1, 2, 3 }>>], <<
                    [field16 |-> "default_OF_MODEL"]
                  >>, <<"default_OF_MODEL">>
                >>
            ]])[
          "field17"
        ][
          FALSE
        ][
          1
        ][
          "field15"
        ][
          1
        ]
      IN
      IsFiniteSet({ 1, 2, 3 }))
      THEN "default_OF_MODEL"
      ELSE "default_OF_MODEL"),
      "default_OF_MODEL",
      "default_OF_MODEL",
      "default_OF_MODEL",
      "default_OF_MODEL",
      "default_OF_MODEL" }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { (DOMAIN ([
          arg118 \in
            <<
              { "value1_OF_MODEL", "value2_OF_MODEL" }, { [field39 |->
                    "value1_OF_MODEL",
                  field40 |-> TRUE],
                [field39 |-> "value2_OF_MODEL", field40 |-> FALSE] }, ""
            >>[
              1
            ] |->
            {
              (<<"1", "2", "3">>):
                mapped119 \in
                  { (label122(arg118) ::
                      [ arg123 \in {arg118} |-> [field41 |-> FALSE]["field41"] ])[
                      (CASE (CHOOSE bound124 \in (LET (*
                          @type: ((Set(Set(Bool))) => { field42: <<MODEL, Bool>>, field43: Set(Seq(Bool)), field44: Set(MODEL) });
                        *)
                        LocalOp126(parameter125) ==
                          CHOOSE bound127 \in {(CHOOSE bound128 \in LET (*
                            @type: (() => Int);
                          *)
                          LocalOp129 ==
                            (CASE 0
                                < Len(<<(Head((Head(<<>>))[1]))>>)
                                  \div ((CASE (LET (*
                                      @type: ((Str) => { field48: Str, field49: <<Bool>> });
                                    *)
                                    LocalOp131(parameter130) ==
                                      CASE UNION {(DOMAIN <<
                                          [ terminalArg132 \in {"1"} |-> 1 ]
                                        >>)}
                                          /= [
                                            [ <<{1}>> EXCEPT ![1] = {1} ] EXCEPT
                                              ![-1] = {1}
                                          ][
                                            (CASE [field50 |-> FALSE]["field50"]
                                                -> Cardinality({[field51 |->
                                                    [field52 |-> <<TRUE>>,
                                                      field53 |-> "1",
                                                      field54 |->
                                                        [field55 |-> "1"],
                                                      field56 |-> TRUE,
                                                      field57 |-> <<"1">>],
                                                  field58 |-> TRUE]})
                                              [] label133 :: FALSE -> 65536)
                                          ]
                                          -> IF <<
                                              [
                                                terminalArg134 \in
                                                  {"value1_OF_MODEL"} |->
                                                  FALSE
                                              ], <<{1}, <<1>>>>
                                            >>[
                                              1
                                            ][
                                              (CASE FALSE -> "default_OF_MODEL"
                                                [] OTHER -> arg118)
                                            ]
                                          THEN [
                                            (IF FALSE
                                            THEN <<
                                              [field48 |-> parameter130,
                                                field49 |-> <<FALSE>>]
                                            >>
                                            ELSE <<
                                              [field48 |-> "",
                                                field49 |-> <<FALSE>>]
                                            >>)[
                                              1
                                            ] EXCEPT
                                              !["field48"] =
                                                CASE <<
                                                    [field59 |-> "1",
                                                      field60 |-> 1,
                                                      field61 |-> 1,
                                                      field62 |-> TRUE]
                                                  >>
                                                    \in {<<
                                                      [field59 |-> "1",
                                                        field60 |-> 1,
                                                        field61 |-> 1,
                                                        field62 |-> TRUE]
                                                    >>}
                                                    -> parameter130
                                                  [] {[
                                                    indexedArg135 \in
                                                      {[
                                                        indexedArg136 \in
                                                          {[
                                                            indexedArg137 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]} |->
                                                          [field63 |-> TRUE]
                                                      ]} |->
                                                      "1"
                                                  ]}
                                                    \subseteq {[
                                                      indexedArg138 \in
                                                        {[
                                                          indexedArg139 \in
                                                            {[
                                                              indexedArg140 \in
                                                                {TRUE} |->
                                                                "1"
                                                            ]} |->
                                                            [field63 |-> TRUE]
                                                        ]} |->
                                                        "1"
                                                    ]}
                                                    -> <<parameter130>>[1]
                                          ]
                                          ELSE [field48 |-> "",
                                            field49 |-> <<FALSE>>]
                                    IN
                                    [field48 |-> "", field49 |-> <<FALSE>>])[
                                      "field49"
                                    ][
                                      1
                                    ]
                                      -> 1)
                                    \div 1
                                    - 1)
                                -> [field45 |-> FALSE,
                                  field46 |-> <<"1">>,
                                  field47 |-> 1])[
                              "field47"
                            ]
                              - 1
                          IN
                          {[field42 |-> <<"value1_OF_MODEL", TRUE>>,
                            field43 |-> {<<TRUE>>},
                            field44 |-> {"value1_OF_MODEL"}]}:
                            FALSE)}:
                            FALSE
                        IN
                        [field42 |-> <<"default_OF_MODEL", FALSE>>,
                          field43 |-> {<<TRUE>>},
                          field44 |-> {"value1_OF_MODEL"}])[
                          "field43"
                        ]
                          \union {<<TRUE>>}:
                          FALSE)[
                          1
                        ]
                          -> arg118)
                    ],
                    FALSE,
                    FALSE,
                    FALSE,
                    FALSE,
                    FALSE },
                mapped120 \in { 1, 2, 3 },
                mapped121 \in
                  { [ indexedArg141 \in {<<"1">>} |-> <<"1">> ],
                    [ indexedArg142 \in {<<"2">>} |-> <<"2">> ],
                    [ indexedArg143 \in {<<"3">>} |-> <<"3">> ] }
            }
        ])),
        { "value1_OF_MODEL", "value2_OF_MODEL" },
        { "value1_OF_MODEL", "value2_OF_MODEL" },
        { "value1_OF_MODEL", "value2_OF_MODEL" },
        { "value1_OF_MODEL", "value2_OF_MODEL" },
        { "value1_OF_MODEL", "value2_OF_MODEL" },
        { "value1_OF_MODEL", "value2_OF_MODEL" } }
    /\ var1 = FALSE
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam144 \in {(CASE var1 -> label145 :: "pNSndWE")}:
        step < 5
          /\ (IF var1
          THEN var0'
              = {(IF var1
              THEN Head((Tail((Head((CHOOSE bound146 \in LET (*
                @type: (({ field64: (Int -> Str), field65: { field66: (Int -> MODEL) } }, MODEL, Int) => Set(Seq(Seq(MODEL))));
              *)
              LocalOp150(parameter147, parameter148, parameter149) ==
                { <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>> }
              IN
              {[
                arg151 \in
                  { (Head([field67 |->
                        <<
                          [ indexedArg152 \in {<<{"value1_OF_MODEL"}>>} |-> 1 ],
                          [ indexedArg153 \in {<<{"value2_OF_MODEL"}>>} |-> 2 ],
                          [ indexedArg154 \in {<<{"value3_OF_MODEL"}>>} |-> 3 ]
                        >>][
                      "field67"
                    ])),
                    (LET (*
                      @type: ((Str) => (Seq(Set(MODEL)) -> Int));
                    *)
                    LocalOp156(parameter155) ==
                      [
                        [
                          [
                            terminalArg217 \in
                              { <<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>>
                              } |->
                              1
                          ] EXCEPT
                            ![Append(<<
                              <<
                                (LET (*
                                  @type: (() => { field69: { field68: Seq(Str) }, field70: (Set(Str) -> Str), field71: Set(MODEL) });
                                *)
                                LocalOp157 ==
                                  (IF [
                                    [
                                      [
                                        terminalArg208 \in
                                          { [ indexedArg209 \in {"1"} |-> 1 ],
                                            [ indexedArg210 \in {"2"} |-> 2 ],
                                            [ indexedArg211 \in {"3"} |-> 3 ] } |->
                                          <<FALSE, 1>>
                                      ] EXCEPT
                                        ![label158 ::
                                          (IF var1
                                          THEN [
                                            [
                                              [
                                                terminalArg159 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  [
                                                    terminalArg160 \in
                                                      { "1", "2" } |->
                                                      1
                                                  ]
                                              ][
                                                "default_OF_MODEL"
                                              ] EXCEPT
                                                ![actionParam144] =
                                                  [field77 |-> parameter155,
                                                    field78 |->
                                                      [field72 |->
                                                          "default_OF_MODEL",
                                                        field73 |-> var1,
                                                        field74 |->
                                                          "default_OF_MODEL",
                                                        field75 |->
                                                          [field76 |->
                                                              "default_OF_MODEL"]],
                                                    field79 |-> 1][
                                                    "field79"
                                                  ]
                                            ] EXCEPT
                                              ![CASE CASE FALSE -> var1
                                                  -> Head(<<"1", "2", "3">>)
                                                [] TRUE -> parameter155
                                                [] var1 -> actionParam144
                                                [] var1 -> actionParam144] =
                                                CHOOSE bound161 \in { 1, 2, 3 }
                                                  \union { 1, 2, 3 }:
                                                  actionParam144
                                                    \in { "1", "2", "3" }
                                          ]
                                          ELSE [
                                            terminalArg162 \in { "1", "2", "3" } |->
                                              1
                                          ])] =
                                          (IF var1
                                          THEN IF (LET (*
                                              @type: ((Str) => Int);
                                            *)
                                            LocalOp164(parameter163) == 1
                                            IN
                                            FALSE)
                                          THEN (<<
                                            [field80 |-> <<TRUE, 1>>], [field80 |->
                                                <<FALSE, 2>>], [field80 |->
                                                <<TRUE, 3>>]
                                          >>
                                            \o <<
                                              [field80 |-> <<TRUE, 1>>], [field80 |->
                                                  <<FALSE, 2>>], [field80 |->
                                                  <<TRUE, 3>>]
                                            >>)[
                                            (1 \div 1)
                                          ]
                                          ELSE [
                                            terminalArg165 \in
                                              { <<TRUE>>, <<FALSE>> } |->
                                              [field81 |->
                                                  [field80 |-> <<var1, 1>>]]
                                          ][
                                            <<TRUE, FALSE>>
                                          ][
                                            "field81"
                                          ]
                                          ELSE IF var1
                                          THEN [field80 |-> <<FALSE, 1>>]
                                          ELSE CHOOSE bound166 \in {[field80 |->
                                              <<var1, 1>>]}:
                                            1 <= 1)[
                                            "field80"
                                          ]
                                    ] EXCEPT
                                      ![LET (*
                                        @type: (({ field82: MODEL }, Seq(Bool)) => ((<<MODEL, Int, Int>> -> Int) -> Set(Bool)));
                                      *)
                                      LocalOp169(parameter167, parameter168) ==
                                        (LET (*
                                          @type: ((((Bool) => Seq((Str -> Str)))) => Seq(Set(Str)));
                                        *)
                                        LocalOp171(parameter170(_)) ==
                                          (CHOOSE bound172 \in { <<<<{"1"}>>>>,
                                            <<<<{"2"}>>>>,
                                            <<<<{"3"}>>>> }:
                                            FALSE)[
                                            (1 + 1)
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => Seq(Bool));
                                        *)
                                        LocalOp173 == parameter168
                                        IN
                                        LET (*
                                          @type: (() => <<((<<MODEL, Int, Int>> -> Int) -> Set(Bool)), Bool>>);
                                        *)
                                        LocalOp174 ==
                                          LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp175 == var1
                                          IN
                                          <<
                                            [
                                              terminalArg176 \in
                                                { [
                                                    indexedArg177 \in
                                                      {<<
                                                        "value1_OF_MODEL", 1, 1
                                                      >>} |->
                                                      1
                                                  ],
                                                  [
                                                    indexedArg178 \in
                                                      {<<
                                                        "value2_OF_MODEL", 2, 2
                                                      >>} |->
                                                      2
                                                  ],
                                                  [
                                                    indexedArg179 \in
                                                      {<<
                                                        "value3_OF_MODEL", 3, 3
                                                      >>} |->
                                                      3
                                                  ] } |->
                                                {TRUE}
                                            ], FALSE
                                          >>
                                        IN
                                        IF var1
                                        THEN <<
                                          [
                                            terminalArg180 \in
                                              { [
                                                  indexedArg181 \in
                                                    {<<"value1_OF_MODEL", 1, 1>>} |->
                                                    1
                                                ],
                                                [
                                                  indexedArg182 \in
                                                    {<<"value2_OF_MODEL", 2, 2>>} |->
                                                    2
                                                ],
                                                [
                                                  indexedArg183 \in
                                                    {<<"value3_OF_MODEL", 3, 3>>} |->
                                                    3
                                                ] } |->
                                              {TRUE}
                                          ], FALSE
                                        >>
                                        ELSE <<
                                          [
                                            terminalArg184 \in
                                              { [
                                                  indexedArg185 \in
                                                    {<<"value1_OF_MODEL", 1, 1>>} |->
                                                    1
                                                ],
                                                [
                                                  indexedArg186 \in
                                                    {<<"value2_OF_MODEL", 2, 2>>} |->
                                                    2
                                                ],
                                                [
                                                  indexedArg187 \in
                                                    {<<"value3_OF_MODEL", 3, 3>>} |->
                                                    3
                                                ] } |->
                                              {TRUE}
                                          ], var1
                                        >>)[
                                          1
                                        ]
                                      IN
                                      LET (*
                                        @type: ((MODEL) => <<Set(MODEL)>>);
                                      *)
                                      LocalOp189(parameter188) ==
                                        (Head(<<
                                          (Tail(<<<<{"value1_OF_MODEL"}>>>>)), (Head(<<
                                            <<<<{"value1_OF_MODEL"}>>>>
                                          >>)), (Append(<<
                                            <<{"value1_OF_MODEL"}>>
                                          >>, <<var0>>)), <<
                                            <<{"value1_OF_MODEL"}>>
                                          >>
                                        >>))[
                                          (CHOOSE bound190 \in {}:
                                            IsFiniteSet({ "1", "2", "3" }))
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => (Str -> Int));
                                      *)
                                      LocalOp191 ==
                                        (label192 ::
                                          (label193 ::
                                            [
                                              terminalArg194 \in
                                                { [field84 |-> "1"],
                                                  [field84 |-> "2"],
                                                  [field84 |-> "3"] } |->
                                                [field83 |->
                                                    [
                                                      terminalArg195 \in {"1"} |->
                                                        1
                                                    ]]
                                            ])[
                                            (Head(<<
                                              [field84 |-> "1"], [field84 |->
                                                  "2"], [field84 |-> "3"]
                                            >>))
                                          ])[
                                          "field83"
                                        ]
                                      IN
                                      LET (*
                                        @type: ((Seq(Int), Seq(MODEL), Set(Bool), Set((Bool -> MODEL))) => (Str -> Int));
                                      *)
                                      LocalOp200(parameter196, parameter197, parameter198,
                                      parameter199) ==
                                        [
                                          terminalArg201 \in { "1", "2", "3" } |->
                                            1
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => <<Bool>>);
                                      *)
                                      LocalOp202 ==
                                        CASE var1
                                            -> <<
                                              (IsFiniteSet((Head(<<
                                                {TRUE}, {FALSE}
                                              >>))))
                                            >>
                                          [] OTHER
                                            -> (CASE label203 :: FALSE
                                                -> IF var1
                                                THEN <<<<FALSE>>>>
                                                ELSE <<<<var1>>>>
                                              [] var1
                                                -> CASE FALSE -> <<<<var1>>>>
                                                  [] FALSE -> <<<<var1>>>>
                                                  [] FALSE -> <<<<var1>>>>
                                                  [] FALSE -> <<<<var1>>>>
                                              [] var1
                                                -> [
                                                  terminalArg204 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    <<<<FALSE>>>>
                                                ][
                                                  "default_OF_MODEL"
                                                ]
                                              [] var1
                                                -> IF var1
                                                THEN <<<<FALSE>>>>
                                                ELSE <<<<var1>>>>
                                              [] var1
                                                -> label205 :: <<<<FALSE>>>>
                                              [] IF var1 THEN FALSE ELSE var1
                                                -> CASE FALSE -> <<<<var1>>>>
                                                  [] FALSE -> <<<<var1>>>>
                                                  [] FALSE -> <<<<var1>>>>
                                                  [] FALSE -> <<<<var1>>>>
                                              [] FALSE
                                                /\ var1
                                                /\ FALSE
                                                /\ var1
                                                -> LET (*
                                                  @type: (() => <<<<Bool>>>>);
                                                *)
                                                LocalOp206 == <<<<FALSE>>>>
                                                IN
                                                <<<<var1>>>>
                                              [] FALSE -> <<<<var1>>>>
                                              [] OTHER
                                                -> IF FALSE
                                                THEN <<<<var1>>>>
                                                ELSE <<<<FALSE>>>>)[
                                              1
                                            ]
                                      IN
                                      [
                                        terminalArg207 \in { "1", "2", "3" } |->
                                          1
                                      ]] =
                                        <<var1, 1>>
                                  ][
                                    [
                                      terminalArg212 \in { "1", "2", "3" } |->
                                        1
                                    ]
                                  ][
                                    1
                                  ]
                                  THEN <<
                                    [field69 |-> [field68 |-> <<"1", "2", "3">>],
                                      field70 |->
                                        [
                                          terminalArg213 \in
                                            { {"1"}, {"2"}, {"3"} } |->
                                            ""
                                        ],
                                      field71 |->
                                        { "value1_OF_MODEL", "value2_OF_MODEL" }]
                                  >>
                                  ELSE <<
                                    [field69 |-> [field68 |-> <<"1", "2", "3">>],
                                      field70 |->
                                        [
                                          terminalArg214 \in
                                            { {"1"}, {"2"}, {"3"} } |->
                                            parameter155
                                        ],
                                      field71 |-> var0]
                                  >>)[
                                    1
                                  ]
                                IN
                                LET (*
                                  @type: (() => MODEL);
                                *)
                                LocalOp215 == "default_OF_MODEL"
                                IN
                                [field69 |-> [field68 |-> <<"1", "2", "3">>],
                                  field70 |->
                                    [
                                      terminalArg216 \in { {"1"}, {"2"}, {"3"} } |->
                                        actionParam144
                                    ],
                                  field71 |->
                                    { "value1_OF_MODEL", "value2_OF_MODEL" }])[
                                  "field71"
                                ]
                              >>, <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>, <<
                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                              >>, <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>, <<
                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                              >>
                            >>[
                              1
                            ], var0)] =
                              1
                        ] EXCEPT
                          ![<<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>] = 1
                      ]
                    IN
                    LET (*
                      @type: ((Str) => (Seq(Set(MODEL)) -> Int));
                    *)
                    LocalOp219(parameter218) ==
                      [
                        terminalArg220 \in
                          { <<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>> } |->
                          1
                      ]
                    IN
                    [
                      terminalArg221 \in
                        { <<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>> } |->
                        1
                    ]),
                    [
                      terminalArg222 \in
                        { <<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>> } |->
                        1
                    ] } |->
                  <<<<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>>>
              ][
                [
                  terminalArg223 \in
                    { <<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>> } |->
                    1
                ]
              ][
                1
              ]}:
                var1))))))
              ELSE "default_OF_MODEL")}
            /\ var1' = FALSE
          ELSE var0' = { "value1_OF_MODEL", "value2_OF_MODEL" }
            /\ UNCHANGED var1)
          /\ step' = step + 1)
      \/ (step < 5
        /\ (IF var1
        THEN var0'
            \in { {
                ("default_OF_MODEL"):
                  mapped224 \in
                    (CHOOSE bound227 \in [
                      arg228 \in
                        { ((CHOOSE bound229 \in 1
                            ^ (-Len((IF (label230 ::
                              [field94 |->
                                  [
                                    terminalArg231 \in
                                      { [field93 |-> "1"],
                                        [field93 |-> "2"],
                                        [field93 |-> "3"] } |->
                                      ""
                                  ],
                                field95 |->
                                  (CASE [
                                      <<>> EXCEPT
                                        ![1] = <<"default_OF_MODEL">>
                                    ]
                                      \in { [
                                          (CHOOSE bound232 \in {
                                            filtered233 \in
                                              {(label234 ::
                                                <<
                                                  (CHOOSE bound235 \in <<
                                                    "default_OF_MODEL", "default_OF_MODEL",
                                                    <<{<<"value1_OF_MODEL">>}>>,
                                                    <<{"1"}>>
                                                  >>[
                                                    3
                                                  ][
                                                    1
                                                  ]:
                                                    \A q236 \in {""}:
                                                      CHOOSE bound237 \in {TRUE}:
                                                        var1)
                                                >>)}:
                                              -((CHOOSE bound238 \in {[
                                                indexedArg239 \in
                                                  {"value1_OF_MODEL"} |->
                                                  1
                                              ]}:
                                                FALSE)[
                                                (Head(<<"value1_OF_MODEL">>))
                                              ]
                                                * (LET (*
                                                  @type: ((MODEL, Set(Str)) => <<MODEL, Seq(Bool)>>);
                                                *)
                                                LocalOp242(parameter240, parameter241) ==
                                                  LET (*
                                                    @type: (({ field97: Str }) => <<MODEL, Seq(Bool)>>);
                                                  *)
                                                  LocalOp244(parameter243) ==
                                                    <<
                                                      "default_OF_MODEL", <<
                                                        TRUE
                                                      >>
                                                    >>
                                                  IN
                                                  LET (*
                                                    @type: (() => <<MODEL, Seq(Bool)>>);
                                                  *)
                                                  LocalOp245 ==
                                                    <<parameter240, <<TRUE>>>>
                                                  IN
                                                  <<
                                                    "default_OF_MODEL", <<TRUE>>
                                                  >>
                                                IN
                                                1))
                                                - 1
                                                >= 1
                                          }:
                                            var1) EXCEPT
                                            ![1] = <<"default_OF_MODEL">>
                                        ],
                                        <<<<"value1_OF_MODEL">>>>,
                                        <<<<"value1_OF_MODEL">>>>,
                                        <<<<"value1_OF_MODEL">>>>,
                                        <<<<"value1_OF_MODEL">>>> }
                                      -> <<
                                        <<
                                          [
                                            indexedArg246 \in {TRUE} |->
                                              "value1_OF_MODEL"
                                          ]
                                        >>, <<
                                          [
                                            indexedArg247 \in {FALSE} |->
                                              "value2_OF_MODEL"
                                          ]
                                        >>
                                      >>)[
                                    1
                                  ],
                                field96 |-> 1][
                                "field96"
                              ])
                              > 1
                            THEN <<TRUE, FALSE>>
                            ELSE <<TRUE, FALSE>>)))
                            .. 1:
                            FALSE)
                            \div 1),
                          1,
                          1 } |->
                        [field92 |->
                            { {<<
                                "1", [field85 |->
                                    [ indexedArg248 \in {TRUE} |-> 1 ],
                                  field86 |-> [ indexedArg249 \in {1} |-> "1" ],
                                  field87 |-> <<1>>], {"1"}
                              >>},
                              {<<
                                "2", [field85 |->
                                    [ indexedArg250 \in {FALSE} |-> 2 ],
                                  field86 |-> [ indexedArg251 \in {2} |-> "2" ],
                                  field87 |-> <<2>>], {"2"}
                              >>},
                              {<<
                                "3", [field85 |->
                                    [ indexedArg252 \in {TRUE} |-> 3 ],
                                  field86 |-> [ indexedArg253 \in {3} |-> "3" ],
                                  field87 |-> <<3>>], {"3"}
                              >>} }]
                    ][
                      1
                    ][
                      "field92"
                    ]:
                      var1),
                  mapped225 \in
                    { {[field88 |-> [field89 |-> "value1_OF_MODEL"],
                        field90 |-> TRUE,
                        field91 |->
                          [ indexedArg254 \in {1} |-> "value1_OF_MODEL" ]]},
                      {[field88 |-> [field89 |-> "value2_OF_MODEL"],
                        field90 |-> FALSE,
                        field91 |->
                          [ indexedArg255 \in {2} |-> "value2_OF_MODEL" ]]},
                      {[field88 |-> [field89 |-> "value3_OF_MODEL"],
                        field90 |-> TRUE,
                        field91 |->
                          [ indexedArg256 \in {3} |-> "value3_OF_MODEL" ]]} },
                  mapped226 \in { TRUE, FALSE }
              },
              var0,
              { "value1_OF_MODEL", "value2_OF_MODEL" },
              var0 }
          /\ UNCHANGED var1
        ELSE var0' = { "value1_OF_MODEL", "value2_OF_MODEL" } /\ UNCHANGED var1)
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == var1 \/ var1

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
