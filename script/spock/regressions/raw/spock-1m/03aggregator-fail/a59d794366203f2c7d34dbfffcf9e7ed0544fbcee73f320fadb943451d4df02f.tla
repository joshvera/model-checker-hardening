------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: Seq({ field1: MODEL, field2: MODEL }), field3: Set((Str -> Int)), field4: Str };
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Int, Bool) => Bool);
*)
Act60(actionArg58, actionArg59) == var0' \in UNION (<<>>[actionArg58])

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = [field0 |->
          <<
            [field1 |-> "value1_OF_MODEL", field2 |-> "value1_OF_MODEL"], [field1 |->
                "value2_OF_MODEL",
              field2 |-> "value2_OF_MODEL"]
          >>,
        field3 |->
          { [ indexedArg61 \in {"1"} |-> 1 ],
            [ indexedArg62 \in {"2"} |-> 2 ],
            [ indexedArg63 \in {"3"} |-> 3 ] },
        field4 |-> ""]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam64 \in CASE FALSE
          -> { ((label65 :: 2) < 1),
            ((IF ~(<<1, 1>>[1]
              <= [
                [
                  [
                    [ terminalArg155 \in { TRUE, FALSE } |-> <<<<1, 2, 3>>>> ] EXCEPT
                      ![CHOOSE bound66 \in label67 :: {}:
                        \A q68 \in [
                          (IF bound66
                          THEN (LET (*
                            @type: (((<<Set(MODEL)>> -> Int)) => <<(Str -> (Bool -> Str)), (Str -> Set(Set({ field38: MODEL })))>>);
                          *)
                          LocalOp70(parameter69) ==
                            (LET (*
                              @type: (() => Seq(<<(Str -> (Bool -> Str)), (Str -> Set(Set({ field38: MODEL })))>>));
                            *)
                            LocalOp71 ==
                              Tail((CASE DOMAIN (CHOOSE bound72 \in LET (*
                                    @type: (() => Set((MODEL -> Seq(Set(Seq(Bool))))));
                                  *)
                                  LocalOp73 ==
                                    CHOOSE bound74 \in { { [field39 |->
                                            [
                                              terminalArg75 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                <<{<<TRUE>>}, {<<FALSE>>}>>
                                            ]][
                                          "field39"
                                        ],
                                        <<
                                          [
                                            indexedArg76 \in {"value1_OF_MODEL"} |->
                                              <<{<<TRUE>>}>>
                                          ], [
                                            indexedArg77 \in {"value2_OF_MODEL"} |->
                                              <<{<<FALSE>>}>>
                                          ]
                                        >>[
                                          1
                                        ] },
                                      [(Head(<<
                                        {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                      >>))
                                        -> (LET (*
                                          @type: (({ field40: (Set(Int) -> Int) }) => Str);
                                        *)
                                        LocalOp79(parameter78) == ""
                                        IN
                                        { <<{<<TRUE>>}>>, <<{<<FALSE>>}>> })] }:
                                      bound66
                                  IN
                                  LET (*
                                    @type: (() => Int);
                                  *)
                                  LocalOp80 ==
                                    Len(<<
                                      <<
                                        [field41 |->
                                            <<TRUE, 1, "1", "1", TRUE, "1">>]
                                      >>, <<
                                        [field41 |->
                                            <<FALSE, 2, "2", "2", FALSE, "2">>]
                                      >>, <<
                                        [field41 |->
                                            <<TRUE, 3, "3", "3", TRUE, "3">>]
                                      >>
                                    >>)
                                  IN
                                  LET (*
                                    @type: (() => Int);
                                  *)
                                  LocalOp81 == CASE bound66 -> 1
                                  IN
                                  { (CASE FALSE
                                        -> [field45 |->
                                            [field42 |->
                                                [
                                                  terminalArg82 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    <<{<<TRUE>>}, {<<FALSE>>}>>
                                                ]],
                                          field46 |-> "default_OF_MODEL",
                                          field47 |->
                                            [field43 |->
                                                [
                                                  terminalArg83 \in
                                                    { "1", "2", "3" } |->
                                                    1
                                                ],
                                              field44 |->
                                                [
                                                  terminalArg84 \in
                                                    { TRUE, FALSE } |->
                                                    bound66
                                                ]]]
                                      [] OTHER
                                        -> [field45 |->
                                            [field42 |->
                                                [
                                                  terminalArg85 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    <<{<<TRUE>>}, {<<FALSE>>}>>
                                                ]],
                                          field46 |-> "default_OF_MODEL",
                                          field47 |->
                                            [field43 |->
                                                [
                                                  terminalArg86 \in
                                                    { "1", "2", "3" } |->
                                                    1
                                                ],
                                              field44 |->
                                                [
                                                  terminalArg87 \in
                                                    { TRUE, FALSE } |->
                                                    FALSE
                                                ]]])[
                                      "field45"
                                    ][
                                      "field42"
                                    ],
                                    [
                                      terminalArg88 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        <<{<<TRUE>>}, {<<FALSE>>}>>
                                    ],
                                    [
                                      arg89 \in
                                        { "model90_OF_MODEL",
                                          "default_OF_MODEL",
                                          (CASE bound66 -> "default_OF_MODEL"
                                            [] FALSE -> "default_OF_MODEL"),
                                          (CHOOSE bound91 \in {"value1_OF_MODEL"}:
                                            bound66) } |->
                                        [field48 |->
                                            <<<<{<<TRUE>>}, {<<FALSE>>}>>>>][
                                          "field48"
                                        ][
                                          1
                                        ]
                                    ] }:
                                    (CASE ((label92(bound72) :: 1)
                                        > (label93(bound72) :: 1))
                                        /= ((label94(bound72) :: 1) <= 1)
                                        -> CASE 1 - 1
                                            > Cardinality({ {[
                                                indexedArg95 \in
                                                  {[
                                                    indexedArg96 \in {TRUE} |->
                                                      "value1_OF_MODEL"
                                                  ]} |->
                                                  <<"1">>
                                              ]},
                                              {[
                                                indexedArg97 \in
                                                  {[
                                                    indexedArg98 \in {FALSE} |->
                                                      "value2_OF_MODEL"
                                                  ]} |->
                                                  <<"2">>
                                              ]},
                                              {[
                                                indexedArg99 \in
                                                  {[
                                                    indexedArg100 \in {TRUE} |->
                                                      "value3_OF_MODEL"
                                                  ]} |->
                                                  <<"3">>
                                              ]} })
                                            -> IF bound66
                                            THEN <<
                                              [
                                                indexedArg101 \in
                                                  {[field49 |-> 1]} |->
                                                  TRUE
                                              ], [
                                                indexedArg102 \in
                                                  {[field49 |-> 2]} |->
                                                  FALSE
                                              ], [
                                                indexedArg103 \in
                                                  {[field49 |-> 3]} |->
                                                  TRUE
                                              ]
                                            >>[
                                              1
                                            ]
                                            ELSE [
                                              terminalArg104 \in
                                                { <<"1">>, <<"2">>, <<"3">> } |->
                                                [
                                                  terminalArg105 \in
                                                    { [field49 |-> 1],
                                                      [field49 |-> 2],
                                                      [field49 |-> 3] } |->
                                                    FALSE
                                                ]
                                            ][
                                              <<"1", "2", "3">>
                                            ]
                                          [] bound66
                                            /\ [field50 |-> bound66]["field50"]
                                            -> CASE [field51 |->
                                                  <<
                                                    "default_OF_MODEL", <<
                                                      1, 2, 3
                                                    >>, { "1", "2", "3" }, <<
                                                      "default_OF_MODEL", FALSE,
                                                      1
                                                    >>
                                                  >>,
                                                field52 |-> 1]
                                                \notin { [field51 |->
                                                      <<
                                                        "value1_OF_MODEL", <<1>>,
                                                        {"1"}, <<
                                                          "value1_OF_MODEL", TRUE,
                                                          1
                                                        >>
                                                      >>,
                                                    field52 |-> 1],
                                                  [field51 |->
                                                      <<
                                                        "value2_OF_MODEL", <<2>>,
                                                        {"2"}, <<
                                                          "value2_OF_MODEL", FALSE,
                                                          2
                                                        >>
                                                      >>,
                                                    field52 |-> 2],
                                                  [field51 |->
                                                      <<
                                                        "value3_OF_MODEL", <<3>>,
                                                        {"3"}, <<
                                                          "value3_OF_MODEL", TRUE,
                                                          3
                                                        >>
                                                      >>,
                                                    field52 |-> 3] }
                                                -> [
                                                  arg106 \in
                                                    { [field49 |-> 1],
                                                      [field49 |-> 2],
                                                      [field49 |-> 3] } |->
                                                    bound66
                                                ]
                                          [] OTHER
                                            -> (IF FALSE
                                            THEN [
                                              terminalArg107 \in { TRUE, FALSE } |->
                                                [
                                                  terminalArg108 \in
                                                    { [field49 |-> 1],
                                                      [field49 |-> 2],
                                                      [field49 |-> 3] } |->
                                                    bound66
                                                ]
                                            ]
                                            ELSE [
                                              terminalArg109 \in { TRUE, FALSE } |->
                                                [
                                                  terminalArg110 \in
                                                    { [field49 |-> 1],
                                                      [field49 |-> 2],
                                                      [field49 |-> 3] } |->
                                                    FALSE
                                                ]
                                            ])[
                                              (1 >= 1)
                                            ]
                                      [] (LET (*
                                        @type: ((Set(Str)) => Bool);
                                      *)
                                      LocalOp112(parameter111) ==
                                        <<bound66, FALSE, "">>[1]
                                      IN
                                      bound66)
                                        => "default_OF_MODEL"
                                            /= "default_OF_MODEL"
                                        -> [
                                          <<
                                            [
                                              terminalArg113 \in
                                                { [field49 |-> 1],
                                                  [field49 |-> 2],
                                                  [field49 |-> 3] } |->
                                                FALSE
                                            ], [
                                              terminalArg114 \in
                                                { [field49 |-> 1],
                                                  [field49 |-> 2],
                                                  [field49 |-> 3] } |->
                                                bound66
                                            ], [
                                              terminalArg115 \in
                                                { [field49 |-> 1],
                                                  [field49 |-> 2],
                                                  [field49 |-> 3] } |->
                                                FALSE
                                            ]
                                          >>[
                                            (Head(<<1, 2, 3>>))
                                          ] EXCEPT
                                            ![IF bound66
                                              \/ FALSE
                                              \/ bound66
                                              \/ FALSE
                                              \/ bound66
                                              \/ FALSE
                                              \/ bound66
                                            THEN [
                                              [field49 |-> 1] EXCEPT
                                                !["field49"] = 1
                                            ]
                                            ELSE [
                                              terminalArg116 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                [field49 |-> 1]
                                            ][
                                              "default_OF_MODEL"
                                            ]] =
                                              1 \div 1 <= 1 ^ 1
                                        ]
                                      [] (IF 1 <= 1
                                        THEN FALSE <=> bound66
                                        ELSE bound66)
                                        \/ (\A q117 \in Head(<<
                                          {<<
                                            "value1_OF_MODEL", <<
                                              [field53 |-> TRUE,
                                                field54 |-> TRUE,
                                                field55 |-> "value1_OF_MODEL"]
                                            >>, 1
                                          >>}, {<<
                                            "value2_OF_MODEL", <<
                                              [field53 |-> FALSE,
                                                field54 |-> FALSE,
                                                field55 |-> "value2_OF_MODEL"]
                                            >>, 2
                                          >>}, {<<
                                            "value3_OF_MODEL", <<
                                              [field53 |-> TRUE,
                                                field54 |-> TRUE,
                                                field55 |-> "value3_OF_MODEL"]
                                            >>, 3
                                          >>}
                                        >>):
                                          { [field56 |-> "1",
                                              field57 |-> <<"value1_OF_MODEL">>],
                                            [field56 |-> "2",
                                              field57 |-> <<"value2_OF_MODEL">>],
                                            [field56 |-> "3",
                                              field57 |-> <<"value3_OF_MODEL">>]
                                          }
                                            \subseteq { [field56 |-> "1",
                                                field57 |->
                                                  <<"value1_OF_MODEL">>],
                                              [field56 |-> "2",
                                                field57 |->
                                                  <<"value2_OF_MODEL">>],
                                              [field56 |-> "3",
                                                field57 |->
                                                  <<"value3_OF_MODEL">>] })
                                        \/ bound66
                                        \/ (LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp118 == FALSE
                                        IN
                                        1)
                                          > 1 * 1
                                        \/ (1 >= 1)
                                        \/ bound66
                                        \/ bound66
                                        \/ ~([
                                          terminalArg119 \in
                                            { <<
                                                [field58 |-> 1], 1, [field59 |->
                                                    "1",
                                                  field60 |-> 1,
                                                  field61 |-> 1]
                                              >>,
                                              <<
                                                [field58 |-> 2], 2, [field59 |->
                                                    "2",
                                                  field60 |-> 2,
                                                  field61 |-> 2]
                                              >>,
                                              <<
                                                [field58 |-> 3], 3, [field59 |->
                                                    "3",
                                                  field60 |-> 3,
                                                  field61 |-> 3]
                                              >> } |->
                                            1
                                        ]
                                          \notin { [
                                              indexedArg120 \in
                                                {<<
                                                  [field58 |-> 1], 1, [field59 |->
                                                      "1",
                                                    field60 |-> 1,
                                                    field61 |-> 1]
                                                >>} |->
                                                1
                                            ],
                                            [
                                              indexedArg121 \in
                                                {<<
                                                  [field58 |-> 2], 2, [field59 |->
                                                      "2",
                                                    field60 |-> 2,
                                                    field61 |-> 2]
                                                >>} |->
                                                2
                                            ],
                                            [
                                              indexedArg122 \in
                                                {<<
                                                  [field58 |-> 3], 3, [field59 |->
                                                      "3",
                                                    field60 |-> 3,
                                                    field61 |-> 3]
                                                >>} |->
                                                3
                                            ] })
                                        -> [
                                          terminalArg123 \in
                                            { [field49 |-> 1],
                                              [field49 |-> 2],
                                              [field49 |-> 3] } |->
                                            bound66
                                        ])[
                                      (Head(<<[field49 |-> 1]>>))
                                    ])
                                    = { "value1_OF_MODEL", "value2_OF_MODEL" }
                                  \/ FALSE
                                  \/ bound66
                                  -> <<
                                    <<
                                      [
                                        indexedArg124 \in {"1"} |->
                                          [ indexedArg125 \in {TRUE} |-> "1" ]
                                      ], [
                                        indexedArg126 \in {"1"} |->
                                          {{[field38 |-> "value1_OF_MODEL"]}}
                                      ]
                                    >>, <<
                                      [
                                        indexedArg127 \in {"2"} |->
                                          [ indexedArg128 \in {FALSE} |-> "2" ]
                                      ], [
                                        indexedArg129 \in {"2"} |->
                                          {{[field38 |-> "value2_OF_MODEL"]}}
                                      ]
                                    >>, <<
                                      [
                                        indexedArg130 \in {"3"} |->
                                          [ indexedArg131 \in {TRUE} |-> "3" ]
                                      ], [
                                        indexedArg132 \in {"3"} |->
                                          {{[field38 |-> "value3_OF_MODEL"]}}
                                      ]
                                    >>
                                  >>
                                [] OTHER
                                  -> <<
                                    <<
                                      [
                                        indexedArg133 \in {"1"} |->
                                          [ indexedArg134 \in {TRUE} |-> "1" ]
                                      ], [
                                        indexedArg135 \in {"1"} |->
                                          {{[field38 |-> "value1_OF_MODEL"]}}
                                      ]
                                    >>, <<
                                      [
                                        indexedArg136 \in {"2"} |->
                                          [ indexedArg137 \in {FALSE} |-> "2" ]
                                      ], [
                                        indexedArg138 \in {"2"} |->
                                          {{[field38 |-> "value2_OF_MODEL"]}}
                                      ]
                                    >>, <<
                                      [
                                        indexedArg139 \in {"3"} |->
                                          [ indexedArg140 \in {TRUE} |-> "3" ]
                                      ], [
                                        indexedArg141 \in {"3"} |->
                                          {{[field38 |-> "value3_OF_MODEL"]}}
                                      ]
                                    >>
                                  >>))
                            IN
                            <<
                              <<
                                [
                                  indexedArg142 \in {"1"} |->
                                    [ indexedArg143 \in {TRUE} |-> "1" ]
                                ], [
                                  indexedArg144 \in {"1"} |->
                                    {{[field38 |-> "value1_OF_MODEL"]}}
                                ]
                              >>, <<
                                [
                                  indexedArg145 \in {"2"} |->
                                    [ indexedArg146 \in {FALSE} |-> "2" ]
                                ], [
                                  indexedArg147 \in {"2"} |->
                                    {{[field38 |-> "value2_OF_MODEL"]}}
                                ]
                              >>, <<
                                [
                                  indexedArg148 \in {"3"} |->
                                    [ indexedArg149 \in {TRUE} |-> "3" ]
                                ], [
                                  indexedArg150 \in {"3"} |->
                                    {{[field38 |-> "value3_OF_MODEL"]}}
                                ]
                              >>
                            >>)[
                              1
                            ]
                          IN
                          <<
                            [
                              terminalArg151 \in { "1", "2", "3" } |->
                                [ terminalArg152 \in { TRUE, FALSE } |-> "" ]
                            ], [
                              terminalArg153 \in { "1", "2", "3" } |->
                                { {[field38 |-> "value1_OF_MODEL"]},
                                  {[field38 |-> "value2_OF_MODEL"]} }
                            ]
                          >>)[
                            2
                          ]
                          ELSE [
                            terminalArg154 \in { "1", "2", "3" } |->
                              { {[field38 |-> "value1_OF_MODEL"]},
                                {[field38 |-> "value2_OF_MODEL"]} }
                          ]) EXCEPT
                            ![""] =
                              { {[field38 |-> "value1_OF_MODEL"]},
                                {[field38 |-> "value2_OF_MODEL"]} }
                        ][
                          ""
                        ]:
                          FALSE] =
                        <<<<1, 2, 3>>>>
                  ] EXCEPT
                    ![FALSE] = <<<<1, 2, 3>>>>
                ] EXCEPT
                  ![FALSE] = <<<<1, 2, 3>>>>
              ][
                FALSE
              ][
                1
              ][
                1
              ])
            THEN 1
            ELSE 1)
              >= 1
              => FALSE),
            FALSE }
        [] OTHER -> { TRUE, FALSE }:
        \E actionParam156 \in { {[field62 |-> TRUE, field63 |-> TRUE]},
          {[field62 |-> FALSE, field63 |-> FALSE]} }:
          step < 5
            /\ var0'
              = [field0 |->
                  <<
                    [field1 |-> "value1_OF_MODEL", field2 |-> "value1_OF_MODEL"],
                    [field1 |-> "value2_OF_MODEL", field2 |-> "value2_OF_MODEL"]
                  >>,
                field3 |->
                  { [ indexedArg157 \in {"1"} |-> 1 ],
                    [ indexedArg158 \in {"2"} |-> 2 ],
                    [ indexedArg159 \in {"3"} |-> 3 ] },
                field4 |-> ""]
            /\ step' = step + 1
            /\ actionParam64
            /\ FALSE
            /\ actionParam64
            /\ FALSE
            /\ actionParam64
            /\ FALSE
            /\ actionParam64
            /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  CASE FALSE
      -> CASE (LET (*
          @type: (() => Seq(<<Int>>));
        *)
        LocalOp1 ==
          label2 ::
            (Head((Head((((CASE CASE [
                  arg3 \in
                    { (label4 :: "i"),
                      (LET (*
                        @type: ((Seq(<<Bool, Int, Seq(MODEL), { field6: Int, field7: MODEL }, MODEL>>)) => Set(Seq(<<MODEL>>)));
                      *)
                      LocalOp6(parameter5) ==
                        [field8 |->
                            { (Tail((Head(<<
                                <<
                                  (Append([
                                    (Append([
                                      terminalArg7 \in
                                        {[
                                          indexedArg8 \in {[field9 |-> {TRUE}]} |->
                                            1
                                        ]} |->
                                        <<<<<<"value1_OF_MODEL">>>>>>
                                    ][
                                      [
                                        terminalArg9 \in {[field9 |-> {TRUE}]} |->
                                          step
                                      ]
                                    ], <<<<<<"value1_OF_MODEL">>>>>>[1])) EXCEPT
                                      ![(LET (*
                                        @type: (() => { field10: Int });
                                      *)
                                      LocalOp10 == [field10 |-> step]
                                      IN
                                      LET (*
                                        @type: (() => { field10: Int });
                                      *)
                                      LocalOp11 == [field10 |-> 1]
                                      IN
                                      [field10 |-> step])[
                                        "field10"
                                      ]] =
                                        <<
                                          [
                                            terminalArg12 \in
                                              {"value1_OF_MODEL"} |->
                                              <<<<"value1_OF_MODEL">>>>
                                          ]
                                        >>[
                                          1
                                        ][
                                          <<"value1_OF_MODEL">>[1]
                                        ]
                                  ], (Head(<<
                                    [
                                      terminalArg13 \in {TRUE} |->
                                        <<<<"value1_OF_MODEL">>>>
                                    ][
                                      FALSE
                                    ]
                                  >>))))
                                >>, (Head((CASE FALSE
                                    -> CHOOSE bound14 \in CASE FALSE
                                        -> {[field11 |->
                                            <<
                                              <<<<<<<<"value1_OF_MODEL">>>>>>>>
                                            >>]}
                                      [] OTHER
                                        -> {[field11 |->
                                            <<
                                              <<<<<<<<"value1_OF_MODEL">>>>>>>>
                                            >>]}:
                                      <<
                                        FALSE, step, <<"value1_OF_MODEL">>, [field6 |->
                                            1,
                                          field7 |-> "default_OF_MODEL"], "default_OF_MODEL"
                                      >>[
                                        1
                                      ])[
                                  "field11"
                                ])), <<
                                  <<<<<<<<<<<<"value1_OF_MODEL">>>>>>>>>>>>[
                                    step
                                  ][
                                    1
                                  ]
                                >>[
                                  1
                                ]
                              >>[
                                (label15 ::
                                  (label16 ::
                                    (CHOOSE bound17 \in { <<
                                        FALSE, 1, <<"value1_OF_MODEL">>, [field6 |->
                                            step,
                                          field7 |-> "default_OF_MODEL"], "default_OF_MODEL"
                                      >>[
                                        4
                                      ],
                                      [field6 |-> 1,
                                        field7 |-> "default_OF_MODEL"],
                                      [field12 |->
                                          [field6 |-> step,
                                            field7 |-> "default_OF_MODEL"]][
                                        "field12"
                                      ] }:
                                      <<[field13 |-> FALSE]>>[1]["field13"]))[
                                    "field6"
                                  ])
                              ][
                                1
                              ])))),
                              (Tail(<<>>)),
                              (CHOOSE bound18 \in LET (*
                                @type: ((Int) => Set(Seq(<<MODEL>>)));
                              *)
                              LocalOp20(parameter19) ==
                                { (LET (*
                                    @type: (() => Seq(<<MODEL>>));
                                  *)
                                  LocalOp21 == <<<<"value1_OF_MODEL">>>>
                                  IN
                                  Append([
                                    (label22 ::
                                      (CHOOSE bound23 \in {[
                                        indexedArg24 \in {"value1_OF_MODEL"} |->
                                          [
                                            indexedArg25 \in {"1"} |->
                                              <<<<"value1_OF_MODEL">>>>
                                          ]
                                      ]}:
                                        FALSE))[
                                      (label26 ::
                                        (CHOOSE bound27 \in {"value1_OF_MODEL"}:
                                          FALSE))
                                    ][
                                      (CASE <<
                                          FALSE, step, <<"value1_OF_MODEL">>, [field6 |->
                                              1,
                                            field7 |-> "default_OF_MODEL"], "default_OF_MODEL"
                                        >>[
                                          1
                                        ]
                                          -> <<"1">>[
                                            <<
                                              FALSE, parameter19, <<
                                                "value1_OF_MODEL"
                                              >>, [field6 |-> step,
                                                field7 |-> "default_OF_MODEL"], "default_OF_MODEL"
                                            >>[
                                              2
                                            ]
                                          ])
                                    ] EXCEPT
                                      ![Head((label28 ::
                                        [
                                          [ <<1>> EXCEPT ![1] = parameter19 ] EXCEPT
                                            ![[
                                              terminalArg29 \in
                                                {[field14 |-> "1"]} |->
                                                step
                                            ][
                                              [field14 |-> ""]
                                            ]] =
                                              IF FALSE THEN 1 ELSE parameter19
                                        ]))] =
                                        [
                                          (Head(<<
                                            <<
                                              [field15 |-> <<"value1_OF_MODEL">>]
                                            >>
                                          >>[
                                            step
                                          ]))[
                                            "field15"
                                          ] EXCEPT
                                            ![1] = "model30_OF_MODEL"
                                        ]
                                  ], [field16 |-> <<<<"value1_OF_MODEL">>>>][
                                    "field16"
                                  ][
                                    [field6 |-> step,
                                      field7 |->
                                        (Head(<<<<"value1_OF_MODEL">>>>))[1]][
                                      "field6"
                                    ]
                                  ])),
                                  (LET (*
                                    @type: (() => Seq(<<MODEL>>));
                                  *)
                                  LocalOp31 ==
                                    Tail(((LET (*
                                      @type: ((Bool) => Seq(Seq(<<MODEL>>)));
                                    *)
                                    LocalOp33(parameter32) ==
                                      LET (*
                                        @type: (() => Seq(Seq(<<MODEL>>)));
                                      *)
                                      LocalOp34 ==
                                        [
                                          terminalArg35 \in {"1"} |->
                                            <<<<<<"value1_OF_MODEL">>>>>>
                                        ][
                                          ""
                                        ]
                                      IN
                                      IF parameter32
                                      THEN <<<<<<"value1_OF_MODEL">>>>>>
                                      ELSE <<<<<<"value1_OF_MODEL">>>>>>
                                    IN
                                    Append((LET (*
                                      @type: ((Seq(Seq(Str))) => { field17: { field18: { field19: Bool } }, field20: Str, field21: <<Bool>>, field22: Int, field23: Seq(Set(MODEL)) });
                                    *)
                                    LocalOp37(parameter36) ==
                                      [field17 |->
                                          <<[field18 |-> [field19 |-> FALSE]]>>[
                                            1
                                          ],
                                        field20 |->
                                          [field24 |-> "", field25 |-> ""][
                                            "field25"
                                          ],
                                        field21 |->
                                          [
                                            terminalArg38 \in
                                              {<<
                                                [
                                                  indexedArg39 \in
                                                    {[
                                                      indexedArg40 \in {TRUE} |->
                                                        1
                                                    ]} |->
                                                    [field26 |->
                                                        "value1_OF_MODEL"]
                                                ]
                                              >>} |->
                                              <<FALSE>>
                                          ][
                                            <<
                                              [
                                                terminalArg41 \in
                                                  {[
                                                    indexedArg42 \in {TRUE} |->
                                                      1
                                                  ]} |->
                                                  [field26 |->
                                                      "default_OF_MODEL"]
                                              ]
                                            >>
                                          ],
                                        field22 |->
                                          IF FALSE THEN 1 ELSE parameter19,
                                        field23 |->
                                          Append(<<{"value1_OF_MODEL"}>>, {"value1_OF_MODEL"})]
                                    IN
                                    LET (*
                                      @type: ((((Bool, Bool) => { field27: MODEL })) => { field28: { field29: Seq(Str), field30: Bool } });
                                    *)
                                    LocalOp44(parameter43(_, _)) ==
                                      CASE step < 1
                                          -> CHOOSE bound45 \in {[field28 |->
                                              [field29 |-> <<"1">>,
                                                field30 |-> TRUE]]}:
                                            FALSE
                                    IN
                                    <<<<<<"value1_OF_MODEL">>>>>>), (LET (*
                                      @type: (() => Seq({ field32: MODEL, field33: Int }));
                                    *)
                                    LocalOp46 ==
                                      CHOOSE bound47 \in {<<
                                        [field32 |-> "value1_OF_MODEL",
                                          field33 |-> 1]
                                      >>}:
                                        FALSE
                                    IN
                                    [field31 |-> <<<<"value1_OF_MODEL">>>>])[
                                      "field31"
                                    ])))[
                                      parameter19
                                    ])
                                  IN
                                  <<<<"value1_OF_MODEL">>>>),
                                  <<<<"value1_OF_MODEL">>>> }
                              IN
                              LET (*
                                @type: (() => Set(Seq(<<MODEL>>)));
                              *)
                              LocalOp48 ==
                                { <<<<"value1_OF_MODEL">>>>,
                                  <<<<"value2_OF_MODEL">>>> }
                              IN
                              LET (*
                                @type: ((((Set(Seq(Str))) => (Str -> Bool))) => Set(Seq(<<MODEL>>)));
                              *)
                              LocalOp50(parameter49(_)) ==
                                { <<<<"value1_OF_MODEL">>>>,
                                  <<<<"value2_OF_MODEL">>>> }
                              IN
                              LET (*
                                @type: (() => { field34: Set({ field35: Bool, field36: Str }), field37: Bool });
                              *)
                              LocalOp51 ==
                                [field34 |->
                                    { [field35 |-> TRUE, field36 |-> "1"],
                                      [field35 |-> FALSE, field36 |-> "2"],
                                      [field35 |-> TRUE, field36 |-> "3"] },
                                  field37 |-> FALSE]
                              IN
                              { <<<<"value1_OF_MODEL">>>>,
                                <<<<"value2_OF_MODEL">>>> }:
                                FALSE),
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>> }][
                          "field8"
                        ]
                          \ { <<<<"value1_OF_MODEL">>>>,
                            <<<<"value2_OF_MODEL">>>> }
                      IN
                      LET (*@type: (() => Str); *) LocalOp52 == "" IN
                      LET (*
                        @type: ((Bool) => Str);
                      *)
                      LocalOp54(parameter53) == ""
                      IN
                      ""),
                      "" } |->
                    [field5 |-> <<arg3>>]
                ]
                  \notin { [ indexedArg55 \in {"1"} |-> [field5 |-> <<"1">>] ],
                    [ indexedArg56 \in {"2"} |-> [field5 |-> <<"2">>] ],
                    [ indexedArg57 \in {"3"} |-> [field5 |-> <<"3">>] ] }
                  -> FALSE
                -> <<<<<<<<1>>>>>>, <<<<<<2>>>>>>, <<<<<<3>>>>>>>>
              [] FALSE -> <<<<<<<<1>>>>>>, <<<<<<2>>>>>>, <<<<<<3>>>>>>>>
              [] OTHER -> <<<<<<<<1>>>>>>, <<<<<<2>>>>>>, <<<<<<3>>>>>>>>)
              \o <<<<<<<<1>>>>>>, <<<<<<2>>>>>>, <<<<<<3>>>>>>>>)
              \o <<<<<<<<1>>>>>>, <<<<<<2>>>>>>, <<<<<<3>>>>>>>>)))))
        IN
        <<<<1>>, <<2>>, <<3>>>>)[
          step
        ][
          1
        ]
          ^ 1
          <= step
          -> FALSE
    [] OTHER -> FALSE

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
