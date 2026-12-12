------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(Int);
  *)
  var0

VARIABLE
  (*
    @type: Str;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Seq((Str -> { field0: Int })), MODEL) => <<Bool>>);
*)
Op4(parameter2, parameter3) ==
  (Head(<<
    (CHOOSE bound5 \in [field1 |-> { <<<<<<TRUE>>>>>>, <<<<<<FALSE>>>>>> },
      field2 |->
        [
          terminalArg6 \in { <<1, TRUE>>, <<2, FALSE>>, <<3, TRUE>> } |->
            FALSE
        ]][
      "field1"
    ]:
      FALSE), <<<<<<TRUE>>>>, <<<<FALSE>>>>>>, <<<<<<TRUE>>>>, <<<<FALSE>>>>>>
  >>))[
    1
  ][
    1
  ]

(*
  @type: (() => Bool);
*)
Init ==
  var0 = Int \union Head(<<<<{1}, {2}, {3}>>>>[1])
    /\ var1
      \in ({ (Head((CASE (1 + 1) - 1 <= 1 <=> FALSE => FALSE
            -> <<"1", "2", "3">>))),
        "",
        "",
        "",
        "",
        "" }
        \ { "1", "2", "3" })
        \intersect { "1", "2", "3" }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var1'
          = (label34 ::
            (LET (*
              @type: (() => Str);
            *)
            LocalOp35 ==
              (CHOOSE bound36 \in Head((SubSeq((Append((Tail((label37 ::
                (Append((label38 ::
                  (IF LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp39 ==
                    0
                      < -((Len(((IF <<
                        (4 - Head((Append((Append(<<1, 2, 3>>, 1)), 1))) <= 1)
                      >>[
                        1
                      ]
                      THEN <<<<TRUE>>, <<FALSE>>>>
                      ELSE <<<<TRUE>>, <<FALSE>>>>)
                        \o <<<<TRUE>>, <<FALSE>>>>))
                        \div 1)
                        * 1)
                  IN
                  FALSE
                  THEN <<
                    <<
                      {[field4 |-> "1",
                        field5 |-> <<TRUE>>,
                        field6 |-> [ indexedArg40 \in {"1"} |-> TRUE ]]}, {[field4 |->
                          "2",
                        field5 |-> <<FALSE>>,
                        field6 |-> [ indexedArg41 \in {"2"} |-> FALSE ]]}, {[field4 |->
                          "3",
                        field5 |-> <<TRUE>>,
                        field6 |-> [ indexedArg42 \in {"3"} |-> TRUE ]]}
                    >>
                  >>
                  ELSE <<
                    <<
                      {[field4 |-> "1",
                        field5 |-> <<TRUE>>,
                        field6 |-> [ indexedArg43 \in {"1"} |-> TRUE ]]}, {[field4 |->
                          "2",
                        field5 |-> <<FALSE>>,
                        field6 |-> [ indexedArg44 \in {"2"} |-> FALSE ]]}, {[field4 |->
                          "3",
                        field5 |-> <<TRUE>>,
                        field6 |-> [ indexedArg45 \in {"3"} |-> TRUE ]]}
                    >>
                  >>)[
                    1
                  ]), { [field4 |-> "1",
                    field5 |-> <<TRUE>>,
                    field6 |-> [ indexedArg46 \in {"1"} |-> TRUE ]],
                  [field4 |-> "2",
                    field5 |-> <<FALSE>>,
                    field6 |-> [ indexedArg47 \in {"2"} |-> FALSE ]],
                  [field4 |-> "3",
                    field5 |-> <<TRUE>>,
                    field6 |-> [ indexedArg48 \in {"3"} |-> TRUE ]] }))))), { [field4 |->
                    "1",
                  field5 |-> <<TRUE>>,
                  field6 |-> [ indexedArg49 \in {"1"} |-> TRUE ]],
                [field4 |-> "2",
                  field5 |-> <<FALSE>>,
                  field6 |-> [ indexedArg50 \in {"2"} |-> FALSE ]],
                [field4 |-> "3",
                  field5 |-> <<TRUE>>,
                  field6 |-> [ indexedArg51 \in {"3"} |-> TRUE ]] })), 1, 1))):
                FALSE)[
                "field4"
              ]
            IN
            var1))
        /\ UNCHANGED var0
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (LET (*
    @type: (() => Seq(((Int -> MODEL) -> (Str -> Str))));
  *)
  LocalOp7 ==
    CHOOSE bound8 \in (CASE (label9 ::
        [
          (IF TRUE \/ (CASE step < 1 -> FALSE)
          THEN <<
            [
              terminalArg10 \in { 1, 2, 3 } |->
                [ terminalArg11 \in { 1, 2, 3 } |-> FALSE ]
            ], FALSE
          >>
          ELSE <<
            [
              terminalArg12 \in { 1, 2, 3 } |->
                [ terminalArg13 \in { 1, 2, 3 } |-> FALSE ]
            ], FALSE
          >>) EXCEPT
            ![1] =
              [
                terminalArg14 \in { 1, 2, 3 } |->
                  [ terminalArg15 \in { 1, 2, 3 } |-> FALSE ]
              ]
        ][
          2
        ])
        <=> FALSE
        -> { <<
            [
              indexedArg16 \in {[ indexedArg17 \in {1} |-> "value1_OF_MODEL" ]} |->
                [ indexedArg18 \in {"1"} |-> "1" ]
            ]
          >>,
          <<
            [
              indexedArg19 \in {[ indexedArg20 \in {2} |-> "value2_OF_MODEL" ]} |->
                [ indexedArg21 \in {"2"} |-> "2" ]
            ]
          >>,
          <<
            [
              indexedArg22 \in {[ indexedArg23 \in {3} |-> "value3_OF_MODEL" ]} |->
                [ indexedArg24 \in {"3"} |-> "3" ]
            ]
          >> })
      \ { <<
          [
            indexedArg25 \in {[ indexedArg26 \in {1} |-> "value1_OF_MODEL" ]} |->
              [ indexedArg27 \in {"1"} |-> "1" ]
          ]
        >>,
        <<
          [
            indexedArg28 \in {[ indexedArg29 \in {2} |-> "value2_OF_MODEL" ]} |->
              [ indexedArg30 \in {"2"} |-> "2" ]
          ]
        >>,
        <<
          [
            indexedArg31 \in {[ indexedArg32 \in {3} |-> "value3_OF_MODEL" ]} |->
              [ indexedArg33 \in {"3"} |-> "3" ]
          ]
        >> }:
      FALSE
  IN
  [field3 |-> FALSE])[
    "field3"
  ]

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
