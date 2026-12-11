------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: (Str -> Bool);
  *)
  var0

VARIABLE
  (*
    @type: (Int -> <<<<Bool, Int, Str>>>>);
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Str, <<(Int -> <<Int>>)>>, Int) => Int);
*)
Op6(parameter3, parameter4, parameter5) ==
  LET (*@type: ((Bool) => Int); *) LocalOp8(parameter7) == parameter5 IN
  label9 :: parameter5

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (LET (*
        @type: ((Str, Int, Set((MODEL -> { field6: Str, field7: Bool }))) => (Str -> Bool));
      *)
      LocalOp31(parameter28, parameter29, parameter30) ==
        Head(<<
          (CHOOSE bound32 \in {(CASE IF CASE IF FALSE
              THEN Head((CHOOSE bound33 \in Head((CHOOSE bound34 \in CHOOSE bound35 \in
              { {<<
                  <<
                    <<
                      {[field8 |-> <<TRUE>>,
                        field9 |-> <<"value1_OF_MODEL">>,
                        field10 |-> 1,
                        field11 |-> 1]}
                    >>
                  >>
                >>},
                {<<
                  <<
                    <<
                      {[field8 |-> <<FALSE>>,
                        field9 |-> <<"value2_OF_MODEL">>,
                        field10 |-> 2,
                        field11 |-> 2]}
                    >>
                  >>
                >>},
                {<<
                  <<
                    <<
                      {[field8 |-> <<TRUE>>,
                        field9 |-> <<"value3_OF_MODEL">>,
                        field10 |-> 3,
                        field11 |-> 3]}
                    >>
                  >>
                >>} }:
                ~IsFiniteSet({(Head(<<
                  <<<<"1">>, {[field12 |-> "value1_OF_MODEL", field13 |-> 1]}>>,
                  <<<<"2">>, {[field12 |-> "value2_OF_MODEL", field13 |-> 2]}>>,
                  <<<<"3">>, {[field12 |-> "value3_OF_MODEL", field13 |-> 3]}>>
                >>))}):
                FALSE)[
                parameter29
              ][
                1
              ]):
                FALSE)[
                "field8"
              ])
              ELSE FALSE
                -> FALSE
            THEN FALSE
            ELSE FALSE
              -> [
                terminalArg36 \in
                  { {<<<<1>>, "1", <<1>>>>},
                    {<<<<2>>, "2", <<2>>>>},
                    {<<<<3>>, "3", <<3>>>>} } |->
                  [ terminalArg37 \in { "1", "2", "3" } |-> FALSE ]
              ])[
            { <<<<1>>, "1", <<1>>>>,
              <<<<2>>, "2", <<2>>>>,
              <<<<3>>, "3", <<3>>>> }
          ]}:
            FALSE)
        >>)
      IN
      [ terminalArg38 \in { "1", "2", "3" } |-> FALSE ])
    /\ var1 = [ terminalArg39 \in { 1, 2, 3 } |-> <<<<FALSE, 1, "">>>> ]
    /\ var2 = 1
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in { [
              var0 EXCEPT
                ![[field16 |->
                    (CASE (CASE (CHOOSE bound40 \in { [
                            (CHOOSE bound41 \in CASE (Tail([
                                <<TRUE, FALSE>> EXCEPT
                                  ![IF Head((Tail((label42 ::
                                      (Tail([
                                        terminalArg43 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          <<
                                            <<
                                              <<{"value1_OF_MODEL"}>>, "1", [
                                                indexedArg44 \in
                                                  {<<1, "value1_OF_MODEL">>} |->
                                                  "1"
                                              ], [field19 |-> TRUE], "1"
                                            >>, <<
                                              <<{"value2_OF_MODEL"}>>, "2", [
                                                indexedArg45 \in
                                                  {<<2, "value2_OF_MODEL">>} |->
                                                  "2"
                                              ], [field19 |-> FALSE], "2"
                                            >>
                                          >>
                                      ][
                                        (CHOOSE bound46 \in CHOOSE bound47 \in {
                                        {"value1_OF_MODEL"},
                                          {"value2_OF_MODEL"} }:
                                          FALSE:
                                          <<FALSE, var2, "">>[1])
                                      ]))))))
                                      = [
                                        (CASE [
                                            terminalArg48 \in { "1", "2", "3" } |->
                                              FALSE
                                          ][
                                            (label49 ::
                                              [
                                                terminalArg50 \in { 1, 2, 3 } |->
                                                  ""
                                              ])[
                                              var2
                                            ]
                                          ]
                                            -> [
                                              [
                                                [
                                                  (IF FALSE
                                                  THEN [
                                                    terminalArg91 \in
                                                      { "value1_OF_MODEL",
                                                        "value2_OF_MODEL" } |->
                                                      [
                                                        terminalArg92 \in
                                                          { {[
                                                              indexedArg93 \in
                                                                {<<"1", "1">>} |->
                                                                "value1_OF_MODEL"
                                                            ]},
                                                            {[
                                                              indexedArg94 \in
                                                                {<<"2", "2">>} |->
                                                                "value2_OF_MODEL"
                                                            ]} } |->
                                                          <<
                                                            <<
                                                              <<
                                                                {"value1_OF_MODEL"}
                                                              >>, "", [
                                                                terminalArg95 \in
                                                                  {<<
                                                                    1, "value1_OF_MODEL"
                                                                  >>} |->
                                                                  ""
                                                              ], [field19 |->
                                                                  FALSE], ""
                                                            >>, [
                                                              terminalArg96 \in
                                                                {"value1_OF_MODEL"} |->
                                                                [field20 |->
                                                                    "default_OF_MODEL",
                                                                  field21 |->
                                                                    FALSE]
                                                            ]
                                                          >>
                                                      ]
                                                  ]
                                                  ELSE [
                                                    terminalArg97 \in
                                                      { "value1_OF_MODEL",
                                                        "value2_OF_MODEL" } |->
                                                      [
                                                        terminalArg98 \in
                                                          { {[
                                                              indexedArg99 \in
                                                                {<<"1", "1">>} |->
                                                                "value1_OF_MODEL"
                                                            ]},
                                                            {[
                                                              indexedArg100 \in
                                                                {<<"2", "2">>} |->
                                                                "value2_OF_MODEL"
                                                            ]} } |->
                                                          <<
                                                            <<
                                                              <<
                                                                {"value1_OF_MODEL"}
                                                              >>, "", [
                                                                terminalArg101 \in
                                                                  {<<
                                                                    1, "value1_OF_MODEL"
                                                                  >>} |->
                                                                  ""
                                                              ], [field19 |->
                                                                  FALSE], ""
                                                            >>, [
                                                              terminalArg102 \in
                                                                {"value1_OF_MODEL"} |->
                                                                [field20 |->
                                                                    "default_OF_MODEL",
                                                                  field21 |->
                                                                    FALSE]
                                                            ]
                                                          >>
                                                      ]
                                                  ])[
                                                    (CASE FALSE
                                                        -> "default_OF_MODEL"
                                                      [] OTHER
                                                        -> "default_OF_MODEL")
                                                  ] EXCEPT
                                                    ![(LET (*
                                                      @type: ((Int) => <<Bool>>);
                                                    *)
                                                    LocalOp52(parameter51) ==
                                                      <<FALSE>>
                                                    IN
                                                    [field22 |->
                                                        { [
                                                            indexedArg53 \in
                                                              {<<"1", "1">>} |->
                                                              "value1_OF_MODEL"
                                                          ],
                                                          [
                                                            indexedArg54 \in
                                                              {<<"2", "2">>} |->
                                                              "value2_OF_MODEL"
                                                          ],
                                                          [
                                                            indexedArg55 \in
                                                              {<<"3", "3">>} |->
                                                              "value3_OF_MODEL"
                                                          ] }])[
                                                      "field22"
                                                    ]] =
                                                      [
                                                        (CHOOSE bound56 \in { <<
                                                            <<
                                                              <<
                                                                {"value1_OF_MODEL"}
                                                              >>, "1", [
                                                                indexedArg57 \in
                                                                  {<<
                                                                    1, "value1_OF_MODEL"
                                                                  >>} |->
                                                                  "1"
                                                              ], [field19 |->
                                                                  TRUE], "1"
                                                            >>, [
                                                              indexedArg58 \in
                                                                {"value1_OF_MODEL"} |->
                                                                [field20 |->
                                                                    "value1_OF_MODEL",
                                                                  field21 |->
                                                                    TRUE]
                                                            ]
                                                          >>,
                                                          <<
                                                            <<
                                                              <<
                                                                {"value2_OF_MODEL"}
                                                              >>, "2", [
                                                                indexedArg59 \in
                                                                  {<<
                                                                    2, "value2_OF_MODEL"
                                                                  >>} |->
                                                                  "2"
                                                              ], [field19 |->
                                                                  FALSE], "2"
                                                            >>, [
                                                              indexedArg60 \in
                                                                {"value2_OF_MODEL"} |->
                                                                [field20 |->
                                                                    "value2_OF_MODEL",
                                                                  field21 |->
                                                                    FALSE]
                                                            ]
                                                          >>,
                                                          <<
                                                            <<
                                                              <<
                                                                {"value3_OF_MODEL"}
                                                              >>, "3", [
                                                                indexedArg61 \in
                                                                  {<<
                                                                    3, "value3_OF_MODEL"
                                                                  >>} |->
                                                                  "3"
                                                              ], [field19 |->
                                                                  TRUE], "3"
                                                            >>, [
                                                              indexedArg62 \in
                                                                {"value3_OF_MODEL"} |->
                                                                [field20 |->
                                                                    "value3_OF_MODEL",
                                                                  field21 |->
                                                                    TRUE]
                                                            ]
                                                          >> }:
                                                          FALSE) EXCEPT
                                                          ![1] =
                                                            <<
                                                              <<
                                                                <<
                                                                  {"value1_OF_MODEL"}
                                                                >>, "1", [
                                                                  indexedArg63 \in
                                                                    {<<
                                                                      1, "value1_OF_MODEL"
                                                                    >>} |->
                                                                    "1"
                                                                ], [field19 |->
                                                                    TRUE], "1"
                                                              >>, <<
                                                                <<
                                                                  {"value2_OF_MODEL"}
                                                                >>, "2", [
                                                                  indexedArg64 \in
                                                                    {<<
                                                                      2, "value2_OF_MODEL"
                                                                    >>} |->
                                                                    "2"
                                                                ], [field19 |->
                                                                    FALSE], "2"
                                                              >>, <<
                                                                <<
                                                                  {"value3_OF_MODEL"}
                                                                >>, "3", [
                                                                  indexedArg65 \in
                                                                    {<<
                                                                      3, "value3_OF_MODEL"
                                                                    >>} |->
                                                                    "3"
                                                                ], [field19 |->
                                                                    TRUE], "3"
                                                              >>
                                                            >>[
                                                              1
                                                            ]
                                                      ]
                                                ] EXCEPT
                                                  ![{ (IF FALSE
                                                    THEN [
                                                      terminalArg66 \in
                                                        {<<"1", "1">>} |->
                                                        "default_OF_MODEL"
                                                    ]
                                                    ELSE [
                                                      terminalArg67 \in
                                                        {<<"1", "1">>} |->
                                                        "default_OF_MODEL"
                                                    ]),
                                                    [
                                                      arg68 \in {<<"1", "1">>} |->
                                                        "default_OF_MODEL"
                                                    ],
                                                    (label69 ::
                                                      [
                                                        terminalArg70 \in
                                                          {<<"1", "1">>} |->
                                                          "default_OF_MODEL"
                                                      ]),
                                                    [
                                                      arg71 \in {<<"1", "1">>} |->
                                                        "default_OF_MODEL"
                                                    ] }] =
                                                    LET (*
                                                      @type: (() => Str);
                                                    *)
                                                    LocalOp72 ==
                                                      [field23 |-> ""][
                                                        "field23"
                                                      ]
                                                    IN
                                                    CHOOSE bound73 \in { <<
                                                        <<
                                                          <<
                                                            {"value1_OF_MODEL"}
                                                          >>, "1", [
                                                            indexedArg74 \in
                                                              {<<
                                                                1, "value1_OF_MODEL"
                                                              >>} |->
                                                              "1"
                                                          ], [field19 |-> TRUE],
                                                          "1"
                                                        >>, [
                                                          indexedArg75 \in
                                                            {"value1_OF_MODEL"} |->
                                                            [field20 |->
                                                                "value1_OF_MODEL",
                                                              field21 |-> TRUE]
                                                        ]
                                                      >>,
                                                      <<
                                                        <<
                                                          <<
                                                            {"value2_OF_MODEL"}
                                                          >>, "2", [
                                                            indexedArg76 \in
                                                              {<<
                                                                2, "value2_OF_MODEL"
                                                              >>} |->
                                                              "2"
                                                          ], [field19 |-> FALSE],
                                                          "2"
                                                        >>, [
                                                          indexedArg77 \in
                                                            {"value2_OF_MODEL"} |->
                                                            [field20 |->
                                                                "value2_OF_MODEL",
                                                              field21 |-> FALSE]
                                                        ]
                                                      >>,
                                                      <<
                                                        <<
                                                          <<
                                                            {"value3_OF_MODEL"}
                                                          >>, "3", [
                                                            indexedArg78 \in
                                                              {<<
                                                                3, "value3_OF_MODEL"
                                                              >>} |->
                                                              "3"
                                                          ], [field19 |-> TRUE],
                                                          "3"
                                                        >>, [
                                                          indexedArg79 \in
                                                            {"value3_OF_MODEL"} |->
                                                            [field20 |->
                                                                "value3_OF_MODEL",
                                                              field21 |-> TRUE]
                                                        ]
                                                      >> }:
                                                      FALSE
                                              ] EXCEPT
                                                ![{ [
                                                    terminalArg80 \in
                                                      {<<"1", "1">>} |->
                                                      "default_OF_MODEL"
                                                  ],
                                                  [
                                                    terminalArg81 \in
                                                      {<<"1", "1">>} |->
                                                      "default_OF_MODEL"
                                                  ],
                                                  [
                                                    terminalArg82 \in
                                                      {<<"1", "1">>} |->
                                                      "default_OF_MODEL"
                                                  ],
                                                  [
                                                    terminalArg83 \in
                                                      {<<"1", "1">>} |->
                                                      "default_OF_MODEL"
                                                  ] }
                                                  \intersect { [
                                                      indexedArg84 \in
                                                        {<<"1", "1">>} |->
                                                        "value1_OF_MODEL"
                                                    ],
                                                    [
                                                      indexedArg85 \in
                                                        {<<"2", "2">>} |->
                                                        "value2_OF_MODEL"
                                                    ],
                                                    [
                                                      indexedArg86 \in
                                                        {<<"3", "3">>} |->
                                                        "value3_OF_MODEL"
                                                    ] }] =
                                                  <<
                                                    [
                                                      terminalArg87 \in
                                                        { "value1_OF_MODEL",
                                                          "value2_OF_MODEL" } |->
                                                        <<
                                                          <<
                                                            <<
                                                              {"value1_OF_MODEL"},
                                                              {"value2_OF_MODEL"}
                                                            >>, "", [
                                                              terminalArg88 \in
                                                                { <<
                                                                    1, "value1_OF_MODEL"
                                                                  >>,
                                                                  <<
                                                                    2, "value2_OF_MODEL"
                                                                  >> } |->
                                                                ""
                                                            ], [field19 |->
                                                                FALSE], ""
                                                          >>, [
                                                            terminalArg89 \in
                                                              { "value1_OF_MODEL",
                                                                "value2_OF_MODEL"
                                                              } |->
                                                              [field20 |->
                                                                  "default_OF_MODEL",
                                                                field21 |->
                                                                  FALSE]
                                                          ]
                                                        >>
                                                    ]
                                                  >>[
                                                    1
                                                  ][
                                                    [
                                                      terminalArg90 \in
                                                        { "1", "2", "3" } |->
                                                        "default_OF_MODEL"
                                                    ][
                                                      ""
                                                    ]
                                                  ]
                                            ][
                                              { (Head(<<
                                                  <<
                                                    [
                                                      indexedArg103 \in
                                                        {<<"1", "1">>} |->
                                                        "value1_OF_MODEL"
                                                    ]
                                                  >>, "default_OF_MODEL", "default_OF_MODEL"
                                                >>[
                                                  1
                                                ])),
                                                [
                                                  terminalArg104 \in
                                                    {<<"1", "1">>} |->
                                                    "default_OF_MODEL"
                                                ],
                                                [
                                                  terminalArg105 \in
                                                    {<<"1", "1">>} |->
                                                    "default_OF_MODEL"
                                                ] }
                                            ]) EXCEPT
                                          ![2] =
                                            [
                                              terminalArg106 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                [field20 |-> "default_OF_MODEL",
                                                  field21 |-> FALSE]
                                            ]
                                      ][
                                        1
                                      ]
                                  THEN var2
                                  ELSE 1] =
                                    FALSE
                              ])
                                \o <<TRUE, FALSE>>)[
                                var2
                              ]
                                -> { [field18 |->
                                      [ indexedArg107 \in {1} |-> 1 ]],
                                  [field18 |-> [ indexedArg108 \in {2} |-> 2 ]],
                                  [field18 |-> [ indexedArg109 \in {3} |-> 3 ]] }:
                              FALSE)[
                              "field18"
                            ] EXCEPT
                              ![1] = var2
                          ],
                          [ terminalArg110 \in { 1, 2, 3 } |-> 1 ],
                          [ terminalArg111 \in { 1, 2, 3 } |-> var2 ] }:
                          FALSE)[
                          1
                        ]
                          /= var2
                          -> FALSE)
                        <=> FALSE
                        -> [
                          terminalArg112 \in
                            { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                            [field14 |-> ""]
                        ])[
                      <<"value1_OF_MODEL", "value2_OF_MODEL">>
                    ],
                  field17 |-> [field15 |-> 1]][
                  "field16"
                ][
                  "field14"
                ]] =
                  FALSE
            ],
            var0,
            [ terminalArg113 \in { "1", "2", "3" } |-> FALSE ],
            var0,
            [ terminalArg114 \in { "1", "2", "3" } |-> FALSE ] }
        /\ var1' = var1
        /\ UNCHANGED var2
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (\E q10 \in { [
        terminalArg11 \in { TRUE, FALSE } |->
          <<
            <<
              { TRUE, FALSE }, "", <<
                [field0 |-> TRUE, field1 |-> 1], [field0 |-> FALSE,
                  field1 |-> 2], [field0 |-> TRUE, field1 |-> 3]
              >>
            >>
          >>
      ][
        (<<
          [ terminalArg12 \in { "1", "2" } |-> "default_OF_MODEL" ], [
            arg13 \in [field2 |-> { "1", "2" }]["field2"] |->
              Head((Tail((IF IsFiniteSet({ (label14(arg13) ::
                  (Head([
                    [
                      (Head((label15 :: (Tail(<<>>))))) EXCEPT
                        ![CASE IF [
                            <<<<[field3 |-> 1, field4 |-> "value1_OF_MODEL"]>>>>
                              EXCEPT
                              ![Op6((CHOOSE bound16 \in {<<arg13>>[1]}:
                                [
                                    terminalArg17 \in {"value1_OF_MODEL"} |->
                                      [field5 |-> FALSE]
                                  ][
                                    "model18_OF_MODEL"
                                  ][
                                    "field5"
                                  ]), (IF Op6((CASE var2 > step
                                  -> [
                                    terminalArg19 \in
                                      {<<<<"value1_OF_MODEL">>>>} |->
                                      arg13
                                  ][
                                    <<<<"value1_OF_MODEL">>>>
                                  ]), <<[ terminalArg20 \in {1} |-> <<var2>> ]>>,
                              step)
                                <= 1
                                => FALSE
                              THEN <<[ terminalArg21 \in {1} |-> <<var2>> ]>>
                              ELSE <<[ terminalArg22 \in {1} |-> <<step>> ]>>), 1)
                                - var2] =
                                <<[field3 |-> 1, field4 |-> "value1_OF_MODEL"]>>
                          ]
                            = <<
                              <<[field3 |-> 1, field4 |-> "value1_OF_MODEL"]>>
                            >>
                          THEN FALSE
                          ELSE FALSE
                            -> step] =
                          <<"default_OF_MODEL">>
                    ] EXCEPT
                      ![1] = <<"default_OF_MODEL">>
                  ]))),
                <<"default_OF_MODEL">> })
              THEN <<"value1_OF_MODEL", "value2_OF_MODEL">>
              ELSE <<"value1_OF_MODEL", "value2_OF_MODEL">>))))
          ], [ terminalArg23 \in { "1", "2" } |-> "default_OF_MODEL" ], [
            terminalArg24 \in { "1", "2" } |->
              "default_OF_MODEL"
          ]
        >>[
          var2
        ]
          \notin { [ indexedArg25 \in {"1"} |-> "value1_OF_MODEL" ],
            [ indexedArg26 \in {"2"} |-> "value2_OF_MODEL" ],
            [ indexedArg27 \in {"3"} |-> "value3_OF_MODEL" ] })
      ][
        1
      ],
      <<
        { TRUE, FALSE }, "", <<
          [field0 |-> TRUE, field1 |-> 1], [field0 |-> FALSE, field1 |-> 2], [field0 |->
              TRUE,
            field1 |-> 3]
        >>
      >>,
      <<
        { TRUE, FALSE }, "", <<
          [field0 |-> TRUE, field1 |-> 1], [field0 |-> FALSE, field1 |-> 2], [field0 |->
              TRUE,
            field1 |-> 3]
        >>
      >>,
      <<
        { TRUE, FALSE }, "", <<
          [field0 |-> TRUE, field1 |-> 1], [field0 |-> FALSE, field1 |-> 2], [field0 |->
              TRUE,
            field1 |-> 3]
        >>
      >>,
      <<
        { TRUE, FALSE }, "", <<
          [field0 |-> TRUE, field1 |-> 1], [field0 |-> FALSE, field1 |-> 2], [field0 |->
              TRUE,
            field1 |-> 3]
        >>
      >>,
      <<
        { TRUE, FALSE }, "", <<
          [field0 |-> TRUE, field1 |-> 1], [field0 |-> FALSE, field1 |-> 2], [field0 |->
              TRUE,
            field1 |-> 3]
        >>
      >> }:
      FALSE)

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
