------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: Set(Set((Bool -> Bool)));
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Str);
*)
Op2 ==
  (Append(<<[field0 |-> <<"1">>], [field0 |-> <<"2">>], [field0 |-> <<"3">>]>>[
    1
  ][
    "field0"
  ], ""))[
    1
  ]

(*
  @type: (() => Bool);
*)
Act4 ==
  var0'
    \in (Head(<<
      [field4 |-> { 1, 2, 3 }, field5 |-> { {1}, {2}, {3} }], [field4 |->
          { 1, 2, 3 },
        field5 |-> { {1}, {2}, {3} }], [field4 |-> { 1, 2, 3 },
        field5 |-> { {1}, {2}, {3} }]
    >>))[
      "field4"
    ]

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in Int
        \intersect (IF [field6 |-> "", field7 |-> FALSE]["field7"]
        THEN { 1, 2, 3 }
        ELSE { 1, 2, 3 })
    /\ var1
      = { {[ indexedArg5 \in {TRUE} |-> TRUE ]},
        {[ indexedArg6 \in {FALSE} |-> FALSE ]} }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam7 \in { (IF Head((label8 ::
          <<
            <<<<var0, "default_OF_MODEL">>, FALSE>>, <<
              [field8 |-> <<TRUE>>], [field8 |-> <<FALSE>>]
            >>, [field9 |-> { TRUE, FALSE }]
          >>[
            2
          ][
            1
          ])[
          "field8"
        ])
        THEN <<"value1_OF_MODEL", "value2_OF_MODEL">>
        ELSE <<"value1_OF_MODEL", "value2_OF_MODEL">>),
        <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        <<"value1_OF_MODEL", "value2_OF_MODEL">> }:
        step < 5
          /\ var0' = 1
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  ~([
    [
      terminalArg3 \in { TRUE, FALSE } |->
        [field1 |-> <<TRUE, FALSE>>,
          field2 |-> <<1, 2, 3>>,
          field3 |-> <<FALSE>>]
    ][
      FALSE
    ] EXCEPT
      !["field1"] = <<TRUE, FALSE>>
  ][
    "field3"
  ][
    1
  ])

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
