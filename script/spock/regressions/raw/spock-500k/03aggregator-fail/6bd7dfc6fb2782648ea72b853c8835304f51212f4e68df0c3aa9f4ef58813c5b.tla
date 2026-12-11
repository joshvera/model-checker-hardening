------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Str;
  *)
  var0

VARIABLE
  (*
    @type: { field0: ({ field1: MODEL } -> Seq(MODEL)), field12: <<{ field13: Bool }>>, field14: { field15: MODEL, field16: (Str -> MODEL) }, field2: Seq(Seq(Bool)), field3: { field4: Str }, field5: Set(Bool), field6: <<(MODEL -> MODEL), { field10: Int, field11: Bool, field7: Int, field8: Bool, field9: Bool }>> };
  *)
  var1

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
      \in (Head((SubSeq((LET (*
        @type: ((Bool) => Int);
      *)
      LocalOp51(parameter50) ==
        IF CHOOSE bound52 \in {
          (parameter50):
            mapped53 \in
              [
                arg54 \in
                  { [ terminalArg55 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ],
                    (IF IF (CASE CHOOSE bound56 \in LET (*
                        @type: ((Set(Seq(Set(Int)))) => Set(Bool));
                      *)
                      LocalOp58(parameter57) ==
                        {
                          filtered59 \in
                            {((CHOOSE bound60 \in {(Head(<<>>))}:
                              IsFiniteSet({
                                ({ "value1_OF_MODEL", "value2_OF_MODEL" }):
                                  mapped61 \in
                                    (LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp63 ==
                                      CHOOSE bound64 \in {(IF parameter50
                                      THEN LET (*
                                        @type: (() => { field38: Seq(Bool), field39: Str });
                                      *)
                                      LocalOp65 ==
                                        [field38 |-> <<TRUE, FALSE>>,
                                          field39 |-> ""]
                                      IN
                                      "default_OF_MODEL"
                                      ELSE [field40 |-> "default_OF_MODEL",
                                        field41 |-> bound60][
                                        "field40"
                                      ])}:
                                        bound64
                                          /= [field42 |-> "default_OF_MODEL"][
                                            "field42"
                                          ]
                                          => -1 >= 3
                                    IN
                                    LET (*
                                      @type: (() => Set((Str -> Str)));
                                    *)
                                    LocalOp66 ==
                                      {(label67 ::
                                        <<
                                          [ indexedArg68 \in {"1"} |-> "1" ], [
                                            indexedArg69 \in {"2"} |->
                                              "2"
                                          ], [ indexedArg70 \in {"3"} |-> "3" ]
                                        >>)[
                                        bound60
                                      ]}
                                    IN
                                    LET (*
                                      @type: (() => Seq(Bool));
                                    *)
                                    LocalOp71 ==
                                      LET (*
                                        @type: ((Int) => Seq(Bool));
                                      *)
                                      LocalOp73(parameter72) ==
                                        Append((Append(<<TRUE, FALSE>>, FALSE)),
                                        parameter50)
                                      IN
                                      <<TRUE, FALSE>>
                                    IN
                                    { [ indexedArg74 \in {"1"} |-> "1" ],
                                      [ indexedArg75 \in {"2"} |-> "2" ],
                                      [ indexedArg76 \in {"3"} |-> "3" ] }),
                                  mapped62 \in
                                    { [field34 |-> "value1_OF_MODEL",
                                        field35 |->
                                          [
                                            indexedArg77 \in {"value1_OF_MODEL"} |->
                                              "1"
                                          ],
                                        field36 |->
                                          <<
                                            [
                                              indexedArg78 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ]
                                          >>,
                                        field37 |-> 1],
                                      [field34 |-> "value2_OF_MODEL",
                                        field35 |->
                                          [
                                            indexedArg79 \in {"value2_OF_MODEL"} |->
                                              "2"
                                          ],
                                        field36 |->
                                          <<
                                            [
                                              indexedArg80 \in {"2"} |->
                                                "value2_OF_MODEL"
                                            ]
                                          >>,
                                        field37 |-> 2],
                                      [field34 |-> "value3_OF_MODEL",
                                        field35 |->
                                          [
                                            indexedArg81 \in {"value3_OF_MODEL"} |->
                                              "3"
                                          ],
                                        field36 |->
                                          <<
                                            [
                                              indexedArg82 \in {"3"} |->
                                                "value3_OF_MODEL"
                                            ]
                                          >>,
                                        field37 |-> 3] }
                              }))
                              = 1)}
                              \ { TRUE, FALSE }:
                            filtered59
                        }
                      IN
                      { TRUE, FALSE }:
                        parameter50
                        -> <<"default_OF_MODEL">>)
                      \notin { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                    THEN FALSE
                    ELSE parameter50
                    THEN [ terminalArg83 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ]
                    ELSE [ terminalArg84 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ]),
                    [ terminalArg85 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ],
                    [ terminalArg86 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ],
                    [ terminalArg87 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ],
                    [ terminalArg88 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ] } |->
                  [field33 |-> { TRUE, FALSE }]
              ][
                [ terminalArg89 \in { 1, 2, 3 } |-> <<<<1, 2, 3>>>> ]
              ][
                "field33"
              ]
        }:
          FALSE
        THEN 1
        ELSE 1
      IN
      <<
        { TRUE, FALSE }, [
          terminalArg90 \in
            { [field31 |-> "value1_OF_MODEL", field32 |-> "value1_OF_MODEL"],
              [field31 |-> "value2_OF_MODEL", field32 |-> "value2_OF_MODEL"] } |->
            [ terminalArg91 \in { TRUE, FALSE } |-> 1 ]
        ], <<<<<<<<{"1"}>>>>>>, <<<<<<{"2"}>>>>>>, <<<<<<{"3"}>>>>>>>>, "default_OF_MODEL",
        "default_OF_MODEL"
      >>)[
        3
      ][
        1
      ], 1, 1))))[
        1
      ][
        1
      ]
    /\ var1
      = [field0 |->
          [
            terminalArg92 \in
              { [field1 |-> "value1_OF_MODEL"], [field1 |-> "value2_OF_MODEL"] } |->
              <<"value1_OF_MODEL", "value2_OF_MODEL">>
          ],
        field2 |-> <<<<TRUE>>, <<FALSE>>>>,
        field3 |-> [field4 |-> ""],
        field5 |-> { TRUE, FALSE },
        field6 |->
          <<
            [
              terminalArg93 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                "default_OF_MODEL"
            ], [field7 |-> 1,
              field8 |-> FALSE,
              field9 |-> FALSE,
              field10 |-> 1,
              field11 |-> FALSE]
          >>,
        field12 |-> <<[field13 |-> FALSE]>>,
        field14 |->
          [field15 |-> "default_OF_MODEL",
            field16 |->
              [ terminalArg94 \in { "1", "2", "3" } |-> "default_OF_MODEL" ]]]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam95 \in {([
        [
          (Head((SubSeq((IF (label96 ::
            (<<
              [ indexedArg97 \in {{[field44 |-> 1]}} |-> TRUE ], [
                indexedArg98 \in {{[field44 |-> 2]}} |->
                  FALSE
              ], [ indexedArg99 \in {{[field44 |-> 3]}} |-> TRUE ]
            >>
              \o (label100 ::
                (SubSeq((Tail(<<
                  (CHOOSE bound101 \in label102 ::
                    {
                      ([
                        terminalArg174 \in
                          { {[field44 |-> 1]},
                            {[field44 |-> 2]},
                            {[field44 |-> 3]} } |->
                          mapped107
                      ]):
                        mapped103 \in
                          {(IF CHOOSE bound108 \in { (CHOOSE bound109 \in Head(<<
                              {TRUE}, {FALSE}
                            >>):
                              bound109),
                            ((label110 ::
                              (((CHOOSE bound111 \in { 1, 2 }: FALSE) - 1 \div 1)
                                * Len(<<TRUE, FALSE>>) ^ (1 \div 1)))
                              \notin { ((<<1>>[1] - 1 ^ 1)
                                  % [field7 |-> 1,
                                    field8 |-> FALSE,
                                    field9 |-> FALSE,
                                    field10 |-> 1,
                                    field11 |-> FALSE][
                                    "field7"
                                  ]),
                                (Head((Head(<<
                                  [ indexedArg112 \in {TRUE} |-> <<1>> ]
                                >>))[
                                  [field7 |-> 1,
                                    field8 |-> FALSE,
                                    field9 |-> FALSE,
                                    field10 |-> 1,
                                    field11 |-> FALSE][
                                    "field8"
                                  ]
                                ])) }
                              => [
                                (LET (*
                                  @type: ((<<Bool, Set(Int)>>, (Seq({ field49: Str, field50: Str }) -> (Set(Bool) -> { field51: MODEL, field52: Bool })), <<{ field53: Bool }>>) => ({ field46: Int } -> { field13: Bool }));
                                *)
                                LocalOp120(parameter117, parameter118, parameter119) ==
                                  CHOOSE bound121 \in { [
                                      indexedArg122 \in {[field46 |-> 1]} |->
                                        [field13 |-> TRUE]
                                    ],
                                    [
                                      indexedArg123 \in {[field46 |-> 2]} |->
                                        [field13 |-> FALSE]
                                    ] }:
                                    FALSE
                                IN
                                LET (*
                                  @type: (() => Seq({ field54: (MODEL -> Str) }));
                                *)
                                LocalOp124 ==
                                  <<
                                    [field54 |->
                                        [
                                          indexedArg125 \in {"value1_OF_MODEL"} |->
                                            "1"
                                        ]], [field54 |->
                                        [
                                          indexedArg126 \in {"value2_OF_MODEL"} |->
                                            "2"
                                        ]]
                                  >>
                                IN
                                [
                                  terminalArg127 \in
                                    { [field46 |-> 1], [field46 |-> 2] } |->
                                    [field13 |-> FALSE]
                                ]) EXCEPT
                                  ![IF CHOOSE bound113 \in { TRUE, FALSE }:
                                    FALSE
                                  THEN CHOOSE bound114 \in { [field46 |-> 1],
                                    [field46 |-> 2] }:
                                    FALSE
                                  ELSE <<[field46 |-> 1], [field46 |-> 2]>>[1]] =
                                    [
                                      terminalArg115 \in { "1", "2" } |->
                                        [
                                          terminalArg116 \in
                                            {[field47 |-> <<"value1_OF_MODEL">>,
                                              field48 |-> <<1>>]} |->
                                            [field13 |-> FALSE]
                                        ]
                                    ][
                                      var0
                                    ][
                                      [field47 |->
                                          <<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>,
                                        field48 |-> <<1, 2>>]
                                    ]
                              ][
                                (CASE [field55 |-> <<FALSE>>,
                                    field56 |->
                                      <<<<1, "", FALSE>>, "default_OF_MODEL">>,
                                    field57 |-> "default_OF_MODEL",
                                    field58 |-> <<"default_OF_MODEL">>][
                                    "field55"
                                  ][
                                    1
                                  ]
                                    -> [
                                      [
                                        terminalArg128 \in
                                          { [field59 |-> <<"1">>],
                                            [field59 |-> <<"2">>] } |->
                                          [field46 |-> 1]
                                      ][
                                        [field59 |-> <<"1", "2">>]
                                      ] EXCEPT
                                        !["field46"] = -1
                                    ]
                                  [] 1 > 1
                                    -> [
                                      terminalArg129 \in { TRUE, FALSE } |->
                                        [field46 |-> 1]
                                    ][
                                      ({ TRUE, FALSE } \subseteq { TRUE, FALSE })
                                    ])
                              ][
                                "field13"
                              ]),
                            (IsFiniteSet({ (CASE CHOOSE bound130 \in (Head(<<
                                  [
                                    indexedArg131 \in
                                      {{<<<<"value1_OF_MODEL">>>>}} |->
                                      {TRUE}
                                  ]
                                >>))[
                                  {<<<<"value1_OF_MODEL">>>>}
                                ]:
                                  [field62 |-> bound130, field63 |-> 1][
                                    "field63"
                                  ]
                                    < [
                                      terminalArg132 \in {"value1_OF_MODEL"} |->
                                        1
                                    ][
                                      "default_OF_MODEL"
                                    ]
                                  -> [
                                    (CHOOSE bound133 \in {[
                                      terminalArg134 \in
                                        {[field60 |-> 1,
                                          field61 |-> "value1_OF_MODEL"]} |->
                                        "default_OF_MODEL"
                                    ]}:
                                      FALSE) EXCEPT
                                      ![CHOOSE bound135 \in {[field60 |-> 1,
                                        field61 |-> "value1_OF_MODEL"]}
                                        \ {[field60 |-> 1,
                                          field61 |-> "value1_OF_MODEL"]}:
                                        <<FALSE>>[1]] =
                                        (CASE FALSE
                                            -> [field15 |-> "default_OF_MODEL",
                                              field16 |->
                                                [
                                                  terminalArg136 \in {"1"} |->
                                                    "default_OF_MODEL"
                                                ]]
                                          [] FALSE
                                            -> [field15 |-> "default_OF_MODEL",
                                              field16 |->
                                                [
                                                  terminalArg137 \in {"1"} |->
                                                    "default_OF_MODEL"
                                                ]]
                                          [] OTHER
                                            -> [field15 |-> "default_OF_MODEL",
                                              field16 |->
                                                [
                                                  terminalArg138 \in {"1"} |->
                                                    "default_OF_MODEL"
                                                ]])[
                                          "field15"
                                        ]
                                  ]),
                              (label139 ::
                                <<
                                  [
                                    terminalArg140 \in
                                      {[field60 |-> 1,
                                        field61 |-> "value1_OF_MODEL"]} |->
                                      "default_OF_MODEL"
                                  ]
                                >>)[
                                1
                              ] })),
                            (Head(((IF FALSE
                            THEN label141 ::
                              (CHOOSE bound142 \in { <<
                                  [field64 |-> "value1_OF_MODEL"], <<TRUE>>
                                >>,
                                <<[field64 |-> "value2_OF_MODEL"], <<FALSE>>>> }:
                                FALSE)[
                                2
                              ]
                            ELSE (IF FALSE
                            THEN [
                              terminalArg143 \in { TRUE, FALSE } |->
                                [
                                  terminalArg144 \in
                                    {[ indexedArg145 \in {TRUE} |-> TRUE ]} |->
                                    <<TRUE>>
                                ]
                            ]
                            ELSE [
                              terminalArg146 \in { TRUE, FALSE } |->
                                [
                                  terminalArg147 \in
                                    {[ indexedArg148 \in {TRUE} |-> TRUE ]} |->
                                    <<TRUE>>
                                ]
                            ])[
                              (IsFiniteSet({ [
                                  indexedArg149 \in
                                    {[
                                      indexedArg150 \in {"1"} |->
                                        [ indexedArg151 \in {1} |-> TRUE ]
                                    ]} |->
                                    1
                                ],
                                [
                                  indexedArg152 \in
                                    {[
                                      indexedArg153 \in {"2"} |->
                                        [ indexedArg154 \in {2} |-> FALSE ]
                                    ]} |->
                                    2
                                ] }))
                            ][
                              [ terminalArg155 \in { TRUE, FALSE } |-> FALSE ]
                            ])
                              \o <<>>))),
                            (LET (*
                              @type: ((<<<<{ field65: Int, field66: Int, field67: Int }, Str>>, { field68: Int }>>, Seq(MODEL)) => Bool);
                            *)
                            LocalOp158(parameter156, parameter157) ==
                              Head((label159 ::
                                (label160 ::
                                  (Head(<<<<<<TRUE>>>>, <<<<FALSE>>>>>>))))[
                                1
                              ])
                            IN
                            LET (*
                              @type: ((Bool, Bool) => MODEL);
                            *)
                            LocalOp163(parameter161, parameter162) ==
                              label164 :: "model165_OF_MODEL"
                            IN
                            LET (*
                              @type: ((Int) => Set(Str));
                            *)
                            LocalOp167(parameter166) == { var0, var0 }
                            IN
                            [field71 |->
                                [field69 |-> { "1", "2" },
                                  field70 |-> "default_OF_MODEL"],
                              field72 |-> <<TRUE, FALSE>>,
                              field73 |-> FALSE][
                              "field72"
                            ][
                              (-Head(<<<<1>>, <<2>>>>[1]))
                            ]) }:
                            FALSE
                          THEN "default_OF_MODEL"
                          ELSE "default_OF_MODEL")},
                        mapped104 \in { "value1_OF_MODEL", "value2_OF_MODEL" },
                        mapped105 \in
                          { {[
                              indexedArg168 \in
                                {[ indexedArg169 \in {TRUE} |-> TRUE ]} |->
                                <<"1">>
                            ]},
                            {[
                              indexedArg170 \in
                                {[ indexedArg171 \in {FALSE} |-> FALSE ]} |->
                                <<"2">>
                            ]},
                            {[
                              indexedArg172 \in
                                {[ indexedArg173 \in {TRUE} |-> TRUE ]} |->
                                <<"3">>
                            ]} },
                        mapped106 \in
                          { [field45 |-> "value1_OF_MODEL"],
                            [field45 |-> "value2_OF_MODEL"] },
                        mapped107 \in { TRUE, FALSE }
                    }:
                    FALSE), [
                    terminalArg175 \in
                      { {[field44 |-> 1]}, {[field44 |-> 2]}, {[field44 |-> 3]} } |->
                      FALSE
                  ], [
                    terminalArg176 \in
                      { {[field44 |-> 1]}, {[field44 |-> 2]}, {[field44 |-> 3]} } |->
                      FALSE
                  ], [
                    terminalArg177 \in
                      { {[field44 |-> 1]}, {[field44 |-> 2]}, {[field44 |-> 3]} } |->
                      FALSE
                  ], [
                    terminalArg178 \in
                      { {[field44 |-> 1]}, {[field44 |-> 2]}, {[field44 |-> 3]} } |->
                      FALSE
                  ]
                >>)), 1, 1)))))[
            1
          ][
            { [field44 |-> 1], [field44 |-> 2], [field44 |-> 3] }
          ]
          THEN <<
            <<[field43 |-> <<"1">>]>>, <<[field43 |-> <<"2">>]>>, <<
              [field43 |-> <<"3">>]
            >>
          >>
          ELSE <<
            <<[field43 |-> <<"1">>]>>, <<[field43 |-> <<"2">>]>>, <<
              [field43 |-> <<"3">>]
            >>
          >>), 1, 1)))) EXCEPT
            ![1] = [field43 |-> <<"1", "2", "3">>]
        ][
          1
        ] EXCEPT
          !["field43"] = <<"1", "2", "3">>
      ][
        "field43"
      ]
        \o <<"1", "2", "3">>
        \in { <<"1">>, <<"2">>, <<"3">> })}:
        step < 5
          /\ var0' \in { "1", "2", "3" }
          /\ UNCHANGED var1
          /\ step' = step + 1
          /\ FALSE)
      \/ (step < 5
        /\ var0'
          = (CHOOSE bound179 \in { <<
              (LET (*
                @type: (() => Int);
              *)
              LocalOp180 == [field75 |-> 1]["field75"] + 1
              IN
              [field74 |-> var0])
            >>[
              1
            ],
            [field74 |-> ""],
            [field74 |-> var0],
            [field74 |-> ""],
            [field74 |-> var0],
            [field74 |-> ""],
            [field74 |-> var0] }:
            FALSE)[
            "field74"
          ]
        /\ UNCHANGED var1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Int
    \in (LET (*
      @type: (({ field17: Seq(Str) }, MODEL) => Set(Set(Int)));
    *)
    LocalOp4(parameter2, parameter3) ==
      UNION ({ {},
        { { (CASE step
                > (CHOOSE bound5 \in (LET (*
                  @type: ((MODEL, MODEL, MODEL, Seq(Bool), MODEL, Str) => <<MODEL, Int>>);
                *)
                LocalOp12(parameter6, parameter7, parameter8, parameter9, parameter10,
                parameter11) ==
                  <<parameter6, step>>
                IN
                LET (*
                  @type: (() => MODEL);
                *)
                LocalOp13 ==
                  [ terminalArg14 \in {"1"} |-> "default_OF_MODEL" ][
                    (IF (CHOOSE bound15 \in (CASE Head((Head((IF ~(parameter3
                        \in {[
                          (CHOOSE bound16 \in {[
                            [field15 |-> parameter3,
                              field16 |->
                                [
                                  terminalArg17 \in {"1"} |->
                                    "default_OF_MODEL"
                                ]] EXCEPT
                              !["field15"] =
                                LET (*
                                  @type: ((Bool, Str) => { field19: { field20: (Bool -> Bool), field21: (Bool -> Int), field22: <<MODEL>> }, field23: Str, field24: ({ field25: Str, field26: Int, field27: Str } -> { field28: Bool, field29: MODEL }) });
                                *)
                                LocalOp20(parameter18, parameter19) ==
                                  <<
                                    [field19 |->
                                        [field20 |->
                                            [ indexedArg21 \in {TRUE} |-> TRUE ],
                                          field21 |->
                                            [ indexedArg22 \in {TRUE} |-> 1 ],
                                          field22 |-> <<"value1_OF_MODEL">>],
                                      field23 |-> "1",
                                      field24 |->
                                        [
                                          indexedArg23 \in
                                            {[field25 |-> "1",
                                              field26 |-> 1,
                                              field27 |-> "1"]} |->
                                            [field28 |-> TRUE,
                                              field29 |-> "value1_OF_MODEL"]
                                        ]]
                                  >>[
                                    1
                                  ]
                                IN
                                LET (*
                                  @type: (() => MODEL);
                                *)
                                LocalOp24 ==
                                  LET (*
                                    @type: (() => Seq(MODEL));
                                  *)
                                  LocalOp25 == <<"value1_OF_MODEL">>
                                  IN
                                  LET (*
                                    @type: (({ field30: Seq((Str -> Str)) }) => MODEL);
                                  *)
                                  LocalOp27(parameter26) == parameter3
                                  IN
                                  "default_OF_MODEL"
                                IN
                                <<"value1_OF_MODEL">>[step]
                          ]}:
                            (label28(bound16) :: {parameter3})
                              \subseteq (IF step <= (label29(bound16) :: 1)
                              THEN (Head(<<<<{"value1_OF_MODEL"}>>>>))[1]
                              ELSE IF step <= 1
                              THEN {parameter3}
                              ELSE DOMAIN ([
                                terminalArg30 \in {"value1_OF_MODEL"} |->
                                  "default_OF_MODEL"
                              ]))) EXCEPT
                            !["field15"] = "model31_OF_MODEL"
                        ][
                          "field15"
                        ]})
                      THEN label32 ::
                        <<
                          (LET (*
                            @type: ((Seq((<<Bool, Bool, Bool, MODEL>> -> (Bool -> MODEL)))) => (((Bool -> Int) -> Bool) -> MODEL));
                          *)
                          LocalOp34(parameter33) ==
                            IF ~((step
                              \div (LET (*
                                @type: (() => Int);
                              *)
                              LocalOp35 == 1
                              IN
                              LET (*@type: (() => Int); *) LocalOp36 == step IN
                              1))
                              * ((LET (*
                                @type: ((Seq(<<MODEL>>), Set(Bool)) => (<<Bool, Seq(Str), MODEL, Int>> -> Set(Bool)));
                              *)
                              LocalOp39(parameter37, parameter38) ==
                                [
                                  terminalArg40 \in
                                    {<<TRUE, <<"1">>, "value1_OF_MODEL", 1>>} |->
                                    parameter38
                                ]
                              IN
                              LET (*@type: (() => Int); *) LocalOp41 == step IN
                              1)
                                * (LET (*
                                  @type: ((Set(Set(Str))) => Int);
                                *)
                                LocalOp43(parameter42) == step
                                IN
                                1))
                              >= step)
                            THEN [
                              terminalArg44 \in
                                {[
                                  indexedArg45 \in
                                    {[ indexedArg46 \in {TRUE} |-> 1 ]} |->
                                    TRUE
                                ]} |->
                                parameter3
                            ]
                            ELSE [
                              terminalArg47 \in
                                {[
                                  indexedArg48 \in
                                    {[ indexedArg49 \in {TRUE} |-> 1 ]} |->
                                    TRUE
                                ]} |->
                                "default_OF_MODEL"
                            ]
                          IN
                          <<<<TRUE>>, <<<<"1", TRUE>>>>>>)[
                            1
                          ]
                        >>
                      ELSE <<<<TRUE>>>>))))
                        -> <<{TRUE}>>)[
                      1
                    ]:
                      bound15)
                      = FALSE
                    THEN <<"1">>
                    ELSE <<"1">>)[
                      step
                    ]
                  ]
                IN
                [field18 |-> {1}])[
                  "field18"
                ]:
                  FALSE)
                -> 1),
            step,
            1 },
          { 1, 2, 3 },
          { 1, 2, 3 } },
        { {1}, {2}, {3} },
        { {1}, {2}, {3} },
        { {1}, {2}, {3} },
        { {1}, {2}, {3} },
        { {1}, {2}, {3} } })
    IN
    { {1}, {2}, {3} })
      \ { {1}, {2}, {3} }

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
