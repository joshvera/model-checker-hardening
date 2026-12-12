------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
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
      = <<1>>[1]
        * ((label2 ::
          (CASE IsFiniteSet({ (DOMAIN ([
                terminalArg3 \in
                  { [ indexedArg4 \in {"1"} |-> "1" ],
                    [ indexedArg5 \in {"2"} |-> "2" ],
                    [ indexedArg6 \in {"3"} |-> "3" ] } |->
                  ""
              ])),
              ({[
                [ terminalArg67 \in { "1", "2", "3" } |-> "" ] EXCEPT
                  ![(label7 ::
                    (Append((Tail((IF (Head((Head((label8 ::
                      (LET (*
                        @type: (() => { field0: Seq(Seq(<<Bool, (Seq(Str) -> Str)>>)) });
                      *)
                      LocalOp9 ==
                        [
                          (Head((Tail((Head((IF \A q10 \in { (label11 ::
                              (Tail((Tail(<<"1">>)
                                \o [field1 |-> "default_OF_MODEL",
                                  field2 |-> <<"1">>][
                                  "field2"
                                ])))[
                                (Head((Append((CHOOSE bound12 \in {<<1>>}: FALSE),
                                (IF FALSE THEN 1 ELSE 1)))))
                              ]),
                            [
                              (IF IsFiniteSet({TRUE})
                              THEN label13 ::
                                (LET (*
                                  @type: ((Str) => <<Str>>);
                                *)
                                LocalOp15(parameter14) == <<parameter14>>
                                IN
                                <<"">>)
                              ELSE CHOOSE bound16 \in [field3 |-> {<<"1">>}][
                                "field3"
                              ]:
                                \E q17 \in {<<"value1_OF_MODEL">>}: FALSE) EXCEPT
                                ![1] = Head(<<[field4 |-> ""]["field4"]>>)
                            ][
                              1
                            ],
                            (LET (*
                              @type: ((((Int, Int) => { field5: Int }), { field6: Set(Str) }, Seq(<<Str, Set(Bool)>>)) => Str);
                            *)
                            LocalOp21(parameter18(_, _), parameter19, parameter20) ==
                              [
                                [field7 |-> "",
                                  field8 |-> "default_OF_MODEL",
                                  field9 |->
                                    <<
                                      [
                                        indexedArg22 \in {1} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>,
                                  field10 |-> {<<"value1_OF_MODEL">>}] EXCEPT
                                  !["field10"] = {<<"value1_OF_MODEL">>}
                              ][
                                "field7"
                              ]
                            IN
                            ""),
                            <<"">>[1],
                            (LET (*
                              @type: ((Seq(Seq(Str))) => Set(Int));
                            *)
                            LocalOp24(parameter23) == Head((Head(<<<<{1}>>>>)))
                            IN
                            LET (*
                              @type: (() => Seq(MODEL));
                            *)
                            LocalOp25 ==
                              CASE IsFiniteSet((UNION (<<{{1}}>>[1])))
                                  -> (LET (*
                                    @type: ((Seq(Set((MODEL -> Int))), Str) => Seq(Seq(MODEL)));
                                  *)
                                  LocalOp28(parameter26, parameter27) ==
                                    CHOOSE bound29 \in {<<
                                      <<"value1_OF_MODEL">>
                                    >>}:
                                      FALSE
                                  IN
                                  Head((<<<<"value1_OF_MODEL">>>>
                                    \o <<<<"value1_OF_MODEL">>>>)))
                                [] CASE IsFiniteSet({
                                    ([field11 |->
                                        <<
                                          {"1"}, <<"value1_OF_MODEL">>, {TRUE}, [field12 |->
                                              "default_OF_MODEL"]
                                        >>,
                                      field13 |-> <<{"value1_OF_MODEL"}>>]):
                                      mapped30 \in {<<<<<<"1">>>>>>},
                                      mapped31 \in {<<1>>},
                                      mapped32 \in
                                        {<<
                                          [
                                            indexedArg34 \in
                                              {[field14 |-> "value1_OF_MODEL",
                                                field15 |-> 1]} |->
                                              [field16 |-> "1"]
                                          ]
                                        >>},
                                      mapped33 \in {1}
                                  })
                                    -> CASE {<<<<"value1_OF_MODEL">>>>}
                                        \in {{<<<<"value1_OF_MODEL">>>>}}
                                        -> [
                                          terminalArg35 \in {TRUE} |->
                                            FALSE
                                        ][
                                          FALSE
                                        ]
                                      [] CASE FALSE -> FALSE [] FALSE -> FALSE
                                        -> CASE FALSE -> FALSE
                                      [] FALSE \notin {TRUE}
                                        -> CASE FALSE -> FALSE
                                      [] 1 >= 1 -> FALSE => FALSE
                                  [] (IF FALSE THEN <<TRUE>> ELSE <<TRUE>>)[
                                    (Len(<<<<[field17 |-> "value1_OF_MODEL"]>>>>))
                                  ]
                                    -> Head((CASE FALSE -> <<TRUE>>))
                                  -> <<<<"value1_OF_MODEL">>>>[(-1)]
                                [] (LET (*
                                  @type: ((Int, { field18: Set(MODEL) }) => Seq((Bool -> Seq(Bool))));
                                *)
                                LocalOp38(parameter36, parameter37) ==
                                  SubSeq(<<
                                    [ indexedArg39 \in {TRUE} |-> <<TRUE>> ]
                                  >>, parameter36, 1)
                                IN
                                LET (*
                                  @type: ((Str, Bool, Int, Set(Int), (Set(Int) -> Seq(MODEL))) => (<<Seq(Str), MODEL>> -> Str));
                                *)
                                LocalOp45(parameter40, parameter41, parameter42,
                                parameter43, parameter44) ==
                                  label46 ::
                                    [
                                      terminalArg47 \in
                                        {<<<<"1">>, "value1_OF_MODEL">>} |->
                                        ""
                                    ]
                                IN
                                LET (*
                                  @type: (() => Seq(Set((Bool -> Int))));
                                *)
                                LocalOp48 ==
                                  Tail(<<{[ indexedArg49 \in {TRUE} |-> 1 ]}>>)
                                IN
                                LET (*
                                  @type: ((Str, Seq({ field19: MODEL })) => Str);
                                *)
                                LocalOp52(parameter50, parameter51) ==
                                  parameter50
                                IN
                                [field20 |->
                                    [
                                      terminalArg53 \in
                                        {<<<<"1">>, "value1_OF_MODEL">>} |->
                                        ""
                                    ]][
                                  "field20"
                                ])
                                  /= [
                                    terminalArg54 \in
                                      {<<<<"1">>, "value1_OF_MODEL">>} |->
                                      ""
                                  ]
                                  -> <<"value1_OF_MODEL">>
                            IN
                            ""),
                            "" }:
                            FALSE
                          THEN <<
                            <<
                              [field0 |->
                                  <<
                                    <<
                                      <<
                                        TRUE, [
                                          indexedArg55 \in {<<"1">>} |->
                                            "1"
                                        ]
                                      >>
                                    >>
                                  >>]
                            >>, <<
                              [field0 |->
                                  <<
                                    <<
                                      <<
                                        FALSE, [
                                          indexedArg56 \in {<<"2">>} |->
                                            "2"
                                        ]
                                      >>
                                    >>
                                  >>]
                            >>, <<
                              [field0 |->
                                  <<
                                    <<
                                      <<
                                        TRUE, [
                                          indexedArg57 \in {<<"3">>} |->
                                            "3"
                                        ]
                                      >>
                                    >>
                                  >>]
                            >>
                          >>
                          ELSE <<
                            <<
                              [field0 |->
                                  <<
                                    <<
                                      <<
                                        TRUE, [
                                          indexedArg58 \in {<<"1">>} |->
                                            "1"
                                        ]
                                      >>
                                    >>
                                  >>]
                            >>, <<
                              [field0 |->
                                  <<
                                    <<
                                      <<
                                        FALSE, [
                                          indexedArg59 \in {<<"2">>} |->
                                            "2"
                                        ]
                                      >>
                                    >>
                                  >>]
                            >>, <<
                              [field0 |->
                                  <<
                                    <<
                                      <<
                                        TRUE, [
                                          indexedArg60 \in {<<"3">>} |->
                                            "3"
                                        ]
                                      >>
                                    >>
                                  >>]
                            >>
                          >>))))))) EXCEPT
                            !["field0"] =
                              <<
                                <<
                                  <<
                                    TRUE, [ indexedArg61 \in {<<"1">>} |-> "1" ]
                                  >>
                                >>, <<
                                  <<
                                    FALSE, [
                                      indexedArg62 \in {<<"2">>} |->
                                        "2"
                                    ]
                                  >>
                                >>, <<
                                  <<
                                    TRUE, [ indexedArg63 \in {<<"3">>} |-> "3" ]
                                  >>
                                >>
                              >>
                        ]
                      IN
                      [field0 |->
                          <<
                            <<<<TRUE, [ indexedArg64 \in {<<"1">>} |-> "1" ]>>>>,
                            <<
                              <<FALSE, [ indexedArg65 \in {<<"2">>} |-> "2" ]>>
                            >>, <<
                              <<TRUE, [ indexedArg66 \in {<<"3">>} |-> "3" ]>>
                            >>
                          >>]))[
                      "field0"
                    ]))))[
                      1
                    ]
                    THEN <<"1", "2", "3">>
                    ELSE <<"1", "2", "3">>))), "")))[
                    1
                  ]] =
                    ""
              ]}
                \ { [ indexedArg68 \in {"1"} |-> "1" ],
                  [ indexedArg69 \in {"2"} |-> "2" ],
                  [ indexedArg70 \in {"3"} |-> "3" ] }),
              { [ indexedArg71 \in {"1"} |-> "1" ],
                [ indexedArg72 \in {"2"} |-> "2" ],
                [ indexedArg73 \in {"3"} |-> "3" ] },
              { [ indexedArg74 \in {"1"} |-> "1" ],
                [ indexedArg75 \in {"2"} |-> "2" ],
                [ indexedArg76 \in {"3"} |-> "3" ] },
              { [ indexedArg77 \in {"1"} |-> "1" ],
                [ indexedArg78 \in {"2"} |-> "2" ],
                [ indexedArg79 \in {"3"} |-> "3" ] },
              { [ indexedArg80 \in {"1"} |-> "1" ],
                [ indexedArg81 \in {"2"} |-> "2" ],
                [ indexedArg82 \in {"3"} |-> "3" ] },
              { [ indexedArg83 \in {"1"} |-> "1" ],
                [ indexedArg84 \in {"2"} |-> "2" ],
                [ indexedArg85 \in {"3"} |-> "3" ] } })
              -> 1))
          + 1)
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' = 1
        /\ step' = step + 1
        /\ (label86 ::
          (UNCHANGED (label87 ::
            [field21 |->
                [
                  (label88 ::
                    (LET (*
                      @type: (() => Set(Set(Bool)));
                    *)
                    LocalOp89 ==
                      { { ((LET (*
                            @type: ((<<MODEL>>) => <<Int>>);
                          *)
                          LocalOp91(parameter90) ==
                            <<
                              (-(Head([
                                (LET (*
                                  @type: (() => <<Seq(Int)>>);
                                *)
                                LocalOp92 ==
                                  CHOOSE bound93 \in { (Head(<<
                                      <<
                                        [field23 |-> "1", field24 |-> <<<<1>>>>]
                                      >>, <<
                                        [field23 |-> "2", field24 |-> <<<<2>>>>]
                                      >>
                                    >>[
                                      var0
                                    ]))[
                                      "field24"
                                    ],
                                    (CASE "model94_OF_MODEL"
                                        = Head([
                                          (LET (*
                                            @type: ((Set(MODEL)) => Seq(MODEL));
                                          *)
                                          LocalOp96(parameter95) ==
                                            IF ~(CHOOSE bound97 \in {}:
                                              (label98(bound97) ::
                                                "default_OF_MODEL")
                                                \notin {"default_OF_MODEL"})
                                            THEN <<
                                              <<
                                                "default_OF_MODEL", FALSE, var0
                                              >>[
                                                1
                                              ]
                                            >>
                                              \o ((CHOOSE bound99 \in { [field25 |->
                                                    <<"value1_OF_MODEL">>,
                                                  field26 |-> "1",
                                                  field27 |-> 1,
                                                  field28 |-> TRUE],
                                                [field25 |->
                                                    <<"value2_OF_MODEL">>,
                                                  field26 |-> "2",
                                                  field27 |-> 2,
                                                  field28 |-> FALSE] }:
                                                FALSE)[
                                                "field25"
                                              ]
                                                \o SubSeq((SubSeq(<<
                                                  "value1_OF_MODEL", "value2_OF_MODEL"
                                                >>, 1, var0)), var0, (1
                                                  \div var0)))
                                            ELSE CASE (1 * var0) * (-3)
                                                <= (CHOOSE bound100 \in { 1,
                                                  var0 }:
                                                  [
                                                    terminalArg101 \in { 1, 2 } |->
                                                      FALSE
                                                  ][
                                                    1
                                                  ])
                                                -> [
                                                  (<<
                                                    <<"value1_OF_MODEL">>, <<
                                                      "value2_OF_MODEL"
                                                    >>
                                                  >>
                                                    \o <<
                                                      <<"value1_OF_MODEL">>, <<
                                                        "value2_OF_MODEL"
                                                      >>
                                                    >>) EXCEPT
                                                    ![CHOOSE bound102 \in { 1, 2
                                                    }:
                                                      FALSE] =
                                                      <<
                                                        "default_OF_MODEL", "default_OF_MODEL"
                                                      >>
                                                ][
                                                  var0
                                                ]
                                              [] "model103_OF_MODEL"
                                                = [
                                                  terminalArg104 \in
                                                    { {[field29 |->
                                                          "value1_OF_MODEL",
                                                        field30 |-> {1},
                                                        field31 |-> TRUE,
                                                        field32 |->
                                                          [
                                                            indexedArg105 \in
                                                              {TRUE} |->
                                                              "value1_OF_MODEL"
                                                          ],
                                                        field33 |-> "1"]},
                                                      {[field29 |->
                                                          "value2_OF_MODEL",
                                                        field30 |-> {2},
                                                        field31 |-> FALSE,
                                                        field32 |->
                                                          [
                                                            indexedArg106 \in
                                                              {FALSE} |->
                                                              "value2_OF_MODEL"
                                                          ],
                                                        field33 |-> "2"]} } |->
                                                    parameter90
                                                ][
                                                  { [field29 |->
                                                        "value1_OF_MODEL",
                                                      field30 |-> {1},
                                                      field31 |-> TRUE,
                                                      field32 |->
                                                        [
                                                          indexedArg107 \in
                                                            {TRUE} |->
                                                            "value1_OF_MODEL"
                                                        ],
                                                      field33 |-> "1"],
                                                    [field29 |->
                                                        "value2_OF_MODEL",
                                                      field30 |-> {2},
                                                      field31 |-> FALSE,
                                                      field32 |->
                                                        [
                                                          indexedArg108 \in
                                                            {FALSE} |->
                                                            "value2_OF_MODEL"
                                                        ],
                                                      field33 |-> "2"] }
                                                ][
                                                  1
                                                ]
                                                -> label109 ::
                                                  <<
                                                    <<
                                                      "value1_OF_MODEL", "value2_OF_MODEL"
                                                    >>
                                                  >>[
                                                    (Head(<<1, 2>>))
                                                  ]
                                              [] OTHER
                                                -> <<
                                                  "value1_OF_MODEL", "value2_OF_MODEL"
                                                >>
                                                  \o (<<
                                                    "value1_OF_MODEL", "value2_OF_MODEL"
                                                  >>
                                                    \o <<
                                                      "value1_OF_MODEL", "value2_OF_MODEL"
                                                    >>)
                                          IN
                                          LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp110 == var0 % var0
                                          IN
                                          LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp111 == -8672
                                          IN
                                          LET (*
                                            @type: ((Seq(MODEL), Seq(Set(<<MODEL, Bool>>))) => (Seq(Seq(Int)) -> Str));
                                          *)
                                          LocalOp114(parameter112, parameter113) ==
                                            LET (*
                                              @type: (() => (Seq(Seq(Int)) -> Str));
                                            *)
                                            LocalOp115 ==
                                              label116 ::
                                                (LET (*
                                                  @type: (() => (Seq(Seq(Int)) -> Str));
                                                *)
                                                LocalOp117 ==
                                                  CHOOSE bound118 \in { [
                                                      indexedArg119 \in
                                                        {<<<<1>>>>} |->
                                                        "1"
                                                    ],
                                                    [
                                                      indexedArg120 \in
                                                        {<<<<2>>>>} |->
                                                        "2"
                                                    ] }
                                                    \union { [
                                                        indexedArg121 \in
                                                          {<<<<1>>>>} |->
                                                          "1"
                                                      ],
                                                      [
                                                        indexedArg122 \in
                                                          {<<<<2>>>>} |->
                                                          "2"
                                                      ] }:
                                                    IsFiniteSet({ <<{<<"1">>}>>,
                                                      <<{<<"2">>}>> })
                                                IN
                                                [
                                                  [
                                                    [
                                                      [
                                                        (CASE FALSE
                                                            -> [
                                                              terminalArg126 \in
                                                                { <<<<1>>>>,
                                                                  <<<<2>>>> } |->
                                                                ""
                                                            ]
                                                          [] OTHER
                                                            -> [
                                                              terminalArg127 \in
                                                                { <<<<1>>>>,
                                                                  <<<<2>>>> } |->
                                                                ""
                                                            ]) EXCEPT
                                                          ![<<<<1>>, <<2>>>>] =
                                                            <<
                                                              1, [
                                                                terminalArg123 \in
                                                                  { TRUE, FALSE } |->
                                                                  {1}
                                                              ], { [field34 |->
                                                                    "1",
                                                                  field35 |->
                                                                    TRUE,
                                                                  field36 |->
                                                                    "1",
                                                                  field37 |->
                                                                    "value1_OF_MODEL"],
                                                                [field34 |-> "2",
                                                                  field35 |->
                                                                    FALSE,
                                                                  field36 |->
                                                                    "2",
                                                                  field37 |->
                                                                    "value2_OF_MODEL"]
                                                              }, ""
                                                            >>[
                                                              4
                                                            ]
                                                      ] EXCEPT
                                                        ![label124 ::
                                                          <<<<1>>, <<2>>>>] =
                                                          LET (*
                                                            @type: (() => Str);
                                                          *)
                                                          LocalOp125 == ""
                                                          IN
                                                          ""
                                                    ] EXCEPT
                                                      ![IF FALSE
                                                      THEN <<<<1>>, <<2>>>>
                                                      ELSE <<<<1>>, <<2>>>>] =
                                                        CASE FALSE -> ""
                                                          [] FALSE -> ""
                                                  ] EXCEPT
                                                    ![<<<<<<1>>>>, <<<<2>>>>>>[
                                                      var0
                                                    ]] =
                                                      [field38 |-> "",
                                                        field39 |-> FALSE][
                                                        "field38"
                                                      ]
                                                ])
                                            IN
                                            [
                                              [field43 |->
                                                  [
                                                    terminalArg128 \in
                                                      { {{"1"}}, {{"2"}} } |->
                                                      [
                                                        terminalArg129 \in
                                                          {[
                                                            indexedArg130 \in
                                                              {{[field40 |->
                                                                  TRUE,
                                                                field41 |->
                                                                  "value1_OF_MODEL",
                                                                field42 |-> TRUE]}} |->
                                                              {<<1>>}
                                                          ]} |->
                                                          [
                                                            terminalArg131 \in
                                                              {<<<<1>>>>} |->
                                                              ""
                                                          ]
                                                      ]
                                                  ],
                                                field44 |->
                                                  { {"value1_OF_MODEL"},
                                                    {"value2_OF_MODEL"} }][
                                                "field43"
                                              ] EXCEPT
                                                ![{ {"1"}, {"1"} }] =
                                                  IF FALSE
                                                  THEN [
                                                    terminalArg132 \in
                                                      { [
                                                          indexedArg133 \in
                                                            {{[field40 |-> TRUE,
                                                              field41 |->
                                                                "value1_OF_MODEL",
                                                              field42 |-> TRUE]}} |->
                                                            {<<1>>}
                                                        ],
                                                        [
                                                          indexedArg134 \in
                                                            {{[field40 |-> FALSE,
                                                              field41 |->
                                                                "value2_OF_MODEL",
                                                              field42 |-> FALSE]}} |->
                                                            {<<2>>}
                                                        ] } |->
                                                      [
                                                        terminalArg135 \in
                                                          {<<<<1>>>>} |->
                                                          ""
                                                      ]
                                                  ]
                                                  ELSE [
                                                    terminalArg136 \in
                                                      { [
                                                          indexedArg137 \in
                                                            {{[field40 |-> TRUE,
                                                              field41 |->
                                                                "value1_OF_MODEL",
                                                              field42 |-> TRUE]}} |->
                                                            {<<1>>}
                                                        ],
                                                        [
                                                          indexedArg138 \in
                                                            {{[field40 |-> FALSE,
                                                              field41 |->
                                                                "value2_OF_MODEL",
                                                              field42 |-> FALSE]}} |->
                                                            {<<2>>}
                                                        ] } |->
                                                      [
                                                        terminalArg139 \in
                                                          {<<<<1>>>>} |->
                                                          ""
                                                      ]
                                                  ]
                                            ][
                                              { {""},
                                                [
                                                  terminalArg140 \in {1} |->
                                                    {"1"}
                                                ][
                                                  1
                                                ] }
                                            ][
                                              (CASE { {[
                                                    indexedArg141 \in {"1"} |->
                                                      1
                                                  ]},
                                                  {[
                                                    indexedArg142 \in {"2"} |->
                                                      2
                                                  ]} }
                                                  /= { {[
                                                      indexedArg143 \in {"1"} |->
                                                        1
                                                    ]},
                                                    {[
                                                      indexedArg144 \in {"2"} |->
                                                        2
                                                    ]} }
                                                  -> <<
                                                    "", <<
                                                      <<
                                                        [
                                                          indexedArg145 \in
                                                            {"1"} |->
                                                            TRUE
                                                        ], [
                                                          indexedArg146 \in
                                                            {"2"} |->
                                                            FALSE
                                                        ]
                                                      >>, [
                                                        terminalArg147 \in
                                                          { {1}, {2} } |->
                                                          [field45 |-> FALSE]
                                                      ], <<
                                                        "default_OF_MODEL", FALSE,
                                                        ""
                                                      >>, [
                                                        terminalArg148 \in
                                                          { {[field40 |-> TRUE,
                                                              field41 |->
                                                                "value1_OF_MODEL",
                                                              field42 |-> TRUE]},
                                                            {[field40 |-> FALSE,
                                                              field41 |->
                                                                "value2_OF_MODEL",
                                                              field42 |-> FALSE]}
                                                          } |->
                                                          {<<1>>}
                                                      ], [field46 |->
                                                          "default_OF_MODEL"]
                                                    >>
                                                  >>[
                                                    2
                                                  ])[
                                                4
                                              ]
                                            ]
                                          IN
                                          IF (Head((CHOOSE bound149 \in { <<
                                              <<"value1_OF_MODEL", TRUE>>
                                            >>,
                                            <<<<"value1_OF_MODEL", TRUE>>>> }:
                                            CASE FALSE -> FALSE)))[
                                            2
                                          ]
                                          THEN <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>
                                          ELSE Append(<<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>, (IF (CASE FALSE
                                              -> [
                                                terminalArg150 \in
                                                  { TRUE, FALSE } |->
                                                  ""
                                              ]
                                            [] FALSE
                                              -> [
                                                terminalArg151 \in
                                                  { TRUE, FALSE } |->
                                                  ""
                                              ]
                                            [] FALSE
                                              -> [
                                                terminalArg152 \in
                                                  { TRUE, FALSE } |->
                                                  ""
                                              ])
                                            = (LET (*
                                              @type: (() => <<MODEL>>);
                                            *)
                                            LocalOp153 == <<"default_OF_MODEL">>
                                            IN
                                            [
                                              terminalArg154 \in { TRUE, FALSE } |->
                                                ""
                                            ])
                                          THEN IF IF FALSE THEN FALSE ELSE FALSE
                                          THEN "default_OF_MODEL"
                                          ELSE "default_OF_MODEL"
                                          ELSE "default_OF_MODEL"))) EXCEPT
                                            ![var0] = "default_OF_MODEL"
                                        ])
                                        -> <<<<1, 2>>>>) }:
                                    FALSE
                                IN
                                <<<<1, 2, 3>>>>)[
                                  1
                                ] EXCEPT
                                  ![1] = var0
                              ])
                                + 1))
                            >>
                          IN
                          <<var0>>)[
                            1
                          ]
                            > 1),
                          FALSE,
                          FALSE,
                          FALSE },
                        { TRUE, FALSE },
                        { TRUE, FALSE } }
                    IN
                    [field22 |-> "default_OF_MODEL"])) EXCEPT
                    !["field22"] = "default_OF_MODEL"
                ]])))
        /\ FALSE)
      \/ (\E actionParam155 \in { <<{{1}}>>, <<{{2}}>>, <<{{3}}>> }:
        \E actionParam156 \in { (CASE FALSE
              -> CASE CASE IF ~((IsFiniteSet({(Head((Append((Append((SubSeq((SubSeq([
                    (LET (*
                      @type: ((<<Set(Seq(MODEL))>>, Seq(MODEL)) => { field51: Str });
                    *)
                    LocalOp159(parameter157, parameter158) ==
                      LET (*
                        @type: (() => { field51: Str });
                      *)
                      LocalOp160 == [field51 |-> ""]
                      IN
                      LET (*
                        @type: ((Str, Set(<<<<Str>>, Set(Bool)>>), Int) => MODEL);
                      *)
                      LocalOp164(parameter161, parameter162, parameter163) ==
                        "model165_OF_MODEL"
                      IN
                      LET (*
                        @type: (() => { field51: Str });
                      *)
                      LocalOp166 ==
                        [
                          arg167 \in
                            { (label168 :: <<>>),
                              [
                                [
                                  terminalArg196 \in { "1", "2", "3" } |->
                                    <<1>>
                                ] EXCEPT
                                  ![Head((CASE FALSE
                                      -> <<
                                        (LET (*
                                          @type: (() => { field52: Bool });
                                        *)
                                        LocalOp169 ==
                                          [field52 |-> var0 < 1 => FALSE]
                                        IN
                                        <<"1", "2", "3">>[
                                          (label170 :: (var0 \div 1))
                                        ])
                                      >>
                                    [] CASE (CHOOSE bound171 \in CHOOSE bound172 \in
                                      { {<<[field53 |-> TRUE]>>},
                                        {<<[field53 |-> FALSE]>>} }:
                                        FALSE:
                                        label173(bound171) :: FALSE)[
                                        1
                                      ][
                                        "field53"
                                      ]
                                        -> [
                                          arg174 \in { 1, 2, 3 } |->
                                            (FALSE \/ FALSE)
                                              /\ 1 < arg174
                                              /\ [field54 |-> FALSE]["field54"]
                                              /\ var0 > 1
                                        ][
                                          (var0 ^ var0)
                                        ]
                                      [] OTHER
                                        -> [
                                          <<
                                            (~FALSE), <<TRUE>>[var0], (Head(<<
                                              TRUE
                                            >>)), (<<<<TRUE>>>>
                                              \in {<<<<TRUE>>>>}), (\A q175 \in {<<
                                              TRUE
                                            >>}:
                                              FALSE)
                                          >> EXCEPT
                                            ![Cardinality({1})] =
                                              \E q176 \in { FALSE,
                                                FALSE,
                                                FALSE,
                                                FALSE,
                                                FALSE }:
                                                q176
                                        ][
                                          var0
                                        ]
                                      -> Append(<<
                                        (IF ~FALSE
                                        THEN [
                                          terminalArg177 \in {"value1_OF_MODEL"} |->
                                            ""
                                        ][
                                          "default_OF_MODEL"
                                        ]
                                        ELSE <<"1">>[var0]), <<<<"1">>>>[1][1], [
                                          terminalArg178 \in
                                            {[field55 |-> TRUE]} |->
                                            [
                                              terminalArg179 \in {{"1"}} |->
                                                ""
                                            ]
                                        ][
                                          [field55 |-> FALSE]
                                        ][
                                          (UNION {{"1"}})
                                        ]
                                      >>, "b")
                                        \o (CHOOSE bound180 \in { [field56 |->
                                              <<"1">>,
                                            field57 |-> FALSE],
                                          <<
                                            [ terminalArg181 \in {"1"} |-> {1} ],
                                            var0, [field56 |-> <<"1">>,
                                              field57 |-> FALSE]
                                          >>[
                                            3
                                          ],
                                          [
                                            [field56 |-> <<"1">>,
                                              field57 |-> FALSE] EXCEPT
                                              !["field56"] = <<"1">>
                                          ],
                                          (Head(<<
                                            [field56 |-> <<"1">>,
                                              field57 |-> TRUE]
                                          >>)),
                                          [field56 |-> <<"1">>,
                                            field57 |-> FALSE] }:
                                          CASE FALSE -> ~FALSE)[
                                          "field56"
                                        ]))] =
                                    (LET (*
                                      @type: ((Bool, Bool) => <<(Seq(Bool) -> <<Bool, Bool>>), Str, Set(<<Str, Str, Bool>>)>>);
                                    *)
                                    LocalOp184(parameter182, parameter183) ==
                                      <<
                                        [
                                          terminalArg185 \in
                                            { <<TRUE>>, <<FALSE>> } |->
                                            <<parameter182, parameter183>>
                                        ], "", { <<"1", "1", TRUE>>,
                                          <<"2", "2", FALSE>>,
                                          <<"3", "3", TRUE>> }
                                      >>
                                    IN
                                    LET (*
                                      @type: (() => Str);
                                    *)
                                    LocalOp186 ==
                                      IF {} \subseteq {}
                                      THEN CHOOSE bound187 \in { [field58 |->
                                            [ terminalArg188 \in {1} |-> "" ]][
                                          "field58"
                                        ][
                                          1
                                        ],
                                        (CASE <<
                                            FALSE, [
                                              terminalArg189 \in {<<"1">>} |->
                                                ""
                                            ]
                                          >>[
                                            1
                                          ]
                                            -> CASE FALSE -> "" [] OTHER -> ""
                                          [] \A q190 \in {TRUE}: q190
                                            -> [field51 |-> ""]["field51"]
                                          [] FALSE
                                            -> [
                                              terminalArg191 \in {TRUE} |->
                                                ""
                                            ][
                                              FALSE
                                            ]
                                          [] var0 >= 1 -> <<"1">>[var0]
                                          [] [
                                            terminalArg192 \in {{"1"}} |->
                                              FALSE
                                          ][
                                            {"1"}
                                          ]
                                            -> LET (*
                                              @type: (() => Bool);
                                            *)
                                            LocalOp193 == FALSE
                                            IN
                                            ""
                                          [] [
                                            terminalArg194 \in {"1"} |->
                                              "default_OF_MODEL"
                                          ]
                                            \notin {[
                                              indexedArg195 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ]}
                                            -> IF FALSE THEN "" ELSE ""
                                          [] OTHER -> <<"1">>[1]),
                                        <<"">>[var0],
                                        [field59 |-> ""]["field59"],
                                        "" }:
                                        FALSE
                                      ELSE ""
                                    IN
                                    <<FALSE, <<1, 2, 3>>>>)[
                                      2
                                    ]
                              ][
                                ""
                              ],
                              <<1, 2, 3>> } |->
                            [field51 |-> ""]
                        ][
                          <<1, 2, 3>>
                        ]
                      IN
                      [field51 |-> ""]
                    IN
                    LET (*
                      @type: (() => Set(Str));
                    *)
                    LocalOp197 == { "1", "2", "3" }
                    IN
                    LET (*
                      @type: (((((Int -> Int)) => ((Str -> MODEL) -> Seq(Bool))), Str) => MODEL);
                    *)
                    LocalOp200(parameter198(_), parameter199) ==
                      "default_OF_MODEL"
                    IN
                    LET (*@type: (() => Bool); *) LocalOp201 == FALSE IN
                    LET (*@type: (() => Bool); *) LocalOp202 == FALSE IN
                    <<1, 2, 3>>) EXCEPT
                      ![var0] = 1
                  ], var0, 1)), var0, 1)
                    \o <<1, 2, 3>>), var0)), 1))))})
                    <=> FALSE)
                    \in { TRUE, FALSE })
                  THEN FALSE
                  ELSE FALSE
                    -> FALSE
                  [] FALSE -> FALSE
                  [] FALSE -> FALSE
                  [] FALSE -> FALSE
                  [] OTHER -> FALSE
                  -> [field47 |->
                      [
                        terminalArg203 \in
                          { <<1, "value1_OF_MODEL">>,
                            <<2, "value2_OF_MODEL">>,
                            <<3, "value3_OF_MODEL">> } |->
                          FALSE
                      ],
                    field48 |->
                      [field49 |-> var0,
                        field50 |->
                          [ terminalArg204 \in { TRUE, FALSE } |-> FALSE ]]]
            [] FALSE
              -> [field47 |->
                  [
                    terminalArg205 \in
                      { <<1, "value1_OF_MODEL">>,
                        <<2, "value2_OF_MODEL">>,
                        <<3, "value3_OF_MODEL">> } |->
                      FALSE
                  ],
                field48 |->
                  [field49 |-> 1,
                    field50 |-> [ terminalArg206 \in { TRUE, FALSE } |-> FALSE ]]]
            [] FALSE
              -> [field47 |->
                  [
                    terminalArg207 \in
                      { <<1, "value1_OF_MODEL">>,
                        <<2, "value2_OF_MODEL">>,
                        <<3, "value3_OF_MODEL">> } |->
                      FALSE
                  ],
                field48 |->
                  [field49 |-> var0,
                    field50 |-> [ terminalArg208 \in { TRUE, FALSE } |-> FALSE ]]]
            [] OTHER
              -> [field47 |->
                  [
                    terminalArg209 \in
                      { <<1, "value1_OF_MODEL">>,
                        <<2, "value2_OF_MODEL">>,
                        <<3, "value3_OF_MODEL">> } |->
                      FALSE
                  ],
                field48 |->
                  [field49 |-> 1,
                    field50 |-> [ terminalArg210 \in { TRUE, FALSE } |-> FALSE ]]]),
          [field47 |->
              [
                terminalArg211 \in
                  { <<1, "value1_OF_MODEL">>,
                    <<2, "value2_OF_MODEL">>,
                    <<3, "value3_OF_MODEL">> } |->
                  FALSE
              ],
            field48 |->
              [field49 |-> var0,
                field50 |-> [ terminalArg212 \in { TRUE, FALSE } |-> FALSE ]]],
          [field47 |->
              [
                terminalArg213 \in
                  { <<1, "value1_OF_MODEL">>,
                    <<2, "value2_OF_MODEL">>,
                    <<3, "value3_OF_MODEL">> } |->
                  FALSE
              ],
            field48 |->
              [field49 |-> 1,
                field50 |-> [ terminalArg214 \in { TRUE, FALSE } |-> FALSE ]]],
          [field47 |->
              [
                terminalArg215 \in
                  { <<1, "value1_OF_MODEL">>,
                    <<2, "value2_OF_MODEL">>,
                    <<3, "value3_OF_MODEL">> } |->
                  FALSE
              ],
            field48 |->
              [field49 |-> var0,
                field50 |-> [ terminalArg216 \in { TRUE, FALSE } |-> FALSE ]]] }:
          step < 5 /\ var0' \in { 1, 2, 3 } /\ step' = step + 1)
      \/ (\E actionParam217 \in LET (*
        @type: (() => Set(Set(Set(Int))));
      *)
      LocalOp218 ==
        { { { (LET (*
                @type: (() => Seq(<<Bool, (MODEL -> Bool), Str, <<MODEL>>, { field60: Int, field61: Str }, Seq(MODEL)>>));
              *)
              LocalOp219 ==
                [
                  terminalArg220 \in {[ indexedArg221 \in {1} |-> TRUE ]} |->
                    [field64 |-> [ terminalArg222 \in {TRUE} |-> <<1>> ],
                      field65 |->
                        <<
                          [field62 |->
                              <<
                                <<
                                  TRUE, [
                                    indexedArg223 \in {"value1_OF_MODEL"} |->
                                      TRUE
                                  ], "1", <<"value1_OF_MODEL">>, [field60 |-> 1,
                                    field61 |-> "1"], <<"value1_OF_MODEL">>
                                >>
                              >>,
                            field63 |-> <<"1">>]
                        >>,
                      field66 |-> {<<TRUE>>},
                      field67 |-> "default_OF_MODEL",
                      field68 |-> "default_OF_MODEL",
                      field69 |-> FALSE,
                      field70 |-> "default_OF_MODEL"]
                ][
                  [ terminalArg224 \in {1} |-> FALSE ]
                ][
                  "field65"
                ][
                  var0
                ][
                  "field62"
                ]
              IN
              1),
              var0 },
            { 1, 2 },
            { 1, 2 },
            { 1, 2 } },
          { {1}, {2}, {3} },
          { {1}, {2}, {3} },
          { {1}, {2}, {3} },
          { {1}, {2}, {3} },
          { {1}, {2}, {3} },
          { {1}, {2}, {3} } }
      IN
      { {{1}}, {{2}}, {{3}} }:
        step < 5 /\ var0' = 1 /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == "model1_OF_MODEL" /= "default_OF_MODEL"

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
