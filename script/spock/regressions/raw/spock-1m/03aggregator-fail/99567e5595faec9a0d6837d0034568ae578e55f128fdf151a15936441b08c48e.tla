------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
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
      \in { FALSE,
        ((LET (*@type: (() => Int); *) LocalOp77 == label78 :: (label79 :: 1) IN
        LET (*
          @type: (() => Int);
        *)
        LocalOp80 ==
          -((Head([
            terminalArg81 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
              <<1, 2, 3>>
          ][
            "model82_OF_MODEL"
          ])
            - (label83 ::
              (Cardinality({ (\E q84 \in {(Head([
                  (CASE (Tail(<<
                      (label85 ::
                        (IF -(CHOOSE bound86 \in (LET (*
                          @type: ((Int, Bool) => { field59: Set(Int) });
                        *)
                        LocalOp89(parameter87, parameter88) ==
                          ((label90 ::
                            [field60 |-> <<[field59 |-> {1}]>>]["field60"])
                            \o (CHOOSE bound91 \in {<<[field59 |-> {1}]>>}:
                              [field61 |-> "default_OF_MODEL",
                                field62 |-> FALSE][
                                "field62"
                              ]))[
                            [
                              [
                                <<
                                  parameter87, [
                                    terminalArg94 \in {1} |->
                                      <<1>>
                                  ], [ terminalArg95 \in {TRUE} |-> 1 ], [
                                    terminalArg96 \in {"value1_OF_MODEL"} |->
                                      ""
                                  ]
                                >>[
                                  3
                                ] EXCEPT
                                  ![CHOOSE bound92 \in {TRUE}: FALSE] = -1
                              ] EXCEPT
                                ![[
                                  terminalArg93 \in {[field63 |-> TRUE]} |->
                                    FALSE
                                ][
                                  [field63 |-> parameter88]
                                ]] =
                                  Len(<<TRUE>>)
                            ][
                              (CHOOSE bound97 \in {TRUE}: bound97)
                            ]
                          ]
                        IN
                        (LET (*
                          @type: (({ field65: Int }, Bool, Str, (Seq(<<Str>>) -> { field66: Int, field67: Seq(Str) }), { field68: <<Seq(Str), Bool, Str>> }) => { field64: { field59: Set(Int) } });
                        *)
                        LocalOp103(parameter98, parameter99, parameter100, parameter101,
                        parameter102) ==
                          CASE <<
                              1, FALSE, [field69 |->
                                  [ terminalArg104 \in {1} |-> parameter99 ],
                                field70 |-> <<1>>,
                                field71 |->
                                  [
                                    terminalArg105 \in {"value1_OF_MODEL"} |->
                                      FALSE
                                  ],
                                field72 |-> parameter100], [field73 |->
                                  <<"default_OF_MODEL">>]
                            >>[
                              2
                            ]
                              -> <<
                                [field64 |-> [field59 |-> {1}]], <<
                                  [ terminalArg106 \in {"1"} |-> parameter99 ], ""
                                >>, FALSE
                              >>[
                                1
                              ]
                        IN
                        LET (*
                          @type: ((Seq(Seq((MODEL -> Bool))), Bool) => Seq(MODEL));
                        *)
                        LocalOp109(parameter107, parameter108) ==
                          <<"value1_OF_MODEL">>
                        IN
                        LET (*
                          @type: ((Str, MODEL) => <<Int, Bool>>);
                        *)
                        LocalOp112(parameter110, parameter111) ==
                          CASE FALSE -> <<1, FALSE>>
                            [] FALSE -> <<1, FALSE>>
                            [] FALSE -> <<1, FALSE>>
                        IN
                        LET (*
                          @type: (() => Seq(Str));
                        *)
                        LocalOp113 == <<"1">>
                        IN
                        LET (*
                          @type: ((Set(Bool), ((((MODEL -> MODEL) -> Str), Int, Bool) => Bool), (Int -> Bool), Seq(MODEL), MODEL, MODEL) => <<Int>>);
                        *)
                        LocalOp120(parameter114, parameter115(_, _, _), parameter116,
                        parameter117, parameter118, parameter119) ==
                          <<1>>
                        IN
                        LET (*@type: (() => Str); *) LocalOp121 == "" IN
                        LET (*
                          @type: (() => { field64: { field59: Set(Int) } });
                        *)
                        LocalOp122 == [field64 |-> [field59 |-> {1}]]
                        IN
                        [field64 |-> [field59 |-> {1}]])[
                          "field64"
                        ])[
                          "field59"
                        ]:
                          (CASE (LET (*
                                @type: (((({ field74: (Str -> Bool), field75: Seq(MODEL) }) => Bool), Int, Seq(Set(Str)), (((Str -> (Str -> MODEL)), Int, Seq(<<Int, MODEL>>), <<MODEL, Int>>, { field76: Bool }) => Seq(MODEL)), Str, <<Seq(Set(Int)), MODEL, Str, MODEL>>, { field77: { field78: (Bool -> Str) }, field79: <<Int, Seq(MODEL), MODEL>> }) => Set(Int));
                              *)
                              LocalOp130(parameter123(_), parameter124, parameter125,
                              parameter126(_, _, _, _, _), parameter127, parameter128,
                              parameter129) ==
                                {}
                              IN
                              Head(<<1>>))
                                < -3
                                <=> (CHOOSE bound131 \in Nat: FALSE /= FALSE)
                                  = (LET (*
                                    @type: (() => Int);
                                  *)
                                  LocalOp132 == bound86
                                  IN
                                  bound86)
                                -> {[field86 |->
                                    [field82 |->
                                        [
                                          terminalArg133 \in {"1"} |->
                                            "default_OF_MODEL"
                                        ],
                                      field83 |-> <<TRUE>>,
                                      field84 |-> <<"", bound86, "">>,
                                      field85 |-> 1],
                                  field87 |-> "default_OF_MODEL",
                                  field88 |->
                                    [
                                      terminalArg134 \in
                                        {{[field80 |-> {"1"}, field81 |-> TRUE]}} |->
                                        [
                                          terminalArg135 \in {1} |->
                                            <<
                                              [
                                                terminalArg136 \in {"1"} |->
                                                  "default_OF_MODEL"
                                              ]
                                            >>
                                        ]
                                    ],
                                  field89 |-> FALSE][
                                  "field88"
                                ][
                                  {[field80 |-> {"1"}, field81 |-> FALSE]}
                                ]}
                                  \subseteq {[
                                    (CASE FALSE
                                        -> [
                                          terminalArg146 \in {1} |->
                                            <<
                                              [
                                                terminalArg147 \in {"1"} |->
                                                  "default_OF_MODEL"
                                              ]
                                            >>
                                        ]) EXCEPT
                                      ![bound86 * 1] =
                                        LET (*
                                          @type: ((Set(Int), Str, <<(Int -> { field90: Int })>>, Str) => Bool);
                                        *)
                                        LocalOp141(parameter137, parameter138, parameter139,
                                        parameter140) ==
                                          FALSE
                                        IN
                                        LET (*
                                          @type: (() => <<(Str -> MODEL)>>);
                                        *)
                                        LocalOp142 ==
                                          <<
                                            [
                                              terminalArg143 \in {"1"} |->
                                                "default_OF_MODEL"
                                            ]
                                          >>
                                        IN
                                        LET (*
                                          @type: (() => Str);
                                        *)
                                        LocalOp144 == ""
                                        IN
                                        <<
                                          [
                                            terminalArg145 \in {"1"} |->
                                              "default_OF_MODEL"
                                          ]
                                        >>
                                  ]}
                              [] <<"", {"1"}>>[2]
                                \subseteq (LET (*
                                  @type: (() => Bool);
                                *)
                                LocalOp148 == Head(<<TRUE>>)
                                IN
                                Head((CHOOSE bound149 \in {<<{"1"}>>}: FALSE)))
                                -> bound86 <= Cardinality({"default_OF_MODEL"})
                              [] FALSE
                                -> (label150(bound86) ::
                                  <<<<[field91 |-> TRUE]>>>>[1])[
                                  (LET (*
                                    @type: (() => (Seq(Set(Int)) -> Int));
                                  *)
                                  LocalOp151 ==
                                    [ terminalArg152 \in {<<{1}>>} |-> bound86 ]
                                  IN
                                  [ terminalArg153 \in {<<{1}>>} |-> 1 ])[
                                    (Append(<<{1}>>, {1}))
                                  ]
                                ][
                                  "field91"
                                ]
                              [] (LET (*
                                @type: ((Seq(MODEL)) => (((Str -> Str) -> <<Bool, Bool, MODEL>>) -> MODEL));
                              *)
                              LocalOp155(parameter154) ==
                                [
                                  arg156 \in
                                    DOMAIN ([
                                      terminalArg157 \in
                                        {[
                                          indexedArg158 \in
                                            {[ indexedArg159 \in {"1"} |-> "1" ]} |->
                                            <<TRUE, TRUE, "value1_OF_MODEL">>
                                        ]} |->
                                        [field92 |-> "",
                                          field93 |-> bound86,
                                          field94 |-> FALSE,
                                          field95 |->
                                            <<
                                              [
                                                indexedArg160 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ]
                                            >>]
                                    ]) |->
                                    [field96 |-> "default_OF_MODEL"]["field96"]
                                ]
                              IN
                              1)
                                < bound86
                                -> FALSE))
                          % 1
                          <= 1
                        THEN [field53 |-> FALSE,
                          field54 |-> <<[field48 |-> "1"]>>,
                          field55 |-> {"value1_OF_MODEL"},
                          field56 |->
                            <<
                              [field49 |-> "value1_OF_MODEL",
                                field50 |-> TRUE,
                                field51 |-> TRUE]
                            >>,
                          field57 |-> [ terminalArg161 \in {"1"} |-> "" ],
                          field58 |-> [field52 |-> <<"value1_OF_MODEL">>]]
                        ELSE [field53 |-> FALSE,
                          field54 |-> <<[field48 |-> "1"]>>,
                          field55 |-> {"value1_OF_MODEL"},
                          field56 |->
                            <<
                              [field49 |-> "value1_OF_MODEL",
                                field50 |-> TRUE,
                                field51 |-> TRUE]
                            >>,
                          field57 |-> [ terminalArg162 \in {"1"} |-> "" ],
                          field58 |-> [field52 |-> <<"value1_OF_MODEL">>]]))[
                        "field53"
                      ]
                    >>))[
                      1
                    ]
                      -> <<TRUE>>) EXCEPT
                    ![1] = FALSE
                ]))}:
                  q84),
                FALSE,
                FALSE,
                FALSE,
                FALSE,
                FALSE })))
              * 1)
            ^ 1)
        IN
        <<
          [
            indexedArg163 \in
              {[ indexedArg164 \in {<<1>>} |-> "value1_OF_MODEL" ]} |->
              <<"1">>
          ], [
            indexedArg165 \in
              {[ indexedArg166 \in {<<2>>} |-> "value2_OF_MODEL" ]} |->
              <<"2">>
          ], [
            indexedArg167 \in
              {[ indexedArg168 \in {<<3>>} |-> "value3_OF_MODEL" ]} |->
              <<"3">>
          ]
        >>)[
          1
        ]
          = [
            terminalArg169 \in
              { [ indexedArg170 \in {<<1>>} |-> "value1_OF_MODEL" ],
                [ indexedArg171 \in {<<2>>} |-> "value2_OF_MODEL" ],
                [ indexedArg172 \in {<<3>>} |-> "value3_OF_MODEL" ] } |->
              <<"">>
          ]),
        FALSE,
        FALSE,
        FALSE,
        FALSE }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0
        /\ FALSE
        /\ var0'
          = ((IF (CHOOSE bound173 \in { (Head([
                <<
                  <<1, [field102 |-> {TRUE}], TRUE>>, <<
                    2, [field102 |-> {FALSE}], FALSE
                  >>, <<3, [field102 |-> {TRUE}], TRUE>>
                >> EXCEPT
                  ![LET (*
                    @type: ((Set((<<Bool>> -> (MODEL -> Int))), Seq(MODEL), { field103: Bool }) => Int);
                  *)
                  LocalOp177(parameter174, parameter175, parameter176) ==
                    (label178 ::
                      (Head((CASE LET (*
                          @type: (() => Bool);
                        *)
                        LocalOp179 ==
                          (UNION ({ {},
                            { (IF var0
                              THEN label180 ::
                                (CHOOSE bound181 \in {[field115 |-> 2,
                                  field116 |->
                                    [
                                      [
                                        [
                                          [
                                            (CASE (CASE FALSE
                                                  -> <<"default_OF_MODEL">>
                                                [] OTHER
                                                  -> <<"default_OF_MODEL">>)
                                                \notin {<<"default_OF_MODEL">>}
                                                -> IF 1 <= 1
                                                THEN [
                                                  [
                                                    terminalArg197 \in {{1}} |->
                                                      <<"1">>
                                                  ] EXCEPT
                                                    ![{1}] = <<"1">>
                                                ]
                                                ELSE <<
                                                  [
                                                    terminalArg198 \in {{1}} |->
                                                      <<"1">>
                                                  ]
                                                >>[
                                                  1
                                                ]
                                              [] (var0 => FALSE)
                                                /\ [field120 |-> var0,
                                                  field121 |->
                                                    "default_OF_MODEL"][
                                                  "field120"
                                                ]
                                                /\ <<TRUE>>[1]
                                                -> LET (*
                                                  @type: ((((Bool, Str, Set({ field122: Bool, field123: MODEL })) => Int), <<Set(Bool), Int>>, Seq(Int), Int, Seq(MODEL), { field124: (Set(Bool) -> (MODEL -> MODEL)) }, Seq(<<(MODEL -> Bool)>>), Str) => Bool);
                                                *)
                                                LocalOp207(parameter199(_, _, _),
                                                parameter200, parameter201, parameter202,
                                                parameter203, parameter204, parameter205,
                                                parameter206) ==
                                                  Head(<<TRUE>>)
                                                IN
                                                LET (*
                                                  @type: (({ field125: MODEL, field126: Set(Bool), field127: Int, field128: Str }) => (Set(Int) -> Seq(Str)));
                                                *)
                                                LocalOp209(parameter208) ==
                                                  [
                                                    [
                                                      terminalArg210 \in {{1}} |->
                                                        <<"1">>
                                                    ] EXCEPT
                                                      ![{1}] = <<"1">>
                                                  ]
                                                IN
                                                LET (*
                                                  @type: (() => Bool);
                                                *)
                                                LocalOp211 == FALSE
                                                IN
                                                LET (*
                                                  @type: ((Bool, MODEL) => (Set(Int) -> Seq(Str)));
                                                *)
                                                LocalOp214(parameter212, parameter213) ==
                                                  [
                                                    terminalArg215 \in {{1}} |->
                                                      <<"1">>
                                                  ]
                                                IN
                                                LET (*
                                                  @type: ((Str, <<MODEL, { field129: Bool, field130: { field131: Bool, field132: MODEL, field133: Str, field134: Bool }, field135: (MODEL -> Int), field136: <<Str>>, field137: Bool, field138: Set(Int) }>>) => (Set(Int) -> Seq(Str)));
                                                *)
                                                LocalOp218(parameter216, parameter217) ==
                                                  [
                                                    terminalArg219 \in {{1}} |->
                                                      <<"1">>
                                                  ]
                                                IN
                                                [
                                                  terminalArg220 \in {{1}} |->
                                                    <<"1">>
                                                ]
                                              [] OTHER
                                                -> (LET (*
                                                  @type: (() => { field139: <<Int>> });
                                                *)
                                                LocalOp221 ==
                                                  IF var0
                                                  THEN [field139 |-> <<1>>]
                                                  ELSE [field139 |-> <<1>>]
                                                IN
                                                LET (*
                                                  @type: (() => Str);
                                                *)
                                                LocalOp222 == label223 :: ""
                                                IN
                                                [
                                                  [
                                                    [
                                                      terminalArg224 \in {{1}} |->
                                                        <<"1">>
                                                    ] EXCEPT
                                                      ![{1}] = <<"1">>
                                                  ] EXCEPT
                                                    ![{1}] = <<"1">>
                                                ])) EXCEPT
                                              ![{((-1) \div <<1>>[1])}] =
                                                (LET (*
                                                  @type: ((Set(Bool), <<<<Set(Int), Seq(MODEL)>>>>, Bool, Int) => Bool);
                                                *)
                                                LocalOp190(parameter186, parameter187,
                                                parameter188, parameter189) ==
                                                  1 >= parameter189
                                                IN
                                                SubSeq((LET (*
                                                  @type: ((Str, <<Int>>) => ({ field118: Str } -> MODEL));
                                                *)
                                                LocalOp193(parameter191, parameter192) ==
                                                  <<
                                                    [
                                                      terminalArg194 \in
                                                        {[field118 |-> "1"]} |->
                                                        "default_OF_MODEL"
                                                    ], FALSE
                                                  >>[
                                                    1
                                                  ]
                                                IN
                                                [ <<"1">> EXCEPT ![1] = "" ]), 1,
                                                (CHOOSE bound195 \in {1}:
                                                  var0 /\ FALSE /\ var0)))
                                          ] EXCEPT
                                            ![{(Head((<<1>> \o <<1>>)))}] =
                                              Head([
                                                [field119 |-> <<<<"1">>>>][
                                                  "field119"
                                                ] EXCEPT
                                                  ![1 \div 1] =
                                                    [
                                                      terminalArg196 \in {"1"} |->
                                                        <<"1">>
                                                    ][
                                                      ""
                                                    ]
                                              ])
                                        ] EXCEPT
                                          ![{<<1>>[(1 % 1)]}] = <<>>
                                      ] EXCEPT
                                        ![{(-Len([ <<1>> EXCEPT ![1] = 1 ]))}] =
                                          Head((LET (*
                                            @type: ((Str) => (Bool -> <<Seq(Seq(Str))>>));
                                          *)
                                          LocalOp183(parameter182) ==
                                            [
                                              terminalArg184 \in {TRUE} |->
                                                <<<<<<"1">>>>>>
                                            ]
                                          IN
                                          [
                                            terminalArg185 \in {TRUE} |->
                                              <<<<<<"1">>>>>>
                                          ])[
                                            var0
                                          ][
                                            1
                                          ])
                                    ][
                                      {
                                        filtered225 \in
                                          DOMAIN <<(1 - <<1>>[1])>>:
                                          (LET (*
                                            @type: ((((Seq(Bool)) => Set((Str -> MODEL))), Bool, <<Set((Int -> MODEL)), <<Str, Str, { field140: MODEL }, Set(MODEL), <<MODEL, Int>>>>, Set(Int), Set((MODEL -> Bool)), <<Bool>>, Bool>>, Int) => Seq({ field141: Bool }));
                                          *)
                                          LocalOp230(parameter226(_), parameter227,
                                          parameter228, parameter229) ==
                                            <<
                                              (LET (*
                                                @type: (({ field142: Set(<<Int, MODEL>>) }, (((<<Str, Str, MODEL, MODEL, Bool>> -> MODEL)) => Int)) => (Set(Int) -> (Str -> MODEL)));
                                              *)
                                              LocalOp233(parameter231, parameter232(_)) ==
                                                [
                                                  terminalArg234 \in {{1}} |->
                                                    [
                                                      terminalArg235 \in {"1"} |->
                                                        "default_OF_MODEL"
                                                    ]
                                                ]
                                              IN
                                              LET (*
                                                @type: ((Str, Set(Seq({ field143: Int, field144: Int })), <<Int>>, Str, Str, <<Seq(Bool), Set(Bool)>>) => Str);
                                              *)
                                              LocalOp242(parameter236, parameter237,
                                              parameter238, parameter239, parameter240,
                                              parameter241) ==
                                                parameter240
                                              IN
                                              LET (*
                                                @type: (() => Set(<<Int>>));
                                              *)
                                              LocalOp243 == {<<1>>}
                                              IN
                                              [field141 |-> parameter227])
                                            >>
                                          IN
                                          LET (*
                                            @type: (({ field145: Str, field146: Str, field147: { field148: Seq(Str) }, field149: MODEL }) => Str);
                                          *)
                                          LocalOp245(parameter244) ==
                                            Head([
                                              terminalArg246 \in {"1"} |->
                                                <<"1">>
                                            ][
                                              ""
                                            ])
                                          IN
                                          (SubSeq(<<"1">>, 1, filtered225))[
                                            filtered225
                                          ])
                                            = (Tail(<<<<"1">>>>[1]))[
                                              filtered225
                                            ]
                                      }
                                    ],
                                  field117 |-> var0 /\ var0 /\ FALSE]}:
                                  {
                                    filtered247 \in
                                      {(IF TRUE
                                      THEN LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp248 ==
                                        [field150 |-> ""]["field150"]
                                      IN
                                      Head(<<"1">>)
                                      ELSE Head(<<>>))}
                                        \ {(LET (*
                                          @type: (() => <<Str>>);
                                        *)
                                        LocalOp249 ==
                                          IF FALSE THEN <<"">> ELSE <<"">>
                                        IN
                                        LET (*
                                          @type: (() => <<Str>>);
                                        *)
                                        LocalOp250 == <<<<"">>>>[1]
                                        IN
                                        LET (*
                                          @type: (() => <<Str>>);
                                        *)
                                        LocalOp251 ==
                                          [
                                            terminalArg252 \in
                                              {<<
                                                "value1_OF_MODEL", <<
                                                  [
                                                    indexedArg253 \in {TRUE} |->
                                                      1
                                                  ]
                                                >>, {{"1"}}, <<1>>, [field151 |->
                                                    TRUE,
                                                  field152 |->
                                                    [field153 |-> TRUE],
                                                  field154 |-> TRUE,
                                                  field155 |->
                                                    [
                                                      indexedArg254 \in {1} |->
                                                        TRUE
                                                    ],
                                                  field156 |->
                                                    [field157 |->
                                                        "value1_OF_MODEL",
                                                      field158 |-> TRUE]]
                                              >>} |->
                                              <<"">>
                                          ][
                                            <<
                                              "default_OF_MODEL", <<
                                                [
                                                  indexedArg255 \in {TRUE} |->
                                                    1
                                                ]
                                              >>, {{"1"}}, <<1>>, [field151 |->
                                                  var0,
                                                field152 |->
                                                  [field153 |-> FALSE],
                                                field154 |-> var0,
                                                field155 |->
                                                  [
                                                    terminalArg256 \in {1} |->
                                                      FALSE
                                                  ],
                                                field156 |->
                                                  [field157 |->
                                                      "default_OF_MODEL",
                                                    field158 |-> var0]]
                                            >>
                                          ]
                                        IN
                                        LET (*
                                          @type: (({ field159: Set(Int) }) => Bool);
                                        *)
                                        LocalOp258(parameter257) == FALSE
                                        IN
                                        <<"">>)[
                                          1
                                        ]}:
                                      var0
                                  }
                                    \subseteq {"1"})
                              ELSE [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> FALSE]),
                              [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> var0] },
                            { [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> TRUE],
                              [field115 |-> 2,
                                field116 |-> <<"2">>,
                                field117 |-> FALSE],
                              [field115 |-> 3,
                                field116 |-> <<"3">>,
                                field117 |-> TRUE] },
                            { [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> TRUE],
                              [field115 |-> 2,
                                field116 |-> <<"2">>,
                                field117 |-> FALSE],
                              [field115 |-> 3,
                                field116 |-> <<"3">>,
                                field117 |-> TRUE] },
                            { [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> TRUE],
                              [field115 |-> 2,
                                field116 |-> <<"2">>,
                                field117 |-> FALSE],
                              [field115 |-> 3,
                                field116 |-> <<"3">>,
                                field117 |-> TRUE] },
                            { [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> TRUE],
                              [field115 |-> 2,
                                field116 |-> <<"2">>,
                                field117 |-> FALSE],
                              [field115 |-> 3,
                                field116 |-> <<"3">>,
                                field117 |-> TRUE] } }))
                            \union { [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> TRUE],
                              [field115 |-> 2,
                                field116 |-> <<"2">>,
                                field117 |-> FALSE],
                              [field115 |-> 3,
                                field116 |-> <<"3">>,
                                field117 |-> TRUE] }
                            \subseteq { [field115 |-> 1,
                                field116 |-> <<"1">>,
                                field117 |-> TRUE],
                              [field115 |-> 2,
                                field116 |-> <<"2">>,
                                field117 |-> FALSE],
                              [field115 |-> 3,
                                field116 |-> <<"3">>,
                                field117 |-> TRUE] }
                        IN
                        FALSE
                          -> [field111 |-> 1,
                            field112 |-> <<1, 2, 3>>,
                            field113 |->
                              <<
                                [field104 |-> "value1_OF_MODEL",
                                  field105 |-> "value1_OF_MODEL",
                                  field106 |-> 1,
                                  field107 |-> "1",
                                  field108 |-> 1,
                                  field109 |-> TRUE,
                                  field110 |-> TRUE], [field104 |->
                                    "value2_OF_MODEL",
                                  field105 |-> "value2_OF_MODEL",
                                  field106 |-> 2,
                                  field107 |-> "2",
                                  field108 |-> 2,
                                  field109 |-> FALSE,
                                  field110 |-> FALSE], [field104 |->
                                    "value3_OF_MODEL",
                                  field105 |-> "value3_OF_MODEL",
                                  field106 |-> 3,
                                  field107 |-> "3",
                                  field108 |-> 3,
                                  field109 |-> TRUE,
                                  field110 |-> TRUE]
                              >>,
                            field114 |->
                              [
                                terminalArg259 \in { {"1"}, {"2"}, {"3"} } |->
                                  "default_OF_MODEL"
                              ]]
                        [] var0
                          -> [field111 |-> 1,
                            field112 |-> <<1, 2, 3>>,
                            field113 |->
                              <<
                                [field104 |-> "value1_OF_MODEL",
                                  field105 |-> "value1_OF_MODEL",
                                  field106 |-> 1,
                                  field107 |-> "1",
                                  field108 |-> 1,
                                  field109 |-> TRUE,
                                  field110 |-> TRUE], [field104 |->
                                    "value2_OF_MODEL",
                                  field105 |-> "value2_OF_MODEL",
                                  field106 |-> 2,
                                  field107 |-> "2",
                                  field108 |-> 2,
                                  field109 |-> FALSE,
                                  field110 |-> FALSE], [field104 |->
                                    "value3_OF_MODEL",
                                  field105 |-> "value3_OF_MODEL",
                                  field106 |-> 3,
                                  field107 |-> "3",
                                  field108 |-> 3,
                                  field109 |-> TRUE,
                                  field110 |-> TRUE]
                              >>,
                            field114 |->
                              [
                                terminalArg260 \in { {"1"}, {"2"}, {"3"} } |->
                                  "default_OF_MODEL"
                              ]])[
                        "field112"
                      ])))
                      % 1
                  IN
                  LET (*@type: (() => Str); *) LocalOp261 == "" IN 1] =
                    <<1, [field102 |-> { TRUE, FALSE }], FALSE>>
              ])),
              <<1, [field102 |-> { TRUE, FALSE }], var0>>,
              <<1, [field102 |-> { TRUE, FALSE }], FALSE>> }:
              var0)
              = <<1, [field102 |-> { TRUE, FALSE }], FALSE>>
            \/ var0
          THEN [
            terminalArg262 \in
              { [field97 |->
                    [field98 |-> <<"1">>,
                      field99 |-> 1,
                      field100 |-> TRUE,
                      field101 |-> 1]],
                [field97 |->
                    [field98 |-> <<"2">>,
                      field99 |-> 2,
                      field100 |-> FALSE,
                      field101 |-> 2]],
                [field97 |->
                    [field98 |-> <<"3">>,
                      field99 |-> 3,
                      field100 |-> TRUE,
                      field101 |-> 3]] } |->
              <<TRUE, FALSE>>
          ]
          ELSE [
            terminalArg263 \in
              { [field97 |->
                    [field98 |-> <<"1">>,
                      field99 |-> 1,
                      field100 |-> TRUE,
                      field101 |-> 1]],
                [field97 |->
                    [field98 |-> <<"2">>,
                      field99 |-> 2,
                      field100 |-> FALSE,
                      field101 |-> 2]],
                [field97 |->
                    [field98 |-> <<"3">>,
                      field99 |-> 3,
                      field100 |-> TRUE,
                      field101 |-> 3]] } |->
              <<TRUE, FALSE>>
          ])[
            [field97 |->
                [field98 |-> <<"">>,
                  field99 |-> 1,
                  field100 |-> FALSE,
                  field101 |-> 1]]
          ]
            = <<TRUE, FALSE>>)
        /\ step' = step + 1
        /\ var0))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  CASE var0 \/ (var0)
      -> CASE (CASE var0 => var0
            -> LET (*
              @type: (() => <<MODEL, Bool, Str, Bool, Bool>>);
            *)
            LocalOp1 ==
              [
                <<
                  [field4 |->
                      [field0 |-> "", field1 |-> "", field2 |-> <<step>>]][
                    "field4"
                  ], [
                    arg2 \in
                      {
                        (step):
                          mapped3 \in
                            (CASE SubSeq(<<>>, step, step) \notin {}
                                -> UNION ({}))
                              \intersect {(CASE DOMAIN (LET (*
                                  @type: ((Set(<<Str>>), Seq((<<Str>> -> Bool)), MODEL, Seq(MODEL)) => (Seq(MODEL) -> Int));
                                *)
                                LocalOp8(parameter4, parameter5, parameter6, parameter7) ==
                                  label9 ::
                                    (CASE Head([field8 |->
                                          [
                                            terminalArg10 \in { 1, 2, 3 } |->
                                              <<
                                                <<
                                                  [field5 |-> TRUE], [field5 |->
                                                      FALSE]
                                                >>, <<
                                                  [field6 |-> var0,
                                                    field7 |-> FALSE]
                                                >>, <<
                                                  <<
                                                    {<<TRUE>>}, [
                                                      indexedArg11 \in {1} |->
                                                        <<"1">>
                                                    ]
                                                  >>, <<
                                                    {<<FALSE>>}, [
                                                      indexedArg12 \in {2} |->
                                                        <<"2">>
                                                    ]
                                                  >>, <<
                                                    {<<TRUE>>}, [
                                                      indexedArg13 \in {3} |->
                                                        <<"3">>
                                                    ]
                                                  >>
                                                >>
                                              >>
                                          ]][
                                        "field8"
                                      ][
                                        ((CHOOSE bound14 \in UNION ((LET (*
                                          @type: (() => <<{ field9: MODEL }>>);
                                        *)
                                        LocalOp15 ==
                                          [
                                            terminalArg16 \in
                                              { [field10 |->
                                                    <<<<"value1_OF_MODEL">>>>,
                                                  field11 |-> <<TRUE>>],
                                                [field10 |->
                                                    <<<<"value2_OF_MODEL">>>>,
                                                  field11 |-> <<FALSE>>] } |->
                                              <<[field9 |-> parameter6]>>
                                          ][
                                            [
                                              (Head((<<
                                                [field10 |->
                                                    <<<<"value1_OF_MODEL">>>>,
                                                  field11 |-> <<TRUE>>], [field10 |->
                                                    <<<<"value2_OF_MODEL">>>>,
                                                  field11 |-> <<FALSE>>]
                                              >>
                                                \o <<
                                                  [field10 |->
                                                      <<<<"value1_OF_MODEL">>>>,
                                                    field11 |-> <<TRUE>>], [field10 |->
                                                      <<<<"value2_OF_MODEL">>>>,
                                                    field11 |-> <<FALSE>>]
                                                >>))) EXCEPT
                                                !["field10"] =
                                                  LET (*
                                                    @type: (() => Set(Seq(Str)));
                                                  *)
                                                  LocalOp17 ==
                                                    IF var0
                                                    THEN { <<"1">>,
                                                      <<"2">>,
                                                      <<"3">> }
                                                    ELSE { <<"1">>,
                                                      <<"2">>,
                                                      <<"3">> }
                                                  IN
                                                  [field12 |->
                                                      <<
                                                        <<"value1_OF_MODEL">>, <<
                                                          "value2_OF_MODEL"
                                                        >>
                                                      >>][
                                                    "field12"
                                                  ]
                                            ]
                                          ]
                                        IN
                                        CHOOSE bound18 \in (CASE ~FALSE
                                            -> Head(<<
                                              [field13 |-> {<<{{1}}>>}], [field13 |->
                                                  {<<{{2}}>>}], [field13 |->
                                                  {<<{{3}}>>}]
                                            >>)
                                          [] 1 > step
                                            -> LET (*
                                              @type: (() => { field13: Set(<<Set(Set(Int))>>) });
                                            *)
                                            LocalOp19 ==
                                              [field13 |->
                                                  { <<{{1}}>>,
                                                    <<{{2}}>>,
                                                    <<{{3}}>> }]
                                            IN
                                            LET (*
                                              @type: (() => { field13: Set(<<Set(Set(Int))>>) });
                                            *)
                                            LocalOp20 ==
                                              [field13 |->
                                                  { <<{{1}}>>,
                                                    <<{{2}}>>,
                                                    <<{{3}}>> }]
                                            IN
                                            LET (*
                                              @type: (() => { field13: Set(<<Set(Set(Int))>>) });
                                            *)
                                            LocalOp21 ==
                                              [field13 |->
                                                  { <<{{1}}>>,
                                                    <<{{2}}>>,
                                                    <<{{3}}>> }]
                                            IN
                                            LET (*
                                              @type: (() => { field13: Set(<<Set(Set(Int))>>) });
                                            *)
                                            LocalOp22 ==
                                              [field13 |->
                                                  { <<{{1}}>>,
                                                    <<{{2}}>>,
                                                    <<{{3}}>> }]
                                            IN
                                            LET (*
                                              @type: (() => Set(Seq((Str -> Int))));
                                            *)
                                            LocalOp23 ==
                                              { <<
                                                  [
                                                    indexedArg24 \in {"1"} |->
                                                      1
                                                  ]
                                                >>,
                                                <<
                                                  [
                                                    indexedArg25 \in {"2"} |->
                                                      2
                                                  ]
                                                >>,
                                                <<
                                                  [
                                                    indexedArg26 \in {"3"} |->
                                                      3
                                                  ]
                                                >> }
                                            IN
                                            [field13 |->
                                                { <<{{1}}>>,
                                                  <<{{2}}>>,
                                                  <<{{3}}>> }]
                                          [] OTHER
                                            -> CASE var0
                                                -> [field13 |->
                                                    { <<{{1}}>>,
                                                      <<{{2}}>>,
                                                      <<{{3}}>> }]
                                              [] FALSE
                                                -> [field13 |->
                                                    { <<{{1}}>>,
                                                      <<{{2}}>>,
                                                      <<{{3}}>> }])[
                                          "field13"
                                        ]:
                                          var0)[
                                          1
                                        ]):
                                          var0)
                                          - Cardinality({ (label27 ::
                                              (Head((IF [field16 |-> var0][
                                                "field16"
                                              ]
                                              THEN Head(<<
                                                [field14 |->
                                                    <<{"value1_OF_MODEL"}>>,
                                                  field15 |->
                                                    <<
                                                      <<
                                                        <<
                                                          <<
                                                            <<TRUE, 1, "1", 1>>
                                                          >>
                                                        >>
                                                      >>
                                                    >>], [field14 |->
                                                    <<{"value2_OF_MODEL"}>>,
                                                  field15 |->
                                                    <<
                                                      <<
                                                        <<
                                                          <<
                                                            <<FALSE, 2, "2", 2>>
                                                          >>
                                                        >>
                                                      >>
                                                    >>], [field14 |->
                                                    <<{"value3_OF_MODEL"}>>,
                                                  field15 |->
                                                    <<
                                                      <<
                                                        <<
                                                          <<
                                                            <<TRUE, 3, "3", 3>>
                                                          >>
                                                        >>
                                                      >>
                                                    >>]
                                              >>)
                                              ELSE [field14 |->
                                                  <<
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" }
                                                  >>,
                                                field15 |->
                                                  <<
                                                    <<
                                                      <<
                                                        <<<<TRUE, 1, "1", 1>>>>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<<<FALSE, 2, "2", 2>>>>
                                                      >>
                                                    >>, <<
                                                      <<
                                                        <<<<TRUE, 3, "3", 3>>>>
                                                      >>
                                                    >>
                                                  >>])[
                                                "field15"
                                              ]))[
                                                1
                                              ]),
                                            (LET (*
                                              @type: (() => <<<<<<Bool, Int, Str, Int>>>>>>);
                                            *)
                                            LocalOp28 ==
                                              <<
                                                [
                                                  (LET (*
                                                    @type: (() => <<<<Bool, Int, Str, Int>>>>);
                                                  *)
                                                  LocalOp29 ==
                                                    <<
                                                      [field17 |->
                                                          <<
                                                            <<TRUE, 1, "1", 1>>
                                                          >>], [field17 |->
                                                          <<
                                                            <<FALSE, 2, "2", 2>>
                                                          >>], [field17 |->
                                                          <<
                                                            <<TRUE, 3, "3", 3>>
                                                          >>]
                                                    >>[
                                                      1
                                                    ][
                                                      "field17"
                                                    ]
                                                  IN
                                                  LET (*
                                                    @type: ((Set(Int), Bool) => MODEL);
                                                  *)
                                                  LocalOp32(parameter30, parameter31) ==
                                                    [
                                                      terminalArg33 \in
                                                        { <<
                                                            <<<<"1">>>>, {[
                                                              indexedArg34 \in
                                                                {"1"} |->
                                                                "value1_OF_MODEL"
                                                            ]}
                                                          >>,
                                                          <<
                                                            <<<<"2">>>>, {[
                                                              indexedArg35 \in
                                                                {"2"} |->
                                                                "value2_OF_MODEL"
                                                            ]}
                                                          >>,
                                                          <<
                                                            <<<<"3">>>>, {[
                                                              indexedArg36 \in
                                                                {"3"} |->
                                                                "value3_OF_MODEL"
                                                            ]}
                                                          >> } |->
                                                        [
                                                          terminalArg37 \in
                                                            { [field18 |-> TRUE],
                                                              [field18 |-> FALSE]
                                                            } |->
                                                            "default_OF_MODEL"
                                                        ]
                                                    ][
                                                      <<
                                                        <<<<"1", "2", "3">>>>, {
                                                        [
                                                            indexedArg38 \in
                                                              {"1"} |->
                                                              "value1_OF_MODEL"
                                                          ],
                                                          [
                                                            indexedArg39 \in
                                                              {"2"} |->
                                                              "value2_OF_MODEL"
                                                          ],
                                                          [
                                                            indexedArg40 \in
                                                              {"3"} |->
                                                              "value3_OF_MODEL"
                                                          ] }
                                                      >>
                                                    ][
                                                      [
                                                        [field18 |-> var0] EXCEPT
                                                          !["field18"] = FALSE
                                                      ]
                                                    ]
                                                  IN
                                                  LET (*
                                                    @type: (() => MODEL);
                                                  *)
                                                  LocalOp41 ==
                                                    IF step > 1
                                                    THEN parameter6
                                                    ELSE "model42_OF_MODEL"
                                                  IN
                                                  LET (*
                                                    @type: (() => Str);
                                                  *)
                                                  LocalOp43 ==
                                                    CASE <<TRUE, FALSE>>[step]
                                                        -> label44 :: ""
                                                  IN
                                                  LET (*
                                                    @type: ((Seq(Int)) => MODEL);
                                                  *)
                                                  LocalOp46(parameter45) ==
                                                    parameter6
                                                  IN
                                                  LET (*
                                                    @type: ((Set(Set(Str)), MODEL, Bool) => MODEL);
                                                  *)
                                                  LocalOp50(parameter47, parameter48,
                                                  parameter49) ==
                                                    CHOOSE bound51 \in { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" }:
                                                      parameter49
                                                  IN
                                                  LET (*
                                                    @type: (() => Seq({ field19: Bool }));
                                                  *)
                                                  LocalOp52 ==
                                                    <<
                                                      [field19 |-> TRUE], [field19 |->
                                                          FALSE]
                                                    >>
                                                  IN
                                                  LET (*
                                                    @type: (() => Int);
                                                  *)
                                                  LocalOp53 == 1
                                                  IN
                                                  LET (*
                                                    @type: (() => <<<<Bool, Int, Str, Int>>>>);
                                                  *)
                                                  LocalOp54 ==
                                                    <<<<var0, step, "", 1>>>>
                                                  IN
                                                  <<<<FALSE, step, "", 1>>>>) EXCEPT
                                                    ![1] =
                                                      [
                                                        <<var0, step, "", 1>> EXCEPT
                                                          ![3] =
                                                            CASE FALSE
                                                                -> [
                                                                  terminalArg55 \in
                                                                    { [field20 |->
                                                                          [field21 |->
                                                                              "1",
                                                                            field22 |->
                                                                              [field23 |->
                                                                                  TRUE,
                                                                                field24 |->
                                                                                  TRUE,
                                                                                field25 |->
                                                                                  "value1_OF_MODEL"],
                                                                            field26 |->
                                                                              1],
                                                                        field27 |->
                                                                          [field28 |->
                                                                              {TRUE},
                                                                            field29 |->
                                                                              1]],
                                                                      [field20 |->
                                                                          [field21 |->
                                                                              "2",
                                                                            field22 |->
                                                                              [field23 |->
                                                                                  FALSE,
                                                                                field24 |->
                                                                                  FALSE,
                                                                                field25 |->
                                                                                  "value2_OF_MODEL"],
                                                                            field26 |->
                                                                              2],
                                                                        field27 |->
                                                                          [field28 |->
                                                                              {FALSE},
                                                                            field29 |->
                                                                              2]],
                                                                      [field20 |->
                                                                          [field21 |->
                                                                              "3",
                                                                            field22 |->
                                                                              [field23 |->
                                                                                  TRUE,
                                                                                field24 |->
                                                                                  TRUE,
                                                                                field25 |->
                                                                                  "value3_OF_MODEL"],
                                                                            field26 |->
                                                                              3],
                                                                        field27 |->
                                                                          [field28 |->
                                                                              {TRUE},
                                                                            field29 |->
                                                                              3]]
                                                                    } |->
                                                                    ""
                                                                ][
                                                                  [field20 |->
                                                                      [field21 |->
                                                                          "",
                                                                        field22 |->
                                                                          [field23 |->
                                                                              var0,
                                                                            field24 |->
                                                                              FALSE,
                                                                            field25 |->
                                                                              parameter6],
                                                                        field26 |->
                                                                          step],
                                                                    field27 |->
                                                                      [field28 |->
                                                                          { TRUE,
                                                                            FALSE
                                                                          },
                                                                        field29 |->
                                                                          1]]
                                                                ]
                                                              [] [
                                                                terminalArg56 \in
                                                                  { <<{"1"}>>,
                                                                    <<{"2"}>>,
                                                                    <<{"3"}>> } |->
                                                                  parameter7
                                                              ]
                                                                = [
                                                                  terminalArg57 \in
                                                                    { <<{"1"}>>,
                                                                      <<{"2"}>>,
                                                                      <<{"3"}>> } |->
                                                                    <<
                                                                      "value1_OF_MODEL",
                                                                      "value2_OF_MODEL"
                                                                    >>
                                                                ]
                                                                -> Head(<<
                                                                  "1", "2", "3"
                                                                >>)
                                                              [] step <= 1
                                                                -> CHOOSE bound58 \in
                                                                { "1", "2", "3" }:
                                                                  var0
                                                      ]
                                                ]
                                              >>
                                            IN
                                            CASE var0
                                                -> CHOOSE bound59 \in UNION ({ {
                                                  <<<<<<FALSE, step, "", 1>>>>>>,
                                                    <<
                                                      <<<<var0, step, "", 1>>>>
                                                    >> },
                                                  {<<
                                                    <<<<FALSE, step, "", 1>>>>
                                                  >>},
                                                  [
                                                    terminalArg60 \in
                                                      { [field30 |->
                                                            <<
                                                              <<TRUE>>, "value1_OF_MODEL",
                                                              {TRUE}
                                                            >>],
                                                        [field30 |->
                                                            <<
                                                              <<FALSE>>, "value2_OF_MODEL",
                                                              {FALSE}
                                                            >>] } |->
                                                      {<<
                                                        <<<<TRUE, 1, "1", 1>>>>
                                                      >>}
                                                  ][
                                                    [field30 |->
                                                        <<
                                                          <<TRUE, FALSE>>, "default_OF_MODEL",
                                                          { TRUE, FALSE }
                                                        >>]
                                                  ],
                                                  (label61 ::
                                                    { <<
                                                        <<<<TRUE, 1, "1", 1>>>>
                                                      >>,
                                                      <<
                                                        <<<<FALSE, 2, "2", 2>>>>
                                                      >> }),
                                                  ({ <<<<<<TRUE, 1, "1", 1>>>>>>,
                                                    <<<<<<FALSE, 2, "2", 2>>>>>>
                                                  }
                                                    \ { <<
                                                        <<<<TRUE, 1, "1", 1>>>>
                                                      >>,
                                                      <<
                                                        <<<<FALSE, 2, "2", 2>>>>
                                                      >> }),
                                                  <<
                                                    {<<<<<<TRUE, 1, "1", 1>>>>>>},
                                                    {<<
                                                      <<<<FALSE, 2, "2", 2>>>>
                                                    >>}
                                                  >>[
                                                    step
                                                  ] }):
                                                  LET (*
                                                    @type: (({ field31: <<<<Int, Bool>>>>, field32: <<{ field33: Str, field34: Bool, field35: MODEL }>>, field36: (<<Int, Str, Str, Int>> -> Seq(Int)), field37: Str, field38: Seq((Int -> Str)), field39: (Int -> MODEL) }, { field40: Set(Int) }, { field41: Str }) => (Set(Bool) -> { field42: Seq(Int), field43: (Int -> Bool), field44: Bool, field45: Int, field46: Set(Str), field47: <<MODEL, Int>> }));
                                                  *)
                                                  LocalOp65(parameter62, parameter63,
                                                  parameter64) ==
                                                    (CASE var0
                                                        -> <<
                                                          "", [
                                                            terminalArg66 \in
                                                              { {TRUE}, {FALSE} } |->
                                                              [field42 |->
                                                                  <<1, 2, 3>>,
                                                                field43 |->
                                                                  [
                                                                    terminalArg67 \in
                                                                      { 1, 2, 3 } |->
                                                                      FALSE
                                                                  ],
                                                                field44 |-> var0,
                                                                field45 |-> 1,
                                                                field46 |->
                                                                  { "1",
                                                                    "2",
                                                                    "3" },
                                                                field47 |->
                                                                  <<
                                                                    parameter6, step
                                                                  >>]
                                                          ]
                                                        >>)[
                                                      2
                                                    ]
                                                  IN
                                                  LET (*
                                                    @type: ((<<Seq(Set(MODEL)), Int>>) => Bool);
                                                  *)
                                                  LocalOp69(parameter68) == var0
                                                  IN
                                                  var0
                                              [] OTHER
                                                -> (label70 ::
                                                  <<
                                                    <<
                                                      <<<<FALSE, 1, "", step>>>>
                                                    >>
                                                  >>)[
                                                  1
                                                ]),
                                            (CASE IsFiniteSet({ {1}, {2}, {3} })
                                                -> <<<<<<var0, 1, "", step>>>>>>
                                              [] OTHER
                                                -> <<
                                                  <<<<FALSE, 1, "", step>>>>
                                                >>),
                                            <<<<<<var0, 1, "", step>>>>>>,
                                            <<<<<<FALSE, 1, "", step>>>>>> }))
                                      ][
                                        3
                                      ])
                                        \in { <<
                                            {<<TRUE>>}, [
                                              indexedArg71 \in {1} |->
                                                <<"1">>
                                            ]
                                          >>,
                                          <<
                                            {<<FALSE>>}, [
                                              indexedArg72 \in {2} |->
                                                <<"2">>
                                            ]
                                          >>,
                                          <<
                                            {<<TRUE>>}, [
                                              indexedArg73 \in {3} |->
                                                <<"3">>
                                            ]
                                          >> }
                                        -> [
                                          terminalArg74 \in
                                            { <<"value1_OF_MODEL">>,
                                              <<"value2_OF_MODEL">> } |->
                                            1
                                        ]
                                      [] OTHER
                                        -> [
                                          terminalArg75 \in
                                            { <<"value1_OF_MODEL">>,
                                              <<"value2_OF_MODEL">> } |->
                                            step
                                        ])
                                IN
                                [
                                  terminalArg76 \in
                                    { <<"value1_OF_MODEL">>,
                                      <<"value2_OF_MODEL">> } |->
                                    1
                                ])
                                  \subseteq { <<"value1_OF_MODEL">>,
                                    <<"value2_OF_MODEL">> }
                                  -> "default_OF_MODEL")}
                      } |->
                      <<{"1"}, {"2"}, {"3"}>>
                  ][
                    1
                  ], <<"default_OF_MODEL", var0, "", FALSE, var0>>, [field3 |->
                      <<"", step>>], 1
                >>[
                  3
                ] EXCEPT
                  ![4] = FALSE
              ]
            IN
            <<"default_OF_MODEL", var0, "", FALSE, var0>>
          [] FALSE -> <<"default_OF_MODEL", var0, "", FALSE, var0>>
          [] FALSE -> <<"default_OF_MODEL", var0, "", FALSE, var0>>
          [] FALSE -> <<"default_OF_MODEL", var0, "", FALSE, var0>>
          [] FALSE -> <<"default_OF_MODEL", var0, "", FALSE, var0>>
          [] FALSE -> <<"default_OF_MODEL", var0, "", FALSE, var0>>
          [] FALSE -> <<"default_OF_MODEL", var0, "", FALSE, var0>>)[
          2
        ]
          -> FALSE
        [] var0 -> FALSE
    [] var0 -> FALSE
    [] var0 -> FALSE
    [] OTHER -> var0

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
