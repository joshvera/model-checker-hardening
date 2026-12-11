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
  @type: (((Str -> <<Seq(Int)>>), ((Str, { field0: MODEL, field1: Bool, field2: Int, field3: Seq(MODEL) }, { field4: Set(Int) }, (Str -> Str)) => Str), MODEL, Str) => Set(Int));
*)
Op5(parameter1, parameter2(_, _, _, _), parameter3, parameter4) ==
  { (Head(<<1, 2, 3>>)
      * (-((CHOOSE bound6 \in {
        ([ terminalArg15 \in { 1, 2, 3 } |-> 1 ]):
          mapped7 \in
            { (IF (\A q8 \in {(Tail((Append([
                ((label9 ::
                  (IF \E q10 \in { TRUE,
                    ([
                      arg11 \in
                        {
                          filtered12 \in
                            {<<[field13 |-> "1", field14 |-> "1"]>>}:
                            Cardinality({{(CASE (LET (*
                                @type: (() => MODEL);
                              *)
                              LocalOp13 == parameter3
                              IN
                              <<<<TRUE, [field16 |-> "1"], <<<<"1">>>>>>>>)[
                                <<{1}, 1>>[2]
                              ]
                                \notin {<<
                                  FALSE, [field16 |-> parameter4], <<<<"1">>>>
                                >>}
                                -> [field15 |->
                                    [ terminalArg14 \in {1} |-> FALSE ]])}})
                              % 1
                              <= 1
                        } |->
                        [field10 |-> 1,
                          field11 |-> FALSE,
                          field12 |-> "default_OF_MODEL"]
                    ][
                      <<[field13 |-> "1", field14 |-> "1"]>>
                    ]
                      = [field10 |-> 1,
                        field11 |-> FALSE,
                        field12 |-> parameter3]),
                    FALSE,
                    FALSE,
                    FALSE }:
                    q10
                  THEN <<
                    <<
                      [field5 |-> 1,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "1",
                        field9 |-> "value1_OF_MODEL"]
                    >>, <<
                      [field5 |-> 2,
                        field6 |-> FALSE,
                        field7 |-> FALSE,
                        field8 |-> "2",
                        field9 |-> "value2_OF_MODEL"]
                    >>, <<
                      [field5 |-> 3,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "3",
                        field9 |-> "value3_OF_MODEL"]
                    >>
                  >>
                  ELSE <<
                    <<
                      [field5 |-> 1,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "1",
                        field9 |-> "value1_OF_MODEL"]
                    >>, <<
                      [field5 |-> 2,
                        field6 |-> FALSE,
                        field7 |-> FALSE,
                        field8 |-> "2",
                        field9 |-> "value2_OF_MODEL"]
                    >>, <<
                      [field5 |-> 3,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "3",
                        field9 |-> "value3_OF_MODEL"]
                    >>
                  >>))
                  \o <<
                    <<
                      [field5 |-> 1,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "1",
                        field9 |-> "value1_OF_MODEL"]
                    >>, <<
                      [field5 |-> 2,
                        field6 |-> FALSE,
                        field7 |-> FALSE,
                        field8 |-> "2",
                        field9 |-> "value2_OF_MODEL"]
                    >>, <<
                      [field5 |-> 3,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "3",
                        field9 |-> "value3_OF_MODEL"]
                    >>
                  >>) EXCEPT
                  ![1] =
                    <<
                      [field5 |-> 1,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "1",
                        field9 |-> "value1_OF_MODEL"], [field5 |-> 2,
                        field6 |-> FALSE,
                        field7 |-> FALSE,
                        field8 |-> "2",
                        field9 |-> "value2_OF_MODEL"], [field5 |-> 3,
                        field6 |-> TRUE,
                        field7 |-> TRUE,
                        field8 |-> "3",
                        field9 |-> "value3_OF_MODEL"]
                    >>
              ], <<
                [field5 |-> 1,
                  field6 |-> TRUE,
                  field7 |-> TRUE,
                  field8 |-> "1",
                  field9 |-> "value1_OF_MODEL"], [field5 |-> 2,
                  field6 |-> FALSE,
                  field7 |-> FALSE,
                  field8 |-> "2",
                  field9 |-> "value2_OF_MODEL"], [field5 |-> 3,
                  field6 |-> TRUE,
                  field7 |-> TRUE,
                  field8 |-> "3",
                  field9 |-> "value3_OF_MODEL"]
              >>))))}:
                FALSE)
                /= FALSE
              THEN <<"">>
              ELSE <<parameter4>>),
              <<"">>,
              <<parameter4>>,
              <<"">>,
              <<parameter4>> }
      }:
        FALSE)[
        1
      ]))),
    1 }

