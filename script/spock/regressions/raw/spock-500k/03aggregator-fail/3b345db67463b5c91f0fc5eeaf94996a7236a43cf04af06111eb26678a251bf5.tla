------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: (Seq(Str) -> MODEL), field1: Str };
  *)
  var0

VARIABLE
  (*
    @type: <<Seq(Str), ({ field2: Bool, field3: Bool, field4: Int, field5: Int, field6: Int } -> (Bool -> MODEL))>>;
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
  @type: ((MODEL) => Bool);
*)
Act4(actionArg3) ==
  var0'
      \in DOMAIN ([
        terminalArg5 \in
          { [field0 |-> [ indexedArg6 \in {<<"1">>} |-> "value1_OF_MODEL" ],
              field1 |-> "1"],
            [field0 |-> [ indexedArg7 \in {<<"2">>} |-> "value2_OF_MODEL" ],
              field1 |-> "2"],
            [field0 |-> [ indexedArg8 \in {<<"3">>} |-> "value3_OF_MODEL" ],
              field1 |-> "3"] } |->
          <<[field7 |-> <<var2, "">>]>>
      ])
    /\ UNCHANGED (<<var1, var2>>)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (label9 ::
        (IF "model10_OF_MODEL"
          \notin UNION ({}
            \intersect {(CASE {(\A q11 \in (CASE \A q12 \in Int: ~FALSE
                  -> IF IsFiniteSet({ <<
                      (label13 ::
                        (((Head([
                          (CASE label14 :: FALSE
                              -> (Tail(((CHOOSE bound15 \in { <<<<1>>>>,
                                <<<<1>>>>,
                                <<<<1>>>>,
                                <<<<1>>>>,
                                <<<<1>>>>,
                                <<<<1>>>>,
                                <<<<1>>>> }:
                                CASE FALSE -> FALSE [] FALSE -> FALSE)
                                \o <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>[
                                  (Len(<<TRUE, FALSE>>))
                                ])))[
                                (Len(((LET (*
                                  @type: (() => (Str -> MODEL));
                                *)
                                LocalOp19 ==
                                  [
                                    terminalArg20 \in { "1", "2", "3" } |->
                                      "default_OF_MODEL"
                                  ]
                                IN
                                Append((SubSeq(<<
                                  [
                                    indexedArg16 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ], [
                                    indexedArg17 \in {"2"} |->
                                      "value2_OF_MODEL"
                                  ], [
                                    indexedArg18 \in {"3"} |->
                                      "value3_OF_MODEL"
                                  ]
                                >>, 1, 1)), [
                                  terminalArg21 \in { "1", "2", "3" } |->
                                    "default_OF_MODEL"
                                ]))))
                                  ^ (LET (*
                                    @type: ((Seq(MODEL)) => Set(<<MODEL, { field10: Int, field11: Str, field12: Bool, field13: MODEL }>>));
                                  *)
                                  LocalOp23(parameter22) ==
                                    {<<
                                      "default_OF_MODEL", [field10 |-> 1,
                                        field11 |-> "",
                                        field12 |-> FALSE,
                                        field13 |-> "default_OF_MODEL"]
                                    >>}
                                  IN
                                  Head((CHOOSE bound24 \in { <<1>>, <<2>>, <<3>>
                                  }:
                                    FALSE))))
                              ]
                            [] LET (*
                              @type: (() => (MODEL -> Bool));
                            *)
                            LocalOp25 ==
                              label26 ::
                                (IF \A q27 \in Head(<<
                                  {<<{TRUE}>>}, {<<{FALSE}>>}
                                >>):
                                  <<
                                    [
                                      terminalArg28 \in
                                        { <<"value1_OF_MODEL">>,
                                          <<"value2_OF_MODEL">> } |->
                                        ""
                                    ]
                                  >>
                                    \notin { <<
                                        [
                                          indexedArg29 \in
                                            {<<"value1_OF_MODEL">>} |->
                                            "1"
                                        ]
                                      >>,
                                      <<
                                        [
                                          indexedArg30 \in
                                            {<<"value2_OF_MODEL">>} |->
                                            "2"
                                        ]
                                      >>,
                                      <<
                                        [
                                          indexedArg31 \in
                                            {<<"value3_OF_MODEL">>} |->
                                            "3"
                                        ]
                                      >> }
                                THEN label32 ::
                                  [
                                    [
                                      terminalArg33 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        FALSE
                                    ] EXCEPT
                                      !["default_OF_MODEL"] = FALSE
                                  ]
                                ELSE (CASE FALSE
                                    -> <<
                                      [
                                        terminalArg34 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          FALSE
                                      ], 1, FALSE
                                    >>
                                  [] OTHER
                                    -> <<
                                      [
                                        terminalArg35 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          FALSE
                                      ], 1, FALSE
                                    >>)[
                                  1
                                ])
                            IN
                            <<1, 2, 3>>[1] % 1 \div 1 <= 1
                              \/ (LET (*
                                @type: ((Str) => Bool);
                              *)
                              LocalOp37(parameter36) ==
                                IsFiniteSet([field14 |-> <<1, 2, 3>>,
                                  field15 |->
                                    { {[
                                        indexedArg38 \in {"value1_OF_MODEL"} |->
                                          TRUE
                                      ]},
                                      {[
                                        indexedArg39 \in {"value2_OF_MODEL"} |->
                                          FALSE
                                      ]} }][
                                  "field15"
                                ])
                              IN
                              \E q40 \in [
                                terminalArg41 \in { 1, 2, 3 } |->
                                  { "value1_OF_MODEL", "value2_OF_MODEL" }
                              ][
                                1
                              ]:
                                { "1", "2", "3" } = { "1", "2", "3" })
                              \/ <<TRUE, FALSE>>[
                                ((CASE FALSE -> 1) * (label42 :: 1))
                              ]
                              -> Tail((SubSeq([
                                terminalArg43 \in { {<<1>>}, {<<2>>}, {<<3>>} } |->
                                  <<<<1>>, <<2>>, <<3>>>>
                              ][
                                { <<1>>, <<2>>, <<3>> }
                              ], (1 ^ 1), <<1>>[1]))[
                                ([field16 |-> 1, field17 |-> 1]["field16"]
                                  ^ Cardinality({ 1, 2, 3 }))
                              ])
                                \o (CASE -2 >= <<>>[0]
                                    -> [
                                      <<1, 2, 3>> EXCEPT
                                        ![IF FALSE
                                        THEN <<
                                          [
                                            terminalArg44 \in { 1, 2, 3 } |->
                                              <<"1", "2", "3">>
                                          ], 1, [
                                            terminalArg45 \in
                                              { <<TRUE>>, <<FALSE>> } |->
                                              <<1, 2, 3>>
                                          ], 1, { "value1_OF_MODEL",
                                            "value2_OF_MODEL" }, 1, FALSE, 1
                                        >>[
                                          4
                                        ]
                                        ELSE 5] =
                                          (1 - 1) * <<1>>[1]
                                    ]
                                  [] (IF FALSE THEN 1 ELSE 1) >= 1 * 1
                                    /\ Cardinality({ 1, 2, 3 })
                                      >= Cardinality({ "value1_OF_MODEL",
                                        "value2_OF_MODEL" })
                                    /\ (<<TRUE, FALSE>> \o <<TRUE, FALSE>>)[
                                      (IF FALSE THEN 1 ELSE 1)
                                    ]
                                    -> Head([
                                      (LET (*
                                        @type: ((Set(Set(Int)), Int, Str) => MODEL);
                                      *)
                                      LocalOp49(parameter46, parameter47, parameter48) ==
                                        "default_OF_MODEL"
                                      IN
                                      LET (*
                                        @type: ((Int) => Seq(Seq(Int)));
                                      *)
                                      LocalOp51(parameter50) ==
                                        <<<<1>>, <<2>>, <<3>>>>
                                      IN
                                      <<<<1>>, <<2>>, <<3>>>>) EXCEPT
                                        ![1 * 1] = <<1, 1, 1, 1>>
                                    ])
                                  [] OTHER
                                    -> Append((Append((label52 :: <<1, 2, 3>>), (label53 ::
                                      1))), (IF FALSE
                                    THEN <<1, 2, 3>>
                                    ELSE <<1, 2, 3>>)[
                                      (1 \div 1)
                                    ]))) EXCEPT
                            ![1] = 1
                        ])
                          + 1)
                          ^ 1
                          - 1)
                          \div 1
                          + 1))
                    >>,
                    <<1, 2, 3>>,
                    <<1, 2, 3>>,
                    <<1, 2, 3>>,
                    <<1, 2, 3>>,
                    <<1, 2, 3>>,
                    <<1, 2, 3>> })
                  THEN [
                    terminalArg54 \in
                      { <<{"value1_OF_MODEL"}, 1>>,
                        <<{"value2_OF_MODEL"}, 2>>,
                        <<{"value3_OF_MODEL"}, 3>> } |->
                      <<
                        {[
                          indexedArg55 \in
                            {[
                              indexedArg56 \in {"1"} |->
                                [field8 |-> "value1_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg57 \in {"value1_OF_MODEL"} |-> 1 ]
                        ]}, {[
                          indexedArg58 \in
                            {[
                              indexedArg59 \in {"2"} |->
                                [field8 |-> "value2_OF_MODEL", field9 |-> FALSE]
                            ]} |->
                            [ indexedArg60 \in {"value2_OF_MODEL"} |-> 2 ]
                        ]}, {[
                          indexedArg61 \in
                            {[
                              indexedArg62 \in {"3"} |->
                                [field8 |-> "value3_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg63 \in {"value3_OF_MODEL"} |-> 3 ]
                        ]}
                      >>
                  ]
                  ELSE [
                    terminalArg64 \in
                      { <<{"value1_OF_MODEL"}, 1>>,
                        <<{"value2_OF_MODEL"}, 2>>,
                        <<{"value3_OF_MODEL"}, 3>> } |->
                      <<
                        {[
                          indexedArg65 \in
                            {[
                              indexedArg66 \in {"1"} |->
                                [field8 |-> "value1_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg67 \in {"value1_OF_MODEL"} |-> 1 ]
                        ]}, {[
                          indexedArg68 \in
                            {[
                              indexedArg69 \in {"2"} |->
                                [field8 |-> "value2_OF_MODEL", field9 |-> FALSE]
                            ]} |->
                            [ indexedArg70 \in {"value2_OF_MODEL"} |-> 2 ]
                        ]}, {[
                          indexedArg71 \in
                            {[
                              indexedArg72 \in {"3"} |->
                                [field8 |-> "value3_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg73 \in {"value3_OF_MODEL"} |-> 3 ]
                        ]}
                      >>
                  ]
                [] FALSE
                  -> [
                    terminalArg74 \in
                      { <<{"value1_OF_MODEL"}, 1>>,
                        <<{"value2_OF_MODEL"}, 2>>,
                        <<{"value3_OF_MODEL"}, 3>> } |->
                      <<
                        {[
                          indexedArg75 \in
                            {[
                              indexedArg76 \in {"1"} |->
                                [field8 |-> "value1_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg77 \in {"value1_OF_MODEL"} |-> 1 ]
                        ]}, {[
                          indexedArg78 \in
                            {[
                              indexedArg79 \in {"2"} |->
                                [field8 |-> "value2_OF_MODEL", field9 |-> FALSE]
                            ]} |->
                            [ indexedArg80 \in {"value2_OF_MODEL"} |-> 2 ]
                        ]}, {[
                          indexedArg81 \in
                            {[
                              indexedArg82 \in {"3"} |->
                                [field8 |-> "value3_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg83 \in {"value3_OF_MODEL"} |-> 3 ]
                        ]}
                      >>
                  ]
                [] FALSE
                  -> [
                    terminalArg84 \in
                      { <<{"value1_OF_MODEL"}, 1>>,
                        <<{"value2_OF_MODEL"}, 2>>,
                        <<{"value3_OF_MODEL"}, 3>> } |->
                      <<
                        {[
                          indexedArg85 \in
                            {[
                              indexedArg86 \in {"1"} |->
                                [field8 |-> "value1_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg87 \in {"value1_OF_MODEL"} |-> 1 ]
                        ]}, {[
                          indexedArg88 \in
                            {[
                              indexedArg89 \in {"2"} |->
                                [field8 |-> "value2_OF_MODEL", field9 |-> FALSE]
                            ]} |->
                            [ indexedArg90 \in {"value2_OF_MODEL"} |-> 2 ]
                        ]}, {[
                          indexedArg91 \in
                            {[
                              indexedArg92 \in {"3"} |->
                                [field8 |-> "value3_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg93 \in {"value3_OF_MODEL"} |-> 3 ]
                        ]}
                      >>
                  ]
                [] OTHER
                  -> [
                    terminalArg94 \in
                      { <<{"value1_OF_MODEL"}, 1>>,
                        <<{"value2_OF_MODEL"}, 2>>,
                        <<{"value3_OF_MODEL"}, 3>> } |->
                      <<
                        {[
                          indexedArg95 \in
                            {[
                              indexedArg96 \in {"1"} |->
                                [field8 |-> "value1_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg97 \in {"value1_OF_MODEL"} |-> 1 ]
                        ]}, {[
                          indexedArg98 \in
                            {[
                              indexedArg99 \in {"2"} |->
                                [field8 |-> "value2_OF_MODEL", field9 |-> FALSE]
                            ]} |->
                            [ indexedArg100 \in {"value2_OF_MODEL"} |-> 2 ]
                        ]}, {[
                          indexedArg101 \in
                            {[
                              indexedArg102 \in {"3"} |->
                                [field8 |-> "value3_OF_MODEL", field9 |-> TRUE]
                            ]} |->
                            [ indexedArg103 \in {"value3_OF_MODEL"} |-> 3 ]
                        ]}
                      >>
                  ])[
                <<{ "value1_OF_MODEL", "value2_OF_MODEL" }, 1>>
              ][
                1
              ]:
                FALSE)}
                \subseteq { TRUE, FALSE }
                -> <<FALSE, { "value1_OF_MODEL", "value2_OF_MODEL" }>>)[
              2
            ]})
        THEN [field0 |->
            [
              terminalArg104 \in { <<"1">>, <<"2">>, <<"3">> } |->
                "default_OF_MODEL"
            ],
          field1 |-> ""]
        ELSE [field0 |->
            [
              terminalArg105 \in { <<"1">>, <<"2">>, <<"3">> } |->
                "default_OF_MODEL"
            ],
          field1 |-> ""]))
    /\ var1
      \in { <<
          <<"1">>, [
            indexedArg106 \in
              {[field2 |-> TRUE,
                field3 |-> TRUE,
                field4 |-> 1,
                field5 |-> 1,
                field6 |-> 1]} |->
              [ indexedArg107 \in {TRUE} |-> "value1_OF_MODEL" ]
          ]
        >>,
        <<
          <<"2">>, [
            indexedArg108 \in
              {[field2 |-> FALSE,
                field3 |-> FALSE,
                field4 |-> 2,
                field5 |-> 2,
                field6 |-> 2]} |->
              [ indexedArg109 \in {FALSE} |-> "value2_OF_MODEL" ]
          ]
        >>,
        <<
          <<"3">>, [
            indexedArg110 \in
              {[field2 |-> TRUE,
                field3 |-> TRUE,
                field4 |-> 3,
                field5 |-> 3,
                field6 |-> 3]} |->
              [ indexedArg111 \in {TRUE} |-> "value3_OF_MODEL" ]
          ]
        >> }
    /\ var2 = FALSE
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var1' = (CASE label112 :: FALSE -> var1 [] OTHER -> var1)
        /\ UNCHANGED (<<var0, var2>>)
        /\ step' = step + 1
        /\ var2
        /\ ((\E q113 \in { <<>>[
              (LET (*
                @type: (((({ field18: MODEL }) => (<<MODEL>> -> Seq(Bool))), Set(MODEL)) => Int);
              *)
              LocalOp116(parameter114(_), parameter115) == <<1>>[1]
              IN
              Len((Head((CHOOSE bound117 \in { (label118 ::
                  <<<<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>>>>),
                <<<<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>>>> }:
                (label119(bound117) ::
                  [
                    [ terminalArg229 \in { {"1"}, {"2"}, {"3"} } |-> var2 ] EXCEPT
                      ![{ "",
                        (label120 ::
                          [ terminalArg121 \in { {TRUE}, {FALSE} } |-> "" ][
                            (LET (*
                              @type: ((MODEL) => Seq(Set(Set(Int))));
                            *)
                            LocalOp123(parameter122) ==
                              CHOOSE bound124 \in { <<{{1}}>>, <<{{2}}>> }: var2
                            IN
                            LET (*
                              @type: (() => <<Str, { field19: Set(Bool), field20: Bool }>>);
                            *)
                            LocalOp125 ==
                              LET (*
                                @type: ((Int) => (Seq(Int) -> Set((MODEL -> Bool))));
                              *)
                              LocalOp127(parameter126) ==
                                [
                                  (LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp128 ==
                                    CASE [
                                          (<<
                                            [field22 |->
                                                <<"1", <<TRUE>>, <<"1">>>>,
                                              field23 |-> TRUE], [field22 |->
                                                <<"2", <<FALSE>>, <<"2">>>>,
                                              field23 |-> FALSE]
                                          >>
                                            \o (label129 ::
                                              <<
                                                [field22 |->
                                                    <<"", <<TRUE>>, <<"">>>>,
                                                  field23 |-> var2], [field22 |->
                                                    <<"", <<TRUE>>, <<"">>>>,
                                                  field23 |-> FALSE]
                                              >>))[
                                            ([
                                              terminalArg130 \in
                                                { [field26 |->
                                                      {[
                                                        indexedArg131 \in
                                                          {"value1_OF_MODEL"} |->
                                                          1
                                                      ]},
                                                    field27 |->
                                                      [
                                                        indexedArg132 \in
                                                          {<<TRUE>>} |->
                                                          "value1_OF_MODEL"
                                                      ],
                                                    field28 |-> <<{1}>>,
                                                    field29 |->
                                                      [field30 |-> "1"]],
                                                  [field26 |->
                                                      {[
                                                        indexedArg133 \in
                                                          {"value2_OF_MODEL"} |->
                                                          2
                                                      ]},
                                                    field27 |->
                                                      [
                                                        indexedArg134 \in
                                                          {<<FALSE>>} |->
                                                          "value2_OF_MODEL"
                                                      ],
                                                    field28 |-> <<{2}>>,
                                                    field29 |->
                                                      [field30 |-> "2"]] } |->
                                                <<
                                                  1, [
                                                    terminalArg135 \in
                                                      {<<"value1_OF_MODEL">>} |->
                                                      parameter126
                                                  ], [field24 |-> <<1>>,
                                                    field25 |-> <<TRUE>>]
                                                >>
                                            ][
                                              [field26 |->
                                                  { [
                                                      indexedArg136 \in
                                                        {"value1_OF_MODEL"} |->
                                                        1
                                                    ],
                                                    [
                                                      indexedArg137 \in
                                                        {"value2_OF_MODEL"} |->
                                                        2
                                                    ] },
                                                field27 |->
                                                  [
                                                    terminalArg138 \in
                                                      { <<TRUE>>, <<FALSE>> } |->
                                                      "default_OF_MODEL"
                                                  ],
                                                field28 |-> <<{ 1, 2 }>>,
                                                field29 |-> [field30 |-> ""]]
                                            ][
                                              1
                                            ]
                                              - <<1>>[1]
                                                \div [field31 |-> parameter126][
                                                  "field31"
                                                ])
                                          ][
                                            "field22"
                                          ] EXCEPT
                                            ![3] =
                                              [
                                                [
                                                  [
                                                    terminalArg142 \in
                                                      { [field33 |-> 1,
                                                          field34 |->
                                                            <<
                                                              [
                                                                indexedArg143 \in
                                                                  {"1"} |->
                                                                  "value1_OF_MODEL"
                                                              ], [field35 |->
                                                                  "1",
                                                                field36 |->
                                                                  "value1_OF_MODEL",
                                                                field37 |-> 1,
                                                                field38 |-> "1",
                                                                field39 |-> 1], <<
                                                                1
                                                              >>, [
                                                                indexedArg144 \in
                                                                  {TRUE} |->
                                                                  TRUE
                                                              ], "value1_OF_MODEL",
                                                              "value1_OF_MODEL",
                                                              "1", {"1"}
                                                            >>,
                                                          field40 |->
                                                            <<
                                                              [
                                                                indexedArg145 \in
                                                                  {"value1_OF_MODEL"} |->
                                                                  "1"
                                                              ], TRUE, {1}, <<
                                                                TRUE
                                                              >>
                                                            >>],
                                                        [field33 |-> 2,
                                                          field34 |->
                                                            <<
                                                              [
                                                                indexedArg146 \in
                                                                  {"2"} |->
                                                                  "value2_OF_MODEL"
                                                              ], [field35 |->
                                                                  "2",
                                                                field36 |->
                                                                  "value2_OF_MODEL",
                                                                field37 |-> 2,
                                                                field38 |-> "2",
                                                                field39 |-> 2], <<
                                                                2
                                                              >>, [
                                                                indexedArg147 \in
                                                                  {FALSE} |->
                                                                  FALSE
                                                              ], "value2_OF_MODEL",
                                                              "value2_OF_MODEL",
                                                              "2", {"2"}
                                                            >>,
                                                          field40 |->
                                                            <<
                                                              [
                                                                indexedArg148 \in
                                                                  {"value2_OF_MODEL"} |->
                                                                  "2"
                                                              ], FALSE, {2}, <<
                                                                FALSE
                                                              >>
                                                            >>] } |->
                                                      [field32 |->
                                                          <<
                                                            parameter126, <<"">>
                                                          >>]
                                                  ] EXCEPT
                                                    ![[field33 |-> 1,
                                                      field34 |->
                                                        <<
                                                          [
                                                            terminalArg139 \in
                                                              { "1", "2" } |->
                                                              "default_OF_MODEL"
                                                          ], [field35 |-> "",
                                                            field36 |->
                                                              "default_OF_MODEL",
                                                            field37 |->
                                                              parameter126,
                                                            field38 |-> "",
                                                            field39 |-> 1], <<
                                                            parameter126
                                                          >>, [
                                                            terminalArg140 \in
                                                              { TRUE, FALSE } |->
                                                              var2
                                                          ], "default_OF_MODEL",
                                                          "default_OF_MODEL", "",
                                                          { "1", "2" }
                                                        >>,
                                                      field40 |->
                                                        <<
                                                          [
                                                            terminalArg141 \in
                                                              { "value1_OF_MODEL",
                                                                "value2_OF_MODEL"
                                                              } |->
                                                              ""
                                                          ], FALSE, { 1, 2 }, <<
                                                            TRUE, FALSE
                                                          >>
                                                        >>]] =
                                                      [field32 |-> <<1, <<"">>>>]
                                                ][
                                                  [field33 |-> 1,
                                                    field34 |->
                                                      <<
                                                        [
                                                          terminalArg149 \in
                                                            { "1", "2" } |->
                                                            "default_OF_MODEL"
                                                        ], [field35 |-> "",
                                                          field36 |->
                                                            "default_OF_MODEL",
                                                          field37 |->
                                                            parameter126,
                                                          field38 |-> "",
                                                          field39 |-> 1], <<
                                                          parameter126
                                                        >>, [
                                                          terminalArg150 \in
                                                            { TRUE, FALSE } |->
                                                            var2
                                                        ], "default_OF_MODEL", "default_OF_MODEL",
                                                        "", { "1", "2" }
                                                      >>,
                                                    field40 |->
                                                      <<
                                                        [
                                                          terminalArg151 \in
                                                            { "value1_OF_MODEL",
                                                              "value2_OF_MODEL" } |->
                                                            ""
                                                        ], FALSE, { 1, 2 }, <<
                                                          TRUE, FALSE
                                                        >>
                                                      >>]
                                                ][
                                                  "field32"
                                                ][
                                                  2
                                                ] EXCEPT
                                                  ![1] =
                                                    [
                                                      arg152 \in
                                                        { {[field41 |-> 1,
                                                            field42 |-> TRUE,
                                                            field43 |-> <<TRUE>>]},
                                                          {[field41 |-> 2,
                                                            field42 |-> FALSE,
                                                            field43 |->
                                                              <<FALSE>>]} } |->
                                                        LET (*
                                                          @type: (() => { field44: { field45: MODEL } });
                                                        *)
                                                        LocalOp153 ==
                                                          [
                                                            terminalArg154 \in
                                                              { 1, 2 } |->
                                                              [field44 |->
                                                                  [field45 |->
                                                                      "default_OF_MODEL"]]
                                                          ][
                                                            1
                                                          ]
                                                        IN
                                                        <<"1", "2">>[
                                                          parameter126
                                                        ]
                                                    ][
                                                      {[field41 |-> parameter126,
                                                        field42 |->
                                                          "" \in { "1", "2" },
                                                        field43 |->
                                                          LET (*
                                                            @type: ((Set(({ field46: Bool } -> Bool)), Bool) => Str);
                                                          *)
                                                          LocalOp157(parameter155,
                                                          parameter156) ==
                                                            ""
                                                          IN
                                                          LET (*
                                                            @type: (() => <<Bool>>);
                                                          *)
                                                          LocalOp158 == <<var2>>
                                                          IN
                                                          LET (*
                                                            @type: ((Bool) => <<Bool>>);
                                                          *)
                                                          LocalOp160(parameter159) ==
                                                            <<FALSE>>
                                                          IN
                                                          <<var2>>]}
                                                    ]
                                              ]
                                        ]
                                          \in { <<"1", <<TRUE>>, <<"1">>>>,
                                            <<"2", <<FALSE>>, <<"2">>>> }
                                        /\ [
                                          (LET (*
                                            @type: ((MODEL) => Bool);
                                          *)
                                          LocalOp162(parameter161) ==
                                            { [field49 |-> parameter161,
                                                field50 |-> FALSE,
                                                field51 |-> "",
                                                field52 |-> 1],
                                              [field49 |-> "default_OF_MODEL",
                                                field50 |-> var2,
                                                field51 |-> "",
                                                field52 |-> parameter126] }
                                              \subseteq {[field49 |->
                                                  parameter161,
                                                field50 |-> FALSE,
                                                field51 |-> "",
                                                field52 |-> 1]}
                                          IN
                                          LET (*
                                            @type: (() => ({ field48: Bool } -> { field47: <<Bool>> }));
                                          *)
                                          LocalOp163 ==
                                            [
                                              [field53 |-> parameter126,
                                                field54 |->
                                                  [
                                                    terminalArg164 \in
                                                      { [field48 |-> TRUE],
                                                        [field48 |-> FALSE] } |->
                                                      [field47 |-> <<var2>>]
                                                  ],
                                                field55 |->
                                                  [
                                                    terminalArg165 \in
                                                      { <<1>>, <<2>> } |->
                                                      <<1>>
                                                  ]] EXCEPT
                                                !["field53"] = parameter126
                                            ][
                                              "field54"
                                            ]
                                          IN
                                          LET (*
                                            @type: ((Seq({ field56: MODEL, field57: Seq(Bool), field58: Seq(Bool), field59: Str, field60: Str }), MODEL, <<<<Set(Int)>>, (MODEL -> Int)>>, MODEL, (Int -> Set(Bool)), <<Int, { field61: Int, field62: Set(MODEL), field63: Seq(Str), field64: <<Int, Int>> }>>, Set(Int), <<{ field65: Str }, Set(Set(Str))>>) => <<Str>>);
                                          *)
                                          LocalOp174(parameter166, parameter167,
                                          parameter168, parameter169, parameter170,
                                          parameter171, parameter172, parameter173) ==
                                            CASE label175 :: FALSE
                                                -> [ <<"">> EXCEPT ![1] = "" ]
                                              [] <<var2>>[1] -> <<"">>
                                              [] var2 -> <<"">>
                                              [] OTHER
                                                -> [ <<"">> EXCEPT ![1] = "" ]
                                          IN
                                          LET (*
                                            @type: ((((Set(Str) -> Bool) -> Str)) => ({ field48: Bool } -> { field47: <<Bool>> }));
                                          *)
                                          LocalOp177(parameter176) ==
                                            CHOOSE bound178 \in {[
                                              terminalArg179 \in
                                                { [field48 |-> TRUE],
                                                  [field48 |-> FALSE] } |->
                                                [field47 |-> <<FALSE>>]
                                            ]}:
                                              IsFiniteSet({ [field66 |->
                                                    [
                                                      indexedArg180 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "value1_OF_MODEL"
                                                    ],
                                                  field67 |-> 1,
                                                  field68 |->
                                                    [
                                                      indexedArg181 \in
                                                        {<<
                                                          TRUE, 1, TRUE, "value1_OF_MODEL",
                                                          "1", TRUE
                                                        >>} |->
                                                        <<"value1_OF_MODEL">>
                                                    ]],
                                                [field66 |->
                                                    [
                                                      indexedArg182 \in
                                                        {"value2_OF_MODEL"} |->
                                                        "value2_OF_MODEL"
                                                    ],
                                                  field67 |-> 2,
                                                  field68 |->
                                                    [
                                                      indexedArg183 \in
                                                        {<<
                                                          FALSE, 2, FALSE, "value2_OF_MODEL",
                                                          "2", FALSE
                                                        >>} |->
                                                        <<"value2_OF_MODEL">>
                                                    ]] })
                                          IN
                                          LET (*
                                            @type: ((((Str, <<Int, Bool, Seq(Int)>>) => Str)) => ({ field48: Bool } -> { field47: <<Bool>> }));
                                          *)
                                          LocalOp185(parameter184(_, _)) ==
                                            Head((Tail(<<
                                              [
                                                indexedArg186 \in
                                                  {[field48 |-> TRUE]} |->
                                                  [field47 |-> <<TRUE>>]
                                              ], [
                                                indexedArg187 \in
                                                  {[field48 |-> FALSE]} |->
                                                  [field47 |-> <<FALSE>>]
                                              ]
                                            >>)))
                                          IN
                                          LET (*
                                            @type: (() => ({ field48: Bool } -> { field47: <<Bool>> }));
                                          *)
                                          LocalOp188 ==
                                            [
                                              terminalArg189 \in
                                                { [field48 |-> TRUE],
                                                  [field48 |-> FALSE] } |->
                                                [field47 |-> <<var2>>]
                                            ]
                                          IN
                                          LocalOp188)[
                                            (LET (*
                                              @type: (() => { field48: Bool });
                                            *)
                                            LocalOp190 ==
                                              (LET (*
                                                @type: ((Int, MODEL) => Seq({ field48: Bool }));
                                              *)
                                              LocalOp193(parameter191, parameter192) ==
                                                <<
                                                  [field48 |-> TRUE], [field48 |->
                                                      FALSE]
                                                >>
                                              IN
                                              Head((LET (*
                                                @type: (() => Seq({ field48: Bool }));
                                              *)
                                              LocalOp194 ==
                                                <<
                                                  [field48 |-> TRUE], [field48 |->
                                                      FALSE]
                                                >>
                                              IN
                                              <<
                                                [field48 |-> TRUE], [field48 |->
                                                    FALSE]
                                              >>)))
                                            IN
                                            LocalOp190)
                                          ] EXCEPT
                                            !["field47"] =
                                              CHOOSE bound195 \in { [field69 |->
                                                    [
                                                      terminalArg196 \in {<<1>>} |->
                                                        <<FALSE>>
                                                    ]][
                                                  "field69"
                                                ][
                                                  (CHOOSE bound197 \in {<<1>>}:
                                                    var2)
                                                ],
                                                (Head(<<
                                                  [field70 |-> <<TRUE>>,
                                                    field71 |-> <<TRUE>>]
                                                >>))[
                                                  "field71"
                                                ] }:
                                                var2
                                        ][
                                          "field47"
                                        ][
                                          1
                                        ]
                                        /\ var2
                                        -> CHOOSE bound198 \in DOMAIN Head(((LET (*
                                          @type: (() => MODEL);
                                        *)
                                        LocalOp199 == "model200_OF_MODEL"
                                        IN
                                        Append((LET (*
                                          @type: (() => Seq((Str -> Bool)));
                                        *)
                                        LocalOp201 ==
                                          CASE var2 -> <<>>
                                            [] var2
                                              -> <<
                                                [
                                                  terminalArg202 \in {"1"} |->
                                                    FALSE
                                                ], <<
                                                  [
                                                    indexedArg203 \in {"1"} |->
                                                      TRUE
                                                  ]
                                                >>[
                                                  1
                                                ]
                                              >>
                                            [] var2
                                              -> <<
                                                [
                                                  indexedArg204 \in {"1"} |->
                                                    TRUE
                                                ], [
                                                  indexedArg205 \in {"2"} |->
                                                    FALSE
                                                ]
                                              >>
                                            [] var2
                                              -> <<
                                                [
                                                  indexedArg206 \in {"1"} |->
                                                    TRUE
                                                ], [
                                                  indexedArg207 \in {"2"} |->
                                                    FALSE
                                                ]
                                              >>
                                            [] OTHER
                                              -> <<
                                                [
                                                  indexedArg208 \in {"1"} |->
                                                    TRUE
                                                ], [
                                                  indexedArg209 \in {"2"} |->
                                                    FALSE
                                                ]
                                              >>
                                        IN
                                        <<
                                          [ indexedArg210 \in {"1"} |-> TRUE ], [
                                            indexedArg211 \in {"2"} |->
                                              FALSE
                                          ]
                                        >>), [
                                          terminalArg212 \in { "1", "2" } |->
                                            FALSE
                                        ])))):
                                          var2
                                      [] FALSE -> ""
                                      [] var2 -> ""
                                      [] OTHER -> ""
                                  IN
                                  <<
                                    [
                                      indexedArg213 \in
                                        {[field21 |->
                                            [ indexedArg214 \in {<<1>>} |-> 1 ]]} |->
                                        [
                                          indexedArg215 \in {<<1>>} |->
                                            {[
                                              indexedArg216 \in
                                                {"value1_OF_MODEL"} |->
                                                TRUE
                                            ]}
                                        ]
                                    ], [
                                      indexedArg217 \in
                                        {[field21 |->
                                            [ indexedArg218 \in {<<2>>} |-> 2 ]]} |->
                                        [
                                          indexedArg219 \in {<<2>>} |->
                                            {[
                                              indexedArg220 \in
                                                {"value2_OF_MODEL"} |->
                                                FALSE
                                            ]}
                                        ]
                                    ]
                                  >>) EXCEPT
                                    ![parameter126] =
                                      [
                                        terminalArg221 \in
                                          { [field21 |->
                                                [
                                                  indexedArg222 \in {<<1>>} |->
                                                    1
                                                ]],
                                            [field21 |->
                                                [
                                                  indexedArg223 \in {<<2>>} |->
                                                    2
                                                ]] } |->
                                          [
                                            terminalArg224 \in {<<1>>} |->
                                              {[
                                                indexedArg225 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ]}
                                          ]
                                      ]
                                ][
                                  1
                                ][
                                  [field21 |->
                                      [
                                        terminalArg226 \in { <<1>>, <<2>> } |->
                                          parameter126
                                      ]]
                                ]
                              IN
                              LET (*
                                @type: (() => MODEL);
                              *)
                              LocalOp227 == "default_OF_MODEL"
                              IN
                              <<
                                "", [field19 |-> { TRUE, FALSE },
                                  field20 |-> FALSE]
                              >>
                            IN
                            LET (*
                              @type: (() => Set(MODEL));
                            *)
                            LocalOp228 ==
                              { "value1_OF_MODEL", "value2_OF_MODEL" }
                            IN
                            <<
                              "", [field19 |-> { TRUE, FALSE },
                                field20 |-> var2]
                            >>)[
                              2
                            ][
                              "field19"
                            ]
                          ]),
                        "",
                        "",
                        "" }] =
                        FALSE
                  ])[
                  { "1", "2", "3" }
                ])))))
            ],
            1,
            1,
            1,
            1,
            1 }:
            FALSE)
          \/ var2)
        /\ FALSE))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  [field2 |-> var2,
    field3 |-> FALSE,
    field4 |-> step,
    field5 |-> 1,
    field6 |-> step][
    "field3"
  ]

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
