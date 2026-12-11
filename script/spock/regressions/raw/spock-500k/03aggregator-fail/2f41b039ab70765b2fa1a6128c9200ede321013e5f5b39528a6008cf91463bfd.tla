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
Act91(actionArg90) ==
  var0'
      = (CHOOSE bound92 \in { (CHOOSE bound93 \in {[field0 |-> "",
          field1 |->
            Head((Tail([
              <<>> EXCEPT
                ![CHOOSE bound94 \in (CASE { (label95 ::
                      (label96 ::
                        (Head(<<[ terminalArg97 \in { 1, 2, 3 } |-> <<"">> ]>>))[
                          (CHOOSE bound98 \in { ((CHOOSE bound99 \in {
                              filtered100 \in
                                (LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp101 ==
                                  CASE (LET (*
                                      @type: ((<<Set(Str), (<<Bool>> -> { field50: MODEL }), Bool, Int>>) => Int);
                                    *)
                                    LocalOp103(parameter102) == 1
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp104 ==
                                      (CHOOSE bound105 \in {(IF FALSE
                                      THEN [field51 |-> 1,
                                        field52 |-> "default_OF_MODEL",
                                        field53 |-> <<"1">>]
                                      ELSE [field51 |-> 1,
                                        field52 |-> actionArg90,
                                        field53 |-> <<"1">>])}:
                                        [ terminalArg106 \in {"1"} |-> 1 ][""]
                                          \in DOMAIN (<<
                                            {"1"}, [
                                              terminalArg107 \in {<<TRUE>>} |->
                                                [field50 |-> "default_OF_MODEL"]
                                            ], var1, 1
                                          >>))[
                                        "field51"
                                      ]
                                    IN
                                    LET (*
                                      @type: (() => Int);
                                    *)
                                    LocalOp108 == LocalOp104
                                    IN
                                    LET (*
                                      @type: (((({ field54: Seq(MODEL), field55: Int, field56: <<MODEL, MODEL>> }) => Set(<<Str, MODEL>>)), Bool) => Int);
                                    *)
                                    LocalOp111(parameter109(_), parameter110) ==
                                      Len((Tail((CHOOSE bound112 \in {<<1>>}:
                                        var1))))
                                        \div (LET (*
                                          @type: (() => (<<Str, { field57: <<Bool>> }, Bool, <<Int>>, <<<<MODEL>>, <<Bool, MODEL>>>>, Str>> -> Seq(Int)));
                                        *)
                                        LocalOp113 ==
                                          [
                                            terminalArg114 \in
                                              {<<
                                                "1", [field57 |-> <<TRUE>>], TRUE,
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
                                          terminalArg115 \in
                                            {<<
                                              "1", [field57 |-> <<TRUE>>], TRUE,
                                              <<1>>, <<
                                                <<"value1_OF_MODEL">>, <<
                                                  TRUE, "value1_OF_MODEL"
                                                >>
                                              >>, "1"
                                            >>} |->
                                            <<1>>
                                        ])[
                                          (CASE FALSE
                                              -> <<
                                                "", [field57 |->
                                                    <<parameter110>>], var1, <<
                                                  1
                                                >>, <<
                                                  <<actionArg90>>, <<
                                                    FALSE, "default_OF_MODEL"
                                                  >>
                                                >>, ""
                                              >>
                                            [] OTHER
                                              -> <<
                                                "", [field57 |->
                                                    <<parameter110>>], var1, <<
                                                  1
                                                >>, <<
                                                  <<actionArg90>>, <<
                                                    FALSE, "default_OF_MODEL"
                                                  >>
                                                >>, ""
                                              >>)
                                        ][
                                          (Head([
                                            terminalArg116 \in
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
                                    LocalOp118(parameter117) ==
                                      <<
                                        <<
                                          [
                                            indexedArg119 \in {<<"1">>} |->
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
                                      @type: (({ field54: Seq(MODEL), field55: Int, field56: <<MODEL, MODEL>> }) => Set(<<Str, MODEL>>));
                                    *)
                                    Lambda121(parameter120) ==
                                      {<<"1", "value1_OF_MODEL">>}
                                    IN
                                    LocalOp111(Lambda121, (<<TRUE>> \o <<TRUE>>)[
                                      (CASE FALSE -> 1)
                                    ]))
                                      \div ((LET (*
                                        @type: (() => { field58: Int, field59: Seq(Str) });
                                      *)
                                      LocalOp122 ==
                                        CASE var1
                                            -> [field58 |-> 1,
                                              field59 |-> <<"1">>]
                                          [] FALSE
                                            -> [field58 |-> 1,
                                              field59 |-> <<"1">>]
                                          [] var1
                                            -> [field58 |-> 1,
                                              field59 |-> <<"1">>]
                                      IN
                                      LET (*
                                        @type: ((Seq(MODEL), Int, Int, <<Bool, Str, <<Str>>, Int, Bool, <<Str, (Int -> Bool), (MODEL -> Str)>>>>) => Int);
                                      *)
                                      LocalOp127(parameter123, parameter124, parameter125,
                                      parameter126) ==
                                        1 * parameter124
                                      IN
                                      1 + 1)
                                        * (SubSeq(<<1>>, 1, 1))[
                                          <<
                                            {"1"}, [
                                              terminalArg128 \in {<<TRUE>>} |->
                                                [field50 |-> actionArg90]
                                            ], FALSE, 1
                                          >>[
                                            4
                                          ]
                                        ]))
                                      < (CASE \A q129 \in Head((Append(<<
                                          {[field60 |->
                                              [ indexedArg130 \in {TRUE} |-> 1 ],
                                            field61 |-> {<<"value1_OF_MODEL">>}]}
                                        >>, {[field60 |->
                                            [ indexedArg131 \in {TRUE} |-> 1 ],
                                          field61 |-> {<<"value1_OF_MODEL">>}]}))):
                                          \E q132 \in {<<"value1_OF_MODEL">>}
                                            \intersect {<<"value1_OF_MODEL">>}:
                                            TRUE
                                          -> Cardinality({<<
                                            <<"value1_OF_MODEL">>
                                          >>})
                                            % (LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp133 ==
                                              [field62 |-> 1,
                                                field63 |-> "",
                                                field64 |-> "default_OF_MODEL",
                                                field65 |-> ""][
                                                "field62"
                                              ]
                                            IN
                                            LET (*
                                              @type: (() => Bool);
                                            *)
                                            LocalOp134 == var1
                                            IN
                                            1 \div 1)
                                        [] OTHER
                                          -> Len((Append((Append(<<"1">>, "")), (CHOOSE bound135 \in
                                          {"1"}:
                                            var1)))))
                                        \div (-(LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp136 ==
                                          <<
                                            <<
                                              1, "1", "value1_OF_MODEL", [
                                                indexedArg137 \in {1} |->
                                                  [field66 |-> "1"]
                                              ]
                                            >>
                                          >>[
                                            1
                                          ][
                                            1
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => { field67: Seq(Int), field68: Seq(<<Str, Str>>) });
                                        *)
                                        LocalOp138 ==
                                          CHOOSE bound139 \in {}: 1 \in {1}
                                        IN
                                        CASE FALSE -> IF var1 THEN 1 ELSE 1
                                          [] OTHER -> LocalOp136))
                                      -> IF var1
                                      THEN ((CHOOSE bound140 \in {1}:
                                        [
                                          terminalArg141 \in
                                            {[
                                              indexedArg142 \in {TRUE} |->
                                                [field69 |-> TRUE,
                                                  field70 |-> "value1_OF_MODEL",
                                                  field71 |-> {TRUE}]
                                            ]} |->
                                            FALSE
                                        ][
                                          [
                                            terminalArg143 \in {TRUE} |->
                                              [field69 |-> var1,
                                                field70 |-> actionArg90,
                                                field71 |-> {TRUE}]
                                          ]
                                        ])
                                        \div (IF var1
                                        THEN LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp144 == 1
                                        IN
                                        1
                                        ELSE [ terminalArg145 \in {"1"} |-> 1 ][
                                          ""
                                        ])
                                        - ((1 \div 1) * (1 - 1))
                                          ^ (Head(<<<<1>>>>))[(Len(<<TRUE>>))])
                                        - (CHOOSE bound146 \in {(Head(<<<<1>>>>[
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
      LocalOp150(parameter147, parameter148, parameter149) ==
        { parameter149,
          "default_OF_MODEL",
          (CHOOSE bound151 \in (SubSeq(<<>>, (CASE parameter147
              \notin (label152 ::
                { (CASE [field76 |-> <<{1}, {2}>>,
                      field77 |->
                        (LET (*
                          @type: (() => MODEL);
                        *)
                        LocalOp153 ==
                          (label154 :: (label155 :: [field79 |-> parameter149]))[
                            "field79"
                          ]
                        IN
                        LET (*
                          @type: (() => Seq((Bool -> Int)));
                        *)
                        LocalOp156 ==
                          Tail((label157 ::
                            (SubSeq([
                              (CASE (CHOOSE bound158 \in IF IF parameter147
                                  /= ""
                                THEN IsFiniteSet({ 1, 2 })
                                ELSE CHOOSE bound159 \in { TRUE, FALSE }:
                                  bound159
                                THEN CHOOSE bound160 \in {{ TRUE, FALSE }}:
                                  1 > 1
                                ELSE IF LET (*
                                  @type: (() => Bool);
                                *)
                                LocalOp161 == FALSE
                                IN
                                FALSE
                                THEN label162 :: { TRUE, FALSE }
                                ELSE { FALSE, FALSE }:
                                  (Head(<<
                                    [
                                      indexedArg163 \in {<<1>>} |->
                                        <<
                                          [
                                            indexedArg164 \in
                                              {<<TRUE, TRUE, "value1_OF_MODEL">>} |->
                                              TRUE
                                          ], TRUE, TRUE
                                        >>
                                    ], [
                                      indexedArg165 \in {<<2>>} |->
                                        <<
                                          [
                                            indexedArg166 \in
                                              {<<
                                                FALSE, FALSE, "value2_OF_MODEL"
                                              >>} |->
                                              FALSE
                                          ], FALSE, FALSE
                                        >>
                                    ]
                                  >>))[
                                    (Head(<<<<1>>, <<2>>>>))
                                  ][
                                    3
                                  ])
                                  => <<[ terminalArg167 \in { 1, 2 } |-> 1 ]>>[
                                    1
                                  ][
                                    (1 % 1)
                                  ]
                                    + Len(<<>>)
                                    >= (IF <<
                                      [
                                        terminalArg168 \in { <<1>>, <<2>> } |->
                                          parameter147
                                      ], ""
                                    >>[
                                      1
                                    ]
                                      = Head(<<
                                        [ indexedArg169 \in {<<1>>} |-> "1" ], [
                                          indexedArg170 \in {<<2>>} |->
                                            "2"
                                        ]
                                      >>)
                                    THEN CASE IF FALSE THEN FALSE ELSE FALSE
                                        -> LET (*
                                          @type: ((<<MODEL>>, { field82: Str }, { field83: Str, field84: Str }, { field85: Bool }) => Seq({ field86: { field87: Bool, field88: Bool, field89: Str } }));
                                        *)
                                        LocalOp175(parameter171, parameter172, parameter173,
                                        parameter174) ==
                                          <<
                                            [field86 |->
                                                [field87 |-> TRUE,
                                                  field88 |-> TRUE,
                                                  field89 |-> "1"]], [field86 |->
                                                [field87 |-> FALSE,
                                                  field88 |-> FALSE,
                                                  field89 |-> "2"]]
                                          >>
                                        IN
                                        LET (*
                                          @type: (({ field90: Seq(Int) }, (Set(Int) -> MODEL), ((Int) => (Int -> (Str -> Bool)))) => MODEL);
                                        *)
                                        LocalOp179(parameter176, parameter177, parameter178(_)) ==
                                          parameter149
                                        IN
                                        1
                                    ELSE [field91 |-> 1]["field91"] + <<1>>[1])
                                  -> label180 ::
                                    (label181 ::
                                      (Head((IF FALSE
                                      THEN <<
                                        <<
                                          [
                                            terminalArg182 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              parameter147
                                          ], 1, ""
                                        >>, <<
                                          <<
                                            <<
                                              "value1_OF_MODEL", 1, <<
                                                [
                                                  indexedArg183 \in {TRUE} |->
                                                    1
                                                ]
                                              >>, "value1_OF_MODEL", [field80 |->
                                                  <<TRUE, "value1_OF_MODEL", 1>>,
                                                field81 |-> "value1_OF_MODEL"]
                                            >>
                                          >>, <<
                                            <<
                                              "value2_OF_MODEL", 2, <<
                                                [
                                                  indexedArg184 \in {FALSE} |->
                                                    2
                                                ]
                                              >>, "value2_OF_MODEL", [field80 |->
                                                  <<
                                                    FALSE, "value2_OF_MODEL", 2
                                                  >>,
                                                field81 |-> "value2_OF_MODEL"]
                                            >>
                                          >>
                                        >>
                                      >>
                                      ELSE <<
                                        <<
                                          [
                                            terminalArg185 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              parameter147
                                          ], 1, ""
                                        >>, <<
                                          <<
                                            <<
                                              "value1_OF_MODEL", 1, <<
                                                [
                                                  indexedArg186 \in {TRUE} |->
                                                    1
                                                ]
                                              >>, "value1_OF_MODEL", [field80 |->
                                                  <<TRUE, "value1_OF_MODEL", 1>>,
                                                field81 |-> "value1_OF_MODEL"]
                                            >>
                                          >>, <<
                                            <<
                                              "value2_OF_MODEL", 2, <<
                                                [
                                                  indexedArg187 \in {FALSE} |->
                                                    2
                                                ]
                                              >>, "value2_OF_MODEL", [field80 |->
                                                  <<
                                                    FALSE, "value2_OF_MODEL", 2
                                                  >>,
                                                field81 |-> "value2_OF_MODEL"]
                                            >>
                                          >>
                                        >>
                                      >>)[
                                        2
                                      ])))
                                [] OTHER
                                  -> [
                                    (label188 ::
                                      <<
                                        <<
                                          "default_OF_MODEL", 1, <<
                                            [ indexedArg189 \in {TRUE} |-> 1 ], [
                                              indexedArg190 \in {FALSE} |->
                                                2
                                            ]
                                          >>, parameter149, [field80 |->
                                              <<FALSE, "default_OF_MODEL", 1>>,
                                            field81 |-> parameter149]
                                        >>
                                      >>) EXCEPT
                                      ![1] =
                                        [
                                          [
                                            [field92 |->
                                                <<
                                                  "default_OF_MODEL", 1, <<
                                                    [
                                                      indexedArg191 \in {TRUE} |->
                                                        1
                                                    ], [
                                                      indexedArg192 \in {FALSE} |->
                                                        2
                                                    ]
                                                  >>, parameter149, [field80 |->
                                                      <<
                                                        FALSE, "default_OF_MODEL",
                                                        1
                                                      >>,
                                                    field81 |-> parameter149]
                                                >>] EXCEPT
                                              !["field92"] =
                                                CASE FALSE
                                                    -> <<
                                                      "default_OF_MODEL", 1, <<
                                                        [
                                                          indexedArg193 \in
                                                            {TRUE} |->
                                                            1
                                                        ], [
                                                          indexedArg194 \in
                                                            {FALSE} |->
                                                            2
                                                        ]
                                                      >>, parameter149, [field80 |->
                                                          <<
                                                            FALSE, "default_OF_MODEL",
                                                            1
                                                          >>,
                                                        field81 |-> parameter149]
                                                    >>
                                                  [] FALSE
                                                    -> <<
                                                      "default_OF_MODEL", 1, <<
                                                        [
                                                          indexedArg195 \in
                                                            {TRUE} |->
                                                            1
                                                        ], [
                                                          indexedArg196 \in
                                                            {FALSE} |->
                                                            2
                                                        ]
                                                      >>, parameter149, [field80 |->
                                                          <<
                                                            FALSE, "default_OF_MODEL",
                                                            1
                                                          >>,
                                                        field81 |-> parameter149]
                                                    >>
                                                  [] FALSE
                                                    -> <<
                                                      "default_OF_MODEL", 1, <<
                                                        [
                                                          indexedArg197 \in
                                                            {TRUE} |->
                                                            1
                                                        ], [
                                                          indexedArg198 \in
                                                            {FALSE} |->
                                                            2
                                                        ]
                                                      >>, parameter149, [field80 |->
                                                          <<
                                                            FALSE, "default_OF_MODEL",
                                                            1
                                                          >>,
                                                        field81 |-> parameter149]
                                                    >>
                                          ][
                                            "field92"
                                          ] EXCEPT
                                            ![2] =
                                              [
                                                terminalArg199 \in
                                                  { <<{"value1_OF_MODEL"}, {1}>>,
                                                    <<{"value2_OF_MODEL"}, {2}>>
                                                  } |->
                                                  1
                                              ][
                                                (Head(<<
                                                  [field93 |->
                                                      <<
                                                        {"value1_OF_MODEL"}, {1}
                                                      >>,
                                                    field94 |->
                                                      <<
                                                        [
                                                          indexedArg200 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ]
                                                      >>], [field93 |->
                                                      <<
                                                        {"value2_OF_MODEL"}, {2}
                                                      >>,
                                                    field94 |->
                                                      <<
                                                        [
                                                          indexedArg201 \in
                                                            {FALSE} |->
                                                            "2"
                                                        ]
                                                      >>]
                                                >>))[
                                                  "field93"
                                                ]
                                              ]
                                        ]
                                  ]) EXCEPT
                                ![1] =
                                  (CASE ~({parameter147}
                                      \subseteq { parameter147, "" }
                                        \union { parameter147, "" })
                                      -> <<
                                        [
                                          [field96 |->
                                              [field95 |->
                                                  <<"default_OF_MODEL">>]][
                                            "field96"
                                          ] EXCEPT
                                            !["field95"] =
                                              [field97 |-> parameter147,
                                                field98 |-> <<parameter149>>][
                                                "field98"
                                              ]
                                        ][
                                          "field95"
                                        ], (CHOOSE bound202 \in DOMAIN ([
                                          [
                                            terminalArg203 \in
                                              { <<
                                                  "value1_OF_MODEL", 1, <<
                                                    [
                                                      indexedArg204 \in {TRUE} |->
                                                        1
                                                    ]
                                                  >>, "value1_OF_MODEL", [field80 |->
                                                      <<
                                                        TRUE, "value1_OF_MODEL",
                                                        1
                                                      >>,
                                                    field81 |->
                                                      "value1_OF_MODEL"]
                                                >>,
                                                <<
                                                  "value2_OF_MODEL", 2, <<
                                                    [
                                                      indexedArg205 \in {FALSE} |->
                                                        2
                                                    ]
                                                  >>, "value2_OF_MODEL", [field80 |->
                                                      <<
                                                        FALSE, "value2_OF_MODEL",
                                                        2
                                                      >>,
                                                    field81 |->
                                                      "value2_OF_MODEL"]
                                                >> } |->
                                              <<
                                                "", "default_OF_MODEL", FALSE, {"value1_OF_MODEL"}
                                              >>
                                          ] EXCEPT
                                            ![<<
                                              parameter149, 1, <<
                                                [
                                                  indexedArg206 \in {TRUE} |->
                                                    1
                                                ], [
                                                  indexedArg207 \in {FALSE} |->
                                                    2
                                                ]
                                              >>, "default_OF_MODEL", [field80 |->
                                                  <<FALSE, parameter149, 1>>,
                                                field81 |-> "default_OF_MODEL"]
                                            >>] =
                                              <<
                                                parameter147, parameter149, FALSE,
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }
                                              >>
                                        ]):
                                          <<
                                            [
                                              indexedArg208 \in {<<TRUE>>} |->
                                                <<[field99 |-> 1]>>
                                            ], [
                                              indexedArg209 \in {<<FALSE>>} |->
                                                <<[field99 |-> 2]>>
                                            ]
                                          >>[
                                            1
                                          ]
                                            = [field100 |->
                                                [
                                                  terminalArg210 \in
                                                    { <<TRUE>>, <<FALSE>> } |->
                                                    <<[field99 |-> 1]>>
                                                ]][
                                              "field100"
                                            ])
                                      >>
                                    [] parameter147 = "m"
                                      -> <<
                                        <<"default_OF_MODEL">>, <<
                                          parameter149, 1, <<
                                            [ indexedArg211 \in {TRUE} |-> 1 ], [
                                              indexedArg212 \in {FALSE} |->
                                                2
                                            ]
                                          >>, "default_OF_MODEL", [field80 |->
                                              <<FALSE, parameter149, 1>>,
                                            field81 |-> "default_OF_MODEL"]
                                        >>
                                      >>)[
                                    2
                                  ]
                            ][
                              1
                            ][
                              3
                            ], 1, 1))))
                        IN
                        <<
                          [ indexedArg213 \in {TRUE} |-> 1 ], [
                            indexedArg214 \in {FALSE} |->
                              2
                          ]
                        >>)
                          \o <<
                            [ indexedArg215 \in {TRUE} |-> 1 ], [
                              indexedArg216 \in {FALSE} |->
                                2
                            ]
                          >>,
                      field78 |-> 1][
                      "field78"
                    ]
                      * 1
                      > 1
                      -> ""),
                  parameter147,
                  "",
                  parameter147 })
              => FALSE
              -> [field74 |-> <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>,
                field75 |-> 1])[
            "field75"
          ], 1))[
            1
          ]:
            FALSE),
          parameter149,
          "default_OF_MODEL",
          parameter149,
          "default_OF_MODEL" }
      IN
      <<
        [field72 |-> <<1, FALSE>>,
          field73 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }], <<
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
  ((\E actionParam217 \in IF ~((Append((Append(<<
        FALSE, (LET (*
          @type: (() => { field101: MODEL, field102: Seq((Str -> Int)), field103: <<Bool, Str>>, field104: Set(Str), field105: (MODEL -> Int) });
        *)
        LocalOp218 ==
          [
            [field101 |-> "default_OF_MODEL",
              field102 |->
                <<
                  [ indexedArg219 \in {"1"} |-> 1 ], [
                    indexedArg220 \in {"2"} |->
                      2
                  ], [ indexedArg221 \in {"3"} |-> 3 ]
                >>,
              field103 |-> <<var1, "">>,
              field104 |-> { "1", "2", "3" },
              field105 |->
                [
                  terminalArg222 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                    1
                ]] EXCEPT
              !["field105"] =
                (Tail(<<
                  [field106 |-> "default_OF_MODEL"], FALSE, "default_OF_MODEL", <<
                    <<
                      <<TRUE, [ indexedArg223 \in {"value1_OF_MODEL"} |-> 1 ]>>
                    >>, <<
                      <<FALSE, [ indexedArg224 \in {"value2_OF_MODEL"} |-> 2 ]>>
                    >>, <<
                      <<TRUE, [ indexedArg225 \in {"value3_OF_MODEL"} |-> 3 ]>>
                    >>
                  >>
                >>[
                  4
                ]))[
                  (CASE (CASE (LET (*
                          @type: (() => <<Str, (Str -> Bool)>>);
                        *)
                        LocalOp226 ==
                          <<
                            "", [
                              terminalArg227 \in { "1", "2", "3" } |->
                                var1
                            ]
                          >>
                        IN
                        LET (*
                          @type: ((Int) => <<Bool>>);
                        *)
                        LocalOp229(parameter228) == <<((var1 <=> var1))>>
                        IN
                        LET (*
                          @type: (() => <<Bool>>);
                        *)
                        LocalOp230 ==
                          (CASE ~(Head((CASE [
                                (Append((<<
                                  [field109 |-> TRUE,
                                    field110 |-> "value1_OF_MODEL"], [field109 |->
                                      FALSE,
                                    field110 |-> "value2_OF_MODEL"]
                                >>
                                  \o <<
                                    [field109 |-> TRUE,
                                      field110 |-> "value1_OF_MODEL"], [field109 |->
                                        FALSE,
                                      field110 |-> "value2_OF_MODEL"]
                                  >>), [field109 |-> FALSE,
                                  field110 |-> "default_OF_MODEL"])) EXCEPT
                                  ![1 \div (1 % 1)] =
                                    CHOOSE bound231 \in [
                                      terminalArg232 \in
                                        { [ indexedArg233 \in {1} |-> <<1>> ],
                                          [ indexedArg234 \in {2} |-> <<2>> ],
                                          [ indexedArg235 \in {3} |-> <<3>> ] } |->
                                        { [field109 |-> TRUE,
                                            field110 |-> "value1_OF_MODEL"],
                                          [field109 |-> FALSE,
                                            field110 |-> "value2_OF_MODEL"] }
                                    ][
                                      [
                                        terminalArg236 \in { 1, 2, 3 } |->
                                          <<1, 2, 3>>
                                      ]
                                    ]:
                                      var1
                              ]
                                /= [field115 |-> "",
                                  field116 |-> [field114 |-> { TRUE, FALSE }],
                                  field117 |->
                                    [
                                      terminalArg237 \in { {1}, {2}, {3} } |->
                                        [field111 |-> 1,
                                          field112 |->
                                            <<
                                              [field109 |-> TRUE,
                                                field110 |-> "value1_OF_MODEL"],
                                              [field109 |-> FALSE,
                                                field110 |-> "value2_OF_MODEL"]
                                            >>,
                                          field113 |-> 1]
                                    ]][
                                  "field117"
                                ][
                                  { 1, 1, 1, 1, 1, 1 }
                                ][
                                  "field112"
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
                                      @type: ((MODEL) => (Set((<<Str>> -> MODEL)) -> <<(Int -> { field107: Str, field108: Int }), <<Seq(Int), Str>>, Bool>>));
                                    *)
                                    LocalOp239(parameter238) ==
                                      [
                                        terminalArg240 \in
                                          { {[
                                              indexedArg241 \in {<<"1">>} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg242 \in {<<"2">>} |->
                                                "value2_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg243 \in {<<"3">>} |->
                                                "value3_OF_MODEL"
                                            ]} } |->
                                          <<
                                            [
                                              terminalArg244 \in { 1, 2, 3 } |->
                                                [field107 |-> "",
                                                  field108 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, var1
                                          >>
                                      ]
                                    IN
                                    LET (*
                                      @type: ((Seq(MODEL), Str) => (Set((<<Str>> -> MODEL)) -> <<(Int -> { field107: Str, field108: Int }), <<Seq(Int), Str>>, Bool>>));
                                    *)
                                    LocalOp247(parameter245, parameter246) ==
                                      [
                                        terminalArg248 \in
                                          { {[
                                              indexedArg249 \in {<<"1">>} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg250 \in {<<"2">>} |->
                                                "value2_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg251 \in {<<"3">>} |->
                                                "value3_OF_MODEL"
                                            ]} } |->
                                          <<
                                            [
                                              terminalArg252 \in { 1, 2, 3 } |->
                                                [field107 |-> "",
                                                  field108 |-> 1]
                                            ], <<<<1, 2, 3>>, parameter246>>, FALSE
                                          >>
                                      ]
                                    IN
                                    [
                                      terminalArg253 \in
                                        { {[
                                            indexedArg254 \in {<<"1">>} |->
                                              "value1_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg255 \in {<<"2">>} |->
                                              "value2_OF_MODEL"
                                          ]},
                                          {[
                                            indexedArg256 \in {<<"3">>} |->
                                              "value3_OF_MODEL"
                                          ]} } |->
                                        <<
                                          [
                                            terminalArg257 \in { 1, 2, 3 } |->
                                              [field107 |-> "", field108 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>
                                    ]
                                ELSE IF CHOOSE bound258 \in { TRUE, FALSE }:
                                  FALSE
                                THEN <<
                                  "default_OF_MODEL", [
                                    terminalArg259 \in
                                      { {[
                                          indexedArg260 \in {<<"1">>} |->
                                            "value1_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg261 \in {<<"2">>} |->
                                            "value2_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg262 \in {<<"3">>} |->
                                            "value3_OF_MODEL"
                                        ]} } |->
                                      <<
                                        [
                                          terminalArg263 \in { 1, 2, 3 } |->
                                            [field107 |-> "", field108 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, var1
                                      >>
                                  ], FALSE
                                >>[
                                  2
                                ]
                                ELSE [
                                  [
                                    terminalArg264 \in
                                      { {[
                                          indexedArg265 \in {<<"1">>} |->
                                            "value1_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg266 \in {<<"2">>} |->
                                            "value2_OF_MODEL"
                                        ]},
                                        {[
                                          indexedArg267 \in {<<"3">>} |->
                                            "value3_OF_MODEL"
                                        ]} } |->
                                      <<
                                        [
                                          terminalArg268 \in { 1, 2, 3 } |->
                                            [field107 |-> "", field108 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, var1
                                      >>
                                  ] EXCEPT
                                    ![{ [
                                        indexedArg269 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg270 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg271 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }] =
                                      <<
                                        [
                                          terminalArg272 \in { 1, 2, 3 } |->
                                            [field107 |-> "", field108 |-> 1]
                                        ], <<<<1, 2, 3>>, "">>, FALSE
                                      >>
                                ])[
                                  (CHOOSE bound273 \in { (IF var1
                                    THEN { [
                                        indexedArg274 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg275 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg276 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }
                                    ELSE { [
                                        indexedArg277 \in {<<"1">>} |->
                                          "value1_OF_MODEL"
                                      ],
                                      [
                                        indexedArg278 \in {<<"2">>} |->
                                          "value2_OF_MODEL"
                                      ],
                                      [
                                        indexedArg279 \in {<<"3">>} |->
                                          "value3_OF_MODEL"
                                      ] }),
                                    {[
                                      terminalArg280 \in
                                        { <<"1">>, <<"2">>, <<"3">> } |->
                                        "default_OF_MODEL"
                                    ]},
                                    {
                                      ([
                                        terminalArg287 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          "default_OF_MODEL"
                                      ]):
                                        mapped281 \in { 1, 2, 3 },
                                        mapped282 \in { "1", "2", "3" },
                                        mapped283 \in
                                          { [ indexedArg284 \in {1} |-> TRUE ],
                                            [ indexedArg285 \in {2} |-> FALSE ],
                                            [ indexedArg286 \in {3} |-> TRUE ] }
                                    } }:
                                    FALSE)
                                ]
                              [] CHOOSE bound288 \in UNION (SUBSET ({})):
                                [field119 |-> <<"1", "2", "3">>,
                                  field120 |-> <<TRUE, FALSE>>,
                                  field121 |-> <<1, 2, 3>>,
                                  field122 |-> "default_OF_MODEL",
                                  field123 |-> [field118 |-> "default_OF_MODEL"]][
                                  "field120"
                                ][
                                  [
                                    terminalArg289 \in
                                      { <<
                                          <<
                                            [ indexedArg290 \in {"1"} |-> "1" ]
                                          >>
                                        >>,
                                        <<
                                          <<
                                            [ indexedArg291 \in {"2"} |-> "2" ]
                                          >>
                                        >>,
                                        <<
                                          <<
                                            [ indexedArg292 \in {"3"} |-> "3" ]
                                          >>
                                        >> } |->
                                      1
                                  ][
                                    <<
                                      <<[ indexedArg293 \in {"1"} |-> "1" ]>>, <<
                                        [ indexedArg294 \in {"2"} |-> "2" ]
                                      >>, <<
                                        [ indexedArg295 \in {"3"} |-> "3" ]
                                      >>
                                    >>
                                  ]
                                ]
                                  = (<<
                                    { [field124 |-> "1"],
                                      [field124 |-> "2"],
                                      [field124 |-> "3"] }
                                  >>[
                                    1
                                  ]
                                    \notin [field125 |->
                                        { {[field124 |-> "1"]},
                                          {[field124 |-> "2"]},
                                          {[field124 |-> "3"]} }][
                                      "field125"
                                    ])
                                -> (LET (*
                                  @type: ((Str) => <<<<(Int -> { field107: Str, field108: Int }), <<Seq(Int), Str>>, Bool>>>>);
                                *)
                                LocalOp297(parameter296) ==
                                  IF CHOOSE bound298 \in { TRUE, FALSE }:
                                    bound298
                                  THEN [
                                    <<
                                      <<
                                        [
                                          terminalArg299 \in { 1, 2, 3 } |->
                                            [field107 |-> "", field108 |-> 1]
                                        ], <<<<1, 2, 3>>, parameter296>>, FALSE
                                      >>
                                    >> EXCEPT
                                      ![1] =
                                        <<
                                          [
                                            terminalArg300 \in { 1, 2, 3 } |->
                                              [field107 |-> "", field108 |-> 1]
                                          ], <<<<1, 2, 3>>, parameter296>>, var1
                                        >>
                                  ]
                                  ELSE <<
                                    <<
                                      [
                                        terminalArg301 \in { 1, 2, 3 } |->
                                          [field107 |-> "", field108 |-> 1]
                                      ], <<<<1, 2, 3>>, parameter296>>, FALSE
                                    >>
                                  >>
                                IN
                                LET (*
                                  @type: (() => <<<<(Int -> { field107: Str, field108: Int }), <<Seq(Int), Str>>, Bool>>>>);
                                *)
                                LocalOp302 ==
                                  Head((Tail(<<
                                    <<
                                      <<
                                        [
                                          indexedArg303 \in {1} |->
                                            [field107 |-> "1", field108 |-> 1]
                                        ], <<<<1>>, "1">>, TRUE
                                      >>
                                    >>, <<
                                      <<
                                        [
                                          indexedArg304 \in {2} |->
                                            [field107 |-> "2", field108 |-> 2]
                                        ], <<<<2>>, "2">>, FALSE
                                      >>
                                    >>, <<
                                      <<
                                        [
                                          indexedArg305 \in {3} |->
                                            [field107 |-> "3", field108 |-> 3]
                                        ], <<<<3>>, "3">>, TRUE
                                      >>
                                    >>
                                  >>)))
                                IN
                                [
                                  terminalArg306 \in
                                    { [field130 |-> 1,
                                        field131 |-> "value1_OF_MODEL",
                                        field132 |-> "value1_OF_MODEL",
                                        field133 |-> "value1_OF_MODEL",
                                        field134 |-> 1,
                                        field135 |->
                                          [
                                            indexedArg307 \in {<<"1">>} |->
                                              "1"
                                          ],
                                        field136 |-> [field137 |-> 1]],
                                      [field130 |-> 2,
                                        field131 |-> "value2_OF_MODEL",
                                        field132 |-> "value2_OF_MODEL",
                                        field133 |-> "value2_OF_MODEL",
                                        field134 |-> 2,
                                        field135 |->
                                          [
                                            indexedArg308 \in {<<"2">>} |->
                                              "2"
                                          ],
                                        field136 |-> [field137 |-> 2]],
                                      [field130 |-> 3,
                                        field131 |-> "value3_OF_MODEL",
                                        field132 |-> "value3_OF_MODEL",
                                        field133 |-> "value3_OF_MODEL",
                                        field134 |-> 3,
                                        field135 |->
                                          [
                                            indexedArg309 \in {<<"3">>} |->
                                              "3"
                                          ],
                                        field136 |-> [field137 |-> 3]] } |->
                                    [field126 |-> 1,
                                      field127 |-> "default_OF_MODEL",
                                      field128 |-> 1,
                                      field129 |->
                                        <<
                                          <<
                                            [
                                              terminalArg310 \in { 1, 2, 3 } |->
                                                [field107 |-> "",
                                                  field108 |-> 1]
                                            ], <<<<1, 2, 3>>, "">>, var1
                                          >>
                                        >>]
                                ][
                                  [field130 |-> 1,
                                    field131 |-> "default_OF_MODEL",
                                    field132 |-> "default_OF_MODEL",
                                    field133 |-> "default_OF_MODEL",
                                    field134 |-> 1,
                                    field135 |->
                                      [
                                        terminalArg311 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          ""
                                      ],
                                    field136 |-> [field137 |-> 1]]
                                ][
                                  "field129"
                                ])[
                                  1
                                ]
                              [] IsFiniteSet((IF <<FALSE>>[1]
                              THEN DOMAIN Head(<<
                                [
                                  indexedArg312 \in {{TRUE}} |->
                                    [
                                      indexedArg313 \in {"value1_OF_MODEL"} |->
                                        {[
                                          indexedArg314 \in {"1"} |->
                                            "value1_OF_MODEL"
                                        ]}
                                    ]
                                ], [
                                  indexedArg315 \in {{FALSE}} |->
                                    [
                                      indexedArg316 \in {"value2_OF_MODEL"} |->
                                        {[
                                          indexedArg317 \in {"2"} |->
                                            "value2_OF_MODEL"
                                        ]}
                                    ]
                                ], [
                                  indexedArg318 \in {{TRUE}} |->
                                    [
                                      indexedArg319 \in {"value3_OF_MODEL"} |->
                                        {[
                                          indexedArg320 \in {"3"} |->
                                            "value3_OF_MODEL"
                                        ]}
                                    ]
                                ]
                              >>)
                              ELSE {
                                filtered321 \in
                                  { { TRUE, FALSE }, { TRUE, FALSE } }:
                                  var1
                              }))
                                -> LET (*
                                  @type: (() => <<(Int -> { field107: Str, field108: Int }), <<Seq(Int), Str>>, Bool>>);
                                *)
                                LocalOp322 ==
                                  (IF FALSE
                                  THEN <<
                                    [field138 |->
                                        <<
                                          [
                                            terminalArg323 \in { 1, 2, 3 } |->
                                              [field107 |-> "", field108 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, var1
                                        >>]
                                  >>
                                  ELSE <<
                                    [field138 |->
                                        <<
                                          [
                                            terminalArg324 \in { 1, 2, 3 } |->
                                              [field107 |-> "", field108 |-> 1]
                                          ], <<<<1, 2, 3>>, "">>, FALSE
                                        >>]
                                  >>)[
                                    1
                                  ][
                                    "field138"
                                  ]
                                IN
                                LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp325 ==
                                  <<
                                    [field139 |-> <<"1", "2", "3">>], "", 1, ""
                                  >>[
                                    3
                                  ]
                                    ^ (1 * 1)
                                IN
                                (CHOOSE bound326 \in { [
                                    indexedArg327 \in {{<<TRUE>>}} |->
                                      <<
                                        [
                                          indexedArg328 \in {1} |->
                                            [field107 |-> "1", field108 |-> 1]
                                        ], <<<<1>>, "1">>, TRUE
                                      >>
                                  ],
                                  [
                                    indexedArg329 \in {{<<FALSE>>}} |->
                                      <<
                                        [
                                          indexedArg330 \in {2} |->
                                            [field107 |-> "2", field108 |-> 2]
                                        ], <<<<2>>, "2">>, FALSE
                                      >>
                                  ],
                                  [
                                    indexedArg331 \in {{<<TRUE>>}} |->
                                      <<
                                        [
                                          indexedArg332 \in {3} |->
                                            [field107 |-> "3", field108 |-> 3]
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
                                            [field144 |-> <<"1", "2", "3">>,
                                              field145 |->
                                                { [field141 |-> "1",
                                                    field142 |-> TRUE,
                                                    field143 |-> 1],
                                                  [field141 |-> "2",
                                                    field142 |-> FALSE,
                                                    field143 |-> 2],
                                                  [field141 |-> "3",
                                                    field142 |-> TRUE,
                                                    field143 |-> 3] },
                                              field146 |->
                                                [
                                                  terminalArg336 \in { 1, 2, 3 } |->
                                                    [field107 |-> "",
                                                      field108 |-> 1]
                                                ]][
                                              "field146"
                                            ] EXCEPT
                                              ![Len(<<
                                                <<{"1"}, [field140 |-> 1], 1>>, <<
                                                  {"2"}, [field140 |-> 2], 2
                                                >>, <<
                                                  {"3"}, [field140 |-> 3], 3
                                                >>
                                              >>)] =
                                                CHOOSE bound333 \in { [field107 |->
                                                      "1",
                                                    field108 |-> 1],
                                                  [field107 |-> "2",
                                                    field108 |-> 2],
                                                  [field107 |-> "3",
                                                    field108 |-> 3] }:
                                                  var1
                                          ] EXCEPT
                                            ![-1] =
                                              IF FALSE
                                              THEN [field107 |-> "",
                                                field108 |-> 1]
                                              ELSE [field107 |-> "",
                                                field108 |-> 1]
                                        ] EXCEPT
                                          ![1 - 1] =
                                            CHOOSE bound334 \in { [field107 |->
                                                  "1",
                                                field108 |-> 1],
                                              [field107 |-> "2", field108 |-> 2],
                                              [field107 |-> "3", field108 |-> 3]
                                            }:
                                              var1
                                      ] EXCEPT
                                        ![<<1, 2, 3>>[1]] =
                                          [
                                            terminalArg335 \in { 1, 2, 3 } |->
                                              [field107 |-> "", field108 |-> 1]
                                          ][
                                            1
                                          ]
                                    ], (CASE CHOOSE bound337 \in { TRUE, FALSE }:
                                        bound337
                                        -> [
                                          terminalArg338 \in { 1, 2, 3 } |->
                                            <<<<1, 2, 3>>, "">>
                                        ][
                                          1
                                        ]), (\E q339 \in { [field147 |->
                                          [ indexedArg340 \in {{TRUE}} |-> 1 ]],
                                      [field147 |->
                                          [ indexedArg341 \in {{FALSE}} |-> 2 ]],
                                      [field147 |->
                                          [ indexedArg342 \in {{TRUE}} |-> 3 ]] }:
                                      var1)
                                  >> EXCEPT
                                    ![1] =
                                      [
                                        terminalArg343 \in { 1, 2, 3 } |->
                                          [field107 |-> "", field108 |-> 1]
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
          @type: (({ field148: { field149: Str, field150: { field151: Int } } }, ({ field152: Bool } -> Int), { field153: Set({ field154: Str, field155: MODEL, field156: Bool, field157: Bool }), field158: Seq(Int), field159: <<Bool, Bool, Int, Set(Str), MODEL, Str, Bool>>, field160: (Str -> Str), field161: { field162: MODEL, field163: Bool, field164: Seq(MODEL) } }) => { field101: MODEL, field102: Seq((Str -> Int)), field103: <<Bool, Str>>, field104: Set(Str), field105: (MODEL -> Int) });
        *)
        LocalOp347(parameter344, parameter345, parameter346) ==
          [field101 |-> "default_OF_MODEL",
            field102 |->
              <<
                [ indexedArg348 \in {"1"} |-> 1 ], [
                  indexedArg349 \in {"2"} |->
                    2
                ], [ indexedArg350 \in {"3"} |-> 3 ]
              >>,
            field103 |-> <<FALSE, "">>,
            field104 |-> { "1", "2", "3" },
            field105 |->
              [
                terminalArg351 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  1
              ]]
        IN
        LET (*
          @type: (() => { field101: MODEL, field102: Seq((Str -> Int)), field103: <<Bool, Str>>, field104: Set(Str), field105: (MODEL -> Int) });
        *)
        LocalOp352 ==
          [field101 |-> "default_OF_MODEL",
            field102 |->
              <<
                [ indexedArg353 \in {"1"} |-> 1 ], [
                  indexedArg354 \in {"2"} |->
                    2
                ], [ indexedArg355 \in {"3"} |-> 3 ]
              >>,
            field103 |-> <<var1, "">>,
            field104 |-> { "1", "2", "3" },
            field105 |->
              [
                terminalArg356 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  1
              ]]
        IN
        [field101 |-> "default_OF_MODEL",
          field102 |->
            <<
              [ indexedArg357 \in {"1"} |-> 1 ], [
                indexedArg358 \in {"2"} |->
                  2
              ], [ indexedArg359 \in {"3"} |-> 3 ]
            >>,
          field103 |-> <<FALSE, "">>,
          field104 |-> { "1", "2", "3" },
          field105 |->
            [
              terminalArg360 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                1
            ]])[
          "field103"
        ][
          1
        ], var1, FALSE
      >>, var1)), FALSE))[
        1
      ])
      THEN { 1, 2, 3 }
      ELSE { 1, 2, 3 }:
        \E actionParam361 \in { <<[ indexedArg362 \in {TRUE} |-> TRUE ]>>,
          <<[ indexedArg363 \in {FALSE} |-> FALSE ]>> }:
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
                          [
                            terminalArg81 \in
                              { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                              <<
                                [
                                  indexedArg82 \in {<<{"1"}>>} |->
                                    [field12 |->
                                        [field10 |-> "1", field11 |-> <<TRUE>>]]
                                ], [
                                  indexedArg83 \in {<<{"2"}>>} |->
                                    [field12 |->
                                        [field10 |-> "2", field11 |-> <<FALSE>>]]
                                ], [
                                  indexedArg84 \in {<<{"3"}>>} |->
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
                                                  [field20 |->
                                                      "default_OF_MODEL",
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
                                              THEN [field38 |->
                                                  <<
                                                    "", [
                                                      terminalArg30 \in
                                                        { "1", "2" } |->
                                                        <<"1">>
                                                    ], var1
                                                  >>,
                                                field39 |->
                                                  <<
                                                    [field32 |->
                                                        "default_OF_MODEL",
                                                      field33 |-> 1], [field34 |->
                                                        "",
                                                      field35 |->
                                                        "default_OF_MODEL",
                                                      field36 |->
                                                        "default_OF_MODEL",
                                                      field37 |->
                                                        "default_OF_MODEL"], step
                                                  >>][
                                                "field38"
                                              ]
                                              ELSE LET (*
                                                @type: (() => <<Str, (Str -> Seq(Str)), Bool>>);
                                              *)
                                              LocalOp31 ==
                                                <<
                                                  "", [
                                                    terminalArg32 \in
                                                      { "1", "2" } |->
                                                      <<"1">>
                                                  ], FALSE
                                                >>
                                              IN
                                              LET (*
                                                @type: (() => <<Str, (Str -> Seq(Str)), Bool>>);
                                              *)
                                              LocalOp33 ==
                                                <<
                                                  "", [
                                                    terminalArg34 \in
                                                      { "1", "2" } |->
                                                      <<"1">>
                                                  ], parameter9
                                                >>
                                              IN
                                              LET (*
                                                @type: ((<<(Int -> MODEL), Int>>, Bool, Bool, MODEL, MODEL, Str) => MODEL);
                                              *)
                                              LocalOp41(parameter35, parameter36,
                                              parameter37, parameter38, parameter39,
                                              parameter40) ==
                                                "default_OF_MODEL"
                                              IN
                                              <<
                                                "", [
                                                  terminalArg42 \in { "1", "2" } |->
                                                    <<"1">>
                                                ], var1
                                              >>))) EXCEPT
                                                ![[
                                                  [
                                                    [
                                                      terminalArg43 \in
                                                        { <<<<"1", TRUE>>>>,
                                                          <<<<"2", FALSE>>>> } |->
                                                        1
                                                    ] EXCEPT
                                                      ![<<
                                                        <<"1", TRUE>>, <<
                                                          "2", FALSE
                                                        >>
                                                      >>] =
                                                        1
                                                  ] EXCEPT
                                                    ![<<
                                                      <<"1", TRUE>>, <<
                                                        "2", FALSE
                                                      >>
                                                    >>] =
                                                      step
                                                ][
                                                  (CHOOSE bound44 \in { <<
                                                      <<"1", TRUE>>
                                                    >>,
                                                    <<<<"2", FALSE>>>> }:
                                                    FALSE)
                                                ]
                                                  - (IF CHOOSE bound45 \in { TRUE,
                                                    FALSE }:
                                                    parameter9
                                                  THEN step
                                                  ELSE step)] =
                                                  IF <<
                                                    "", [
                                                      terminalArg46 \in
                                                        { "1", "2" } |->
                                                        <<"1">>
                                                    ], var1
                                                  >>[
                                                    1
                                                  ]
                                                    = <<"default_OF_MODEL", "">>[
                                                      2
                                                    ]
                                                  THEN CASE parameter9
                                                      -> <<
                                                        "", [
                                                          terminalArg47 \in
                                                            { "1", "2" } |->
                                                            <<"1">>
                                                        ], FALSE
                                                      >>
                                                  ELSE CHOOSE bound48 \in CASE parameter9
                                                      -> { <<
                                                          "1", [
                                                            indexedArg49 \in
                                                              {"1"} |->
                                                              <<"1">>
                                                          ], TRUE
                                                        >>,
                                                        <<
                                                          "2", [
                                                            indexedArg50 \in
                                                              {"2"} |->
                                                              <<"2">>
                                                          ], FALSE
                                                        >> }
                                                    [] var1
                                                      -> { <<
                                                          "1", [
                                                            indexedArg51 \in
                                                              {"1"} |->
                                                              <<"1">>
                                                          ], TRUE
                                                        >>,
                                                        <<
                                                          "2", [
                                                            indexedArg52 \in
                                                              {"2"} |->
                                                              <<"2">>
                                                          ], FALSE
                                                        >> }
                                                    [] FALSE
                                                      -> { <<
                                                          "1", [
                                                            indexedArg53 \in
                                                              {"1"} |->
                                                              <<"1">>
                                                          ], TRUE
                                                        >>,
                                                        <<
                                                          "2", [
                                                            indexedArg54 \in
                                                              {"2"} |->
                                                              <<"2">>
                                                          ], FALSE
                                                        >> }:
                                                    bound48[3]
                                            ][
                                              (Tail((CASE Head(<<TRUE, FALSE>>)
                                                  -> SubSeq(<<1, 2>>, step, 1)
                                                [] TRUE
                                                  -> [
                                                    terminalArg55 \in
                                                      { [field40 |->
                                                            "value1_OF_MODEL"],
                                                        [field40 |->
                                                            "value2_OF_MODEL"] } |->
                                                      <<1>>
                                                  ][
                                                    [field40 |->
                                                        "default_OF_MODEL"]
                                                  ]
                                                [] Head(<<TRUE, FALSE>>)
                                                  -> <<<<1, 2>>>>[1]
                                                [] parameter9
                                                  -> CHOOSE bound56 \in { <<1>>,
                                                    <<2>> }:
                                                    parameter9)))[
                                                (Cardinality(<<
                                                  { [field41 |-> TRUE],
                                                    [field41 |-> FALSE] }
                                                >>[
                                                  step
                                                ]))
                                              ]
                                            ])[
                                          2
                                        ][
                                          (SubSeq(<<"1", "2">>, step, (IF parameter9
                                          THEN Head(<<
                                            [
                                              indexedArg57 \in
                                                {"value1_OF_MODEL"} |->
                                                <<
                                                  [field43 |->
                                                      [
                                                        indexedArg58 \in
                                                          {"value1_OF_MODEL"} |->
                                                          1
                                                      ],
                                                    field44 |->
                                                      [
                                                        indexedArg59 \in {"1"} |->
                                                          {TRUE}
                                                      ],
                                                    field45 |-> TRUE,
                                                    field46 |->
                                                      [field42 |-> {TRUE}]]
                                                >>
                                            ], [
                                              indexedArg60 \in
                                                {"value2_OF_MODEL"} |->
                                                <<
                                                  [field43 |->
                                                      [
                                                        indexedArg61 \in
                                                          {"value2_OF_MODEL"} |->
                                                          2
                                                      ],
                                                    field44 |->
                                                      [
                                                        indexedArg62 \in {"2"} |->
                                                          {FALSE}
                                                      ],
                                                    field45 |-> FALSE,
                                                    field46 |->
                                                      [field42 |-> {FALSE}]]
                                                >>
                                            ]
                                          >>[
                                            step
                                          ][
                                            (LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp63 == "default_OF_MODEL"
                                            IN
                                            LET (*
                                              @type: ((Seq(Bool), <<Int>>) => Str);
                                            *)
                                            LocalOp66(parameter64, parameter65) ==
                                              ""
                                            IN
                                            LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp67 == "default_OF_MODEL"
                                            IN
                                            "default_OF_MODEL")
                                          ])
                                          ELSE [
                                            (IF { 1, 2 } /= { 1, 2 }
                                            THEN [field43 |->
                                                [
                                                  terminalArg68 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    1
                                                ],
                                              field44 |->
                                                [
                                                  terminalArg69 \in { "1", "2" } |->
                                                    {TRUE}
                                                ],
                                              field45 |-> var1,
                                              field46 |->
                                                [field42 |-> { TRUE, FALSE }]]
                                            ELSE IF FALSE
                                            THEN [field43 |->
                                                [
                                                  terminalArg70 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    step
                                                ],
                                              field44 |->
                                                [
                                                  terminalArg71 \in { "1", "2" } |->
                                                    {TRUE}
                                                ],
                                              field45 |-> parameter9,
                                              field46 |->
                                                [field42 |-> { TRUE, FALSE }]]
                                            ELSE [field43 |->
                                                [
                                                  terminalArg72 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    1
                                                ],
                                              field44 |->
                                                [
                                                  terminalArg73 \in { "1", "2" } |->
                                                    {TRUE}
                                                ],
                                              field45 |-> var1,
                                              field46 |->
                                                [field42 |-> { TRUE, FALSE }]]) EXCEPT
                                              !["field45"] =
                                                (<<{<<TRUE>>}, {<<FALSE>>}>>
                                                  = <<{<<TRUE>>}, {<<FALSE>>}>>)
                                                  \in { FALSE, parameter9 }
                                          ])[
                                            "field43"
                                          ][
                                            (CASE Head((Append([field47 |->
                                                  <<<<TRUE>>, <<FALSE>>>>][
                                                "field47"
                                              ], <<>>))[
                                                834530
                                              ])
                                                -> <<
                                                  "default_OF_MODEL", [
                                                    [
                                                      terminalArg74 \in { 1, 2 } |->
                                                        "default_OF_MODEL"
                                                    ] EXCEPT
                                                      ![step] =
                                                        "default_OF_MODEL"
                                                  ][
                                                    [field48 |->
                                                        "default_OF_MODEL",
                                                      field49 |-> 1][
                                                      "field49"
                                                    ]
                                                  ]
                                                >>[
                                                  2
                                                ])
                                          ]))[
                                            step
                                          ]
                                        ][
                                          1
                                        ]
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
                              step
                            ])] =
                              <<
                                [
                                  indexedArg75 \in {<<{"1"}>>} |->
                                    [field12 |->
                                        [field10 |-> "1", field11 |-> <<TRUE>>]]
                                ], [
                                  indexedArg76 \in {<<{"2"}>>} |->
                                    [field12 |->
                                        [field10 |-> "2", field11 |-> <<FALSE>>]]
                                ], [
                                  indexedArg77 \in {<<{"3"}>>} |->
                                    [field12 |->
                                        [field10 |-> "3", field11 |-> <<TRUE>>]]
                                ]
                              >>
                        ] EXCEPT
                          !["default_OF_MODEL"] =
                            <<
                              [
                                indexedArg78 \in {<<{"1"}>>} |->
                                  [field12 |->
                                      [field10 |-> "1", field11 |-> <<TRUE>>]]
                              ], [
                                indexedArg79 \in {<<{"2"}>>} |->
                                  [field12 |->
                                      [field10 |-> "2", field11 |-> <<FALSE>>]]
                              ], [
                                indexedArg80 \in {<<{"3"}>>} |->
                                  [field12 |->
                                      [field10 |-> "3", field11 |-> <<TRUE>>]]
                              ]
                            >>
                      ]
                  IN
                  LET (*
                    @type: (() => Set(Str));
                  *)
                  LocalOp85 == { "1", "2", "3" }
                  IN
                  [
                    terminalArg86 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      <<
                        [
                          indexedArg87 \in {<<{"1"}>>} |->
                            [field12 |-> [field10 |-> "1", field11 |-> <<TRUE>>]]
                        ], [
                          indexedArg88 \in {<<{"2"}>>} |->
                            [field12 |->
                                [field10 |-> "2", field11 |-> <<FALSE>>]]
                        ], [
                          indexedArg89 \in {<<{"3"}>>} |->
                            [field12 |-> [field10 |-> "3", field11 |-> <<TRUE>>]]
                        ]
                      >>
                  ])[
                    "default_OF_MODEL"
                  ], 1, step))))[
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
