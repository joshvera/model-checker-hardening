------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, Str) => Bool);
*)
Op3(parameter1, parameter2) ==
  [field0 |-> 1, field1 |-> parameter2]
      \notin { (LET (*@type: (() => Str); *) LocalOp4 == parameter2 IN
        LET (*
          @type: ((Bool, { field2: Set(MODEL), field3: Set(MODEL) }) => { field0: Int, field1: Str });
        *)
        LocalOp7(parameter5, parameter6) ==
          Head((Tail((CHOOSE bound8 \in { (CASE parameter1
                -> [
                  <<
                    { <<TRUE>>, <<FALSE>> }, { TRUE, FALSE }, { [field4 |-> "1",
                        field5 |-> 1],
                      [field4 |-> "2", field5 |-> 2],
                      [field4 |-> "3", field5 |-> 3] }, <<
                      <<[field0 |-> 1, field1 |-> "1"]>>, <<
                        [field0 |-> 2, field1 |-> "2"]
                      >>, <<[field0 |-> 3, field1 |-> "3"]>>
                    >>, 1, <<{"1"}, {"2"}, {"3"}>>
                  >> EXCEPT
                    ![3] =
                      { <<<<[field4 |-> "1", field5 |-> 1]>>>>[1][
                          (IF parameter1
                          THEN IF (CHOOSE bound9 \in {
                            ([
                              terminalArg17 \in {<<[field6 |-> TRUE]>>} |->
                                parameter5
                            ]):
                              mapped10 \in
                                {[
                                  (SubSeq(<<
                                    [field9 |->
                                        <<
                                          [
                                            indexedArg13 \in {"value1_OF_MODEL"} |->
                                              1
                                          ], TRUE
                                        >>,
                                      field10 |->
                                        <<
                                          <<TRUE>>, [field8 |->
                                              "value1_OF_MODEL"], TRUE, [
                                            indexedArg14 \in {"value1_OF_MODEL"} |->
                                              "value1_OF_MODEL"
                                          ], "1"
                                        >>,
                                      field11 |->
                                        <<
                                          [
                                            indexedArg15 \in {"1"} |->
                                              [
                                                indexedArg16 \in
                                                  {"value1_OF_MODEL"} |->
                                                  <<
                                                    <<
                                                      [field7 |->
                                                          "value1_OF_MODEL"]
                                                    >>
                                                  >>
                                              ]
                                          ]
                                        >>,
                                      field12 |-> 1]
                                  >>, 1, 1))[
                                    (IF parameter5 THEN 1 ELSE 1)
                                  ] EXCEPT
                                    !["field12"] = 1
                                ][
                                  "field11"
                                ][
                                  1
                                ][
                                  ""
                                ][
                                  "default_OF_MODEL"
                                ][
                                  1
                                ][
                                  1
                                ][
                                  "field7"
                                ]},
                              mapped11 \in {TRUE},
                              mapped12 \in {1}
                          }:
                            FALSE)[
                            <<[field6 |-> TRUE]>>
                          ]
                          THEN [
                            terminalArg18 \in
                              {[ indexedArg19 \in {{1}} |-> "value1_OF_MODEL" ]} |->
                              1
                          ]
                          ELSE [
                            terminalArg20 \in
                              {[ indexedArg21 \in {{1}} |-> "value1_OF_MODEL" ]} |->
                              1
                          ]
                          ELSE [
                            terminalArg22 \in
                              {[ indexedArg23 \in {{1}} |-> "value1_OF_MODEL" ]} |->
                              1
                          ])[
                            [ terminalArg24 \in {{1}} |-> "default_OF_MODEL" ]
                          ]
                        ],
                        [field4 |-> parameter2, field5 |-> 1],
                        [field4 |-> "", field5 |-> 1] }
                ]),
            <<
              { <<TRUE>>, <<FALSE>> }, { TRUE, FALSE }, { [field4 |-> "1",
                  field5 |-> 1],
                [field4 |-> "2", field5 |-> 2],
                [field4 |-> "3", field5 |-> 3] }, <<
                <<[field0 |-> 1, field1 |-> "1"]>>, <<
                  [field0 |-> 2, field1 |-> "2"]
                >>, <<[field0 |-> 3, field1 |-> "3"]>>
              >>, 1, <<{"1"}, {"2"}, {"3"}>>
            >>,
            <<
              { <<TRUE>>, <<FALSE>> }, { TRUE, FALSE }, { [field4 |-> "1",
                  field5 |-> 1],
                [field4 |-> "2", field5 |-> 2],
                [field4 |-> "3", field5 |-> 3] }, <<
                <<[field0 |-> 1, field1 |-> "1"]>>, <<
                  [field0 |-> 2, field1 |-> "2"]
                >>, <<[field0 |-> 3, field1 |-> "3"]>>
              >>, 1, <<{"1"}, {"2"}, {"3"}>>
            >>,
            <<
              { <<TRUE>>, <<FALSE>> }, { TRUE, FALSE }, { [field4 |-> "1",
                  field5 |-> 1],
                [field4 |-> "2", field5 |-> 2],
                [field4 |-> "3", field5 |-> 3] }, <<
                <<[field0 |-> 1, field1 |-> "1"]>>, <<
                  [field0 |-> 2, field1 |-> "2"]
                >>, <<[field0 |-> 3, field1 |-> "3"]>>
              >>, 1, <<{"1"}, {"2"}, {"3"}>>
            >> }:
            parameter5)[
            4
          ][
            1
          ])
            \o <<
              [field0 |-> 1, field1 |-> "1"], [field0 |-> 2, field1 |-> "2"], [field0 |->
                  3,
                field1 |-> "3"]
            >>))
        IN
        [field0 |-> 1, field1 |-> parameter2]),
        [field0 |-> 1, field1 |-> ""],
        [field0 |-> 1, field1 |-> parameter2],
        [field0 |-> 1, field1 |-> ""],
        [field0 |-> 1, field1 |-> parameter2] }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in DOMAIN ((label72 ::
        (IF (CASE (\A q73 \in {
              (<<[field26 |-> 1], [field26 |-> 2], [field26 |-> 3]>>):
                mapped74 \in {},
                mapped75 \in
                  {[
                    [
                      terminalArg101 \in
                        { [field27 |-> {{TRUE}}, field28 |-> 1],
                          [field27 |-> {{FALSE}}, field28 |-> 2],
                          [field27 |-> {{TRUE}}, field28 |-> 3] } |->
                        "default_OF_MODEL"
                    ] EXCEPT
                      ![label76 ::
                        [
                          (LET (*
                            @type: (((Set(Bool) -> (<<Int>> -> (Str -> MODEL)))) => <<Int, (MODEL -> { field27: Set(Set(Bool)), field28: Int })>>);
                          *)
                          LocalOp78(parameter77) ==
                            CHOOSE bound79 \in { (CASE label80 :: FALSE
                                  -> [
                                    (IF (\A q81 \in CHOOSE bound82 \in { (label83 ::
                                        (UNION ({ (label84 ::
                                            [field34 |->
                                                {[field29 |-> 1,
                                                  field30 |-> 1,
                                                  field31 |-> "value1_OF_MODEL"]},
                                              field35 |->
                                                <<
                                                  [field32 |-> FALSE,
                                                    field33 |-> ""], {"1"}
                                                >>])[
                                            "field34"
                                          ],
                                          <<
                                            <<
                                              [
                                                terminalArg85 \in {<<TRUE>>} |->
                                                  "default_OF_MODEL"
                                              ], {[field29 |-> 1,
                                                field30 |-> 1,
                                                field31 |-> "value1_OF_MODEL"]},
                                              FALSE, FALSE, 1
                                            >>, "default_OF_MODEL"
                                          >>[
                                            1
                                          ][
                                            2
                                          ] }))),
                                      ({ [
                                          arg86 \in {<<TRUE>>} |->
                                            [
                                              terminalArg87 \in
                                                {[field36 |->
                                                    <<
                                                      [
                                                        indexedArg88 \in {1} |->
                                                          TRUE
                                                      ]
                                                    >>,
                                                  field37 |->
                                                    [
                                                      indexedArg89 \in
                                                        {[field38 |->
                                                            "value1_OF_MODEL",
                                                          field39 |->
                                                            "value1_OF_MODEL",
                                                          field40 |->
                                                            "value1_OF_MODEL"]} |->
                                                        "value1_OF_MODEL"
                                                    ],
                                                  field41 |-> [field42 |-> 1],
                                                  field43 |-> 1]} |->
                                                [field29 |-> 1,
                                                  field30 |-> 1,
                                                  field31 |-> "default_OF_MODEL"]
                                            ]
                                        ][
                                          [
                                            terminalArg90 \in {TRUE} |->
                                              <<TRUE>>
                                          ][
                                            FALSE
                                          ]
                                        ][
                                          [field36 |->
                                              <<
                                                [
                                                  indexedArg91 \in {1} |->
                                                    TRUE
                                                ]
                                              >>,
                                            field37 |->
                                              [
                                                terminalArg92 \in
                                                  {[field38 |->
                                                      "value1_OF_MODEL",
                                                    field39 |->
                                                      "value1_OF_MODEL",
                                                    field40 |->
                                                      "value1_OF_MODEL"]} |->
                                                  "default_OF_MODEL"
                                              ],
                                            field41 |-> [field42 |-> 1],
                                            field43 |-> 1]
                                        ],
                                        [field29 |-> 1,
                                          field30 |-> 1,
                                          field31 |-> "default_OF_MODEL"] }
                                        \intersect { [field29 |-> 1,
                                            field30 |-> 1,
                                            field31 |-> "value1_OF_MODEL"],
                                          [field29 |-> 2,
                                            field30 |-> 2,
                                            field31 |-> "value2_OF_MODEL"] }),
                                      { [field29 |-> 1,
                                          field30 |-> 1,
                                          field31 |-> "value1_OF_MODEL"],
                                        [field29 |-> 2,
                                          field30 |-> 2,
                                          field31 |-> "value2_OF_MODEL"] },
                                      { [field29 |-> 1,
                                          field30 |-> 1,
                                          field31 |-> "value1_OF_MODEL"],
                                        [field29 |-> 2,
                                          field30 |-> 2,
                                          field31 |-> "value2_OF_MODEL"] },
                                      { [field29 |-> 1,
                                          field30 |-> 1,
                                          field31 |-> "value1_OF_MODEL"],
                                        [field29 |-> 2,
                                          field30 |-> 2,
                                          field31 |-> "value2_OF_MODEL"] },
                                      { [field29 |-> 1,
                                          field30 |-> 1,
                                          field31 |-> "value1_OF_MODEL"],
                                        [field29 |-> 2,
                                          field30 |-> 2,
                                          field31 |-> "value2_OF_MODEL"] } }:
                                      FALSE:
                                      FALSE)
                                      <=> FALSE
                                    THEN <<
                                      1, [
                                        terminalArg93 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          [field27 |-> { {TRUE}, {FALSE} },
                                            field28 |-> 1]
                                      ]
                                    >>
                                    ELSE <<
                                      1, [
                                        terminalArg94 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          [field27 |-> { {TRUE}, {FALSE} },
                                            field28 |-> 1]
                                      ]
                                    >>) EXCEPT
                                      ![2] =
                                        [
                                          terminalArg95 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            [field27 |-> { {TRUE}, {FALSE} },
                                              field28 |-> 1]
                                        ]
                                  ]),
                              <<
                                1, [
                                  terminalArg96 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    [field27 |-> { {TRUE}, {FALSE} },
                                      field28 |-> 1]
                                ]
                              >>,
                              <<
                                1, [
                                  terminalArg97 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    [field27 |-> { {TRUE}, {FALSE} },
                                      field28 |-> 1]
                                ]
                              >>,
                              <<
                                1, [
                                  terminalArg98 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    [field27 |-> { {TRUE}, {FALSE} },
                                      field28 |-> 1]
                                ]
                              >> }:
                              FALSE
                          IN
                          <<
                            1, [
                              terminalArg99 \in
                                { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                [field27 |-> { {TRUE}, {FALSE} }, field28 |-> 1]
                            ]
                          >>) EXCEPT
                            ![2] =
                              [
                                terminalArg100 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  [field27 |-> { {TRUE}, {FALSE} },
                                    field28 |-> 1]
                              ]
                        ][
                          2
                        ][
                          "default_OF_MODEL"
                        ]] =
                        "default_OF_MODEL"
                  ][
                    [field27 |-> { {TRUE}, {FALSE} }, field28 |-> 1]
                  ]}
            }:
              FALSE)
            -> 1)
          <= 1
        THEN <<
          [
            indexedArg102 \in {1} |->
              [ indexedArg103 \in {TRUE} |-> "value1_OF_MODEL" ]
          ], [
            indexedArg104 \in {2} |->
              [ indexedArg105 \in {FALSE} |-> "value2_OF_MODEL" ]
          ], [
            indexedArg106 \in {3} |->
              [ indexedArg107 \in {TRUE} |-> "value3_OF_MODEL" ]
          ]
        >>
        ELSE <<
          [
            indexedArg108 \in {1} |->
              [ indexedArg109 \in {TRUE} |-> "value1_OF_MODEL" ]
          ], [
            indexedArg110 \in {2} |->
              [ indexedArg111 \in {FALSE} |-> "value2_OF_MODEL" ]
          ], [
            indexedArg112 \in {3} |->
              [ indexedArg113 \in {TRUE} |-> "value3_OF_MODEL" ]
          ]
        >>))[
        1
      ])
        \union { 1, 2, 3 }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' \in { 1, 3 }
        /\ step' = step + 1
        /\ (CASE (var0'
            = (([field44 |-> <<var0>>]["field44"][1] * var0)
              ^ (var0
                \div (CHOOSE bound114 \in { [
                    (label115 ::
                      (IF UNCHANGED ([
                          [
                            [field56 |-> "default_OF_MODEL"] EXCEPT
                              !["field56"] = "model116_OF_MODEL"
                          ] EXCEPT
                            !["field56"] =
                              (Head([
                                (IF <<
                                  [field57 |-> <<TRUE>>], [field57 |-> <<FALSE>>]
                                >>[
                                  1
                                ][
                                  "field57"
                                ][
                                  (var0 + Head(<<1, 2, 3>>))
                                ]
                                THEN IF CASE CHOOSE bound117 \in { TRUE, FALSE }:
                                    bound117
                                    -> var0 < 1
                                  [] "default_OF_MODEL"
                                    \notin { "value1_OF_MODEL",
                                      "value2_OF_MODEL" }
                                    -> "" \in { "1", "2", "3" }
                                  [] OTHER -> <<FALSE, FALSE>>[1]
                                THEN <<>>
                                  \o (IF FALSE
                                  THEN <<
                                    <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  >>
                                  ELSE <<
                                    <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  >>)
                                ELSE CASE Head(<<TRUE, FALSE>>)
                                    -> [
                                      <<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >> EXCEPT
                                        ![var0] = <<"default_OF_MODEL">>
                                    ]
                                ELSE (CHOOSE bound118 \in { <<
                                    "1", <<<<"value1_OF_MODEL">>>>
                                  >>,
                                  <<"2", <<<<"value2_OF_MODEL">>>>>>,
                                  <<"3", <<<<"value3_OF_MODEL">>>>>> }
                                  \union { <<"1", <<<<"value1_OF_MODEL">>>>>>,
                                    <<"2", <<<<"value2_OF_MODEL">>>>>>,
                                    <<"3", <<<<"value3_OF_MODEL">>>>>> }:
                                  1 < var0)[
                                  2
                                ]) EXCEPT
                                  ![CASE ((<<TRUE, FALSE>> \o <<TRUE, FALSE>>)
                                      \o <<FALSE>>)[
                                      (LET (*
                                        @type: ((<<MODEL>>) => <<<<MODEL, { field58: Bool, field59: Int, field60: Int }, (Int -> Str), Seq(Str), Seq(MODEL), <<Bool>>>>, (Bool -> Set(Bool))>>);
                                      *)
                                      LocalOp120(parameter119) ==
                                        <<
                                          <<
                                            "default_OF_MODEL", [field58 |->
                                                FALSE,
                                              field59 |-> 1,
                                              field60 |-> var0], [
                                              terminalArg121 \in { 1, 2, 3 } |->
                                                ""
                                            ], <<"1", "2", "3">>, <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>, <<FALSE>>
                                          >>, [
                                            terminalArg122 \in { TRUE, FALSE } |->
                                              { TRUE, FALSE }
                                          ]
                                        >>
                                      IN
                                      LET (*
                                        @type: ((<<MODEL, (Int -> { field61: Int, field62: Bool }), { field63: { field64: Int }, field65: Str, field66: MODEL }, ({ field67: Bool } -> MODEL), Set({ field68: MODEL, field69: Bool, field70: Int, field71: Bool }), Bool, <<<<Bool>>>>>>) => MODEL);
                                      *)
                                      LocalOp124(parameter123) ==
                                        "default_OF_MODEL"
                                      IN
                                      <<1, 2, 3>>)[
                                        (Head(<<1, 2, 3>>))
                                      ]
                                    ]
                                      -> var0] =
                                    <<"default_OF_MODEL">>
                              ]))[
                                1
                              ]
                        ][
                          "field56"
                        ])
                        \/ (IF LET (*
                          @type: (() => Bool);
                        *)
                        LocalOp125 ==
                          Head([
                            (LET (*
                              @type: (() => MODEL);
                            *)
                            LocalOp126 ==
                              IF Head([
                                terminalArg127 \in { TRUE, FALSE } |->
                                  <<TRUE, FALSE>>
                              ][
                                FALSE
                              ])
                              THEN CASE [
                                  terminalArg128 \in { TRUE, FALSE } |->
                                    FALSE
                                ][
                                  FALSE
                                ]
                                  -> Head(<<
                                    "value1_OF_MODEL", "value2_OF_MODEL"
                                  >>)
                              ELSE "default_OF_MODEL"
                            IN
                            (LET (*
                              @type: ((MODEL, MODEL) => Seq(Seq(Seq(Bool))));
                            *)
                            LocalOp131(parameter129, parameter130) == <<>>
                            IN
                            Head((LET (*
                              @type: (() => Seq(Seq(Seq(Bool))));
                            *)
                            LocalOp132 == <<<<<<TRUE>>, <<FALSE>>>>>>
                            IN
                            LET (*
                              @type: ((Str) => Seq(Seq(Seq(Bool))));
                            *)
                            LocalOp134(parameter133) ==
                              LET (*
                                @type: (() => <<Set(Set(MODEL))>>);
                              *)
                              LocalOp135 ==
                                <<{ {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }>>
                              IN
                              LET (*
                                @type: ((Set({ field72: { field73: Bool } }), { field74: (Set(MODEL) -> MODEL), field75: MODEL }) => { field76: Seq(Str), field77: Set(Str), field78: (MODEL -> MODEL) });
                              *)
                              LocalOp138(parameter136, parameter137) ==
                                [field76 |-> <<"1", "2", "3">>,
                                  field77 |-> { "1", "2", "3" },
                                  field78 |->
                                    [
                                      terminalArg139 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        "default_OF_MODEL"
                                    ]]
                              IN
                              LET (*
                                @type: ((Set(Set(Set(Str))), Int, Set({ field79: Str }), MODEL) => Seq(Seq(Seq(Bool))));
                              *)
                              LocalOp144(parameter140, parameter141, parameter142,
                              parameter143) ==
                                <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
                              IN
                              LET (*
                                @type: ((Bool, Str, Bool, <<<<(Str -> Bool), { field80: Bool }>>, Str>>, { field81: (Seq(Bool) -> Int), field82: ((Bool -> Int) -> Seq(MODEL)), field83: Bool }) => <<<<MODEL, { field84: Bool, field85: MODEL }, { field86: Int }, Str>>>>);
                              *)
                              LocalOp150(parameter145, parameter146, parameter147,
                              parameter148, parameter149) ==
                                <<
                                  <<
                                    "default_OF_MODEL", [field84 |-> FALSE,
                                      field85 |-> "default_OF_MODEL"], [field86 |->
                                        1], parameter146
                                  >>
                                >>
                              IN
                              <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
                            IN
                            <<<<<<TRUE>>>>, <<<<FALSE>>>>>>))))[
                              var0
                            ] EXCEPT
                              ![1] = FALSE
                          ])
                        IN
                        FALSE
                        THEN [ terminalArg151 \in { TRUE, FALSE } |-> FALSE ]
                        ELSE [ terminalArg152 \in { TRUE, FALSE } |-> FALSE ])[
                          FALSE
                        ]
                      THEN [
                        terminalArg153 \in
                          { [field51 |-> TRUE,
                              field52 |-> 1,
                              field53 |-> [ indexedArg154 \in {<<1>>} |-> 1 ],
                              field54 |->
                                [field55 |->
                                    [
                                      indexedArg155 \in {"value1_OF_MODEL"} |->
                                        "value1_OF_MODEL"
                                    ]]],
                            [field51 |-> FALSE,
                              field52 |-> 2,
                              field53 |-> [ indexedArg156 \in {<<2>>} |-> 2 ],
                              field54 |->
                                [field55 |->
                                    [
                                      indexedArg157 \in {"value2_OF_MODEL"} |->
                                        "value2_OF_MODEL"
                                    ]]],
                            [field51 |-> TRUE,
                              field52 |-> 3,
                              field53 |-> [ indexedArg158 \in {<<3>>} |-> 3 ],
                              field54 |->
                                [field55 |->
                                    [
                                      indexedArg159 \in {"value3_OF_MODEL"} |->
                                        "value3_OF_MODEL"
                                    ]]] } |->
                          [
                            terminalArg160 \in { "1", "2", "3" } |->
                              [field48 |->
                                  [
                                    terminalArg161 \in {"1"} |->
                                      [field46 |->
                                          [
                                            terminalArg162 \in {"1"} |->
                                              [
                                                terminalArg163 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field45 |-> <<1>>]
                                              ]
                                          ],
                                        field47 |-> FALSE]
                                  ],
                                field49 |-> <<"value1_OF_MODEL">>,
                                field50 |-> var0]
                          ]
                      ]
                      ELSE [
                        terminalArg164 \in
                          { [field51 |-> TRUE,
                              field52 |-> 1,
                              field53 |-> [ indexedArg165 \in {<<1>>} |-> 1 ],
                              field54 |->
                                [field55 |->
                                    [
                                      indexedArg166 \in {"value1_OF_MODEL"} |->
                                        "value1_OF_MODEL"
                                    ]]],
                            [field51 |-> FALSE,
                              field52 |-> 2,
                              field53 |-> [ indexedArg167 \in {<<2>>} |-> 2 ],
                              field54 |->
                                [field55 |->
                                    [
                                      indexedArg168 \in {"value2_OF_MODEL"} |->
                                        "value2_OF_MODEL"
                                    ]]],
                            [field51 |-> TRUE,
                              field52 |-> 3,
                              field53 |-> [ indexedArg169 \in {<<3>>} |-> 3 ],
                              field54 |->
                                [field55 |->
                                    [
                                      indexedArg170 \in {"value3_OF_MODEL"} |->
                                        "value3_OF_MODEL"
                                    ]]] } |->
                          [
                            terminalArg171 \in { "1", "2", "3" } |->
                              [field48 |->
                                  [
                                    terminalArg172 \in {"1"} |->
                                      [field46 |->
                                          [
                                            terminalArg173 \in {"1"} |->
                                              [
                                                terminalArg174 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [field45 |-> <<1>>]
                                              ]
                                          ],
                                        field47 |-> FALSE]
                                  ],
                                field49 |-> <<"value1_OF_MODEL">>,
                                field50 |-> 1]
                          ]
                      ])[
                        [field51 |-> FALSE,
                          field52 |-> var0,
                          field53 |->
                            [ terminalArg175 \in { <<1>>, <<2>>, <<3>> } |-> 1 ],
                          field54 |->
                            [field55 |->
                                [
                                  terminalArg176 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    "default_OF_MODEL"
                                ]]]
                      ][
                        ""
                      ])[
                      "field48"
                    ][
                      ""
                    ][
                      "field46"
                    ][
                      ""
                    ][
                      "default_OF_MODEL"
                    ] EXCEPT
                      !["field45"] = <<1, 2, 3>>
                  ][
                    "field45"
                  ],
                  <<1, 2, 3>>,
                  <<1, 2, 3>>,
                  <<1, 2, 3>> }:
                  FALSE)[
                  var0
                ]))
              ^ 1)
            = FALSE
            -> FALSE)))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Op3((IsFiniteSet([
    terminalArg25 \in
      { [ indexedArg26 \in {TRUE} |-> TRUE ],
        [ indexedArg27 \in {FALSE} |-> FALSE ] } |->
      { "1", "2", "3" }
  ][
    [
      [ terminalArg71 \in { TRUE, FALSE } |-> FALSE ] EXCEPT
        ![(label28 ::
          (Head((CHOOSE bound29 \in IF ~((LET (*
            @type: (() => Bool);
          *)
          LocalOp30 ==
            Head(((LET (*
              @type: (() => Seq(Seq(Bool)));
            *)
            LocalOp31 ==
              LET (*
                @type: (() => Seq(Seq(Bool)));
              *)
              LocalOp32 ==
                IF ((CASE step <= var0 -> var0 - (var0 + 0))
                    % (([
                      [field14 |->
                          { [field17 |->
                                [ terminalArg33 \in { TRUE, FALSE } |-> var0 ]][
                              "field17"
                            ],
                            (label34 ::
                              [ terminalArg35 \in { TRUE, FALSE } |-> step ]),
                            (label36 ::
                              [ terminalArg37 \in { TRUE, FALSE } |-> 1 ]) },
                        field15 |-> var0,
                        field16 |->
                          CASE { TRUE, FALSE } \notin { {TRUE}, {FALSE} }
                              -> [
                                terminalArg38 \in
                                  { [field18 |-> "value1_OF_MODEL"],
                                    [field18 |-> "value2_OF_MODEL"] } |->
                                  ""
                              ][
                                [field18 |-> "default_OF_MODEL"]
                              ]
                            [] label39 :: FALSE -> [field19 |-> ""]["field19"]
                            [] OTHER
                              -> [
                                terminalArg40 \in
                                  { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                                  ""
                              ][
                                <<<<TRUE, FALSE>>>>
                              ]] EXCEPT
                        !["field16"] = ""
                    ][
                      "field15"
                    ]
                      - step)
                      \div var0
                      + step
                        ^ <<
                          (CHOOSE bound41 \in { (CHOOSE bound42 \in { [field20 |->
                                  1,
                                field21 |-> <<<<"1">>>>],
                              [field20 |-> 2, field21 |-> <<<<"2">>>>],
                              [field20 |-> 3, field21 |-> <<<<"3">>>>] }:
                              FALSE),
                            (Head(<<
                              [field20 |-> 1, field21 |-> <<<<"1">>>>], [field20 |->
                                  2,
                                field21 |-> <<<<"2">>>>], [field20 |-> 3,
                                field21 |-> <<<<"3">>>>]
                            >>)) }:
                            TRUE => "" \in { "1", "2", "3" })[
                            "field20"
                          ], (CHOOSE bound43 \in [
                            terminalArg44 \in
                              { {<<<<1>>>>}, {<<<<2>>>>}, {<<<<3>>>>} } |->
                              [field22 |-> <<{ 1, 2, 3 }>>]
                          ][
                            { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                          ][
                            "field22"
                          ][
                            1
                          ]:
                            [ arg45 \in { "1", "2", "3" } |-> FALSE ][""]
                              => [
                                arg46 \in
                                  { <<
                                      [
                                        indexedArg47 \in
                                          {[
                                            indexedArg48 \in {1} |->
                                              "value1_OF_MODEL"
                                          ]} |->
                                          1
                                      ], {<<1>>}, [
                                        indexedArg49 \in {1} |->
                                          <<"1", "1">>
                                      ]
                                    >>,
                                    <<
                                      [
                                        indexedArg50 \in
                                          {[
                                            indexedArg51 \in {2} |->
                                              "value2_OF_MODEL"
                                          ]} |->
                                          2
                                      ], {<<2>>}, [
                                        indexedArg52 \in {2} |->
                                          <<"2", "2">>
                                      ]
                                    >>,
                                    <<
                                      [
                                        indexedArg53 \in
                                          {[
                                            indexedArg54 \in {3} |->
                                              "value3_OF_MODEL"
                                          ]} |->
                                          3
                                      ], {<<3>>}, [
                                        indexedArg55 \in {3} |->
                                          <<"3", "3">>
                                      ]
                                    >> } |->
                                  FALSE
                              ][
                                <<
                                  [
                                    terminalArg56 \in
                                      { [
                                          indexedArg57 \in {1} |->
                                            "value1_OF_MODEL"
                                        ],
                                        [
                                          indexedArg58 \in {2} |->
                                            "value2_OF_MODEL"
                                        ],
                                        [
                                          indexedArg59 \in {3} |->
                                            "value3_OF_MODEL"
                                        ] } |->
                                      1
                                  ], { <<1>>, <<2>>, <<3>> }, [
                                    terminalArg60 \in { 1, 2, 3 } |->
                                      <<"", "">>
                                  ]
                                >>
                              ]), [
                            terminalArg61 \in
                              { <<[ indexedArg62 \in {"1"} |-> 1 ]>>,
                                <<[ indexedArg63 \in {"2"} |-> 2 ]>>,
                                <<[ indexedArg64 \in {"3"} |-> 3 ]>> } |->
                              <<1, 2, 3>>
                          ][
                            ([field23 |->
                                <<
                                  <<"", FALSE>>, <<TRUE, FALSE>>, "default_OF_MODEL"
                                >>,
                              field24 |->
                                <<
                                  [ indexedArg65 \in {"1"} |-> 1 ], [
                                    indexedArg66 \in {"2"} |->
                                      2
                                  ], [ indexedArg67 \in {"3"} |-> 3 ]
                                >>,
                              field25 |-> <<"default_OF_MODEL">>][
                              "field24"
                            ]
                              \o Tail(<<
                                [ indexedArg68 \in {"1"} |-> 1 ], [
                                  indexedArg69 \in {"2"} |->
                                    2
                                ], [ indexedArg70 \in {"3"} |-> 3 ]
                              >>))
                          ][
                            (-step)
                          ], 1
                        >>[
                          var0
                        ])
                    > step
                    <=> FALSE)
                THEN <<<<TRUE>>, <<FALSE>>>>
                ELSE <<<<TRUE>>, <<FALSE>>>>
              IN
              <<<<TRUE>>, <<FALSE>>>>
            IN
            <<<<TRUE>>, <<FALSE>>>>)
              \o <<<<TRUE>>, <<FALSE>>>>)[
              1
            ])
          IN
          FALSE)
            <=> FALSE)
            <=> FALSE
          THEN { <<<<[field13 |-> TRUE]>>>>, <<<<[field13 |-> FALSE]>>>> }
          ELSE { <<<<[field13 |-> TRUE]>>>>, <<<<[field13 |-> FALSE]>>>> }:
            FALSE)))[
            1
          ])[
          "field13"
        ]] =
          FALSE
    ]
  ])), "")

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
