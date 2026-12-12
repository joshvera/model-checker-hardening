------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => { field0: (Int -> MODEL), field1: Set((MODEL -> Bool)) });
*)
Op1 ==
  label2 ::
    (Head((label3 ::
      [
        arg4 \in
          CASE [ terminalArg5 \in { <<TRUE>>, <<FALSE>> } |-> 1 ][
              <<TRUE, FALSE>>
            ]
              <= 1
              -> { "value1_OF_MODEL", "value2_OF_MODEL" } |->
          <<
            [field0 |-> [ indexedArg6 \in {1} |-> "value1_OF_MODEL" ],
              field1 |-> {[ indexedArg7 \in {"value1_OF_MODEL"} |-> TRUE ]}], [field0 |->
                [ indexedArg8 \in {2} |-> "value2_OF_MODEL" ],
              field1 |-> {[ indexedArg9 \in {"value2_OF_MODEL"} |-> FALSE ]}], [field0 |->
                [ indexedArg10 \in {3} |-> "value3_OF_MODEL" ],
              field1 |-> {[ indexedArg11 \in {"value3_OF_MODEL"} |-> TRUE ]}]
          >>
      ][
        "default_OF_MODEL"
      ])))

(*
  @type: (() => Bool);
*)
Act13 == var0' = FALSE

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in <<
        Int, { (LET (*@type: (() => Bool); *) LocalOp14 == FALSE IN FALSE),
          FALSE,
          FALSE,
          FALSE,
          FALSE,
          FALSE,
          FALSE }, { <<1, TRUE, TRUE, "1", TRUE, "value1_OF_MODEL">>,
          <<2, FALSE, FALSE, "2", FALSE, "value2_OF_MODEL">>,
          <<3, TRUE, TRUE, "3", TRUE, "value3_OF_MODEL">> }
      >>[
        2
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam15 \in { (Head((IF <<
          (label16 ::
            (LET (*
              @type: ((Seq(Bool), Set(Seq(Int))) => <<{ field5: (Set(Set(Str)) -> Str) }>>);
            *)
            LocalOp19(parameter17, parameter18) ==
              [
                (CASE { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                    \subseteq { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                    -> <<
                      [field5 |->
                          [
                            terminalArg20 \in { {{"1"}}, {{"2"}}, {{"3"}} } |->
                              ""
                          ]]
                    >>) EXCEPT
                  ![1] =
                    [field5 |->
                        [
                          terminalArg21 \in { {{"1"}}, {{"2"}}, {{"3"}} } |->
                            ""
                        ]]
              ]
            IN
            <<
              [field5 |->
                  [ terminalArg22 \in { {{"1"}}, {{"2"}}, {{"3"}} } |-> "" ]]
            >>)[
              1
            ])[
            "field5"
          ]
        >>[
          1
        ]
          /= [ terminalArg23 \in { {{"1"}}, {{"2"}}, {{"3"}} } |-> "" ]
          => var0
        THEN <<
          [
            terminalArg24 \in { [field4 |-> TRUE], [field4 |-> FALSE] } |->
              <<
                <<
                  [
                    indexedArg25 \in {TRUE} |->
                      [
                        indexedArg26 \in
                          {<<{[ indexedArg27 \in {1} |-> "1" ]}>>} |->
                          [field3 |-> TRUE]
                      ]
                  ]
                >>, <<
                  [
                    indexedArg28 \in {FALSE} |->
                      [
                        indexedArg29 \in
                          {<<{[ indexedArg30 \in {2} |-> "2" ]}>>} |->
                          [field3 |-> FALSE]
                      ]
                  ]
                >>, <<
                  [
                    indexedArg31 \in {TRUE} |->
                      [
                        indexedArg32 \in
                          {<<{[ indexedArg33 \in {3} |-> "3" ]}>>} |->
                          [field3 |-> TRUE]
                      ]
                  ]
                >>
              >>
          ]
        >>
        ELSE <<
          [
            terminalArg34 \in { [field4 |-> TRUE], [field4 |-> FALSE] } |->
              <<
                <<
                  [
                    indexedArg35 \in {TRUE} |->
                      [
                        indexedArg36 \in
                          {<<{[ indexedArg37 \in {1} |-> "1" ]}>>} |->
                          [field3 |-> TRUE]
                      ]
                  ]
                >>, <<
                  [
                    indexedArg38 \in {FALSE} |->
                      [
                        indexedArg39 \in
                          {<<{[ indexedArg40 \in {2} |-> "2" ]}>>} |->
                          [field3 |-> FALSE]
                      ]
                  ]
                >>, <<
                  [
                    indexedArg41 \in {TRUE} |->
                      [
                        indexedArg42 \in
                          {<<{[ indexedArg43 \in {3} |-> "3" ]}>>} |->
                          [field3 |-> TRUE]
                      ]
                  ]
                >>
              >>
          ]
        >>)[
          1
        ][
          [field4 |-> FALSE]
        ])
          \o <<
            [
              indexedArg44 \in {TRUE} |->
                [
                  indexedArg45 \in {<<{[ indexedArg46 \in {1} |-> "1" ]}>>} |->
                    [field3 |-> TRUE]
                ]
            ], [
              indexedArg47 \in {FALSE} |->
                [
                  indexedArg48 \in {<<{[ indexedArg49 \in {2} |-> "2" ]}>>} |->
                    [field3 |-> FALSE]
                ]
            ], [
              indexedArg50 \in {TRUE} |->
                [
                  indexedArg51 \in {<<{[ indexedArg52 \in {3} |-> "3" ]}>>} |->
                    [field3 |-> TRUE]
                ]
            ]
          >>)[
          1
        ][
          var0
        ][
          <<
            {[ indexedArg53 \in {1} |-> "1" ]}, {[
              indexedArg54 \in {2} |->
                "2"
            ]}, {[ indexedArg55 \in {3} |-> "3" ]}
          >>
        ],
        [field3 |-> FALSE],
        [field3 |-> var0] }:
        step < 5 /\ var0' = FALSE /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  { (var0
      => (\E q12 \in CASE var0
          -> { (Head(<<
              <<
                <<
                  1, 1, 1, <<1, [field2 |-> TRUE]>>, "1", TRUE, {"value1_OF_MODEL"},
                  "value1_OF_MODEL"
                >>
              >>, <<
                <<
                  2, 2, 2, <<2, [field2 |-> FALSE]>>, "2", FALSE, {"value2_OF_MODEL"},
                  "value2_OF_MODEL"
                >>
              >>
            >>[
              step
            ])),
            <<
              1, step, 1, <<step, [field2 |-> var0]>>, "", FALSE, { "value1_OF_MODEL",
                "value2_OF_MODEL" }, "default_OF_MODEL"
            >>,
            <<
              1, step, 1, <<step, [field2 |-> var0]>>, "", FALSE, { "value1_OF_MODEL",
                "value2_OF_MODEL" }, "default_OF_MODEL"
            >>,
            <<
              1, step, 1, <<step, [field2 |-> var0]>>, "", FALSE, { "value1_OF_MODEL",
                "value2_OF_MODEL" }, "default_OF_MODEL"
            >> }:
        var0)),
    FALSE,
    var0,
    FALSE,
    var0,
    FALSE }
    /= { TRUE, FALSE }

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
