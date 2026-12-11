------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: <<Set(Bool)>>;
  *)
  var0

VARIABLE
  (*
    @type: Seq(Bool);
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => MODEL);
*)
Op2 == label3 :: "default_OF_MODEL"

(*
  @type: (() => Set(MODEL));
*)
Op4 == {"model5_OF_MODEL"}

(*
  @type: ((<<((Int -> Int) -> Bool)>>) => Bool);
*)
Act19(actionArg18) ==
  var1'
    \in { (IF \A q20 \in (label21 ::
        <<
          [
            (Append([field7 |->
                <<
                  [field6 |-> "value1_OF_MODEL"], [field6 |-> "value2_OF_MODEL"]
                >>][
              "field7"
            ], [field6 |-> "default_OF_MODEL"])) EXCEPT
              ![1] = [field6 |-> "default_OF_MODEL"]
          ][
            1
          ], { 1, 2, 3 }
        >>)[
        2
      ]:
        FALSE
      THEN var1
      ELSE <<TRUE, FALSE>>),
      var1 }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {
        (<<{ TRUE, FALSE }>>):
          mapped22 \in {},
          mapped23 \in
            [
              terminalArg24 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                { <<<<{"1"}>>>>, <<<<{"2"}>>>>, <<<<{"3"}>>>> }
            ][
              "default_OF_MODEL"
            ]
      }
    /\ var1 = <<TRUE, FALSE>>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          = (IF LET (*
            @type: (() => Bool);
          *)
          LocalOp25 ==
            [
              terminalArg26 \in
                { [field12 |-> {1}], [field12 |-> {2}], [field12 |-> {3}] } |->
                "default_OF_MODEL"
            ]
              \notin {[
                [
                  (Head((CASE ((LET (*
                      @type: (({ field15: Bool }) => (Bool -> Str));
                    *)
                    LocalOp28(parameter27) ==
                      <<
                        [field16 |-> <<{"1"}>>,
                          field17 |-> [ indexedArg29 \in {TRUE} |-> "1" ]], [field16 |->
                            <<{"2"}>>,
                          field17 |-> [ indexedArg30 \in {FALSE} |-> "2" ]], [field16 |->
                            <<{"3"}>>,
                          field17 |-> [ indexedArg31 \in {TRUE} |-> "3" ]]
                      >>[
                        1
                      ][
                        "field17"
                      ]
                    IN
                    SubSeq(<<[field14 |-> TRUE], [field14 |-> FALSE]>>, 1, 1)))[
                      1
                    ][
                      "field14"
                    ]
                      -> <<
                        [field13 |->
                            [
                              terminalArg32 \in { "1", "2", "3" } |->
                                "default_OF_MODEL"
                            ]], <<
                          <<
                            [
                              indexedArg33 \in {[field12 |-> {1}]} |->
                                "value1_OF_MODEL"
                            ]
                          >>, <<
                            [
                              indexedArg34 \in {[field12 |-> {2}]} |->
                                "value2_OF_MODEL"
                            ]
                          >>, <<
                            [
                              indexedArg35 \in {[field12 |-> {3}]} |->
                                "value3_OF_MODEL"
                            ]
                          >>
                        >>
                      >>)[
                    2
                  ])) EXCEPT
                    ![1] =
                      [
                        terminalArg36 \in
                          { [field12 |-> {1}],
                            [field12 |-> {2}],
                            [field12 |-> {3}] } |->
                          "default_OF_MODEL"
                      ]
                ] EXCEPT
                  ![1] =
                    [
                      terminalArg37 \in
                        { [field12 |-> {1}],
                          [field12 |-> {2}],
                          [field12 |-> {3}] } |->
                        "default_OF_MODEL"
                    ]
              ][
                1
              ]}
          IN
          FALSE
          THEN var0
          ELSE <<{ TRUE, FALSE }>>)
        /\ UNCHANGED var1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (label6 ::
    (CASE (LET (*
        @type: (({ field1: Int }) => (Seq(Str) -> Bool));
      *)
      LocalOp8(parameter7) ==
        CASE IsFiniteSet((label9 ::
            { [
                [
                  terminalArg11 \in
                    { [field2 |-> "1", field3 |-> "1"],
                      [field2 |-> "2", field3 |-> "2"],
                      [field2 |-> "3", field3 |-> "3"] } |->
                    FALSE
                ] EXCEPT
                  ![label10 ::
                    [field4 |-> [field2 |-> "", field3 |-> ""], field5 |-> ""][
                      "field4"
                    ]] =
                    FALSE
              ],
              [
                terminalArg12 \in
                  { [field2 |-> "1", field3 |-> "1"],
                    [field2 |-> "2", field3 |-> "2"],
                    [field2 |-> "3", field3 |-> "3"] } |->
                  FALSE
              ],
              [
                terminalArg13 \in
                  { [field2 |-> "1", field3 |-> "1"],
                    [field2 |-> "2", field3 |-> "2"],
                    [field2 |-> "3", field3 |-> "3"] } |->
                  FALSE
              ],
              [
                terminalArg14 \in
                  { [field2 |-> "1", field3 |-> "1"],
                    [field2 |-> "2", field3 |-> "2"],
                    [field2 |-> "3", field3 |-> "3"] } |->
                  FALSE
              ],
              [
                terminalArg15 \in
                  { [field2 |-> "1", field3 |-> "1"],
                    [field2 |-> "2", field3 |-> "2"],
                    [field2 |-> "3", field3 |-> "3"] } |->
                  FALSE
              ] }))
            -> [ terminalArg16 \in { <<"1">>, <<"2">>, <<"3">> } |-> FALSE ]
      IN
      [ terminalArg17 \in { <<"1">>, <<"2">>, <<"3">> } |-> FALSE ])[
        <<"1", "2", "3">>
      ]
        -> [field0 |-> FALSE]))[
    "field0"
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
