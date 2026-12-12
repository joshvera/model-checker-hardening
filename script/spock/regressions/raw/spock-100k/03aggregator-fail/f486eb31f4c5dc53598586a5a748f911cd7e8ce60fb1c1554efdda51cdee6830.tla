------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set((Bool -> Int));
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
      \in {
        ({ [ indexedArg39 \in {TRUE} |-> 1 ],
          [ indexedArg40 \in {FALSE} |-> 2 ],
          [ indexedArg41 \in {TRUE} |-> 3 ] }):
          mapped25 \in
            Head((Tail((IF IsFiniteSet(Nat)
            THEN label29 :: <<>>
            ELSE [
              <<{TRUE}, {FALSE}>> EXCEPT
                ![-((LET (*
                  @type: ((Set(Bool), { field19: Str, field20: ((MODEL -> Bool) -> Int) }, ((Bool) => Int)) => { field21: Set(Str), field22: Int, field23: <<<<MODEL, Bool, Bool, Int>>, { field24: MODEL }>> });
                *)
                LocalOp33(parameter30, parameter31, parameter32(_)) ==
                  [field21 |-> { "1", "2", "3" },
                    field22 |-> 1,
                    field23 |->
                      <<
                        <<"default_OF_MODEL", FALSE, FALSE, 1>>, [field24 |->
                            "default_OF_MODEL"]
                      >>]
                IN
                1)
                  % 1)] =
                  { TRUE, FALSE }
            ])))),
          mapped26 \in
            { {[ indexedArg34 \in {{"value1_OF_MODEL"}} |-> {TRUE} ]},
              {[ indexedArg35 \in {{"value2_OF_MODEL"}} |-> {FALSE} ]} },
          mapped27 \in
            { [field15 |-> <<"1">>],
              [field15 |-> <<"2">>],
              [field15 |-> <<"3">>] },
          mapped28 \in
            { <<
                1, [ indexedArg36 \in {"1"} |-> {1} ], [field16 |-> 1,
                  field17 |-> "value1_OF_MODEL",
                  field18 |-> 1]
              >>,
              <<
                2, [ indexedArg37 \in {"2"} |-> {2} ], [field16 |-> 2,
                  field17 |-> "value2_OF_MODEL",
                  field18 |-> 2]
              >>,
              <<
                3, [ indexedArg38 \in {"3"} |-> {3} ], [field16 |-> 3,
                  field17 |-> "value3_OF_MODEL",
                  field18 |-> 3]
              >> }
      }
        \intersect { {[ indexedArg42 \in {TRUE} |-> 1 ]},
          {[ indexedArg43 \in {FALSE} |-> 2 ]},
          {[ indexedArg44 \in {TRUE} |-> 3 ]} }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in (label45 ::
            (UNION (IF [
                (label46 ::
                  [
                    (LET (*
                      @type: (() => (Bool -> { field25: Set(Set(Int)), field26: Bool }));
                    *)
                    LocalOp47 ==
                      (CASE label48 ::
                          (label49 ::
                            (Head((IF (LET (*
                              @type: (() => Bool);
                            *)
                            LocalOp50 ==
                              [
                                (label51 ::
                                  (Head((Tail((Append(<<>>, [field30 |-> 1])))))))
                                  EXCEPT
                                  !["field30"] = 0
                              ]
                                = [field30 |->
                                    label52 ::
                                      (-(((label53 ::
                                        (Head(<<
                                          [field31 |-> 1], [field31 |-> 2], [field31 |->
                                              3]
                                        >>)))[
                                        "field31"
                                      ]
                                        % (Head(<<1, 2, 3>>)
                                          * (LET (*
                                            @type: (((Set(Str) -> (Str -> { field32: Str, field33: Str }))) => Int);
                                          *)
                                          LocalOp55(parameter54) == 1
                                          IN
                                          1))
                                          \div (Tail(<<1, 2, 3>>))[
                                            [field34 |-> 1]["field34"]
                                          ])
                                        \div (Head((IF \E q56 \in { 1, 2, 3 }:
                                          FALSE
                                        THEN <<>>
                                        ELSE <<1, 2, 3>>))
                                          \div ((IF FALSE <=> FALSE
                                          THEN Cardinality({ 1, 2, 3 })
                                          ELSE IF FALSE THEN 1 ELSE 1)
                                            * (-(1 - 1))))))]
                                => (LET (*
                                  @type: (() => <<Int, Bool, Seq(<<MODEL>>), Set(Set(Str))>>);
                                *)
                                LocalOp57 ==
                                  CHOOSE bound58 \in { (label59 ::
                                      [
                                        (LET (*
                                          @type: ((MODEL) => <<<<Int, Bool, Seq(<<MODEL>>), Set(Set(Str))>>>>);
                                        *)
                                        LocalOp61(parameter60) ==
                                          <<
                                            <<
                                              1, FALSE, <<
                                                <<"value1_OF_MODEL">>, <<
                                                  "value2_OF_MODEL"
                                                >>
                                              >>, { {"1"}, {"2"}, {"3"} }
                                            >>
                                          >>
                                        IN
                                        <<
                                          <<
                                            1, FALSE, <<
                                              <<"value1_OF_MODEL">>, <<
                                                "value2_OF_MODEL"
                                              >>
                                            >>, { {"1"}, {"2"}, {"3"} }
                                          >>
                                        >>)[
                                          1
                                        ] EXCEPT
                                          ![4] =
                                            IF FALSE
                                            THEN {{ "1", "2", "3" }}
                                            ELSE {
                                              filtered62 \in
                                                { {"1"}, {"2"}, {"3"} }:
                                                FALSE
                                            }
                                      ]),
                                    [
                                      terminalArg63 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        <<
                                          <<
                                            1, TRUE, <<<<"value1_OF_MODEL">>>>, {{"1"}}
                                          >>, <<
                                            2, FALSE, <<<<"value2_OF_MODEL">>>>,
                                            {{"2"}}
                                          >>, <<
                                            3, TRUE, <<<<"value3_OF_MODEL">>>>, {{"3"}}
                                          >>
                                        >>
                                    ][
                                      (CASE FALSE
                                          -> [field35 |-> "default_OF_MODEL"]
                                        [] FALSE
                                          -> [field35 |-> "default_OF_MODEL"]
                                        [] FALSE
                                          -> [field35 |-> "default_OF_MODEL"])[
                                        "field35"
                                      ]
                                    ][
                                      (CASE 1 <= 1
                                          -> [
                                            terminalArg64 \in
                                              { [
                                                  indexedArg65 \in
                                                    {[
                                                      indexedArg66 \in {"1"} |->
                                                        TRUE
                                                    ]} |->
                                                    TRUE
                                                ],
                                                [
                                                  indexedArg67 \in
                                                    {[
                                                      indexedArg68 \in {"2"} |->
                                                        FALSE
                                                    ]} |->
                                                    FALSE
                                                ],
                                                [
                                                  indexedArg69 \in
                                                    {[
                                                      indexedArg70 \in {"3"} |->
                                                        TRUE
                                                    ]} |->
                                                    TRUE
                                                ] } |->
                                              [
                                                terminalArg71 \in
                                                  { TRUE, FALSE } |->
                                                  1
                                              ]
                                          ][
                                            [
                                              terminalArg72 \in
                                                { [
                                                    indexedArg73 \in {"1"} |->
                                                      TRUE
                                                  ],
                                                  [
                                                    indexedArg74 \in {"2"} |->
                                                      FALSE
                                                  ],
                                                  [
                                                    indexedArg75 \in {"3"} |->
                                                      TRUE
                                                  ] } |->
                                                FALSE
                                            ]
                                          ])[
                                        FALSE
                                      ]
                                    ],
                                    <<
                                      1, FALSE, <<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>, { {"1"}, {"2"}, {"3"} }
                                    >>,
                                    <<
                                      1, FALSE, <<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>, { {"1"}, {"2"}, {"3"} }
                                    >>,
                                    <<
                                      1, FALSE, <<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>, { {"1"}, {"2"}, {"3"} }
                                    >> }
                                    \intersect { <<
                                        1, TRUE, <<<<"value1_OF_MODEL">>>>, {{"1"}}
                                      >>,
                                      <<
                                        2, FALSE, <<<<"value2_OF_MODEL">>>>, {{"2"}}
                                      >>,
                                      <<
                                        3, TRUE, <<<<"value3_OF_MODEL">>>>, {{"3"}}
                                      >> }:
                                    FALSE
                                IN
                                <<
                                  1, FALSE, <<
                                    <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  >>, { {"1"}, {"2"}, {"3"} }
                                >>)[
                                  2
                                ]
                            IN
                            [field29 |-> FALSE])[
                              "field29"
                            ]
                            THEN <<1, 2, 3>>
                            ELSE <<1, 2, 3>>))
                              <= 1))
                          -> [
                            terminalArg76 \in
                              { [field28 |-> {1}],
                                [field28 |-> {2}],
                                [field28 |-> {3}] } |->
                              <<
                                [field27 |->
                                    [
                                      indexedArg77 \in {TRUE} |->
                                        [field25 |-> {{1}}, field26 |-> TRUE]
                                    ]], [field27 |->
                                    [
                                      indexedArg78 \in {FALSE} |->
                                        [field25 |-> {{2}}, field26 |-> FALSE]
                                    ]], [field27 |->
                                    [
                                      indexedArg79 \in {TRUE} |->
                                        [field25 |-> {{3}}, field26 |-> TRUE]
                                    ]]
                              >>
                          ])[
                        [field28 |-> { 1, 2, 3 }]
                      ][
                        1
                      ][
                        "field27"
                      ]
                    IN
                    [
                      terminalArg80 \in { TRUE, FALSE } |->
                        [field25 |-> { {1}, {2}, {3} }, field26 |-> FALSE]
                    ])[
                      FALSE
                    ] EXCEPT
                      !["field26"] = FALSE
                  ]) EXCEPT
                  !["field25"] = { {1}, {2}, {3} }
              ][
                "field26"
              ]
            THEN { {{[ indexedArg81 \in {TRUE} |-> 1 ]}},
              {{[ indexedArg82 \in {FALSE} |-> 2 ]}},
              {{[ indexedArg83 \in {TRUE} |-> 3 ]}} }
            ELSE { {{[ indexedArg84 \in {TRUE} |-> 1 ]}},
              {{[ indexedArg85 \in {FALSE} |-> 2 ]}},
              {{[ indexedArg86 \in {TRUE} |-> 3 ]}} })))
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Head(((LET (*
    @type: (() => Seq(Bool));
  *)
  LocalOp1 ==
    [
      arg2 \in
        CASE { [
              terminalArg3 \in { TRUE, FALSE } |->
                [
                  terminalArg4 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                    [field0 |->
                        [field1 |->
                            [
                              terminalArg5 \in
                                { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                ""
                            ]]]
                ]
            ][
              (label6 ::
                (Head((IF Head((<<>>
                  \o (LET (*
                    @type: (((((Set(Bool) -> Str)) => { field5: <<Str>>, field6: Int, field7: { field8: Str } }), Int, <<Str>>) => { field2: MODEL, field3: Seq(Seq(Bool)), field4: Bool });
                  *)
                  LocalOp10(parameter7(_), parameter8, parameter9) ==
                    label11 ::
                      (LET (*
                        @type: (({ field10: { field11: (Int -> Int), field12: Int, field13: Bool, field14: (Str -> MODEL) } }, MODEL, (MODEL -> (Seq(Int) -> Bool))) => { field9: { field2: MODEL, field3: Seq(Seq(Bool)), field4: Bool } });
                      *)
                      LocalOp15(parameter12, parameter13, parameter14) ==
                        [field9 |->
                            Head((IF LET (*
                              @type: ((Bool) => Bool);
                            *)
                            LocalOp17(parameter16) == parameter16
                            IN
                            FALSE
                            THEN <<
                              [field2 |-> "value1_OF_MODEL",
                                field3 |-> <<<<TRUE>>>>,
                                field4 |-> TRUE], [field2 |-> "value2_OF_MODEL",
                                field3 |-> <<<<FALSE>>>>,
                                field4 |-> FALSE]
                            >>
                            ELSE <<
                              [field2 |-> "value1_OF_MODEL",
                                field3 |-> <<<<TRUE>>>>,
                                field4 |-> TRUE], [field2 |-> "value2_OF_MODEL",
                                field3 |-> <<<<FALSE>>>>,
                                field4 |-> FALSE]
                            >>))]
                      IN
                      [field9 |->
                          [field2 |-> "default_OF_MODEL",
                            field3 |-> <<<<TRUE>>, <<FALSE>>>>,
                            field4 |-> FALSE]])[
                        "field9"
                      ]
                  IN
                  [field2 |-> "default_OF_MODEL",
                    field3 |-> <<<<TRUE>>, <<FALSE>>>>,
                    field4 |-> FALSE])[
                    "field3"
                  ]))
                  \in { <<TRUE>>, <<FALSE>> }
                THEN <<<<TRUE>>, <<FALSE>>>>
                ELSE <<<<TRUE>>, <<FALSE>>>>)[
                  step
                ])))
            ][
              "default_OF_MODEL"
            ],
            [field0 |->
                [field1 |->
                    [
                      terminalArg18 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        ""
                    ]]],
            [field0 |->
                [field1 |->
                    [
                      terminalArg19 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        ""
                    ]]],
            [field0 |->
                [field1 |->
                    [
                      terminalArg20 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        ""
                    ]]] }
            \subseteq { [field0 |->
                  [field1 |-> [ indexedArg21 \in {"value1_OF_MODEL"} |-> "1" ]]],
              [field0 |->
                  [field1 |-> [ indexedArg22 \in {"value2_OF_MODEL"} |-> "2" ]]],
              [field0 |->
                  [field1 |-> [ indexedArg23 \in {"value3_OF_MODEL"} |-> "3" ]]]
            }
            -> { "1", "2", "3" } |->
        <<
          [
            terminalArg24 \in
              { <<TRUE, "value1_OF_MODEL">>, <<FALSE, "value2_OF_MODEL">> } |->
              <<TRUE, FALSE>>
          ], 1
        >>
    ][
      ""
    ][
      1
    ][
      <<FALSE, "default_OF_MODEL">>
    ]
  IN
  SubSeq(<<TRUE, FALSE>>, step, 1))))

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
