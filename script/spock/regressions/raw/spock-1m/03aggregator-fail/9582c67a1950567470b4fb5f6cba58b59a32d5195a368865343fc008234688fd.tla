------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(Set(<<Bool>>));
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, Str, Bool) => Bool);
*)
Act11(actionArg8, actionArg9, actionArg10) ==
  var0'
    = (CASE actionArg10 -> var0
      [] [field23 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        field24 |->
          [field20 |-> [field19 |-> <<[field18 |-> 1]>>],
            field21 |->
              <<
                [ terminalArg12 \in { "1", "2", "3" } |-> actionArg8 ], "default_OF_MODEL",
                "default_OF_MODEL", 1
              >>,
            field22 |-> actionArg10],
        field25 |->
          <<
            [ indexedArg13 \in {1} |-> "1" ], [ indexedArg14 \in {2} |-> "2" ], [
              indexedArg15 \in {3} |->
                "3"
            ]
          >>,
        field26 |-> FALSE][
        "field24"
      ][
        "field20"
      ][
        "field19"
      ][
        1
      ][
        "field18"
      ]
        <= (label16 ::
          (LET (*
            @type: (() => Int);
          *)
          LocalOp17 ==
            (CASE Len((CASE actionArg10
                  -> (IF (label18 :: [field28 |-> 1]["field28"]) < 1
                  THEN [field27 |->
                      [
                        terminalArg19 \in { TRUE, FALSE } |->
                          <<
                            {[ indexedArg20 \in {"1"} |-> TRUE ]}, {[
                              indexedArg21 \in {"2"} |->
                                FALSE
                            ]}, {[ indexedArg22 \in {"3"} |-> TRUE ]}
                          >>
                      ]]
                  ELSE [field27 |->
                      [
                        terminalArg23 \in { TRUE, FALSE } |->
                          <<
                            {[ indexedArg24 \in {"1"} |-> TRUE ]}, {[
                              indexedArg25 \in {"2"} |->
                                FALSE
                            ]}, {[ indexedArg26 \in {"3"} |-> TRUE ]}
                          >>
                      ]])[
                    "field27"
                  ])[
                actionArg8
              ])
                >= 1
                -> 1)
              % 1
          IN
          <<<<1>>, <<2>>, <<3>>>>))[
          1
        ][
          1
        ]
        -> <<{<<TRUE>>}, {<<FALSE>>}>>)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (CASE (IF TRUE
        THEN LET (*
          @type: (() => Str);
        *)
        LocalOp27 ==
          (IF (~(IF ~(CASE ~Head((CHOOSE bound28 \in {
                filtered29 \in
                  (CHOOSE bound30 \in [
                    terminalArg31 \in
                      { [field32 |-> TRUE], [field32 |-> FALSE] } |->
                      { {<<TRUE>>}, {<<FALSE>>} }
                  ][
                    [field32 |-> FALSE]
                  ]:
                    FALSE):
                  FALSE
              }:
                FALSE))
                -> FALSE)
          THEN FALSE
          ELSE FALSE)
            <=> FALSE)
            <=> FALSE
          THEN [field31 |->
              [ terminalArg32 \in { "1", "2", "3" } |-> <<"1", "2", "3">> ]]
          ELSE [field31 |->
              [ terminalArg33 \in { "1", "2", "3" } |-> <<"1", "2", "3">> ]])[
            "field31"
          ][
            ""
          ][
            1
          ]
        IN
        1
        ELSE 1)
          \div 1
          >= 1
          -> <<
            [
              terminalArg34 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                <<FALSE>>
            ], [field29 |-> 1, field30 |-> <<{<<TRUE>>}, {<<FALSE>>}>>]
          >>)[
        2
      ][
        "field30"
      ]
        \o <<{<<TRUE>>}, {<<FALSE>>}>>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ Act11(((CASE IF ~((CASE (CASE (CHOOSE bound35 \in { (IF label36 ::
                    (Head((Tail(<<>>))[
                      (Head((Tail((CASE label37 ::
                          (CHOOSE bound38 \in (label39 ::
                            <<
                              {((label40 ::
                                <<
                                  [ indexedArg41 \in {1} |-> TRUE ], [
                                    indexedArg42 \in {2} |->
                                      FALSE
                                  ], [ indexedArg43 \in {3} |-> TRUE ]
                                >>[
                                  1
                                ])[
                                (CHOOSE bound44 \in {1}: 1 < bound44)
                              ]
                                => FALSE)}
                            >>)[
                            (((1
                              % (Cardinality({[
                                terminalArg45 \in { <<1>>, <<2>>, <<3>> } |->
                                  1
                              ][
                                <<1, 2, 3>>
                              ]})
                                - (label46 ::
                                  (Cardinality({ "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL" })))))
                              % (Head(<<<<1>>, <<2>>, <<3>>>>))[
                                (SubSeq(<<>>, (CASE FALSE -> [field39 |-> 1]
                                  [] FALSE -> [field39 |-> 1]
                                  [] FALSE -> [field39 |-> 1]
                                  [] FALSE -> [field39 |-> 1]
                                  [] OTHER -> [field39 |-> 1])[
                                  "field39"
                                ], 1))[
                                  1
                                ]
                              ])
                              \div (CASE CHOOSE bound47 \in { ((IF FALSE
                                  THEN <<"1", "2">>
                                  ELSE <<"1", "2">>)[
                                    (1 - 1)
                                  ]
                                    \in {(CHOOSE bound48 \in { "1", "2" }: FALSE)}),
                                  ({ (\E q49 \in {TRUE}: q49), <<TRUE>>[1] }
                                    \in { {TRUE}, {FALSE} }),
                                  FALSE,
                                  FALSE }:
                                  FALSE
                                  -> 1))
                          ]:
                            bound38)
                          -> <<1, 2, 3>>)))))
                    ]))[
                      "field36"
                    ]
                  THEN [field33 |-> FALSE, field34 |-> FALSE]
                  ELSE [field33 |-> FALSE, field34 |-> FALSE])[
                    "field33"
                  ],
                  FALSE,
                  FALSE,
                  FALSE,
                  FALSE,
                  FALSE }:
                  FALSE)
                  \notin { TRUE, FALSE }
                  -> FALSE)
              -> 1)
            > 1)
            => FALSE
          THEN FALSE
          ELSE FALSE
            -> 1)
          >= 1), "", FALSE)
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  IsFiniteSet((CASE (CASE (label1 :: (step < step))
        => (IF label2 ::
            (CHOOSE bound3 \in { [
                arg4 \in
                  {(CASE FALSE
                      -> [field12 |-> step,
                        field13 |-> FALSE,
                        field14 |-> <<<<TRUE>>, <<FALSE>>>>,
                        field15 |-> FALSE,
                        field16 |-> 1,
                        field17 |->
                          [
                            terminalArg5 \in
                              { <<TRUE, "value1_OF_MODEL">>,
                                <<FALSE, "value2_OF_MODEL">> } |->
                              FALSE
                          ]]
                    [] TRUE
                      -> [field12 |-> step,
                        field13 |-> FALSE,
                        field14 |-> <<<<TRUE>>, <<FALSE>>>>,
                        field15 |-> FALSE,
                        field16 |-> 1,
                        field17 |->
                          [
                            terminalArg6 \in
                              { <<TRUE, "value1_OF_MODEL">>,
                                <<FALSE, "value2_OF_MODEL">> } |->
                              FALSE
                          ]])} |->
                  [field8 |-> <<<<TRUE>>, <<FALSE>>>>,
                    field9 |-> FALSE,
                    field10 |-> step,
                    field11 |-> ""]
              ][
                [field12 |-> 1,
                  field13 |-> FALSE,
                  field14 |-> <<<<TRUE>>, <<FALSE>>>>,
                  field15 |-> FALSE,
                  field16 |-> step,
                  field17 |->
                    [
                      terminalArg7 \in
                        { <<TRUE, "value1_OF_MODEL">>,
                          <<FALSE, "value2_OF_MODEL">> } |->
                        FALSE
                    ]]
              ],
              [field8 |-> <<<<TRUE>>, <<FALSE>>>>,
                field9 |-> FALSE,
                field10 |-> 1,
                field11 |-> ""],
              [field8 |-> <<<<TRUE>>, <<FALSE>>>>,
                field9 |-> FALSE,
                field10 |-> step,
                field11 |-> ""] }:
              FALSE)[
              "field9"
            ]
          THEN [field3 |-> FALSE,
            field4 |-> [field1 |-> FALSE, field2 |-> <<"1", "2", "3">>],
            field5 |->
              <<
                <<1, "value1_OF_MODEL">>, <<2, "value2_OF_MODEL">>, <<
                  3, "value3_OF_MODEL"
                >>
              >>,
            field6 |-> <<<<FALSE, FALSE, FALSE>>>>,
            field7 |-> FALSE]
          ELSE [field3 |-> FALSE,
            field4 |-> [field1 |-> FALSE, field2 |-> <<"1", "2", "3">>],
            field5 |->
              <<
                <<1, "value1_OF_MODEL">>, <<2, "value2_OF_MODEL">>, <<
                  3, "value3_OF_MODEL"
                >>
              >>,
            field6 |-> <<<<FALSE, FALSE, FALSE>>>>,
            field7 |-> FALSE])[
            "field3"
          ]
        -> FALSE)
      => FALSE
      -> { [field0 |-> "1"], [field0 |-> "2"], [field0 |-> "3"] }))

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
