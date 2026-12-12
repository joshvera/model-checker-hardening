------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: MODEL;
  *)
  var0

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
      \in {}
        \intersect { (Head((SubSeq((CASE FALSE
              -> Head((Append((IF Head((label96 ::
                [
                  [
                    terminalArg168 \in
                      { <<
                          TRUE, [
                            indexedArg169 \in {TRUE} |->
                              "value1_OF_MODEL"
                          ]
                        >>,
                        <<
                          FALSE, [
                            indexedArg170 \in {FALSE} |->
                              "value2_OF_MODEL"
                          ]
                        >> } |->
                      <<
                        [ indexedArg171 \in {"1"} |-> {"1"} ], [
                          indexedArg172 \in {"2"} |->
                            {"2"}
                        ], [ indexedArg173 \in {"3"} |-> {"3"} ]
                      >>
                  ] EXCEPT
                    ![LET (*
                      @type: ((Int) => <<Bool, (Bool -> MODEL)>>);
                    *)
                    LocalOp98(parameter97) ==
                      (IF (IF (LET (*
                          @type: (() => Bool);
                        *)
                        LocalOp99 ==
                          ~((LET (*
                            @type: (((<<(MODEL -> MODEL), Str, <<Bool, Str>>, MODEL>> -> { field18: Set(Str), field19: MODEL, field20: { field21: Int } }), Set(Set(Str)), { field22: (Int -> Str) }) => Bool);
                          *)
                          LocalOp103(parameter100, parameter101, parameter102) ==
                            parameter97 < parameter97
                          IN
                          LET (*
                            @type: ((Str) => <<(Int -> MODEL), Int, Str, (MODEL -> { field15: Int, field16: MODEL, field17: Str }), Seq(Int), Int>>);
                          *)
                          LocalOp105(parameter104) ==
                            (Head(<<>>))[parameter97][
                              ((IF -parameter97 >= <<1, 2, 3>>[1]
                              THEN (CASE FALSE
                                  -> <<
                                    [
                                      terminalArg106 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        "default_OF_MODEL"
                                    ], parameter104, <<FALSE, "">>, "default_OF_MODEL"
                                  >>
                                [] FALSE
                                  -> <<
                                    [
                                      terminalArg107 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        "default_OF_MODEL"
                                    ], parameter104, <<FALSE, "">>, "default_OF_MODEL"
                                  >>
                                [] OTHER
                                  -> <<
                                    [
                                      terminalArg108 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        "default_OF_MODEL"
                                    ], parameter104, <<FALSE, "">>, "default_OF_MODEL"
                                  >>)[
                                4
                              ]
                              ELSE CHOOSE bound109 \in [
                                terminalArg110 \in
                                  { [field23 |-> "value1_OF_MODEL",
                                      field24 |-> TRUE,
                                      field25 |->
                                        [field26 |-> <<1, 1>>,
                                          field27 |->
                                            [
                                              indexedArg111 \in
                                                {"value1_OF_MODEL"} |->
                                                TRUE
                                            ],
                                          field28 |-> 1]],
                                    [field23 |-> "value2_OF_MODEL",
                                      field24 |-> FALSE,
                                      field25 |->
                                        [field26 |-> <<2, 2>>,
                                          field27 |->
                                            [
                                              indexedArg112 \in
                                                {"value2_OF_MODEL"} |->
                                                FALSE
                                            ],
                                          field28 |-> 2]],
                                    [field23 |-> "value3_OF_MODEL",
                                      field24 |-> TRUE,
                                      field25 |->
                                        [field26 |-> <<3, 3>>,
                                          field27 |->
                                            [
                                              indexedArg113 \in
                                                {"value3_OF_MODEL"} |->
                                                TRUE
                                            ],
                                          field28 |-> 3]] } |->
                                  { "value1_OF_MODEL", "value2_OF_MODEL" }
                              ][
                                [field23 |-> "default_OF_MODEL",
                                  field24 |-> FALSE,
                                  field25 |->
                                    [field26 |-> <<parameter97, 1>>,
                                      field27 |->
                                        [
                                          terminalArg114 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            FALSE
                                        ],
                                      field28 |-> parameter97]]
                              ]:
                                IsFiniteSet({ [
                                    indexedArg115 \in
                                      {[
                                        indexedArg116 \in
                                          {[ indexedArg117 \in {TRUE} |-> 1 ]} |->
                                          {1}
                                      ]} |->
                                      <<{"value1_OF_MODEL"}>>
                                  ],
                                  [
                                    indexedArg118 \in
                                      {[
                                        indexedArg119 \in
                                          {[ indexedArg120 \in {FALSE} |-> 2 ]} |->
                                          {2}
                                      ]} |->
                                      <<{"value2_OF_MODEL"}>>
                                  ],
                                  [
                                    indexedArg121 \in
                                      {[
                                        indexedArg122 \in
                                          {[ indexedArg123 \in {TRUE} |-> 3 ]} |->
                                          {3}
                                      ]} |->
                                      <<{"value3_OF_MODEL"}>>
                                  ] }))
                                = (CASE FALSE
                                    -> <<
                                      [
                                        terminalArg124 \in
                                          { [ indexedArg125 \in {1} |-> TRUE ],
                                            [ indexedArg126 \in {2} |-> FALSE ],
                                            [ indexedArg127 \in {3} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ]
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg128 \in
                                          { [ indexedArg129 \in {1} |-> TRUE ],
                                            [ indexedArg130 \in {2} |-> FALSE ],
                                            [ indexedArg131 \in {3} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ]
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg132 \in
                                          { [ indexedArg133 \in {1} |-> TRUE ],
                                            [ indexedArg134 \in {2} |-> FALSE ],
                                            [ indexedArg135 \in {3} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ]
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg136 \in
                                          { [ indexedArg137 \in {1} |-> TRUE ],
                                            [ indexedArg138 \in {2} |-> FALSE ],
                                            [ indexedArg139 \in {3} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ]
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg140 \in
                                          { [ indexedArg141 \in {1} |-> TRUE ],
                                            [ indexedArg142 \in {2} |-> FALSE ],
                                            [ indexedArg143 \in {3} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ]
                                    >>
                                  [] FALSE
                                    -> <<
                                      [
                                        terminalArg144 \in
                                          { [ indexedArg145 \in {1} |-> TRUE ],
                                            [ indexedArg146 \in {2} |-> FALSE ],
                                            [ indexedArg147 \in {3} |-> TRUE ] } |->
                                          "default_OF_MODEL"
                                      ]
                                    >>)[
                                  1
                                ][
                                  (CHOOSE bound148 \in UNION ({ {[
                                      indexedArg149 \in {1} |->
                                        TRUE
                                    ]},
                                    {[ indexedArg150 \in {2} |-> FALSE ]},
                                    {[ indexedArg151 \in {3} |-> TRUE ]} }):
                                    1 < parameter97)
                                ])
                            ]
                          IN
                          (Head((CASE ~FALSE -> <<>>
                            [] OTHER
                              -> <<
                                [field29 |->
                                    <<
                                      <<
                                        [
                                          indexedArg152 \in {1} |->
                                            "value1_OF_MODEL"
                                        ], 1, "1", [
                                          indexedArg153 \in {"value1_OF_MODEL"} |->
                                            [field15 |-> 1,
                                              field16 |-> "value1_OF_MODEL",
                                              field17 |-> "1"]
                                        ], <<1>>, 1
                                      >>
                                    >>], [field29 |->
                                    <<
                                      <<
                                        [
                                          indexedArg154 \in {2} |->
                                            "value2_OF_MODEL"
                                        ], 2, "2", [
                                          indexedArg155 \in {"value2_OF_MODEL"} |->
                                            [field15 |-> 2,
                                              field16 |-> "value2_OF_MODEL",
                                              field17 |-> "2"]
                                        ], <<2>>, 2
                                      >>
                                    >>], [field29 |->
                                    <<
                                      <<
                                        [
                                          indexedArg156 \in {3} |->
                                            "value3_OF_MODEL"
                                        ], 3, "3", [
                                          indexedArg157 \in {"value3_OF_MODEL"} |->
                                            [field15 |-> 3,
                                              field16 |-> "value3_OF_MODEL",
                                              field17 |-> "3"]
                                        ], <<3>>, 3
                                      >>
                                    >>]
                              >>)))[
                            "field29"
                          ][
                            1
                          ])[
                            6
                          ]
                            <= (CHOOSE bound158 \in Nat: TRUE))
                        IN
                        (\A q159 \in Int:
                            Head((Head([field31 |->
                                <<
                                  [field30 |-> <<TRUE>>], [field30 |-> <<FALSE>>]
                                >>][
                              "field31"
                            ]))[
                              "field30"
                            ])))
                      THEN FALSE
                      ELSE FALSE)
                        => FALSE
                      THEN [
                        terminalArg160 \in
                          { {[field13 |-> 1, field14 |-> <<TRUE>>]},
                            {[field13 |-> 2, field14 |-> <<FALSE>>]},
                            {[field13 |-> 3, field14 |-> <<TRUE>>]} } |->
                          <<
                            FALSE, [
                              terminalArg161 \in { TRUE, FALSE } |->
                                "default_OF_MODEL"
                            ]
                          >>
                      ]
                      ELSE [
                        terminalArg162 \in
                          { {[field13 |-> 1, field14 |-> <<TRUE>>]},
                            {[field13 |-> 2, field14 |-> <<FALSE>>]},
                            {[field13 |-> 3, field14 |-> <<TRUE>>]} } |->
                          <<
                            FALSE, [
                              terminalArg163 \in { TRUE, FALSE } |->
                                "default_OF_MODEL"
                            ]
                          >>
                      ])[
                        { [field13 |-> 1, field14 |-> <<TRUE>>],
                          [field13 |-> 2, field14 |-> <<FALSE>>],
                          [field13 |-> 3, field14 |-> <<TRUE>>] }
                      ]
                    IN
                    <<
                      FALSE, [
                        terminalArg164 \in { TRUE, FALSE } |->
                          "default_OF_MODEL"
                      ]
                    >>] =
                      <<
                        [ indexedArg165 \in {"1"} |-> {"1"} ], [
                          indexedArg166 \in {"2"} |->
                            {"2"}
                        ], [ indexedArg167 \in {"3"} |-> {"3"} ]
                      >>
                ])[
                <<
                  FALSE, [
                    terminalArg174 \in { TRUE, FALSE } |->
                      "default_OF_MODEL"
                  ]
                >>
              ])
                /= [
                  terminalArg175 \in { "1", "2", "3" } |->
                    { "1", "2", "3" }
                ]
              THEN <<<<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>>>
              ELSE <<<<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>>>)[
                1
              ], <<"value1_OF_MODEL", "value2_OF_MODEL">>)
                \o <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>))), 1, 1)))),
          "default_OF_MODEL",
          "default_OF_MODEL",
          "default_OF_MODEL",
          "default_OF_MODEL" }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ [
          [
            [
              [
                [
                  terminalArg293 \in
                    { [
                        indexedArg294 \in {{[ indexedArg295 \in {1} |-> TRUE ]}} |->
                          [field32 |-> 1]
                      ],
                      [
                        indexedArg296 \in
                          {{[ indexedArg297 \in {2} |-> FALSE ]}} |->
                          [field32 |-> 2]
                      ],
                      [
                        indexedArg298 \in {{[ indexedArg299 \in {3} |-> TRUE ]}} |->
                          [field32 |-> 3]
                      ] } |->
                    1
                ] EXCEPT
                  ![[
                    [
                      [
                        [
                          terminalArg276 \in { <<1>>, <<2>>, <<3>> } |->
                            [
                              terminalArg277 \in
                                { {[ indexedArg278 \in {1} |-> TRUE ]},
                                  {[ indexedArg279 \in {2} |-> FALSE ]},
                                  {[ indexedArg280 \in {3} |-> TRUE ]} } |->
                                [field32 |-> 1]
                            ]
                        ] EXCEPT
                          ![[field38 |->
                              Head([
                                [
                                  arg176 \in
                                    { [
                                        [
                                          [
                                            terminalArg244 \in
                                              { [field41 |-> <<"1", TRUE>>],
                                                [field41 |-> <<"2", FALSE>>],
                                                [field41 |-> <<"3", TRUE>>] } |->
                                              1
                                          ] EXCEPT
                                            ![(Tail((Head((SubSeq([
                                              (IF 0
                                                /= <<
                                                  (CHOOSE bound177 \in (UNION ({
                                                  {1},
                                                    {2},
                                                    {3} }
                                                    \intersect { {1}, {2}, {3} }))
                                                    \ { (1 ^ 1),
                                                      (Head(<<1, 2, 3>>)) }:
                                                    (CHOOSE bound178 \in { TRUE,
                                                        FALSE }
                                                        \intersect { TRUE, FALSE
                                                        }:
                                                        label179(bound178, bound177) ::
                                                          FALSE))
                                                >>[
                                                  1
                                                ]
                                              THEN <<>>
                                                \o (LET (*
                                                  @type: (({ field52: <<Str, Str>> }, Set((Int -> Int)), ((MODEL) => Seq(Str)), <<<<Set(MODEL), MODEL>>, (<<Str, Int>> -> Seq(Str)), Bool, Int>>, Int, Int, (((Str -> Set(Bool)), MODEL) => Int)) => MODEL);
                                                *)
                                                LocalOp218(parameter211, parameter212,
                                                parameter213(_), parameter214, parameter215,
                                                parameter216, parameter217(_, _)) ==
                                                  var0
                                                IN
                                                Append((Tail((SubSeq((CASE IF 1
                                                    > 1
                                                  THEN 1 > 1
                                                  ELSE IsFiniteSet({ "value1_OF_MODEL",
                                                    "value2_OF_MODEL" })
                                                    -> LET (*
                                                      @type: (() => Seq(Seq(<<{ field41: <<Str, Bool>> }, Set(Str)>>)));
                                                    *)
                                                    LocalOp180 ==
                                                      label181 ::
                                                        <<
                                                          <<
                                                            <<
                                                              [field41 |->
                                                                  <<"1", TRUE>>],
                                                              {"1"}
                                                            >>
                                                          >>, <<
                                                            <<
                                                              [field41 |->
                                                                  <<"2", FALSE>>],
                                                              {"2"}
                                                            >>
                                                          >>, <<
                                                            <<
                                                              [field41 |->
                                                                  <<"3", TRUE>>],
                                                              {"3"}
                                                            >>
                                                          >>
                                                        >>
                                                    IN
                                                    LET (*
                                                      @type: (() => Bool);
                                                    *)
                                                    LocalOp182 ==
                                                      CHOOSE bound183 \in { TRUE,
                                                        FALSE }:
                                                        bound183
                                                    IN
                                                    LET (*
                                                      @type: ((<<Str, Bool>>) => Seq(Seq(<<{ field41: <<Str, Bool>> }, Set(Str)>>)));
                                                    *)
                                                    LocalOp185(parameter184) ==
                                                      <<
                                                        <<
                                                          <<
                                                            [field41 |->
                                                                <<"1", TRUE>>], {"1"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"2", FALSE>>],
                                                            {"2"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"3", TRUE>>], {"3"}
                                                          >>
                                                        >>, <<
                                                          <<
                                                            [field41 |->
                                                                <<"1", TRUE>>], {"1"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"2", FALSE>>],
                                                            {"2"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"3", TRUE>>], {"3"}
                                                          >>
                                                        >>, <<
                                                          <<
                                                            [field41 |->
                                                                <<"1", TRUE>>], {"1"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"2", FALSE>>],
                                                            {"2"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"3", TRUE>>], {"3"}
                                                          >>
                                                        >>, <<
                                                          <<
                                                            [field41 |->
                                                                <<"1", TRUE>>], {"1"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"2", FALSE>>],
                                                            {"2"}
                                                          >>, <<
                                                            [field41 |->
                                                                <<"3", TRUE>>], {"3"}
                                                          >>
                                                        >>
                                                      >>
                                                    IN
                                                    LET (*
                                                      @type: ((Seq(MODEL), Str) => Int);
                                                    *)
                                                    LocalOp188(parameter186, parameter187) ==
                                                      IF FALSE THEN 1 ELSE 1
                                                    IN
                                                    [
                                                      terminalArg189 \in
                                                        { [
                                                            indexedArg190 \in
                                                              {{<<TRUE>>}} |->
                                                              {"1"}
                                                          ],
                                                          [
                                                            indexedArg191 \in
                                                              {{<<FALSE>>}} |->
                                                              {"2"}
                                                          ],
                                                          [
                                                            indexedArg192 \in
                                                              {{<<TRUE>>}} |->
                                                              {"3"}
                                                          ] } |->
                                                        <<
                                                          <<
                                                            <<
                                                              [field41 |->
                                                                  <<"1", TRUE>>],
                                                              {"1"}
                                                            >>
                                                          >>, <<
                                                            <<
                                                              [field41 |->
                                                                  <<"2", FALSE>>],
                                                              {"2"}
                                                            >>
                                                          >>, <<
                                                            <<
                                                              [field41 |->
                                                                  <<"3", TRUE>>],
                                                              {"3"}
                                                            >>
                                                          >>
                                                        >>
                                                    ][
                                                      [
                                                        terminalArg193 \in
                                                          { {<<TRUE>>},
                                                            {<<FALSE>>} } |->
                                                          { "1", "2", "3" }
                                                      ]
                                                    ]
                                                  [] Nat
                                                    \notin { { 1, 2, 3 },
                                                      { 1, 2, 3 },
                                                      { 1, 2, 3 },
                                                      { 1, 2, 3 } }
                                                    -> CHOOSE bound194 \in [
                                                      terminalArg195 \in
                                                        { <<
                                                            [
                                                              indexedArg196 \in
                                                                {[field42 |->
                                                                    TRUE,
                                                                  field43 |-> 1,
                                                                  field44 |-> 1,
                                                                  field45 |->
                                                                    TRUE]} |->
                                                                <<TRUE>>
                                                            ], "value1_OF_MODEL"
                                                          >>,
                                                          <<
                                                            [
                                                              indexedArg197 \in
                                                                {[field42 |->
                                                                    FALSE,
                                                                  field43 |-> 2,
                                                                  field44 |-> 2,
                                                                  field45 |->
                                                                    FALSE]} |->
                                                                <<FALSE>>
                                                            ], "value2_OF_MODEL"
                                                          >>,
                                                          <<
                                                            [
                                                              indexedArg198 \in
                                                                {[field42 |->
                                                                    TRUE,
                                                                  field43 |-> 3,
                                                                  field44 |-> 3,
                                                                  field45 |->
                                                                    TRUE]} |->
                                                                <<TRUE>>
                                                            ], "value3_OF_MODEL"
                                                          >> } |->
                                                        { <<
                                                            <<
                                                              <<
                                                                [field41 |->
                                                                    <<
                                                                      "1", TRUE
                                                                    >>], {"1"}
                                                              >>
                                                            >>
                                                          >>,
                                                          <<
                                                            <<
                                                              <<
                                                                [field41 |->
                                                                    <<
                                                                      "2", FALSE
                                                                    >>], {"2"}
                                                              >>
                                                            >>
                                                          >>,
                                                          <<
                                                            <<
                                                              <<
                                                                [field41 |->
                                                                    <<
                                                                      "3", TRUE
                                                                    >>], {"3"}
                                                              >>
                                                            >>
                                                          >> }
                                                    ][
                                                      <<
                                                        [
                                                          terminalArg199 \in
                                                            { [field42 |-> TRUE,
                                                                field43 |-> 1,
                                                                field44 |-> 1,
                                                                field45 |-> TRUE],
                                                              [field42 |-> FALSE,
                                                                field43 |-> 2,
                                                                field44 |-> 2,
                                                                field45 |->
                                                                  FALSE],
                                                              [field42 |-> TRUE,
                                                                field43 |-> 3,
                                                                field44 |-> 3,
                                                                field45 |-> TRUE]
                                                            } |->
                                                            <<TRUE, FALSE>>
                                                        ], "default_OF_MODEL"
                                                      >>
                                                    ]:
                                                      var0 /= "default_OF_MODEL"
                                                  [] 5 >= Head(<<1, 2, 3>>)
                                                    -> <<
                                                      <<
                                                        <<
                                                          [field41 |->
                                                              <<"1", TRUE>>], {"1"}
                                                        >>
                                                      >>, <<
                                                        <<
                                                          [field41 |->
                                                              <<"2", FALSE>>], {"2"}
                                                        >>
                                                      >>, <<
                                                        <<
                                                          [field41 |->
                                                              <<"3", TRUE>>], {"3"}
                                                        >>
                                                      >>
                                                    >>
                                                  [] (FALSE => FALSE)
                                                    \/ (IF FALSE
                                                    THEN FALSE
                                                    ELSE FALSE)
                                                    -> <<
                                                      [
                                                        terminalArg200 \in
                                                          { 1, 2, 3 } |->
                                                          <<
                                                            <<
                                                              [field41 |->
                                                                  <<"1", TRUE>>],
                                                              {"1"}
                                                            >>
                                                          >>
                                                      ][
                                                        1
                                                      ], (CHOOSE bound201 \in { <<
                                                          <<
                                                            [field41 |->
                                                                <<"1", TRUE>>], {"1"}
                                                          >>
                                                        >>,
                                                        <<
                                                          <<
                                                            [field41 |->
                                                                <<"2", FALSE>>],
                                                            {"2"}
                                                          >>
                                                        >>,
                                                        <<
                                                          <<
                                                            [field41 |->
                                                                <<"3", TRUE>>], {"3"}
                                                          >>
                                                        >> }:
                                                        FALSE), (Head(<<
                                                        <<
                                                          <<
                                                            [field41 |->
                                                                <<"1", TRUE>>], {"1"}
                                                          >>
                                                        >>, <<
                                                          <<
                                                            [field41 |->
                                                                <<"2", FALSE>>],
                                                            {"2"}
                                                          >>
                                                        >>, <<
                                                          <<
                                                            [field41 |->
                                                                <<"3", TRUE>>], {"3"}
                                                          >>
                                                        >>
                                                      >>)), <<
                                                        <<
                                                          [field41 |->
                                                              <<"", FALSE>>], {"1"}
                                                        >>, <<
                                                          [field41 |->
                                                              <<"", FALSE>>], {"1"}
                                                        >>, <<
                                                          [field41 |->
                                                              <<"", FALSE>>], {"1"}
                                                        >>, <<
                                                          [field41 |->
                                                              <<"", FALSE>>], {"1"}
                                                        >>
                                                      >>
                                                    >>
                                                  [] ~(1 < 1)
                                                    -> [
                                                      terminalArg202 \in
                                                        { [
                                                            indexedArg203 \in
                                                              {"1"} |->
                                                              <<
                                                                {"value1_OF_MODEL"}
                                                              >>
                                                          ],
                                                          [
                                                            indexedArg204 \in
                                                              {"2"} |->
                                                              <<
                                                                {"value2_OF_MODEL"}
                                                              >>
                                                          ],
                                                          [
                                                            indexedArg205 \in
                                                              {"3"} |->
                                                              <<
                                                                {"value3_OF_MODEL"}
                                                              >>
                                                          ] } |->
                                                        <<
                                                          <<
                                                            <<
                                                              <<
                                                                [field41 |->
                                                                    <<
                                                                      "1", TRUE
                                                                    >>], {"1"}
                                                              >>
                                                            >>, <<
                                                              <<
                                                                [field41 |->
                                                                    <<
                                                                      "2", FALSE
                                                                    >>], {"2"}
                                                              >>
                                                            >>, <<
                                                              <<
                                                                [field41 |->
                                                                    <<
                                                                      "3", TRUE
                                                                    >>], {"3"}
                                                              >>
                                                            >>
                                                          >>, 1
                                                        >>
                                                    ][
                                                      [
                                                        terminalArg206 \in
                                                          { "1", "2", "3" } |->
                                                          <<
                                                            { "value1_OF_MODEL",
                                                              "value2_OF_MODEL" }
                                                          >>
                                                      ]
                                                    ][
                                                      1
                                                    ]), (CHOOSE bound207 \in [field47 |->
                                                    [
                                                      terminalArg208 \in
                                                        { <<"1">>,
                                                          <<"2">>,
                                                          <<"3">> } |->
                                                        { TRUE, FALSE }
                                                    ],
                                                  field48 |-> var0,
                                                  field49 |-> 1,
                                                  field50 |-> 1,
                                                  field51 |->
                                                    { [field46 |-> 1],
                                                      [field46 |-> 2],
                                                      [field46 |-> 3] }][
                                                  "field51"
                                                ]:
                                                  LET (*
                                                    @type: ((Str) => MODEL);
                                                  *)
                                                  LocalOp210(parameter209) ==
                                                    "default_OF_MODEL"
                                                  IN
                                                  FALSE)[
                                                  "field46"
                                                ], ((1 - 1) ^ <<1, 2, 3>>[1]
                                                  + (CASE FALSE -> <<var0, 1>>
                                                    [] OTHER
                                                      -> <<
                                                        "default_OF_MODEL", 1
                                                      >>)[
                                                    2
                                                  ]))))), (LET (*
                                                  @type: ((<<{ field53: (MODEL -> Int), field54: <<MODEL>> }>>) => Seq({ field55: Set(Int), field56: <<Bool>> }));
                                                *)
                                                LocalOp220(parameter219) ==
                                                  CASE IsFiniteSet((CHOOSE bound221 \in
                                                    {}:
                                                      FALSE))
                                                      -> CHOOSE bound222 \in { <<
                                                          <<
                                                            [field55 |-> {1},
                                                              field56 |->
                                                                <<TRUE>>]
                                                          >>, <<
                                                            [field55 |-> {2},
                                                              field56 |->
                                                                <<FALSE>>]
                                                          >>, <<
                                                            [field55 |-> {3},
                                                              field56 |->
                                                                <<TRUE>>]
                                                          >>
                                                        >>[
                                                          1
                                                        ],
                                                        <<
                                                          <<
                                                            [field55 |-> {1},
                                                              field56 |->
                                                                <<TRUE>>]
                                                          >>, <<
                                                            [field55 |-> {2},
                                                              field56 |->
                                                                <<FALSE>>]
                                                          >>, <<
                                                            [field55 |-> {3},
                                                              field56 |->
                                                                <<TRUE>>]
                                                          >>
                                                        >>[
                                                          1
                                                        ],
                                                        (Tail(<<
                                                          [field55 |-> {1},
                                                            field56 |-> <<TRUE>>],
                                                          [field55 |-> {2},
                                                            field56 |->
                                                              <<FALSE>>], [field55 |->
                                                              {3},
                                                            field56 |-> <<TRUE>>]
                                                        >>)),
                                                        <<
                                                          [field55 |-> {1},
                                                            field56 |-> <<TRUE>>],
                                                          [field55 |-> {2},
                                                            field56 |->
                                                              <<FALSE>>], [field55 |->
                                                              {3},
                                                            field56 |-> <<TRUE>>]
                                                        >> }:
                                                        ~(label223(bound222) ::
                                                          FALSE)
                                                    [] ~((IF FALSE
                                                    THEN FALSE
                                                    ELSE FALSE)
                                                      <=> (IF FALSE
                                                      THEN FALSE
                                                      ELSE FALSE))
                                                      -> [
                                                        (Head(<<
                                                          <<
                                                            <<
                                                              [field55 |-> {1},
                                                                field56 |->
                                                                  <<TRUE>>]
                                                            >>
                                                          >>, <<
                                                            <<
                                                              [field55 |-> {2},
                                                                field56 |->
                                                                  <<FALSE>>]
                                                            >>
                                                          >>, <<
                                                            <<
                                                              [field55 |-> {3},
                                                                field56 |->
                                                                  <<TRUE>>]
                                                            >>
                                                          >>
                                                        >>)) EXCEPT
                                                          ![1] =
                                                            SubSeq(<<
                                                              [field55 |-> {1},
                                                                field56 |->
                                                                  <<TRUE>>], [field55 |->
                                                                  {2},
                                                                field56 |->
                                                                  <<FALSE>>], [field55 |->
                                                                  {3},
                                                                field56 |->
                                                                  <<TRUE>>]
                                                            >>, 1, 1)
                                                      ][
                                                        1
                                                      ]
                                                    [] -(CASE FALSE -> 1
                                                      [] OTHER -> 1)
                                                      \notin Int
                                                      -> [
                                                        (<<
                                                          <<
                                                            [field55 |-> {1},
                                                              field56 |->
                                                                <<TRUE>>]
                                                          >>, <<
                                                            [field55 |-> {2},
                                                              field56 |->
                                                                <<FALSE>>]
                                                          >>, <<
                                                            [field55 |-> {3},
                                                              field56 |->
                                                                <<TRUE>>]
                                                          >>
                                                        >>
                                                          \o <<
                                                            <<
                                                              [field55 |-> {1},
                                                                field56 |->
                                                                  <<TRUE>>]
                                                            >>, <<
                                                              [field55 |-> {2},
                                                                field56 |->
                                                                  <<FALSE>>]
                                                            >>, <<
                                                              [field55 |-> {3},
                                                                field56 |->
                                                                  <<TRUE>>]
                                                            >>
                                                          >>)[
                                                          (LET (*
                                                            @type: (() => Int);
                                                          *)
                                                          LocalOp224 == 1
                                                          IN
                                                          LET (*
                                                            @type: (() => Int);
                                                          *)
                                                          LocalOp225 == 1
                                                          IN
                                                          LET (*
                                                            @type: ((Int, { field57: Seq(Str) }, Set(<<<<Bool, Str, Int>>, Int, (MODEL -> Str)>>)) => Int);
                                                          *)
                                                          LocalOp229(parameter226,
                                                          parameter227, parameter228) ==
                                                            1
                                                          IN
                                                          1)
                                                        ] EXCEPT
                                                          ![15] =
                                                            [
                                                              terminalArg230 \in
                                                                { [
                                                                    indexedArg231 \in
                                                                      {{1}} |->
                                                                      "value1_OF_MODEL"
                                                                  ],
                                                                  [
                                                                    indexedArg232 \in
                                                                      {{2}} |->
                                                                      "value2_OF_MODEL"
                                                                  ],
                                                                  [
                                                                    indexedArg233 \in
                                                                      {{3}} |->
                                                                      "value3_OF_MODEL"
                                                                  ] } |->
                                                                [field58 |->
                                                                    [field55 |->
                                                                        { 1,
                                                                          2,
                                                                          3 },
                                                                      field56 |->
                                                                        <<
                                                                          FALSE
                                                                        >>]]
                                                            ][
                                                              [
                                                                terminalArg234 \in
                                                                  { {1},
                                                                    {2},
                                                                    {3} } |->
                                                                  var0
                                                              ]
                                                            ][
                                                              "field58"
                                                            ]
                                                      ]
                                                    [] (SubSeq(<<>>, [
                                                      terminalArg235 \in
                                                        { <<
                                                            [field59 |->
                                                                [field60 |->
                                                                    "value1_OF_MODEL",
                                                                  field61 |-> 1],
                                                              field62 |->
                                                                [
                                                                  indexedArg236 \in
                                                                    {TRUE} |->
                                                                    "value1_OF_MODEL"
                                                                ]]
                                                          >>,
                                                          <<
                                                            [field59 |->
                                                                [field60 |->
                                                                    "value2_OF_MODEL",
                                                                  field61 |-> 2],
                                                              field62 |->
                                                                [
                                                                  indexedArg237 \in
                                                                    {FALSE} |->
                                                                    "value2_OF_MODEL"
                                                                ]]
                                                          >>,
                                                          <<
                                                            [field59 |->
                                                                [field60 |->
                                                                    "value3_OF_MODEL",
                                                                  field61 |-> 3],
                                                              field62 |->
                                                                [
                                                                  indexedArg238 \in
                                                                    {TRUE} |->
                                                                    "value3_OF_MODEL"
                                                                ]]
                                                          >> } |->
                                                        1
                                                    ][
                                                      <<
                                                        [field59 |->
                                                            [field60 |->
                                                                "value1_OF_MODEL",
                                                              field61 |-> 1],
                                                          field62 |->
                                                            [
                                                              indexedArg239 \in
                                                                {TRUE} |->
                                                                "value1_OF_MODEL"
                                                            ]], [field59 |->
                                                            [field60 |->
                                                                "value2_OF_MODEL",
                                                              field61 |-> 2],
                                                          field62 |->
                                                            [
                                                              indexedArg240 \in
                                                                {FALSE} |->
                                                                "value2_OF_MODEL"
                                                            ]], [field59 |->
                                                            [field60 |->
                                                                "value3_OF_MODEL",
                                                              field61 |-> 3],
                                                          field62 |->
                                                            [
                                                              indexedArg241 \in
                                                                {TRUE} |->
                                                                "value3_OF_MODEL"
                                                            ]]
                                                      >>
                                                    ], (Head(<<1, 2, 3>>))))[
                                                      1
                                                    ]
                                                      -> <<
                                                        [field55 |-> {1},
                                                          field56 |-> <<TRUE>>],
                                                        [field55 |-> {2},
                                                          field56 |-> <<FALSE>>],
                                                        [field55 |-> {3},
                                                          field56 |-> <<TRUE>>]
                                                      >>
                                                    [] OTHER
                                                      -> <<
                                                        [field55 |-> {1},
                                                          field56 |-> <<TRUE>>],
                                                        [field55 |-> {2},
                                                          field56 |-> <<FALSE>>],
                                                        [field55 |-> {3},
                                                          field56 |-> <<TRUE>>]
                                                      >>
                                                IN
                                                LET (*
                                                  @type: ((Str) => Seq(<<{ field41: <<Str, Bool>> }, Set(Str)>>));
                                                *)
                                                LocalOp243(parameter242) ==
                                                  <<
                                                    <<
                                                      [field41 |-> <<"1", TRUE>>],
                                                      {"1"}
                                                    >>, <<
                                                      [field41 |->
                                                          <<"2", FALSE>>], {"2"}
                                                    >>, <<
                                                      [field41 |-> <<"3", TRUE>>],
                                                      {"3"}
                                                    >>
                                                  >>
                                                IN
                                                <<
                                                  <<
                                                    [field41 |-> <<"1", TRUE>>],
                                                    {"1"}
                                                  >>, <<
                                                    [field41 |-> <<"2", FALSE>>],
                                                    {"2"}
                                                  >>, <<
                                                    [field41 |-> <<"3", TRUE>>],
                                                    {"3"}
                                                  >>
                                                >>)))
                                              ELSE <<
                                                <<
                                                  <<
                                                    [field41 |-> <<"1", TRUE>>],
                                                    {"1"}
                                                  >>
                                                >>, <<
                                                  <<
                                                    [field41 |-> <<"2", FALSE>>],
                                                    {"2"}
                                                  >>
                                                >>, <<
                                                  <<
                                                    [field41 |-> <<"3", TRUE>>],
                                                    {"3"}
                                                  >>
                                                >>
                                              >>) EXCEPT
                                                ![1] =
                                                  <<
                                                    <<
                                                      [field41 |-> <<"1", TRUE>>],
                                                      {"1"}
                                                    >>, <<
                                                      [field41 |->
                                                          <<"2", FALSE>>], {"2"}
                                                    >>, <<
                                                      [field41 |-> <<"3", TRUE>>],
                                                      {"3"}
                                                    >>
                                                  >>
                                            ], 1, 1))))))[
                                              1
                                            ][
                                              1
                                            ]] =
                                              1
                                        ] EXCEPT
                                          ![[field41 |-> <<"", FALSE>>]] = 1
                                      ],
                                      [
                                        terminalArg245 \in
                                          { [field41 |-> <<"1", TRUE>>],
                                            [field41 |-> <<"2", FALSE>>],
                                            [field41 |-> <<"3", TRUE>>] } |->
                                          1
                                      ],
                                      [
                                        terminalArg246 \in
                                          { [field41 |-> <<"1", TRUE>>],
                                            [field41 |-> <<"2", FALSE>>],
                                            [field41 |-> <<"3", TRUE>>] } |->
                                          1
                                      ],
                                      [
                                        terminalArg247 \in
                                          { [field41 |-> <<"1", TRUE>>],
                                            [field41 |-> <<"2", FALSE>>],
                                            [field41 |-> <<"3", TRUE>>] } |->
                                          1
                                      ] } |->
                                    [
                                      terminalArg248 \in { "1", "2", "3" } |->
                                        [field40 |->
                                            <<
                                              <<
                                                [field34 |-> {"value1_OF_MODEL"},
                                                  field35 |->
                                                    [
                                                      indexedArg249 \in {1} |->
                                                        "value1_OF_MODEL"
                                                    ],
                                                  field36 |-> <<1>>,
                                                  field37 |->
                                                    [
                                                      indexedArg250 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "1"
                                                    ]], [field34 |->
                                                    {"value2_OF_MODEL"},
                                                  field35 |->
                                                    [
                                                      indexedArg251 \in {2} |->
                                                        "value2_OF_MODEL"
                                                    ],
                                                  field36 |-> <<2>>,
                                                  field37 |->
                                                    [
                                                      indexedArg252 \in
                                                        {"value2_OF_MODEL"} |->
                                                        "2"
                                                    ]], [field34 |->
                                                    {"value3_OF_MODEL"},
                                                  field35 |->
                                                    [
                                                      indexedArg253 \in {3} |->
                                                        "value3_OF_MODEL"
                                                    ],
                                                  field36 |-> <<3>>,
                                                  field37 |->
                                                    [
                                                      indexedArg254 \in
                                                        {"value3_OF_MODEL"} |->
                                                        "3"
                                                    ]]
                                              >>, <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>
                                            >>]
                                    ]
                                ] EXCEPT
                                  ![[
                                    terminalArg255 \in
                                      { [field41 |-> <<"1", TRUE>>],
                                        [field41 |-> <<"2", FALSE>>],
                                        [field41 |-> <<"3", TRUE>>] } |->
                                      1
                                  ]] =
                                    [
                                      terminalArg256 \in { "1", "2", "3" } |->
                                        [field40 |->
                                            <<
                                              <<
                                                [field34 |-> {"value1_OF_MODEL"},
                                                  field35 |->
                                                    [
                                                      indexedArg257 \in {1} |->
                                                        "value1_OF_MODEL"
                                                    ],
                                                  field36 |-> <<1>>,
                                                  field37 |->
                                                    [
                                                      indexedArg258 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "1"
                                                    ]], [field34 |->
                                                    {"value2_OF_MODEL"},
                                                  field35 |->
                                                    [
                                                      indexedArg259 \in {2} |->
                                                        "value2_OF_MODEL"
                                                    ],
                                                  field36 |-> <<2>>,
                                                  field37 |->
                                                    [
                                                      indexedArg260 \in
                                                        {"value2_OF_MODEL"} |->
                                                        "2"
                                                    ]], [field34 |->
                                                    {"value3_OF_MODEL"},
                                                  field35 |->
                                                    [
                                                      indexedArg261 \in {3} |->
                                                        "value3_OF_MODEL"
                                                    ],
                                                  field36 |-> <<3>>,
                                                  field37 |->
                                                    [
                                                      indexedArg262 \in
                                                        {"value3_OF_MODEL"} |->
                                                        "3"
                                                    ]]
                                              >>, <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>
                                            >>]
                                    ]
                              ][
                                [
                                  terminalArg263 \in
                                    { [field41 |-> <<"1", TRUE>>],
                                      [field41 |-> <<"2", FALSE>>],
                                      [field41 |-> <<"3", TRUE>>] } |->
                                    1
                                ]
                              ][
                                ""
                              ][
                                "field40"
                              ][
                                1
                              ]),
                            field39 |-> [field33 |-> <<1>>]][
                            "field39"
                          ][
                            "field33"
                          ]] =
                            [
                              terminalArg264 \in
                                { {[ indexedArg265 \in {1} |-> TRUE ]},
                                  {[ indexedArg266 \in {2} |-> FALSE ]},
                                  {[ indexedArg267 \in {3} |-> TRUE ]} } |->
                                [field32 |-> 1]
                            ]
                      ] EXCEPT
                        ![<<1>>] =
                          [
                            terminalArg268 \in
                              { {[ indexedArg269 \in {1} |-> TRUE ]},
                                {[ indexedArg270 \in {2} |-> FALSE ]},
                                {[ indexedArg271 \in {3} |-> TRUE ]} } |->
                              [field32 |-> 1]
                          ]
                    ] EXCEPT
                      ![<<1>>] =
                        [
                          terminalArg272 \in
                            { {[ indexedArg273 \in {1} |-> TRUE ]},
                              {[ indexedArg274 \in {2} |-> FALSE ]},
                              {[ indexedArg275 \in {3} |-> TRUE ]} } |->
                            [field32 |-> 1]
                        ]
                  ][
                    <<1>>
                  ]] =
                    1
              ] EXCEPT
                ![[
                  terminalArg281 \in
                    { {[ indexedArg282 \in {1} |-> TRUE ]},
                      {[ indexedArg283 \in {2} |-> FALSE ]},
                      {[ indexedArg284 \in {3} |-> TRUE ]} } |->
                    [field32 |-> 1]
                ]] =
                  1
            ] EXCEPT
              ![[
                terminalArg285 \in
                  { {[ indexedArg286 \in {1} |-> TRUE ]},
                    {[ indexedArg287 \in {2} |-> FALSE ]},
                    {[ indexedArg288 \in {3} |-> TRUE ]} } |->
                  [field32 |-> 1]
              ]] =
                1
          ] EXCEPT
            ![[
              terminalArg289 \in
                { {[ indexedArg290 \in {1} |-> TRUE ]},
                  {[ indexedArg291 \in {2} |-> FALSE ]},
                  {[ indexedArg292 \in {3} |-> TRUE ]} } |->
                [field32 |-> 1]
            ]] =
              1
        ][
          [
            terminalArg300 \in
              { {[ indexedArg301 \in {1} |-> TRUE ]},
                {[ indexedArg302 \in {2} |-> FALSE ]},
                {[ indexedArg303 \in {3} |-> TRUE ]} } |->
              [field32 |-> 1]
          ]
        ]
          > 1
        /\ FALSE
        /\ var0' = "default_OF_MODEL"
        /\ step' = step + 1)
      \/ (\E actionParam304 \in { (SubSeq((IF [
          (CASE LET (*
              @type: ((Seq((Bool -> Seq(Bool)))) => Bool);
            *)
            LocalOp306(parameter305) ==
              (Head((CHOOSE bound307 \in { (Tail(<<<<<<<<TRUE>>>>>>>>))[
                  (LET (*
                    @type: ((Int) => Bool);
                  *)
                  LocalOp309(parameter308) ==
                    \E q310 \in {(label311 ::
                      (IsFiniteSet({[
                        [field68 |->
                            <<
                              [field65 |->
                                  <<
                                    {TRUE}, "", [field66 |-> FALSE,
                                      field67 |-> ""], <<TRUE>>, FALSE, FALSE, [
                                      terminalArg312 \in {"value1_OF_MODEL"} |->
                                        ""
                                    ]
                                  >>]
                            >>] EXCEPT
                          !["field68"] =
                            CHOOSE bound313 \in {<<
                              (IF Head(<<"value1_OF_MODEL">>)
                                = [field69 |-> "default_OF_MODEL"]["field69"]
                              THEN IF ~FALSE
                              THEN <<
                                [field65 |->
                                    <<
                                      {TRUE}, "1", [field66 |-> TRUE,
                                        field67 |-> "1"], <<TRUE>>, TRUE, TRUE, [
                                        indexedArg314 \in {"value1_OF_MODEL"} |->
                                          "1"
                                      ]
                                    >>]
                              >>[
                                parameter308
                              ]
                              ELSE <<
                                [field65 |->
                                    <<
                                      {TRUE}, "", [field66 |-> FALSE,
                                        field67 |-> ""], <<TRUE>>, FALSE, FALSE,
                                      [
                                        terminalArg315 \in {"value1_OF_MODEL"} |->
                                          ""
                                      ]
                                    >>]
                              >>[
                                1
                              ]
                              ELSE [field65 |->
                                  <<
                                    {TRUE}, "", [field66 |-> FALSE,
                                      field67 |-> ""], <<TRUE>>, FALSE, FALSE, [
                                      terminalArg316 \in {"value1_OF_MODEL"} |->
                                        ""
                                    ]
                                  >>])
                            >>}:
                              FALSE
                      ][
                        "field68"
                      ][
                        1
                      ]})))}:
                      FALSE
                  IN
                  1)
                ],
                <<<<<<TRUE>>>>>>,
                <<<<<<TRUE>>>>>>,
                <<<<<<TRUE>>>>>>,
                <<<<<<TRUE>>>>>>,
                <<<<<<TRUE>>>>>>,
                <<<<<<TRUE>>>>>> }:
                FALSE)[
                1
              ]))[
                1
              ]
                <=> FALSE
            IN
            FALSE
              -> <<FALSE>>) EXCEPT
            ![1] = FALSE
        ][
          1
        ]
        THEN [
          terminalArg317 \in { "1", "2", "3" } |->
            <<
              <<
                [
                  indexedArg318 \in {[field63 |-> TRUE]} |->
                    [field64 |-> TRUE]
                ]
              >>, <<
                [
                  indexedArg319 \in {[field63 |-> FALSE]} |->
                    [field64 |-> FALSE]
                ]
              >>
            >>
        ]
        ELSE [
          terminalArg320 \in { "1", "2", "3" } |->
            <<
              <<
                [
                  indexedArg321 \in {[field63 |-> TRUE]} |->
                    [field64 |-> TRUE]
                ]
              >>, <<
                [
                  indexedArg322 \in {[field63 |-> FALSE]} |->
                    [field64 |-> FALSE]
                ]
              >>
            >>
        ])[
          ""
        ], 1, 1))[
          1
        ],
        <<
          [
            terminalArg323 \in { [field63 |-> TRUE], [field63 |-> FALSE] } |->
              [field64 |-> FALSE]
          ]
        >>,
        <<
          [
            terminalArg324 \in { [field63 |-> TRUE], [field63 |-> FALSE] } |->
              [field64 |-> FALSE]
          ]
        >>,
        <<
          [
            terminalArg325 \in { [field63 |-> TRUE], [field63 |-> FALSE] } |->
              [field64 |-> FALSE]
          ]
        >>,
        <<
          [
            terminalArg326 \in { [field63 |-> TRUE], [field63 |-> FALSE] } |->
              [field64 |-> FALSE]
          ]
        >>,
        <<
          [
            terminalArg327 \in { [field63 |-> TRUE], [field63 |-> FALSE] } |->
              [field64 |-> FALSE]
          ]
        >>,
        <<
          [
            terminalArg328 \in { [field63 |-> TRUE], [field63 |-> FALSE] } |->
              [field64 |-> FALSE]
          ]
        >> }:
        step < 5 /\ var0' = "default_OF_MODEL" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Head([
    [
      (LET (*
        @type: ((Bool, MODEL) => (MODEL -> <<(Bool -> Int), Set(Str), Int, MODEL, { field0: MODEL, field1: Str, field2: Bool }>>));
      *)
      LocalOp3(parameter1, parameter2) ==
        IF (LET (*
          @type: ((<<Bool>>) => <<MODEL, <<(Str -> Int), Bool>>>>);
        *)
        LocalOp5(parameter4) ==
          [
            (LET (*@type: (() => Str); *) LocalOp6 == "" IN
            <<
              "", "", (label7 ::
                [
                  (CHOOSE bound8 \in (CASE (label9 ::
                      [
                        arg10 \in
                          {{ (step
                              + (LET (*
                                @type: (() => Str);
                              *)
                              LocalOp11 == Head((Tail(<<"1", "2", "3">>)))
                              IN
                              LET (*
                                @type: ((Seq(Bool), Seq(<<(Str -> Bool)>>)) => (Str -> Int));
                              *)
                              LocalOp14(parameter12, parameter13) ==
                                [
                                  <<
                                    [
                                      terminalArg15 \in { "1", "2", "3" } |->
                                        1
                                    ]
                                  >> EXCEPT
                                    ![1] =
                                      [
                                        terminalArg16 \in { "1", "2", "3" } |->
                                          step
                                      ]
                                ][
                                  1
                                ]
                              IN
                              LET (*
                                @type: (() => (Str -> Int));
                              *)
                              LocalOp17 ==
                                LocalOp14((CASE parameter1 -> <<TRUE, FALSE>>
                                  [] FALSE -> <<TRUE, FALSE>>), <<
                                  <<
                                    <<[ indexedArg18 \in {"1"} |-> TRUE ]>>, <<
                                      [ indexedArg19 \in {"2"} |-> FALSE ]
                                    >>, <<[ indexedArg20 \in {"3"} |-> TRUE ]>>
                                  >>, { "1", "2", "3" }
                                >>[
                                  1
                                ])
                              IN
                              [
                                (LET (*
                                  @type: ((Bool, (Bool -> (Int -> Set(MODEL)))) => (Str -> Int));
                                *)
                                LocalOp23(parameter21, parameter22) ==
                                  [ terminalArg24 \in { "1", "2", "3" } |-> 1 ]
                                IN
                                [ terminalArg25 \in { "1", "2", "3" } |-> step ])
                                  EXCEPT
                                  ![""] = step
                              ])[
                                (CASE [
                                    terminalArg26 \in { 1, 2, 3 } |->
                                      <<
                                        [
                                          indexedArg27 \in {[field3 |-> TRUE]} |->
                                            "value1_OF_MODEL"
                                        ], [
                                          indexedArg28 \in {[field3 |-> FALSE]} |->
                                            "value2_OF_MODEL"
                                        ]
                                      >>
                                  ][
                                    1
                                  ]
                                    /= Head(<<
                                      <<
                                        [
                                          indexedArg29 \in {[field3 |-> TRUE]} |->
                                            "value1_OF_MODEL"
                                        ]
                                      >>, <<
                                        [
                                          indexedArg30 \in {[field3 |-> FALSE]} |->
                                            "value2_OF_MODEL"
                                        ]
                                      >>
                                    >>)
                                    -> <<
                                      [
                                        indexedArg31 \in
                                          {[field4 |->
                                              [field5 |-> <<TRUE>>,
                                                field6 |-> TRUE],
                                            field7 |-> 1]} |->
                                          "1"
                                      ], [
                                        indexedArg32 \in
                                          {[field4 |->
                                              [field5 |-> <<FALSE>>,
                                                field6 |-> FALSE],
                                            field7 |-> 2]} |->
                                          "2"
                                      ], [
                                        indexedArg33 \in
                                          {[field4 |->
                                              [field5 |-> <<TRUE>>,
                                                field6 |-> TRUE],
                                            field7 |-> 3]} |->
                                          "3"
                                      ]
                                    >>[
                                      step
                                    ][
                                      <<
                                        [field4 |->
                                            [field5 |-> <<TRUE>>,
                                              field6 |-> TRUE],
                                          field7 |-> 1], [field4 |->
                                            [field5 |-> <<FALSE>>,
                                              field6 |-> FALSE],
                                          field7 |-> 2], [field4 |->
                                            [field5 |-> <<TRUE>>,
                                              field6 |-> TRUE],
                                          field7 |-> 3]
                                      >>[
                                        1
                                      ]
                                    ]
                                  [] step < step -> "R"
                                  [] OTHER
                                    -> (LET (*
                                      @type: (() => Bool);
                                    *)
                                    LocalOp34 == Head(<<TRUE, FALSE>>)
                                    IN
                                    IF parameter1 THEN "" ELSE ""))
                              ]),
                            step,
                            (Len([
                              (Tail((CASE TRUE
                                  -> LET (*
                                    @type: ((MODEL, Int) => Bool);
                                  *)
                                  LocalOp37(parameter35, parameter36) == FALSE
                                  IN
                                  LET (*
                                    @type: (() => Seq(Str));
                                  *)
                                  LocalOp38 == <<"1", "2", "3">>
                                  IN
                                  <<1, 2, 3>>
                                [] { <<1, TRUE>>, <<2, FALSE>>, <<3, TRUE>> }
                                  \subseteq { <<1, TRUE>>,
                                    <<2, FALSE>>,
                                    <<3, TRUE>> }
                                  -> [
                                    terminalArg39 \in { 1, 2, 3 } |->
                                      <<1, 2, 3>>
                                  ][
                                    1
                                  ]
                                [] [
                                  terminalArg40 \in
                                    { <<
                                        [
                                          indexedArg41 \in {"value1_OF_MODEL"} |->
                                            "value1_OF_MODEL"
                                        ]
                                      >>,
                                      <<
                                        [
                                          indexedArg42 \in {"value2_OF_MODEL"} |->
                                            "value2_OF_MODEL"
                                        ]
                                      >> } |->
                                    ""
                                ]
                                  \in { [
                                      indexedArg43 \in
                                        {<<
                                          [
                                            indexedArg44 \in {"value1_OF_MODEL"} |->
                                              "value1_OF_MODEL"
                                          ]
                                        >>} |->
                                        "1"
                                    ],
                                    [
                                      indexedArg45 \in
                                        {<<
                                          [
                                            indexedArg46 \in {"value2_OF_MODEL"} |->
                                              "value2_OF_MODEL"
                                          ]
                                        >>} |->
                                        "2"
                                    ],
                                    [
                                      indexedArg47 \in
                                        {<<
                                          [
                                            indexedArg48 \in {"value3_OF_MODEL"} |->
                                              "value3_OF_MODEL"
                                          ]
                                        >>} |->
                                        "3"
                                    ] }
                                  -> <<<<1, 2, 3>>>>[1]
                                [] parameter1 => FALSE
                                  -> SubSeq(<<1, 2, 3>>, step, 1)))) EXCEPT
                                ![LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp49 == step % step
                                IN
                                LET (*
                                  @type: ((<<Set(<<Bool>>)>>) => Bool);
                                *)
                                LocalOp51(parameter50) ==
                                  IsFiniteSet({ parameter2,
                                    var0,
                                    "default_OF_MODEL",
                                    parameter2 })
                                IN
                                LET (*
                                  @type: ((Int) => Int);
                                *)
                                LocalOp53(parameter52) == parameter52
                                IN
                                LET (*
                                  @type: ((Int) => Int);
                                *)
                                LocalOp55(parameter54) ==
                                  -Len(<<"1", "2", "3">>)
                                IN
                                LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp56 ==
                                  (Head(<<
                                    [field8 |-> 1], [field8 |-> 2], [field8 |->
                                        3]
                                  >>))[
                                    "field8"
                                  ]
                                IN
                                LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp57 == step
                                IN
                                (CASE parameter1 -> [field9 |-> 1]
                                  [] FALSE -> [field9 |-> step]
                                  [] parameter1 -> [field9 |-> 1]
                                  [] FALSE -> [field9 |-> step])[
                                  "field9"
                                ]] =
                                  2
                            ])),
                            1,
                            1,
                            (LET (*
                              @type: (() => Bool);
                            *)
                            LocalOp58 ==
                              [
                                arg59 \in
                                  DOMAIN (IF parameter1
                                  THEN <<
                                    var0, "", [field10 |-> "",
                                      field11 |-> FALSE,
                                      field12 |-> parameter1], "", ""
                                  >>
                                  ELSE <<
                                    "default_OF_MODEL", "", [field10 |-> "",
                                      field11 |-> FALSE,
                                      field12 |-> parameter1], "", ""
                                  >>) |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>[
                                    arg59
                                  ]
                              ]
                                \in { [
                                    indexedArg60 \in {1} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [ indexedArg61 \in {2} |-> "value2_OF_MODEL" ],
                                  [ indexedArg62 \in {3} |-> "value3_OF_MODEL" ]
                                }
                            IN
                            step),
                            1 }} |->
                          <<step>>
                      ][
                        { 1, 2, 3 }
                      ][
                        1
                      ])
                      > 1
                      -> { [
                          indexedArg63 \in
                            {[
                              indexedArg64 \in
                                {[ indexedArg65 \in {"1"} |-> TRUE ]} |->
                                <<<<"value1_OF_MODEL">>>>
                            ]} |->
                            <<
                              "value1_OF_MODEL", <<
                                [ indexedArg66 \in {"1"} |-> 1 ], TRUE
                              >>
                            >>
                        ],
                        [
                          indexedArg67 \in
                            {[
                              indexedArg68 \in
                                {[ indexedArg69 \in {"2"} |-> FALSE ]} |->
                                <<<<"value2_OF_MODEL">>>>
                            ]} |->
                            <<
                              "value2_OF_MODEL", <<
                                [ indexedArg70 \in {"2"} |-> 2 ], FALSE
                              >>
                            >>
                        ],
                        [
                          indexedArg71 \in
                            {[
                              indexedArg72 \in
                                {[ indexedArg73 \in {"3"} |-> TRUE ]} |->
                                <<<<"value3_OF_MODEL">>>>
                            ]} |->
                            <<
                              "value3_OF_MODEL", <<
                                [ indexedArg74 \in {"3"} |-> 3 ], TRUE
                              >>
                            >>
                        ] })
                    \ { [
                        indexedArg75 \in
                          {[
                            indexedArg76 \in
                              {[ indexedArg77 \in {"1"} |-> TRUE ]} |->
                              <<<<"value1_OF_MODEL">>>>
                          ]} |->
                          <<
                            "value1_OF_MODEL", <<
                              [ indexedArg78 \in {"1"} |-> 1 ], TRUE
                            >>
                          >>
                      ],
                      [
                        indexedArg79 \in
                          {[
                            indexedArg80 \in
                              {[ indexedArg81 \in {"2"} |-> FALSE ]} |->
                              <<<<"value2_OF_MODEL">>>>
                          ]} |->
                          <<
                            "value2_OF_MODEL", <<
                              [ indexedArg82 \in {"2"} |-> 2 ], FALSE
                            >>
                          >>
                      ],
                      [
                        indexedArg83 \in
                          {[
                            indexedArg84 \in
                              {[ indexedArg85 \in {"3"} |-> TRUE ]} |->
                              <<<<"value3_OF_MODEL">>>>
                          ]} |->
                          <<
                            "value3_OF_MODEL", <<
                              [ indexedArg86 \in {"3"} |-> 3 ], TRUE
                            >>
                          >>
                      ] }:
                    FALSE)[
                    [
                      terminalArg87 \in
                        { [ indexedArg88 \in {"1"} |-> TRUE ],
                          [ indexedArg89 \in {"2"} |-> FALSE ],
                          [ indexedArg90 \in {"3"} |-> TRUE ] } |->
                        <<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>
                    ]
                  ] EXCEPT
                    ![1] = parameter2
                ])
            >>[
              3
            ]) EXCEPT
              ![1] = var0
          ]
        IN
        <<
          "default_OF_MODEL", <<
            [ terminalArg91 \in { "1", "2", "3" } |-> step ], parameter1
          >>
        >>)[
          2
        ][
          2
        ]
        THEN [
          terminalArg92 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            <<
              [ terminalArg93 \in { TRUE, FALSE } |-> 1 ], { "1", "2", "3" }, step,
              parameter2, [field0 |-> var0, field1 |-> "", field2 |-> FALSE]
            >>
        ]
        ELSE [
          terminalArg94 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            <<
              [ terminalArg95 \in { TRUE, FALSE } |-> 1 ], { "1", "2", "3" }, step,
              "default_OF_MODEL", [field0 |-> parameter2,
                field1 |-> "",
                field2 |-> parameter1]
            >>
        ]
      IN
      <<1, 2, 3>>) EXCEPT
        ![1] = step
    ] EXCEPT
      ![1] = step
  ])
    >= 1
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
