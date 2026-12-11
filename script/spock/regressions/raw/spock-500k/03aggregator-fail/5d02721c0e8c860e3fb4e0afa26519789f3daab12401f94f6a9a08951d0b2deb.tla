------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: <<<<Int, Str, Str, Str>>>>;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((MODEL) => Int);
*)
Op2(parameter1) ==
  (IF (label3 :: <<<<TRUE, FALSE>>>>[1])[1]
  THEN [field10 |->
      [field7 |-> { TRUE, FALSE },
        field8 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        field9 |->
          <<
            [
              terminalArg4 \in { "1", "2", "3" } |->
                [field0 |-> "",
                  field1 |-> FALSE,
                  field2 |-> parameter1,
                  field3 |-> FALSE,
                  field4 |-> 1,
                  field5 |-> "default_OF_MODEL",
                  field6 |-> 1]
            ], 1, <<<<1, 2, 3>>>>
          >>]]
  ELSE [field10 |->
      [field7 |-> { TRUE, FALSE },
        field8 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
        field9 |->
          <<
            [
              terminalArg5 \in { "1", "2", "3" } |->
                [field0 |-> "",
                  field1 |-> FALSE,
                  field2 |-> parameter1,
                  field3 |-> FALSE,
                  field4 |-> 1,
                  field5 |-> "default_OF_MODEL",
                  field6 |-> 1]
            ], 1, <<<<1, 2, 3>>>>
          >>]])[
    "field10"
  ][
    "field9"
  ][
    2
  ]
    ^ 1
    - 1

