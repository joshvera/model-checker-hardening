------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: MODEL;
  *)
  var0

VARIABLE
  (*
    @type: Seq(Bool);
  *)
  var1

VARIABLE
  (*
    @type: (Int -> <<Int>>);
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, (Str -> (<<Int, Str, Str>> -> <<Str>>))) => Bool);
*)
Act5(actionArg3, actionArg4) ==
  var0' = "default_OF_MODEL"
    \/ (var0'
        \in [field0 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
          field1 |-> [ terminalArg6 \in { TRUE, FALSE } |-> actionArg3 ]][
          "field0"
        ]
      \/ var0' = "default_OF_MODEL")

(*
  @type: (() => Bool);
*)
Init ==
  var0 = "default_OF_MODEL"
    /\ var1
      = <<
        <<
          (\A q7 \in { (Head(<<
              <<[field2 |-> <<<<TRUE>>>>]>>, <<[field2 |-> <<<<FALSE>>>>]>>
            >>[
              1
            ]))[
              "field2"
            ],
            <<<<TRUE>>, <<FALSE>>>>,
            <<<<TRUE>>, <<FALSE>>>> }:
            FALSE), FALSE, FALSE, FALSE
        >>[
          1
        ]
      >>
    /\ var2 = [ terminalArg8 \in { 1, 2, 3 } |-> <<1>> ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ Act5((IF [
          arg9 \in
            { (IF Head((Head([
                (label10 ::
                  [
                    terminalArg11 \in
                      { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                      <<<<TRUE>>, <<FALSE>>>>
                  ]) EXCEPT
                  ![(LET (*
                    @type: (() => Bool);
                  *)
                  LocalOp12 ==
                    ""
                      \in UNION ({ (label13 ::
                          (CASE (CASE CHOOSE bound14 \in { FALSE, FALSE, FALSE }:
                                FALSE
                                -> [
                                  terminalArg15 \in
                                    { <<1, <<1>>>>, <<2, <<2>>>>, <<3, <<3>>>> } |->
                                    [
                                      terminalArg16 \in {<<TRUE>>} |->
                                        <<FALSE, "">>
                                    ]
                                ])
                              \in { [
                                  indexedArg17 \in {<<1, <<1>>>>} |->
                                    [
                                      indexedArg18 \in {<<TRUE>>} |->
                                        <<TRUE, "1">>
                                    ]
                                ],
                                [
                                  indexedArg19 \in {<<2, <<2>>>>} |->
                                    [
                                      indexedArg20 \in {<<FALSE>>} |->
                                        <<FALSE, "2">>
                                    ]
                                ],
                                [
                                  indexedArg21 \in {<<3, <<3>>>>} |->
                                    [
                                      indexedArg22 \in {<<TRUE>>} |->
                                        <<TRUE, "3">>
                                    ]
                                ] }
                              -> { "1", "2", "3" })),
                        { "1", "2", "3" },
                        { "1", "2", "3" },
                        { "1", "2", "3" },
                        { "1", "2", "3" } }
                        \intersect { {"1"}, {"2"}, {"3"} })
                  IN
                  Head(<<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>))] =
                    <<<<TRUE>>, <<FALSE>>>>
              ][
                <<"default_OF_MODEL">>
              ])))
              THEN ""
              ELSE ""),
              "",
              "",
              "" } |->
            1
        ][
          ""
        ]
          < 1
        THEN FALSE
        ELSE FALSE), [
          terminalArg23 \in { "1", "2", "3" } |->
            [
              terminalArg24 \in
                { <<1, "1", "1">>, <<2, "2", "2">>, <<3, "3", "3">> } |->
                <<"">>
            ]
        ])
        /\ UNCHANGED (<<var1, var2>>)
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv == TRUE

(*
  @type: (() => Bool);
*)
Fairness == TRUE

(*
  @type: (() => Bool);
*)
Spec == Init /\ []([Next]_(<<var0, var1, var2, step>>)) /\ Fairness

(*
  @type: (() => Bool);
*)
Prop == TRUE

(*
  @type: (() => Bool);
*)
Liveness == Fairness => Prop

================================================================================
