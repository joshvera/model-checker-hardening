------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
  *)
  var0

VARIABLE
  (*
    @type: { field0: Seq(<<Str, MODEL, Bool>>), field1: Str };
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Str, <<MODEL, Set(MODEL), Set((Str -> Int)), Set(Set(MODEL)), Bool, Int>>) => Set(Str));
*)
Op4(parameter2, parameter3) ==
  { "",
    parameter2,
    (IF [
      (IF [
          (CASE IsFiniteSet({ [
                <<
                  (CASE ~((Head((CHOOSE bound5 \in {<<TRUE>>}:
                      IF (label6(bound5) ::
                        (CHOOSE bound7 \in {(IF FALSE
                          /\ ([ bound5 EXCEPT ![1] = FALSE ]
                            \in {<<TRUE>>} \intersect {<<TRUE>>}
                            => {[
                              terminalArg8 \in {<<1, 1, 1>>} |->
                                [field6 |-> FALSE]
                            ]}
                              \notin {{[
                                indexedArg9 \in {<<1, 1, 1>>} |->
                                  [field6 |-> TRUE]
                              ]}})
                        THEN IF (IF 1 >= 1
                        THEN IF FALSE
                        THEN [ terminalArg10 \in {TRUE} |-> FALSE ]
                        ELSE [ terminalArg11 \in {TRUE} |-> FALSE ]
                        ELSE LET (*@type: (() => Bool); *) LocalOp12 == FALSE IN
                        LET (*
                          @type: (() => (Bool -> Bool));
                        *)
                        LocalOp13 == [ terminalArg14 \in {TRUE} |-> FALSE ]
                        IN
                        LET (*
                          @type: (() => (Bool -> Bool));
                        *)
                        LocalOp15 == [ terminalArg16 \in {TRUE} |-> FALSE ]
                        IN
                        [ terminalArg17 \in {TRUE} |-> FALSE ])[
                          (~(CASE FALSE -> FALSE [] FALSE -> FALSE))
                        ]
                        THEN [
                          (IF <<
                            <<
                              <<
                                1, 1, TRUE, "value1_OF_MODEL", 1, "value1_OF_MODEL",
                                "value1_OF_MODEL"
                              >>
                            >>, FALSE
                          >>[
                            2
                          ]
                          THEN IF FALSE
                          THEN [
                            terminalArg18 \in {"value1_OF_MODEL"} |->
                              FALSE
                          ]
                          ELSE [
                            terminalArg19 \in {"value1_OF_MODEL"} |->
                              FALSE
                          ]
                          ELSE <<
                            [ terminalArg20 \in {"value1_OF_MODEL"} |-> FALSE ],
                            ""
                          >>[
                            1
                          ]) EXCEPT
                            ![[
                              [field7 |-> "default_OF_MODEL",
                                field8 |->
                                  [
                                    terminalArg21 \in {<<"value1_OF_MODEL">>} |->
                                      <<"default_OF_MODEL">>
                                  ]] EXCEPT
                                !["field8"] =
                                  [
                                    terminalArg22 \in {<<"value1_OF_MODEL">>} |->
                                      <<"default_OF_MODEL">>
                                  ]
                            ][
                              "field7"
                            ]] =
                              (LET (*
                                @type: (() => Seq(Seq(Seq(Bool))));
                              *)
                              LocalOp23 == <<<<<<TRUE>>>>>>
                              IN
                              <<FALSE>>)
                                \in {<<FALSE>>}
                        ]
                        ELSE [field9 |-> <<"1">>,
                          field10 |->
                            [ terminalArg24 \in {"value1_OF_MODEL"} |-> FALSE ]][
                          "field10"
                        ]
                        ELSE [ terminalArg25 \in {"value1_OF_MODEL"} |-> FALSE ])}:
                          FALSE))[
                        "default_OF_MODEL"
                      ]
                      THEN FALSE
                      ELSE FALSE))
                      => FALSE)
                      => FALSE)
                      -> "default_OF_MODEL")
                >> EXCEPT
                  ![1] = "default_OF_MODEL"
              ],
              <<"value1_OF_MODEL">>,
              <<"value1_OF_MODEL">>,
              <<"value1_OF_MODEL">>,
              <<"value1_OF_MODEL">>,
              <<"value1_OF_MODEL">>,
              <<"value1_OF_MODEL">> })
              -> [field5 |-> FALSE]) EXCEPT
            !["field5"] = FALSE
        ][
          "field5"
        ]
      THEN [
        terminalArg26 \in
          { <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>> } |->
          [field2 |-> <<<<TRUE, FALSE>>>>,
            field3 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
            field4 |-> FALSE]
      ]
      ELSE [
        terminalArg27 \in
          { <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>> } |->
          [field2 |-> <<<<TRUE, FALSE>>>>,
            field3 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
            field4 |-> FALSE]
      ]) EXCEPT
        ![<<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>] =
          [field2 |-> <<<<TRUE, FALSE>>>>,
            field3 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
            field4 |-> FALSE]
    ][
      <<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>
    ][
      "field4"
    ]
    THEN <<<<parameter2>>>>
    ELSE <<<<"">>>>)[
      1
    ][
      1
    ],
    parameter2,
    "",
    parameter2 }

