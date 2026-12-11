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
Act96(actionArg95) ==
  var0'
      = (CHOOSE bound97 \in { (CHOOSE bound98 \in {[field0 |-> "",
          field1 |->
            Head((Tail([
              <<>> EXCEPT
                ![CHOOSE bound99 \in (CASE { (label100 ::
                      (label101 ::
                        (Head(<<[ terminalArg102 \in { 1, 2, 3 } |-> <<"">> ]>>))[
                          (CHOOSE bound103 \in { ((CHOOSE bound104 \in {
                              filtered105 \in
                                (LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp106 ==
                                  CASE (LET (*
                                      @type: ((<<Set(Str), (<<Bool>> -> { field46: MODEL }), Bool, Int>>) => Int);
                                    *)
                                    LocalOp108(parameter107) == 1
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp109 ==
                                      (CHOOSE bound110 \in {(IF FALSE
                                      THEN [field47 |-> 1,
                                        field48 |-> actionArg95,
                                        field49 |-> <<"1">>]
                                      ELSE [field47 |-> 1,
                                        field48 |-> "default_OF_MODEL",
                                        field49 |-> <<"1">>])}:
                                        [ terminalArg111 \in {"1"} |-> 1 ][""]
                                          \in DOMAIN (<<
                                            {"1"}, [
                                              terminalArg112 \in {<<TRUE>>} |->
                                                [field46 |-> actionArg95]
                                            ], var1, 1
                                          >>))[
                                        "field47"
                                      ]
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp113 == LocalOp109
                                    IN
                                    LET (*
                                      @type: (((({ field50: Seq(MODEL), field51: Int, field52: <<MODEL, MODEL>> }) => Set(<<Str, MODEL>>)), Bool) => Int);
                                    *)
                                    LocalOp116(parameter114(_), parameter115) ==
                                      Len((Tail((CHOOSE bound117 \in {<<1>>}:
                                        FALSE))))
                                        \div (LET (*
                                          @type: (() => (<<Str, { field53: <<Bool>> }, Bool, <<Int>>, <<<<MODEL>>, <<Bool, MODEL>>>>, Str>> -> Seq(Int)));
                                        *)
                                        LocalOp118 ==
                                          [
                                            terminalArg119 \in
                                              {<<
                                                "1", [field53 |-> <<TRUE>>], TRUE,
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
                                          terminalArg120 \in
                                            {<<
                                              "1", [field53 |-> <<TRUE>>], TRUE,
                                              <<1>>, <<
                                                <<"value1_OF_MODEL">>, <<
                                                  TRUE, "value1_OF_MODEL"
                                                >>
                                              >>, "1"
                                            >>} |->
                                            <<1>>
                                        ])[
                                          (CASE parameter115
                                              -> <<
                                                "", [field53 |-> <<var1>>], FALSE,
                                                <<1>>, <<
                                                  <<"default_OF_MODEL">>, <<
                                                    parameter115, actionArg95
                                                  >>
                                                >>, ""
                                              >>
                                            [] OTHER
                                              -> <<
                                                "", [field53 |-> <<var1>>], FALSE,
                                                <<1>>, <<
                                                  <<"default_OF_MODEL">>, <<
                                                    parameter115, actionArg95
                                                  >>
                                                >>, ""
                                              >>)
                                        ][
                                          (Head([
                                            terminalArg121 \in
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
                                    LocalOp123(parameter122) ==
                                      <<
                                        <<
                                          [
                                            indexedArg124 \in {<<"1">>} |->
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
                                      @type: (({ field50: Seq(MODEL), field51: Int, field52: <<MODEL, MODEL>> }) => Set(<<Str, MODEL>>));
                                    *)
                                    Lambda126(parameter125) ==
                                      {<<"1", "value1_OF_MODEL">>}
                                    IN
                                    LocalOp116(Lambda126, (<<TRUE>> \o <<TRUE>>)[
                                      (CASE FALSE -> 1)
                                    ]))
                                      \div ((LET (*
                                        @type: (() => { field54: Int, field55: Seq(Str) });
                                      *)
                                      LocalOp127 ==
                                        CASE var1
                                            -> [field54 |-> 1,
                                              field55 |-> <<"1">>]
                                          [] FALSE
                                            -> [field54 |-> 1,
                                              field55 |-> <<"1">>]
                                          [] var1
                                            -> [field54 |-> 1,
                                              field55 |-> <<"1">>]
                                      IN
                                      LET (*
                                        @type: ((Seq(MODEL), Int, Int, <<Bool, Str, <<Str>>, Int, Bool, <<Str, (Int -> Bool), (MODEL -> Str)>>>>) => Int);
                                      *)
                                      LocalOp132(parameter128, parameter129, parameter130,
                                      parameter131) ==
                                        parameter130 * 1
                                      IN
                                      1 + 1)
                                        * (SubSeq(<<1>>, 1, 1))[
                                          <<
                                            {"1"}, [
                                              terminalArg133 \in {<<TRUE>>} |->
                                                [field46 |-> "default_OF_MODEL"]
                                            ], FALSE, 1
                                          >>[
                                            4
                                          ]
                                        ]))
                                      < (CASE \A q134 \in Head((Append(<<
                                          {[field56 |->
                                              [ indexedArg135 \in {TRUE} |-> 1 ],
                                            field57 |-> {<<"value1_OF_MODEL">>}]}
                                        >>, {[field56 |->
                                            [ indexedArg136 \in {TRUE} |-> 1 ],
                                          field57 |-> {<<"value1_OF_MODEL">>}]}))):
                                          \E q137 \in {<<"value1_OF_MODEL">>}
                                            \intersect {<<"value1_OF_MODEL">>}:
                                            TRUE
                                          -> Cardinality({<<
                                            <<"value1_OF_MODEL">>
                                          >>})
                                            % (LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp138 ==
                                              [field58 |-> 1,
                                                field59 |-> "",
                                                field60 |-> actionArg95,
                                                field61 |-> ""][
                                                "field58"
                                              ]
                                            IN
                                            LET (*
                                              @type: (() => Bool);
                                            *)
                                            LocalOp139 == var1
                                            IN
                                            1 \div 1)
                                        [] OTHER
                                          -> Len((Append((Append(<<"1">>, "")), (CHOOSE bound140 \in
                                          {"1"}:
                                            var1)))))
                                        \div (-(LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp141 ==
                                          <<
                                            <<
                                              1, "1", "value1_OF_MODEL", [
                                                indexedArg142 \in {1} |->
                                                  [field62 |-> "1"]
                                              ]
                                            >>
                                          >>[
                                            1
                                          ][
                                            1
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => { field63: Seq(Int), field64: Seq(<<Str, Str>>) });
                                        *)
                                        LocalOp143 ==
                                          CHOOSE bound144 \in {}: 1 \in {1}
                                        IN
                                        CASE FALSE -> IF var1 THEN 1 ELSE 1
                                          [] OTHER -> LocalOp141))
                                      -> IF var1
                                      THEN ((CHOOSE bound145 \in {1}:
                                        [
                                          terminalArg146 \in
                                            {[
                                              indexedArg147 \in {TRUE} |->
                                                [field65 |-> TRUE,
                                                  field66 |-> "value1_OF_MODEL",
                                                  field67 |-> {TRUE}]
                                            ]} |->
                                            FALSE
                                        ][
                                          [
                                            terminalArg148 \in {TRUE} |->
                                              [field65 |-> var1,
                                                field66 |-> "default_OF_MODEL",
                                                field67 |-> {TRUE}]
                                          ]
                                        ])
                                        \div (IF var1
                                        THEN LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp149 == 1
                                        IN
                                        1
                                        ELSE [ terminalArg150 \in {"1"} |-> 1 ][
                                          ""
                                        ])
                                        - ((1 \div 1) * (1 - 1))
                                          ^ (Head(<<<<1>>>>))[(Len(<<TRUE>>))])
                                        - (CHOOSE bound151 \in {(Head(<<<<1>>>>[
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
        [field0 |-> "", field1 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }],
        var0,
        [field0 |-> "", field1 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }] }:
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
      LocalOp155(parameter152, parameter153, parameter154) ==
        { parameter154,
          parameter154,
          (CHOOSE bound156 \in {"model157_OF_MODEL"}:
            ((LET (*
              @type: (() => <<MODEL>>);
            *)
            LocalOp158 == <<"default_OF_MODEL">>
            IN
            LET (*
              @type: (() => Seq(Bool));
            *)
            LocalOp159 ==
              CASE (IF FALSE
                THEN <<
                  { [
                      [
                        (CASE (IF ((LET (*
                            @type: ((MODEL) => Int);
                          *)
                          LocalOp174(parameter173) ==
                            (LET (*
                              @type: (() => MODEL);
                            *)
                            LocalOp175 ==
                              (label176 ::
                                [field98 |->
                                    <<
                                      [field93 |->
                                          [field94 |-> parameter152,
                                            field95 |-> bound156],
                                        field96 |-> parameter154], "default_OF_MODEL",
                                      FALSE, parameter173, [
                                        terminalArg177 \in {"value1_OF_MODEL"} |->
                                          bound156
                                      ]
                                    >>,
                                  field99 |->
                                    [
                                      terminalArg178 \in
                                        {[field97 |-> "value1_OF_MODEL"]} |->
                                        {"value1_OF_MODEL"}
                                    ],
                                  field100 |-> ""])[
                                "field98"
                              ][
                                5
                              ][
                                parameter173
                              ]
                            IN
                            LET (*
                              @type: (() => Set(Set(<<Str, MODEL, MODEL, Bool, Bool>>)));
                            *)
                            LocalOp179 ==
                              {{(LET (*
                                @type: ((Str) => <<Str, MODEL, MODEL, Bool, Bool>>);
                              *)
                              LocalOp181(parameter180) ==
                                [
                                  terminalArg182 \in
                                    {[field101 |-> <<{"value1_OF_MODEL"}>>,
                                      field102 |-> <<"1">>,
                                      field103 |->
                                        [field104 |-> <<TRUE>>,
                                          field105 |-> <<"1">>]]} |->
                                    <<
                                      parameter180, parameter154, "default_OF_MODEL",
                                      FALSE, FALSE
                                    >>
                                ][
                                  [field101 |-> <<{"value1_OF_MODEL"}>>,
                                    field102 |-> <<"1">>,
                                    field103 |->
                                      [field104 |-> <<TRUE>>,
                                        field105 |-> <<"1">>]]
                                ]
                              IN
                              <<"", parameter173, bound156, FALSE, FALSE>>)}}
                            IN
                            <<1>>)[
                              1
                            ]
                          IN
                          SubSeq([
                            (CASE (CHOOSE bound160 \in IF IF FALSE
                              THEN FALSE
                              ELSE FALSE
                              THEN <<{TRUE}>>[1]
                              ELSE {FALSE}:
                                (label161(bound160) ::
                                  <<1, bound160, bound156>>)[
                                  2
                                ])
                                => UNION {{<<"value1_OF_MODEL">>}}
                                  \subseteq {<<"value1_OF_MODEL">>}
                                -> [
                                  [
                                    <<
                                      <<
                                        <<1>>, 1, {"1"}, <<
                                          FALSE, parameter152, FALSE, parameter154
                                        >>
                                      >>, 1, [
                                        terminalArg162 \in
                                          {[field75 |-> 1,
                                            field76 |-> "value1_OF_MODEL"]} |->
                                          [field77 |-> "default_OF_MODEL"]
                                      ], [field73 |-> FALSE,
                                        field74 |->
                                          <<
                                            <<
                                              bound156, 1, <<TRUE>>, parameter154,
                                              [field71 |->
                                                  <<
                                                    FALSE, "default_OF_MODEL", 1
                                                  >>,
                                                field72 |-> bound156]
                                            >>
                                          >>], [
                                        terminalArg163 \in {<<1>>} |->
                                          ""
                                      ]
                                    >>[
                                      4
                                    ][
                                      "field74"
                                    ] EXCEPT
                                      ![1] =
                                        <<
                                          <<
                                            parameter154, 1, <<TRUE>>, "default_OF_MODEL",
                                            [field71 |-> <<FALSE, bound156, 1>>,
                                              field72 |-> parameter154]
                                          >>
                                        >>[
                                          1
                                        ]
                                  ] EXCEPT
                                    ![1] =
                                      LET (*
                                        @type: (() => (Str -> MODEL));
                                      *)
                                      LocalOp164 ==
                                        [
                                          [
                                            terminalArg165 \in {"1"} |->
                                              "default_OF_MODEL"
                                          ] EXCEPT
                                            ![parameter152] = parameter154
                                        ]
                                      IN
                                      [
                                        <<
                                          1, <<
                                            bound156, 1, <<TRUE>>, parameter154,
                                            [field71 |->
                                                <<FALSE, "default_OF_MODEL", 1>>,
                                              field72 |-> bound156]
                                          >>
                                        >>[
                                          2
                                        ] EXCEPT
                                          ![4] =
                                            IF FALSE
                                            THEN parameter154
                                            ELSE "default_OF_MODEL"
                                      ]
                                ]) EXCEPT
                              ![1] =
                                (CHOOSE bound166 \in {(CASE FALSE
                                    -> [
                                      terminalArg167 \in {<<"value1_OF_MODEL">>} |->
                                        [field78 |->
                                            <<
                                              bound156, 1, <<TRUE>>, parameter154,
                                              [field71 |->
                                                  <<
                                                    FALSE, "default_OF_MODEL", 1
                                                  >>,
                                                field72 |-> bound156]
                                            >>]
                                    ][
                                      <<"value1_OF_MODEL">>
                                    ])}:
                                  ~(LET (*
                                      @type: ((Str) => Bool);
                                    *)
                                    LocalOp169(parameter168) == FALSE
                                    IN
                                    FALSE)
                                    \/ FALSE
                                    \/ [
                                      terminalArg170 \in {"value1_OF_MODEL"} |->
                                        [field79 |-> parameter152,
                                          field80 |->
                                            [field81 |->
                                                [field82 |-> parameter154,
                                                  field83 |-> 1,
                                                  field84 |-> "default_OF_MODEL",
                                                  field85 |-> bound156,
                                                  field86 |-> 1],
                                              field87 |-> parameter154],
                                          field88 |-> 1,
                                          field89 |-> ""]
                                    ][
                                      "default_OF_MODEL"
                                    ]
                                      \notin UNION {{[field79 |-> "1",
                                        field80 |->
                                          [field81 |->
                                              [field82 |-> "value1_OF_MODEL",
                                                field83 |-> 1,
                                                field84 |-> "value1_OF_MODEL",
                                                field85 |-> "value1_OF_MODEL",
                                                field86 |-> 1],
                                            field87 |-> "value1_OF_MODEL"],
                                        field88 |-> 1,
                                        field89 |-> "1"]}}
                                    \/ [
                                      terminalArg171 \in {"value1_OF_MODEL"} |->
                                        {{[field90 |-> "1",
                                          field91 |-> <<TRUE>>]}}
                                    ][
                                      bound156
                                    ]
                                      \subseteq {{[field90 |-> "1",
                                        field91 |-> <<TRUE>>]}}
                                    \/ (IF FALSE
                                    THEN [field92 |-> FALSE]
                                    ELSE [field92 |-> FALSE])[
                                      "field92"
                                    ]
                                    \/ (\E q172 \in {parameter154}:
                                      IF FALSE THEN FALSE ELSE FALSE))[
                                  "field78"
                                ]
                          ][
                            1
                          ][
                            3
                          ], 1, 1)))[
                            1
                          ]
                          THEN parameter152
                          ELSE "")
                            = parameter152
                            -> <<
                              [
                                terminalArg183 \in {TRUE} |->
                                  [field70 |-> "default_OF_MODEL"]
                              ], ""
                            >>)[
                          1
                        ][
                          FALSE
                        ] EXCEPT
                          !["field70"] = bound156
                      ] EXCEPT
                        !["field70"] = parameter154
                    ],
                    [field70 |-> "default_OF_MODEL"],
                    [field70 |-> bound156],
                    [field70 |-> parameter154],
                    [field70 |-> "default_OF_MODEL"],
                    [field70 |-> bound156] }, parameter152, 1, <<
                    [ indexedArg184 \in {TRUE} |-> 1 ], [
                      indexedArg185 \in {FALSE} |->
                        2
                    ], [ indexedArg186 \in {TRUE} |-> 3 ]
                  >>
                >>[
                  3
                ]
                  ^ 1
                ELSE 1)
                  \notin { 1, 2, 3 }
                  -> <<TRUE, FALSE>>
            IN
            <<TRUE, FALSE>>)
              \o <<TRUE, FALSE>>)[
              1
            ]),
          parameter154,
          "default_OF_MODEL",
          parameter154,
          "default_OF_MODEL" }
      IN
      <<
        [field68 |-> <<1, FALSE>>,
          field69 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }], <<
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
  ((\E actionParam187 \in IF ~((Append((Append(<<
        FALSE, (LET (*
          @type: (() => { field106: MODEL, field107: Seq((Str -> Int)), field108: <<Bool, Str>>, field109: Set(Str), field110: (MODEL -> Int) });
        *)
        LocalOp188 ==
          [
            [field106 |-> "default_OF_MODEL",
              field107 |->
                <<
                  [ indexedArg189 \in {"1"} |-> 1 ], [
                    indexedArg190 \in {"2"} |->
                      2
                  ], [ indexedArg191 \in {"3"} |-> 3 ]
                >>,
              field108 |-> <<var1, "">>,
              field109 |-> { "1", "2", "3" },
              field110 |->
                [
                  terminalArg192 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                    1
                ]] EXCEPT
              !["field110"] =
                (Tail(<<
                  [field111 |-> "default_OF_MODEL"], FALSE, "default_OF_MODEL", <<
                    <<
                      <<TRUE, [ indexedArg193 \in {"value1_OF_MODEL"} |-> 1 ]>>
                    >>, <<
                      <<FALSE, [ indexedArg194 \in {"value2_OF_MODEL"} |-> 2 ]>>
                    >>, <<
                      <<TRUE, [ indexedArg195 \in {"value3_OF_MODEL"} |-> 3 ]>>
                    >>
                  >>
                >>[
                  4
                ]))[
                  (CASE (CASE (LET (*
                          @type: (() => <<Str, (Str -> Bool)>>);
                        *)
                        LocalOp196 ==
                          <<
                            "", [
                              terminalArg197 \in { "1", "2", "3" } |->
                                var1
                            ]
                          >>
                        IN
                        LET (*
                          @type: ((Int) => <<Bool>>);
                        *)
                        LocalOp199(parameter198) == <<((var1 <=> var1))>>
                        IN
                        LET (*
                          @type: (() => <<Bool>>);
                        *)
                        LocalOp200 ==
                          (CASE ~(Head((CASE [
                                (Append((<<
                                  [field114 |-> TRUE,
                                    field115 |-> "value1_OF_MODEL"], [field114 |->
                                      FALSE,
                                    field115 |-> "value2_OF_MODEL"]
                                >>
                                  \o <<
                                    [field114 |-> TRUE,
                                      field115 |-> "value1_OF_MODEL"], [field114 |->
                                        FALSE,
                                      field115 |-> "value2_OF_MODEL"]
                                  >>), [field114 |-> FALSE,
                                  field115 |-> "default_OF_MODEL"])) EXCEPT
                                  ![1 \div (1 % 1)] =
                                    CHOOSE bound201 \in [
                                      terminalArg202 \in
                                        { [ indexedArg203 \in {1} |-> <<1>> ],
                                          [ indexedArg204 \in {2} |-> <<2>> ],
                                          [ indexedArg205 \in {3} |-> <<3>> ] } |->
                                        { [field114 |-> TRUE,
                                            field115 |-> "value1_OF_MODEL"],
                                          [field114 |-> FALSE,
                                            field115 |-> "value2_OF_MODEL"] }
                                    ][
                                      [
                                        terminalArg206 \in { 1, 2, 3 } |->
                                          <<1, 2, 3>>
                                      ]
                                    ]:
                                      var1
                              ]
                                /= [field120 |-> "",
                                  field121 |-> [field119 |-> { TRUE, FALSE }],
                                  field122 |->
                                    [
                                      terminalArg207 \in { {1}, {2}, {3} } |->
                                        [field116 |-> 1,
                                          field117 |->
                                            <<
                                              [field114 |-> TRUE,
                                                field115 |-> "value1_OF_MODEL"],
                                              [field114 |-> FALSE,
                                                field115 |-> "value2_OF_MODEL"]
                                            >>,
                                          field118 |-> 1]
                                    ]][
                                  "field122"
                                ][
                                  { 1, 1, 1, 1, 1, 1 }
                                ][
                                  "field117"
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
                                      @type: ((MODEL) => (Set((<<Str>> -> MODEL)) -> <<(Int -> { field112: Str, field113: Int }), <<Seq(Int), Str>>, Bool>>));
                                    *)
                                    LocalOp209(parameter208) ==
                                      [
                                        terminalArg210 \in
                                          { {[
                                              indexedArg211 \in {<<"1">>} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg212 \in {<<"2">>} |->
                                                "value2_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg213 \in {<<"3">>} |->
                                                "value3_OF_MODEL"
                                            ]} } |->
                                          <<
                                            [
                                              terminalArg214 \in { 1, 2, 3 } |->
                                                [field112 |-> "",
                                                  field113 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, var1
                                          >>
                                      ]
                                    IN
                                    LET (*
                                      @type: ((Seq(MODEL), Str) => (Set((<<Str>> -> MODEL)) -> <<(Int -> { field112: Str, field113: Int }), <<Seq(Int), Str>>, Bool>>));
                                    *)
                                    LocalOp217(parameter215, parameter216) ==
                                      [
                                        terminalArg218 \in
                                          { {[
                                              indexedArg219 \in {<<"1">>} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg220 \in {<<"2">>} |->
                                                "value2_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg221 \in {<<"3">>} |->
                                                "value3_OF_MODEL"
                                            ]} } |->
                                          <<
                                            [
                                              terminalArg222 \in { 1, 2, 3 } |->
                                                [field112 |-> "",
                                                  field113 |-> 1]
                                            ], <<<<1, 2, 3>>, parameter216>>, FALSE
                                          >>
                                      ]
                                    IN
                                    [
                                      terminalArg223 \in
                                        { {[
                                            indexedArg224 \in {<<"1">>} |->
                                              "value1_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg225 \in {<<"2">>} |->
                                              "value2_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg226 \in {<<"3">>} |->
                                              "value3_OF_MODEL"
                                          ]} } |->
                                        <<
                                          [
                                            terminalArg227 \in { 1, 2, 3 } |->
                                              [field112 |-> "", field113 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>
                                    ]
                                ELSE IF CHOOSE bound228 \in { TRUE, FALSE }:
                                  bound228
                                THEN <<
                                  "default_OF_MODEL", [
                                    terminalArg229 \in
                                      { {[
                                          indexedArg230 \in {<<"1">>} |->
                                            "value1_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg231 \in {<<"2">>} |->
                                            "value2_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg232 \in {<<"3">>} |->
                                            "value3_OF_MODEL"
                                        ]} } |->
                                      <<
                                        [
                                          terminalArg233 \in { 1, 2, 3 } |->
                                            [field112 |-> "", field113 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, var1
                                      >>
                                  ], FALSE
                                >>[
                                  2
                                ]
                                ELSE [
                                  [
                                    terminalArg234 \in
                                      { {[
                                          indexedArg235 \in {<<"1">>} |->
                                            "value1_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg236 \in {<<"2">>} |->
                                            "value2_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg237 \in {<<"3">>} |->
                                            "value3_OF_MODEL"
                                        ]} } |->
                                      <<
                                        [
                                          terminalArg238 \in { 1, 2, 3 } |->
                                            [field112 |-> "", field113 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, var1
                                      >>
                                  ] EXCEPT
                                    ![{ [
                                        indexedArg239 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg240 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg241 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }] =
                                      <<
                                        [
                                          terminalArg242 \in { 1, 2, 3 } |->
                                            [field112 |-> "", field113 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, FALSE
                                      >>
                                ])[
                                  (CHOOSE bound243 \in { (IF var1
                                    THEN { [
                                        indexedArg244 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg245 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg246 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }
                                    ELSE { [
                                        indexedArg247 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg248 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg249 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }),
                                    {[
                                      terminalArg250 \in
                                        { <<"1">>, <<"2">>, <<"3">> } |->
                                        "default_OF_MODEL"
                                    ]},
                                    {
                                      ([
                                        terminalArg257 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          "default_OF_MODEL"
                                      ]):
                                        mapped251 \in { 1, 2, 3 },
                                        mapped252 \in { "1", "2", "3" },
                                        mapped253 \in
                                          { [ indexedArg254 \in {1} |-> TRUE ],
                                            [ indexedArg255 \in {2} |-> FALSE ],
                                            [ indexedArg256 \in {3} |-> TRUE ] }
                                    } }:
                                    FALSE)
                                ]
                              [] CHOOSE bound258 \in UNION (SUBSET ({})):
                                [field124 |-> <<"1", "2", "3">>,
                                  field125 |-> <<TRUE, FALSE>>,
                                  field126 |-> <<1, 2, 3>>,
                                  field127 |-> "default_OF_MODEL",
                                  field128 |-> [field123 |-> "default_OF_MODEL"]][
                                  "field125"
                                ][
                                  [
                                    terminalArg259 \in
                                      { <<
                                          <<
                                            [ indexedArg260 \in {"1"} |-> "1" ]
                                          >>
                                        >>,
                                        <<
                                          <<
                                            [ indexedArg261 \in {"2"} |-> "2" ]
                                          >>
                                        >>,
                                        <<
                                          <<
                                            [ indexedArg262 \in {"3"} |-> "3" ]
                                          >>
                                        >> } |->
                                      1
                                  ][
                                    <<
                                      <<[ indexedArg263 \in {"1"} |-> "1" ]>>, <<
                                        [ indexedArg264 \in {"2"} |-> "2" ]
                                      >>, <<
                                        [ indexedArg265 \in {"3"} |-> "3" ]
                                      >>
                                    >>
                                  ]
                                ]
                                  = (<<
                                    { [field129 |-> "1"],
                                      [field129 |-> "2"],
                                      [field129 |-> "3"] }
                                  >>[
                                    1
                                  ]
                                    \notin [field130 |->
                                        { {[field129 |-> "1"]},
                                          {[field129 |-> "2"]},
                                          {[field129 |-> "3"]} }][
                                      "field130"
                                    ])
                                -> (LET (*
                                  @type: ((Str) => <<<<(Int -> { field112: Str, field113: Int }), <<Seq(Int), Str>>, Bool>>>>);
                                *)
                                LocalOp267(parameter266) ==
                                  IF CHOOSE bound268 \in { TRUE, FALSE }: var1
                                  THEN [
                                    <<
                                      <<
                                        [
                                          terminalArg269 \in { 1, 2, 3 } |->
                                            [field112 |-> "", field113 |-> 1]
                                        ], <<<<1, 2, 3>>, parameter266>>, FALSE
                                      >>
                                    >> EXCEPT
                                      ![1] =
                                        <<
                                          [
                                            terminalArg270 \in { 1, 2, 3 } |->
                                              [field112 |-> "", field113 |-> 1]
                                          ], <<<<1, 2, 3>>, parameter266>>, var1
                                        >>
                                  ]
                                  ELSE <<
                                    <<
                                      [
                                        terminalArg271 \in { 1, 2, 3 } |->
                                          [field112 |-> "", field113 |-> 1]
                                      ], <<<<1, 2, 3>>, parameter266>>, FALSE
                                    >>
                                  >>
                                IN
                                LET (*
                                  @type: (() => <<<<(Int -> { field112: Str, field113: Int }), <<Seq(Int), Str>>, Bool>>>>);
                                *)
                                LocalOp272 ==
                                  Head((Tail(<<
                                    <<
                                      <<
                                        [
                                          indexedArg273 \in {1} |->
                                            [field112 |-> "1", field113 |-> 1]
                                        ], <<<<1>>, "1">>, TRUE
                                      >>
                                    >>, <<
                                      <<
                                        [
                                          indexedArg274 \in {2} |->
                                            [field112 |-> "2", field113 |-> 2]
                                        ], <<<<2>>, "2">>, FALSE
                                      >>
                                    >>, <<
                                      <<
                                        [
                                          indexedArg275 \in {3} |->
                                            [field112 |-> "3", field113 |-> 3]
                                        ], <<<<3>>, "3">>, TRUE
                                      >>
                                    >>
                                  >>)))
                                IN
                                [
                                  terminalArg276 \in
                                    { [field135 |-> 1,
                                        field136 |-> "value1_OF_MODEL",
                                        field137 |-> "value1_OF_MODEL",
                                        field138 |-> "value1_OF_MODEL",
                                        field139 |-> 1,
                                        field140 |->
                                          [
                                            indexedArg277 \in {<<"1">>} |->
                                              "1"
                                          ],
                                        field141 |-> [field142 |-> 1]],
                                      [field135 |-> 2,
                                        field136 |-> "value2_OF_MODEL",
                                        field137 |-> "value2_OF_MODEL",
                                        field138 |-> "value2_OF_MODEL",
                                        field139 |-> 2,
                                        field140 |->
                                          [
                                            indexedArg278 \in {<<"2">>} |->
                                              "2"
                                          ],
                                        field141 |-> [field142 |-> 2]],
                                      [field135 |-> 3,
                                        field136 |-> "value3_OF_MODEL",
                                        field137 |-> "value3_OF_MODEL",
                                        field138 |-> "value3_OF_MODEL",
                                        field139 |-> 3,
                                        field140 |->
                                          [
                                            indexedArg279 \in {<<"3">>} |->
                                              "3"
                                          ],
                                        field141 |-> [field142 |-> 3]] } |->
                                    [field131 |-> 1,
                                      field132 |-> "default_OF_MODEL",
                                      field133 |-> 1,
                                      field134 |->
                                        <<
                                          <<
                                            [
                                              terminalArg280 \in { 1, 2, 3 } |->
                                                [field112 |-> "",
                                                  field113 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, var1
                                          >>
                                        >>]
                                ][
                                  [field135 |-> 1,
                                    field136 |-> "default_OF_MODEL",
                                    field137 |-> "default_OF_MODEL",
                                    field138 |-> "default_OF_MODEL",
                                    field139 |-> 1,
                                    field140 |->
                                      [
                                        terminalArg281 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          ""
                                      ],
                                    field141 |-> [field142 |-> 1]]
                                ][
                                  "field134"
                                ])[
                                  1
                                ]
                              [] IsFiniteSet((IF <<FALSE>>[1]
                              THEN DOMAIN Head(<<
                                [
                                  indexedArg282 \in {{TRUE}} |->
                                    [
                                      indexedArg283 \in {"value1_OF_MODEL"} |->
                                        {[
                                          indexedArg284 \in {"1"} |->
                                            "value1_OF_MODEL"
                                        ]}
                                    ]
                                ], [
                                  indexedArg285 \in {{FALSE}} |->
                                    [
                                      indexedArg286 \in {"value2_OF_MODEL"} |->
                                        {[
                                          indexedArg287 \in {"2"} |->
                                            "value2_OF_MODEL"
                                        ]}
                                    ]
                                ], [
                                  indexedArg288 \in {{TRUE}} |->
                                    [
                                      indexedArg289 \in {"value3_OF_MODEL"} |->
                                        {[
                                          indexedArg290 \in {"3"} |->
                                            "value3_OF_MODEL"
                                        ]}
                                    ]
                                ]
                              >>)
                              ELSE {
                                filtered291 \in
                                  { { TRUE, FALSE }, { TRUE, FALSE } }:
                                  var1
                              }))
                                -> LET (*
                                  @type: (() => <<(Int -> { field112: Str, field113: Int }), <<Seq(Int), Str>>, Bool>>);
                                *)
                                LocalOp292 ==
                                  (IF FALSE
                                  THEN <<
                                    [field143 |->
                                        <<
                                          [
                                            terminalArg293 \in { 1, 2, 3 } |->
                                              [field112 |-> "", field113 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>]
                                  >>
                                  ELSE <<
                                    [field143 |->
                                        <<
                                          [
                                            terminalArg294 \in { 1, 2, 3 } |->
                                              [field112 |-> "", field113 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, FALSE
                                        >>]
                                  >>)[
                                    1
                                  ][
                                    "field143"
                                  ]
                                IN
                                LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp295 ==
                                  <<
                                    [field144 |-> <<"1", "2", "3">>], "", 1, ""
                                  >>[
                                    3
                                  ]
                                    ^ (1 * 1)
                                IN
                                (CHOOSE bound296 \in { [
                                    indexedArg297 \in {{<<TRUE>>}} |->
                                      <<
                                        [
                                          indexedArg298 \in {1} |->
                                            [field112 |-> "1", field113 |-> 1]
                                        ], <<<<1>>, "1">>, TRUE
                                      >>
                                  ],
                                  [
                                    indexedArg299 \in {{<<FALSE>>}} |->
                                      <<
                                        [
                                          indexedArg300 \in {2} |->
                                            [field112 |-> "2", field113 |-> 2]
                                        ], <<<<2>>, "2">>, FALSE
                                      >>
                                  ],
                                  [
                                    indexedArg301 \in {{<<TRUE>>}} |->
                                      <<
                                        [
                                          indexedArg302 \in {3} |->
                                            [field112 |-> "3", field113 |-> 3]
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
                                            [field149 |-> <<"1", "2", "3">>,
                                              field150 |->
                                                { [field146 |-> "1",
                                                    field147 |-> TRUE,
                                                    field148 |-> 1],
                                                  [field146 |-> "2",
                                                    field147 |-> FALSE,
                                                    field148 |-> 2],
                                                  [field146 |-> "3",
                                                    field147 |-> TRUE,
                                                    field148 |-> 3] },
                                              field151 |->
                                                [
                                                  terminalArg306 \in { 1, 2, 3 } |->
                                                    [field112 |-> "",
                                                      field113 |-> 1]
                                                ]][
                                              "field151"
                                            ] EXCEPT
                                              ![Len(<<
                                                <<{"1"}, [field145 |-> 1], 1>>, <<
                                                  {"2"}, [field145 |-> 2], 2
                                                >>, <<
                                                  {"3"}, [field145 |-> 3], 3
                                                >>
                                              >>)] =
                                                CHOOSE bound303 \in { [field112 |->
                                                      "1",
                                                    field113 |-> 1],
                                                  [field112 |-> "2",
                                                    field113 |-> 2],
                                                  [field112 |-> "3",
                                                    field113 |-> 3] }:
                                                  var1
                                          ] EXCEPT
                                            ![-1] =
                                              IF FALSE
                                              THEN [field112 |-> "",
                                                field113 |-> 1]
                                              ELSE [field112 |-> "",
                                                field113 |-> 1]
                                        ] EXCEPT
                                          ![1 - 1] =
                                            CHOOSE bound304 \in { [field112 |->
                                                  "1",
                                                field113 |-> 1],
                                              [field112 |-> "2", field113 |-> 2],
                                              [field112 |-> "3", field113 |-> 3]
                                            }:
                                              var1
                                      ] EXCEPT
                                        ![<<1, 2, 3>>[1]] =
                                          [
                                            terminalArg305 \in { 1, 2, 3 } |->
                                              [field112 |-> "", field113 |-> 1]
                                          ][
                                            1
                                          ]
                                    ], (CASE CHOOSE bound307 \in { TRUE, FALSE }:
                                        var1
                                        -> [
                                          terminalArg308 \in { 1, 2, 3 } |->
                                            <<<<1, 2, 3>>, "">>
                                        ][
                                          1
                                        ]), (\E q309 \in { [field152 |->
                                          [ indexedArg310 \in {{TRUE}} |-> 1 ]],
                                      [field152 |->
                                          [ indexedArg311 \in {{FALSE}} |-> 2 ]],
                                      [field152 |->
                                          [ indexedArg312 \in {{TRUE}} |-> 3 ]] }:
                                      var1)
                                  >> EXCEPT
                                    ![1] =
                                      [
                                        terminalArg313 \in { 1, 2, 3 } |->
                                          [field112 |-> "", field113 |-> 1]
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
          @type: (({ field153: { field154: Str, field155: { field156: Int } } }, ({ field157: Bool } -> Int), { field158: Set({ field159: Str, field160: MODEL, field161: Bool, field162: Bool }), field163: Seq(Int), field164: <<Bool, Bool, Int, Set(Str), MODEL, Str, Bool>>, field165: (Str -> Str), field166: { field167: MODEL, field168: Bool, field169: Seq(MODEL) } }) => { field106: MODEL, field107: Seq((Str -> Int)), field108: <<Bool, Str>>, field109: Set(Str), field110: (MODEL -> Int) });
        *)
        LocalOp317(parameter314, parameter315, parameter316) ==
          [field106 |-> "default_OF_MODEL",
            field107 |->
              <<
                [ indexedArg318 \in {"1"} |-> 1 ], [
                  indexedArg319 \in {"2"} |->
                    2
                ], [ indexedArg320 \in {"3"} |-> 3 ]
              >>,
            field108 |-> <<FALSE, "">>,
            field109 |-> { "1", "2", "3" },
            field110 |->
              [
                terminalArg321 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  1
              ]]
        IN
        LET (*
          @type: (() => { field106: MODEL, field107: Seq((Str -> Int)), field108: <<Bool, Str>>, field109: Set(Str), field110: (MODEL -> Int) });
        *)
        LocalOp322 ==
          [field106 |-> "default_OF_MODEL",
            field107 |->
              <<
                [ indexedArg323 \in {"1"} |-> 1 ], [
                  indexedArg324 \in {"2"} |->
                    2
                ], [ indexedArg325 \in {"3"} |-> 3 ]
              >>,
            field108 |-> <<var1, "">>,
            field109 |-> { "1", "2", "3" },
            field110 |->
              [
                terminalArg326 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  1
              ]]
        IN
        [field106 |-> "default_OF_MODEL",
          field107 |->
            <<
              [ indexedArg327 \in {"1"} |-> 1 ], [
                indexedArg328 \in {"2"} |->
                  2
              ], [ indexedArg329 \in {"3"} |-> 3 ]
            >>,
          field108 |-> <<FALSE, "">>,
          field109 |-> { "1", "2", "3" },
          field110 |->
            [
              terminalArg330 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                1
            ]])[
          "field108"
        ][
          1
        ], var1, FALSE
      >>, var1)), FALSE))[
        1
      ])
      THEN { 1, 2, 3 }
      ELSE { 1, 2, 3 }:
        \E actionParam331 \in { <<[ indexedArg332 \in {TRUE} |-> TRUE ]>>,
          <<[ indexedArg333 \in {FALSE} |-> FALSE ]>> }:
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
                  -> (Head((SubSeq((label5 ::
                    (SubSeq([
                      (IF (LET (*
                        @type: ((<<{ field13: Seq(MODEL), field14: Bool, field15: Bool }>>) => Int);
                      *)
                      LocalOp7(parameter6) ==
                        (LET (*
                          @type: (() => { field16: Int });
                        *)
                        LocalOp8 ==
                          LET (*
                            @type: (() => { field17: Seq(Int), field18: Str });
                          *)
                          LocalOp9 ==
                            LET (*
                              @type: (() => <<Bool, (Str -> <<MODEL, Bool, Int, Str>>), (Int -> Seq(Bool)), (<<MODEL, MODEL>> -> Set(Bool))>>);
                            *)
                            LocalOp10 ==
                              [
                                (IF var1
                                THEN [field20 |-> var1,
                                  field21 |->
                                    <<
                                      <<
                                        "", { "value1_OF_MODEL",
                                          "value2_OF_MODEL" }, "", FALSE, [field19 |->
                                            <<
                                              var1, [
                                                terminalArg11 \in
                                                  { "1", "2", "3" } |->
                                                  <<
                                                    "default_OF_MODEL", FALSE, step,
                                                    ""
                                                  >>
                                              ], [
                                                terminalArg12 \in { 1, 2, 3 } |->
                                                  <<TRUE, FALSE>>
                                              ], [
                                                terminalArg13 \in
                                                  { <<
                                                      "value1_OF_MODEL", "value1_OF_MODEL"
                                                    >>,
                                                    <<
                                                      "value2_OF_MODEL", "value2_OF_MODEL"
                                                    >> } |->
                                                  { TRUE, FALSE }
                                              ]
                                            >>]
                                      >>
                                    >>][
                                  "field21"
                                ]
                                ELSE (Append((Head((Append(<<
                                  [field25 |->
                                      [
                                        indexedArg14 \in {{1}} |->
                                          "value1_OF_MODEL"
                                      ],
                                    field26 |->
                                      [
                                        indexedArg15 \in {"value1_OF_MODEL"} |->
                                          [field22 |-> "value1_OF_MODEL",
                                            field23 |-> TRUE,
                                            field24 |-> 1]
                                      ],
                                    field27 |->
                                      <<
                                        <<
                                          <<
                                            "1", {"value1_OF_MODEL"}, "1", TRUE,
                                            [field19 |->
                                                <<
                                                  TRUE, [
                                                    indexedArg16 \in {"1"} |->
                                                      <<
                                                        "value1_OF_MODEL", TRUE,
                                                        1, "1"
                                                      >>
                                                  ], [
                                                    indexedArg17 \in {1} |->
                                                      <<TRUE>>
                                                  ], [
                                                    indexedArg18 \in
                                                      {<<
                                                        "value1_OF_MODEL", "value1_OF_MODEL"
                                                      >>} |->
                                                      {TRUE}
                                                  ]
                                                >>]
                                          >>
                                        >>
                                      >>], [field25 |->
                                      [
                                        indexedArg19 \in {{2}} |->
                                          "value2_OF_MODEL"
                                      ],
                                    field26 |->
                                      [
                                        indexedArg20 \in {"value2_OF_MODEL"} |->
                                          [field22 |-> "value2_OF_MODEL",
                                            field23 |-> FALSE,
                                            field24 |-> 2]
                                      ],
                                    field27 |->
                                      <<
                                        <<
                                          <<
                                            "2", {"value2_OF_MODEL"}, "2", FALSE,
                                            [field19 |->
                                                <<
                                                  FALSE, [
                                                    indexedArg21 \in {"2"} |->
                                                      <<
                                                        "value2_OF_MODEL", FALSE,
                                                        2, "2"
                                                      >>
                                                  ], [
                                                    indexedArg22 \in {2} |->
                                                      <<FALSE>>
                                                  ], [
                                                    indexedArg23 \in
                                                      {<<
                                                        "value2_OF_MODEL", "value2_OF_MODEL"
                                                      >>} |->
                                                      {FALSE}
                                                  ]
                                                >>]
                                          >>
                                        >>
                                      >>], [field25 |->
                                      [
                                        indexedArg24 \in {{3}} |->
                                          "value3_OF_MODEL"
                                      ],
                                    field26 |->
                                      [
                                        indexedArg25 \in {"value3_OF_MODEL"} |->
                                          [field22 |-> "value3_OF_MODEL",
                                            field23 |-> TRUE,
                                            field24 |-> 3]
                                      ],
                                    field27 |->
                                      <<
                                        <<
                                          <<
                                            "3", {"value3_OF_MODEL"}, "3", TRUE,
                                            [field19 |->
                                                <<
                                                  TRUE, [
                                                    indexedArg26 \in {"3"} |->
                                                      <<
                                                        "value3_OF_MODEL", TRUE,
                                                        3, "3"
                                                      >>
                                                  ], [
                                                    indexedArg27 \in {3} |->
                                                      <<TRUE>>
                                                  ], [
                                                    indexedArg28 \in
                                                      {<<
                                                        "value3_OF_MODEL", "value3_OF_MODEL"
                                                      >>} |->
                                                      {TRUE}
                                                  ]
                                                >>]
                                          >>
                                        >>
                                      >>]
                                >>, [field25 |->
                                    [
                                      terminalArg29 \in { {1}, {2}, {3} } |->
                                        "default_OF_MODEL"
                                    ],
                                  field26 |->
                                    [
                                      terminalArg30 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        [field22 |-> "default_OF_MODEL",
                                          field23 |-> var1,
                                          field24 |-> 1]
                                    ],
                                  field27 |->
                                    <<
                                      <<
                                        <<
                                          "1", {"value1_OF_MODEL"}, "1", TRUE, [field19 |->
                                              <<
                                                TRUE, [
                                                  indexedArg31 \in {"1"} |->
                                                    <<
                                                      "value1_OF_MODEL", TRUE, 1,
                                                      "1"
                                                    >>
                                                ], [
                                                  indexedArg32 \in {1} |->
                                                    <<TRUE>>
                                                ], [
                                                  indexedArg33 \in
                                                    {<<
                                                      "value1_OF_MODEL", "value1_OF_MODEL"
                                                    >>} |->
                                                    {TRUE}
                                                ]
                                              >>]
                                        >>
                                      >>, <<
                                        <<
                                          "2", {"value2_OF_MODEL"}, "2", FALSE, [field19 |->
                                              <<
                                                FALSE, [
                                                  indexedArg34 \in {"2"} |->
                                                    <<
                                                      "value2_OF_MODEL", FALSE, 2,
                                                      "2"
                                                    >>
                                                ], [
                                                  indexedArg35 \in {2} |->
                                                    <<FALSE>>
                                                ], [
                                                  indexedArg36 \in
                                                    {<<
                                                      "value2_OF_MODEL", "value2_OF_MODEL"
                                                    >>} |->
                                                    {FALSE}
                                                ]
                                              >>]
                                        >>
                                      >>, <<
                                        <<
                                          "3", {"value3_OF_MODEL"}, "3", TRUE, [field19 |->
                                              <<
                                                TRUE, [
                                                  indexedArg37 \in {"3"} |->
                                                    <<
                                                      "value3_OF_MODEL", TRUE, 3,
                                                      "3"
                                                    >>
                                                ], [
                                                  indexedArg38 \in {3} |->
                                                    <<TRUE>>
                                                ], [
                                                  indexedArg39 \in
                                                    {<<
                                                      "value3_OF_MODEL", "value3_OF_MODEL"
                                                    >>} |->
                                                    {TRUE}
                                                ]
                                              >>]
                                        >>
                                      >>
                                    >>]))))[
                                  "field27"
                                ], [
                                  [
                                    (label40 ::
                                      <<
                                        <<
                                          "", { "value1_OF_MODEL",
                                            "value2_OF_MODEL" }, "", FALSE, [field19 |->
                                              <<
                                                var1, [
                                                  terminalArg41 \in
                                                    { "1", "2", "3" } |->
                                                    <<
                                                      "default_OF_MODEL", FALSE,
                                                      step, ""
                                                    >>
                                                ], [
                                                  terminalArg42 \in { 1, 2, 3 } |->
                                                    <<TRUE, FALSE>>
                                                ], [
                                                  terminalArg43 \in
                                                    { <<
                                                        "value1_OF_MODEL", "value1_OF_MODEL"
                                                      >>,
                                                      <<
                                                        "value2_OF_MODEL", "value2_OF_MODEL"
                                                      >> } |->
                                                    { TRUE, FALSE }
                                                ]
                                              >>]
                                        >>
                                      >>) EXCEPT
                                      ![1] =
                                        Head(<<
                                          <<
                                            "1", {"value1_OF_MODEL"}, "1", TRUE,
                                            [field19 |->
                                                <<
                                                  TRUE, [
                                                    indexedArg44 \in {"1"} |->
                                                      <<
                                                        "value1_OF_MODEL", TRUE,
                                                        1, "1"
                                                      >>
                                                  ], [
                                                    indexedArg45 \in {1} |->
                                                      <<TRUE>>
                                                  ], [
                                                    indexedArg46 \in
                                                      {<<
                                                        "value1_OF_MODEL", "value1_OF_MODEL"
                                                      >>} |->
                                                      {TRUE}
                                                  ]
                                                >>]
                                          >>, <<
                                            "2", {"value2_OF_MODEL"}, "2", FALSE,
                                            [field19 |->
                                                <<
                                                  FALSE, [
                                                    indexedArg47 \in {"2"} |->
                                                      <<
                                                        "value2_OF_MODEL", FALSE,
                                                        2, "2"
                                                      >>
                                                  ], [
                                                    indexedArg48 \in {2} |->
                                                      <<FALSE>>
                                                  ], [
                                                    indexedArg49 \in
                                                      {<<
                                                        "value2_OF_MODEL", "value2_OF_MODEL"
                                                      >>} |->
                                                      {FALSE}
                                                  ]
                                                >>]
                                          >>, <<
                                            "3", {"value3_OF_MODEL"}, "3", TRUE,
                                            [field19 |->
                                                <<
                                                  TRUE, [
                                                    indexedArg50 \in {"3"} |->
                                                      <<
                                                        "value3_OF_MODEL", TRUE,
                                                        3, "3"
                                                      >>
                                                  ], [
                                                    indexedArg51 \in {3} |->
                                                      <<TRUE>>
                                                  ], [
                                                    indexedArg52 \in
                                                      {<<
                                                        "value3_OF_MODEL", "value3_OF_MODEL"
                                                      >>} |->
                                                      {TRUE}
                                                  ]
                                                >>]
                                          >>
                                        >>)
                                  ] EXCEPT
                                    ![1] =
                                      <<
                                        var0["field0"], [
                                          terminalArg53 \in
                                            { <<1>>, <<2>>, <<3>> } |->
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" }
                                        ][
                                          <<1>>
                                        ], (Head(<<"1", "2", "3">>)), FALSE, [
                                          terminalArg54 \in { TRUE, FALSE } |->
                                            [field19 |->
                                                <<
                                                  var1, [
                                                    terminalArg55 \in
                                                      { "1", "2", "3" } |->
                                                      <<
                                                        "default_OF_MODEL", FALSE,
                                                        step, ""
                                                      >>
                                                  ], [
                                                    terminalArg56 \in
                                                      { 1, 2, 3 } |->
                                                      <<TRUE, FALSE>>
                                                  ], [
                                                    terminalArg57 \in
                                                      { <<
                                                          "value1_OF_MODEL", "value1_OF_MODEL"
                                                        >>,
                                                        <<
                                                          "value2_OF_MODEL", "value2_OF_MODEL"
                                                        >> } |->
                                                      { TRUE, FALSE }
                                                  ]
                                                >>]
                                        ][
                                          var1
                                        ]
                                      >>
                                ]))[
                                  step
                                ])[
                                  1
                                ] EXCEPT
                                  ![4] =
                                    \E q58 \in {<<
                                      [field28 |-> 1], [field28 |-> 2], [field28 |->
                                          3]
                                    >>}:
                                      (step - Cardinality({ "", "" }))
                                        - (IF IsFiniteSet((DOMAIN ([
                                          terminalArg59 \in { 1, 2, 3 } |->
                                            [field29 |-> ""]
                                        ])))
                                        THEN 1 \div (step \div 1)
                                        ELSE step)
                                        + (SubSeq((IF var1
                                        THEN <<1, 2, 3>> \o <<1, 2, 3>>
                                        ELSE Tail(<<1, 2, 3>>)), step, (CASE \E q60 \in
                                          { "1", "2", "3" }:
                                            FALSE
                                            -> [
                                              terminalArg61 \in { TRUE, FALSE } |->
                                                step
                                            ][
                                              var1
                                            ]
                                          [] OTHER -> step)))[
                                          step
                                        ]
                                        >= step
                              ][
                                5
                              ][
                                "field19"
                              ]
                            IN
                            [
                              (IF Len((IF { (IF TRUE
                                THEN Head(<<1, 2, 3>>)
                                ELSE step),
                                step,
                                (label62 :: 1),
                                ((LET (*
                                  @type: ((Set(Str), Set(<<MODEL, Bool, MODEL>>), { field31: Int, field32: Int }) => Int);
                                *)
                                LocalOp66(parameter63, parameter64, parameter65) ==
                                  step
                                IN
                                1)
                                  \div [field33 |-> step]["field33"]),
                                (LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp67 ==
                                  CASE FALSE -> 1 [] var1 -> step [] OTHER -> 1
                                IN
                                <<1, 2, 3>>[step]) }
                                \subseteq {<<<<1, 2, 3>>>>[1][
                                  [field34 |-> 1]["field34"]
                                ]}
                              THEN CHOOSE bound68 \in { <<
                                  "", [
                                    terminalArg69 \in { <<1>>, <<2>>, <<3>> } |->
                                      {"value1_OF_MODEL"}
                                  ], <<
                                    <<
                                      <<"value1_OF_MODEL">>, <<
                                        "value2_OF_MODEL"
                                      >>
                                    >>, "default_OF_MODEL", [field35 |-> step]
                                  >>, { [
                                      indexedArg70 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ],
                                    [
                                      indexedArg71 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ],
                                    [
                                      indexedArg72 \in {"3"} |->
                                        "value3_OF_MODEL"
                                    ] }
                                >>[
                                  3
                                ][
                                  1
                                ],
                                (IF var1
                                THEN IF FALSE
                                THEN <<
                                  <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                >>
                                ELSE <<
                                  <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                >>
                                ELSE Head(<<
                                  <<<<"value1_OF_MODEL">>>>, <<
                                    <<"value2_OF_MODEL">>
                                  >>
                                >>)),
                                (SubSeq([
                                  terminalArg73 \in { TRUE, FALSE } |->
                                    <<<<"value1_OF_MODEL">>>>
                                ][
                                  var1
                                ], [ terminalArg74 \in { 1, 2, 3 } |-> 1 ][step],
                                (1 + step))),
                                (CASE [field36 |-> FALSE,
                                    field37 |-> 1,
                                    field38 |-> step][
                                    "field36"
                                  ]
                                    -> Head(<<
                                      <<<<"value1_OF_MODEL">>>>, <<
                                        <<"value2_OF_MODEL">>
                                      >>
                                    >>)),
                                [
                                  terminalArg75 \in
                                    { {[field45 |-> {"value1_OF_MODEL"}]},
                                      {[field45 |-> {"value2_OF_MODEL"}]} } |->
                                    [field39 |-> var1,
                                      field40 |-> "default_OF_MODEL",
                                      field41 |-> {{"value1_OF_MODEL"}},
                                      field42 |-> <<<<"value1_OF_MODEL">>>>,
                                      field43 |-> {TRUE},
                                      field44 |-> <<1>>]
                                ][
                                  { [field45 |-> {"value1_OF_MODEL"}],
                                    [field45 |-> {"value2_OF_MODEL"}] }
                                ][
                                  "field42"
                                ] }:
                                IsFiniteSet((Head(<<{{1}}, {{2}}, {{3}}>>)
                                  \union ({ {1}, {2}, {3} }
                                    \intersect { {1}, {2}, {3} })))
                              ELSE Head(<<
                                <<<<"value1_OF_MODEL">>>>, <<
                                  <<"value2_OF_MODEL">>
                                >>
                              >>)
                                \o <<
                                  <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                >>))
                                \notin { 1, 2, 3 }
                              THEN [field30 |->
                                  [field17 |-> <<1, 2, 3>>, field18 |-> ""]]
                              ELSE [field30 |->
                                  [field17 |-> <<1, 2, 3>>, field18 |-> ""]])[
                                "field30"
                              ] EXCEPT
                                !["field17"] = <<1, 2, 3>>
                            ]
                          IN
                          [field16 |-> step]
                        IN
                        [field16 |-> 1])[
                          "field16"
                        ]
                      IN
                      <<FALSE, <<step>>>>)[
                        1
                      ]
                      THEN [
                        terminalArg76 \in
                          { [
                              indexedArg77 \in {"value1_OF_MODEL"} |->
                                [
                                  indexedArg78 \in {{TRUE}} |->
                                    "value1_OF_MODEL"
                                ]
                            ],
                            [
                              indexedArg79 \in {"value2_OF_MODEL"} |->
                                [
                                  indexedArg80 \in {{FALSE}} |->
                                    "value2_OF_MODEL"
                                ]
                            ] } |->
                          <<
                            [
                              indexedArg81 \in {<<{"1"}>>} |->
                                [field12 |->
                                    [field10 |-> "1", field11 |-> <<TRUE>>]]
                            ], [
                              indexedArg82 \in {<<{"2"}>>} |->
                                [field12 |->
                                    [field10 |-> "2", field11 |-> <<FALSE>>]]
                            ], [
                              indexedArg83 \in {<<{"3"}>>} |->
                                [field12 |->
                                    [field10 |-> "3", field11 |-> <<TRUE>>]]
                            ]
                          >>
                      ]
                      ELSE [
                        terminalArg84 \in
                          { [
                              indexedArg85 \in {"value1_OF_MODEL"} |->
                                [
                                  indexedArg86 \in {{TRUE}} |->
                                    "value1_OF_MODEL"
                                ]
                            ],
                            [
                              indexedArg87 \in {"value2_OF_MODEL"} |->
                                [
                                  indexedArg88 \in {{FALSE}} |->
                                    "value2_OF_MODEL"
                                ]
                            ] } |->
                          <<
                            [
                              indexedArg89 \in {<<{"1"}>>} |->
                                [field12 |->
                                    [field10 |-> "1", field11 |-> <<TRUE>>]]
                            ], [
                              indexedArg90 \in {<<{"2"}>>} |->
                                [field12 |->
                                    [field10 |-> "2", field11 |-> <<FALSE>>]]
                            ], [
                              indexedArg91 \in {<<{"3"}>>} |->
                                [field12 |->
                                    [field10 |-> "3", field11 |-> <<TRUE>>]]
                            ]
                          >>
                      ])[
                        [
                          terminalArg92 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            [
                              terminalArg93 \in { {TRUE}, {FALSE} } |->
                                "default_OF_MODEL"
                            ]
                        ]
                      ] EXCEPT
                        ![1] =
                          [
                            terminalArg94 \in
                              { <<{"1"}>>, <<{"2"}>>, <<{"3"}>> } |->
                              [field12 |->
                                  [field10 |-> "", field11 |-> <<TRUE, FALSE>>]]
                          ]
                    ], step, 1))), step, 1))))[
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
