------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: Set({ field0: Seq(MODEL) });
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Int) => Set(Int));
*)
Op3(parameter2) ==
  { (Cardinality(({((LET (*
      @type: (() => Seq(Bool));
    *)
    LocalOp4 ==
      SubSeq((Append(<<
        (\A q5 \in label6 ::
          [{ [field1 |-> <<TRUE, 1, TRUE, "value1_OF_MODEL">>],
            [field1 |-> <<FALSE, 2, FALSE, "value2_OF_MODEL">>],
            [field1 |-> <<TRUE, 3, TRUE, "value3_OF_MODEL">>] }
            -> <<
              (CHOOSE bound7 \in label8 ::
                (CASE ~((label9 ::
                    [
                      (label10 ::
                        (Head((SubSeq([
                          <<
                            [
                              terminalArg11 \in
                                { [
                                    indexedArg12 \in
                                      {[ indexedArg13 \in {TRUE} |-> "1" ]} |->
                                      [field2 |-> {1}]
                                  ],
                                  [
                                    indexedArg14 \in
                                      {[ indexedArg15 \in {FALSE} |-> "2" ]} |->
                                      [field2 |-> {2}]
                                  ],
                                  [
                                    indexedArg16 \in
                                      {[ indexedArg17 \in {TRUE} |-> "3" ]} |->
                                      [field2 |-> {3}]
                                  ] } |->
                                <<<<<<TRUE>>>>>>
                            ], [field3 |-> "default_OF_MODEL",
                              field4 |-> <<TRUE, FALSE>>,
                              field5 |->
                                [
                                  terminalArg18 \in { "1", "2", "3" } |->
                                    parameter2
                                ]]
                          >>[
                            1
                          ][
                            (Head(<<
                              [
                                indexedArg19 \in
                                  {[ indexedArg20 \in {TRUE} |-> "1" ]} |->
                                  [field2 |-> {1}]
                              ], [
                                indexedArg21 \in
                                  {[ indexedArg22 \in {FALSE} |-> "2" ]} |->
                                  [field2 |-> {2}]
                              ], [
                                indexedArg23 \in
                                  {[ indexedArg24 \in {TRUE} |-> "3" ]} |->
                                  [field2 |-> {3}]
                              ]
                            >>))
                          ][
                            1
                          ] EXCEPT
                            ![1 * parameter2] = <<FALSE>>
                        ], (Len((label25 ::
                          [
                            terminalArg26 \in
                              { <<[field11 |-> {"value1_OF_MODEL"}]>>,
                                <<[field11 |-> {"value2_OF_MODEL"}]>> } |->
                              [field6 |-> <<TRUE>>,
                                field7 |-> "default_OF_MODEL",
                                field8 |-> FALSE,
                                field9 |-> parameter2,
                                field10 |-> 1]
                          ])[
                          (<<
                            [field11 |-> {"value1_OF_MODEL"}], [field11 |->
                                {"value2_OF_MODEL"}]
                          >>
                            \o <<
                              [field11 |-> {"value1_OF_MODEL"}], [field11 |->
                                  {"value2_OF_MODEL"}]
                            >>)
                        ][
                          "field6"
                        ])), parameter2))))) EXCEPT
                        ![1] =
                          IF \A q27 \in (CHOOSE bound28 \in [
                            arg29 \in { 1, 2, 3 } |->
                              { <<
                                  <<
                                    {<<
                                      [
                                        indexedArg30 \in {<<TRUE>>} |->
                                          [ indexedArg31 \in {1} |-> "1" ]
                                      ]
                                    >>}
                                  >>
                                >>,
                                <<
                                  <<
                                    {<<
                                      [
                                        indexedArg32 \in {<<FALSE>>} |->
                                          [ indexedArg33 \in {2} |-> "2" ]
                                      ]
                                    >>}
                                  >>
                                >>,
                                <<
                                  <<
                                    {<<
                                      [
                                        indexedArg34 \in {<<TRUE>>} |->
                                          [ indexedArg35 \in {3} |-> "3" ]
                                      ]
                                    >>}
                                  >>
                                >> }
                          ][
                            (Head(<<1, 2, 3>>))
                          ]:
                            Len(<<1, 2, 3>>)
                              <= (CASE FALSE -> parameter2 [] FALSE -> 1))[
                            1
                          ][
                            parameter2
                          ]:
                            (IF (CHOOSE bound36 \in { <<"value1_OF_MODEL">>,
                              <<"value2_OF_MODEL">> }:
                              FALSE)[
                              1
                            ]
                              \notin { [field12 |-> "default_OF_MODEL"][
                                  "field12"
                                ],
                                "model37_OF_MODEL",
                                "model38_OF_MODEL" }
                            THEN [
                              terminalArg39 \in
                                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } |->
                                {1}
                            ]
                            ELSE CASE CHOOSE bound40 \in { FALSE, FALSE, FALSE }:
                                CASE bound40 -> FALSE [] OTHER -> bound40
                                -> (IF FALSE
                                THEN [field13 |->
                                    [
                                      terminalArg41 \in
                                        { {"value1_OF_MODEL"},
                                          {"value2_OF_MODEL"} } |->
                                        {1}
                                    ]]
                                ELSE [field13 |->
                                    [
                                      terminalArg42 \in
                                        { {"value1_OF_MODEL"},
                                          {"value2_OF_MODEL"} } |->
                                        {1}
                                    ]])[
                                  "field13"
                                ]
                              [] (Append(<<TRUE, FALSE>>, FALSE))[
                                (parameter2 ^ 1)
                              ]
                                -> (CHOOSE bound43 \in { [
                                    indexedArg44 \in
                                      {[field14 |->
                                          [field15 |-> <<1, "1">>,
                                            field16 |-> {1}],
                                        field17 |->
                                          [field18 |-> TRUE,
                                            field19 |-> <<"1", "1">>],
                                        field20 |-> "1",
                                        field21 |-> 1]} |->
                                      [
                                        indexedArg45 \in {{"value1_OF_MODEL"}} |->
                                          {1}
                                      ]
                                  ],
                                  [
                                    indexedArg46 \in
                                      {[field14 |->
                                          [field15 |-> <<2, "2">>,
                                            field16 |-> {2}],
                                        field17 |->
                                          [field18 |-> FALSE,
                                            field19 |-> <<"2", "2">>],
                                        field20 |-> "2",
                                        field21 |-> 2]} |->
                                      [
                                        indexedArg47 \in {{"value2_OF_MODEL"}} |->
                                          {2}
                                      ]
                                  ],
                                  [
                                    indexedArg48 \in
                                      {[field14 |->
                                          [field15 |-> <<3, "3">>,
                                            field16 |-> {3}],
                                        field17 |->
                                          [field18 |-> TRUE,
                                            field19 |-> <<"3", "3">>],
                                        field20 |-> "3",
                                        field21 |-> 3]} |->
                                      [
                                        indexedArg49 \in {{"value3_OF_MODEL"}} |->
                                          {3}
                                      ]
                                  ] }:
                                  FALSE)[
                                  [field22 |->
                                      [field14 |->
                                          [field15 |-> <<parameter2, "">>,
                                            field16 |-> { 1, 2, 3 }],
                                        field17 |->
                                          [field18 |-> FALSE,
                                            field19 |-> <<"", "">>],
                                        field20 |-> "",
                                        field21 |-> 1]][
                                    "field22"
                                  ]
                                ]
                              [] Tail(<<1, 2, 3>>) /= <<parameter2>>
                                -> <<>>[
                                  (CASE FALSE -> 1 [] FALSE -> parameter2)
                                ]
                              [] DOMAIN ([
                                terminalArg50 \in
                                  { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                  <<<<{"value1_OF_MODEL"}, 1>>>>
                              ])
                                \subseteq (LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp51 == ""
                                IN
                                LET (*
                                  @type: (() => { field23: Seq({ field24: Bool, field25: Str }) });
                                *)
                                LocalOp52 ==
                                  [field23 |->
                                      <<
                                        [field24 |-> TRUE, field25 |-> "1"], [field24 |->
                                            FALSE,
                                          field25 |-> "2"], [field24 |-> TRUE,
                                          field25 |-> "3"]
                                      >>]
                                IN
                                LET (*
                                  @type: (() => <<Bool>>);
                                *)
                                LocalOp53 == <<FALSE>>
                                IN
                                { "value1_OF_MODEL", "value2_OF_MODEL" })
                                -> [
                                  arg54 \in
                                    IF FALSE
                                    THEN { {"value1_OF_MODEL"},
                                      {"value2_OF_MODEL"} }
                                    ELSE { {"value1_OF_MODEL"},
                                      {"value2_OF_MODEL"} } |->
                                    {1}
                                ])
                              \in [(CHOOSE bound55 \in { [field26 |->
                                    {{"value1_OF_MODEL"}}],
                                [field26 |-> {{"value1_OF_MODEL"}}],
                                [field26 |-> {{"value1_OF_MODEL"}}] }:
                                { [field27 |-> "value1_OF_MODEL"],
                                  [field27 |-> "value2_OF_MODEL"] }
                                  \notin { {[field27 |-> "value1_OF_MODEL"]},
                                    {[field27 |-> "value2_OF_MODEL"]} })[
                                "field26"
                              ]
                                -> { {(Head(<<1>>))},
                                  {(parameter2 ^ 1)},
                                  {(parameter2 \div 1)} }]
                          THEN ~FALSE
                          ELSE (CHOOSE bound56 \in (IF (FALSE => FALSE)
                          THEN <<{ 1, 2, 3 }, "">>
                          ELSE <<<<<<{ 1, 2, 3 }, "">>>>>>[1][1])[
                            1
                          ]:
                            IF TRUE
                            THEN (CHOOSE bound57 \in <<
                              {<<TRUE, "value1_OF_MODEL">>}, {<<
                                FALSE, "value2_OF_MODEL"
                              >>}
                            >>[
                              bound56
                            ]:
                              IsFiniteSet({ [field28 |-> "1",
                                  field29 |-> TRUE,
                                  field30 |-> "value1_OF_MODEL",
                                  field31 |-> <<<<1>>>>,
                                  field32 |-> <<{TRUE}>>],
                                [field28 |-> "2",
                                  field29 |-> FALSE,
                                  field30 |-> "value2_OF_MODEL",
                                  field31 |-> <<<<2>>>>,
                                  field32 |-> <<{FALSE}>>],
                                [field28 |-> "3",
                                  field29 |-> TRUE,
                                  field30 |-> "value3_OF_MODEL",
                                  field31 |-> <<<<3>>>>,
                                  field32 |-> <<{TRUE}>>] }))[
                              1
                            ]
                            ELSE (FALSE <=> FALSE)
                              <=> [
                                terminalArg58 \in { TRUE, FALSE } |->
                                  FALSE
                              ][
                                FALSE
                              ]
                              => [
                                [field33 |-> FALSE] EXCEPT
                                  !["field33"] = FALSE
                              ][
                                "field33"
                              ])
                            < parameter2
                    ])[
                    1
                  ])
                    -> <<
                      { <<<<<<{[ indexedArg59 \in {<<1>>} |-> 1 ]}>>>>>>,
                        <<<<<<{[ indexedArg60 \in {<<1>>} |-> 1 ]}>>>>>>,
                        <<<<<<{[ indexedArg61 \in {<<1>>} |-> 1 ]}>>>>>> }
                    >>)[
                  1
                ]:
                FALSE)[
                1
              ][
                1
              ][
                1
              ]
            >>[
              1
            ]]:
          FALSE), FALSE, FALSE
      >>, FALSE)), parameter2, 1)
    IN
    SubSeq((LET (*@type: (() => Seq(Bool)); *) LocalOp62 == <<TRUE, FALSE>> IN
    <<TRUE, FALSE>>), parameter2, 1)))}
      \union { <<TRUE>>, <<FALSE>> }))),
    parameter2,
    1,
    parameter2,
    1,
    parameter2 }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (Tail((IF (CASE IF <<1>>[1]
          - (label151 ::
            (IF CHOOSE bound152 \in {(label153 ::
              ((CASE TRUE
                  -> CASE LET (*
                      @type: ((((Seq(Bool) -> Bool) -> (<<MODEL, MODEL>> -> Set(MODEL))), Seq(Set((Bool -> Str)))) => Bool);
                    *)
                    LocalOp156(parameter154, parameter155) ==
                      Head((CASE (IsFiniteSet({ (IF FALSE
                            /= (<<
                              1, [
                                terminalArg157 \in { TRUE, FALSE } |->
                                  [ terminalArg158 \in { TRUE, FALSE } |-> 1 ]
                              ], "", "default_OF_MODEL"
                            >>
                              \notin UNION ({ ({ 1, 2, 3 }
                                  \X { [
                                      indexedArg159 \in {TRUE} |->
                                        [ indexedArg160 \in {TRUE} |-> 1 ]
                                    ],
                                    [
                                      indexedArg161 \in {FALSE} |->
                                        [ indexedArg162 \in {FALSE} |-> 2 ]
                                    ],
                                    [
                                      indexedArg163 \in {TRUE} |->
                                        [ indexedArg164 \in {TRUE} |-> 3 ]
                                    ] }
                                  \X { "1", "2", "3" }
                                  \X { "value1_OF_MODEL", "value2_OF_MODEL" }),
                                ({ <<
                                    1, [
                                      indexedArg165 \in {TRUE} |->
                                        [ indexedArg166 \in {TRUE} |-> 1 ]
                                    ], "1", "value1_OF_MODEL"
                                  >>,
                                  <<
                                    2, [
                                      indexedArg167 \in {FALSE} |->
                                        [ indexedArg168 \in {FALSE} |-> 2 ]
                                    ], "2", "value2_OF_MODEL"
                                  >>,
                                  <<
                                    3, [
                                      indexedArg169 \in {TRUE} |->
                                        [ indexedArg170 \in {TRUE} |-> 3 ]
                                    ], "3", "value3_OF_MODEL"
                                  >> }
                                  \union { <<
                                      1, [
                                        indexedArg171 \in {TRUE} |->
                                          [ indexedArg172 \in {TRUE} |-> 1 ]
                                      ], "1", "value1_OF_MODEL"
                                    >>,
                                    <<
                                      2, [
                                        indexedArg173 \in {FALSE} |->
                                          [ indexedArg174 \in {FALSE} |-> 2 ]
                                      ], "2", "value2_OF_MODEL"
                                    >>,
                                    <<
                                      3, [
                                        indexedArg175 \in {TRUE} |->
                                          [ indexedArg176 \in {TRUE} |-> 3 ]
                                      ], "3", "value3_OF_MODEL"
                                    >> }) }))
                          THEN (label177 ::
                            (Head((label178 ::
                              (LET (*
                                @type: (() => Seq({ field79: Str, field80: (Bool -> <<Int, Bool, MODEL, Bool, MODEL, Int>>) }));
                              *)
                              LocalOp179 ==
                                <<
                                  [field79 |-> "1",
                                    field80 |->
                                      [
                                        indexedArg180 \in {TRUE} |->
                                          <<
                                            1, TRUE, "value1_OF_MODEL", TRUE, "value1_OF_MODEL",
                                            1
                                          >>
                                      ]], [field79 |-> "2",
                                    field80 |->
                                      [
                                        indexedArg181 \in {FALSE} |->
                                          <<
                                            2, FALSE, "value2_OF_MODEL", FALSE, "value2_OF_MODEL",
                                            2
                                          >>
                                      ]], [field79 |-> "3",
                                    field80 |->
                                      [
                                        indexedArg182 \in {TRUE} |->
                                          <<
                                            3, TRUE, "value3_OF_MODEL", TRUE, "value3_OF_MODEL",
                                            3
                                          >>
                                      ]]
                                >>
                              IN
                              LET (*
                                @type: ((Int, MODEL, Str) => Seq({ field79: Str, field80: (Bool -> <<Int, Bool, MODEL, Bool, MODEL, Int>>) }));
                              *)
                              LocalOp186(parameter183, parameter184, parameter185) ==
                                <<
                                  [field79 |-> "1",
                                    field80 |->
                                      [
                                        indexedArg187 \in {TRUE} |->
                                          <<
                                            1, TRUE, "value1_OF_MODEL", TRUE, "value1_OF_MODEL",
                                            1
                                          >>
                                      ]], [field79 |-> "2",
                                    field80 |->
                                      [
                                        indexedArg188 \in {FALSE} |->
                                          <<
                                            2, FALSE, "value2_OF_MODEL", FALSE, "value2_OF_MODEL",
                                            2
                                          >>
                                      ]], [field79 |-> "3",
                                    field80 |->
                                      [
                                        indexedArg189 \in {TRUE} |->
                                          <<
                                            3, TRUE, "value3_OF_MODEL", TRUE, "value3_OF_MODEL",
                                            3
                                          >>
                                      ]]
                                >>
                              IN
                              LET (*
                                @type: (() => Seq({ field79: Str, field80: (Bool -> <<Int, Bool, MODEL, Bool, MODEL, Int>>) }));
                              *)
                              LocalOp190 ==
                                <<
                                  [field79 |-> "1",
                                    field80 |->
                                      [
                                        indexedArg191 \in {TRUE} |->
                                          <<
                                            1, TRUE, "value1_OF_MODEL", TRUE, "value1_OF_MODEL",
                                            1
                                          >>
                                      ]], [field79 |-> "2",
                                    field80 |->
                                      [
                                        indexedArg192 \in {FALSE} |->
                                          <<
                                            2, FALSE, "value2_OF_MODEL", FALSE, "value2_OF_MODEL",
                                            2
                                          >>
                                      ]], [field79 |-> "3",
                                    field80 |->
                                      [
                                        indexedArg193 \in {TRUE} |->
                                          <<
                                            3, TRUE, "value3_OF_MODEL", TRUE, "value3_OF_MODEL",
                                            3
                                          >>
                                      ]]
                                >>
                              IN
                              LET (*
                                @type: (() => Bool);
                              *)
                              LocalOp194 == FALSE
                              IN
                              LET (*
                                @type: (({ field81: MODEL }, Int) => Seq({ field79: Str, field80: (Bool -> <<Int, Bool, MODEL, Bool, MODEL, Int>>) }));
                              *)
                              LocalOp197(parameter195, parameter196) ==
                                <<
                                  [field79 |-> "1",
                                    field80 |->
                                      [
                                        indexedArg198 \in {TRUE} |->
                                          <<
                                            1, TRUE, "value1_OF_MODEL", TRUE, "value1_OF_MODEL",
                                            1
                                          >>
                                      ]], [field79 |-> "2",
                                    field80 |->
                                      [
                                        indexedArg199 \in {FALSE} |->
                                          <<
                                            2, FALSE, "value2_OF_MODEL", FALSE, "value2_OF_MODEL",
                                            2
                                          >>
                                      ]], [field79 |-> "3",
                                    field80 |->
                                      [
                                        indexedArg200 \in {TRUE} |->
                                          <<
                                            3, TRUE, "value3_OF_MODEL", TRUE, "value3_OF_MODEL",
                                            3
                                          >>
                                      ]]
                                >>
                              IN
                              LET (*@type: (() => Str); *) LocalOp201 == "" IN
                              <<
                                [field79 |-> "1",
                                  field80 |->
                                    [
                                      indexedArg202 \in {TRUE} |->
                                        <<
                                          1, TRUE, "value1_OF_MODEL", TRUE, "value1_OF_MODEL",
                                          1
                                        >>
                                    ]], [field79 |-> "2",
                                  field80 |->
                                    [
                                      indexedArg203 \in {FALSE} |->
                                        <<
                                          2, FALSE, "value2_OF_MODEL", FALSE, "value2_OF_MODEL",
                                          2
                                        >>
                                    ]], [field79 |-> "3",
                                  field80 |->
                                    [
                                      indexedArg204 \in {TRUE} |->
                                        <<
                                          3, TRUE, "value3_OF_MODEL", TRUE, "value3_OF_MODEL",
                                          3
                                        >>
                                    ]]
                              >>)))))[
                            "field79"
                          ]
                          ELSE IF (CHOOSE bound205 \in {}:
                            IF FALSE THEN FALSE ELSE FALSE)[
                            1
                          ]
                            <=> FALSE
                              /\ Head(<<<<TRUE>>, <<FALSE>>>>[1])
                              /\ [field85 |->
                                  [
                                    terminalArg206 \in { <<TRUE>>, <<FALSE>> } |->
                                      FALSE
                                  ],
                                field86 |-> FALSE][
                                "field85"
                              ][
                                [field87 |-> <<TRUE, FALSE>>]["field87"]
                              ]
                          THEN (CASE LET (*
                              @type: ((Str) => Seq(Bool));
                            *)
                            LocalOp208(parameter207) ==
                              [
                                terminalArg209 \in
                                  { [field89 |-> "value1_OF_MODEL"],
                                    [field89 |-> "value2_OF_MODEL"] } |->
                                  <<TRUE, FALSE>>
                              ][
                                [field89 |-> "default_OF_MODEL"]
                              ]
                            IN
                            \E q210 \in { <<<<"value1_OF_MODEL">>, TRUE>>,
                              <<<<"value2_OF_MODEL">>, FALSE>> }:
                              FALSE
                              -> LET (*
                                @type: (() => { field88: Str });
                              *)
                              LocalOp211 == label212 :: [field88 |-> ""]
                              IN
                              LET (*
                                @type: (() => { field88: Str });
                              *)
                              LocalOp213 ==
                                CHOOSE bound214 \in { [field88 |-> "1"],
                                  [field88 |-> "2"],
                                  [field88 |-> "3"] }:
                                  FALSE
                              IN
                              LET (*@type: (() => Int); *) LocalOp215 == 1 IN
                              LET (*
                                @type: ((((Set(Seq(MODEL)), Str, Seq(Int), Seq(<<Bool>>), { field90: Str }) => <<{ field91: Bool, field92: MODEL }, Seq(Str)>>)) => { field88: Str });
                              *)
                              LocalOp217(parameter216(_, _, _, _, _)) ==
                                [field88 |-> ""]
                              IN
                              LET (*@type: (() => Str); *) LocalOp218 == "" IN
                              LET (*
                                @type: (() => { field88: Str });
                              *)
                              LocalOp219 == [field88 |-> ""]
                              IN
                              [field88 |-> ""]
                            [] Len(<<"value1_OF_MODEL", "value2_OF_MODEL">>)
                              > 1 - 1
                              -> [field93 |-> [field88 |-> ""]]["field93"]
                            [] 1 <= 1 <=> 1 >= 1 -> [field88 |-> ""]
                            [] OTHER
                              -> <<
                                [field88 |-> "1"], [field88 |-> "2"], [field88 |->
                                    "3"]
                              >>[
                                (1 * 1)
                              ])[
                            "field88"
                          ]
                          ELSE LET (*@type: (() => Str); *) LocalOp220 == "" IN
                          ""),
                          (IF CHOOSE bound221 \in {(((FALSE => FALSE) \/ 1 >= 1)
                            /\ (label222 :: 1) < (IF FALSE THEN 1 ELSE 1))}:
                            ~(CHOOSE bound223 \in BOOLEAN:
                              <<[field94 |-> bound223]>>[1]["field94"])
                          THEN (CHOOSE bound224 \in (CASE FALSE
                              -> [
                                terminalArg225 \in { 1, 2, 3 } |->
                                  [field95 |->
                                      { [ indexedArg226 \in {TRUE} |-> "1" ],
                                        [ indexedArg227 \in {FALSE} |-> "2" ],
                                        [ indexedArg228 \in {TRUE} |-> "3" ] },
                                    field96 |-> 1]
                              ])[
                            (CASE FALSE -> 1)
                          ][
                            "field95"
                          ]:
                            FALSE)[
                            (label229 ::
                              <<
                                [field99 |->
                                    [field97 |-> "value1_OF_MODEL",
                                      field98 |-> "value1_OF_MODEL"],
                                  field100 |-> 1,
                                  field101 |-> TRUE], [field99 |->
                                    [field97 |-> "value2_OF_MODEL",
                                      field98 |-> "value2_OF_MODEL"],
                                  field100 |-> 2,
                                  field101 |-> FALSE], [field99 |->
                                    [field97 |-> "value3_OF_MODEL",
                                      field98 |-> "value3_OF_MODEL"],
                                  field100 |-> 3,
                                  field101 |-> TRUE]
                              >>[
                                (label230 :: 1)
                              ][
                                "field101"
                              ])
                          ]
                          ELSE (SubSeq((Tail(((LET (*
                            @type: ((Seq({ field102: Seq(MODEL) }), ((MODEL -> Int) -> { field103: Seq(MODEL), field104: Bool })) => Seq(Seq(Str)));
                          *)
                          LocalOp233(parameter231, parameter232) ==
                            <<<<"1">>, <<"2">>, <<"3">>>>
                          IN
                          Head((LET (*
                            @type: ((MODEL) => Seq(Seq(Str)));
                          *)
                          LocalOp235(parameter234) ==
                            <<<<"1">>, <<"2">>, <<"3">>>>
                          IN
                          <<<<"1">>, <<"2">>, <<"3">>>>)))))), ((Head(<<
                            1, 2, 3
                          >>)
                            % (1 % 1))
                            + (CHOOSE bound236 \in Head(<<{1}, {2}, {3}>>):
                              FALSE)), <<
                            <<"value1_OF_MODEL", "value2_OF_MODEL">>, <<
                              <<1>>, <<2>>, <<3>>
                            >>
                          >>[
                            2
                          ][
                            (1 \div 1)
                          ][
                            1
                          ]))[
                            ([field105 |->
                                <<<<<<1, "1">>, <<2, "2">>, <<3, "3">>>>, 1>>,
                              field106 |-> "default_OF_MODEL",
                              field107 |-> <<{1}, {2}, {3}>>][
                              "field105"
                            ][
                              2
                            ]
                              + 1)
                          ]),
                          "",
                          "" })
                          => FALSE)
                          /= FALSE
                          -> <<TRUE, FALSE>>
                        [] FALSE -> <<TRUE, FALSE>>))
                    IN
                    LET (*
                      @type: ((((<<Set(MODEL), Set(Int)>>, Str, (MODEL -> Seq(Str)), Bool) => <<(Bool -> Bool)>>), Seq(Seq(Bool))) => Seq(Seq(Set(Str))));
                    *)
                    LocalOp239(parameter237(_, _, _, _), parameter238) ==
                      <<<<{"1"}>>, <<{"2"}>>, <<{"3"}>>>>
                    IN
                    LET (*
                      @type: (() => MODEL);
                    *)
                    LocalOp240 == "default_OF_MODEL"
                    IN
                    FALSE
                      -> 1
                [] OTHER -> 1)
                = 1))}:
              bound152
            THEN <<<<1>>, <<2>>, <<3>>>>
            ELSE <<<<1>>, <<2>>, <<3>>>>)[
              1
            ][
              1
            ])
          <= 1
        THEN FALSE
        ELSE FALSE
          -> 1
        [] FALSE -> 1
        [] FALSE -> 1
        [] FALSE -> 1
        [] OTHER -> 1)
        <= 1
      THEN <<[field78 |-> {1}], [field78 |-> {2}], [field78 |-> {3}]>>
      ELSE <<[field78 |-> {1}], [field78 |-> {2}], [field78 |-> {3}]>>)))[
        1
      ][
        "field78"
      ]
    /\ var1
      \in { {[field0 |-> <<"value1_OF_MODEL">>]},
        {[field0 |-> <<"value2_OF_MODEL">>]} }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' = 1 % var0
        /\ UNCHANGED var1
        /\ step' = step + 1
        /\ TRUE
        /\ TRUE
        /\ FALSE)
      \/ (step < 5
        /\ FALSE
        /\ FALSE
        /\ FALSE
        /\ (IF \A q241 \in { 2,
          var0,
          var0,
          ((CHOOSE bound242 \in {(Head(<<>>[(var0 - var0)][
            (CASE Len((SubSeq(((IF var0 < var0 + var0
              THEN <<
                <<
                  [field108 |-> "value1_OF_MODEL",
                    field109 |-> "1",
                    field110 |->
                      [field111 |-> "value1_OF_MODEL", field112 |-> "1"],
                    field113 |-> "1"]
                >>, <<
                  [field108 |-> "value2_OF_MODEL",
                    field109 |-> "2",
                    field110 |->
                      [field111 |-> "value2_OF_MODEL", field112 |-> "2"],
                    field113 |-> "2"]
                >>, <<
                  [field108 |-> "value3_OF_MODEL",
                    field109 |-> "3",
                    field110 |->
                      [field111 |-> "value3_OF_MODEL", field112 |-> "3"],
                    field113 |-> "3"]
                >>
              >>
              ELSE <<>>)
                \o (LET (*
                  @type: ((Seq(Seq(Set(Bool)))) => Bool);
                *)
                LocalOp244(parameter243) ==
                  \E q245 \in { <<<<{1}>>, <<{2}>>>>[
                      <<>>[
                        (Len((label246 ::
                          <<"value1_OF_MODEL", "value2_OF_MODEL">>))
                          % [
                            [
                              [
                                [
                                  terminalArg277 \in
                                    { {<<<<"1">>>>}, {<<<<"2">>>>} } |->
                                    var0
                                ] EXCEPT
                                  ![(IF FALSE
                                  THEN [field114 |->
                                      { <<<<"1">>>>, <<<<"2">>>> }]
                                  ELSE [field114 |->
                                      { (CASE (\E q247 \in {(CASE <<
                                              "value1_OF_MODEL"
                                            >>
                                              \notin {<<"value1_OF_MODEL">>}
                                              -> FALSE \in {TRUE}
                                            [] OTHER
                                              -> <<FALSE, "", "">>
                                                = <<FALSE, "", "">>)}:
                                            \A q248 \in LET (*
                                              @type: (() => Set(MODEL));
                                            *)
                                            LocalOp249 == {"default_OF_MODEL"}
                                            IN
                                            LET (*
                                              @type: ((<<{ field115: Seq(Str) }, <<<<Bool>>, Bool>>, Str, Bool, Bool>>) => Seq({ field116: Seq(Str) }));
                                            *)
                                            LocalOp251(parameter250) ==
                                              <<[field116 |-> <<"1">>]>>
                                            IN
                                            {"default_OF_MODEL"}:
                                              q247)
                                            => [
                                              (LET (*
                                                @type: ((Str) => Seq({ field118: Bool }));
                                              *)
                                              LocalOp253(parameter252) ==
                                                <<[field118 |-> TRUE]>>
                                              IN
                                              [field117 |-> var0]) EXCEPT
                                                !["field117"] = 1 % var0
                                            ][
                                              "field117"
                                            ]
                                              > (LET (*
                                                @type: (() => Int);
                                              *)
                                              LocalOp254 ==
                                                Cardinality(<<"", 1, {1}>>[3])
                                              IN
                                              (-var0)
                                                \div <<
                                                  [field119 |->
                                                      [field120 |-> "",
                                                        field121 |-> 1,
                                                        field122 |-> var0,
                                                        field123 |->
                                                          "default_OF_MODEL"]], [
                                                    terminalArg255 \in {{"1"}} |->
                                                      FALSE
                                                  ], [field124 |-> {1},
                                                    field125 |-> "",
                                                    field126 |->
                                                      [
                                                        terminalArg256 \in
                                                          {TRUE} |->
                                                          "default_OF_MODEL"
                                                      ],
                                                    field127 |-> 1,
                                                    field128 |->
                                                      [field129 |->
                                                          "default_OF_MODEL"]], var0,
                                                  <<1>>
                                                >>[
                                                  4
                                                ])
                                            -> IF (CASE [field130 |-> FALSE,
                                                field131 |-> ""]
                                                = [field130 |-> FALSE,
                                                  field131 |-> ""]
                                                -> ""
                                              [] <<TRUE>>[var0] -> Head(<<"1">>)
                                              [] 1 > var0 -> ""
                                              [] TRUE -> <<"1">>[1]
                                              [] var0 <= 1 -> "")
                                              \in (label257 ::
                                                (CASE FALSE -> {"1"}
                                                  [] OTHER -> {"1"}))
                                              => (CHOOSE bound258 \in IF FALSE
                                              THEN {<<TRUE>>}
                                              ELSE {<<TRUE>>}:
                                                label259(bound258) :: FALSE)[
                                                (Len(<<
                                                  <<
                                                    [
                                                      indexedArg260 \in
                                                        {[field132 |->
                                                            "value1_OF_MODEL",
                                                          field133 |-> TRUE,
                                                          field134 |->
                                                            [
                                                              indexedArg261 \in
                                                                {"1"} |->
                                                                TRUE
                                                            ]]} |->
                                                        "1"
                                                    ]
                                                  >>
                                                >>[
                                                  1
                                                ]))
                                              ]
                                            THEN <<<<"1">>>> \o <<>>
                                            ELSE <<>>),
                                        (LET (*
                                          @type: (() => Set(Bool));
                                        *)
                                        LocalOp262 ==
                                          {(\E q263 \in {""}:
                                            IsFiniteSet({(Head(<<
                                              {"value1_OF_MODEL"}
                                            >>))}))}
                                        IN
                                        LET (*
                                          @type: ((Seq(({ field135: MODEL } -> { field136: Bool, field137: Int, field138: Int, field139: Int })), <<Seq(Str), Str, Str>>) => Seq(Seq(Str)));
                                        *)
                                        LocalOp266(parameter264, parameter265) ==
                                          [
                                            [
                                              terminalArg267 \in {<<TRUE>>} |->
                                                [
                                                  terminalArg268 \in {1} |->
                                                    [
                                                      terminalArg269 \in {TRUE} |->
                                                        <<<<"1">>>>
                                                    ]
                                                ]
                                            ][
                                              <<TRUE>>
                                            ] EXCEPT
                                              ![CASE FALSE -> var0 [] OTHER -> 1] =
                                                <<
                                                  var0, "default_OF_MODEL", FALSE,
                                                  [
                                                    terminalArg270 \in {TRUE} |->
                                                      <<<<"1">>>>
                                                  ], FALSE
                                                >>[
                                                  4
                                                ]
                                          ][
                                            var0
                                          ][
                                            (CHOOSE bound271 \in {([field140 |->
                                                "default_OF_MODEL",
                                              field141 |-> {<<TRUE>>},
                                              field142 |->
                                                [field143 |-> "default_OF_MODEL"],
                                              field144 |->
                                                <<
                                                  <<"default_OF_MODEL", FALSE>>
                                                >>]
                                              /= [field140 |->
                                                  "default_OF_MODEL",
                                                field141 |-> {<<TRUE>>},
                                                field142 |->
                                                  [field143 |->
                                                      "default_OF_MODEL"],
                                                field144 |->
                                                  <<
                                                    <<
                                                      "default_OF_MODEL", FALSE
                                                    >>
                                                  >>])}:
                                              LET (*
                                                @type: (() => Int);
                                              *)
                                              LocalOp272 == 1 \div var0
                                              IN
                                              \E q273 \in {{{1}}}: FALSE)
                                          ]
                                            \o <<<<"1">>>>
                                        IN
                                        LET (*
                                          @type: (() => Str);
                                        *)
                                        LocalOp274 ==
                                          label275 ::
                                            (IF IF [
                                              terminalArg276 \in {"1"} |->
                                                FALSE
                                            ][
                                              ""
                                            ]
                                              => FALSE
                                            THEN FALSE
                                            ELSE FALSE
                                            THEN ""
                                            ELSE "")
                                        IN
                                        <<<<"1">>>>) }])[
                                    "field114"
                                  ]] =
                                    1
                              ] EXCEPT
                                ![{ <<<<"1">>>>, <<<<"2">>>> }] = var0
                            ] EXCEPT
                              ![{ <<<<"1">>>>, <<<<"2">>>> }] = 1
                          ][
                            { <<<<"1">>>>, <<<<"2">>>> }
                          ])
                      ]
                    ][
                      1
                    ],
                    { 1, 2 },
                    { 1, 2 },
                    { 1, 2 } }:
                    FALSE
                IN
                <<
                  <<
                    [field108 |-> "value1_OF_MODEL",
                      field109 |-> "1",
                      field110 |->
                        [field111 |-> "value1_OF_MODEL", field112 |-> "1"],
                      field113 |-> "1"]
                  >>, <<
                    [field108 |-> "value2_OF_MODEL",
                      field109 |-> "2",
                      field110 |->
                        [field111 |-> "value2_OF_MODEL", field112 |-> "2"],
                      field113 |-> "2"]
                  >>, <<
                    [field108 |-> "value3_OF_MODEL",
                      field109 |-> "3",
                      field110 |->
                        [field111 |-> "value3_OF_MODEL", field112 |-> "3"],
                      field113 |-> "3"]
                  >>
                >>)), 1, var0)))
                >= 1
                -> var0
              [] FALSE -> 1
              [] FALSE -> var0
              [] FALSE -> 1
              [] OTHER -> var0)
          ]))}:
            FALSE)
            ^ 1),
          var0,
          1,
          var0 }:
          FALSE
        THEN var0' = 1 /\ UNCHANGED var1
        ELSE var0' = var0
          /\ var1'
            \in { {[field0 |-> <<"value1_OF_MODEL">>]},
              {[field0 |-> <<"value2_OF_MODEL">>]} })
        /\ step' = step + 1
        /\ FALSE
        /\ FALSE))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  LET (*
    @type: (() => Set(MODEL));
  *)
  LocalOp63 ==
    UNION ({
      filtered64 \in
        (LET (*
          @type: ((<<{ field34: { field35: Int } }, Bool, Int, ((Bool -> Bool) -> Bool)>>, Str, Set(Set(<<Str, Str, Str>>))) => Set(Set(MODEL)));
        *)
        LocalOp68(parameter65, parameter66, parameter67) ==
          (CASE (Head((Tail((CHOOSE bound69 \in UNION (CASE (Head((CHOOSE bound70 \in
              Head(<<
                {<<<<<<<<TRUE, "value1_OF_MODEL">>>>>>>>}, {<<
                  <<<<<<FALSE, "value2_OF_MODEL">>>>>>
                >>}
              >>):
                (CASE label71(bound70) ::
                    ([
                        [
                          terminalArg72 \in
                            { [ indexedArg73 \in {TRUE} |-> TRUE ],
                              [ indexedArg74 \in {FALSE} |-> FALSE ] } |->
                            FALSE
                        ] EXCEPT
                          ![CASE (SubSeq([
                              (Append(<<
                                <<
                                  [field34 |-> [field35 |-> 1]], TRUE, 1, [
                                    indexedArg75 \in
                                      {[ indexedArg76 \in {TRUE} |-> TRUE ]} |->
                                      TRUE
                                  ]
                                >>, <<
                                  [field34 |-> [field35 |-> 2]], FALSE, 2, [
                                    indexedArg77 \in
                                      {[ indexedArg78 \in {FALSE} |-> FALSE ]} |->
                                      FALSE
                                  ]
                                >>, <<
                                  [field34 |-> [field35 |-> 3]], TRUE, 3, [
                                    indexedArg79 \in
                                      {[ indexedArg80 \in {TRUE} |-> TRUE ]} |->
                                      TRUE
                                  ]
                                >>
                              >>, parameter65)) EXCEPT
                                ![1 % var0] =
                                  CHOOSE bound81 \in { <<
                                      [field34 |-> [field35 |-> 1]], TRUE, 1, [
                                        indexedArg82 \in
                                          {[ indexedArg83 \in {TRUE} |-> TRUE ]} |->
                                          TRUE
                                      ]
                                    >>,
                                    <<
                                      [field34 |-> [field35 |-> 2]], FALSE, 2, [
                                        indexedArg84 \in
                                          {[
                                            indexedArg85 \in {FALSE} |->
                                              FALSE
                                          ]} |->
                                          FALSE
                                      ]
                                    >>,
                                    <<
                                      [field34 |-> [field35 |-> 3]], TRUE, 3, [
                                        indexedArg86 \in
                                          {[ indexedArg87 \in {TRUE} |-> TRUE ]} |->
                                          TRUE
                                      ]
                                    >> }:
                                    FALSE
                            ], (CHOOSE bound88 \in { <<1>>, <<2>>, <<3>> }:
                              FALSE)[
                              (step * 1)
                            ], step))[
                              step
                            ][
                              3
                            ]
                              <= var0
                              -> (Head(<<
                                <<[ indexedArg89 \in {TRUE} |-> TRUE ]>>, <<
                                  [ indexedArg90 \in {FALSE} |-> FALSE ]
                                >>
                              >>))[
                                (Head((Append((IF label91 :: FALSE
                                THEN [field54 |-> <<1, 2, 3>>]
                                ELSE <<
                                  [field54 |-> <<1>>], [field54 |-> <<2>>], [field54 |->
                                      <<3>>]
                                >>[
                                  var0
                                ])[
                                  "field54"
                                ], (CHOOSE bound92 \in (SubSeq(<<{1}, {2}, {3}>>,
                                step, 1))[
                                  (CASE FALSE -> var0
                                    [] FALSE -> step
                                    [] FALSE -> 1
                                    [] OTHER -> var0)
                                ]:
                                  var0 < bound92 ^ var0)))))
                              ]
                            [] label93 ::
                              (LET (*
                                @type: (() => Bool);
                              *)
                              LocalOp94 ==
                                {<<
                                  [
                                    terminalArg95 \in
                                      { [ indexedArg96 \in {TRUE} |-> TRUE ],
                                        [ indexedArg97 \in {FALSE} |-> FALSE ] } |->
                                      <<1, 2, 3>>
                                  ], [field55 |-> <<TRUE, FALSE>>], { [field56 |->
                                        "value1_OF_MODEL"],
                                    [field56 |-> "value2_OF_MODEL"] }, parameter66
                                >>[
                                  2
                                ]}
                                  \subseteq (label98 ::
                                    {
                                      filtered99 \in
                                        (CASE FALSE
                                            -> { [field55 |-> <<TRUE>>],
                                              [field55 |-> <<FALSE>>] }
                                          [] FALSE
                                            -> { [field55 |-> <<TRUE>>],
                                              [field55 |-> <<FALSE>>] }
                                          [] FALSE
                                            -> { [field55 |-> <<TRUE>>],
                                              [field55 |-> <<FALSE>>] }
                                          [] FALSE
                                            -> { [field55 |-> <<TRUE>>],
                                              [field55 |-> <<FALSE>>] }
                                          [] OTHER
                                            -> { [field55 |-> <<TRUE>>],
                                              [field55 |-> <<FALSE>>] }):
                                        var0 <= step
                                    })
                              IN
                              \E q100 \in {(IF FALSE
                              THEN [
                                terminalArg101 \in
                                  { <<{<<1>>}>>, <<{<<2>>}>>, <<{<<3>>}>> } |->
                                  [field57 |-> [field58 |-> FALSE],
                                    field59 |->
                                      <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                    field60 |-> "default_OF_MODEL",
                                    field61 |-> 1,
                                    field62 |-> { <<TRUE>>, <<FALSE>> },
                                    field63 |-> FALSE,
                                    field64 |->
                                      <<
                                        [ indexedArg102 \in {1} |-> "1" ], [
                                          indexedArg103 \in {2} |->
                                            "2"
                                        ], [ indexedArg104 \in {3} |-> "3" ]
                                      >>,
                                    field65 |-> "default_OF_MODEL"]
                              ]
                              ELSE [
                                terminalArg105 \in
                                  { <<{<<1>>}>>, <<{<<2>>}>>, <<{<<3>>}>> } |->
                                  [field57 |-> [field58 |-> FALSE],
                                    field59 |->
                                      <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                    field60 |-> "default_OF_MODEL",
                                    field61 |-> var0,
                                    field62 |-> { <<TRUE>>, <<FALSE>> },
                                    field63 |-> FALSE,
                                    field64 |->
                                      <<
                                        [ indexedArg106 \in {1} |-> "1" ], [
                                          indexedArg107 \in {2} |->
                                            "2"
                                        ], [ indexedArg108 \in {3} |-> "3" ]
                                      >>,
                                    field65 |-> "default_OF_MODEL"]
                              ])[
                                <<<<{<<1>>}, {<<2>>}, {<<3>>}>>>>[1]
                              ]}:
                                (CHOOSE bound109 \in label110(q100) ::
                                  { 1, 2, 3 }:
                                  LocalOp94)
                                  >= var0)
                              -> [
                                terminalArg111 \in { TRUE, FALSE } |->
                                  FALSE
                              ]
                            [] CASE parameter65[2] -> parameter66 /= parameter66
                              [] (IF var0
                                <= (IF <<TRUE, FALSE>>[step]
                                THEN Len(<<"1", "2", "3">>)
                                ELSE CHOOSE bound112 \in { 1, 2, 3 }: FALSE)
                              THEN IsFiniteSet([field70 |->
                                  [field67 |-> "default_OF_MODEL",
                                    field68 |-> <<"", parameter66, "">>,
                                    field69 |-> FALSE],
                                field71 |->
                                  [field66 |->
                                      { [
                                          indexedArg113 \in
                                            {<<{"value1_OF_MODEL"}>>} |->
                                            {<<"value1_OF_MODEL">>}
                                        ],
                                        [
                                          indexedArg114 \in
                                            {<<{"value2_OF_MODEL"}>>} |->
                                            {<<"value2_OF_MODEL">>}
                                        ] }]][
                                "field71"
                              ][
                                "field66"
                              ])
                              ELSE Head((IF FALSE
                              THEN <<<<TRUE, FALSE>>>>
                              ELSE <<<<TRUE, FALSE>>>>)[
                                1
                              ]))
                                => [
                                  (CASE FALSE
                                      -> [
                                        terminalArg115 \in
                                          { [field72 |->
                                                <<
                                                  [
                                                    indexedArg116 \in {TRUE} |->
                                                      "1"
                                                  ]
                                                >>],
                                            [field72 |->
                                                <<
                                                  [
                                                    indexedArg117 \in {FALSE} |->
                                                      "2"
                                                  ]
                                                >>],
                                            [field72 |->
                                                <<
                                                  [
                                                    indexedArg118 \in {TRUE} |->
                                                      "3"
                                                  ]
                                                >>] } |->
                                          <<
                                            FALSE, [
                                              terminalArg119 \in { TRUE, FALSE } |->
                                                <<1, 2, 3>>
                                            ]
                                          >>
                                      ]
                                    [] FALSE
                                      -> [
                                        terminalArg120 \in
                                          { [field72 |->
                                                <<
                                                  [
                                                    indexedArg121 \in {TRUE} |->
                                                      "1"
                                                  ]
                                                >>],
                                            [field72 |->
                                                <<
                                                  [
                                                    indexedArg122 \in {FALSE} |->
                                                      "2"
                                                  ]
                                                >>],
                                            [field72 |->
                                                <<
                                                  [
                                                    indexedArg123 \in {TRUE} |->
                                                      "3"
                                                  ]
                                                >>] } |->
                                          <<
                                            FALSE, [
                                              terminalArg124 \in { TRUE, FALSE } |->
                                                <<1, 2, 3>>
                                            ]
                                          >>
                                      ]
                                    [] OTHER
                                      -> [
                                        terminalArg125 \in
                                          { [field72 |->
                                                <<
                                                  [
                                                    indexedArg126 \in {TRUE} |->
                                                      "1"
                                                  ]
                                                >>],
                                            [field72 |->
                                                <<
                                                  [
                                                    indexedArg127 \in {FALSE} |->
                                                      "2"
                                                  ]
                                                >>],
                                            [field72 |->
                                                <<
                                                  [
                                                    indexedArg128 \in {TRUE} |->
                                                      "3"
                                                  ]
                                                >>] } |->
                                          <<
                                            FALSE, [
                                              terminalArg129 \in { TRUE, FALSE } |->
                                                <<1, 2, 3>>
                                            ]
                                          >>
                                      ])[
                                    [
                                      terminalArg130 \in { 1, 2, 3 } |->
                                        [field72 |->
                                            <<
                                              [
                                                indexedArg131 \in {TRUE} |->
                                                  "1"
                                              ], [
                                                indexedArg132 \in {FALSE} |->
                                                  "2"
                                              ], [
                                                indexedArg133 \in {TRUE} |->
                                                  "3"
                                              ]
                                            >>]
                                    ][
                                      1
                                    ]
                                  ] EXCEPT
                                    ![1] =
                                      (FALSE <=> FALSE)
                                        <=> <<TRUE, FALSE>>[var0]
                                ][
                                  1
                                ]
                                -> TRUE
                              -> [
                                arg134 \in
                                  {((<<
                                    <<"1", "2", "3">>, <<
                                      <<"default_OF_MODEL", step, FALSE, FALSE>>
                                    >>
                                  >>[
                                    1
                                  ]
                                    \o <<<<"1", "2", "3">>, { 1, 2, 3 }>>[1])[
                                    <<1, 2, 3>>[<<1, 2, 3>>[1]]
                                  ]
                                    \in { "1", "2", "3" })} |->
                                  arg134
                              ]
                            [] OTHER
                              -> [
                                [
                                  [
                                    terminalArg142 \in { TRUE, FALSE } |->
                                      FALSE
                                  ] EXCEPT
                                    ![CASE (LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp135 ==
                                        [
                                          terminalArg136 \in
                                            { <<
                                                {[field73 |-> TRUE]}, [field74 |->
                                                    1], <<<<TRUE>>>>, "1"
                                              >>,
                                              <<
                                                {[field73 |-> FALSE]}, [field74 |->
                                                    2], <<<<FALSE>>>>, "2"
                                              >>,
                                              <<
                                                {[field73 |-> TRUE]}, [field74 |->
                                                    3], <<<<TRUE>>>>, "3"
                                              >> } |->
                                            <<
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>, FALSE
                                            >>
                                        ][
                                          <<
                                            { [field73 |-> TRUE],
                                              [field73 |-> FALSE] }, [field74 |->
                                                var0], <<<<TRUE>>, <<FALSE>>>>, parameter66
                                          >>
                                        ]
                                          = <<
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>, FALSE
                                          >>
                                      IN
                                      LET (*
                                        @type: ((<<{ field75: Str, field76: <<Bool>>, field77: Seq(Int) }, Seq(MODEL)>>, Set((MODEL -> (Str -> Bool)))) => Bool);
                                      *)
                                      LocalOp139(parameter137, parameter138) ==
                                        FALSE
                                      IN
                                      LET (*
                                        @type: ((Int) => Str);
                                      *)
                                      LocalOp141(parameter140) == ""
                                      IN
                                      FALSE)
                                        => FALSE
                                        -> FALSE
                                      [] FALSE -> FALSE
                                      [] FALSE -> FALSE
                                      [] FALSE -> FALSE] =
                                      FALSE
                                ] EXCEPT
                                  ![FALSE] = FALSE
                              ]] =
                            FALSE
                      ][
                        [ terminalArg143 \in { TRUE, FALSE } |-> FALSE ]
                      ])
                    -> <<parameter66>>
                  [] OTHER -> <<"">>)
                  = <<parameter66>>)[
                1
              ]))[
                step
              ][
                1
              ]
                -> { {<<
                    <<
                      [field51 |-> "value1_OF_MODEL",
                        field52 |-> {{1}},
                        field53 |-> TRUE]
                    >>
                  >>},
                  {<<
                    <<
                      [field51 |-> "value2_OF_MODEL",
                        field52 |-> {{2}},
                        field53 |-> FALSE]
                    >>
                  >>},
                  {<<
                    <<
                      [field51 |-> "value3_OF_MODEL",
                        field52 |-> {{3}},
                        field53 |-> TRUE]
                    >>
                  >>} }
              [] FALSE
                -> { {<<
                    <<
                      [field51 |-> "value1_OF_MODEL",
                        field52 |-> {{1}},
                        field53 |-> TRUE]
                    >>
                  >>},
                  {<<
                    <<
                      [field51 |-> "value2_OF_MODEL",
                        field52 |-> {{2}},
                        field53 |-> FALSE]
                    >>
                  >>},
                  {<<
                    <<
                      [field51 |-> "value3_OF_MODEL",
                        field52 |-> {{3}},
                        field53 |-> TRUE]
                    >>
                  >>} }
              [] FALSE
                -> { {<<
                    <<
                      [field51 |-> "value1_OF_MODEL",
                        field52 |-> {{1}},
                        field53 |-> TRUE]
                    >>
                  >>},
                  {<<
                    <<
                      [field51 |-> "value2_OF_MODEL",
                        field52 |-> {{2}},
                        field53 |-> FALSE]
                    >>
                  >>},
                  {<<
                    <<
                      [field51 |-> "value3_OF_MODEL",
                        field52 |-> {{3}},
                        field53 |-> TRUE]
                    >>
                  >>} }):
              FALSE)[
              1
            ]))))[
              "field53"
            ]
              -> [field44 |->
                  <<
                    <<"", parameter66, FALSE, FALSE>>, "default_OF_MODEL", <<
                      "default_OF_MODEL", FALSE, "", FALSE, parameter66, FALSE
                    >>, "default_OF_MODEL", [
                      terminalArg144 \in { 1, 2, 3 } |->
                        1
                    ], "", [ terminalArg145 \in { "1", "2", "3" } |-> var0 ]
                  >>,
                field45 |-> <<parameter66>>,
                field46 |-> step,
                field47 |-> "",
                field48 |->
                  [field36 |->
                      [field37 |-> parameter66,
                        field38 |-> FALSE,
                        field39 |-> "",
                        field40 |-> 1,
                        field41 |-> "default_OF_MODEL",
                        field42 |-> var0,
                        field43 |-> FALSE]],
                field49 |-> step,
                field50 |-> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }]
            [] FALSE
              -> [field44 |->
                  <<
                    <<parameter66, "", FALSE, FALSE>>, "default_OF_MODEL", <<
                      "default_OF_MODEL", FALSE, parameter66, FALSE, "", FALSE
                    >>, "default_OF_MODEL", [
                      terminalArg146 \in { 1, 2, 3 } |->
                        1
                    ], parameter66, [
                      terminalArg147 \in { "1", "2", "3" } |->
                        var0
                    ]
                  >>,
                field45 |-> <<"">>,
                field46 |-> step,
                field47 |-> parameter66,
                field48 |->
                  [field36 |->
                      [field37 |-> "",
                        field38 |-> FALSE,
                        field39 |-> parameter66,
                        field40 |-> 1,
                        field41 |-> "default_OF_MODEL",
                        field42 |-> var0,
                        field43 |-> FALSE]],
                field49 |-> step,
                field50 |-> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }])[
            "field50"
          ]
        IN
        LET (*
          @type: (() => Set(Set(MODEL)));
        *)
        LocalOp148 == { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }
        IN
        { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} })
          \union { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }:
        FALSE
    })
  IN
  LET (*@type: (() => Bool); *) LocalOp149 == FALSE IN
  LET (*@type: (() => <<Set(Bool)>>); *) LocalOp150 == <<{ TRUE, FALSE }>> IN
  FALSE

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