(*
  @type: (((Bool -> Bool), Seq(Seq(Int))) => Bool);
*)
Act30(actionArg28, actionArg29) ==
  var0'
    = ((CHOOSE bound31 \in { var1["field1"],
      "6D",
      (IF var0
      THEN (CASE 2
          < (IF {}
            \subseteq { (SubSeq((SubSeq((Head([
                (CASE LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp32 ==
                    (CASE var0 -> var0
                      [] OTHER
                        -> IF var0
                        THEN var0
                          /\ (CHOOSE bound33 \in {(LET (*
                            @type: ((Str, <<Str, Seq(Set(Str)), Str>>, Str) => <<Set(<<Str, Int, Int, MODEL, MODEL>>), Set(Int)>>);
                          *)
                          LocalOp37(parameter34, parameter35, parameter36) ==
                            <<
                              {(LET (*
                                @type: (((Set(Set(Bool)) -> Seq(Set(MODEL))), MODEL) => { field12: Seq(<<Bool, Str, Int, Bool>>) });
                              *)
                              LocalOp40(parameter38, parameter39) ==
                                [field12 |-> <<<<TRUE, "1", 1, TRUE>>>>]
                              IN
                              LET (*
                                @type: (() => <<<<Str, Int, Int, MODEL, MODEL>>, MODEL, Set((Bool -> MODEL))>>);
                              *)
                              LocalOp41 ==
                                <<
                                  <<
                                    parameter36, 1, 1, "default_OF_MODEL", "default_OF_MODEL"
                                  >>, "default_OF_MODEL", {[
                                    indexedArg42 \in {TRUE} |->
                                      "value1_OF_MODEL"
                                  ]}
                                >>
                              IN
                              <<
                                <<
                                  "", 1, 1, "default_OF_MODEL", "default_OF_MODEL"
                                >>, "default_OF_MODEL", {[
                                  indexedArg43 \in {TRUE} |->
                                    "value1_OF_MODEL"
                                ]}
                              >>)[
                                1
                              ]}, {(Head((Tail(<<1>>))))}
                            >>
                          IN
                          LET (*
                            @type: (() => Bool);
                          *)
                          LocalOp44 ==
                            [
                              terminalArg45 \in
                                {[
                                  indexedArg46 \in
                                    {[
                                      indexedArg47 \in {{TRUE}} |->
                                        {"value1_OF_MODEL"}
                                    ]} |->
                                    "value1_OF_MODEL"
                                ]} |->
                                var0
                            ][
                              (CHOOSE bound48 \in {[
                                terminalArg49 \in
                                  {[
                                    indexedArg50 \in {{TRUE}} |->
                                      {"value1_OF_MODEL"}
                                  ]} |->
                                  "default_OF_MODEL"
                              ]}
                                \intersect {[
                                  terminalArg51 \in
                                    {[
                                      indexedArg52 \in {{TRUE}} |->
                                        {"value1_OF_MODEL"}
                                    ]} |->
                                    "default_OF_MODEL"
                                ]}:
                                \A q53 \in Op4("", <<
                                  "default_OF_MODEL", {"value1_OF_MODEL"}, {[
                                    indexedArg54 \in {"1"} |->
                                      1
                                  ]}, {{"value1_OF_MODEL"}}, FALSE, 1
                                >>):
                                  IF var0 THEN FALSE ELSE var0)
                            ]
                          IN
                          var0)}:
                            Head(<<(~var0)>>))
                          /\ (\E q55 \in {(Head((IF label56 :: var0
                          THEN [field16 |->
                              [field13 |-> "default_OF_MODEL",
                                field14 |-> <<<<<<{TRUE}>>>>>>,
                                field15 |-> <<"default_OF_MODEL", {"1"}, <<1>>>>]][
                            "field16"
                          ][
                            "field14"
                          ]
                          ELSE label57 :: (label58 :: <<<<<<{TRUE}>>>>>>))))}
                            \ {[
                              [
                                terminalArg59 \in
                                  {[field25 |-> {"1"},
                                    field26 |-> "1",
                                    field27 |-> 1,
                                    field28 |-> 1]} |->
                                  [field19 |-> FALSE,
                                    field20 |->
                                      [
                                        terminalArg60 \in
                                          {[
                                            indexedArg61 \in {"value1_OF_MODEL"} |->
                                              1
                                          ]} |->
                                          1
                                      ],
                                    field21 |-> 1,
                                    field22 |-> 1,
                                    field23 |->
                                      [field17 |-> <<<<{TRUE}>>>>,
                                        field18 |-> 1],
                                    field24 |-> 1]
                              ] EXCEPT
                                ![[field25 |-> {"1"},
                                  field26 |-> "",
                                  field27 |-> 1,
                                  field28 |-> 1]] =
                                  [field19 |-> var0,
                                    field20 |->
                                      [
                                        terminalArg62 \in
                                          {[
                                            indexedArg63 \in {"value1_OF_MODEL"} |->
                                              1
                                          ]} |->
                                          1
                                      ],
                                    field21 |-> 1,
                                    field22 |-> 1,
                                    field23 |->
                                      [field17 |-> <<<<{TRUE}>>>>,
                                        field18 |-> 1],
                                    field24 |-> 1]
                            ][
                              (CASE FALSE
                                  -> [field25 |-> {"1"},
                                    field26 |-> "",
                                    field27 |-> 1,
                                    field28 |-> 1])
                            ][
                              "field23"
                            ][
                              "field17"
                            ]}:
                            var0)
                        ELSE CASE (label64 ::
                            (LET (*
                              @type: ((MODEL) => { field37: Str, field38: MODEL });
                            *)
                            LocalOp66(parameter65) ==
                              [field37 |-> "", field38 |-> parameter65]
                            IN
                            [field29 |->
                                [field30 |-> {"value1_OF_MODEL"},
                                  field31 |-> <<"value1_OF_MODEL">>,
                                  field32 |-> "",
                                  field33 |-> <<1>>,
                                  field34 |-> {1}],
                              field35 |->
                                [ terminalArg67 \in {<<"1">>} |-> {"1"} ],
                              field36 |-> <<"1">>]))
                            \in {[field29 |->
                                [field30 |-> {"value1_OF_MODEL"},
                                  field31 |-> <<"value1_OF_MODEL">>,
                                  field32 |-> "1",
                                  field33 |-> <<1>>,
                                  field34 |-> {1}],
                              field35 |->
                                [ indexedArg68 \in {<<"1">>} |-> {"1"} ],
                              field36 |-> <<"1">>]}
                            -> var0)
                      <=> FALSE
                  IN
                  var0
                    -> <<
                      [
                        indexedArg69 \in
                          {{[ indexedArg70 \in {{"1"}} |-> [field11 |-> 1] ]}} |->
                          <<<<"1">>>>
                      ]
                    >>)[
                  1
                ] EXCEPT
                  ![{[ indexedArg71 \in {{"1"}} |-> [field11 |-> 1] ]}] =
                    <<<<"1">>>>
              ][
                {[ indexedArg72 \in {{"1"}} |-> [field11 |-> 1] ]}
              ])), 1, 1)), 1, 1)),
              <<"1">>,
              <<"1">>,
              <<"1">>,
              <<"1">>,
              <<"1">>,
              <<"1">> }
          THEN 1
          ELSE 1)
          -> [
            terminalArg73 \in { 1, 2, 3 } |->
              <<"", "default_OF_MODEL", FALSE>>
          ])[
        1
      ]
      ELSE <<"", "default_OF_MODEL", var0>>)[
        1
      ],
      "",
      "" }:
      FALSE)
      = ""
      <=> var0)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { (CHOOSE bound74 \in label75 ::
          (DOMAIN ([
            arg76 \in
              UNION ({ (DOMAIN ([
                  terminalArg77 \in { TRUE, FALSE } |->
                    [
                      terminalArg78 \in
                        { [field39 |->
                              <<"1", "value1_OF_MODEL", "value1_OF_MODEL">>,
                            field40 |-> [ indexedArg79 \in {TRUE} |-> 1 ],
                            field41 |-> "1"],
                          [field39 |->
                              <<"2", "value2_OF_MODEL", "value2_OF_MODEL">>,
                            field40 |-> [ indexedArg80 \in {FALSE} |-> 2 ],
                            field41 |-> "2"],
                          [field39 |->
                              <<"3", "value3_OF_MODEL", "value3_OF_MODEL">>,
                            field40 |-> [ indexedArg81 \in {TRUE} |-> 3 ],
                            field41 |-> "3"] } |->
                        [field42 |-> {"value1_OF_MODEL"}]
                    ]
                ])),
                [field43 |-> <<{ TRUE, FALSE }>>]["field43"][1] }) |->
              [
                arg82 \in
                  {
                    filtered83 \in
                      { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }:
                      <<>>
                        /= (Head((label84(filtered83, arg76) ::
                          <<
                            [field44 |->
                                <<
                                  [
                                    indexedArg85 \in
                                      {[ indexedArg86 \in {1} |-> "1" ]} |->
                                      <<
                                        [
                                          indexedArg87 \in
                                            {[ indexedArg88 \in {1} |-> 1 ]} |->
                                            "value1_OF_MODEL"
                                        ]
                                      >>
                                  ], [
                                    indexedArg89 \in
                                      {[ indexedArg90 \in {2} |-> "2" ]} |->
                                      <<
                                        [
                                          indexedArg91 \in
                                            {[ indexedArg92 \in {2} |-> 2 ]} |->
                                            "value2_OF_MODEL"
                                        ]
                                      >>
                                  ], [
                                    indexedArg93 \in
                                      {[ indexedArg94 \in {3} |-> "3" ]} |->
                                      <<
                                        [
                                          indexedArg95 \in
                                            {[ indexedArg96 \in {3} |-> 3 ]} |->
                                            "value3_OF_MODEL"
                                        ]
                                      >>
                                  ]
                                >>]
                          >>[
                            1
                          ])[
                          "field44"
                        ]))[
                          [
                            (IF (1
                              < Head((SubSeq((Tail((Head(<<<<1>>, <<2>>, <<3>>>>)))),
                              ((CASE SubSeq((CASE arg76
                                    -> CASE (CASE <<
                                          "model97_OF_MODEL", { (label98(filtered83,
                                            arg76) ::
                                              "default_OF_MODEL"),
                                            (CHOOSE bound99 \in (CHOOSE bound100 \in
                                            { [field45 |-> {"value1_OF_MODEL"}],
                                              [field45 |-> {"value2_OF_MODEL"}] }:
                                              arg76)[
                                              "field45"
                                            ]:
                                              arg76 => arg76),
                                            (IF arg76
                                            THEN (Head((IF FALSE
                                            THEN <<
                                              <<
                                                "value1_OF_MODEL", {"value1_OF_MODEL"},
                                                {[
                                                  indexedArg101 \in {"1"} |->
                                                    1
                                                ]}, {{"value1_OF_MODEL"}}, TRUE,
                                                1
                                              >>, <<
                                                "value2_OF_MODEL", {"value2_OF_MODEL"},
                                                {[
                                                  indexedArg102 \in {"2"} |->
                                                    2
                                                ]}, {{"value2_OF_MODEL"}}, FALSE,
                                                2
                                              >>, <<
                                                "value3_OF_MODEL", {"value3_OF_MODEL"},
                                                {[
                                                  indexedArg103 \in {"3"} |->
                                                    3
                                                ]}, {{"value3_OF_MODEL"}}, TRUE,
                                                3
                                              >>
                                            >>
                                            ELSE <<
                                              <<
                                                "value1_OF_MODEL", {"value1_OF_MODEL"},
                                                {[
                                                  indexedArg104 \in {"1"} |->
                                                    1
                                                ]}, {{"value1_OF_MODEL"}}, TRUE,
                                                1
                                              >>, <<
                                                "value2_OF_MODEL", {"value2_OF_MODEL"},
                                                {[
                                                  indexedArg105 \in {"2"} |->
                                                    2
                                                ]}, {{"value2_OF_MODEL"}}, FALSE,
                                                2
                                              >>, <<
                                                "value3_OF_MODEL", {"value3_OF_MODEL"},
                                                {[
                                                  indexedArg106 \in {"3"} |->
                                                    3
                                                ]}, {{"value3_OF_MODEL"}}, TRUE,
                                                3
                                              >>
                                            >>)))[
                                              1
                                            ]
                                            ELSE CHOOSE bound107 \in { <<
                                                "default_OF_MODEL", "default_OF_MODEL",
                                                1, <<<<TRUE, TRUE>>>>
                                              >>[
                                                1
                                              ],
                                              <<
                                                "default_OF_MODEL", {"value1_OF_MODEL"},
                                                {[
                                                  indexedArg108 \in {"1"} |->
                                                    1
                                                ]}, {{"value1_OF_MODEL"}}, arg76,
                                                1
                                              >>[
                                                1
                                              ],
                                              [field46 |-> "default_OF_MODEL"][
                                                "field46"
                                              ],
                                              [
                                                terminalArg109 \in
                                                  {[field47 |->
                                                      [
                                                        indexedArg110 \in {1} |->
                                                          "value1_OF_MODEL"
                                                      ],
                                                    field48 |->
                                                      <<1, TRUE, <<TRUE>>>>,
                                                    field49 |->
                                                      {"value1_OF_MODEL"}]} |->
                                                  "default_OF_MODEL"
                                              ][
                                                [field47 |->
                                                    [
                                                      terminalArg111 \in {1} |->
                                                        "default_OF_MODEL"
                                                    ],
                                                  field48 |->
                                                    <<1, FALSE, <<arg76>>>>,
                                                  field49 |->
                                                    {"value1_OF_MODEL"}]
                                              ] }:
                                              ~arg76),
                                            (IF arg76
                                              => (CHOOSE bound112 \in label113(filtered83,
                                              arg76) ::
                                                { TRUE, FALSE }:
                                                arg76
                                                  /\ FALSE
                                                  /\ bound112
                                                  /\ arg76
                                                  /\ FALSE)
                                            THEN "model114_OF_MODEL"
                                            ELSE LET (*
                                              @type: (() => Bool);
                                            *)
                                            LocalOp115 == 1 <= 1
                                            IN
                                            "default_OF_MODEL"),
                                            "default_OF_MODEL" }, { [
                                              indexedArg116 \in {"1"} |->
                                                1
                                            ],
                                            [ indexedArg117 \in {"2"} |-> 2 ],
                                            [ indexedArg118 \in {"3"} |-> 3 ] },
                                          { {"value1_OF_MODEL"},
                                            {"value2_OF_MODEL"} }, arg76, 1
                                        >>[
                                          6
                                        ]
                                          < 1
                                          -> <<1, 2, 3>>)[
                                        1
                                      ]
                                        < 1
                                        -> <<TRUE, FALSE>>), 1, 1)
                                  = <<TRUE, FALSE>>
                                  -> 1)
                                % 1), 1))))
                              /= FALSE
                            THEN [ terminalArg119 \in { 1, 2, 3 } |-> "" ]
                            ELSE [ terminalArg120 \in { 1, 2, 3 } |-> "" ]) EXCEPT
                              ![1] = ""
                          ]
                        ]
                  } |->
                  arg82
              ]
          ])):
          bound74),
        FALSE,
        FALSE }
    /\ var1
      = [field0 |->
          <<
            <<"1", "value1_OF_MODEL", TRUE>>, <<"2", "value2_OF_MODEL", FALSE>>,
            <<"3", "value3_OF_MODEL", TRUE>>
          >>,
        field1 |-> ""]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam121 \in DOMAIN ([
        [ terminalArg248 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ] EXCEPT
          ![(CASE var0
              -> <<
                (label122 ::
                  (Head((IF [field50 |-> "model123_OF_MODEL",
                    field51 |->
                      LET (*
                        @type: (() => Seq(Int));
                      *)
                      LocalOp124 == <<1, 2, 3>>
                      IN
                      Tail((CASE Head((label125 ::
                          [field53 |->
                              [
                                terminalArg126 \in
                                  { {{<<"value1_OF_MODEL">>}},
                                    {{<<"value2_OF_MODEL">>}} } |->
                                  <<TRUE, FALSE>>
                              ]][
                            "field53"
                          ])[
                          ({(CASE (CASE (LET (*
                                @type: ((<<{ field54: MODEL }, Int>>) => Bool);
                              *)
                              LocalOp128(parameter127) ==
                                {"model129_OF_MODEL"}
                                    \notin UNION {{{ "value1_OF_MODEL",
                                      "value2_OF_MODEL" }}}
                                  \/ Head(<<
                                    (IsFiniteSet({ "default_OF_MODEL",
                                      "default_OF_MODEL",
                                      "default_OF_MODEL",
                                      "default_OF_MODEL" })), ([field55 |-> 1][
                                      "field55"
                                    ]
                                      <= [field56 |-> 1]["field56"]), (CHOOSE bound130 \in
                                    { <<TRUE>>, <<FALSE>> }:
                                      FALSE)[
                                      (1 \div 1)
                                    ], (Head(<<"1", "2", "3">>)
                                      /= (label131 :: ""))
                                  >>)
                              IN
                              LET (*
                                @type: ((MODEL, Str, { field57: MODEL }) => Bool);
                              *)
                              LocalOp135(parameter132, parameter133, parameter134) ==
                                CASE CASE Head((Append(<<{"1"}, {"2"}, {"3"}>>, {
                                    "1",
                                      "2",
                                      "3" })))
                                      \subseteq Head((IF var0
                                      THEN <<{"1"}, {"2"}, {"3"}>>
                                      ELSE <<{"1"}, {"2"}, {"3"}>>))
                                      -> (label136 ::
                                        (IF FALSE
                                        THEN [field58 |->
                                            [field59 |->
                                                <<
                                                  1, 1, var0, FALSE, 1, "default_OF_MODEL"
                                                >>]]
                                        ELSE [field58 |->
                                            [field59 |->
                                                <<
                                                  1, 1, var0, FALSE, 1, parameter132
                                                >>]]))
                                        \in <<
                                          <<
                                            {[field58 |->
                                                [field59 |->
                                                    <<
                                                      1, 1, TRUE, TRUE, 1, "value1_OF_MODEL"
                                                    >>]]}, {[field58 |->
                                                [field59 |->
                                                    <<
                                                      2, 2, FALSE, FALSE, 2, "value2_OF_MODEL"
                                                    >>]]}, {[field58 |->
                                                [field59 |->
                                                    <<
                                                      3, 3, TRUE, TRUE, 3, "value3_OF_MODEL"
                                                    >>]]}
                                          >>
                                        >>[
                                          1
                                        ][
                                          (1 ^ 1)
                                        ]
                                    [] (label137 :: (label138 :: var0)) -> var0
                                    [] OTHER -> var0
                                    -> var0
                                  [] OTHER
                                    -> (label139 ::
                                      (Head(<<
                                        [field60 |->
                                            [
                                              indexedArg140 \in
                                                {[
                                                  indexedArg141 \in
                                                    {{"value1_OF_MODEL"}} |->
                                                    {"1"}
                                                ]} |->
                                                "value1_OF_MODEL"
                                            ],
                                          field61 |-> TRUE], [field60 |->
                                            [
                                              indexedArg142 \in
                                                {[
                                                  indexedArg143 \in
                                                    {{"value2_OF_MODEL"}} |->
                                                    {"2"}
                                                ]} |->
                                                "value2_OF_MODEL"
                                            ],
                                          field61 |-> FALSE], [field60 |->
                                            [
                                              indexedArg144 \in
                                                {[
                                                  indexedArg145 \in
                                                    {{"value3_OF_MODEL"}} |->
                                                    {"3"}
                                                ]} |->
                                                "value3_OF_MODEL"
                                            ],
                                          field61 |-> TRUE]
                                      >>)))[
                                      "field60"
                                    ]
                                      \notin { [
                                          terminalArg146 \in
                                            { [
                                                indexedArg147 \in
                                                  {{"value1_OF_MODEL"}} |->
                                                  {"1"}
                                              ],
                                              [
                                                indexedArg148 \in
                                                  {{"value2_OF_MODEL"}} |->
                                                  {"2"}
                                              ],
                                              [
                                                indexedArg149 \in
                                                  {{"value3_OF_MODEL"}} |->
                                                  {"3"}
                                              ] } |->
                                            "default_OF_MODEL"
                                        ],
                                        (CASE [field62 |-> <<1, 2, 3>>,
                                            field63 |-> FALSE,
                                            field64 |-> var0][
                                            "field64"
                                          ]
                                            -> [field65 |->
                                                [
                                                  terminalArg150 \in
                                                    { [
                                                        indexedArg151 \in
                                                          {{"value1_OF_MODEL"}} |->
                                                          {"1"}
                                                      ],
                                                      [
                                                        indexedArg152 \in
                                                          {{"value2_OF_MODEL"}} |->
                                                          {"2"}
                                                      ],
                                                      [
                                                        indexedArg153 \in
                                                          {{"value3_OF_MODEL"}} |->
                                                          {"3"}
                                                      ] } |->
                                                    parameter132
                                                ],
                                              field66 |->
                                                { <<1>>, <<2>>, <<3>> },
                                              field67 |-> FALSE][
                                              "field65"
                                            ]
                                          [] var0
                                            -> Head(<<
                                              [
                                                indexedArg154 \in
                                                  {[
                                                    indexedArg155 \in
                                                      {{"value1_OF_MODEL"}} |->
                                                      {"1"}
                                                  ]} |->
                                                  "value1_OF_MODEL"
                                              ], [
                                                indexedArg156 \in
                                                  {[
                                                    indexedArg157 \in
                                                      {{"value2_OF_MODEL"}} |->
                                                      {"2"}
                                                  ]} |->
                                                  "value2_OF_MODEL"
                                              ], [
                                                indexedArg158 \in
                                                  {[
                                                    indexedArg159 \in
                                                      {{"value3_OF_MODEL"}} |->
                                                      {"3"}
                                                  ]} |->
                                                  "value3_OF_MODEL"
                                              ]
                                            >>)
                                          [] OTHER
                                            -> [
                                              terminalArg160 \in
                                                { [
                                                    indexedArg161 \in
                                                      {{"value1_OF_MODEL"}} |->
                                                      {"1"}
                                                  ],
                                                  [
                                                    indexedArg162 \in
                                                      {{"value2_OF_MODEL"}} |->
                                                      {"2"}
                                                  ],
                                                  [
                                                    indexedArg163 \in
                                                      {{"value3_OF_MODEL"}} |->
                                                      {"3"}
                                                  ] } |->
                                                "default_OF_MODEL"
                                            ]),
                                        (CHOOSE bound164 \in {}:
                                          IF var0 THEN FALSE ELSE var0),
                                        (Head((CHOOSE bound165 \in { <<
                                            [
                                              indexedArg166 \in
                                                {[
                                                  indexedArg167 \in
                                                    {{"value1_OF_MODEL"}} |->
                                                    {"1"}
                                                ]} |->
                                                "value1_OF_MODEL"
                                            ]
                                          >>,
                                          <<
                                            [
                                              indexedArg168 \in
                                                {[
                                                  indexedArg169 \in
                                                    {{"value2_OF_MODEL"}} |->
                                                    {"2"}
                                                ]} |->
                                                "value2_OF_MODEL"
                                            ]
                                          >>,
                                          <<
                                            [
                                              indexedArg170 \in
                                                {[
                                                  indexedArg171 \in
                                                    {{"value3_OF_MODEL"}} |->
                                                    {"3"}
                                                ]} |->
                                                "value3_OF_MODEL"
                                            ]
                                          >> }:
                                          FALSE))),
                                        (CHOOSE bound172 \in UNION ({ {[
                                            indexedArg173 \in
                                              {[
                                                indexedArg174 \in
                                                  {{"value1_OF_MODEL"}} |->
                                                  {"1"}
                                              ]} |->
                                              "value1_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg175 \in
                                              {[
                                                indexedArg176 \in
                                                  {{"value2_OF_MODEL"}} |->
                                                  {"2"}
                                              ]} |->
                                              "value2_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg177 \in
                                              {[
                                                indexedArg178 \in
                                                  {{"value3_OF_MODEL"}} |->
                                                  {"3"}
                                              ]} |->
                                              "value3_OF_MODEL"
                                          ]} }):
                                          \A q179 \in { {1}, {2}, {3} }: var0),
                                        [ arg180 \in {} |-> parameter132 ] }
                              IN
                              var0 => var0)
                                => var0
                                -> [
                                  <<
                                    [
                                      terminalArg181 \in
                                        { <<"value1_OF_MODEL">>,
                                          <<"value2_OF_MODEL">> } |->
                                        { TRUE, FALSE }
                                    ], <<
                                      [
                                        terminalArg182 \in
                                          { [
                                              indexedArg183 \in
                                                {[
                                                  indexedArg184 \in
                                                    {"value1_OF_MODEL"} |->
                                                    <<"value1_OF_MODEL">>
                                                ]} |->
                                                <<<<1>>>>
                                            ],
                                            [
                                              indexedArg185 \in
                                                {[
                                                  indexedArg186 \in
                                                    {"value2_OF_MODEL"} |->
                                                    <<"value2_OF_MODEL">>
                                                ]} |->
                                                <<<<2>>>>
                                            ],
                                            [
                                              indexedArg187 \in
                                                {[
                                                  indexedArg188 \in
                                                    {"value3_OF_MODEL"} |->
                                                    <<"value3_OF_MODEL">>
                                                ]} |->
                                                <<<<3>>>>
                                            ] } |->
                                          1
                                      ]
                                    >>
                                  >> EXCEPT
                                    ![2] =
                                      (CASE FALSE
                                          -> <<
                                            [
                                              indexedArg189 \in
                                                {[field68 |-> {"1"}]} |->
                                                <<
                                                  [
                                                    indexedArg190 \in
                                                      {[
                                                        indexedArg191 \in
                                                          {[
                                                            indexedArg192 \in
                                                              {"value1_OF_MODEL"} |->
                                                              <<
                                                                "value1_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<1>>>>
                                                      ]} |->
                                                      1
                                                  ]
                                                >>
                                            ], [
                                              indexedArg193 \in
                                                {[field68 |-> {"2"}]} |->
                                                <<
                                                  [
                                                    indexedArg194 \in
                                                      {[
                                                        indexedArg195 \in
                                                          {[
                                                            indexedArg196 \in
                                                              {"value2_OF_MODEL"} |->
                                                              <<
                                                                "value2_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<2>>>>
                                                      ]} |->
                                                      2
                                                  ]
                                                >>
                                            ], [
                                              indexedArg197 \in
                                                {[field68 |-> {"3"}]} |->
                                                <<
                                                  [
                                                    indexedArg198 \in
                                                      {[
                                                        indexedArg199 \in
                                                          {[
                                                            indexedArg200 \in
                                                              {"value3_OF_MODEL"} |->
                                                              <<
                                                                "value3_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<3>>>>
                                                      ]} |->
                                                      3
                                                  ]
                                                >>
                                            ]
                                          >>
                                        [] var0
                                          -> <<
                                            [
                                              indexedArg201 \in
                                                {[field68 |-> {"1"}]} |->
                                                <<
                                                  [
                                                    indexedArg202 \in
                                                      {[
                                                        indexedArg203 \in
                                                          {[
                                                            indexedArg204 \in
                                                              {"value1_OF_MODEL"} |->
                                                              <<
                                                                "value1_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<1>>>>
                                                      ]} |->
                                                      1
                                                  ]
                                                >>
                                            ], [
                                              indexedArg205 \in
                                                {[field68 |-> {"2"}]} |->
                                                <<
                                                  [
                                                    indexedArg206 \in
                                                      {[
                                                        indexedArg207 \in
                                                          {[
                                                            indexedArg208 \in
                                                              {"value2_OF_MODEL"} |->
                                                              <<
                                                                "value2_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<2>>>>
                                                      ]} |->
                                                      2
                                                  ]
                                                >>
                                            ], [
                                              indexedArg209 \in
                                                {[field68 |-> {"3"}]} |->
                                                <<
                                                  [
                                                    indexedArg210 \in
                                                      {[
                                                        indexedArg211 \in
                                                          {[
                                                            indexedArg212 \in
                                                              {"value3_OF_MODEL"} |->
                                                              <<
                                                                "value3_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<3>>>>
                                                      ]} |->
                                                      3
                                                  ]
                                                >>
                                            ]
                                          >>
                                        [] OTHER
                                          -> <<
                                            [
                                              indexedArg213 \in
                                                {[field68 |-> {"1"}]} |->
                                                <<
                                                  [
                                                    indexedArg214 \in
                                                      {[
                                                        indexedArg215 \in
                                                          {[
                                                            indexedArg216 \in
                                                              {"value1_OF_MODEL"} |->
                                                              <<
                                                                "value1_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<1>>>>
                                                      ]} |->
                                                      1
                                                  ]
                                                >>
                                            ], [
                                              indexedArg217 \in
                                                {[field68 |-> {"2"}]} |->
                                                <<
                                                  [
                                                    indexedArg218 \in
                                                      {[
                                                        indexedArg219 \in
                                                          {[
                                                            indexedArg220 \in
                                                              {"value2_OF_MODEL"} |->
                                                              <<
                                                                "value2_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<2>>>>
                                                      ]} |->
                                                      2
                                                  ]
                                                >>
                                            ], [
                                              indexedArg221 \in
                                                {[field68 |-> {"3"}]} |->
                                                <<
                                                  [
                                                    indexedArg222 \in
                                                      {[
                                                        indexedArg223 \in
                                                          {[
                                                            indexedArg224 \in
                                                              {"value3_OF_MODEL"} |->
                                                              <<
                                                                "value3_OF_MODEL"
                                                              >>
                                                          ]} |->
                                                          <<<<3>>>>
                                                      ]} |->
                                                      3
                                                  ]
                                                >>
                                            ]
                                          >>)[
                                        (CASE FALSE -> 1
                                          [] var0 -> 1
                                          [] FALSE -> 1)
                                      ][
                                        (IF IF var0 THEN FALSE ELSE var0
                                        THEN [field68 |-> { "1", "2", "3" }]
                                        ELSE CHOOSE bound225 \in { [field68 |->
                                              {"1"}],
                                          [field68 |-> {"2"}],
                                          [field68 |-> {"3"}] }:
                                          FALSE)
                                      ]
                                ][
                                  2
                                ][
                                  1
                                ][
                                  (CASE var0
                                      -> (label226 ::
                                        [
                                          (CASE var0
                                              -> <<
                                                { <<"1">>, <<"2">>, <<"3">> }, <<
                                                  <<"value1_OF_MODEL">>, <<
                                                    "value2_OF_MODEL"
                                                  >>
                                                >>, <<"default_OF_MODEL">>, FALSE,
                                                <<
                                                  "default_OF_MODEL", [
                                                    terminalArg227 \in
                                                      { [
                                                          indexedArg228 \in
                                                            {"value1_OF_MODEL"} |->
                                                            <<
                                                              "value1_OF_MODEL"
                                                            >>
                                                        ],
                                                        [
                                                          indexedArg229 \in
                                                            {"value2_OF_MODEL"} |->
                                                            <<
                                                              "value2_OF_MODEL"
                                                            >>
                                                        ] } |->
                                                      <<<<1>>, <<2>>, <<3>>>>
                                                  ]
                                                >>
                                              >>) EXCEPT
                                            ![5] =
                                              <<
                                                <<
                                                  "value1_OF_MODEL", [
                                                    indexedArg230 \in
                                                      {[
                                                        indexedArg231 \in
                                                          {"value1_OF_MODEL"} |->
                                                          <<"value1_OF_MODEL">>
                                                      ]} |->
                                                      <<<<1>>>>
                                                  ]
                                                >>, <<
                                                  "value2_OF_MODEL", [
                                                    indexedArg232 \in
                                                      {[
                                                        indexedArg233 \in
                                                          {"value2_OF_MODEL"} |->
                                                          <<"value2_OF_MODEL">>
                                                      ]} |->
                                                      <<<<2>>>>
                                                  ]
                                                >>, <<
                                                  "value3_OF_MODEL", [
                                                    indexedArg234 \in
                                                      {[
                                                        indexedArg235 \in
                                                          {"value3_OF_MODEL"} |->
                                                          <<"value3_OF_MODEL">>
                                                      ]} |->
                                                      <<<<3>>>>
                                                  ]
                                                >>
                                              >>[
                                                1
                                              ]
                                        ])[
                                        5
                                      ][
                                        2
                                      ]
                                    [] OTHER
                                      -> IF (label236 ::
                                        (label237 ::
                                          [
                                            [
                                              terminalArg238 \in
                                                { [field69 |-> TRUE],
                                                  [field69 |-> FALSE] } |->
                                                var0
                                            ] EXCEPT
                                              ![[field69 |-> var0]] = FALSE
                                          ]))[
                                        (IF var0
                                        THEN <<
                                          { [ indexedArg239 \in {TRUE} |-> 1 ],
                                            [ indexedArg240 \in {FALSE} |-> 2 ],
                                            [ indexedArg241 \in {TRUE} |-> 3 ] },
                                          [field69 |-> FALSE]
                                        >>[
                                          2
                                        ]
                                        ELSE [field69 |-> var0])
                                      ]
                                      THEN [
                                        terminalArg242 \in
                                          { [
                                              indexedArg243 \in
                                                {"value1_OF_MODEL"} |->
                                                <<"value1_OF_MODEL">>
                                            ],
                                            [
                                              indexedArg244 \in
                                                {"value2_OF_MODEL"} |->
                                                <<"value2_OF_MODEL">>
                                            ] } |->
                                          <<<<1>>, <<2>>, <<3>>>>
                                      ]
                                      ELSE [
                                        terminalArg245 \in
                                          { [
                                              indexedArg246 \in
                                                {"value1_OF_MODEL"} |->
                                                <<"value1_OF_MODEL">>
                                            ],
                                            [
                                              indexedArg247 \in
                                                {"value2_OF_MODEL"} |->
                                                <<"value2_OF_MODEL">>
                                            ] } |->
                                          <<<<1>>, <<2>>, <<3>>>>
                                      ])
                                ]
                              [] OTHER -> 1)
                              * 1
                              < 1
                              -> <<
                                { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                              >>
                            [] FALSE
                              -> <<
                                { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                              >>
                            [] var0
                              -> <<
                                { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                              >>
                            [] FALSE
                              -> <<
                                { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                              >>
                            [] OTHER
                              -> <<
                                { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                              >>)[
                            1
                          ]}
                            \union { {<<"value1_OF_MODEL">>},
                              {<<"value2_OF_MODEL">>} })
                        ])
                          -> <<1, 2, 3>>)),
                    field52 |-> var0][
                    "field52"
                  ]
                  THEN <<<<1>>, <<2>>, <<3>>>>
                  ELSE <<<<1>>, <<2>>, <<3>>>>))))[
                  1
                ], 1
              >>
            [] FALSE -> <<1, 2, 3>>
            [] OTHER -> <<1, 2, 3>>)[
            1
          ]
            % 1] =
            <<"default_OF_MODEL">>
      ]):
        \E actionParam249 \in { {TRUE}, {FALSE} }:
          step < 5
            /\ var0
            /\ FALSE
            /\ var1'
              \in { [field0 |-> <<<<"1", "value1_OF_MODEL", TRUE>>>>,
                  field1 |-> "1"],
                [field0 |-> <<<<"2", "value2_OF_MODEL", FALSE>>>>,
                  field1 |-> "2"],
                [field0 |-> <<<<"3", "value3_OF_MODEL", TRUE>>>>,
                  field1 |-> "3"] }
            /\ UNCHANGED var0
            /\ step' = step + 1
            /\ var0)
      \/ (\E actionParam250 \in { ((CASE [
            arg251 \in
              CHOOSE bound252 \in (label253 ::
                (CHOOSE bound254 \in { (IF label255 ::
                    ((CHOOSE bound256 \in { 1,
                      ((LET (*
                        @type: (({ field71: ({ field72: MODEL } -> Int), field73: ({ field74: Bool, field75: Int, field76: Int, field77: Bool, field78: MODEL } -> <<Int>>) }) => Int);
                      *)
                      LocalOp258(parameter257) ==
                        (CHOOSE bound259 \in [field81 |->
                            [field89 |->
                                <<
                                  1, <<"default_OF_MODEL">>, "", [
                                    terminalArg260 \in {"1"} |->
                                      ""
                                  ], FALSE, {"1"}
                                >>,
                              field90 |-> var0][
                              "field89"
                            ],
                          field82 |-> [field79 |-> "default_OF_MODEL"],
                          field83 |-> [field80 |-> <<"value1_OF_MODEL">>],
                          field84 |-> <<{1}>>,
                          field85 |->
                            [
                              terminalArg261 \in {"value1_OF_MODEL"} |->
                                "default_OF_MODEL"
                            ],
                          field86 |-> <<"1">>,
                          field87 |-> <<"default_OF_MODEL">>,
                          field88 |-> ""][
                          "field84"
                        ][
                          1
                        ]:
                          FALSE)
                          \div 1
                      IN
                      1)
                        % 1),
                      1 }
                      \ { 1, 2, 3 }:
                      var0)
                      % 1
                      > 1)
                  THEN <<
                    <<<<"">>, { TRUE, FALSE }>>, "default_OF_MODEL", "default_OF_MODEL",
                    [field70 |-> <<1, "">>], <<
                      <<
                        {{[ indexedArg262 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                          indexedArg263 \in {<<{"2"}>>} |->
                            FALSE
                        ]}}, {{[ indexedArg264 \in {<<{"3"}>>} |-> TRUE ]}}
                      >>, { {1}, {2}, {3} }
                    >>
                  >>
                  ELSE <<
                    <<<<"">>, { TRUE, FALSE }>>, "default_OF_MODEL", "default_OF_MODEL",
                    [field70 |-> <<1, "">>], <<
                      <<
                        {{[ indexedArg265 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                          indexedArg266 \in {<<{"2"}>>} |->
                            FALSE
                        ]}}, {{[ indexedArg267 \in {<<{"3"}>>} |-> TRUE ]}}
                      >>, { {1}, {2}, {3} }
                    >>
                  >>)[
                    5
                  ],
                  <<
                    <<
                      {{[ indexedArg268 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                        indexedArg269 \in {<<{"2"}>>} |->
                          FALSE
                      ]}}, {{[ indexedArg270 \in {<<{"3"}>>} |-> TRUE ]}}
                    >>, { {1}, {2}, {3} }
                  >>,
                  <<
                    <<
                      {{[ indexedArg271 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                        indexedArg272 \in {<<{"2"}>>} |->
                          FALSE
                      ]}}, {{[ indexedArg273 \in {<<{"3"}>>} |-> TRUE ]}}
                    >>, { {1}, {2}, {3} }
                  >>,
                  <<
                    <<
                      {{[ indexedArg274 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                        indexedArg275 \in {<<{"2"}>>} |->
                          FALSE
                      ]}}, {{[ indexedArg276 \in {<<{"3"}>>} |-> TRUE ]}}
                    >>, { {1}, {2}, {3} }
                  >>,
                  <<
                    <<
                      {{[ indexedArg277 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                        indexedArg278 \in {<<{"2"}>>} |->
                          FALSE
                      ]}}, {{[ indexedArg279 \in {<<{"3"}>>} |-> TRUE ]}}
                    >>, { {1}, {2}, {3} }
                  >>,
                  <<
                    <<
                      {{[ indexedArg280 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                        indexedArg281 \in {<<{"2"}>>} |->
                          FALSE
                      ]}}, {{[ indexedArg282 \in {<<{"3"}>>} |-> TRUE ]}}
                    >>, { {1}, {2}, {3} }
                  >>,
                  <<
                    <<
                      {{[ indexedArg283 \in {<<{"1"}>>} |-> TRUE ]}}, {{[
                        indexedArg284 \in {<<{"2"}>>} |->
                          FALSE
                      ]}}, {{[ indexedArg285 \in {<<{"3"}>>} |-> TRUE ]}}
                    >>, { {1}, {2}, {3} }
                  >> }:
                  FALSE))[
                1
              ][
                1
              ]:
                var0 |->
              1
          ][
            [ terminalArg286 \in { <<{"1"}>>, <<{"2"}>>, <<{"3"}>> } |-> FALSE ]
          ]
            - 1
            < 1
            -> 1)
          <= 1),
        var0,
        FALSE }:
        step < 5
          /\ var0' = FALSE
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == var0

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
