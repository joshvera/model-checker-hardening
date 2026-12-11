------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(MODEL);
  *)
  var0

VARIABLE
  (*
    @type: MODEL;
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
  @type: (() => Set(<<(MODEL -> MODEL), Set(Int)>>));
*)
Op3 ==
  {(Append((CHOOSE bound4 \in { <<
      [
        (CHOOSE bound5 \in {(IF (label6 ::
          (Head((Append((label7 :: (Tail((label8 :: <<>>)))), (CASE 1
              > (label9 ::
                (Cardinality((LET (*
                  @type: (() => MODEL);
                *)
                LocalOp10 ==
                  (Head(<<
                    [
                      (label11 ::
                        (IF (CHOOSE bound12 \in {
                            (mapped13):
                              mapped13 \in {TRUE},
                              mapped14 \in {"value1_OF_MODEL"}
                          }:
                            \E q15 \in {[
                              indexedArg16 \in {"value1_OF_MODEL"} |->
                                "1"
                            ]}:
                              FALSE)
                          \/ (LET (*
                            @type: ((Int) => Bool);
                          *)
                          LocalOp18(parameter17) ==
                            [ terminalArg19 \in {"1"} |-> FALSE ]
                              \in {[ indexedArg20 \in {"1"} |-> TRUE ]}
                          IN
                          IF FALSE THEN FALSE ELSE FALSE)
                        THEN CHOOSE bound21 \in {[
                          terminalArg22 \in {"value1_OF_MODEL"} |->
                            [field2 |-> 1, field3 |-> <<"default_OF_MODEL">>]
                        ]}:
                          {1} \subseteq {1} /\ (FALSE <=> FALSE)
                        ELSE [
                          [
                            (IF FALSE
                            THEN [
                              terminalArg24 \in {"value1_OF_MODEL"} |->
                                [field2 |-> 1,
                                  field3 |-> <<"default_OF_MODEL">>]
                            ]
                            ELSE [
                              terminalArg25 \in {"value1_OF_MODEL"} |->
                                [field2 |-> 1,
                                  field3 |-> <<"default_OF_MODEL">>]
                            ]) EXCEPT
                              ![IF FALSE
                              THEN "default_OF_MODEL"
                              ELSE "default_OF_MODEL"] =
                                <<
                                  [field2 |-> 1,
                                    field3 |-> <<"value1_OF_MODEL">>]
                                >>[
                                  1
                                ]
                          ] EXCEPT
                            ![CHOOSE bound23 \in <<{"value1_OF_MODEL"}>>[1]:
                              FALSE] =
                              <<
                                [field2 |-> 1,
                                  field3 |-> <<"default_OF_MODEL">>]
                              >>[
                                (-1)
                              ]
                        ])[
                          (CHOOSE bound26 \in {"default_OF_MODEL"}:
                            IF \E q27 \in DOMAIN ([
                              terminalArg28 \in
                                {[
                                  indexedArg29 \in {<<[field4 |-> "1"]>>} |->
                                    "1"
                                ]} |->
                                [field5 |-> ""]
                            ]):
                              ~FALSE
                            THEN CASE FALSE <=> FALSE -> FALSE
                            ELSE FALSE)
                        ]) EXCEPT
                        !["field3"] = <<"default_OF_MODEL">>
                    ][
                      "field3"
                    ]
                  >>))[
                    1
                  ]
                IN
                [field1 |-> {"value1_OF_MODEL"}])[
                  "field1"
                ])))
              -> 1))))))
          > 1
        THEN [field0 |->
            <<
              [ terminalArg30 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
            >>]
        ELSE [field0 |->
            <<
              [ terminalArg31 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
            >>])}:
          FALSE)[
          "field0"
        ] EXCEPT
          ![2] = {1}
      ], <<
        [ terminalArg32 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
      >>, <<
        [ terminalArg33 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
      >>, <<
        [ terminalArg34 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
      >>, <<
        [ terminalArg35 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
      >>, <<
        [ terminalArg36 \in {"value1_OF_MODEL"} |-> "default_OF_MODEL" ], {1}
      >>
    >>,
    <<
      <<[ indexedArg37 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ], {1}>>, <<
        [ indexedArg38 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ], {2}
      >>, <<
        [ indexedArg39 \in {"value3_OF_MODEL"} |-> "value3_OF_MODEL" ], {3}
      >>
    >>,
    <<
      <<[ indexedArg40 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ], {1}>>, <<
        [ indexedArg41 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ], {2}
      >>, <<
        [ indexedArg42 \in {"value3_OF_MODEL"} |-> "value3_OF_MODEL" ], {3}
      >>
    >>,
    <<
      <<[ indexedArg43 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ], {1}>>, <<
        [ indexedArg44 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ], {2}
      >>, <<
        [ indexedArg45 \in {"value3_OF_MODEL"} |-> "value3_OF_MODEL" ], {3}
      >>
    >>,
    <<
      <<[ indexedArg46 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ], {1}>>, <<
        [ indexedArg47 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ], {2}
      >>, <<
        [ indexedArg48 \in {"value3_OF_MODEL"} |-> "value3_OF_MODEL" ], {3}
      >>
    >>,
    <<
      <<[ indexedArg49 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ], {1}>>, <<
        [ indexedArg50 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ], {2}
      >>, <<
        [ indexedArg51 \in {"value3_OF_MODEL"} |-> "value3_OF_MODEL" ], {3}
      >>
    >>,
    <<
      <<[ indexedArg52 \in {"value1_OF_MODEL"} |-> "value1_OF_MODEL" ], {1}>>, <<
        [ indexedArg53 \in {"value2_OF_MODEL"} |-> "value2_OF_MODEL" ], {2}
      >>, <<
        [ indexedArg54 \in {"value3_OF_MODEL"} |-> "value3_OF_MODEL" ], {3}
      >>
    >> }:
    FALSE), <<
    [
      terminalArg55 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
        "default_OF_MODEL"
    ], { 1, 2, 3 }
  >>))[
    1
  ]}

(*
  @type: (() => Bool);
*)
Act84 ==
  var2'
      = (IF (IF \A q85 \in { [
          (SubSeq(<<
            var1, var1, (Head((CASE FALSE
                -> SubSeq((CHOOSE bound86 \in {(CHOOSE bound87 \in LET (*
                  @type: (({ field25: { field26: Set(Int), field27: { field28: Bool, field29: MODEL, field30: Bool, field31: Str, field32: Int } }, field33: Seq(Bool), field34: Int }, Str, Set(<<Seq(Bool)>>), MODEL) => (<<{ field35: Int, field36: Str }>> -> MODEL));
                *)
                LocalOp92(parameter88, parameter89, parameter90, parameter91) ==
                  [
                    [
                      [
                        terminalArg127 \in
                          { <<[field35 |-> 1, field36 |-> "1"]>>,
                            <<[field35 |-> 2, field36 |-> "2"]>>,
                            <<[field35 |-> 3, field36 |-> "3"]>> } |->
                          "default_OF_MODEL"
                      ] EXCEPT
                        ![[
                          (IF LET (*
                            @type: ((Str) => <<Str>>);
                          *)
                          LocalOp94(parameter93) ==
                            [field39 |-> parameter93,
                              field40 |-> <<parameter89>>][
                              "field40"
                            ]
                          IN
                          LET (*
                            @type: (() => Bool);
                          *)
                          LocalOp95 ==
                            [
                              [
                                [field41 |->
                                    [
                                      terminalArg96 \in
                                        { [
                                            indexedArg97 \in
                                              {{"value1_OF_MODEL"}} |->
                                              [ indexedArg98 \in {"1"} |-> 1 ]
                                          ],
                                          [
                                            indexedArg99 \in
                                              {{"value2_OF_MODEL"}} |->
                                              [ indexedArg100 \in {"2"} |-> 2 ]
                                          ],
                                          [
                                            indexedArg101 \in
                                              {{"value3_OF_MODEL"}} |->
                                              [ indexedArg102 \in {"3"} |-> 3 ]
                                          ] } |->
                                        <<"value1_OF_MODEL">>
                                    ]][
                                  "field41"
                                ] EXCEPT
                                  ![CASE FALSE
                                      -> [
                                        terminalArg103 \in
                                          { {"value1_OF_MODEL"},
                                            {"value2_OF_MODEL"} } |->
                                          [
                                            terminalArg104 \in { "1", "2" } |->
                                              1
                                          ]
                                      ]
                                    [] FALSE
                                      -> [
                                        terminalArg105 \in
                                          { {"value1_OF_MODEL"},
                                            {"value2_OF_MODEL"} } |->
                                          [
                                            terminalArg106 \in { "1", "2" } |->
                                              var2
                                          ]
                                      ]
                                    [] FALSE
                                      -> [
                                        terminalArg107 \in
                                          { {"value1_OF_MODEL"},
                                            {"value2_OF_MODEL"} } |->
                                          [
                                            terminalArg108 \in { "1", "2" } |->
                                              1
                                          ]
                                      ]] =
                                    <<>>
                              ][
                                (CHOOSE bound109 \in { [field42 |->
                                      [
                                        indexedArg110 \in {{"value1_OF_MODEL"}} |->
                                          [ indexedArg111 \in {"1"} |-> 1 ]
                                      ]],
                                  [field42 |->
                                      [
                                        indexedArg112 \in {{"value2_OF_MODEL"}} |->
                                          [ indexedArg113 \in {"2"} |-> 2 ]
                                      ]],
                                  [field42 |->
                                      [
                                        indexedArg114 \in {{"value3_OF_MODEL"}} |->
                                          [ indexedArg115 \in {"3"} |-> 3 ]
                                      ]] }:
                                  FALSE)[
                                  "field42"
                                ]
                              ] EXCEPT
                                ![<<var2>>[1]] = "model116_OF_MODEL"
                            ][
                              var2
                            ]
                              /= (IF IF [
                                (IF FALSE
                                THEN [field43 |-> FALSE,
                                  field44 |-> FALSE,
                                  field45 |-> parameter89]
                                ELSE [field43 |-> FALSE,
                                  field44 |-> FALSE,
                                  field45 |-> ""]) EXCEPT
                                  !["field43"] =
                                    \E q117 \in { "1", "2", "3" }: FALSE
                              ][
                                "field44"
                              ]
                              THEN ~(label118 :: FALSE) /\ TRUE
                              ELSE [field28 |-> FALSE,
                                field29 |-> "default_OF_MODEL",
                                field30 |-> FALSE,
                                field31 |-> parameter89,
                                field32 |-> 1][
                                "field30"
                              ]
                                <=> TRUE
                                => { TRUE, FALSE } \ { TRUE, FALSE }
                                  = { FALSE, FALSE, FALSE, FALSE, FALSE }
                              THEN label119 ::
                                (label120 ::
                                  [
                                    terminalArg121 \in { {1}, {2}, {3} } |->
                                      parameter91
                                  ])[
                                  { var2,
                                    [
                                      terminalArg122 \in {"value1_OF_MODEL"} |->
                                        var2
                                    ][
                                      var1
                                    ],
                                    var2 }
                                ]
                              ELSE IF (CASE \A q123 \in { [
                                    indexedArg124 \in
                                      {<<
                                        <<
                                          "value1_OF_MODEL", "value1_OF_MODEL", 1,
                                          "value1_OF_MODEL", 1, "value1_OF_MODEL"
                                        >>, <<1, TRUE, "1", 1>>, "value1_OF_MODEL",
                                        "value1_OF_MODEL"
                                      >>} |->
                                      "1"
                                  ],
                                  [
                                    indexedArg125 \in
                                      {<<
                                        <<
                                          "value2_OF_MODEL", "value2_OF_MODEL", 2,
                                          "value2_OF_MODEL", 2, "value2_OF_MODEL"
                                        >>, <<2, FALSE, "2", 2>>, "value2_OF_MODEL",
                                        "value2_OF_MODEL"
                                      >>} |->
                                      "2"
                                  ],
                                  [
                                    indexedArg126 \in
                                      {<<
                                        <<
                                          "value3_OF_MODEL", "value3_OF_MODEL", 3,
                                          "value3_OF_MODEL", 3, "value3_OF_MODEL"
                                        >>, <<3, TRUE, "3", 3>>, "value3_OF_MODEL",
                                        "value3_OF_MODEL"
                                      >>} |->
                                      "3"
                                  ] }:
                                  FALSE
                                  -> FALSE \in { TRUE, FALSE })
                                <=> FALSE
                              THEN "default_OF_MODEL"
                              ELSE parameter91)
                          IN
                          FALSE
                          THEN <<
                            [field38 |->
                                [field37 |-> <<[field35 |-> 1, field36 |-> ""]>>]]
                          >>
                          ELSE <<
                            [field38 |->
                                [field37 |->
                                    <<
                                      [field35 |-> var2,
                                        field36 |-> parameter89]
                                    >>]]
                          >>)[
                            1
                          ][
                            "field38"
                          ] EXCEPT
                            !["field37"] = <<[field35 |-> 1, field36 |-> ""]>>
                        ][
                          "field37"
                        ]] =
                          var1
                    ] EXCEPT
                      ![<<[field35 |-> var2, field36 |-> parameter89]>>] =
                        parameter91
                  ]
                IN
                { <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>> }:
                  FALSE)[
                  1
                ]}:
                  FALSE), 1, var2)))), var1, "default_OF_MODEL", var1
          >>, 1, var2)) EXCEPT
            ![1] = "default_OF_MODEL"
        ][
          var2
        ],
        var1 }:
        FALSE
      THEN 1
      ELSE var2)
        = 1
      THEN var2
      ELSE 1)
    /\ UNCHANGED (<<var0, var1>>)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (LET (*
        @type: (() => Set(MODEL));
      *)
      LocalOp128 ==
        <<>>[
          (LET (*
            @type: ((<<({ field46: Bool, field47: Int, field48: Bool, field49: Str } -> Seq(Int))>>) => MODEL);
          *)
          LocalOp130(parameter129) ==
            [ arg131 \in {} |-> "default_OF_MODEL" ]["model132_OF_MODEL"]
          IN
          LET (*
            @type: (() => Int);
          *)
          LocalOp133 ==
            ((Cardinality({ <<>>[1],
              (LET (*
                @type: (() => (MODEL -> Set(<<MODEL>>)));
              *)
              LocalOp134 ==
                (CASE \E q135 \in { (CHOOSE bound136 \in {<<
                      [field53 |-> {{1}},
                        field54 |-> 1,
                        field55 |-> <<{[ indexedArg137 \in {TRUE} |-> 1 ]}>>], [field53 |->
                          {{2}},
                        field54 |-> 2,
                        field55 |-> <<{[ indexedArg138 \in {FALSE} |-> 2 ]}>>], [field53 |->
                          {{3}},
                        field54 |-> 3,
                        field55 |-> <<{[ indexedArg139 \in {TRUE} |-> 3 ]}>>]
                    >>}:
                      IF { (CHOOSE bound140 \in DOMAIN ((SubSeq((Tail((IF \A q141 \in
                        CHOOSE bound142 \in {{FALSE}}
                          \intersect DOMAIN (CASE FALSE
                              -> [
                                terminalArg143 \in {{TRUE}} |->
                                  [
                                    terminalArg144 \in {TRUE} |->
                                      [field56 |-> "",
                                        field57 |-> "",
                                        field58 |-> <<1, "default_OF_MODEL">>,
                                        field59 |-> {"1"}]
                                  ]
                              ]
                            [] FALSE
                              -> [
                                terminalArg145 \in {{TRUE}} |->
                                  [
                                    terminalArg146 \in {TRUE} |->
                                      [field56 |-> "",
                                        field57 |-> "",
                                        field58 |-> <<1, "default_OF_MODEL">>,
                                        field59 |-> {"1"}]
                                  ]
                              ]):
                          CASE (CASE FALSE -> 1
                              [] FALSE -> 1
                              [] FALSE -> 1
                              [] FALSE -> 1)
                              < [
                                terminalArg147 \in
                                  {[ indexedArg148 \in {1} |-> <<1>> ]} |->
                                  1
                              ][
                                [ terminalArg149 \in {1} |-> <<1>> ]
                              ]
                              -> ~([field60 |-> FALSE] = [field60 |-> FALSE]):
                          q141
                        THEN <<
                          [ indexedArg150 \in {"value1_OF_MODEL"} |-> TRUE ]
                        >>
                        ELSE <<
                          [ indexedArg151 \in {"value1_OF_MODEL"} |-> TRUE ]
                        >>))), 1, 1))[
                          1
                        ]):
                          FALSE),
                        "default_OF_MODEL",
                        "default_OF_MODEL",
                        "default_OF_MODEL" }
                        \subseteq { "value1_OF_MODEL", "value2_OF_MODEL" }
                      THEN FALSE
                      ELSE FALSE)[
                      1
                    ][
                      "field55"
                    ],
                    <<
                      { [ indexedArg152 \in {TRUE} |-> 1 ],
                        [ indexedArg153 \in {FALSE} |-> 2 ],
                        [ indexedArg154 \in {TRUE} |-> 3 ] }
                    >>,
                    <<
                      { [ indexedArg155 \in {TRUE} |-> 1 ],
                        [ indexedArg156 \in {FALSE} |-> 2 ],
                        [ indexedArg157 \in {TRUE} |-> 3 ] }
                    >>,
                    <<
                      { [ indexedArg158 \in {TRUE} |-> 1 ],
                        [ indexedArg159 \in {FALSE} |-> 2 ],
                        [ indexedArg160 \in {TRUE} |-> 3 ] }
                    >>,
                    <<
                      { [ indexedArg161 \in {TRUE} |-> 1 ],
                        [ indexedArg162 \in {FALSE} |-> 2 ],
                        [ indexedArg163 \in {TRUE} |-> 3 ] }
                    >>,
                    <<
                      { [ indexedArg164 \in {TRUE} |-> 1 ],
                        [ indexedArg165 \in {FALSE} |-> 2 ],
                        [ indexedArg166 \in {TRUE} |-> 3 ] }
                    >>,
                    <<
                      { [ indexedArg167 \in {TRUE} |-> 1 ],
                        [ indexedArg168 \in {FALSE} |-> 2 ],
                        [ indexedArg169 \in {TRUE} |-> 3 ] }
                    >> }:
                    FALSE
                    -> <<
                      [
                        terminalArg170 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          [field50 |->
                              [
                                terminalArg171 \in { "1", "2", "3" } |->
                                  "default_OF_MODEL"
                              ],
                            field51 |->
                              [
                                terminalArg172 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  }
                              ],
                            field52 |-> 1]
                      ]
                    >>)[
                  1
                ][
                  "default_OF_MODEL"
                ][
                  "field51"
                ]
              IN
              [
                terminalArg173 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
              ]) })
              % 1)
              + 1)
              + 1
          IN
          1)
        ]
      IN
      { "value1_OF_MODEL", "value2_OF_MODEL" })
    /\ var1 = "default_OF_MODEL"
    /\ var2 = 1
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var1'
          \in <<
            Int, (LET (*
              @type: (({ field72: Set(Str) }) => Set(Seq(Seq(MODEL))));
            *)
            LocalOp175(parameter174) ==
              { (IF (label176 ::
                  (Head((IF Head((Head((LET (*
                    @type: ((MODEL, ((<<{ field73: Str, field74: Int, field75: Int, field76: Int, field77: Int, field78: Int }, Seq(Int)>>, <<Bool>>) => Int)) => MODEL);
                  *)
                  LocalOp179(parameter177, parameter178(_, _)) == var1
                  IN
                  LET (*
                    @type: ((Str, ((({ field79: Bool, field80: Str } -> (MODEL -> Int)), Seq(Bool)) => Int)) => <<Seq((<<Bool>> -> Seq(Bool))), (Set(Bool) -> (Bool -> Int))>>);
                  *)
                  LocalOp182(parameter180, parameter181(_, _)) ==
                    [
                      <<
                        (SubSeq((CASE (CHOOSE bound183 \in UNION (label184 ::
                            { <<{"1"}>>[1],
                              {""},
                              {parameter180},
                              ({"1"} \ {"1"}),
                              {
                                (""):
                                  mapped185 \in
                                    {[field81 |->
                                        [
                                          indexedArg189 \in {"1"} |->
                                            [field82 |-> 1,
                                              field83 |-> 1,
                                              field84 |-> TRUE]
                                        ]]},
                                  mapped186 \in {TRUE},
                                  mapped187 \in {{<<"1">>}},
                                  mapped188 \in {1}
                              },
                              (CASE FALSE -> {"1"}) }):
                            (CASE \E q190 \in { bound183,
                                parameter180,
                                "",
                                bound183,
                                parameter180,
                                "",
                                bound183 }:
                                label191(q190, bound183) :: FALSE
                                -> [field85 |->
                                    CASE FALSE
                                        -> [
                                          terminalArg192 \in { TRUE, FALSE } |->
                                            [
                                              terminalArg193 \in { TRUE, FALSE } |->
                                                parameter180
                                            ]
                                        ],
                                  field86 |->
                                    [
                                      terminalArg194 \in { "1", "2", "3" } |->
                                        FALSE
                                    ][
                                      ""
                                    ]])
                              /= [field87 |->
                                  label195(bound183) ::
                                    [field85 |->
                                        [
                                          terminalArg196 \in { TRUE, FALSE } |->
                                            [
                                              terminalArg197 \in { TRUE, FALSE } |->
                                                bound183
                                            ]
                                        ],
                                      field86 |-> FALSE]][
                                "field87"
                              ])
                            /= (LET (*
                              @type: (() => Seq(Str));
                            *)
                            LocalOp198 ==
                              <<
                                parameter180, parameter180, (Head(<<
                                  <<"1">>, <<"2">>, <<"3">>
                                >>))[
                                  (var2 + 1)
                                ]
                              >>
                            IN
                            (CHOOSE bound199 \in { [
                                indexedArg200 \in {1} |->
                                  <<"1">>
                              ],
                              [ indexedArg201 \in {2} |-> <<"2">> ],
                              [ indexedArg202 \in {3} |-> <<"3">> ] }:
                              ~FALSE)[
                              ((CASE FALSE -> var2)
                                - (LET (*
                                  @type: ((Seq(Int)) => { field88: MODEL, field89: MODEL });
                                *)
                                LocalOp204(parameter203) ==
                                  [field88 |-> var1,
                                    field89 |-> "default_OF_MODEL"]
                                IN
                                1))
                            ])[
                              [
                                <<
                                  { <<1>>, <<2>>, <<3>> }, [
                                    terminalArg205 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      FALSE
                                  ], var2
                                >> EXCEPT
                                  ![1] =
                                    {(LET (*
                                      @type: ((Bool) => { field90: Bool });
                                    *)
                                    LocalOp207(parameter206) ==
                                      [field90 |-> FALSE]
                                    IN
                                    LET (*
                                      @type: ((Seq(Seq(<<Int>>))) => Set(MODEL));
                                    *)
                                    LocalOp209(parameter208) ==
                                      { "value1_OF_MODEL", "value2_OF_MODEL" }
                                    IN
                                    <<1>>)}
                              ][
                                3
                              ]
                            ]
                            -> IF \A q210 \in { var1,
                              var1,
                              (Head(<<"value1_OF_MODEL", "value2_OF_MODEL">>)),
                              [field91 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>][
                                "field91"
                              ][
                                (<<
                                  var2, [field92 |-> var1,
                                    field93 |-> { "1", "2" }]
                                >>[
                                  1
                                ]
                                  + (IF FALSE THEN 1 ELSE var2))
                              ] }:
                              <<<<TRUE>>, <<FALSE>>>>[var2][1]
                                /= (CASE (LET (*
                                    @type: ((Seq(Int)) => { field94: Seq((Int -> MODEL)), field95: (Str -> (Bool -> Str)), field96: Set(<<Int, Int, Bool, Int>>) });
                                  *)
                                  LocalOp212(parameter211) ==
                                    [field94 |->
                                        <<
                                          [
                                            indexedArg213 \in {1} |->
                                              "value1_OF_MODEL"
                                          ], [
                                            indexedArg214 \in {2} |->
                                              "value2_OF_MODEL"
                                          ], [
                                            indexedArg215 \in {3} |->
                                              "value3_OF_MODEL"
                                          ]
                                        >>,
                                      field95 |->
                                        [
                                          terminalArg216 \in { "1", "2", "3" } |->
                                            [
                                              terminalArg217 \in { TRUE, FALSE } |->
                                                parameter180
                                            ]
                                        ],
                                      field96 |->
                                        { <<1, 1, TRUE, 1>>,
                                          <<2, 2, FALSE, 2>>,
                                          <<3, 3, TRUE, 3>> }]
                                  IN
                                  [field94 |->
                                      <<
                                        [
                                          indexedArg218 \in {1} |->
                                            "value1_OF_MODEL"
                                        ], [
                                          indexedArg219 \in {2} |->
                                            "value2_OF_MODEL"
                                        ], [
                                          indexedArg220 \in {3} |->
                                            "value3_OF_MODEL"
                                        ]
                                      >>,
                                    field95 |->
                                      [
                                        terminalArg221 \in { "1", "2", "3" } |->
                                          [
                                            terminalArg222 \in { TRUE, FALSE } |->
                                              ""
                                          ]
                                      ],
                                    field96 |->
                                      { <<1, 1, TRUE, 1>>,
                                        <<2, 2, FALSE, 2>>,
                                        <<3, 3, TRUE, 3>> }])
                                    /= <<
                                      { "1", "2", "3" }, [
                                        terminalArg223 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          parameter180
                                      ], [field94 |->
                                          <<
                                            [
                                              indexedArg224 \in {1} |->
                                                "value1_OF_MODEL"
                                            ], [
                                              indexedArg225 \in {2} |->
                                                "value2_OF_MODEL"
                                            ], [
                                              indexedArg226 \in {3} |->
                                                "value3_OF_MODEL"
                                            ]
                                          >>,
                                        field95 |->
                                          [
                                            terminalArg227 \in { "1", "2", "3" } |->
                                              [
                                                terminalArg228 \in
                                                  { TRUE, FALSE } |->
                                                  ""
                                              ]
                                          ],
                                        field96 |->
                                          { <<1, 1, TRUE, 1>>,
                                            <<2, 2, FALSE, 2>>,
                                            <<3, 3, TRUE, 3>> }], parameter180, var1
                                    >>[
                                      3
                                    ]
                                    -> 1 * var2 <= var2
                                  [] \A q229 \in [
                                    terminalArg230 \in
                                      { <<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>> } |->
                                      { {[
                                          indexedArg231 \in {TRUE} |->
                                            [field97 |-> "value1_OF_MODEL",
                                              field98 |-> "1"]
                                        ]},
                                        {[
                                          indexedArg232 \in {FALSE} |->
                                            [field97 |-> "value2_OF_MODEL",
                                              field98 |-> "2"]
                                        ]},
                                        {[
                                          indexedArg233 \in {TRUE} |->
                                            [field97 |-> "value3_OF_MODEL",
                                              field98 |-> "3"]
                                        ]} }
                                  ][
                                    <<<<"1">>, <<"2">>, <<"3">>>>
                                  ]:
                                    TRUE
                                    -> [field101 |-> FALSE,
                                      field102 |-> FALSE,
                                      field103 |->
                                        [field99 |-> "default_OF_MODEL",
                                          field100 |-> <<1>>],
                                      field104 |-> FALSE][
                                      "field102"
                                    ])
                            THEN <<
                              <<[ indexedArg234 \in {<<TRUE>>} |-> <<TRUE>> ]>>,
                              <<
                                [ indexedArg235 \in {<<FALSE>>} |-> <<FALSE>> ]
                              >>
                            >>
                            ELSE <<
                              <<[ indexedArg236 \in {<<TRUE>>} |-> <<TRUE>> ]>>,
                              <<
                                [ indexedArg237 \in {<<FALSE>>} |-> <<FALSE>> ]
                              >>
                            >>), var2, 1))[
                          var2
                        ], [
                          terminalArg238 \in { {TRUE}, {FALSE} } |->
                            [ terminalArg239 \in { TRUE, FALSE } |-> 1 ]
                        ]
                      >> EXCEPT
                        ![1] =
                          <<
                            [ indexedArg240 \in {<<TRUE>>} |-> <<TRUE>> ], [
                              indexedArg241 \in {<<FALSE>>} |->
                                <<FALSE>>
                            ]
                          >>
                    ]
                  IN
                  <<
                    <<
                      [ indexedArg242 \in {<<TRUE>>} |-> <<TRUE>> ], [
                        indexedArg243 \in {<<FALSE>>} |->
                          <<FALSE>>
                      ]
                    >>, [
                      terminalArg244 \in { {TRUE}, {FALSE} } |->
                        [ terminalArg245 \in { TRUE, FALSE } |-> var2 ]
                    ]
                  >>)[
                    1
                  ]))[
                    <<FALSE>>
                  ])
                    => FALSE
                  THEN [
                    terminalArg246 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<1, 2, 3>>
                  ]
                  ELSE [
                    terminalArg247 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<1, 2, 3>>
                  ])[
                    "default_OF_MODEL"
                  ])))
                  < 1
                THEN [
                  terminalArg248 \in { "1", "2", "3" } |->
                    <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
                ]
                ELSE [
                  terminalArg249 \in { "1", "2", "3" } |->
                    <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
                ])[
                  ""
                ],
                <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>> }
            IN
            <<
              [field61 |-> var0], <<
                [field62 |-> "1",
                  field63 |-> "value1_OF_MODEL",
                  field64 |-> "value1_OF_MODEL",
                  field65 |-> 1,
                  field66 |-> 1,
                  field67 |-> 1,
                  field68 |-> "value1_OF_MODEL",
                  field69 |-> TRUE], [field62 |-> "2",
                  field63 |-> "value2_OF_MODEL",
                  field64 |-> "value2_OF_MODEL",
                  field65 |-> 2,
                  field66 |-> 2,
                  field67 |-> 2,
                  field68 |-> "value2_OF_MODEL",
                  field69 |-> FALSE], [field62 |-> "3",
                  field63 |-> "value3_OF_MODEL",
                  field64 |-> "value3_OF_MODEL",
                  field65 |-> 3,
                  field66 |-> 3,
                  field67 |-> 3,
                  field68 |-> "value3_OF_MODEL",
                  field69 |-> TRUE]
              >>, [field70 |-> [field71 |-> var1]], { "value1_OF_MODEL",
                "value2_OF_MODEL" }
            >>)[
              1
            ]
          >>[
            2
          ][
            "field61"
          ]
        /\ UNCHANGED (<<var0, var2>>)
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  \A q56 \in {
    filtered57 \in
      {({ [
          ((LET (*@type: (() => Seq(Str)); *) LocalOp58 == <<>> IN
          Append((IF FALSE
          THEN Tail((CASE Head((Head((CASE ~((IF IF (CHOOSE bound59 \in {(Head([field10 |->
                    [field7 |-> var2,
                      field8 |-> var1,
                      field9 |->
                        [
                          terminalArg60 \in { TRUE, FALSE } |->
                            <<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>
                        ]]][
                  "field10"
                ][
                  "field9"
                ][
                  <<
                    <<"", "">>, [field15 |-> step], [
                      terminalArg61 \in { <<"1">>, <<"2">>, <<"3">> } |->
                        [field16 |-> 1, field17 |-> FALSE]
                    ], [field11 |-> FALSE,
                      field12 |-> FALSE,
                      field13 |-> FALSE,
                      field14 |-> <<<<"1", "2", "3">>, var2>>], <<
                      <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                    >>
                  >>[
                    4
                  ][
                    "field13"
                  ]
                ][
                  0
                ]))}:
                  step >= <<>>[var2])[
                  1
                ]
                  >= (CASE <<<<1>>, <<2>>, <<3>>>>[var2][
                      ((1 \div var2) ^ <<step>>[1])
                    ]
                      > (CASE [field22 |-> FALSE,
                          field23 |-> FALSE,
                          field24 |->
                            [
                              terminalArg62 \in
                                { [field19 |-> "value1_OF_MODEL",
                                    field20 |-> "1",
                                    field21 |-> "1"],
                                  [field19 |-> "value2_OF_MODEL",
                                    field20 |-> "2",
                                    field21 |-> "2"],
                                  [field19 |-> "value3_OF_MODEL",
                                    field20 |-> "3",
                                    field21 |-> "3"] } |->
                                <<"1", "2", "3">>
                            ]][
                          "field23"
                        ]
                          -> label63 :: <<1, 2, 3>>
                        [] OTHER -> <<<<1>>, <<2>>, <<3>>>>[1])[
                        (step * Cardinality({ TRUE, FALSE }))
                      ]
                      -> [
                        terminalArg64 \in
                          { [ indexedArg65 \in {[field18 |-> TRUE]} |-> TRUE ],
                            [ indexedArg66 \in {[field18 |-> FALSE]} |-> FALSE ]
                          } |->
                          <<<<1, "1">>, <<2, "2">>, <<3, "3">>>>
                      ]
                    [] \E q67 \in { (label68 ::
                        (label69 ::
                          <<
                            <<
                              [ indexedArg70 \in {"value1_OF_MODEL"} |-> TRUE ],
                              "value1_OF_MODEL", {"value1_OF_MODEL"}
                            >>
                          >>)),
                      [
                        <<
                          <<
                            <<
                              [ indexedArg71 \in {"value1_OF_MODEL"} |-> TRUE ],
                              "value1_OF_MODEL", {"value1_OF_MODEL"}
                            >>
                          >>
                        >> EXCEPT
                          ![1] =
                            <<
                              <<
                                [
                                  indexedArg72 \in {"value1_OF_MODEL"} |->
                                    TRUE
                                ], "value1_OF_MODEL", {"value1_OF_MODEL"}
                              >>
                            >>
                      ][
                        1
                      ],
                      (CHOOSE bound73 \in {<<
                        <<
                          [ indexedArg74 \in {"value1_OF_MODEL"} |-> TRUE ], "value1_OF_MODEL",
                          {"value1_OF_MODEL"}
                        >>
                      >>}:
                        <<{{"1"}}, "default_OF_MODEL", FALSE>>[3]),
                      (SubSeq((Head(<<
                        <<
                          <<
                            [ indexedArg75 \in {"value1_OF_MODEL"} |-> TRUE ], "value1_OF_MODEL",
                            {"value1_OF_MODEL"}
                          >>
                        >>
                      >>)), (var2 % step), (1 - var2))),
                      <<>>,
                      (SubSeq(<<
                        <<
                          <<
                            [ indexedArg76 \in {"value1_OF_MODEL"} |-> TRUE ], "value1_OF_MODEL",
                            {"value1_OF_MODEL"}
                          >>
                        >>, FALSE
                      >>[
                        1
                      ], step, 1)) }:
                      FALSE
                      -> [
                        terminalArg77 \in
                          { [ indexedArg78 \in {[field18 |-> TRUE]} |-> TRUE ],
                            [ indexedArg79 \in {[field18 |-> FALSE]} |-> FALSE ]
                          } |->
                          <<<<1, "1">>, <<2, "2">>, <<3, "3">>>>
                      ])[
                    [
                      terminalArg80 \in
                        { [field18 |-> TRUE], [field18 |-> FALSE] } |->
                        FALSE
                    ]
                  ][
                    var2
                  ][
                    1
                  ]
                THEN FALSE
                ELSE FALSE
                THEN [
                  terminalArg81 \in
                    { [field6 |-> 1], [field6 |-> 2], [field6 |-> 3] } |->
                    FALSE
                ]
                ELSE [
                  terminalArg82 \in
                    { [field6 |-> 1], [field6 |-> 2], [field6 |-> 3] } |->
                    FALSE
                ])[
                  [field6 |-> step]
                ])
                -> <<
                  <<<<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>>>>, FALSE,
                  "", FALSE
                >>)[
              1
            ]))[
              1
            ])
              \in var0
              -> [
                terminalArg83 \in { <<1>>, <<2>>, <<3>> } |->
                  <<"1", "2", "3">>
              ])[
            <<1, 2, 3>>
          ])
          ELSE <<"1", "2", "3">>), ""))) EXCEPT
            ![var2] = ""
        ],
        <<"1", "2", "3">>,
        <<"1", "2", "3">>,
        <<"1", "2", "3">>,
        <<"1", "2", "3">>,
        <<"1", "2", "3">>,
        <<"1", "2", "3">> }
        \ { <<"1">>, <<"2">>, <<"3">> })}:
      FALSE
  }:
    FALSE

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
