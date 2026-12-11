------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: MODEL;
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
Act2 == var0' = "default_OF_MODEL"

(*
  @type: ((Set(Set(Set(Bool))), { field0: Int }, Bool, Str) => Bool);
*)
Act7(actionArg3, actionArg4, actionArg5, actionArg6) ==
  var0'
    \in [
      terminalArg8 \in
        { [ indexedArg9 \in {{TRUE}} |-> TRUE ],
          [ indexedArg10 \in {{FALSE}} |-> FALSE ] } |->
        { "value1_OF_MODEL", "value2_OF_MODEL" }
    ][
      [ terminalArg11 \in { {TRUE}, {FALSE} } |-> actionArg5 ]
    ]

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {(CASE -(IF {} \subseteq Int THEN 1 ELSE 1) /= 1 -> "default_OF_MODEL")}
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam12 \in { (Tail(<<<<1>>, <<2>>, <<3>>>>[
          [
            (LET (*
              @type: (() => (Int -> Int));
            *)
            LocalOp13 ==
              Head((Append((label14 ::
                [
                  (IF -Cardinality({[field1 |->
                      [
                        terminalArg15 \in { "1", "2", "3" } |->
                          [field2 |-> var0]
                      ]]})
                    >= 1
                  THEN [
                    terminalArg16 \in
                      { {[
                          indexedArg17 \in {{"1"}} |->
                            [ indexedArg18 \in {"1"} |-> "1" ]
                        ]},
                        {[
                          indexedArg19 \in {{"2"}} |->
                            [ indexedArg20 \in {"2"} |-> "2" ]
                        ]},
                        {[
                          indexedArg21 \in {{"3"}} |->
                            [ indexedArg22 \in {"3"} |-> "3" ]
                        ]} } |->
                      <<
                        [ indexedArg23 \in {1} |-> 1 ], [
                          indexedArg24 \in {2} |->
                            2
                        ], [ indexedArg25 \in {3} |-> 3 ]
                      >>
                  ]
                  ELSE [
                    terminalArg26 \in
                      { {[
                          indexedArg27 \in {{"1"}} |->
                            [ indexedArg28 \in {"1"} |-> "1" ]
                        ]},
                        {[
                          indexedArg29 \in {{"2"}} |->
                            [ indexedArg30 \in {"2"} |-> "2" ]
                        ]},
                        {[
                          indexedArg31 \in {{"3"}} |->
                            [ indexedArg32 \in {"3"} |-> "3" ]
                        ]} } |->
                      <<
                        [ indexedArg33 \in {1} |-> 1 ], [
                          indexedArg34 \in {2} |->
                            2
                        ], [ indexedArg35 \in {3} |-> 3 ]
                      >>
                  ]) EXCEPT
                    ![{ [
                        indexedArg36 \in {{"1"}} |->
                          [ indexedArg37 \in {"1"} |-> "1" ]
                      ],
                      [
                        indexedArg38 \in {{"2"}} |->
                          [ indexedArg39 \in {"2"} |-> "2" ]
                      ],
                      [
                        indexedArg40 \in {{"3"}} |->
                          [ indexedArg41 \in {"3"} |-> "3" ]
                      ] }] =
                      <<
                        [ indexedArg42 \in {1} |-> 1 ], [
                          indexedArg43 \in {2} |->
                            2
                        ], [ indexedArg44 \in {3} |-> 3 ]
                      >>
                ][
                  { [
                      indexedArg45 \in {{"1"}} |->
                        [ indexedArg46 \in {"1"} |-> "1" ]
                    ],
                    [
                      indexedArg47 \in {{"2"}} |->
                        [ indexedArg48 \in {"2"} |-> "2" ]
                    ],
                    [
                      indexedArg49 \in {{"3"}} |->
                        [ indexedArg50 \in {"3"} |-> "3" ]
                    ] }
                ]), [ terminalArg51 \in { 1, 2, 3 } |-> 1 ])))
            IN
            [ terminalArg52 \in { 1, 2, 3 } |-> 1 ]) EXCEPT
              ![1] = 1
          ][
            1
          ]
        ])),
        <<1, 2, 3>> }:
        step < 5 /\ var0' = "default_OF_MODEL" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  <<
      (label1 ::
        ({ [ (Append(<<"1", "2", "3">>, "")) EXCEPT ![step] = "" ],
          <<"1", "2", "3">>,
          <<"1", "2", "3">>,
          <<"1", "2", "3">>,
          <<"1", "2", "3">>,
          <<"1", "2", "3">> }
          \union { <<"1">>, <<"2">>, <<"3">> })), <<FALSE>>, 1, <<
        "value1_OF_MODEL", "value2_OF_MODEL"
      >>
    >>[
      2
    ][
      1
    ]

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
