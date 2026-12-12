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
      [] [field27 |->
          [field19 |-> [field20 |-> "default_OF_MODEL", field21 |-> 1],
            field22 |-> <<"default_OF_MODEL", "default_OF_MODEL">>],
        field28 |->
          [
            terminalArg12 \in
              { [field23 |-> 1, field24 |-> TRUE],
                [field23 |-> 2, field24 |-> FALSE],
                [field23 |-> 3, field24 |-> TRUE] } |->
              actionArg8
          ],
        field29 |->
          [
            terminalArg13 \in { <<TRUE>>, <<FALSE>> } |->
              [field25 |-> actionArg9, field26 |-> 1]
          ],
        field30 |-> actionArg10,
        field31 |-> <<[field18 |-> 1]>>][
        "field31"
      ][
        1
      ][
        "field18"
      ]
        <= (label14 ::
          (LET (*
            @type: (() => Int);
          *)
          LocalOp15 ==
            (CASE Len([
                (Append((SubSeq(<<
                  {[ indexedArg16 \in {1} |-> [field32 |-> 1] ]}, {[
                    indexedArg17 \in {2} |->
                      [field32 |-> 2]
                  ]}, {[ indexedArg18 \in {3} |-> [field32 |-> 3] ]}
                >>, ((1 % (Cardinality({ 1, 2, 3 }) - 1)) ^ 1), 1)), { [
                    indexedArg19 \in {1} |->
                      [field32 |-> 1]
                  ],
                  [ indexedArg20 \in {2} |-> [field32 |-> 2] ],
                  [ indexedArg21 \in {3} |-> [field32 |-> 3] ] })) EXCEPT
                  ![1] =
                    { [ indexedArg22 \in {1} |-> [field32 |-> 1] ],
                      [ indexedArg23 \in {2} |-> [field32 |-> 2] ],
                      [ indexedArg24 \in {3} |-> [field32 |-> 3] ] }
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
        LocalOp25 ==
          (IF (~(IF ~(CASE ~Head((CHOOSE bound26 \in {
                filtered27 \in
                  (CHOOSE bound28 \in [
                    terminalArg29 \in
                      { [field36 |-> TRUE], [field36 |-> FALSE] } |->
                      { {<<TRUE>>}, {<<FALSE>>} }
                  ][
                    [field36 |-> FALSE]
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
          THEN [field35 |->
              [ terminalArg30 \in { "1", "2", "3" } |-> <<"1", "2", "3">> ]]
          ELSE [field35 |->
              [ terminalArg31 \in { "1", "2", "3" } |-> <<"1", "2", "3">> ]])[
            "field35"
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
              terminalArg32 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                <<FALSE>>
            ], [field33 |-> 1, field34 |-> <<{<<TRUE>>}, {<<FALSE>>}>>]
          >>)[
        2
      ][
        "field34"
      ]
        \o <<{<<TRUE>>}, {<<FALSE>>}>>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ Act11(((CASE IF ~((CASE (CASE (CHOOSE bound33 \in { (IF label34 ::
                    (Head((Tail(<<>>))[
                      (Head((Tail((CASE label35 ::
                          (CHOOSE bound36 \in (label37 ::
                            <<
                              {((label38 ::
                                <<
                                  [ indexedArg39 \in {1} |-> TRUE ], [
                                    indexedArg40 \in {2} |->
                                      FALSE
                                  ], [ indexedArg41 \in {3} |-> TRUE ]
                                >>[
                                  1
                                ])[
                                (CHOOSE bound42 \in {1}: 1 < bound42)
                              ]
                                => FALSE)}
                            >>)[
                            (((1
                              % (Cardinality({[
                                terminalArg43 \in { <<1>>, <<2>>, <<3>> } |->
                                  1
                              ][
                                <<1, 2, 3>>
                              ]})
                                - (label44 ::
                                  (Cardinality({ "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL",
                                    "default_OF_MODEL" })))))
                              % (Head(<<<<1>>, <<2>>, <<3>>>>))[
                                (SubSeq(<<>>, (CASE FALSE -> [field43 |-> 1]
                                  [] FALSE -> [field43 |-> 1]
                                  [] FALSE -> [field43 |-> 1]
                                  [] FALSE -> [field43 |-> 1]
                                  [] OTHER -> [field43 |-> 1])[
                                  "field43"
                                ], 1))[
                                  1
                                ]
                              ])
                              \div (CASE CHOOSE bound45 \in { ((IF FALSE
                                  THEN <<"1", "2">>
                                  ELSE <<"1", "2">>)[
                                    (1 - 1)
                                  ]
                                    \in {(CHOOSE bound46 \in { "1", "2" }: FALSE)}),
                                  ({ (\E q47 \in {TRUE}: q47), <<TRUE>>[1] }
                                    \in { {TRUE}, {FALSE} }),
                                  FALSE,
                                  FALSE }:
                                  FALSE
                                  -> 1))
                          ]:
                            bound36)
                          -> <<1, 2, 3>>)))))
                    ]))[
                      "field40"
                    ]
                  THEN [field37 |-> FALSE, field38 |-> FALSE]
                  ELSE [field37 |-> FALSE, field38 |-> FALSE])[
                    "field37"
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
