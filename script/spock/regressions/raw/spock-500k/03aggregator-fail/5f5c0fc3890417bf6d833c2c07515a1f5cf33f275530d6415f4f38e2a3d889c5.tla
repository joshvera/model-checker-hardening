------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: (Bool -> Int) };
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (({ field1: (Int -> { field2: Int }), field3: { field4: Set(MODEL), field5: Int, field6: Bool, field7: Bool, field8: Set(MODEL), field9: { field10: MODEL } } }, { field11: Seq(Str) }, Set((Int -> Seq(Bool))), Set(Set((Bool -> Bool))), Seq(Int), Seq(Bool), Int) => <<Bool>>);
*)
Op8(parameter1, parameter2, parameter3, parameter4, parameter5, parameter6, parameter7) ==
  <<FALSE>>

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in [
        (Head([
          (LET (*
            @type: ((MODEL, Int, Str) => Seq({ field35: Str }));
          *)
          LocalOp44(parameter41, parameter42, parameter43) ==
            (LET (*
              @type: (() => { field38: Bool });
            *)
            LocalOp45 ==
              [
                [field38 |->
                    (CHOOSE bound46 \in {<<
                      (IF ~((CASE FALSE
                          -> Head([
                            arg47 \in
                              ((IF FALSE
                              THEN <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>
                              ELSE IF (LET (*
                                @type: (() => Set(Set((Bool -> Bool))));
                              *)
                              LocalOp48 ==
                                { {[ indexedArg49 \in {TRUE} |-> TRUE ]},
                                  {[ indexedArg50 \in {FALSE} |-> FALSE ]} }
                              IN
                              (Tail([field44 |->
                                  [field40 |-> parameter42,
                                    field41 |-> { 1, 2, 3 },
                                    field42 |->
                                      <<
                                        [field39 |-> TRUE], [field39 |-> FALSE]
                                      >>,
                                    field43 |->
                                      [
                                        terminalArg51 \in
                                          { <<1>>, <<2>>, <<3>> } |->
                                          1
                                      ]]][
                                "field44"
                              ][
                                "field42"
                              ]))[
                                parameter42
                              ])
                                \in {
                                  ([field39 |-> FALSE]):
                                    mapped52 \in
                                      (IF 46341
                                        < (LET (*
                                          @type: ((Bool) => Seq(Seq({ field45: Bool })));
                                        *)
                                        LocalOp54(parameter53) ==
                                          [
                                            <<
                                              <<[field45 |-> TRUE]>>, <<
                                                [field45 |-> FALSE]
                                              >>
                                            >> EXCEPT
                                              ![parameter42] =
                                                <<
                                                  [field45 |-> TRUE], [field45 |->
                                                      FALSE]
                                                >>
                                          ]
                                        IN
                                        1)
                                      THEN { (LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp55 ==
                                          IsFiniteSet({ "value1_OF_MODEL",
                                            "value2_OF_MODEL" })
                                        IN
                                        label56 ::
                                          <<
                                            [
                                              terminalArg57 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                FALSE
                                            ]
                                          >>),
                                        (label58 ::
                                          (CASE FALSE
                                              -> <<
                                                [
                                                  terminalArg59 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    FALSE
                                                ]
                                              >>
                                            [] FALSE
                                              -> <<
                                                [
                                                  terminalArg60 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    FALSE
                                                ]
                                              >>
                                            [] OTHER
                                              -> <<
                                                [
                                                  terminalArg61 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    FALSE
                                                ]
                                              >>)),
                                        <<
                                          [
                                            terminalArg62 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              FALSE
                                          ]
                                        >> }
                                      ELSE { (CASE parameter42 > 1
                                            -> <<
                                              [
                                                terminalArg63 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  FALSE
                                              ]
                                            >>),
                                        <<
                                          (CASE FALSE
                                              -> [
                                                terminalArg64 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  FALSE
                                              ])
                                        >>,
                                        (Head((label65 ::
                                          <<
                                            <<
                                              [
                                                indexedArg66 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ]
                                            >>, <<
                                              [
                                                indexedArg67 \in
                                                  {"value2_OF_MODEL"} |->
                                                  FALSE
                                              ]
                                            >>
                                          >>))),
                                        [field49 |->
                                            <<
                                              [
                                                terminalArg68 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  FALSE
                                              ]
                                            >>,
                                          field50 |-> parameter42,
                                          field51 |->
                                            [
                                              terminalArg69 \in
                                                { [field46 |-> TRUE],
                                                  [field46 |-> FALSE] } |->
                                                <<"1", "2", "3">>
                                            ],
                                          field52 |-> <<TRUE, FALSE>>,
                                          field53 |->
                                            [field47 |->
                                                [
                                                  terminalArg70 \in
                                                    { TRUE, FALSE } |->
                                                    1
                                                ],
                                              field48 |-> FALSE]][
                                          "field49"
                                        ] })
                                }
                              THEN <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>
                              ELSE <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>)
                                \o <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>)[
                                parameter42
                              ] |->
                              <<<<TRUE, FALSE>>>>
                          ][
                            parameter41
                          ][
                            1
                          ]))
                        => FALSE)
                      THEN FALSE
                      ELSE FALSE)
                    >>}:
                      FALSE)[
                      1
                    ]] EXCEPT
                  !["field38"] = FALSE
              ]
            IN
            [field36 |->
                [ terminalArg71 \in { "1", "2", "3" } |-> { TRUE, FALSE } ],
              field37 |->
                <<[field35 |-> "1"], [field35 |-> "2"], [field35 |-> "3"]>>])[
              "field37"
            ]
          IN
          <<
            <<<<{[field0 |-> [ indexedArg72 \in {TRUE} |-> 1 ]]}, <<1>>>>>>, <<
              <<{[field0 |-> [ indexedArg73 \in {FALSE} |-> 2 ]]}, <<2>>>>
            >>, <<<<{[field0 |-> [ indexedArg74 \in {TRUE} |-> 3 ]]}, <<3>>>>>>
          >>) EXCEPT
            ![1] =
              <<
                <<{[field0 |-> [ indexedArg75 \in {TRUE} |-> 1 ]]}, <<1>>>>, <<
                  {[field0 |-> [ indexedArg76 \in {FALSE} |-> 2 ]]}, <<2>>
                >>, <<{[field0 |-> [ indexedArg77 \in {TRUE} |-> 3 ]]}, <<3>>>>
              >>
        ])) EXCEPT
          ![1] =
            <<
              { [field0 |-> [ indexedArg78 \in {TRUE} |-> 1 ]],
                [field0 |-> [ indexedArg79 \in {FALSE} |-> 2 ]],
                [field0 |-> [ indexedArg80 \in {TRUE} |-> 3 ]] }, <<1, 2, 3>>
            >>
      ][
        1
      ][
        1
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (IF ~((IF (CASE <<<<"1", "2", "3">>>>[1][7595]
            /= (LET (*
              @type: (() => Str);
            *)
            LocalOp82 ==
              (CASE Head((CASE \A q83 \in { {(((CHOOSE bound84 \in { (IF IsFiniteSet({
                      (IF <<TRUE>>[
                          (CASE \E q85 \in {"1"}: FALSE
                              -> [field59 |-> {TRUE},
                                field60 |->
                                  <<
                                    [
                                      terminalArg86 \in
                                        {[ indexedArg87 \in {"1"} |-> TRUE ]} |->
                                        [ terminalArg88 \in {TRUE} |-> 1 ]
                                    ], <<1>>, 1, [
                                      terminalArg89 \in {"value1_OF_MODEL"} |->
                                        FALSE
                                    ]
                                  >>][
                                "field60"
                              ]
                            [] FALSE \/ FALSE
                              -> label90 ::
                                <<
                                  [
                                    terminalArg91 \in
                                      {[ indexedArg92 \in {"1"} |-> TRUE ]} |->
                                      [ terminalArg93 \in {TRUE} |-> 1 ]
                                  ], <<1>>, 1, [
                                    terminalArg94 \in {"value1_OF_MODEL"} |->
                                      FALSE
                                  ]
                                >>)[
                            2
                          ][
                            (LET (*
                              @type: (() => Int);
                            *)
                            LocalOp95 == (1 - 1) \div (1 \div 1)
                            IN
                            Len((label96 :: <<<<[field61 |-> 1]>>>>)))
                          ]
                        ]
                        THEN CHOOSE bound97 \in {(LET (*
                          @type: (() => Set({ field62: (Int -> Int) }));
                        *)
                        LocalOp98 ==
                          {(LET (*
                            @type: (() => { field62: (Int -> Int) });
                          *)
                          LocalOp99 ==
                            [field62 |-> [ terminalArg100 \in {1} |-> 1 ]]
                          IN
                          [field62 |-> [ terminalArg101 \in {1} |-> 1 ]])}
                        IN
                        IF LET (*
                          @type: ((<<Int, Str>>, Int, ((<<Str>>) => Str), Seq({ field63: Seq(Bool) })) => Bool);
                        *)
                        LocalOp106(parameter102, parameter103, parameter104(_), parameter105) ==
                          FALSE
                        IN
                        LET (*
                          @type: ((<<{ field64: Int, field65: Int }>>, { field66: Seq(Str), field67: (Bool -> Str) }, Int, MODEL) => Bool);
                        *)
                        LocalOp111(parameter107, parameter108, parameter109, parameter110) ==
                          FALSE
                        IN
                        FALSE
                        THEN label112 ::
                          [field56 |-> <<{1}>>,
                            field57 |->
                              [field58 |-> [ terminalArg113 \in {TRUE} |-> 1 ]]]
                        ELSE [field68 |->
                            [field56 |-> <<{1}>>,
                              field57 |->
                                [field58 |-> [ terminalArg114 \in {TRUE} |-> 1 ]]]][
                          "field68"
                        ])}:
                          (CHOOSE bound115 \in (UNION {{TRUE}})
                            \intersect {FALSE}:
                            Cardinality({[ indexedArg116 \in {"1"} |-> 1 ]})
                              /= <<1>>[1])
                            <=> {[
                                terminalArg117 \in {"value1_OF_MODEL"} |->
                                  [field69 |-> {"1"},
                                    field70 |-> "",
                                    field71 |-> <<"1">>,
                                    field72 |-> "default_OF_MODEL",
                                    field73 |->
                                      [
                                        terminalArg118 \in {"value1_OF_MODEL"} |->
                                          1
                                      ]]
                              ]}
                                \subseteq {[
                                  indexedArg119 \in {"value1_OF_MODEL"} |->
                                    [field69 |-> {"1"},
                                      field70 |-> "1",
                                      field71 |-> <<"1">>,
                                      field72 |-> "value1_OF_MODEL",
                                      field73 |->
                                        [
                                          indexedArg120 \in {"value1_OF_MODEL"} |->
                                            1
                                        ]]
                                ]}
                                  \ {[
                                    indexedArg121 \in {"value1_OF_MODEL"} |->
                                      [field69 |-> {"1"},
                                        field70 |-> "1",
                                        field71 |-> <<"1">>,
                                        field72 |-> "value1_OF_MODEL",
                                        field73 |->
                                          [
                                            indexedArg122 \in
                                              {"value1_OF_MODEL"} |->
                                              1
                                          ]]
                                  ]}
                              /\ (CASE FALSE
                                  -> <<
                                    [field74 |-> <<"value1_OF_MODEL">>], FALSE, [
                                      terminalArg123 \in {TRUE} |->
                                        ""
                                    ], FALSE
                                  >>
                                [] FALSE
                                  -> <<
                                    [field74 |-> <<"value1_OF_MODEL">>], FALSE, [
                                      terminalArg124 \in {TRUE} |->
                                        ""
                                    ], FALSE
                                  >>
                                [] FALSE
                                  -> <<
                                    [field74 |-> <<"value1_OF_MODEL">>], FALSE, [
                                      terminalArg125 \in {TRUE} |->
                                        ""
                                    ], FALSE
                                  >>
                                [] FALSE
                                  -> <<
                                    [field74 |-> <<"value1_OF_MODEL">>], FALSE, [
                                      terminalArg126 \in {TRUE} |->
                                        ""
                                    ], FALSE
                                  >>
                                [] FALSE
                                  -> <<
                                    [field74 |-> <<"value1_OF_MODEL">>], FALSE, [
                                      terminalArg127 \in {TRUE} |->
                                        ""
                                    ], FALSE
                                  >>)[
                                4
                              ]
                        ELSE <<>>[
                          (<<<<[ indexedArg128 \in {"1"} |-> 1 ]>>>>[1][1][
                            (label129 :: (CASE FALSE -> ""))
                          ]
                            - (CASE IsFiniteSet({""})
                                -> IF 1 >= 1 THEN 1 + 1 ELSE 1 \div 1
                              [] OTHER
                                -> (LET (*
                                  @type: ((Seq({ field75: MODEL })) => Int);
                                *)
                                LocalOp131(parameter130) == 1
                                IN
                                LET (*
                                  @type: (() => Set(Set({ field76: Int })));
                                *)
                                LocalOp132 == {{[field76 |-> 1]}}
                                IN
                                LET (*
                                  @type: ((MODEL) => Seq({ field77: { field78: Bool }, field79: Bool, field80: MODEL }));
                                *)
                                LocalOp134(parameter133) ==
                                  <<
                                    [field77 |-> [field78 |-> TRUE],
                                      field79 |-> TRUE,
                                      field80 |-> "value1_OF_MODEL"]
                                  >>
                                IN
                                LET (*@type: (() => Int); *) LocalOp135 == 1 IN
                                LET (*@type: (() => Int); *) LocalOp136 == 1 IN
                                LET (*
                                  @type: (() => Set(({ field81: Str } -> Int)));
                                *)
                                LocalOp137 ==
                                  {[
                                    indexedArg138 \in {[field81 |-> "1"]} |->
                                      1
                                  ]}
                                IN
                                1)
                                  \div (1 \div 1)))
                        ]),
                        [field56 |-> <<{1}>>,
                          field57 |->
                            [field58 |-> [ terminalArg139 \in {TRUE} |-> 1 ]]],
                        (Head([
                          (IF CHOOSE bound140 \in [field82 |->
                              [
                                terminalArg141 \in {{"value1_OF_MODEL"}} |->
                                  {TRUE}
                              ]][
                            "field82"
                          ][
                            {"default_OF_MODEL"}
                          ]:
                            -1 \notin Head(<<{1}>>)
                          THEN label142 ::
                            (LET (*
                              @type: (() => ((Int -> Str) -> Int));
                            *)
                            LocalOp143 ==
                              [
                                terminalArg144 \in {1} |->
                                  [
                                    terminalArg145 \in
                                      {[ indexedArg146 \in {1} |-> "1" ]} |->
                                      1
                                  ]
                              ][
                                1
                              ]
                            IN
                            LET (*
                              @type: ((Seq(Seq(Set(Bool)))) => Seq({ field56: <<Set(Int)>>, field57: { field58: (Bool -> Int) } }));
                            *)
                            LocalOp148(parameter147) ==
                              <<
                                [field56 |-> <<{1}>>,
                                  field57 |->
                                    [field58 |->
                                        [ indexedArg149 \in {TRUE} |-> 1 ]]]
                              >>
                                \o <<
                                  [field56 |-> <<{1}>>,
                                    field57 |->
                                      [field58 |->
                                          [ indexedArg150 \in {TRUE} |-> 1 ]]]
                                >>
                            IN
                            LET (*
                              @type: ((MODEL) => { field83: { field84: Str, field85: Seq(Bool) } });
                            *)
                            LocalOp152(parameter151) ==
                              [field86 |->
                                  [
                                    terminalArg153 \in
                                      {[
                                        indexedArg154 \in {"1"} |->
                                          "value1_OF_MODEL"
                                      ]} |->
                                      <<"value1_OF_MODEL">>
                                  ],
                                field87 |->
                                  [field83 |->
                                      [field84 |-> "", field85 |-> <<TRUE>>]],
                                field88 |-> ""][
                                "field87"
                              ]
                            IN
                            Tail(<<
                              [field56 |-> <<{1}>>,
                                field57 |->
                                  [field58 |->
                                      [ indexedArg155 \in {TRUE} |-> 1 ]]]
                            >>))
                          ELSE <<>>) EXCEPT
                            ![[field89 |-> <<1>>]["field89"][1]
                              \div (label156 ::
                                [ terminalArg157 \in {TRUE} |-> 1 ])[
                                (1 >= 1)
                              ]
                              - (label158 ::
                                (LET (*
                                  @type: (() => Seq(Int));
                                *)
                                LocalOp159 == <<1>>
                                IN
                                LET (*@type: (() => Int); *) LocalOp160 == 1 IN
                                <<1>>))[
                                (Len(<<"1">>) - <<1>>[1])
                              ]] =
                              [
                                (CASE 1 < <<1>>[1]
                                    -> CASE 1 < 1
                                        -> CHOOSE bound161 \in {[field56 |->
                                            <<{1}>>,
                                          field57 |->
                                            [field58 |->
                                                [
                                                  indexedArg162 \in {TRUE} |->
                                                    1
                                                ]]]}:
                                          FALSE
                                      [] LET (*
                                        @type: ((Int, ((<<{ field90: Str }>>, Int, (Seq(Int) -> MODEL)) => MODEL)) => MODEL);
                                      *)
                                      LocalOp165(parameter163, parameter164(_, _,
                                      _)) ==
                                        "default_OF_MODEL"
                                      IN
                                      FALSE
                                        -> [field56 |-> <<{1}>>,
                                          field57 |->
                                            [field58 |->
                                                [
                                                  terminalArg166 \in {TRUE} |->
                                                    1
                                                ]]]
                                      [] FALSE
                                        -> [field56 |-> <<{1}>>,
                                          field57 |->
                                            [field58 |->
                                                [
                                                  terminalArg167 \in {TRUE} |->
                                                    1
                                                ]]]) EXCEPT
                                  !["field57"] =
                                    [field58 |->
                                        [ terminalArg168 \in {TRUE} |-> 1 ]]
                              ]
                        ])) })
                        <=> FALSE
                      THEN 1
                      ELSE 1),
                      1,
                      1 }:
                      FALSE)
                      * 1
                      % 1)
                      - 1)},
                    { 1, 2, 3 },
                    { 1, 2, 3 },
                    { 1, 2, 3 },
                    { 1, 2, 3 },
                    { 1, 2, 3 },
                    { 1, 2, 3 } }:
                    FALSE
                    -> <<TRUE, FALSE>>))
                  -> [field55 |-> ""]
                [] FALSE -> [field55 |-> ""])[
                "field55"
              ]
            IN
            "")
            -> [
              terminalArg169 \in
                { [ indexedArg170 \in {"1"} |-> [field54 |-> "1"] ],
                  [ indexedArg171 \in {"2"} |-> [field54 |-> "2"] ],
                  [ indexedArg172 \in {"3"} |-> [field54 |-> "3"] ] } |->
                FALSE
            ])[
          [ terminalArg173 \in { "1", "2", "3" } |-> [field54 |-> ""] ]
        ]
        THEN 1
        ELSE 1)
          >= 1)
        THEN <<FALSE>>
        ELSE <<FALSE>>)[
          1
        ]
        /\ var0' = [field0 |-> [ terminalArg81 \in { TRUE, FALSE } |-> 1 ]]
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  \A q9 \in {<<
    [
      arg10 \in Int |->
        label11(arg10) ::
          (Head([
            (Tail((Tail((CHOOSE bound12 \in {(SubSeq((Head((CASE \E q13 \in { (CASE Head((label14 ::
                    [
                      (label15 ::
                        (IF CASE arg10
                            >= (IF [field22 |-> FALSE]["field22"]
                              <=> FALSE /\ FALSE
                            THEN label16 :: step
                            ELSE (CHOOSE bound17 \in { 1, 2, 3 }: FALSE)
                              \div (LET (*
                                @type: (() => Str);
                              *)
                              LocalOp18 == ""
                              IN
                              step))
                              - -step
                            -> Head((IF (Head((CHOOSE bound19 \in { <<
                                <<
                                  [field23 |-> <<"value1_OF_MODEL", TRUE>>], 1, TRUE,
                                  1, <<"value1_OF_MODEL">>, 1
                                >>
                              >>,
                              <<
                                <<
                                  [field23 |-> <<"value2_OF_MODEL", FALSE>>], 2,
                                  FALSE, 2, <<"value2_OF_MODEL">>, 2
                                >>
                              >>,
                              <<
                                <<
                                  [field23 |-> <<"value3_OF_MODEL", TRUE>>], 3, TRUE,
                                  3, <<"value3_OF_MODEL">>, 3
                                >>
                              >> }:
                              FALSE)))[
                              3
                            ]
                            THEN (Head(<<
                              [ indexedArg20 \in {"1"} |-> <<"1", <<TRUE>>>> ], [
                                indexedArg21 \in {"2"} |->
                                  <<"2", <<FALSE>>>>
                              ], [
                                indexedArg22 \in {"3"} |->
                                  <<"3", <<TRUE>>>>
                              ]
                            >>))[
                              (LET (*@type: (() => Str); *) LocalOp23 == "" IN
                              "")
                            ][
                              2
                            ]
                            ELSE [
                              <<>> EXCEPT
                                ![<<1>>[1] - (IF FALSE THEN arg10 ELSE step)] =
                                  Head((IF FALSE
                                  THEN <<TRUE, FALSE>>
                                  ELSE <<TRUE, FALSE>>))
                            ]))
                          [] CHOOSE bound24 \in { ([
                              arg25 \in {TRUE} |->
                                arg25
                            ][
                              <<FALSE>>[1]
                            ]
                              <=> arg10 < -1),
                            (({<<"default_OF_MODEL", "">>}
                              \subseteq {<<"default_OF_MODEL", "">>})
                              \notin {(arg10 > step)}),
                            (Head(<<<<1>>>>)
                              /= Append((Head(<<<<1>>>>)), [
                                terminalArg26 \in {{"1"}} |->
                                  1
                              ][
                                {"1"}
                              ])),
                            (LET (*
                              @type: (({ field24: Set(Set(Str)) }, Bool, (Int -> Int)) => { field25: Str, field26: Str, field27: Seq(Str) });
                            *)
                            LocalOp30(parameter27, parameter28, parameter29) ==
                              [
                                (IF FALSE
                                THEN [field25 |-> "",
                                  field26 |-> "",
                                  field27 |-> <<"1">>]
                                ELSE [field25 |-> "",
                                  field26 |-> "",
                                  field27 |-> <<"1">>]) EXCEPT
                                  !["field25"] =
                                    LET (*
                                      @type: (((Int -> <<(Int -> Bool)>>), ({ field28: Int, field29: Set(Str), field30: <<Bool, MODEL, Str, Bool, Int, Bool, Int>> } -> Str), { field31: Int, field32: Bool, field33: <<(Int -> MODEL), MODEL, Bool, <<Int>>, { field34: Str }, Int>> }) => <<MODEL>>);
                                    *)
                                    LocalOp34(parameter31, parameter32, parameter33) ==
                                      <<"default_OF_MODEL">>
                                    IN
                                    ""
                              ]
                            IN
                            LET (*
                              @type: (() => Bool);
                            *)
                            LocalOp35 == CHOOSE bound36 \in {TRUE}: bound36
                            IN
                            arg10 <= step),
                            (FALSE) }:
                            FALSE
                            -> FALSE
                        THEN [field20 |->
                            [field13 |-> { TRUE, FALSE },
                              field14 |-> "default_OF_MODEL",
                              field15 |-> 1,
                              field16 |-> "default_OF_MODEL",
                              field17 |-> FALSE,
                              field18 |-> [field19 |-> ""]],
                          field21 |-> <<1, 2, 3>>]
                        ELSE [field20 |->
                            [field13 |-> { TRUE, FALSE },
                              field14 |-> "default_OF_MODEL",
                              field15 |-> arg10,
                              field16 |-> "default_OF_MODEL",
                              field17 |-> FALSE,
                              field18 |-> [field19 |-> ""]],
                          field21 |-> <<1, 2, 3>>])[
                          "field21"
                        ]) EXCEPT
                        ![step] = 1
                    ]))
                    < arg10
                    -> "default_OF_MODEL"),
                "default_OF_MODEL",
                "default_OF_MODEL",
                "default_OF_MODEL",
                "default_OF_MODEL",
                "default_OF_MODEL",
                "default_OF_MODEL" }:
                FALSE
                -> <<
                  [field12 |-> <<[ indexedArg37 \in {<<1>>} |-> <<1>> ]>>], [field12 |->
                      <<[ indexedArg38 \in {<<2>>} |-> <<2>> ]>>], [field12 |->
                      <<[ indexedArg39 \in {<<3>>} |-> <<3>> ]>>]
                >>)))[
              "field12"
            ], step, 1))}:
              FALSE))))) EXCEPT
              ![arg10] =
                [ terminalArg40 \in { <<1>>, <<2>>, <<3>> } |-> <<1, 2, 3>> ]
          ]))
    ]
  >>[
    1
  ]}:
    FALSE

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
