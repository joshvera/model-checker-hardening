------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: (Bool -> Str);
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Int, Str, ((Bool, <<<<Int>>>>) => Seq(Seq(Bool)))) => Bool);
*)
Act58(actionArg55, actionArg56, actionArg57(_, _)) ==
  var0' = [ terminalArg59 \in { TRUE, FALSE } |-> actionArg56 ]

(*
  @type: ((({ field20: <<MODEL>> } -> <<MODEL, (Int -> Str), (Str -> MODEL), <<Int, Str, MODEL, Str, Bool, Bool>>>>), Set(MODEL)) => Bool);
*)
Act62(actionArg60, actionArg61) ==
  var0'
    \in (label63 ::
      [
        arg64 \in
          { (LET (*
              @type: (() => Str);
            *)
            LocalOp65 == <<(CASE TRUE -> "cJ6" [] OTHER -> "Q")>>[1]
            IN
            "model66_OF_MODEL"),
            (CASE {
                filtered67 \in
                  (CASE \A q68 \in {[field26 |->
                        { (CHOOSE bound69 \in LET (*
                            @type: (({ field35: Bool }) => Set(MODEL));
                          *)
                          LocalOp71(parameter70) == actionArg61
                          IN
                          [
                            (IF ~(1 \notin { 1, 2, 3 })
                            THEN [field42 |->
                                <<
                                  <<
                                    [field39 |->
                                        [field37 |->
                                            <<
                                              [
                                                terminalArg72 \in { 1, 2, 3 } |->
                                                  ""
                                              ], [field36 |-> FALSE]
                                            >>,
                                          field38 |->
                                            <<
                                              "default_OF_MODEL", <<
                                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                              >>
                                            >>],
                                      field40 |-> <<{"1"}, {"2"}, {"3"}>>,
                                      field41 |->
                                        [
                                          terminalArg73 \in
                                            { <<"1">>, <<"2">>, <<"3">> } |->
                                            ""
                                        ]]
                                  >>
                                >>,
                              field43 |->
                                <<
                                  <<FALSE, "", 1, FALSE>>, [
                                    terminalArg74 \in { 1, 2, 3 } |->
                                      1
                                  ]
                                >>][
                              "field42"
                            ][
                              1
                            ]
                            ELSE IF ~FALSE
                            THEN <<
                              [field39 |->
                                  [field37 |->
                                      <<
                                        [ terminalArg75 \in { 1, 2, 3 } |-> "" ],
                                        [field36 |-> FALSE]
                                      >>,
                                    field38 |->
                                      <<
                                        "default_OF_MODEL", <<
                                          {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                        >>
                                      >>],
                                field40 |-> <<{"1"}, {"2"}, {"3"}>>,
                                field41 |->
                                  [
                                    terminalArg76 \in
                                      { <<"1">>, <<"2">>, <<"3">> } |->
                                      ""
                                  ]]
                            >>
                            ELSE CASE FALSE
                                -> <<
                                  [field39 |->
                                      [field37 |->
                                          <<
                                            [
                                              terminalArg77 \in { 1, 2, 3 } |->
                                                ""
                                            ], [field36 |-> FALSE]
                                          >>,
                                        field38 |->
                                          <<
                                            "default_OF_MODEL", <<
                                              {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                            >>
                                          >>],
                                    field40 |-> <<{"1"}, {"2"}, {"3"}>>,
                                    field41 |->
                                      [
                                        terminalArg78 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          ""
                                      ]]
                                >>)[
                              1
                            ][
                              "field39"
                            ] EXCEPT
                              !["field37"] =
                                [
                                  (Head(<<>>)) EXCEPT
                                    ![2] =
                                      (Head([field46 |->
                                          <<
                                            <<
                                              [field44 |-> [field36 |-> TRUE],
                                                field45 |-> TRUE]
                                            >>, <<
                                              [field44 |-> [field36 |-> FALSE],
                                                field45 |-> FALSE]
                                            >>
                                          >>][
                                        "field46"
                                      ][
                                        (CASE FALSE -> 1
                                          [] FALSE -> 1
                                          [] FALSE -> 1
                                          [] OTHER -> 1)
                                      ]))[
                                        "field44"
                                      ]
                                ]
                          ][
                            "field38"
                          ][
                            2
                          ][
                            (IF FALSE THEN 1 ELSE 1)
                          ]:
                            FALSE),
                          "default_OF_MODEL" },
                      field27 |-> "default_OF_MODEL",
                      field28 |->
                        [field29 |-> { TRUE, FALSE },
                          field30 |-> <<TRUE, FALSE>>,
                          field31 |-> 1,
                          field32 |-> { TRUE, FALSE },
                          field33 |-> "",
                          field34 |-> FALSE]]}:
                      FALSE
                      -> <<
                        [field25 |->
                            [ indexedArg79 \in {"1"} |-> [field24 |-> <<{1}>>] ]],
                        [field25 |->
                            [ indexedArg80 \in {"2"} |-> [field24 |-> <<{2}>>] ]],
                        [field25 |->
                            [ indexedArg81 \in {"3"} |-> [field24 |-> <<{3}>>] ]]
                      >>)[
                    1
                  ][
                    "field25"
                  ][
                    ""
                  ][
                    "field24"
                  ][
                    1
                  ]:
                  FALSE
              }
                /= { 1, 2, 3 }
                -> "default_OF_MODEL") } |->
          [field23 |->
              [field21 |-> 1,
                field22 |->
                  <<
                    { [ indexedArg82 \in {TRUE} |-> "1" ],
                      [ indexedArg83 \in {FALSE} |-> "2" ],
                      [ indexedArg84 \in {TRUE} |-> "3" ] }
                  >>]]
      ])[
      "default_OF_MODEL"
    ][
      "field23"
    ][
      "field22"
    ][
      1
    ]
      \intersect { [ indexedArg85 \in {TRUE} |-> "1" ],
        [ indexedArg86 \in {FALSE} |-> "2" ],
        [ indexedArg87 \in {TRUE} |-> "3" ] }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = [
        [ terminalArg127 \in { TRUE, FALSE } |-> "" ] EXCEPT
          ![~FALSE
            => (CASE (label88 :: (Head(<<1, 2, 3>>) - (-1) ^ 1692523605))
                < (CASE (LET (*
                    @type: (() => (MODEL -> MODEL));
                  *)
                  LocalOp89 ==
                    IF (Head((IF [
                      (CHOOSE bound90 \in { [field55 |-> 1],
                        [field55 |-> 2],
                        [field55 |-> 3] }:
                        (LET (*
                            @type: (() => Bool);
                          *)
                          LocalOp91 ==
                            (LET (*
                              @type: ((MODEL) => (Int -> <<Bool>>));
                            *)
                            LocalOp93(parameter92) ==
                              (Tail(<<
                                <<
                                  [ indexedArg94 \in {1} |-> <<TRUE>> ], [
                                    indexedArg95 \in {2} |->
                                      <<FALSE>>
                                  ], [ indexedArg96 \in {3} |-> <<TRUE>> ]
                                >>
                              >>[
                                1
                              ]))[
                                (10764 ^ (-1))
                              ]
                            IN
                            IF Head(<<TRUE, FALSE>>)
                              <=> "default_OF_MODEL" /= "default_OF_MODEL"
                            THEN (IF FALSE
                            THEN <<
                              [ indexedArg97 \in {1} |-> <<TRUE>> ], [
                                indexedArg98 \in {2} |->
                                  <<FALSE>>
                              ], [ indexedArg99 \in {3} |-> <<TRUE>> ]
                            >>
                            ELSE <<
                              [ indexedArg100 \in {1} |-> <<TRUE>> ], [
                                indexedArg101 \in {2} |->
                                  <<FALSE>>
                              ], [ indexedArg102 \in {3} |-> <<TRUE>> ]
                            >>)[
                              (1 - 1)
                            ]
                            ELSE Head((Tail(<<
                              [ indexedArg103 \in {1} |-> <<TRUE>> ], [
                                indexedArg104 \in {2} |->
                                  <<FALSE>>
                              ], [ indexedArg105 \in {3} |-> <<TRUE>> ]
                            >>))))[
                              (1 \div (label106 :: (label107 :: 1))
                                + (-101 + (<<1, 2, 3>>[1] + 1)))
                            ][
                              1
                            ]
                          IN
                          FALSE)) EXCEPT
                        !["field55"] = 1
                    ][
                      "field55"
                    ]
                      <= 1
                      <=> FALSE
                    THEN <<
                      <<
                        [
                          indexedArg108 \in {<<"1">>} |->
                            <<[ indexedArg109 \in {1} |-> 1 ], 1>>
                        ], [
                          indexedArg110 \in {<<"2">>} |->
                            <<[ indexedArg111 \in {2} |-> 2 ], 2>>
                        ], [
                          indexedArg112 \in {<<"3">>} |->
                            <<[ indexedArg113 \in {3} |-> 3 ], 3>>
                        ]
                      >>, [
                        terminalArg114 \in { TRUE, FALSE } |->
                          { "1", "2", "3" }
                      ], [field48 |->
                          [field49 |-> FALSE,
                            field50 |-> "default_OF_MODEL",
                            field51 |-> "",
                            field52 |-> "",
                            field53 |-> "default_OF_MODEL",
                            field54 |-> ""]]
                    >>
                    ELSE <<
                      <<
                        [
                          indexedArg115 \in {<<"1">>} |->
                            <<[ indexedArg116 \in {1} |-> 1 ], 1>>
                        ], [
                          indexedArg117 \in {<<"2">>} |->
                            <<[ indexedArg118 \in {2} |-> 2 ], 2>>
                        ], [
                          indexedArg119 \in {<<"3">>} |->
                            <<[ indexedArg120 \in {3} |-> 3 ], 3>>
                        ]
                      >>, [
                        terminalArg121 \in { TRUE, FALSE } |->
                          { "1", "2", "3" }
                      ], [field48 |->
                          [field49 |-> FALSE,
                            field50 |-> "default_OF_MODEL",
                            field51 |-> "",
                            field52 |-> "",
                            field53 |-> "default_OF_MODEL",
                            field54 |-> ""]]
                    >>)[
                      1
                    ]))[
                      <<"">>
                    ][
                      2
                    ]
                      >= 1
                    THEN [
                      terminalArg122 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        "default_OF_MODEL"
                    ]
                    ELSE [
                      terminalArg123 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        "default_OF_MODEL"
                    ]
                  IN
                  [
                    terminalArg124 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      "default_OF_MODEL"
                  ])
                    \notin { [
                        indexedArg125 \in {"value1_OF_MODEL"} |->
                          "value1_OF_MODEL"
                      ],
                      [
                        indexedArg126 \in {"value2_OF_MODEL"} |->
                          "value2_OF_MODEL"
                      ] }
                    -> 1)
                -> [field47 |-> <<<<1>>, <<2>>, <<3>>>>])[
              "field47"
            ][
              1
            ][
              1
            ]
              + 1
              > 1] =
            ""
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam128 \in { (CASE Head(((LET (*
            @type: ((Set(MODEL), { field56: Int }) => <<MODEL, (MODEL -> MODEL), Set(MODEL), { field57: Int }, Bool, <<Bool, Set(Bool), MODEL>>>>);
          *)
          LocalOp131(parameter129, parameter130) ==
            CASE (CHOOSE bound132 \in { (CASE (Head((Tail((CHOOSE bound133 \in {
                  (CHOOSE bound134 \in {(CHOOSE bound135 \in {
                      ([
                        terminalArg178 \in { "1", "2" } |->
                          [
                            terminalArg179 \in
                              {{[ indexedArg180 \in {TRUE} |-> TRUE ]}} |->
                              <<
                                <<
                                  [
                                    indexedArg181 \in
                                      {[
                                        indexedArg182 \in {"value1_OF_MODEL"} |->
                                          "value1_OF_MODEL"
                                      ]} |->
                                      TRUE
                                  ]
                                >>
                              >>
                          ]
                      ]):
                        mapped136 \in
                          { {({<<
                              1, [
                                terminalArg137 \in {"value1_OF_MODEL"} |->
                                  1
                              ], "", [field58 |-> 1], {"1"}
                            >>[
                              2
                            ][
                              (IF \A q138 \in {{"1"}}: <<TRUE>>[1]
                              THEN CHOOSE bound139 \in {[field59 |->
                                  "default_OF_MODEL"]}:
                                Head(<<TRUE>>)
                              ELSE [field59 |-> "model140_OF_MODEL"])[
                                "field59"
                              ]
                            ]}
                              \subseteq {(CHOOSE bound141 \in IF CHOOSE bound142 \in
                              {FALSE}:
                                \E q143 \in {<<<<{TRUE}>>>>}: bound142
                              THEN LET (*
                                @type: (() => <<(Str -> MODEL)>>);
                              *)
                              LocalOp144 ==
                                <<
                                  [
                                    terminalArg145 \in {"1"} |->
                                      "default_OF_MODEL"
                                  ]
                                >>
                              IN
                              LET (*
                                @type: ((Str) => Set(<<Int>>));
                              *)
                              LocalOp147(parameter146) ==
                                {<<1>>} \intersect {<<1>>}
                              IN
                              {<<1>>}
                              ELSE {[ terminalArg148 \in {1} |-> <<1>> ][1]}:
                                IsFiniteSet((IF FALSE THEN <<{1}>> ELSE <<{1}>>)[
                                  1
                                ]))[
                                1
                              ]})},
                            {(~((LET (*
                              @type: ((Int) => Bool);
                            *)
                            LocalOp150(parameter149) ==
                              Head([
                                (LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp151 == ""
                                IN
                                <<TRUE>>) EXCEPT
                                  ![1] = <<TRUE>>[parameter149]
                              ])
                                <=> (\A q152 \in DOMAIN ([
                                  [
                                    [
                                      [
                                        [
                                          terminalArg153 \in {"value1_OF_MODEL"} |->
                                            {"1"}
                                        ] EXCEPT
                                          !["default_OF_MODEL"] = {"1"}
                                      ] EXCEPT
                                        !["default_OF_MODEL"] = {"1"}
                                    ] EXCEPT
                                      !["default_OF_MODEL"] = {"1"}
                                  ] EXCEPT
                                    !["default_OF_MODEL"] = {"1"}
                                ]):
                                  parameter149 = 1 % parameter149)
                            IN
                            LET (*
                              @type: ((Set(<<Set(Int)>>), { field60: { field61: Set(MODEL), field62: Int, field63: Int } }) => Bool);
                            *)
                            LocalOp156(parameter154, parameter155) ==
                              IsFiniteSet({FALSE})
                            IN
                            LET (*
                              @type: (({ field64: (Bool -> Str), field65: Set(Bool), field66: MODEL, field67: <<Str, Seq(Int), (MODEL -> Bool)>>, field68: { field69: Int, field70: { field71: Bool } } }) => Bool);
                            *)
                            LocalOp158(parameter157) ==
                              CASE FALSE
                                  -> (label159 :: (Len(<<{TRUE}>>)))
                                    < Head((<<1>> \o <<1>>))
                                [] label160 ::
                                  (IF FALSE THEN FALSE /= FALSE ELSE ~FALSE)
                                  -> (1 - 1) * (1 % 1)
                                    >= (CHOOSE bound161 \in {
                                      (1):
                                        mapped162 \in {"1"}
                                    }:
                                      {"1"} \notin {{"1"}})
                            IN
                            [field61 |-> parameter129,
                              field62 |-> 1,
                              field63 |-> 1][
                              "field61"
                            ]
                              \subseteq {(IF FALSE
                              THEN <<"value1_OF_MODEL">>
                              ELSE <<"value1_OF_MODEL">>)[
                                (1 + 1)
                              ]})
                              \in (LET (*
                                @type: ((Int, Int, Int, (<<(MODEL -> MODEL)>> -> Seq({ field72: Int, field73: Bool })), { field74: Bool }, { field75: (Set(Bool) -> <<MODEL, Str, Str>>), field76: Bool, field77: Str, field78: MODEL, field79: Int, field80: Int, field81: { field82: Bool, field83: Str } }) => MODEL);
                              *)
                              LocalOp169(parameter163, parameter164, parameter165,
                              parameter166, parameter167, parameter168) ==
                                CASE parameter168["field80"] >= -parameter164
                                    -> "default_OF_MODEL"
                                  [] OTHER
                                    -> [
                                      <<"default_OF_MODEL">> EXCEPT
                                        ![1] = "default_OF_MODEL"
                                    ][
                                      1
                                    ]
                              IN
                              LET (*
                                @type: ((Set((Bool -> Bool)), Seq(Bool), Seq((Int -> Set(Bool)))) => Bool);
                              *)
                              LocalOp173(parameter170, parameter171, parameter172) ==
                                ~(\A q174 \in {<<
                                  [
                                    terminalArg175 \in
                                      {[ indexedArg176 \in {"1"} |-> 1 ]} |->
                                      ""
                                  ], <<
                                    [field84 |-> 1,
                                      field85 |-> "default_OF_MODEL",
                                      field86 |-> "default_OF_MODEL"]
                                  >>, 1
                                >>}:
                                  FALSE \/ FALSE \/ FALSE)
                              IN
                              LET (*
                                @type: (() => Set(Bool));
                              *)
                              LocalOp177 ==
                                {({[field87 |-> TRUE]}
                                    \subseteq {[field87 |-> TRUE]})}
                              IN
                              {TRUE})
                                \intersect {TRUE}))} }
                    }:
                      FALSE)[
                      ""
                    ][
                      { [ indexedArg183 \in {TRUE} |-> TRUE ],
                        [ indexedArg184 \in {FALSE} |-> FALSE ] }
                    ]}:
                      FALSE),
                    <<
                      <<
                        [
                          indexedArg185 \in
                            {[
                              indexedArg186 \in {"value1_OF_MODEL"} |->
                                "value1_OF_MODEL"
                            ]} |->
                            TRUE
                        ], [
                          indexedArg187 \in
                            {[
                              indexedArg188 \in {"value2_OF_MODEL"} |->
                                "value2_OF_MODEL"
                            ]} |->
                            FALSE
                        ]
                      >>
                    >>,
                    <<
                      <<
                        [
                          indexedArg189 \in
                            {[
                              indexedArg190 \in {"value1_OF_MODEL"} |->
                                "value1_OF_MODEL"
                            ]} |->
                            TRUE
                        ], [
                          indexedArg191 \in
                            {[
                              indexedArg192 \in {"value2_OF_MODEL"} |->
                                "value2_OF_MODEL"
                            ]} |->
                            FALSE
                        ]
                      >>
                    >> }:
                    FALSE)[
                    1
                  ]))))[
                    [
                      terminalArg193 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        "default_OF_MODEL"
                    ]
                  ]
                    -> ""),
                "",
                "" }:
                FALSE)
                \notin { "1", "2", "3" }
                -> <<
                  "default_OF_MODEL", [
                    terminalArg194 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      "default_OF_MODEL"
                  ], { "value1_OF_MODEL", "value2_OF_MODEL" }, [field57 |-> 1], FALSE,
                  <<FALSE, { TRUE, FALSE }, "default_OF_MODEL">>
                >>
          IN
          Head(<<<<TRUE>>, <<FALSE>>>>))))
            -> FALSE),
        FALSE,
        FALSE }:
        step < 5
          /\ var0' = [ terminalArg195 \in { TRUE, FALSE } |-> "" ]
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  IsFiniteSet(({"model1_OF_MODEL"}
    \union {(CHOOSE bound2 \in UNION (<<
      {((label3 ::
        [
          arg4 \in
            (SubSeq(<<{1}, {2}, {3}>>, ((CHOOSE bound5 \in {
              ((CASE step < step
                  -> IF (CHOOSE bound8 \in DOMAIN (CHOOSE bound9 \in [
                    arg10 \in { 1, 2, 3 } |->
                      <<
                        [
                          terminalArg11 \in { TRUE, FALSE } |->
                            { [
                                indexedArg12 \in
                                  {<<
                                    [field0 |-> "value1_OF_MODEL",
                                      field1 |->
                                        [ indexedArg13 \in {1} |-> <<1>> ],
                                      field2 |-> TRUE]
                                  >>} |->
                                  "value1_OF_MODEL"
                              ],
                              [
                                indexedArg14 \in
                                  {<<
                                    [field0 |-> "value2_OF_MODEL",
                                      field1 |->
                                        [ indexedArg15 \in {2} |-> <<2>> ],
                                      field2 |-> FALSE]
                                  >>} |->
                                  "value2_OF_MODEL"
                              ],
                              [
                                indexedArg16 \in
                                  {<<
                                    [field0 |-> "value3_OF_MODEL",
                                      field1 |->
                                        [ indexedArg17 \in {3} |-> <<3>> ],
                                      field2 |-> TRUE]
                                  >>} |->
                                  "value3_OF_MODEL"
                              ] }
                        ]
                      >>
                  ][
                    step
                  ][
                    1
                  ][
                    (CASE (LET (*@type: (() => Bool); *) LocalOp18 == FALSE IN
                      [
                        terminalArg19 \in
                          { [field3 |-> <<<<"1">>>>],
                            [field3 |-> <<<<"2">>>>],
                            [field3 |-> <<<<"3">>>>] } |->
                          FALSE
                      ])[
                        [field3 |-> <<<<"1">>, <<"2">>, <<"3">>>>]
                      ]
                        -> ~(1 <= step))
                  ]:
                    ((1 \in { 1, 2, 3 }))
                      /= (step
                        \notin (LET (*
                          @type: ((Int) => { field4: Set(Int) });
                        *)
                        LocalOp21(parameter20) == [field4 |-> { 1, 2, 3 }]
                        IN
                        [field4 |-> { 1, 2, 3 }])[
                          "field4"
                        ])):
                    ~([ terminalArg22 \in { TRUE, FALSE } |-> FALSE ][
                      (Head(<<
                        <<TRUE, FALSE>>, [field6 |->
                            [field5 |-> <<TRUE, FALSE>>],
                          field7 |-> { 1, 2, 3 },
                          field8 |->
                            <<
                              [
                                terminalArg23 \in { 1, 2, 3 } |->
                                  "default_OF_MODEL"
                              ]
                            >>,
                          field9 |-> FALSE]
                      >>[
                        2
                      ][
                        "field6"
                      ][
                        "field5"
                      ]))
                    ]))[
                    1
                  ][
                    "field1"
                  ]
                    \notin { [ indexedArg24 \in {1} |-> <<1>> ],
                      [ indexedArg25 \in {2} |-> <<2>> ],
                      [ indexedArg26 \in {3} |-> <<3>> ] }
                  THEN <<
                    (LET (*
                      @type: (() => (Str -> { field10: { field11: Bool } }));
                    *)
                    LocalOp27 ==
                      [
                        [
                          terminalArg44 \in { "1", "2", "3" } |->
                            [field10 |-> [field11 |-> FALSE]]
                        ] EXCEPT
                          ![IF (label28 :: [field12 |-> FALSE])["field12"]
                          THEN IF (label29 ::
                            ((\E q30 \in {
                              filtered31 \in
                                { [field13 |-> "1",
                                    field14 |-> 1,
                                    field15 |->
                                      <<[ indexedArg32 \in {"1"} |-> "1" ]>>,
                                    field16 |-> "1",
                                    field17 |->
                                      <<[field18 |-> TRUE, field19 |-> "1"]>>],
                                  [field13 |-> "2",
                                    field14 |-> 2,
                                    field15 |->
                                      <<[ indexedArg33 \in {"2"} |-> "2" ]>>,
                                    field16 |-> "2",
                                    field17 |->
                                      <<[field18 |-> FALSE, field19 |-> "2"]>>],
                                  [field13 |-> "3",
                                    field14 |-> 3,
                                    field15 |->
                                      <<[ indexedArg34 \in {"3"} |-> "3" ]>>,
                                    field16 |-> "3",
                                    field17 |->
                                      <<[field18 |-> TRUE, field19 |-> "3"]>>] }:
                                FALSE
                            }:
                              LET (*
                                @type: ((Seq(MODEL)) => Set(Bool));
                              *)
                              LocalOp36(parameter35) == { TRUE, FALSE }
                              IN
                              FALSE)
                              <=> step % 1 < <<1, 2, 3>>[step]))
                            <=> IsFiniteSet({ "1", "2", "3" })
                          THEN CHOOSE bound37 \in {
                            filtered38 \in {"i"}:
                              \E q39 \in { [
                                  indexedArg40 \in
                                    {<<
                                      [
                                        indexedArg41 \in {"value1_OF_MODEL"} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>} |->
                                    TRUE
                                ],
                                [
                                  indexedArg42 \in
                                    {<<
                                      [
                                        indexedArg43 \in {"value2_OF_MODEL"} |->
                                          "value2_OF_MODEL"
                                      ]
                                    >>} |->
                                    FALSE
                                ] }:
                                FALSE
                          }:
                            FALSE
                          ELSE ""
                          ELSE ""] =
                            [field10 |-> [field11 |-> FALSE]]
                      ]
                    IN
                    [
                      terminalArg45 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        1
                    ]), [
                      terminalArg46 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        step
                    ], [
                      terminalArg47 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        1
                    ], [
                      terminalArg48 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        step
                    ], [
                      terminalArg49 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        1
                    ], [
                      terminalArg50 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        step
                    ], [
                      terminalArg51 \in
                        { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                        1
                    ]
                  >>
                  ELSE <<
                    [ indexedArg52 \in {<<"value1_OF_MODEL">>} |-> 1 ], [
                      indexedArg53 \in {<<"value2_OF_MODEL">>} |->
                        2
                    ], [ indexedArg54 \in {<<"value3_OF_MODEL">>} |-> 3 ]
                  >>)[
                step
              ]):
                mapped6 \in
                  {[
                    terminalArg7 \in { TRUE, FALSE } |->
                      <<<<step, "default_OF_MODEL">>, "default_OF_MODEL">>
                  ]}
            }:
              FALSE)[
              <<"value1_OF_MODEL", "value2_OF_MODEL">>
            ]
              * 1
              % step), 1))[
              step
            ] |->
            { "value1_OF_MODEL", "value2_OF_MODEL" }
        ])[
        1
      ]
        \intersect { "value1_OF_MODEL", "value2_OF_MODEL" })}, { {"value1_OF_MODEL"},
        {"value2_OF_MODEL"} }
    >>[
      step
    ]):
      FALSE)}))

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
