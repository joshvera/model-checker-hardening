------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Str;
  *)
  var0

VARIABLE
  (*
    @type: { field0: <<Str>> };
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Seq(<<{ field2: MODEL }, (MODEL -> Str), <<Int>>>>)) => Bool);
*)
Act5(actionArg4) == var0' = ""

(*
  @type: (() => Bool);
*)
Init ==
  var0 \in { "", <<"1", "2", "3">>[1], "" }
    /\ var1 = [field0 |-> <<"">>]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam6 \in { (Head(<<
          [
            terminalArg7 \in
              { <<[field3 |-> [field4 |-> "value1_OF_MODEL"]]>>,
                <<[field3 |-> [field4 |-> "value2_OF_MODEL"]]>> } |->
              <<
                [
                  indexedArg8 \in {[ indexedArg9 \in {"1"} |-> 1 ]} |->
                    {<<"1", "value1_OF_MODEL", 1>>}
                ], [
                  indexedArg10 \in {[ indexedArg11 \in {"2"} |-> 2 ]} |->
                    {<<"2", "value2_OF_MODEL", 2>>}
                ], [
                  indexedArg12 \in {[ indexedArg13 \in {"3"} |-> 3 ]} |->
                    {<<"3", "value3_OF_MODEL", 3>>}
                ]
              >>
          ]
        >>[
          1
        ][
          <<
            [field3 |-> [field4 |-> "value1_OF_MODEL"]], [field3 |->
                [field4 |-> "value2_OF_MODEL"]]
          >>
        ])),
        [
          terminalArg14 \in
            { [ indexedArg15 \in {"1"} |-> 1 ],
              [ indexedArg16 \in {"2"} |-> 2 ],
              [ indexedArg17 \in {"3"} |-> 3 ] } |->
            { <<"1", "value1_OF_MODEL", 1>>,
              <<"2", "value2_OF_MODEL", 2>>,
              <<"3", "value3_OF_MODEL", 3>> }
        ],
        [
          terminalArg18 \in
            { [ indexedArg19 \in {"1"} |-> 1 ],
              [ indexedArg20 \in {"2"} |-> 2 ],
              [ indexedArg21 \in {"3"} |-> 3 ] } |->
            { <<"1", "value1_OF_MODEL", 1>>,
              <<"2", "value2_OF_MODEL", 2>>,
              <<"3", "value3_OF_MODEL", 3>> }
        ],
        [
          terminalArg22 \in
            { [ indexedArg23 \in {"1"} |-> 1 ],
              [ indexedArg24 \in {"2"} |-> 2 ],
              [ indexedArg25 \in {"3"} |-> 3 ] } |->
            { <<"1", "value1_OF_MODEL", 1>>,
              <<"2", "value2_OF_MODEL", 2>>,
              <<"3", "value3_OF_MODEL", 3>> }
        ],
        [
          terminalArg26 \in
            { [ indexedArg27 \in {"1"} |-> 1 ],
              [ indexedArg28 \in {"2"} |-> 2 ],
              [ indexedArg29 \in {"3"} |-> 3 ] } |->
            { <<"1", "value1_OF_MODEL", 1>>,
              <<"2", "value2_OF_MODEL", 2>>,
              <<"3", "value3_OF_MODEL", 3>> }
        ],
        [
          terminalArg30 \in
            { [ indexedArg31 \in {"1"} |-> 1 ],
              [ indexedArg32 \in {"2"} |-> 2 ],
              [ indexedArg33 \in {"3"} |-> 3 ] } |->
            { <<"1", "value1_OF_MODEL", 1>>,
              <<"2", "value2_OF_MODEL", 2>>,
              <<"3", "value3_OF_MODEL", 3>> }
        ] }
        \union { [
            indexedArg34 \in {[ indexedArg35 \in {"1"} |-> 1 ]} |->
              {<<"1", "value1_OF_MODEL", 1>>}
          ],
          [
            indexedArg36 \in {[ indexedArg37 \in {"2"} |-> 2 ]} |->
              {<<"2", "value2_OF_MODEL", 2>>}
          ],
          [
            indexedArg38 \in {[ indexedArg39 \in {"3"} |-> 3 ]} |->
              {<<"3", "value3_OF_MODEL", 3>>}
          ] }:
        step < 5
          /\ var0' = ""
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (IF FALSE => FALSE
  THEN [field1 |-> [ terminalArg2 \in { <<"1">>, <<"2">>, <<"3">> } |-> step ]]
  ELSE [field1 |-> [ terminalArg3 \in { <<"1">>, <<"2">>, <<"3">> } |-> 1 ]])[
    "field1"
  ][
    <<var0>>
  ]
    > step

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