(*
  @type: (() => Bool);
*)
Act17 ==
  var0'
    = ([
      (IF \A q18 \in {(label19 ::
        (CASE label20 ::
            (CASE TRUE -> TRUE
              [] \A q21 \in {<<
                [field19 |-> FALSE, field20 |-> { 1, 2, 3 }], { "value1_OF_MODEL",
                  "value2_OF_MODEL" }, <<"1", "2", "3">>
              >>}:
                var0 < var0
                -> var0 <= var0
              [] \E q22 \in { [
                  (CHOOSE bound23 \in {
                    (<<
                      [field21 |-> "",
                        field22 |->
                          [
                            terminalArg49 \in { 1, 2, 3 } |->
                              <<"default_OF_MODEL">>
                          ]]
                    >>):
                      mapped24 \in
                        (CASE CHOOSE bound26 \in { ((CASE Cardinality({[field23 |->
                                  {"value1_OF_MODEL"}]})
                                >= Head((CASE <<
                                    FALSE, FALSE, {<<"value1_OF_MODEL">>}
                                  >>[
                                    2
                                  ]
                                    -> <<<<1>>>>[1]))
                                -> -((label27 ::
                                  [
                                    terminalArg28 \in
                                      {[
                                        indexedArg29 \in {"value1_OF_MODEL"} |->
                                          1
                                      ]} |->
                                      <<1>>
                                  ][
                                    [
                                      terminalArg30 \in {"value1_OF_MODEL"} |->
                                        var0
                                    ]
                                  ])[
                                  (Len((SubSeq(<<<<"1", [field24 |-> 1]>>>>, 1, var0))))
                                ])
                              [] OTHER -> var0)
                              >= var0),
                            ((CHOOSE bound31 \in [
                              (LET (*
                                @type: (((<<Set(Int), Bool>> -> Int)) => Str);
                              *)
                              LocalOp33(parameter32) == ""
                              IN
                              LET (*
                                @type: (() => { field27: Set((Seq(Seq(MODEL)) -> { field25: ({ field26: MODEL } -> MODEL) })) });
                              *)
                              LocalOp34 ==
                                [field27 |->
                                    {[
                                      indexedArg35 \in
                                        {<<<<"value1_OF_MODEL">>>>} |->
                                        [field25 |->
                                            [
                                              indexedArg36 \in
                                                {[field26 |-> "value1_OF_MODEL"]} |->
                                                "value1_OF_MODEL"
                                            ]]
                                    ]}]
                              IN
                              LET (*
                                @type: (() => Set(({ field28: Int } -> Bool)));
                              *)
                              LocalOp37 ==
                                {[ indexedArg38 \in {[field28 |-> 1]} |-> TRUE ]}
                              IN
                              [field27 |->
                                  {[
                                    indexedArg39 \in {<<<<"value1_OF_MODEL">>>>} |->
                                      [field25 |->
                                          [
                                            indexedArg40 \in
                                              {[field26 |-> "value1_OF_MODEL"]} |->
                                              "value1_OF_MODEL"
                                          ]]
                                  ]}]) EXCEPT
                                !["field27"] =
                                  {[
                                    terminalArg41 \in
                                      {<<<<"value1_OF_MODEL">>>>} |->
                                      [field25 |->
                                          [
                                            terminalArg42 \in
                                              {[field26 |-> "value1_OF_MODEL"]} |->
                                              "default_OF_MODEL"
                                          ]]
                                  ]}
                            ][
                              "field27"
                            ]:
                              var0 > 1)[
                              (label43 ::
                                <<
                                  (LET (*
                                    @type: (() => Seq(MODEL));
                                  *)
                                  LocalOp44 ==
                                    [
                                      terminalArg45 \in {"value1_OF_MODEL"} |->
                                        <<"value1_OF_MODEL">>
                                    ][
                                      "default_OF_MODEL"
                                    ]
                                  IN
                                  <<"value1_OF_MODEL">> \o <<"value1_OF_MODEL">>)
                                >>)
                            ]
                              \notin {[
                                (label46 ::
                                  (CASE var0 < 1
                                      -> <<
                                        [field25 |->
                                            [
                                              terminalArg47 \in
                                                {[field26 |-> "value1_OF_MODEL"]} |->
                                                "default_OF_MODEL"
                                            ]]
                                      >>[
                                        1
                                      ])) EXCEPT
                                  !["field25"] =
                                    [
                                      terminalArg48 \in
                                        {[field26 |-> "value1_OF_MODEL"]} |->
                                        "default_OF_MODEL"
                                    ]
                              ]}),
                            FALSE,
                            FALSE,
                            FALSE,
                            FALSE,
                            FALSE }:
                            FALSE
                            -> { TRUE, FALSE }),
                      mapped25 \in { "value1_OF_MODEL", "value2_OF_MODEL" }
                  }:
                    FALSE) EXCEPT
                    ![1] =
                      [field21 |-> "",
                        field22 |->
                          [
                            terminalArg50 \in { 1, 2, 3 } |->
                              <<"default_OF_MODEL">>
                          ]]
                ][
                  1
                ][
                  "field22"
                ],
                [ terminalArg51 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ],
                [ terminalArg52 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ],
                [ terminalArg53 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ],
                [ terminalArg54 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ],
                [ terminalArg55 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ],
                [ terminalArg56 \in { 1, 2, 3 } |-> <<"default_OF_MODEL">> ] }:
                FALSE
                -> FALSE)
            -> [
              terminalArg57 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                [ terminalArg58 \in { {TRUE}, {FALSE} } |-> "default_OF_MODEL" ]
            ]))[
        "default_OF_MODEL"
      ][
        { TRUE, FALSE }
      ]}:
        FALSE
      THEN <<[field17 |-> var0, field18 |-> <<"1", "2", "3">>]>>
      ELSE <<[field17 |-> 1, field18 |-> <<"1", "2", "3">>]>>) EXCEPT
        ![1] = [field17 |-> var0, field18 |-> <<"1", "2", "3">>]
    ][
      1
    ][
      "field17"
    ]
      * 1
      + var0)
      \div 1

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in UNION ({
        ({ 1, 2, 3 }):
          mapped59 \in {},
          mapped60 \in
            { (Head((SubSeq((CHOOSE bound62 \in { (CASE FALSE
                    -> Head((CASE <<>>[1][
                        (LET (*
                          @type: (() => <<Int>>);
                        *)
                        LocalOp63 ==
                          CHOOSE bound64 \in UNION (CASE \E q65 \in { <<
                                ((LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp66 ==
                                  IF (LET (*
                                      @type: (() => Seq(Set(Int)));
                                    *)
                                    LocalOp67 ==
                                      CHOOSE bound68 \in {}:
                                        (CHOOSE bound69 \in {"1"}: FALSE)
                                          = (label70(bound68) :: "")
                                    IN
                                    LET (*
                                      @type: ((((<<Seq(Int), (Str -> Str)>>, Seq(Set(Int)), { field34: { field35: Int, field36: MODEL, field37: Str } }, Bool) => { field38: Set(MODEL) })) => Seq(Seq({ field33: MODEL })));
                                    *)
                                    LocalOp72(parameter71(_, _, _, _)) ==
                                      LET (*
                                        @type: (() => Seq(Seq({ field33: MODEL })));
                                      *)
                                      LocalOp73 ==
                                        SubSeq(<<
                                          <<
                                            <<[field33 |-> "value1_OF_MODEL"]>>
                                          >>
                                        >>[
                                          1
                                        ], 16, (1 % 1))
                                      IN
                                      LET (*
                                        @type: (() => Seq(Seq({ field33: MODEL })));
                                      *)
                                      LocalOp74 ==
                                        IF Head(<<TRUE>>)
                                        THEN CHOOSE bound75 \in {<<
                                          <<[field33 |-> "value1_OF_MODEL"]>>
                                        >>}:
                                          FALSE
                                        ELSE <<
                                          <<
                                            <<[field33 |-> "value1_OF_MODEL"]>>
                                          >>
                                        >>[
                                          1
                                        ]
                                      IN
                                      <<<<[field33 |-> "value1_OF_MODEL"]>>>>
                                    IN
                                    <<<<[field33 |-> "value1_OF_MODEL"]>>>>)[
                                      1
                                    ][
                                      1
                                    ]
                                      /= [field33 |-> "default_OF_MODEL"]
                                  THEN 1
                                  ELSE 1
                                IN
                                1)
                                  <= 1), FALSE
                              >>,
                              <<FALSE, FALSE>>,
                              <<FALSE, FALSE>>,
                              <<FALSE, FALSE>> }:
                              FALSE
                              -> { {<<1>>}, {<<2>>}, {<<3>>} }):
                            FALSE
                        IN
                        <<1>>)[
                          1
                        ]
                      ]
                        -> <<
                          [ indexedArg76 \in {{<<TRUE>>}} |-> <<"1">> ], [
                            indexedArg77 \in {{<<FALSE>>}} |->
                              <<"2">>
                          ], [ indexedArg78 \in {{<<TRUE>>}} |-> <<"3">> ]
                        >>))),
                [
                  terminalArg79 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                    <<"1", "2">>
                ],
                [
                  terminalArg80 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                    <<"1", "2">>
                ],
                [
                  terminalArg81 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                    <<"1", "2">>
                ],
                [
                  terminalArg82 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                    <<"1", "2">>
                ],
                [
                  terminalArg83 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                    <<"1", "2">>
                ],
                [
                  terminalArg84 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                    <<"1", "2">>
                ] }:
                FALSE)[
                { <<TRUE>>, <<FALSE>> }
              ], 1, 1)))),
              "" },
          mapped61 \in { 1, 2, 3 }
      }
        \intersect { {1}, {2}, {3} })
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' = Len(<<"value1_OF_MODEL", "value2_OF_MODEL">>)
        /\ step' = step + 1)
      \/ (\E actionParam85 \in Head((CHOOSE bound86 \in [field39 |->
          { ((LET (*
              @type: (() => Seq(Set(<<Bool>>)));
            *)
            LocalOp87 ==
              <<
                ({}
                  \intersect {(Head((IF [
                    (Tail(<<>>))[
                      ((LET (*
                        @type: (() => ((MODEL -> { field40: Str }) -> Str));
                      *)
                      LocalOp88 ==
                        (CHOOSE bound89 \in { [
                            [
                              terminalArg176 \in
                                { {<<[ indexedArg177 \in {TRUE} |-> TRUE ]>>},
                                  {<<[ indexedArg178 \in {FALSE} |-> FALSE ]>>} } |->
                                [
                                  terminalArg179 \in
                                    {[
                                      indexedArg180 \in {"value1_OF_MODEL"} |->
                                        [field40 |-> "1"]
                                    ]} |->
                                    ""
                                ]
                            ] EXCEPT
                              ![{
                                (label124(mapped90) ::
                                  [
                                    (LET (*
                                      @type: ((Bool) => <<(Bool -> Bool)>>);
                                    *)
                                    LocalOp126(parameter125) ==
                                      [
                                        <<
                                          (CASE parameter125
                                              -> [
                                                terminalArg127 \in
                                                  { TRUE, FALSE } |->
                                                  FALSE
                                              ]
                                            [] parameter125
                                              -> [
                                                terminalArg128 \in
                                                  { TRUE, FALSE } |->
                                                  FALSE
                                              ]
                                            [] parameter125
                                              -> [
                                                terminalArg129 \in
                                                  { TRUE, FALSE } |->
                                                  FALSE
                                              ]
                                            [] parameter125
                                              -> [
                                                terminalArg130 \in
                                                  { TRUE, FALSE } |->
                                                  FALSE
                                              ]
                                            [] parameter125
                                              -> [
                                                terminalArg131 \in
                                                  { TRUE, FALSE } |->
                                                  FALSE
                                              ])
                                        >> EXCEPT
                                          ![1] =
                                            [
                                              [
                                                (Head(<<
                                                  [
                                                    indexedArg136 \in {TRUE} |->
                                                      TRUE
                                                  ], [
                                                    indexedArg137 \in {FALSE} |->
                                                      FALSE
                                                  ]
                                                >>)) EXCEPT
                                                  ![parameter125] =
                                                    CASE parameter125 -> FALSE
                                                      [] parameter125 -> FALSE
                                              ] EXCEPT
                                                ![{ [
                                                    indexedArg132 \in
                                                      {{"value1_OF_MODEL"}} |->
                                                      "1"
                                                  ],
                                                  [
                                                    indexedArg133 \in
                                                      {{"value2_OF_MODEL"}} |->
                                                      "2"
                                                  ] }
                                                  \in { {[
                                                      indexedArg134 \in
                                                        {{"value1_OF_MODEL"}} |->
                                                        "1"
                                                    ]},
                                                    {[
                                                      indexedArg135 \in
                                                        {{"value2_OF_MODEL"}} |->
                                                        "2"
                                                    ]} }] =
                                                  var0 >= 1
                                            ]
                                      ]
                                    IN
                                    (Head([
                                      <<
                                        [
                                          indexedArg138 \in {"value1_OF_MODEL"} |->
                                            <<
                                              [
                                                indexedArg139 \in {TRUE} |->
                                                  TRUE
                                              ]
                                            >>
                                        ], [
                                          indexedArg140 \in {"value2_OF_MODEL"} |->
                                            <<
                                              [
                                                indexedArg141 \in {FALSE} |->
                                                  FALSE
                                              ]
                                            >>
                                        ]
                                      >> EXCEPT
                                        ![var0] =
                                          [
                                            terminalArg142 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              <<
                                                [
                                                  terminalArg143 \in {TRUE} |->
                                                    FALSE
                                                ]
                                              >>
                                          ]
                                    ]))[
                                      (Head((CASE FALSE
                                          -> <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>)))
                                    ]) EXCEPT
                                      ![1] =
                                        CHOOSE bound144 \in UNION ({ ({[
                                            indexedArg145 \in {TRUE} |->
                                              TRUE
                                          ]}
                                            \ {[
                                              indexedArg146 \in {TRUE} |->
                                                TRUE
                                            ]}),
                                          {[
                                            terminalArg147 \in {TRUE} |->
                                              FALSE
                                          ]} }):
                                          ((LET (*
                                            @type: (() => { field46: Str, field47: Bool, field48: Str });
                                          *)
                                          LocalOp148 ==
                                            [field46 |-> "",
                                              field47 |-> FALSE,
                                              field48 |-> ""]
                                          IN
                                          SubSeq((LET (*
                                            @type: (((MODEL -> Int)) => Seq(Bool));
                                          *)
                                          LocalOp150(parameter149) ==
                                            <<TRUE, FALSE>>
                                          IN
                                          <<TRUE, FALSE>>), <<1, 2>>[1], <<
                                            var0, <<<<TRUE, FALSE>>, "", FALSE>>,
                                            <<1, 2>>
                                          >>[
                                            1
                                          ])))[
                                            (var0 ^ var0)
                                          ]
                                  ]):
                                  mapped90 \in
                                    SUBSET ({
                                      filtered91 \in {(Head(<<>>))}:
                                        LET (*
                                          @type: ((Bool, Set(Bool), ({ field41: Seq(MODEL) } -> Set({ field42: Int, field43: MODEL })), Set(Bool)) => { field44: (Bool -> Int) });
                                        *)
                                        LocalOp96(parameter92, parameter93, parameter94,
                                        parameter95) ==
                                          Head([
                                            <<
                                              [field44 |->
                                                  [
                                                    indexedArg97 \in {TRUE} |->
                                                      1
                                                  ]], [field44 |->
                                                  [
                                                    indexedArg98 \in {FALSE} |->
                                                      2
                                                  ]]
                                            >> EXCEPT
                                              ![var0] =
                                                [field44 |->
                                                    [
                                                      terminalArg99 \in
                                                        { TRUE, FALSE } |->
                                                        1
                                                    ]]
                                          ])
                                        IN
                                        LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp100 == FALSE
                                        IN
                                        LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp101 ==
                                          [
                                            [field0 |-> "default_OF_MODEL",
                                              field1 |-> FALSE,
                                              field2 |-> var0,
                                              field3 |->
                                                <<
                                                  "value1_OF_MODEL", "value2_OF_MODEL"
                                                >>] EXCEPT
                                              !["field2"] = 1
                                          ][
                                            "field1"
                                          ]
                                        IN
                                        IsFiniteSet([
                                          terminalArg102 \in { TRUE, FALSE } |->
                                            {1}
                                        ][
                                          FALSE
                                        ])
                                    }
                                      \ { [
                                          (CHOOSE bound103 \in {<<
                                            [ indexedArg104 \in {"1"} |-> 1 ]
                                          >>}
                                            \ {<<
                                              [ indexedArg105 \in {"1"} |-> 1 ]
                                            >>}:
                                            \E q106 \in {"value1_OF_MODEL"}:
                                              FALSE) EXCEPT
                                            ![CHOOSE bound107 \in (LET (*
                                              @type: ((Str, { field0: MODEL, field1: Bool, field2: Int, field3: Seq(MODEL) }, { field4: Set(Int) }, (Str -> Str)) => Str);
                                            *)
                                            Lambda113(parameter109, parameter110,
                                            parameter111, parameter112) ==
                                              ""
                                            IN
                                            Op5([
                                              terminalArg108 \in {"1"} |->
                                                <<<<1>>>>
                                            ], Lambda113, "default_OF_MODEL", "")):
                                              TRUE] =
                                              CASE FALSE
                                                  -> CHOOSE bound114 \in {[
                                                    indexedArg115 \in {"1"} |->
                                                      1
                                                  ]}:
                                                    FALSE
                                                [] IsFiniteSet({{TRUE}})
                                                  -> [field45 |->
                                                      [
                                                        terminalArg116 \in {"1"} |->
                                                          var0
                                                      ]][
                                                    "field45"
                                                  ]
                                                [] 1 <= var0
                                                  -> [
                                                    [
                                                      terminalArg117 \in {"1"} |->
                                                        var0
                                                    ] EXCEPT
                                                      ![""] = 1
                                                  ]
                                                [] CASE FALSE -> FALSE
                                                  [] OTHER -> FALSE
                                                  -> [
                                                    [
                                                      terminalArg118 \in {"1"} |->
                                                        1
                                                    ] EXCEPT
                                                      ![""] = var0
                                                  ]
                                                [] OTHER
                                                  -> [
                                                    [
                                                      [
                                                        terminalArg119 \in {"1"} |->
                                                          1
                                                      ] EXCEPT
                                                        ![""] = 1
                                                    ] EXCEPT
                                                      ![""] = var0
                                                  ]
                                        ],
                                        ((LET (*
                                          @type: (() => Seq(Seq((Str -> Int))));
                                        *)
                                        LocalOp120 ==
                                          SubSeq(<<
                                            <<
                                              [ indexedArg121 \in {"1"} |-> 1 ]
                                            >>
                                          >>, var0, 1)
                                        IN
                                        Head((CHOOSE bound122 \in {<<
                                          <<[ indexedArg123 \in {"1"} |-> 1 ]>>
                                        >>}:
                                          FALSE)))) })
                              }] =
                                IF Head((IF (CHOOSE bound151 \in { [field51 |->
                                      <<
                                        <<"">>, [field49 |->
                                            [
                                              terminalArg152 \in
                                                {"value1_OF_MODEL"} |->
                                                FALSE
                                            ]], {<<TRUE>>}
                                      >>,
                                    field52 |-> [field50 |-> "default_OF_MODEL"],
                                    field53 |-> "",
                                    field54 |-> ""][
                                    "field51"
                                  ],
                                  [
                                    <<
                                      <<"">>, [field49 |->
                                          [
                                            terminalArg153 \in
                                              {"value1_OF_MODEL"} |->
                                              FALSE
                                          ]], {<<TRUE>>}
                                    >> EXCEPT
                                      ![2] =
                                        [field49 |->
                                            [
                                              terminalArg154 \in
                                                {"value1_OF_MODEL"} |->
                                                FALSE
                                            ]]
                                  ] }:
                                  [
                                    terminalArg155 \in
                                      { {[
                                          indexedArg156 \in {1} |->
                                            [ indexedArg157 \in {1} |-> "1" ]
                                        ]},
                                        {[
                                          indexedArg158 \in {2} |->
                                            [ indexedArg159 \in {2} |-> "2" ]
                                        ]} } |->
                                      FALSE
                                  ][
                                    [
                                      terminalArg160 \in
                                        { <<
                                            <<
                                              [field55 |-> 1,
                                                field56 |-> "value1_OF_MODEL"], <<
                                                "value1_OF_MODEL"
                                              >>
                                            >>
                                          >>,
                                          <<
                                            <<
                                              [field55 |-> 2,
                                                field56 |-> "value2_OF_MODEL"], <<
                                                "value2_OF_MODEL"
                                              >>
                                            >>
                                          >> } |->
                                        {[
                                          indexedArg161 \in {1} |->
                                            [ indexedArg162 \in {1} |-> "1" ]
                                        ]}
                                    ][
                                      <<
                                        <<
                                          [field55 |-> 1,
                                            field56 |-> "default_OF_MODEL"], <<
                                            "default_OF_MODEL"
                                          >>
                                        >>
                                      >>
                                    ]
                                  ])
                                  /= [
                                    (LET (*
                                      @type: ((({ field57: Bool, field58: (Bool -> Int) } -> MODEL), <<{ field59: <<Int>> }>>, Seq({ field60: Set(Int), field61: Set(Int) }), <<Bool, Seq(<<MODEL, MODEL, MODEL, MODEL>>)>>) => <<<<Str>>, { field49: (MODEL -> Bool) }, Set(Seq(Bool))>>);
                                    *)
                                    LocalOp167(parameter163, parameter164, parameter165,
                                    parameter166) ==
                                      <<
                                        <<"">>, [field49 |->
                                            [
                                              terminalArg168 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                FALSE
                                            ]], { <<TRUE>>, <<FALSE>> }
                                      >>
                                    IN
                                    <<
                                      <<"">>, [field49 |->
                                          [
                                            terminalArg169 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              FALSE
                                          ]], { <<TRUE>>, <<FALSE>> }
                                    >>) EXCEPT
                                      ![1] = <<"">>
                                  ]
                                THEN <<TRUE, FALSE>>
                                ELSE <<TRUE, FALSE>>))
                                THEN [
                                  terminalArg170 \in
                                    { [
                                        indexedArg171 \in {"value1_OF_MODEL"} |->
                                          [field40 |-> "1"]
                                      ],
                                      [
                                        indexedArg172 \in {"value2_OF_MODEL"} |->
                                          [field40 |-> "2"]
                                      ] } |->
                                    ""
                                ]
                                ELSE [
                                  terminalArg173 \in
                                    { [
                                        indexedArg174 \in {"value1_OF_MODEL"} |->
                                          [field40 |-> "1"]
                                      ],
                                      [
                                        indexedArg175 \in {"value2_OF_MODEL"} |->
                                          [field40 |-> "2"]
                                      ] } |->
                                    ""
                                ]
                          ],
                          [
                            terminalArg181 \in
                              { {<<[ indexedArg182 \in {TRUE} |-> TRUE ]>>},
                                {<<[ indexedArg183 \in {FALSE} |-> FALSE ]>>} } |->
                              [
                                terminalArg184 \in
                                  {[
                                    indexedArg185 \in {"value1_OF_MODEL"} |->
                                      [field40 |-> "1"]
                                  ]} |->
                                  ""
                              ]
                          ],
                          [
                            terminalArg186 \in
                              { {<<[ indexedArg187 \in {TRUE} |-> TRUE ]>>},
                                {<<[ indexedArg188 \in {FALSE} |-> FALSE ]>>} } |->
                              [
                                terminalArg189 \in
                                  {[
                                    indexedArg190 \in {"value1_OF_MODEL"} |->
                                      [field40 |-> "1"]
                                  ]} |->
                                  ""
                              ]
                          ],
                          [
                            terminalArg191 \in
                              { {<<[ indexedArg192 \in {TRUE} |-> TRUE ]>>},
                                {<<[ indexedArg193 \in {FALSE} |-> FALSE ]>>} } |->
                              [
                                terminalArg194 \in
                                  {[
                                    indexedArg195 \in {"value1_OF_MODEL"} |->
                                      [field40 |-> "1"]
                                  ]} |->
                                  ""
                              ]
                          ],
                          [
                            terminalArg196 \in
                              { {<<[ indexedArg197 \in {TRUE} |-> TRUE ]>>},
                                {<<[ indexedArg198 \in {FALSE} |-> FALSE ]>>} } |->
                              [
                                terminalArg199 \in
                                  {[
                                    indexedArg200 \in {"value1_OF_MODEL"} |->
                                      [field40 |-> "1"]
                                  ]} |->
                                  ""
                              ]
                          ],
                          [
                            terminalArg201 \in
                              { {<<[ indexedArg202 \in {TRUE} |-> TRUE ]>>},
                                {<<[ indexedArg203 \in {FALSE} |-> FALSE ]>>} } |->
                              [
                                terminalArg204 \in
                                  {[
                                    indexedArg205 \in {"value1_OF_MODEL"} |->
                                      [field40 |-> "1"]
                                  ]} |->
                                  ""
                              ]
                          ] }:
                          FALSE)[
                          { <<[ indexedArg206 \in {TRUE} |-> TRUE ]>>,
                            <<[ indexedArg207 \in {FALSE} |-> FALSE ]>> }
                        ]
                      IN
                      [ terminalArg208 \in { "1", "2", "3" } |-> var0 ])[
                        ""
                      ]
                        ^ 1)
                    ] EXCEPT
                      !["field2"] = var0
                  ][
                    "field1"
                  ]
                  THEN [
                    terminalArg209 \in { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                      <<
                        [ indexedArg210 \in {"value1_OF_MODEL"} |-> <<TRUE>> ], [
                          indexedArg211 \in {"value2_OF_MODEL"} |->
                            <<FALSE>>
                        ]
                      >>
                  ]
                  ELSE [
                    terminalArg212 \in { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                      <<
                        [ indexedArg213 \in {"value1_OF_MODEL"} |-> <<TRUE>> ], [
                          indexedArg214 \in {"value2_OF_MODEL"} |->
                            <<FALSE>>
                        ]
                      >>
                  ])[
                    <<<<TRUE>>, <<FALSE>>>>
                  ]))[
                    "default_OF_MODEL"
                  ]})
              >>
            IN
            Tail(<<{<<TRUE>>}, {<<FALSE>>}>>))),
            <<{<<TRUE>>}, {<<FALSE>>}>>,
            <<{<<TRUE>>}, {<<FALSE>>}>>,
            <<{<<TRUE>>}, {<<FALSE>>}>> }][
        "field39"
      ]:
        FALSE)):
        step < 5 /\ var0' = 1 /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == IsFiniteSet({(label16 :: <<1, 2, 3>>)})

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
