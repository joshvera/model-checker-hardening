------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: Str, field1: Set(MODEL) };
  *)
  var0

VARIABLE
  (*
    @type: Bool;
  *)
  var1

VARIABLE
  (*
    @type: Set({ field2: { field3: MODEL, field4: Bool, field5: Str, field6: MODEL }, field7: { field8: Str, field9: Bool } });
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
Act74(actionArg73) ==
  var0'
      = (CHOOSE bound75 \in { (CHOOSE bound76 \in {[field0 |-> "",
          field1 |->
            Head((Tail([
              <<>> EXCEPT
                ![CHOOSE bound77 \in (CASE { (label78 ::
                      (label79 ::
                        (Head(<<[ terminalArg80 \in { 1, 2, 3 } |-> <<"">> ]>>))[
                          (CHOOSE bound81 \in { ((CHOOSE bound82 \in {
                              filtered83 \in
                                (LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp84 ==
                                  CASE (LET (*
                                      @type: ((<<Set(Str), (<<Bool>> -> { field47: MODEL }), Bool, Int>>) => Int);
                                    *)
                                    LocalOp86(parameter85) == 1
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp87 ==
                                      (CHOOSE bound88 \in {(IF FALSE
                                      THEN [field48 |-> 1,
                                        field49 |-> actionArg73,
                                        field50 |-> <<"1">>]
                                      ELSE [field48 |-> 1,
                                        field49 |-> "default_OF_MODEL",
                                        field50 |-> <<"1">>])}:
                                        [ terminalArg89 \in {"1"} |-> 1 ][""]
                                          \in DOMAIN (<<
                                            {"1"}, [
                                              terminalArg90 \in {<<TRUE>>} |->
                                                [field47 |-> actionArg73]
                                            ], var1, 1
                                          >>))[
                                        "field48"
                                      ]
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp91 == LocalOp87
                                    IN
                                    LET (*
                                      @type: (((({ field51: Seq(MODEL), field52: Int, field53: <<MODEL, MODEL>> }) => Set(<<Str, MODEL>>)), Bool) => Int);
                                    *)
                                    LocalOp94(parameter92(_), parameter93) ==
                                      Len((Tail((CHOOSE bound95 \in {<<1>>}:
                                        parameter93))))
                                        \div (LET (*
                                          @type: (() => (<<Str, { field54: <<Bool>> }, Bool, <<Int>>, <<<<MODEL>>, <<Bool, MODEL>>>>, Str>> -> Seq(Int)));
                                        *)
                                        LocalOp96 ==
                                          [
                                            terminalArg97 \in
                                              {<<
                                                "1", [field54 |-> <<TRUE>>], TRUE,
                                                <<1>>, <<
                                                  <<"value1_OF_MODEL">>, <<
                                                    TRUE, "value1_OF_MODEL"
                                                  >>
                                                >>, "1"
                                              >>} |->
                                              <<1>>
                                          ]
                                        IN
                                        [
                                          terminalArg98 \in
                                            {<<
                                              "1", [field54 |-> <<TRUE>>], TRUE,
                                              <<1>>, <<
                                                <<"value1_OF_MODEL">>, <<
                                                  TRUE, "value1_OF_MODEL"
                                                >>
                                              >>, "1"
                                            >>} |->
                                            <<1>>
                                        ])[
                                          (CASE var1
                                              -> <<
                                                "", [field54 |-> <<FALSE>>], parameter93,
                                                <<1>>, <<
                                                  <<"default_OF_MODEL">>, <<
                                                    var1, actionArg73
                                                  >>
                                                >>, ""
                                              >>
                                            [] OTHER
                                              -> <<
                                                "", [field54 |-> <<FALSE>>], parameter93,
                                                <<1>>, <<
                                                  <<"default_OF_MODEL">>, <<
                                                    var1, actionArg73
                                                  >>
                                                >>, ""
                                              >>)
                                        ][
                                          (Head([
                                            terminalArg99 \in
                                              {<<<<<<"1", "1">>>>>>} |->
                                              <<1>>
                                          ][
                                            <<<<<<"1", "1">>>>>>
                                          ]))
                                        ]
                                    IN
                                    LET (*
                                      @type: ((Bool) => MODEL);
                                    *)
                                    LocalOp101(parameter100) ==
                                      <<
                                        <<
                                          [
                                            indexedArg102 \in {<<"1">>} |->
                                              "1"
                                          ], "value1_OF_MODEL", [field3 |->
                                              "value1_OF_MODEL",
                                            field4 |-> TRUE,
                                            field5 |-> "1",
                                            field6 |-> "value1_OF_MODEL"]
                                        >>
                                      >>[
                                        (1 + 1)
                                      ][
                                        3
                                      ][
                                        "field6"
                                      ]
                                    IN
                                    (LET (*
                                      @type: (({ field51: Seq(MODEL), field52: Int, field53: <<MODEL, MODEL>> }) => Set(<<Str, MODEL>>));
                                    *)
                                    Lambda104(parameter103) ==
                                      {<<"1", "value1_OF_MODEL">>}
                                    IN
                                    LocalOp94(Lambda104, (<<TRUE>> \o <<TRUE>>)[
                                      (CASE FALSE -> 1)
                                    ]))
                                      \div ((LET (*
                                        @type: (() => { field55: Int, field56: Seq(Str) });
                                      *)
                                      LocalOp105 ==
                                        CASE var1
                                            -> [field55 |-> 1,
                                              field56 |-> <<"1">>]
                                          [] FALSE
                                            -> [field55 |-> 1,
                                              field56 |-> <<"1">>]
                                          [] var1
                                            -> [field55 |-> 1,
                                              field56 |-> <<"1">>]
                                      IN
                                      LET (*
                                        @type: ((Seq(MODEL), Int, Int, <<Bool, Str, <<Str>>, Int, Bool, <<Str, (Int -> Bool), (MODEL -> Str)>>>>) => Int);
                                      *)
                                      LocalOp110(parameter106, parameter107, parameter108,
                                      parameter109) ==
                                        parameter108 * 1
                                      IN
                                      1 + 1)
                                        * (SubSeq(<<1>>, 1, 1))[
                                          <<
                                            {"1"}, [
                                              terminalArg111 \in {<<TRUE>>} |->
                                                [field47 |-> "default_OF_MODEL"]
                                            ], FALSE, 1
                                          >>[
                                            4
                                          ]
                                        ]))
                                      < (CASE \A q112 \in Head((Append(<<
                                          {[field57 |->
                                              [ indexedArg113 \in {TRUE} |-> 1 ],
                                            field58 |-> {<<"value1_OF_MODEL">>}]}
                                        >>, {[field57 |->
                                            [ indexedArg114 \in {TRUE} |-> 1 ],
                                          field58 |-> {<<"value1_OF_MODEL">>}]}))):
                                          \E q115 \in {<<"value1_OF_MODEL">>}
                                            \intersect {<<"value1_OF_MODEL">>}:
                                            TRUE
                                          -> Cardinality({<<
                                            <<"value1_OF_MODEL">>
                                          >>})
                                            % (LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp116 ==
                                              [field59 |-> 1,
                                                field60 |-> "",
                                                field61 |-> actionArg73,
                                                field62 |-> ""][
                                                "field59"
                                              ]
                                            IN
                                            LET (*
                                              @type: (() => Bool);
                                            *)
                                            LocalOp117 == var1
                                            IN
                                            1 \div 1)
                                        [] OTHER
                                          -> Len((Append((Append(<<"1">>, "")), (CHOOSE bound118 \in
                                          {"1"}:
                                            var1)))))
                                        \div (-(LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp119 ==
                                          <<
                                            <<
                                              1, "1", "value1_OF_MODEL", [
                                                indexedArg120 \in {1} |->
                                                  [field63 |-> "1"]
                                              ]
                                            >>
                                          >>[
                                            1
                                          ][
                                            1
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => { field64: Seq(Int), field65: Seq(<<Str, Str>>) });
                                        *)
                                        LocalOp121 ==
                                          CHOOSE bound122 \in {}: 1 \in {1}
                                        IN
                                        CASE FALSE -> IF var1 THEN 1 ELSE 1
                                          [] OTHER -> LocalOp119))
                                      -> IF var1
                                      THEN ((CHOOSE bound123 \in {1}:
                                        [
                                          terminalArg124 \in
                                            {[
                                              indexedArg125 \in {TRUE} |->
                                                [field66 |-> TRUE,
                                                  field67 |-> "value1_OF_MODEL",
                                                  field68 |-> {TRUE}]
                                            ]} |->
                                            FALSE
                                        ][
                                          [
                                            terminalArg126 \in {TRUE} |->
                                              [field66 |-> var1,
                                                field67 |-> "default_OF_MODEL",
                                                field68 |-> {TRUE}]
                                          ]
                                        ])
                                        \div (IF var1
                                        THEN LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp127 == 1
                                        IN
                                        1
                                        ELSE [ terminalArg128 \in {"1"} |-> 1 ][
                                          ""
                                        ])
                                        - ((1 \div 1) * (1 - 1))
                                          ^ (Head(<<<<1>>>>))[(Len(<<TRUE>>))])
                                        - (CHOOSE bound129 \in {(Head(<<<<1>>>>[
                                          1
                                        ]))}:
                                          Head((IF CASE FALSE -> var1
                                            [] FALSE -> var1
                                            [] FALSE -> var1
                                            [] OTHER -> FALSE
                                          THEN <<TRUE>>
                                          ELSE <<TRUE>>)))
                                      ELSE 1
                                IN
                                {1}):
                                var1
                            }:
                              FALSE)
                              ^ 1
                              \div 1),
                            1,
                            1 }:
                            var1)
                        ][
                          1
                        ])),
                    "",
                    "",
                    "",
                    "" }
                    \subseteq { "1", "2", "3" }
                    -> <<<<{1}, {2}, {3}>>>>)[
                  1
                ][
                  1
                ]:
                  FALSE] =
                  { "value1_OF_MODEL", "value2_OF_MODEL" }
            ])))]}:
          var1),
        var0,
        [field0 |-> "", field1 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }],
        var0 }:
        FALSE)
    /\ UNCHANGED var2

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = Head((LET (*
        @type: ((Str, (MODEL -> Bool), MODEL) => Set(MODEL));
      *)
      LocalOp133(parameter130, parameter131, parameter132) ==
        { parameter132,
          parameter132,
          (CHOOSE bound134 \in (SubSeq(<<>>, (CASE parameter130
              \notin (label135 ::
                { (CASE Head((Head((LET (*
                      @type: (() => Int);
                    *)
                    LocalOp136 == -1
                    IN
                    CHOOSE bound137 \in { [
                        [
                          terminalArg138 \in
                            {{[
                              indexedArg139 \in {"value1_OF_MODEL"} |->
                                "value1_OF_MODEL"
                            ]}} |->
                            [
                              terminalArg140 \in {<<TRUE>>} |->
                                [field80 |->
                                    <<
                                      <<
                                        [field73 |->
                                            [field74 |-> TRUE,
                                              field75 |-> 1,
                                              field76 |-> TRUE,
                                              field77 |-> TRUE,
                                              field78 |-> TRUE],
                                          field79 |->
                                            [ indexedArg141 \in {"1"} |-> "1" ]],
                                        {<<TRUE, "value1_OF_MODEL">>}, "1", <<
                                          TRUE
                                        >>
                                      >>
                                    >>]
                            ]
                        ] EXCEPT
                          ![{(IF (CASE label142 ::
                              (IF parameter130 /= ""
                              THEN IsFiniteSet({1})
                              ELSE CHOOSE bound143 \in {TRUE}: bound143)
                              -> CHOOSE bound144 \in {<<<<TRUE>>>>[1]}:
                                LET (*
                                  @type: ((Str) => Bool);
                                *)
                                LocalOp146(parameter145) ==
                                  {"1"} \subseteq {"1"}
                                IN
                                label147(bound144) :: FALSE)[
                            (Len([
                              <<{"value1_OF_MODEL"}>> EXCEPT
                                ![LET (*
                                  @type: (() => { field82: <<Seq(Int), Int, Set(Str), <<Bool, Str, Bool, MODEL>>>>, field83: Int, field84: ({ field85: Int, field86: MODEL } -> { field87: MODEL }), field88: (<<Int>> -> Str) });
                                *)
                                LocalOp148 ==
                                  [field82 |->
                                      <<
                                        <<1>>, 1, {"1"}, <<
                                          FALSE, parameter130, FALSE, "default_OF_MODEL"
                                        >>
                                      >>,
                                    field83 |-> 1,
                                    field84 |->
                                      [
                                        terminalArg149 \in
                                          {[field85 |-> 1,
                                            field86 |-> "value1_OF_MODEL"]} |->
                                          [field87 |-> parameter132]
                                      ],
                                    field88 |->
                                      [ terminalArg150 \in {<<1>>} |-> "" ]]
                                IN
                                1] =
                                  { ("default_OF_MODEL"): mapped151 \in {"1"} }
                            ])
                              * Len((label152 ::
                                (CHOOSE bound153 \in {<<
                                  [field89 |-> <<<<1>>>>]
                                >>}:
                                  FALSE))))
                          ]
                          THEN [field81 |->
                              [
                                terminalArg154 \in {"value1_OF_MODEL"} |->
                                  parameter132
                              ]]
                          ELSE [
                            (Head((IF FALSE
                            THEN <<
                              [
                                indexedArg155 \in {[field91 |-> TRUE]} |->
                                  [
                                    indexedArg156 \in {[field90 |-> TRUE]} |->
                                      [field81 |->
                                          [
                                            indexedArg157 \in
                                              {"value1_OF_MODEL"} |->
                                              "value1_OF_MODEL"
                                          ]]
                                  ]
                              ]
                            >>
                            ELSE <<
                              [
                                indexedArg158 \in {[field91 |-> TRUE]} |->
                                  [
                                    indexedArg159 \in {[field90 |-> TRUE]} |->
                                      [field81 |->
                                          [
                                            indexedArg160 \in
                                              {"value1_OF_MODEL"} |->
                                              "value1_OF_MODEL"
                                          ]]
                                  ]
                              ]
                            >>)))[
                              (Head((label161 :: <<[field91 |-> TRUE]>>)))
                            ] EXCEPT
                              ![<<[field90 |-> FALSE]>>[1]] =
                                LET (*
                                  @type: (((Seq((Str -> Int)) -> MODEL), ((Int) => (Int -> (Str -> Bool)))) => MODEL);
                                *)
                                LocalOp164(parameter162, parameter163(_)) ==
                                  parameter132
                                IN
                                [field81 |->
                                    [
                                      terminalArg165 \in {"value1_OF_MODEL"} |->
                                        "default_OF_MODEL"
                                    ]]
                          ][
                            (label166 ::
                              [
                                (label167 ::
                                  [
                                    terminalArg168 \in {TRUE} |->
                                      [field90 |-> FALSE]
                                  ][
                                    FALSE
                                  ]) EXCEPT
                                  !["field90"] =
                                    LocalOp136
                                      \in { filtered169 \in {1}: FALSE }
                              ])
                          ])[
                            "field81"
                          ]}] =
                            Head((CASE (Append(((LET (*
                                @type: (((Set(Set(Bool)) -> Str), <<Set(Seq(Bool)), Set(Seq(MODEL)), Seq(<<MODEL, Bool>>)>>) => Int);
                              *)
                              LocalOp172(parameter170, parameter171) ==
                                CHOOSE bound173 \in {1}: FALSE
                              IN
                              Append((LET (*
                                @type: ((MODEL, Str, { field92: ({ field93: Int, field94: Bool } -> Seq(Str)) }) => Seq(MODEL));
                              *)
                              LocalOp177(parameter174, parameter175, parameter176) ==
                                [
                                  terminalArg178 \in {<<"value1_OF_MODEL">>} |->
                                    <<"value1_OF_MODEL">>
                                ][
                                  <<parameter174>>
                                ]
                              IN
                              [
                                terminalArg179 \in
                                  {[field95 |-> {<<"value1_OF_MODEL">>}]} |->
                                  <<<<TRUE>>>>
                              ][
                                [field95 |-> {<<"value1_OF_MODEL">>}]
                              ]), <<>>))), [
                                (<<>> \o Head(<<<<TRUE>>>>)) EXCEPT
                                  ![(CASE FALSE
                                      -> [
                                        terminalArg180 \in {"value1_OF_MODEL"} |->
                                          1
                                      ]
                                    [] OTHER
                                      -> [
                                        terminalArg181 \in {"value1_OF_MODEL"} |->
                                          1
                                      ])[
                                    (LET (*
                                      @type: ((((Str) => Bool), (Int -> MODEL), Str, Seq(Int), { field96: Set(<<Str, MODEL, MODEL, Bool, Bool>>), field97: MODEL }, Str) => { field98: MODEL });
                                    *)
                                    LocalOp188(parameter182(_), parameter183, parameter184,
                                    parameter185, parameter186, parameter187) ==
                                      [field98 |-> "default_OF_MODEL"]
                                    IN
                                    parameter132)
                                  ]] =
                                    parameter132
                                      \notin {"value1_OF_MODEL"}
                                        \ {"value1_OF_MODEL"}
                              ]))[
                                (((LET (*
                                  @type: ((Set({ field99: Seq(Str) })) => Int);
                                *)
                                LocalOp190(parameter189) == 1
                                IN
                                1)
                                  \div 1)
                                  ^ 1)
                              ][
                                1
                              ]
                                -> <<
                                  [
                                    indexedArg191 \in {<<TRUE>>} |->
                                      [field80 |->
                                          <<
                                            <<
                                              [field73 |->
                                                  [field74 |-> TRUE,
                                                    field75 |-> 1,
                                                    field76 |-> TRUE,
                                                    field77 |-> TRUE,
                                                    field78 |-> TRUE],
                                                field79 |->
                                                  [
                                                    indexedArg192 \in {"1"} |->
                                                      "1"
                                                  ]], {<<
                                                TRUE, "value1_OF_MODEL"
                                              >>}, "1", <<TRUE>>
                                            >>
                                          >>]
                                  ]
                                >>))
                      ],
                      [
                        terminalArg193 \in
                          {{[
                            indexedArg194 \in {"value1_OF_MODEL"} |->
                              "value1_OF_MODEL"
                          ]}} |->
                          [
                            terminalArg195 \in {<<TRUE>>} |->
                              [field80 |->
                                  <<
                                    <<
                                      [field73 |->
                                          [field74 |-> TRUE,
                                            field75 |-> 1,
                                            field76 |-> TRUE,
                                            field77 |-> TRUE,
                                            field78 |-> TRUE],
                                        field79 |->
                                          [ indexedArg196 \in {"1"} |-> "1" ]], {<<
                                        TRUE, "value1_OF_MODEL"
                                      >>}, "1", <<TRUE>>
                                    >>
                                  >>]
                          ]
                      ] }:
                      FALSE)[
                      { [
                          indexedArg197 \in {"value1_OF_MODEL"} |->
                            "value1_OF_MODEL"
                        ],
                        [
                          indexedArg198 \in {"value2_OF_MODEL"} |->
                            "value2_OF_MODEL"
                        ] }
                    ][
                      <<TRUE, FALSE>>
                    ][
                      "field80"
                    ]))[
                      4
                    ])
                      -> parameter130),
                  "",
                  parameter130,
                  "" })
              => FALSE
              -> [field71 |-> <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                field72 |-> 1])[
            "field72"
          ], 1))[
            1
          ]:
            FALSE),
          "default_OF_MODEL",
          parameter132,
          "default_OF_MODEL",
          parameter132 }
      IN
      <<
        [field69 |-> <<1, FALSE>>,
          field70 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }], <<
          [field0 |-> "1", field1 |-> {"value1_OF_MODEL"}], [field0 |-> "2",
            field1 |-> {"value2_OF_MODEL"}], [field0 |-> "3",
            field1 |-> {"value3_OF_MODEL"}]
        >>
      >>)[
        2
      ])
    /\ var1 = FALSE
    /\ var2
      = { [field2 |->
            [field3 |-> "value1_OF_MODEL",
              field4 |-> TRUE,
              field5 |-> "1",
              field6 |-> "value1_OF_MODEL"],
          field7 |-> [field8 |-> "1", field9 |-> TRUE]],
        [field2 |->
            [field3 |-> "value2_OF_MODEL",
              field4 |-> FALSE,
              field5 |-> "2",
              field6 |-> "value2_OF_MODEL"],
          field7 |-> [field8 |-> "2", field9 |-> FALSE]],
        [field2 |->
            [field3 |-> "value3_OF_MODEL",
              field4 |-> TRUE,
              field5 |-> "3",
              field6 |-> "value3_OF_MODEL"],
          field7 |-> [field8 |-> "3", field9 |-> TRUE]] }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam199 \in IF ~((Append((Append(<<
        FALSE, (LET (*
          @type: (() => { field100: MODEL, field101: Seq((Str -> Int)), field102: <<Bool, Str>>, field103: Set(Str), field104: (MODEL -> Int) });
        *)
        LocalOp200 ==
          [
            [field100 |-> "default_OF_MODEL",
              field101 |->
                <<
                  [ indexedArg201 \in {"1"} |-> 1 ], [
                    indexedArg202 \in {"2"} |->
                      2
                  ], [ indexedArg203 \in {"3"} |-> 3 ]
                >>,
              field102 |-> <<var1, "">>,
              field103 |-> { "1", "2", "3" },
              field104 |->
                [
                  terminalArg204 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                    1
                ]] EXCEPT
              !["field104"] =
                (Tail(<<
                  [field105 |-> "default_OF_MODEL"], FALSE, "default_OF_MODEL", <<
                    <<
                      <<TRUE, [ indexedArg205 \in {"value1_OF_MODEL"} |-> 1 ]>>
                    >>, <<
                      <<FALSE, [ indexedArg206 \in {"value2_OF_MODEL"} |-> 2 ]>>
                    >>, <<
                      <<TRUE, [ indexedArg207 \in {"value3_OF_MODEL"} |-> 3 ]>>
                    >>
                  >>
                >>[
                  4
                ]))[
                  (CASE (CASE (LET (*
                          @type: (() => <<Str, (Str -> Bool)>>);
                        *)
                        LocalOp208 ==
                          <<
                            "", [
                              terminalArg209 \in { "1", "2", "3" } |->
                                var1
                            ]
                          >>
                        IN
                        LET (*
                          @type: ((Int) => <<Bool>>);
                        *)
                        LocalOp211(parameter210) == <<((var1 <=> var1))>>
                        IN
                        LET (*
                          @type: (() => <<Bool>>);
                        *)
                        LocalOp212 ==
                          (CASE ~(Head((CASE [
                                (Append((<<
                                  [field108 |-> TRUE,
                                    field109 |-> "value1_OF_MODEL"], [field108 |->
                                      FALSE,
                                    field109 |-> "value2_OF_MODEL"]
                                >>
                                  \o <<
                                    [field108 |-> TRUE,
                                      field109 |-> "value1_OF_MODEL"], [field108 |->
                                        FALSE,
                                      field109 |-> "value2_OF_MODEL"]
                                  >>), [field108 |-> FALSE,
                                  field109 |-> "default_OF_MODEL"])) EXCEPT
                                  ![1 \div (1 % 1)] =
                                    CHOOSE bound213 \in [
                                      terminalArg214 \in
                                        { [ indexedArg215 \in {1} |-> <<1>> ],
                                          [ indexedArg216 \in {2} |-> <<2>> ],
                                          [ indexedArg217 \in {3} |-> <<3>> ] } |->
                                        { [field108 |-> TRUE,
                                            field109 |-> "value1_OF_MODEL"],
                                          [field108 |-> FALSE,
                                            field109 |-> "value2_OF_MODEL"] }
                                    ][
                                      [
                                        terminalArg218 \in { 1, 2, 3 } |->
                                          <<1, 2, 3>>
                                      ]
                                    ]:
                                      var1
                              ]
                                /= [field114 |-> "",
                                  field115 |-> [field113 |-> { TRUE, FALSE }],
                                  field116 |->
                                    [
                                      terminalArg219 \in { {1}, {2}, {3} } |->
                                        [field110 |-> 1,
                                          field111 |->
                                            <<
                                              [field108 |-> TRUE,
                                                field109 |-> "value1_OF_MODEL"],
                                              [field108 |-> FALSE,
                                                field109 |-> "value2_OF_MODEL"]
                                            >>,
                                          field112 |-> 1]
                                    ]][
                                  "field116"
                                ][
                                  { 1, 1, 1, 1, 1, 1 }
                                ][
                                  "field111"
                                ]
                                -> (IF Head(<<TRUE, FALSE>>)
                                  => <<
                                    <<"">>, <<1, <<"default_OF_MODEL", 1, 1>>>>
                                  >>
                                    /= <<
                                      <<"">>, <<
                                        1, <<"default_OF_MODEL", 1, 1>>
                                      >>
                                    >>
                                THEN CASE var1
                                    -> LET (*
                                      @type: ((MODEL) => (Set((<<Str>> -> MODEL)) -> <<(Int -> { field106: Str, field107: Int }), <<Seq(Int), Str>>, Bool>>));
                                    *)
                                    LocalOp221(parameter220) ==
                                      [
                                        terminalArg222 \in
                                          { {[
                                              indexedArg223 \in {<<"1">>} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg224 \in {<<"2">>} |->
                                                "value2_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg225 \in {<<"3">>} |->
                                                "value3_OF_MODEL"
                                            ]} } |->
                                          <<
                                            [
                                              terminalArg226 \in { 1, 2, 3 } |->
                                                [field106 |-> "",
                                                  field107 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, var1
                                          >>
                                      ]
                                    IN
                                    LET (*
                                      @type: ((Seq(MODEL), Str) => (Set((<<Str>> -> MODEL)) -> <<(Int -> { field106: Str, field107: Int }), <<Seq(Int), Str>>, Bool>>));
                                    *)
                                    LocalOp229(parameter227, parameter228) ==
                                      [
                                        terminalArg230 \in
                                          { {[
                                              indexedArg231 \in {<<"1">>} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg232 \in {<<"2">>} |->
                                                "value2_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg233 \in {<<"3">>} |->
                                                "value3_OF_MODEL"
                                            ]} } |->
                                          <<
                                            [
                                              terminalArg234 \in { 1, 2, 3 } |->
                                                [field106 |-> parameter228,
                                                  field107 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, FALSE
                                          >>
                                      ]
                                    IN
                                    [
                                      terminalArg235 \in
                                        { {[
                                            indexedArg236 \in {<<"1">>} |->
                                              "value1_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg237 \in {<<"2">>} |->
                                              "value2_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg238 \in {<<"3">>} |->
                                              "value3_OF_MODEL"
                                          ]} } |->
                                        <<
                                          [
                                            terminalArg239 \in { 1, 2, 3 } |->
                                              [field106 |-> "", field107 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>
                                    ]
                                ELSE IF CHOOSE bound240 \in { TRUE, FALSE }:
                                  var1
                                THEN <<
                                  "default_OF_MODEL", [
                                    terminalArg241 \in
                                      { {[
                                          indexedArg242 \in {<<"1">>} |->
                                            "value1_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg243 \in {<<"2">>} |->
                                            "value2_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg244 \in {<<"3">>} |->
                                            "value3_OF_MODEL"
                                        ]} } |->
                                      <<
                                        [
                                          terminalArg245 \in { 1, 2, 3 } |->
                                            [field106 |-> "", field107 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, var1
                                      >>
                                  ], FALSE
                                >>[
                                  2
                                ]
                                ELSE [
                                  [
                                    terminalArg246 \in
                                      { {[
                                          indexedArg247 \in {<<"1">>} |->
                                            "value1_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg248 \in {<<"2">>} |->
                                            "value2_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg249 \in {<<"3">>} |->
                                            "value3_OF_MODEL"
                                        ]} } |->
                                      <<
                                        [
                                          terminalArg250 \in { 1, 2, 3 } |->
                                            [field106 |-> "", field107 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, var1
                                      >>
                                  ] EXCEPT
                                    ![{ [
                                        indexedArg251 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg252 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg253 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }] =
                                      <<
                                        [
                                          terminalArg254 \in { 1, 2, 3 } |->
                                            [field106 |-> "", field107 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, FALSE
                                      >>
                                ])[
                                  (CHOOSE bound255 \in { (IF var1
                                    THEN { [
                                        indexedArg256 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg257 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg258 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }
                                    ELSE { [
                                        indexedArg259 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg260 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg261 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }),
                                    {[
                                      terminalArg262 \in
                                        { <<"1">>, <<"2">>, <<"3">> } |->
                                        "default_OF_MODEL"
                                    ]},
                                    {
                                      ([
                                        terminalArg269 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          "default_OF_MODEL"
                                      ]):
                                        mapped263 \in { 1, 2, 3 },
                                        mapped264 \in { "1", "2", "3" },
                                        mapped265 \in
                                          { [ indexedArg266 \in {1} |-> TRUE ],
                                            [ indexedArg267 \in {2} |-> FALSE ],
                                            [ indexedArg268 \in {3} |-> TRUE ] }
                                    } }:
                                    FALSE)
                                ]
                              [] CHOOSE bound270 \in UNION (SUBSET ({})):
                                [field118 |-> <<"1", "2", "3">>,
                                  field119 |-> <<TRUE, FALSE>>,
                                  field120 |-> <<1, 2, 3>>,
                                  field121 |-> "default_OF_MODEL",
                                  field122 |-> [field117 |-> "default_OF_MODEL"]][
                                  "field119"
                                ][
                                  [
                                    terminalArg271 \in
                                      { <<
                                          <<
                                            [ indexedArg272 \in {"1"} |-> "1" ]
                                          >>
                                        >>,
                                        <<
                                          <<
                                            [ indexedArg273 \in {"2"} |-> "2" ]
                                          >>
                                        >>,
                                        <<
                                          <<
                                            [ indexedArg274 \in {"3"} |-> "3" ]
                                          >>
                                        >> } |->
                                      1
                                  ][
                                    <<
                                      <<[ indexedArg275 \in {"1"} |-> "1" ]>>, <<
                                        [ indexedArg276 \in {"2"} |-> "2" ]
                                      >>, <<
                                        [ indexedArg277 \in {"3"} |-> "3" ]
                                      >>
                                    >>
                                  ]
                                ]
                                  = (<<
                                    { [field123 |-> "1"],
                                      [field123 |-> "2"],
                                      [field123 |-> "3"] }
                                  >>[
                                    1
                                  ]
                                    \notin [field124 |->
                                        { {[field123 |-> "1"]},
                                          {[field123 |-> "2"]},
                                          {[field123 |-> "3"]} }][
                                      "field124"
                                    ])
                                -> (LET (*
                                  @type: ((Str) => <<<<(Int -> { field106: Str, field107: Int }), <<Seq(Int), Str>>, Bool>>>>);
                                *)
                                LocalOp279(parameter278) ==
                                  IF CHOOSE bound280 \in { TRUE, FALSE }: FALSE
                                  THEN [
                                    <<
                                      <<
                                        [
                                          terminalArg281 \in { 1, 2, 3 } |->
                                            [field106 |-> parameter278,
                                              field107 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, FALSE
                                      >>
                                    >> EXCEPT
                                      ![1] =
                                        <<
                                          [
                                            terminalArg282 \in { 1, 2, 3 } |->
                                              [field106 |-> parameter278,
                                                field107 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>
                                  ]
                                  ELSE <<
                                    <<
                                      [
                                        terminalArg283 \in { 1, 2, 3 } |->
                                          [field106 |-> parameter278,
                                            field107 |-> 1]
                                      ], <<<<1, 2, 3>>, "">>, FALSE
                                    >>
                                  >>
                                IN
                                LET (*
                                  @type: (() => <<<<(Int -> { field106: Str, field107: Int }), <<Seq(Int), Str>>, Bool>>>>);
                                *)
                                LocalOp284 ==
                                  Head((Tail(<<
                                    <<
                                      <<
                                        [
                                          indexedArg285 \in {1} |->
                                            [field106 |-> "1", field107 |-> 1]
                                        ], <<<<1>>, "1">>, TRUE
                                      >>
                                    >>, <<
                                      <<
                                        [
                                          indexedArg286 \in {2} |->
                                            [field106 |-> "2", field107 |-> 2]
                                        ], <<<<2>>, "2">>, FALSE
                                      >>
                                    >>, <<
                                      <<
                                        [
                                          indexedArg287 \in {3} |->
                                            [field106 |-> "3", field107 |-> 3]
                                        ], <<<<3>>, "3">>, TRUE
                                      >>
                                    >>
                                  >>)))
                                IN
                                [
                                  terminalArg288 \in
                                    { [field129 |-> 1,
                                        field130 |-> "value1_OF_MODEL",
                                        field131 |-> "value1_OF_MODEL",
                                        field132 |-> "value1_OF_MODEL",
                                        field133 |-> 1,
                                        field134 |->
                                          [
                                            indexedArg289 \in {<<"1">>} |->
                                              "1"
                                          ],
                                        field135 |-> [field136 |-> 1]],
                                      [field129 |-> 2,
                                        field130 |-> "value2_OF_MODEL",
                                        field131 |-> "value2_OF_MODEL",
                                        field132 |-> "value2_OF_MODEL",
                                        field133 |-> 2,
                                        field134 |->
                                          [
                                            indexedArg290 \in {<<"2">>} |->
                                              "2"
                                          ],
                                        field135 |-> [field136 |-> 2]],
                                      [field129 |-> 3,
                                        field130 |-> "value3_OF_MODEL",
                                        field131 |-> "value3_OF_MODEL",
                                        field132 |-> "value3_OF_MODEL",
                                        field133 |-> 3,
                                        field134 |->
                                          [
                                            indexedArg291 \in {<<"3">>} |->
                                              "3"
                                          ],
                                        field135 |-> [field136 |-> 3]] } |->
                                    [field125 |-> 1,
                                      field126 |-> "default_OF_MODEL",
                                      field127 |-> 1,
                                      field128 |->
                                        <<
                                          <<
                                            [
                                              terminalArg292 \in { 1, 2, 3 } |->
                                                [field106 |-> "",
                                                  field107 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, var1
                                          >>
                                        >>]
                                ][
                                  [field129 |-> 1,
                                    field130 |-> "default_OF_MODEL",
                                    field131 |-> "default_OF_MODEL",
                                    field132 |-> "default_OF_MODEL",
                                    field133 |-> 1,
                                    field134 |->
                                      [
                                        terminalArg293 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          ""
                                      ],
                                    field135 |-> [field136 |-> 1]]
                                ][
                                  "field128"
                                ])[
                                  1
                                ]
                              [] IsFiniteSet((IF <<FALSE>>[1]
                              THEN DOMAIN Head(<<
                                [
                                  indexedArg294 \in {{TRUE}} |->
                                    [
                                      indexedArg295 \in {"value1_OF_MODEL"} |->
                                        {[
                                          indexedArg296 \in {"1"} |->
                                            "value1_OF_MODEL"
                                        ]}
                                    ]
                                ], [
                                  indexedArg297 \in {{FALSE}} |->
                                    [
                                      indexedArg298 \in {"value2_OF_MODEL"} |->
                                        {[
                                          indexedArg299 \in {"2"} |->
                                            "value2_OF_MODEL"
                                        ]}
                                    ]
                                ], [
                                  indexedArg300 \in {{TRUE}} |->
                                    [
                                      indexedArg301 \in {"value3_OF_MODEL"} |->
                                        {[
                                          indexedArg302 \in {"3"} |->
                                            "value3_OF_MODEL"
                                        ]}
                                    ]
                                ]
                              >>)
                              ELSE {
                                filtered303 \in
                                  { { TRUE, FALSE }, { TRUE, FALSE } }:
                                  var1
                              }))
                                -> LET (*
                                  @type: (() => <<(Int -> { field106: Str, field107: Int }), <<Seq(Int), Str>>, Bool>>);
                                *)
                                LocalOp304 ==
                                  (IF FALSE
                                  THEN <<
                                    [field137 |->
                                        <<
                                          [
                                            terminalArg305 \in { 1, 2, 3 } |->
                                              [field106 |-> "", field107 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>]
                                  >>
                                  ELSE <<
                                    [field137 |->
                                        <<
                                          [
                                            terminalArg306 \in { 1, 2, 3 } |->
                                              [field106 |-> "", field107 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, FALSE
                                        >>]
                                  >>)[
                                    1
                                  ][
                                    "field137"
                                  ]
                                IN
                                LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp307 ==
                                  <<
                                    [field138 |-> <<"1", "2", "3">>], "", 1, ""
                                  >>[
                                    3
                                  ]
                                    ^ (1 * 1)
                                IN
                                (CHOOSE bound308 \in { [
                                    indexedArg309 \in {{<<TRUE>>}} |->
                                      <<
                                        [
                                          indexedArg310 \in {1} |->
                                            [field106 |-> "1", field107 |-> 1]
                                        ], <<<<1>>, "1">>, TRUE
                                      >>
                                  ],
                                  [
                                    indexedArg311 \in {{<<FALSE>>}} |->
                                      <<
                                        [
                                          indexedArg312 \in {2} |->
                                            [field106 |-> "2", field107 |-> 2]
                                        ], <<<<2>>, "2">>, FALSE
                                      >>
                                  ],
                                  [
                                    indexedArg313 \in {{<<TRUE>>}} |->
                                      <<
                                        [
                                          indexedArg314 \in {3} |->
                                            [field106 |-> "3", field107 |-> 3]
                                        ], <<<<3>>, "3">>, TRUE
                                      >>
                                  ] }:
                                  var1)[
                                  <<{ <<TRUE>>, <<FALSE>> }, FALSE>>[1]
                                ]
                              [] OTHER
                                -> [
                                  <<
                                    [
                                      [
                                        [
                                          [
                                            [field143 |-> <<"1", "2", "3">>,
                                              field144 |->
                                                { [field140 |-> "1",
                                                    field141 |-> TRUE,
                                                    field142 |-> 1],
                                                  [field140 |-> "2",
                                                    field141 |-> FALSE,
                                                    field142 |-> 2],
                                                  [field140 |-> "3",
                                                    field141 |-> TRUE,
                                                    field142 |-> 3] },
                                              field145 |->
                                                [
                                                  terminalArg318 \in { 1, 2, 3 } |->
                                                    [field106 |-> "",
                                                      field107 |-> 1]
                                                ]][
                                              "field145"
                                            ] EXCEPT
                                              ![Len(<<
                                                <<{"1"}, [field139 |-> 1], 1>>, <<
                                                  {"2"}, [field139 |-> 2], 2
                                                >>, <<
                                                  {"3"}, [field139 |-> 3], 3
                                                >>
                                              >>)] =
                                                CHOOSE bound315 \in { [field106 |->
                                                      "1",
                                                    field107 |-> 1],
                                                  [field106 |-> "2",
                                                    field107 |-> 2],
                                                  [field106 |-> "3",
                                                    field107 |-> 3] }:
                                                  var1
                                          ] EXCEPT
                                            ![-1] =
                                              IF FALSE
                                              THEN [field106 |-> "",
                                                field107 |-> 1]
                                              ELSE [field106 |-> "",
                                                field107 |-> 1]
                                        ] EXCEPT
                                          ![1 - 1] =
                                            CHOOSE bound316 \in { [field106 |->
                                                  "1",
                                                field107 |-> 1],
                                              [field106 |-> "2", field107 |-> 2],
                                              [field106 |-> "3", field107 |-> 3]
                                            }:
                                              var1
                                      ] EXCEPT
                                        ![<<1, 2, 3>>[1]] =
                                          [
                                            terminalArg317 \in { 1, 2, 3 } |->
                                              [field106 |-> "", field107 |-> 1]
                                          ][
                                            1
                                          ]
                                    ], (CASE CHOOSE bound319 \in { TRUE, FALSE }:
                                        FALSE
                                        -> [
                                          terminalArg320 \in { 1, 2, 3 } |->
                                            <<<<1, 2, 3>>, "">>
                                        ][
                                          1
                                        ]), (\E q321 \in { [field146 |->
                                          [ indexedArg322 \in {{TRUE}} |-> 1 ]],
                                      [field146 |->
                                          [ indexedArg323 \in {{FALSE}} |-> 2 ]],
                                      [field146 |->
                                          [ indexedArg324 \in {{TRUE}} |-> 3 ]] }:
                                      var1)
                                  >> EXCEPT
                                    ![1] =
                                      [
                                        terminalArg325 \in { 1, 2, 3 } |->
                                          [field106 |-> "", field107 |-> 1]
                                      ]
                                ])[
                              2
                            ][
                              1
                            ])
                              \notin { 1, 2, 3 })
                              -> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
                            [] FALSE -> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
                            [] var1 -> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
                            [] OTHER -> <<<<<<TRUE>>>>, <<<<FALSE>>>>>>)[
                            1
                          ][
                            1
                          ]
                        IN
                        <<FALSE>>)[
                          1
                        ]
                          -> var1
                        [] FALSE -> var1)
                      -> 1)
                ][
                  1
                ][
                  2
                ]
          ]
        IN
        LET (*
          @type: (({ field147: { field148: Str, field149: { field150: Int } } }, ({ field151: Bool } -> Int), { field152: Set({ field153: Str, field154: MODEL, field155: Bool, field156: Bool }), field157: Seq(Int), field158: <<Bool, Bool, Int, Set(Str), MODEL, Str, Bool>>, field159: (Str -> Str), field160: { field161: MODEL, field162: Bool, field163: Seq(MODEL) } }) => { field100: MODEL, field101: Seq((Str -> Int)), field102: <<Bool, Str>>, field103: Set(Str), field104: (MODEL -> Int) });
        *)
        LocalOp329(parameter326, parameter327, parameter328) ==
          [field100 |-> "default_OF_MODEL",
            field101 |->
              <<
                [ indexedArg330 \in {"1"} |-> 1 ], [
                  indexedArg331 \in {"2"} |->
                    2
                ], [ indexedArg332 \in {"3"} |-> 3 ]
              >>,
            field102 |-> <<FALSE, "">>,
            field103 |-> { "1", "2", "3" },
            field104 |->
              [
                terminalArg333 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  1
              ]]
        IN
        LET (*
          @type: (() => { field100: MODEL, field101: Seq((Str -> Int)), field102: <<Bool, Str>>, field103: Set(Str), field104: (MODEL -> Int) });
        *)
        LocalOp334 ==
          [field100 |-> "default_OF_MODEL",
            field101 |->
              <<
                [ indexedArg335 \in {"1"} |-> 1 ], [
                  indexedArg336 \in {"2"} |->
                    2
                ], [ indexedArg337 \in {"3"} |-> 3 ]
              >>,
            field102 |-> <<var1, "">>,
            field103 |-> { "1", "2", "3" },
            field104 |->
              [
                terminalArg338 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  1
              ]]
        IN
        [field100 |-> "default_OF_MODEL",
          field101 |->
            <<
              [ indexedArg339 \in {"1"} |-> 1 ], [
                indexedArg340 \in {"2"} |->
                  2
              ], [ indexedArg341 \in {"3"} |-> 3 ]
            >>,
          field102 |-> <<FALSE, "">>,
          field103 |-> { "1", "2", "3" },
          field104 |->
            [
              terminalArg342 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                1
            ]])[
          "field102"
        ][
          1
        ], var1, FALSE
      >>, var1)), FALSE))[
        1
      ])
      THEN { 1, 2, 3 }
      ELSE { 1, 2, 3 }:
        \E actionParam343 \in { <<[ indexedArg344 \in {TRUE} |-> TRUE ]>>,
          <<[ indexedArg345 \in {FALSE} |-> FALSE ]>> }:
          step < 5
            /\ var0'
              = [field0 |-> "",
                field1 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }]
            /\ var2' = var2
            /\ UNCHANGED var1
            /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  {
    filtered3 \in
      { [
          (CASE var1
              -> CASE LET (*@type: (() => Bool); *) LocalOp4 == var1 IN var1
                  -> (Head((SubSeq((LET (*
                    @type: (((Seq((Int -> MODEL)) -> Set(Int))) => (MODEL -> Seq((Seq(Set(Str)) -> { field12: { field10: Str, field11: Seq(Bool) } }))));
                  *)
                  LocalOp6(parameter5) ==
                    label7 ::
                      [
                        [
                          terminalArg65 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            <<
                              [
                                indexedArg66 \in {<<{"1"}>>} |->
                                  [field12 |->
                                      [field10 |-> "1", field11 |-> <<TRUE>>]]
                              ], [
                                indexedArg67 \in {<<{"2"}>>} |->
                                  [field12 |->
                                      [field10 |-> "2", field11 |-> <<FALSE>>]]
                              ], [
                                indexedArg68 \in {<<{"3"}>>} |->
                                  [field12 |->
                                      [field10 |-> "3", field11 |-> <<TRUE>>]]
                              ]
                            >>
                        ] EXCEPT
                          ![Head((LET (*
                            @type: (() => Set({ field13: Seq(MODEL), field14: Bool, field15: Bool }));
                          *)
                          LocalOp8 ==
                            { [
                                (Head((SubSeq(<<>>, [field18 |->
                                    [field16 |-> <<1, 2>>, field17 |-> ""],
                                  field19 |-> step][
                                  "field19"
                                ], step)))) EXCEPT
                                  !["field15"] =
                                    (LET (*
                                      @type: ((Bool, Seq(<<Int>>), <<Int, <<MODEL, <<MODEL, MODEL>>>>>>) => Str);
                                    *)
                                    LocalOp12(parameter9, parameter10, parameter11) ==
                                      (LET (*
                                        @type: ((((Set((Str -> Bool))) => (Set(MODEL) -> <<Int, MODEL>>)), MODEL) => <<Str, (Str -> Seq(Str)), Bool>>);
                                      *)
                                      LocalOp15(parameter13(_), parameter14) ==
                                        Head((Tail([field23 |->
                                            [
                                              terminalArg16 \in { {1}, {2} } |->
                                                parameter14
                                            ],
                                          field24 |->
                                            [
                                              terminalArg17 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                [field20 |-> "default_OF_MODEL",
                                                  field21 |-> parameter9,
                                                  field22 |-> 1]
                                            ],
                                          field25 |->
                                            <<
                                              <<
                                                "1", [
                                                  indexedArg18 \in {"1"} |->
                                                    <<"1">>
                                                ], TRUE
                                              >>, <<
                                                "2", [
                                                  indexedArg19 \in {"2"} |->
                                                    <<"2">>
                                                ], FALSE
                                              >>
                                            >>][
                                          "field25"
                                        ])))
                                      IN
                                      CASE (CHOOSE bound20 \in { [
                                            [
                                              terminalArg21 \in
                                                {{{<<"value1_OF_MODEL">>}}} |->
                                                <<
                                                  "", [
                                                    terminalArg22 \in {"1"} |->
                                                      <<"1">>
                                                  ], var1
                                                >>
                                            ][
                                              {{<<"value1_OF_MODEL">>}}
                                            ] EXCEPT
                                              ![3] =
                                                {[field26 |-> TRUE,
                                                  field27 |-> {1},
                                                  field28 |->
                                                    [field29 |->
                                                        "value1_OF_MODEL",
                                                      field30 |-> TRUE],
                                                  field31 |-> 1]}
                                                  = {[field26 |-> TRUE,
                                                    field27 |-> {1},
                                                    field28 |->
                                                      [field29 |->
                                                          "value1_OF_MODEL",
                                                        field30 |-> TRUE],
                                                    field31 |-> 1]}
                                          ],
                                          (IF var1
                                          THEN <<
                                            <<
                                              "1", [
                                                indexedArg23 \in {"1"} |->
                                                  <<"1">>
                                              ], TRUE
                                            >>
                                          >>[
                                            step
                                          ]
                                          ELSE (LET (*
                                            @type: ((Set((Str -> Bool))) => (Set(MODEL) -> <<Int, MODEL>>));
                                          *)
                                          Lambda25(parameter24) ==
                                            [
                                              terminalArg26 \in
                                                {{"value1_OF_MODEL"}} |->
                                                <<1, "default_OF_MODEL">>
                                            ]
                                          IN
                                          LocalOp15(Lambda25, "default_OF_MODEL")))
                                        }:
                                          var1)[
                                          3
                                        ]
                                          -> [
                                            (Append(<<
                                              <<
                                                <<
                                                  "1", [
                                                    indexedArg27 \in {"1"} |->
                                                      <<"1">>
                                                  ], TRUE
                                                >>
                                              >>[
                                                step
                                              ], (Head(<<
                                                <<
                                                  "1", [
                                                    indexedArg28 \in {"1"} |->
                                                      <<"1">>
                                                  ], TRUE
                                                >>
                                              >>))
                                            >>, (IF LET (*
                                              @type: (() => Bool);
                                            *)
                                            LocalOp29 == FALSE
                                            IN
                                            parameter9
                                            THEN [field35 |->
                                                <<
                                                  "", [
                                                    terminalArg30 \in
                                                      { "1", "2" } |->
                                                      <<"1">>
                                                  ], var1
                                                >>,
                                              field36 |->
                                                <<
                                                  [field32 |->
                                                      "default_OF_MODEL",
                                                    field33 |-> 1], [field34 |->
                                                      step]
                                                >>][
                                              "field35"
                                            ]
                                            ELSE IF FALSE
                                            THEN <<
                                              "", [
                                                terminalArg31 \in { "1", "2" } |->
                                                  <<"1">>
                                              ], parameter9
                                            >>
                                            ELSE <<
                                              "", [
                                                terminalArg32 \in { "1", "2" } |->
                                                  <<"1">>
                                              ], var1
                                            >>))) EXCEPT
                                              ![[
                                                <<1, 2>> EXCEPT
                                                  ![5] =
                                                    [field37 |->
                                                        "default_OF_MODEL",
                                                      field38 |-> 1][
                                                      "field38"
                                                    ]
                                              ][
                                                (step
                                                  + Len(<<
                                                    "value1_OF_MODEL", "value2_OF_MODEL"
                                                  >>))
                                              ]] =
                                                IF \A q33 \in CHOOSE bound34 \in
                                                { {[
                                                    indexedArg35 \in {1} |->
                                                      "1"
                                                  ]},
                                                  {[
                                                    indexedArg36 \in {2} |->
                                                      "2"
                                                  ]} }:
                                                  FALSE:
                                                  var1
                                                THEN <<
                                                  <<
                                                    <<
                                                      <<
                                                        TRUE, "value1_OF_MODEL"
                                                      >>
                                                    >>, <<
                                                      "1", [
                                                        indexedArg37 \in {"1"} |->
                                                          <<"1">>
                                                      ], TRUE
                                                    >>
                                                  >>, <<
                                                    <<
                                                      <<
                                                        FALSE, "value2_OF_MODEL"
                                                      >>
                                                    >>, <<
                                                      "2", [
                                                        indexedArg38 \in {"2"} |->
                                                          <<"2">>
                                                      ], FALSE
                                                    >>
                                                  >>
                                                >>[
                                                  1
                                                ][
                                                  2
                                                ]
                                                ELSE (CHOOSE bound39 \in { [
                                                    indexedArg40 \in
                                                      {[
                                                        indexedArg41 \in
                                                          {{TRUE}} |->
                                                          <<
                                                            <<
                                                              "value1_OF_MODEL"
                                                            >>
                                                          >>
                                                      ]} |->
                                                      <<
                                                        "1", [
                                                          indexedArg42 \in {"1"} |->
                                                            <<"1">>
                                                        ], TRUE
                                                      >>
                                                  ],
                                                  [
                                                    indexedArg43 \in
                                                      {[
                                                        indexedArg44 \in
                                                          {{FALSE}} |->
                                                          <<
                                                            <<
                                                              "value2_OF_MODEL"
                                                            >>
                                                          >>
                                                      ]} |->
                                                      <<
                                                        "2", [
                                                          indexedArg45 \in {"2"} |->
                                                            <<"2">>
                                                        ], FALSE
                                                      >>
                                                  ] }:
                                                  parameter9)[
                                                  [
                                                    [
                                                      [
                                                        terminalArg46 \in
                                                          { {TRUE}, {FALSE} } |->
                                                          <<
                                                            <<
                                                              "value1_OF_MODEL"
                                                            >>
                                                          >>
                                                      ] EXCEPT
                                                        ![{ TRUE, FALSE }] =
                                                          <<
                                                            <<
                                                              "value1_OF_MODEL"
                                                            >>, <<
                                                              "value2_OF_MODEL"
                                                            >>
                                                          >>
                                                    ] EXCEPT
                                                      ![{ TRUE, FALSE }] =
                                                        <<
                                                          <<"value1_OF_MODEL">>,
                                                          <<"value2_OF_MODEL">>
                                                        >>
                                                  ]
                                                ]
                                          ][
                                            (Cardinality({ ([field39 |->
                                                  "default_OF_MODEL"][
                                                "field39"
                                              ]
                                                /= (CASE var1
                                                    -> "default_OF_MODEL")),
                                              parameter9 }))
                                          ]
                                        [] OTHER
                                          -> [
                                            (Head(<<
                                              <<
                                                [
                                                  terminalArg47 \in
                                                    { <<
                                                        [
                                                          indexedArg48 \in
                                                            {<<"1">>} |->
                                                            1
                                                        ], <<
                                                          [field40 |-> "1",
                                                            field41 |-> "1",
                                                            field42 |-> 1], <<
                                                            "value1_OF_MODEL"
                                                          >>
                                                        >>
                                                      >>,
                                                      <<
                                                        [
                                                          indexedArg49 \in
                                                            {<<"2">>} |->
                                                            2
                                                        ], <<
                                                          [field40 |-> "2",
                                                            field41 |-> "2",
                                                            field42 |-> 2], <<
                                                            "value2_OF_MODEL"
                                                          >>
                                                        >>
                                                      >> } |->
                                                    <<
                                                      <<
                                                        "1", [
                                                          indexedArg50 \in {"1"} |->
                                                            <<"1">>
                                                        ], TRUE
                                                      >>
                                                    >>
                                                ]
                                              >>, "default_OF_MODEL", [field43 |->
                                                  step]
                                            >>[
                                              1
                                            ][
                                              1
                                            ][
                                              [
                                                (CHOOSE bound51 \in { <<
                                                    [
                                                      indexedArg52 \in {<<"1">>} |->
                                                        1
                                                    ], <<
                                                      [field40 |-> "1",
                                                        field41 |-> "1",
                                                        field42 |-> 1], <<
                                                        "value1_OF_MODEL"
                                                      >>
                                                    >>
                                                  >>,
                                                  <<
                                                    [
                                                      indexedArg53 \in {<<"2">>} |->
                                                        2
                                                    ], <<
                                                      [field40 |-> "2",
                                                        field41 |-> "2",
                                                        field42 |-> 2], <<
                                                        "value2_OF_MODEL"
                                                      >>
                                                    >>
                                                  >> }:
                                                  FALSE) EXCEPT
                                                  ![1] =
                                                    CASE parameter9
                                                        -> [
                                                          terminalArg54 \in
                                                            { <<"1">>, <<"2">> } |->
                                                            1
                                                        ]
                                                      [] OTHER
                                                        -> [
                                                          terminalArg55 \in
                                                            { <<"1">>, <<"2">> } |->
                                                            step
                                                        ]
                                              ]
                                            ])) EXCEPT
                                              ![1] =
                                                (CASE (<<TRUE, FALSE>>
                                                    \o <<TRUE, FALSE>>)[
                                                    step
                                                  ]
                                                    -> (CASE var1
                                                        -> [field44 |->
                                                            { <<
                                                                1, "1", "value1_OF_MODEL"
                                                              >>,
                                                              <<
                                                                2, "2", "value2_OF_MODEL"
                                                              >> },
                                                          field45 |->
                                                            <<"1", "2">>]
                                                      [] FALSE
                                                        -> [field44 |->
                                                            { <<
                                                                1, "1", "value1_OF_MODEL"
                                                              >>,
                                                              <<
                                                                2, "2", "value2_OF_MODEL"
                                                              >> },
                                                          field45 |->
                                                            <<"1", "2">>]
                                                      [] parameter9
                                                        -> [field44 |->
                                                            { <<
                                                                1, "1", "value1_OF_MODEL"
                                                              >>,
                                                              <<
                                                                2, "2", "value2_OF_MODEL"
                                                              >> },
                                                          field45 |->
                                                            <<"1", "2">>]
                                                      [] OTHER
                                                        -> [field44 |->
                                                            { <<
                                                                1, "1", "value1_OF_MODEL"
                                                              >>,
                                                              <<
                                                                2, "2", "value2_OF_MODEL"
                                                              >> },
                                                          field45 |->
                                                            <<"1", "2">>])[
                                                      "field45"
                                                    ])[
                                                  (CHOOSE bound56 \in IF parameter9
                                                  THEN { 1, 2 } \ { 1, 2 }
                                                  ELSE {1}:
                                                    IF parameter9
                                                    THEN var1 => FALSE
                                                    ELSE var1)
                                                ]
                                          ])[
                                        2
                                      ][
                                        [
                                          (Head(<<
                                            [ indexedArg57 \in {<<1>>} |-> "1" ],
                                            [ indexedArg58 \in {<<2>>} |-> "2" ]
                                          >>)) EXCEPT
                                            ![(IF { step, step }
                                              /= {(CHOOSE bound59 \in { <<1>>,
                                                <<2>> }:
                                                parameter9)[
                                                1
                                              ]}
                                            THEN CASE Head((Append(<<
                                                <<TRUE>>, <<FALSE>>
                                              >>, <<TRUE, FALSE>>))[
                                                (-step)
                                              ])
                                                -> [field46 |-> <<<<1>>>>][
                                                  "field46"
                                                ]
                                              [] var1 -> <<<<step>>>>
                                              [] FALSE -> <<<<1>>>>
                                              [] parameter9 -> <<<<step>>>>
                                              [] var1 -> <<<<1>>>>
                                              [] FALSE -> <<<<step>>>>
                                              [] OTHER -> <<<<1>>>>
                                            ELSE <<<<step>>>>)[
                                              1
                                            ]] =
                                              ""
                                        ][
                                          <<1>>
                                        ]
                                      ][
                                        step
                                      ]
                                    IN
                                    LET (*
                                      @type: (((MODEL -> Str)) => <<Seq(Seq(MODEL))>>);
                                    *)
                                    LocalOp61(parameter60) ==
                                      <<
                                        <<
                                          <<"value1_OF_MODEL">>, <<
                                            "value2_OF_MODEL"
                                          >>
                                        >>
                                      >>
                                    IN
                                    "")
                                      \in { "1", "2" }
                              ],
                              [field13 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                field14 |-> var1,
                                field15 |-> FALSE],
                              [field13 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                field14 |-> var1,
                                field15 |-> FALSE],
                              [field13 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                field14 |-> var1,
                                field15 |-> FALSE],
                              [field13 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                field14 |-> var1,
                                field15 |-> FALSE],
                              [field13 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                field14 |-> var1,
                                field15 |-> FALSE],
                              [field13 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                field14 |-> var1,
                                field15 |-> FALSE] }
                          IN
                          <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>)[
                            1
                          ])] =
                            <<
                              [
                                indexedArg62 \in {<<{"1"}>>} |->
                                  [field12 |->
                                      [field10 |-> "1", field11 |-> <<TRUE>>]]
                              ], [
                                indexedArg63 \in {<<{"2"}>>} |->
                                  [field12 |->
                                      [field10 |-> "2", field11 |-> <<FALSE>>]]
                              ], [
                                indexedArg64 \in {<<{"3"}>>} |->
                                  [field12 |->
                                      [field10 |-> "3", field11 |-> <<TRUE>>]]
                              ]
                            >>
                      ]
                  IN
                  [
                    terminalArg69 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<
                        [
                          indexedArg70 \in {<<{"1"}>>} |->
                            [field12 |-> [field10 |-> "1", field11 |-> <<TRUE>>]]
                        ], [
                          indexedArg71 \in {<<{"2"}>>} |->
                            [field12 |->
                                [field10 |-> "2", field11 |-> <<FALSE>>]]
                        ], [
                          indexedArg72 \in {<<{"3"}>>} |->
                            [field12 |-> [field10 |-> "3", field11 |-> <<TRUE>>]]
                        ]
                      >>
                  ])[
                    "default_OF_MODEL"
                  ], step, 1))))[
                    <<{"1"}, {"2"}, {"3"}>>
                  ]
            [] OTHER
              -> [field12 |-> [field10 |-> "", field11 |-> <<TRUE, FALSE>>]]) EXCEPT
            !["field12"] = [field10 |-> "", field11 |-> <<TRUE, FALSE>>]
        ][
          "field12"
        ][
          "field11"
        ],
        <<TRUE, FALSE>>,
        <<TRUE, FALSE>>,
        <<TRUE, FALSE>> }:
      var1
  }
    \subseteq { <<TRUE>>, <<FALSE>> }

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