(*
  @type: (() => Bool);
*)
Act15 ==
  var0'
    = (IF (CHOOSE bound16 \in label17 ::
        { (LET (*
            @type: (((Seq(Seq(Bool)) -> { field15: Str, field16: Bool }), Seq(Int)) => Set(MODEL));
          *)
          LocalOp20(parameter18, parameter19) ==
            { (CHOOSE bound21 \in {"default_OF_MODEL"}:
                ~(1
                  = (CASE SubSeq((SubSeq([
                      (IF 1 <= 1
                      THEN <<
                        [ indexedArg22 \in {<<"1">>} |-> [field17 |-> TRUE] ], [
                          indexedArg23 \in {<<"2">>} |->
                            [field17 |-> FALSE]
                        ], [ indexedArg24 \in {<<"3">>} |-> [field17 |-> TRUE] ]
                      >>
                      ELSE <<
                        [ indexedArg25 \in {<<"1">>} |-> [field17 |-> TRUE] ], [
                          indexedArg26 \in {<<"2">>} |->
                            [field17 |-> FALSE]
                        ], [ indexedArg27 \in {<<"3">>} |-> [field17 |-> TRUE] ]
                      >>) EXCEPT
                        ![1] =
                          [
                            terminalArg28 \in { <<"1">>, <<"2">>, <<"3">> } |->
                              [field17 |-> FALSE]
                          ]
                    ], 1, 1)), 1, 1)
                      = <<
                        [ indexedArg29 \in {<<"1">>} |-> [field17 |-> TRUE] ], [
                          indexedArg30 \in {<<"2">>} |->
                            [field17 |-> FALSE]
                        ], [ indexedArg31 \in {<<"3">>} |-> [field17 |-> TRUE] ]
                      >>
                      -> 1))),
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL" }
          IN
          <<
            { [field12 |-> [field13 |-> 1], field14 |-> <<{TRUE}>>],
              [field12 |-> [field13 |-> 2], field14 |-> <<{FALSE}>>],
              [field12 |-> [field13 |-> 3], field14 |-> <<{TRUE}>>] }, "default_OF_MODEL"
          >>),
          <<
            { [field12 |-> [field13 |-> 1], field14 |-> <<{TRUE}>>],
              [field12 |-> [field13 |-> 2], field14 |-> <<{FALSE}>>],
              [field12 |-> [field13 |-> 3], field14 |-> <<{TRUE}>>] }, "default_OF_MODEL"
          >> }:
        FALSE)[
        1
      ]
        \subseteq { [field12 |-> [field13 |-> 1], field14 |-> <<{TRUE}>>],
          [field12 |-> [field13 |-> 2], field14 |-> <<{FALSE}>>],
          [field12 |-> [field13 |-> 3], field14 |-> <<{TRUE}>>] }
    THEN var0
    ELSE <<<<1, "", "", "">>>>)

(*
  @type: (() => Bool);
*)
Init == var0 = <<<<1, "", "", "">>>> /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in { [field18 |-> FALSE, field19 |-> var0]["field19"],
            var0,
            var0,
            var0,
            (IF IF FALSE
            THEN CASE CHOOSE bound32 \in { ([
                  (label33 ::
                    (LET (*
                      @type: (() => { field20: Int });
                    *)
                    LocalOp34 ==
                      (CASE LET (*
                          @type: (() => Int);
                        *)
                        LocalOp35 ==
                          CASE TRUE
                              -> -(IF Op2((label36 :: "model37_OF_MODEL"))
                                > <<
                                  (CASE Head([
                                      <<>> EXCEPT
                                        ![1
                                          % [
                                            [field26 |->
                                                [
                                                  terminalArg38 \in {1} |->
                                                    {1}
                                                ],
                                              field27 |-> "default_OF_MODEL",
                                              field28 |-> "default_OF_MODEL",
                                              field29 |-> FALSE,
                                              field30 |->
                                                [
                                                  terminalArg39 \in
                                                    {<<"value1_OF_MODEL">>} |->
                                                    <<"default_OF_MODEL", "">>
                                                ],
                                              field31 |-> "",
                                              field32 |->
                                                [field21 |-> <<TRUE>>,
                                                  field22 |->
                                                    [
                                                      terminalArg40 \in {"1"} |->
                                                        ""
                                                    ],
                                                  field23 |->
                                                    <<
                                                      1, [
                                                        terminalArg41 \in {1} |->
                                                          1
                                                      ]
                                                    >>,
                                                  field24 |-> 1,
                                                  field25 |-> <<"1">>]] EXCEPT
                                              !["field26"] =
                                                [
                                                  terminalArg42 \in {1} |->
                                                    {1}
                                                ]
                                          ][
                                            "field32"
                                          ][
                                            "field23"
                                          ][
                                            1
                                          ]] =
                                          <<TRUE>>
                                    ][
                                      1
                                    ])
                                      -> 1), "", "", ""
                                >>[
                                  1
                                ]
                              THEN 1
                              ELSE 1)
                        IN
                        FALSE
                          -> <<[ terminalArg43 \in {1} |-> [field20 |-> 1] ]>>)[
                        1
                      ][
                        1
                      ]
                    IN
                    [field20 |-> 1])) EXCEPT
                    !["field20"] = 1
                ][
                  "field20"
                ]
                  * 1
                  \in {1}),
                FALSE,
                FALSE,
                FALSE,
                FALSE,
                FALSE }:
                bound32
                -> FALSE
            ELSE FALSE
            THEN <<<<1, "", "", "">>>>
            ELSE var0),
            <<<<1, "", "", "">>>>,
            var0 }
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Head(<<
    (IsFiniteSet({[
      arg6 \in
        { Int,
          (DOMAIN (LET (*
            @type: ((Seq((Bool -> MODEL))) => Seq(Seq(Str)));
          *)
          LocalOp8(parameter7) ==
            CASE \E q9 \in {(Append((Head((SubSeq(<<>>, (0 + step), 4)))), [
                terminalArg10 \in { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
                  [field11 |-> "default_OF_MODEL"]
              ]))[
                (Cardinality((DOMAIN ([
                  terminalArg11 \in { 1, 2, 3 } |->
                    FALSE
                ]))))
              ]}:
                FALSE
                -> <<<<"1">>, <<"2">>, <<"3">>>>
          IN
          <<
            [ indexedArg12 \in {<<1>>} |-> "1" ], [
              indexedArg13 \in {<<2>>} |->
                "2"
            ], [ indexedArg14 \in {<<3>>} |-> "3" ]
          >>)),
          { 1, 2, 3 } } |->
        <<<<"value1_OF_MODEL", "value2_OF_MODEL">>, <<TRUE, FALSE>>>>
    ][
      { 1, 2, 3 }
    ]})), FALSE, FALSE, FALSE, FALSE, FALSE
  >>)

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
