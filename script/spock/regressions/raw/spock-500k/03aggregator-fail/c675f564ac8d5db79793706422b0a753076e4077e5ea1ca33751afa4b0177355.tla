------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(({ field0: Int, field1: MODEL, field2: MODEL } -> <<Bool, Bool, Bool>>));
  *)
  var0

VARIABLE
  (*
    @type: Set(Seq(Seq(Int)));
  *)
  var1

VARIABLE
  (*
    @type: (MODEL -> <<(Bool -> MODEL)>>);
  *)
  var2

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
        \ { [
            (Head(<<
              { [ indexedArg93 \in {"1"} |-> "1" ],
                [ indexedArg94 \in {"2"} |-> "2" ],
                [ indexedArg95 \in {"3"} |-> "3" ] }, "", FALSE, <<
                [
                  indexedArg96 \in
                    {[field55 |-> "value1_OF_MODEL",
                      field56 |-> 1,
                      field57 |-> <<<<TRUE>>>>]} |->
                    <<
                      [
                        indexedArg97 \in
                          {[field0 |-> 1,
                            field1 |-> "value1_OF_MODEL",
                            field2 |-> "value1_OF_MODEL"]} |->
                          <<TRUE, TRUE, TRUE>>
                      ]
                    >>
                ], [
                  indexedArg98 \in
                    {[field55 |-> "value2_OF_MODEL",
                      field56 |-> 2,
                      field57 |-> <<<<FALSE>>>>]} |->
                    <<
                      [
                        indexedArg99 \in
                          {[field0 |-> 2,
                            field1 |-> "value2_OF_MODEL",
                            field2 |-> "value2_OF_MODEL"]} |->
                          <<FALSE, FALSE, FALSE>>
                      ]
                    >>
                ], [
                  indexedArg100 \in
                    {[field55 |-> "value3_OF_MODEL",
                      field56 |-> 3,
                      field57 |-> <<<<TRUE>>>>]} |->
                    <<
                      [
                        indexedArg101 \in
                          {[field0 |-> 3,
                            field1 |-> "value3_OF_MODEL",
                            field2 |-> "value3_OF_MODEL"]} |->
                          <<TRUE, TRUE, TRUE>>
                      ]
                    >>
                ]
              >>
            >>[
              4
            ])) EXCEPT
              ![<<
                (CASE FALSE
                    -> [field59 |->
                        [
                          terminalArg102 \in { 1, 2, 3 } |->
                            [field55 |-> "default_OF_MODEL",
                              field56 |-> 1,
                              field57 |-> <<<<TRUE>>, <<FALSE>>>>]
                        ]][
                      "field59"
                    ])[
                  (1
                    * (-((CASE label103 ::
                        (IsFiniteSet((({((LET (*
                          @type: (() => Seq(MODEL));
                        *)
                        LocalOp104 == <<>>
                        IN
                        Head((LET (*
                          @type: ((Int, (MODEL -> Str), Seq(Seq(<<Str, Bool, Int>>)), Seq(Str), ((MODEL, <<MODEL>>) => Bool), Seq(Seq(Bool)), (Int -> Int)) => Set(Set({ field60: Str })));
                        *)
                        LocalOp112(parameter105, parameter106, parameter107, parameter108,
                        parameter109(_, _), parameter110, parameter111) ==
                          CHOOSE bound113 \in label114 ::
                            (CHOOSE bound115 \in LET (*
                              @type: ((Int) => Set(<<Set(Set(Set({ field60: Str })))>>));
                            *)
                            LocalOp117(parameter116) ==
                              { <<{{{[field60 |-> "1"]}}}>>,
                                <<{{{[field60 |-> "2"]}}}>>,
                                <<{{{[field60 |-> "3"]}}}>> }
                            IN
                            LET (*
                              @type: ((<<{ field61: { field62: Bool } }, Bool>>, (((Int -> Str)) => Seq(Set(MODEL))), <<Bool>>, Str) => { field63: MODEL, field64: Bool });
                            *)
                            LocalOp122(parameter118, parameter119(_), parameter120,
                            parameter121) ==
                              [field63 |->
                                  CASE IsFiniteSet((label123 ::
                                      (IF FALSE
                                      THEN label124 ::
                                        <<
                                          [
                                            terminalArg125 \in
                                              { <<{"value1_OF_MODEL"}>>,
                                                <<{"value2_OF_MODEL"}>> } |->
                                              <<
                                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                              >>
                                          ]
                                        >>
                                      ELSE [
                                        <<
                                          [
                                            terminalArg126 \in
                                              { <<{"value1_OF_MODEL"}>>,
                                                <<{"value2_OF_MODEL"}>> } |->
                                              <<
                                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                              >>
                                          ]
                                        >> EXCEPT
                                          ![1] =
                                            [
                                              terminalArg127 \in
                                                { <<{"value1_OF_MODEL"}>>,
                                                  <<{"value2_OF_MODEL"}>> } |->
                                                <<
                                                  {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                                >>
                                            ]
                                      ])[
                                        1
                                      ])[
                                      (CASE TRUE
                                          -> <<
                                            (CASE FALSE -> parameter105
                                              [] FALSE -> 1
                                              [] FALSE -> parameter105
                                              [] FALSE -> 1
                                              [] FALSE -> parameter105
                                              [] OTHER -> 1), parameter121, <<
                                              <<1, 2, 3>>, "", <<
                                                { 1, 2, 3 }, [field65 |->
                                                    parameter105,
                                                  field66 |-> 1], FALSE
                                              >>, [field67 |-> parameter121], "",
                                              parameter121, { 1, 2, 3 }, ""
                                            >>[
                                              1
                                            ], <<
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }
                                            >>
                                          >>)[
                                        4
                                      ]
                                    ][
                                      (LET (*
                                        @type: ((Seq(Int)) => Int);
                                      *)
                                      LocalOp129(parameter128) ==
                                        IF (LET (*
                                          @type: ((((MODEL, Set({ field69: Str, field70: Str }), Seq(Int), Seq(MODEL)) => MODEL)) => <<MODEL>>);
                                        *)
                                        LocalOp131(parameter130(_, _, _, _)) ==
                                          [
                                            <<"default_OF_MODEL">> EXCEPT
                                              ![1] = "default_OF_MODEL"
                                          ]
                                        IN
                                        parameter109([field68 |->
                                            <<
                                              "default_OF_MODEL", <<
                                                <<
                                                  parameter105, 1, "default_OF_MODEL"
                                                >>
                                              >>
                                            >>][
                                          "field68"
                                        ][
                                          1
                                        ], [
                                          <<"default_OF_MODEL">> EXCEPT
                                            ![1] = "default_OF_MODEL"
                                        ]))
                                        THEN (CHOOSE bound132 \in Int:
                                          \E q133 \in { <<"value1_OF_MODEL">>,
                                            <<"value2_OF_MODEL">> }:
                                            FALSE)
                                          % parameter105
                                        ELSE parameter105
                                      IN
                                      LET (*
                                        @type: ((MODEL) => Int);
                                      *)
                                      LocalOp135(parameter134) ==
                                        Cardinality(({ (\A q136 \in { TRUE,
                                            FALSE }:
                                            FALSE),
                                          (FALSE \in { TRUE, FALSE }) }
                                          \intersect (UNION ([field71 |->
                                              { {TRUE}, {FALSE} }][
                                            "field71"
                                          ]))))
                                      IN
                                      Cardinality({(Head(<<
                                        <<"1">>, <<"2">>, <<"3">>
                                      >>))[
                                        1
                                      ]}))
                                    ])
                                      -> label137 ::
                                        (CASE parameter105
                                            < Head([
                                              (SubSeq(<<1, 2, 3>>, 1, parameter105))
                                                EXCEPT
                                                ![parameter105] =
                                                  1 - parameter105
                                            ])
                                            -> Head(<<
                                              [
                                                [
                                                  terminalArg138 \in
                                                    { {"1"}, {"2"}, {"3"} } |->
                                                    "default_OF_MODEL"
                                                ] EXCEPT
                                                  ![{ parameter121,
                                                    "",
                                                    parameter121,
                                                    "" }] =
                                                    "default_OF_MODEL"
                                              ], [
                                                terminalArg139 \in
                                                  { {"1"}, {"2"}, {"3"} } |->
                                                  "default_OF_MODEL"
                                              ], [
                                                terminalArg140 \in
                                                  { {"1"}, {"2"}, {"3"} } |->
                                                  "default_OF_MODEL"
                                              ], [
                                                terminalArg141 \in
                                                  { {"1"}, {"2"}, {"3"} } |->
                                                  "default_OF_MODEL"
                                              ]
                                            >>))[
                                          { "1", "2", "3" }
                                        ],
                                field64 |-> FALSE]
                            IN
                            { <<{{{[field60 |-> "1"]}}}>>,
                              <<{{{[field60 |-> "2"]}}}>>,
                              <<{{{[field60 |-> "3"]}}}>> }:
                              FALSE)[
                              1
                            ]:
                            FALSE
                        IN
                        <<"value1_OF_MODEL", "value2_OF_MODEL">>))))}
                          \union { "value1_OF_MODEL", "value2_OF_MODEL" })
                          \union { "value1_OF_MODEL", "value2_OF_MODEL" })))
                        -> <<
                          [
                            terminalArg142 \in
                              { [
                                  indexedArg143 \in {"1"} |->
                                    "value1_OF_MODEL"
                                ],
                                [
                                  indexedArg144 \in {"2"} |->
                                    "value2_OF_MODEL"
                                ],
                                [
                                  indexedArg145 \in {"3"} |->
                                    "value3_OF_MODEL"
                                ] } |->
                              FALSE
                          ], [
                            terminalArg146 \in { <<TRUE>>, <<FALSE>> } |->
                              { "value1_OF_MODEL", "value2_OF_MODEL" }
                          ], 1
                        >>)[
                      3
                    ])))
                ], <<[field58 |-> FALSE], "">>
              >>[
                1
              ]] =
                <<
                  [
                    indexedArg147 \in
                      {[field0 |-> 1,
                        field1 |-> "value1_OF_MODEL",
                        field2 |-> "value1_OF_MODEL"]} |->
                      <<TRUE, TRUE, TRUE>>
                  ], [
                    indexedArg148 \in
                      {[field0 |-> 2,
                        field1 |-> "value2_OF_MODEL",
                        field2 |-> "value2_OF_MODEL"]} |->
                      <<FALSE, FALSE, FALSE>>
                  ], [
                    indexedArg149 \in
                      {[field0 |-> 3,
                        field1 |-> "value3_OF_MODEL",
                        field2 |-> "value3_OF_MODEL"]} |->
                      <<TRUE, TRUE, TRUE>>
                  ]
                >>
          ][
            [field55 |-> "default_OF_MODEL",
              field56 |-> 1,
              field57 |-> <<<<TRUE>>, <<FALSE>>>>]
          ],
          <<
            [
              indexedArg150 \in
                {[field0 |-> 1,
                  field1 |-> "value1_OF_MODEL",
                  field2 |-> "value1_OF_MODEL"]} |->
                <<TRUE, TRUE, TRUE>>
            ], [
              indexedArg151 \in
                {[field0 |-> 2,
                  field1 |-> "value2_OF_MODEL",
                  field2 |-> "value2_OF_MODEL"]} |->
                <<FALSE, FALSE, FALSE>>
            ], [
              indexedArg152 \in
                {[field0 |-> 3,
                  field1 |-> "value3_OF_MODEL",
                  field2 |-> "value3_OF_MODEL"]} |->
                <<TRUE, TRUE, TRUE>>
            ]
          >>,
          <<
            [
              indexedArg153 \in
                {[field0 |-> 1,
                  field1 |-> "value1_OF_MODEL",
                  field2 |-> "value1_OF_MODEL"]} |->
                <<TRUE, TRUE, TRUE>>
            ], [
              indexedArg154 \in
                {[field0 |-> 2,
                  field1 |-> "value2_OF_MODEL",
                  field2 |-> "value2_OF_MODEL"]} |->
                <<FALSE, FALSE, FALSE>>
            ], [
              indexedArg155 \in
                {[field0 |-> 3,
                  field1 |-> "value3_OF_MODEL",
                  field2 |-> "value3_OF_MODEL"]} |->
                <<TRUE, TRUE, TRUE>>
            ]
          >> }
    /\ var1 = { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
    /\ var2
      = [
        terminalArg156 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
          <<[ terminalArg157 \in { TRUE, FALSE } |-> "default_OF_MODEL" ]>>
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam158 \in DOMAIN ((IF (Tail(<<>>))[
        [
          (Head(<<
            (CHOOSE bound159 \in IF CASE LET (*
                @type: ((((Bool, <<Str, Str>>) => Int), (Set((Str -> Bool)) -> Bool)) => (Seq((Str -> MODEL)) -> { field72: <<MODEL>> }));
              *)
              LocalOp162(parameter160(_, _), parameter161) ==
                CHOOSE bound163 \in {(Head((Head(<<
                  (Append((CASE <<>>[1]
                      -> [
                        (label164 ::
                          [
                            terminalArg165 \in { "1", "2", "3" } |->
                              <<
                                [
                                  indexedArg166 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg167 \in {"1"} |->
                                        [field74 |->
                                            [
                                              indexedArg168 \in {TRUE} |->
                                                <<
                                                  [
                                                    indexedArg169 \in
                                                      {<<
                                                        [
                                                          indexedArg170 \in
                                                            {"1"} |->
                                                            "value1_OF_MODEL"
                                                        ]
                                                      >>} |->
                                                      [field72 |->
                                                          <<"value1_OF_MODEL">>]
                                                  ]
                                                >>
                                            ],
                                          field75 |-> 1,
                                          field76 |-> [field73 |-> <<TRUE>>]]
                                    ]
                                ], [
                                  indexedArg171 \in {"value2_OF_MODEL"} |->
                                    [
                                      indexedArg172 \in {"2"} |->
                                        [field74 |->
                                            [
                                              indexedArg173 \in {FALSE} |->
                                                <<
                                                  [
                                                    indexedArg174 \in
                                                      {<<
                                                        [
                                                          indexedArg175 \in
                                                            {"2"} |->
                                                            "value2_OF_MODEL"
                                                        ]
                                                      >>} |->
                                                      [field72 |->
                                                          <<"value2_OF_MODEL">>]
                                                  ]
                                                >>
                                            ],
                                          field75 |-> 2,
                                          field76 |-> [field73 |-> <<FALSE>>]]
                                    ]
                                ], [
                                  indexedArg176 \in {"value3_OF_MODEL"} |->
                                    [
                                      indexedArg177 \in {"3"} |->
                                        [field74 |->
                                            [
                                              indexedArg178 \in {TRUE} |->
                                                <<
                                                  [
                                                    indexedArg179 \in
                                                      {<<
                                                        [
                                                          indexedArg180 \in
                                                            {"3"} |->
                                                            "value3_OF_MODEL"
                                                        ]
                                                      >>} |->
                                                      [field72 |->
                                                          <<"value3_OF_MODEL">>]
                                                  ]
                                                >>
                                            ],
                                          field75 |-> 3,
                                          field76 |-> [field73 |-> <<TRUE>>]]
                                    ]
                                ]
                              >>
                          ][
                            ""
                          ][
                            (Head((label181 :: (Head(<<<<1>>, <<2>>, <<3>>>>)))))
                          ][
                            (LET (*
                              @type: (() => Seq(Str));
                            *)
                            LocalOp182 ==
                              label183 ::
                                [field77 |-> <<<<"1", "2", "3">>>>]["field77"][
                                  1
                                ]
                            IN
                            LET (*
                              @type: (() => { field78: Seq(<<Int>>) });
                            *)
                            LocalOp184 ==
                              ((LET (*
                                @type: (((({ field80: Int }, MODEL, <<Seq(MODEL), Str, Int, Set(Str), Str>>, <<Str, Set(Int)>>, <<(Int -> Bool), { field81: Int, field82: Str }, Str, Set(MODEL), <<MODEL>>>>, MODEL, Set(MODEL), Set(<<Int>>)) => (Int -> { field83: MODEL })), Int) => Seq({ field79: { field78: Seq(<<Int>>) } }));
                              *)
                              LocalOp187(parameter185(_, _, _, _, _, _, _, _), parameter186) ==
                                <<
                                  [field79 |-> [field78 |-> <<<<1>>>>]], [field79 |->
                                      [field78 |-> <<<<2>>>>]], [field79 |->
                                      [field78 |-> <<<<3>>>>]]
                                >>
                              IN
                              Head((LET (*
                                @type: (() => Seq({ field79: { field78: Seq(<<Int>>) } }));
                              *)
                              LocalOp188 ==
                                <<
                                  [field79 |-> [field78 |-> <<<<1>>>>]], [field79 |->
                                      [field78 |-> <<<<2>>>>]], [field79 |->
                                      [field78 |-> <<<<3>>>>]]
                                >>
                              IN
                              <<
                                [field79 |-> [field78 |-> <<<<1>>>>]], [field79 |->
                                    [field78 |-> <<<<2>>>>]], [field79 |->
                                    [field78 |-> <<<<3>>>>]]
                              >>))))[
                                "field79"
                              ]
                            IN
                            LET (*
                              @type: ((Seq(Set(MODEL)), Int) => MODEL);
                            *)
                            LocalOp191(parameter189, parameter190) ==
                              "model192_OF_MODEL"
                            IN
                            LET (*
                              @type: (((({ field84: Bool }, Bool) => <<Seq(MODEL), Int>>), (MODEL -> Seq((Int -> MODEL))), MODEL) => <<Bool>>);
                            *)
                            LocalOp196(parameter193(_, _), parameter194, parameter195) ==
                              CASE IsFiniteSet(({ 1, 2, 3 } \ { 1, 2, 3 }))
                                  -> IF FALSE => FALSE
                                  THEN [field85 |-> <<FALSE>>,
                                    field86 |->
                                      [
                                        terminalArg197 \in { TRUE, FALSE } |->
                                          { 1, 2, 3 }
                                      ]][
                                    "field85"
                                  ]
                                  ELSE <<<<FALSE>>>>[1]
                                [] OTHER
                                  -> CASE { {<<
                                        "value1_OF_MODEL", "value1_OF_MODEL"
                                      >>},
                                      {<<"value2_OF_MODEL", "value2_OF_MODEL">>}
                                    }
                                      \subseteq { {<<
                                          "value1_OF_MODEL", "value1_OF_MODEL"
                                        >>},
                                        {<<
                                          "value2_OF_MODEL", "value2_OF_MODEL"
                                        >>} }
                                      -> LET (*
                                        @type: (({ field87: Bool, field88: Set((Str -> MODEL)) }) => <<Set((Int -> Int)), (Int -> Int)>>);
                                      *)
                                      LocalOp199(parameter198) ==
                                        <<
                                          { [ indexedArg200 \in {1} |-> 1 ],
                                            [ indexedArg201 \in {2} |-> 2 ],
                                            [ indexedArg202 \in {3} |-> 3 ] }, [
                                            terminalArg203 \in { 1, 2, 3 } |->
                                              1
                                          ]
                                        >>
                                      IN
                                      LET (*
                                        @type: ((MODEL) => <<Str>>);
                                      *)
                                      LocalOp205(parameter204) == <<"">>
                                      IN
                                      LET (*
                                        @type: ((Bool) => <<Bool>>);
                                      *)
                                      LocalOp207(parameter206) ==
                                        <<parameter206>>
                                      IN
                                      LET (*
                                        @type: (() => <<Bool>>);
                                      *)
                                      LocalOp208 == <<FALSE>>
                                      IN
                                      <<FALSE>>
                            IN
                            IF CASE "default_OF_MODEL" /= "default_OF_MODEL"
                                -> label209 :: FALSE
                              [] CHOOSE bound210 \in { TRUE, FALSE }: FALSE
                                -> CASE FALSE -> FALSE
                            THEN LocalOp191((Append(<<
                              {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                            >>, { "value1_OF_MODEL", "value2_OF_MODEL" })), [field89 |->
                                1][
                              "field89"
                            ])
                            ELSE [field90 |->
                                <<
                                  { "value1_OF_MODEL", "value2_OF_MODEL" }, "", <<
                                    ""
                                  >>, { TRUE, FALSE }
                                >>,
                              field91 |-> FALSE,
                              field92 |-> <<"default_OF_MODEL">>][
                              "field92"
                            ][
                              1
                            ])
                          ][
                            (LET (*
                              @type: ((Int, <<Str>>) => Seq(Str));
                            *)
                            LocalOp213(parameter211, parameter212) ==
                              [field95 |-> <<"1", "2", "3">>]["field95"]
                            IN
                            <<
                              [
                                indexedArg214 \in
                                  {[ indexedArg215 \in {TRUE} |-> {<<1>>} ]} |->
                                  [field93 |-> <<"1">>,
                                    field94 |->
                                      [ indexedArg216 \in {{1}} |-> "1" ]]
                              ], [
                                indexedArg217 \in
                                  {[ indexedArg218 \in {FALSE} |-> {<<2>>} ]} |->
                                  [field93 |-> <<"2">>,
                                    field94 |->
                                      [ indexedArg219 \in {{2}} |-> "2" ]]
                              ], [
                                indexedArg220 \in
                                  {[ indexedArg221 \in {TRUE} |-> {<<3>>} ]} |->
                                  [field93 |-> <<"3">>,
                                    field94 |->
                                      [ indexedArg222 \in {{3}} |-> "3" ]]
                              ]
                            >>[
                              1
                            ][
                              [
                                arg223 \in { TRUE, FALSE } |->
                                  { <<1>>, <<2>>, <<3>> }
                              ]
                            ])[
                              "field93"
                            ][
                              (CHOOSE bound224 \in <<
                                { [
                                    indexedArg225 \in {TRUE} |->
                                      [field96 |-> "value1_OF_MODEL",
                                        field97 |-> 1]
                                  ],
                                  [
                                    indexedArg226 \in {FALSE} |->
                                      [field96 |-> "value2_OF_MODEL",
                                        field97 |-> 2]
                                  ],
                                  [
                                    indexedArg227 \in {TRUE} |->
                                      [field96 |-> "value3_OF_MODEL",
                                        field97 |-> 3]
                                  ] }
                              >>[
                                1
                              ]:
                                1 >= 1)[
                                ((CASE FALSE -> 1
                                  [] FALSE -> 1
                                  [] FALSE -> 1
                                  [] FALSE -> 1)
                                  > 1 ^ 1)
                              ][
                                "field97"
                              ]
                            ]
                          ][
                            "field74"
                          ]) EXCEPT
                          ![((IF (label228 :: FALSE) <=> (label229 :: FALSE)
                          THEN (IF FALSE
                          THEN [ terminalArg230 \in { 1, 2, 3 } |-> 1 ]
                          ELSE [ terminalArg231 \in { 1, 2, 3 } |-> 1 ])[
                            (CASE FALSE -> 1 [] FALSE -> 1)
                          ]
                          ELSE Head(<<1>>))
                            * (CASE <<1>>[1] < 1 ^ 1
                                -> label232 ::
                                  (Len(<<"value1_OF_MODEL", "value2_OF_MODEL">>))
                              [] [ arg233 \in { "1", "2", "3" } |-> FALSE ]
                                = <<
                                  [
                                    terminalArg234 \in { "1", "2", "3" } |->
                                      FALSE
                                  ]
                                >>[
                                  1
                                ]
                                -> parameter160((1 \notin { 1, 2, 3 }), (CHOOSE bound235 \in
                                { <<"1", "1">>, <<"2", "2">>, <<"3", "3">> }:
                                  FALSE))
                              [] FALSE
                                -> CASE { TRUE, FALSE } /= { TRUE, FALSE }
                                    -> [field98 |-> 1]["field98"]
                                  [] [field105 |-> FALSE,
                                    field106 |->
                                      [field99 |-> <<1>>,
                                        field100 |-> "default_OF_MODEL",
                                        field101 |-> "default_OF_MODEL",
                                        field102 |-> 1,
                                        field103 |-> FALSE,
                                        field104 |-> 1]][
                                    "field105"
                                  ]
                                    -> parameter160(FALSE, <<"", "">>)
                              [] IF Head(<<TRUE, FALSE>>)
                              THEN [field107 |-> FALSE]["field107"]
                              ELSE IF FALSE THEN FALSE ELSE FALSE
                                -> Len(<<>>)
                              [] 1 > 1
                                <=> (LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp236 == 1
                                IN
                                LET (*
                                  @type: (({ field109: Set(Bool), field110: Seq({ field111: Bool }), field112: Set({ field113: Int, field114: Int, field115: Bool, field116: MODEL, field117: Int, field118: Int }), field119: Seq(<<MODEL>>), field120: Str }) => Bool);
                                *)
                                LocalOp238(parameter237) == FALSE
                                IN
                                LET (*
                                  @type: ((Seq({ field121: Set(Int), field122: Set(MODEL) }), MODEL, <<Seq(Bool)>>, (((<<Str>> -> (Bool -> Str))) => Int), Set(Seq(MODEL)), MODEL, Int) => Bool);
                                *)
                                LocalOp246(parameter239, parameter240, parameter241,
                                parameter242(_), parameter243, parameter244, parameter245) ==
                                  FALSE
                                IN
                                FALSE)
                                -> (label247 ::
                                  [
                                    terminalArg248 \in
                                      { <<"1">>, <<"2">>, <<"3">> } |->
                                      1
                                  ])[
                                  <<>>
                                ]
                              [] FALSE -> 1
                              [] OTHER -> 1)
                            + 1)
                            * 1
                            > 1
                            => FALSE] =
                            <<
                              [
                                indexedArg249 \in
                                  {<<
                                    [
                                      indexedArg250 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ]
                                  >>} |->
                                  [field72 |-> <<"value1_OF_MODEL">>]
                              ], [
                                indexedArg251 \in
                                  {<<
                                    [
                                      indexedArg252 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ]
                                  >>} |->
                                  [field72 |-> <<"value2_OF_MODEL">>]
                              ], [
                                indexedArg253 \in
                                  {<<
                                    [
                                      indexedArg254 \in {"3"} |->
                                        "value3_OF_MODEL"
                                    ]
                                  >>} |->
                                  [field72 |-> <<"value3_OF_MODEL">>]
                              ]
                            >>
                      ][
                        FALSE
                      ]
                    [] OTHER
                      -> <<
                        [
                          indexedArg255 \in
                            {<<
                              [ indexedArg256 \in {"1"} |-> "value1_OF_MODEL" ]
                            >>} |->
                            [field72 |-> <<"value1_OF_MODEL">>]
                        ], [
                          indexedArg257 \in
                            {<<
                              [ indexedArg258 \in {"2"} |-> "value2_OF_MODEL" ]
                            >>} |->
                            [field72 |-> <<"value2_OF_MODEL">>]
                        ], [
                          indexedArg259 \in
                            {<<
                              [ indexedArg260 \in {"3"} |-> "value3_OF_MODEL" ]
                            >>} |->
                            [field72 |-> <<"value3_OF_MODEL">>]
                        ]
                      >>), [
                    terminalArg261 \in
                      { <<[ indexedArg262 \in {"1"} |-> "value1_OF_MODEL" ]>>,
                        <<[ indexedArg263 \in {"2"} |-> "value2_OF_MODEL" ]>>,
                        <<[ indexedArg264 \in {"3"} |-> "value3_OF_MODEL" ]>> } |->
                      [field72 |-> <<"default_OF_MODEL">>]
                  ]))
                >>))))}:
                  FALSE
              IN
              LET (*@type: (() => Bool); *) LocalOp265 == FALSE IN FALSE
                -> FALSE
              [] OTHER -> FALSE
            THEN var1
            ELSE { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }:
              FALSE), <<<<1>>, <<2>>, <<3>>>>, <<<<1>>, <<2>>, <<3>>>>, <<
              <<1>>, <<2>>, <<3>>
            >>, <<<<1>>, <<2>>, <<3>>>>, <<<<1>>, <<2>>, <<3>>>>, <<
              <<1>>, <<2>>, <<3>>
            >>
          >>[
            1
          ])) EXCEPT
            ![1] = 1
        ][
          1
        ]
      ][
        1
      ]
      THEN <<<<FALSE, "default_OF_MODEL">>, <<<<1, 2, 3>>>>>>
      ELSE <<<<FALSE, "default_OF_MODEL">>, <<<<1, 2, 3>>>>>>)[
        1
      ]):
        \E actionParam266 \in { <<"1">>, <<"2">>, <<"3">> }:
          step < 5
            /\ FALSE
            /\ var0'
              \in { <<
                  [
                    indexedArg267 \in
                      {[field0 |-> 1,
                        field1 |-> "value1_OF_MODEL",
                        field2 |-> "value1_OF_MODEL"]} |->
                      <<TRUE, TRUE, TRUE>>
                  ]
                >>,
                <<
                  [
                    indexedArg268 \in
                      {[field0 |-> 2,
                        field1 |-> "value2_OF_MODEL",
                        field2 |-> "value2_OF_MODEL"]} |->
                      <<FALSE, FALSE, FALSE>>
                  ]
                >>,
                <<
                  [
                    indexedArg269 \in
                      {[field0 |-> 3,
                        field1 |-> "value3_OF_MODEL",
                        field2 |-> "value3_OF_MODEL"]} |->
                      <<TRUE, TRUE, TRUE>>
                  ]
                >> }
            /\ var2' = var2
            /\ UNCHANGED var1
            /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  label3 ::
    (LET (*
      @type: ((Int) => (MODEL -> { field3: Bool, field4: Seq(MODEL) }));
    *)
    LocalOp5(parameter4) ==
      (CASE { "model6_OF_MODEL",
          (IF parameter4
            <= ((label7 :: parameter4) \div step)
              ^ (-((LET (*
                @type: (() => Int);
              *)
              LocalOp8 ==
                (Head((CASE [
                    arg9 \in
                      {{ "default_OF_MODEL",
                        "model10_OF_MODEL",
                        (Head((CASE [
                            [
                              [
                                terminalArg68 \in
                                  { <<
                                      <<
                                        [
                                          indexedArg69 \in {"value1_OF_MODEL"} |->
                                            "value1_OF_MODEL"
                                        ]
                                      >>
                                    >>,
                                    <<
                                      <<
                                        [
                                          indexedArg70 \in {"value2_OF_MODEL"} |->
                                            "value2_OF_MODEL"
                                        ]
                                      >>
                                    >> } |->
                                  FALSE
                              ] EXCEPT
                                ![CASE (IF (\A q11 \in UNION ({ {<<
                                        "value1_OF_MODEL"
                                      >>},
                                      {<<"value2_OF_MODEL">>} }):
                                      FALSE \in { TRUE, FALSE })
                                  THEN <<<<<<1>>>>, <<<<2>>>>>>[
                                    (<<1, 2>>[step] % parameter4)
                                  ]
                                  ELSE (CHOOSE bound12 \in { [field5 |->
                                        <<<<1>>>>],
                                    [field5 |-> <<<<2>>>>] }:
                                    Head(<<TRUE, FALSE>>))[
                                    "field5"
                                  ])
                                    \in {[
                                      <<<<1, 2>>>> EXCEPT
                                        ![1] =
                                          (Head(<<<<<<1>>>>, <<<<2>>>>>>))[1]
                                    ]}
                                    -> CHOOSE bound13 \in { (LET (*
                                        @type: ((Bool) => <<<<Bool>>>>);
                                      *)
                                      LocalOp15(parameter14) ==
                                        LET (*
                                          @type: (() => Int);
                                        *)
                                        LocalOp16 == 1
                                        IN
                                        <<<<parameter14>>>>
                                      IN
                                      [field6 |->
                                          <<
                                            <<
                                              [
                                                indexedArg17 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "value1_OF_MODEL"
                                              ]
                                            >>
                                          >>])[
                                        "field6"
                                      ],
                                      [
                                        <<
                                          [field15 |->
                                              [
                                                indexedArg18 \in {TRUE} |->
                                                  [field7 |-> "value1_OF_MODEL",
                                                    field8 |-> TRUE,
                                                    field9 |-> TRUE,
                                                    field10 |-> TRUE,
                                                    field11 |-> TRUE,
                                                    field12 |-> "1"]
                                              ],
                                            field16 |->
                                              <<
                                                <<1>>, [field13 |-> TRUE,
                                                  field14 |-> "value1_OF_MODEL"],
                                                1
                                              >>,
                                            field17 |->
                                              <<
                                                <<
                                                  [
                                                    indexedArg19 \in
                                                      {"value1_OF_MODEL"} |->
                                                      "value1_OF_MODEL"
                                                  ]
                                                >>
                                              >>,
                                            field18 |-> <<1>>]
                                        >> EXCEPT
                                          ![parameter4] =
                                            [field15 |->
                                                [
                                                  terminalArg20 \in {TRUE} |->
                                                    [field7 |->
                                                        "default_OF_MODEL",
                                                      field8 |-> FALSE,
                                                      field9 |-> FALSE,
                                                      field10 |-> FALSE,
                                                      field11 |-> FALSE,
                                                      field12 |-> ""]
                                                ],
                                              field16 |->
                                                <<
                                                  <<step>>, [field13 |-> FALSE,
                                                    field14 |->
                                                      "default_OF_MODEL"], 1
                                                >>,
                                              field17 |->
                                                <<
                                                  <<
                                                    [
                                                      indexedArg21 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "value1_OF_MODEL"
                                                    ]
                                                  >>
                                                >>,
                                              field18 |-> <<1>>]
                                      ][
                                        (parameter4 % step)
                                      ][
                                        "field17"
                                      ] }:
                                      \A q22 \in Head((IF 1 > parameter4
                                      THEN SubSeq(<<{"1"}, {"2"}>>, step, 1)
                                      ELSE <<{"1"}, {"2"}>>)):
                                        \E q23 \in {
                                          filtered24 \in
                                            { <<
                                                [field19 |->
                                                    [field20 |-> 1,
                                                      field21 |-> TRUE,
                                                      field22 |-> "1"],
                                                  field23 |->
                                                    [
                                                      indexedArg25 \in {"1"} |->
                                                        "1"
                                                    ]]
                                              >>,
                                              <<
                                                [field19 |->
                                                    [field20 |-> 2,
                                                      field21 |-> FALSE,
                                                      field22 |-> "2"],
                                                  field23 |->
                                                    [
                                                      indexedArg26 \in {"2"} |->
                                                        "2"
                                                    ]]
                                              >> }
                                              \intersect { <<
                                                  [field19 |->
                                                      [field20 |-> 1,
                                                        field21 |-> TRUE,
                                                        field22 |-> "1"],
                                                    field23 |->
                                                      [
                                                        indexedArg27 \in {"1"} |->
                                                          "1"
                                                      ]]
                                                >>,
                                                <<
                                                  [field19 |->
                                                      [field20 |-> 2,
                                                        field21 |-> FALSE,
                                                        field22 |-> "2"],
                                                    field23 |->
                                                      [
                                                        indexedArg28 \in {"2"} |->
                                                          "2"
                                                      ]]
                                                >> }:
                                            ~FALSE
                                        }:
                                          (CASE FALSE -> "default_OF_MODEL")
                                            \notin { "default_OF_MODEL",
                                              "default_OF_MODEL" }
                                  [] OTHER
                                    -> Head(<<>>[
                                      (CHOOSE bound29 \in { parameter4, step }
                                        \union (label30 :: { 1, 2 }):
                                        step < 1 \div bound29)
                                    ])] =
                                  CASE (CASE FALSE
                                        -> <<1, parameter4>>[
                                          (IF FALSE THEN step ELSE 1)
                                        ]
                                          ^ parameter4
                                      [] ~((LET (*
                                        @type: ((Set({ field24: (Int -> Bool), field25: (MODEL -> MODEL), field26: (Bool -> MODEL) }), { field27: Str }) => <<Bool>>);
                                      *)
                                      LocalOp33(parameter31, parameter32) ==
                                        <<FALSE>>
                                      IN
                                      LET (*
                                        @type: (() => Str);
                                      *)
                                      LocalOp34 == ""
                                      IN
                                      LET (*
                                        @type: (((Seq(Set(Str)) -> MODEL)) => (Seq(Str) -> Str));
                                      *)
                                      LocalOp36(parameter35) ==
                                        [
                                          terminalArg37 \in { <<"1">>, <<"2">> } |->
                                            ""
                                        ]
                                      IN
                                      <<FALSE>>)[
                                        1
                                      ])
                                        -> CHOOSE bound38 \in { parameter4,
                                          <<parameter4>>[1] }:
                                          (Tail(<<TRUE, FALSE>>))[step]
                                      [] OTHER -> step)
                                      > Head(<<1, 2>>)
                                      -> Head((CASE (LET (*
                                          @type: (() => (<<(Int -> MODEL), Bool>> -> Int));
                                        *)
                                        LocalOp39 ==
                                          [field28 |->
                                              [
                                                terminalArg40 \in
                                                  { <<
                                                      [
                                                        indexedArg41 \in {1} |->
                                                          "value1_OF_MODEL"
                                                      ], TRUE
                                                    >>,
                                                    <<
                                                      [
                                                        indexedArg42 \in {2} |->
                                                          "value2_OF_MODEL"
                                                      ], FALSE
                                                    >> } |->
                                                  step
                                              ]][
                                            "field28"
                                          ]
                                        IN
                                        LET (*
                                          @type: (() => Seq(((MODEL -> Str) -> { field29: Str, field30: MODEL })));
                                        *)
                                        LocalOp43 ==
                                          LET (*
                                            @type: (() => (<<Bool, Str, { field31: Int }, Seq(MODEL)>> -> ((Str -> MODEL) -> Str)));
                                          *)
                                          LocalOp44 ==
                                            [
                                              terminalArg45 \in
                                                { <<
                                                    TRUE, "1", [field31 |-> 1], <<
                                                      "value1_OF_MODEL"
                                                    >>
                                                  >>,
                                                  <<
                                                    FALSE, "2", [field31 |-> 2],
                                                    <<"value2_OF_MODEL">>
                                                  >> } |->
                                                [
                                                  terminalArg46 \in
                                                    {[
                                                      indexedArg47 \in {"1"} |->
                                                        "value1_OF_MODEL"
                                                    ]} |->
                                                    ""
                                                ]
                                            ]
                                          IN
                                          <<
                                            [
                                              indexedArg48 \in
                                                {[
                                                  indexedArg49 \in
                                                    {"value1_OF_MODEL"} |->
                                                    "1"
                                                ]} |->
                                                [field29 |-> "1",
                                                  field30 |-> "value1_OF_MODEL"]
                                            ], [
                                              indexedArg50 \in
                                                {[
                                                  indexedArg51 \in
                                                    {"value2_OF_MODEL"} |->
                                                    "2"
                                                ]} |->
                                                [field29 |-> "2",
                                                  field30 |-> "value2_OF_MODEL"]
                                            ]
                                          >>
                                        IN
                                        LET (*
                                          @type: (((MODEL -> { field32: (MODEL -> Int), field33: (Bool -> MODEL) })) => Int);
                                        *)
                                        LocalOp53(parameter52) == 1 ^ parameter4
                                        IN
                                        LET (*
                                          @type: (() => Seq({ field34: MODEL }));
                                        *)
                                        LocalOp54 == <<>>
                                        IN
                                        LET (*
                                          @type: (() => Seq(Bool));
                                        *)
                                        LocalOp55 == <<<<TRUE, FALSE>>>>[1]
                                        IN
                                        LocalOp53([
                                          terminalArg56 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            [field32 |->
                                                [
                                                  terminalArg57 \in
                                                    {"value1_OF_MODEL"} |->
                                                    step
                                                ],
                                              field33 |->
                                                [
                                                  terminalArg58 \in {TRUE} |->
                                                    "default_OF_MODEL"
                                                ]]
                                        ]))
                                          <= (1 % parameter4) % parameter4
                                          -> LET (*
                                            @type: ((Str, Seq({ field35: Int })) => Set(Set(MODEL)));
                                          *)
                                          LocalOp61(parameter59, parameter60) ==
                                            { {"default_OF_MODEL"},
                                              {"default_OF_MODEL"} }
                                          IN
                                          LET (*
                                            @type: (() => Seq(Bool));
                                          *)
                                          LocalOp62 ==
                                            [
                                              terminalArg63 \in
                                                { [field36 |-> {[field37 |-> 1]},
                                                    field38 |->
                                                      <<
                                                        [
                                                          indexedArg64 \in {1} |->
                                                            1
                                                        ]
                                                      >>],
                                                  [field36 |-> {[field37 |-> 2]},
                                                    field38 |->
                                                      <<
                                                        [
                                                          indexedArg65 \in {2} |->
                                                            2
                                                        ]
                                                      >>] } |->
                                                <<TRUE>>
                                            ][
                                              [field36 |->
                                                  { [field37 |-> 1],
                                                    [field37 |-> 2] },
                                                field38 |->
                                                  <<
                                                    [
                                                      indexedArg66 \in {1} |->
                                                        1
                                                    ], [
                                                      indexedArg67 \in {2} |->
                                                        2
                                                    ]
                                                  >>]
                                            ]
                                          IN
                                          <<TRUE, FALSE>>
                                        [] FALSE -> <<TRUE, FALSE>>))
                                    [] OTHER -> FALSE
                            ] EXCEPT
                              ![<<
                                <<
                                  [
                                    indexedArg71 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]
                                >>, <<
                                  [
                                    indexedArg72 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]
                                >>
                              >>] =
                                FALSE
                          ][
                            <<
                              <<
                                [
                                  indexedArg73 \in {"value1_OF_MODEL"} |->
                                    "value1_OF_MODEL"
                                ]
                              >>, <<
                                [
                                  indexedArg74 \in {"value2_OF_MODEL"} |->
                                    "value2_OF_MODEL"
                                ]
                              >>
                            >>
                          ]
                            -> <<"value1_OF_MODEL", "value2_OF_MODEL">>))),
                        "default_OF_MODEL",
                        "default_OF_MODEL",
                        "default_OF_MODEL" }} |->
                      step
                  ][
                    { "value1_OF_MODEL", "value2_OF_MODEL" }
                  ]
                    < 1
                    -> <<<<1>>, <<2>>, <<3>>>>
                  [] OTHER -> <<<<1>>, <<2>>, <<3>>>>)))[
                  parameter4
                ]
              IN
              LET (*@type: ((Bool) => Int); *) LocalOp76(parameter75) == step IN
              LET (*
                @type: ((MODEL, ((MODEL, Int) => Str), ((MODEL) => Str)) => Int);
              *)
              LocalOp80(parameter77, parameter78(_, _), parameter79(_)) == 1
              IN
              LET (*
                @type: (({ field39: { field40: MODEL }, field41: Int, field42: MODEL }, <<{ field43: Str, field44: Bool, field45: Int, field46: MODEL }>>) => Int);
              *)
              LocalOp83(parameter81, parameter82) == parameter4
              IN
              step)
                - 1))
          THEN [field0 |-> parameter4,
            field1 |-> "default_OF_MODEL",
            field2 |-> "default_OF_MODEL"]
          ELSE [field0 |-> step,
            field1 |-> "default_OF_MODEL",
            field2 |-> "default_OF_MODEL"])[
            "field2"
          ],
          "default_OF_MODEL",
          "default_OF_MODEL",
          "default_OF_MODEL" }
          \notin { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }
          -> <<
            [
              terminalArg84 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                [field3 |-> FALSE,
                  field4 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>]
            ]
          >>)[
        1
      ]
    IN
    LET (*
      @type: ((MODEL, Seq(({ field47: Int, field48: Bool } -> Set(Bool))), ((Int, <<{ field49: MODEL }>>) => { field50: Int })) => ({ field51: Seq(Str), field52: { field53: Bool }, field54: (Str -> Bool) } -> MODEL));
    *)
    LocalOp88(parameter85, parameter86, parameter87(_, _)) ==
      [
        terminalArg89 \in
          { [field51 |-> <<"1">>,
              field52 |-> [field53 |-> TRUE],
              field54 |-> [ indexedArg90 \in {"1"} |-> TRUE ]],
            [field51 |-> <<"2">>,
              field52 |-> [field53 |-> FALSE],
              field54 |-> [ indexedArg91 \in {"2"} |-> FALSE ]],
            [field51 |-> <<"3">>,
              field52 |-> [field53 |-> TRUE],
              field54 |-> [ indexedArg92 \in {"3"} |-> TRUE ]] } |->
          parameter85
      ]
    IN
    FALSE)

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
