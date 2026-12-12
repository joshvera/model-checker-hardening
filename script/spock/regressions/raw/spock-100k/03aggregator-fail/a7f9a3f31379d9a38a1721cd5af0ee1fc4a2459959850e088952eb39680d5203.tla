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
  @type: (() => Int);
*)
Op1 ==
  (IF FALSE
    <=> [field2 |-> <<"default_OF_MODEL", 1, { TRUE, FALSE }>>[1],
      field3 |-> 1,
      field4 |->
        <<
          [ indexedArg2 \in {1} |-> "1" ], [ indexedArg3 \in {2} |-> "2" ], [
            indexedArg4 \in {3} |->
              "3"
          ]
        >>]
      \notin { [field2 |-> "value1_OF_MODEL",
          field3 |-> 1,
          field4 |-> <<[ indexedArg5 \in {1} |-> "1" ]>>],
        [field2 |-> "value2_OF_MODEL",
          field3 |-> 2,
          field4 |-> <<[ indexedArg6 \in {2} |-> "2" ]>>],
        [field2 |-> "value3_OF_MODEL",
          field3 |-> 3,
          field4 |-> <<[ indexedArg7 \in {3} |-> "3" ]>>] }
  THEN [
    terminalArg8 \in
      { {[field0 |-> <<"1">>, field1 |-> "value1_OF_MODEL"]},
        {[field0 |-> <<"2">>, field1 |-> "value2_OF_MODEL"]},
        {[field0 |-> <<"3">>, field1 |-> "value3_OF_MODEL"]} } |->
      1
  ]
  ELSE [
    terminalArg9 \in
      { {[field0 |-> <<"1">>, field1 |-> "value1_OF_MODEL"]},
        {[field0 |-> <<"2">>, field1 |-> "value2_OF_MODEL"]},
        {[field0 |-> <<"3">>, field1 |-> "value3_OF_MODEL"]} } |->
      1
  ])[
    { [field0 |-> <<"1">>, field1 |-> "value1_OF_MODEL"],
      [field0 |-> <<"2">>, field1 |-> "value2_OF_MODEL"],
      [field0 |-> <<"3">>, field1 |-> "value3_OF_MODEL"] }
  ]

(*
  @type: (() => Bool);
*)
Act15 == var0' = "model16_OF_MODEL"

(*
  @type: ((((((Str -> Int) -> MODEL)) => Str), MODEL) => Bool);
*)
Act19(actionArg17(_), actionArg18) == var0' = "model20_OF_MODEL"

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in {
        (mapped22):
          mapped21 \in {},
          mapped22 \in
            ({ (CHOOSE bound23 \in LET (*
                @type: (() => (Str -> Str));
              *)
              LocalOp24 ==
                LET (*
                  @type: ((((Int, (MODEL -> Bool), Seq(Str)) => Set(Bool)), (Bool -> Bool)) => (Str -> Str));
                *)
                LocalOp27(parameter25(_, _, _), parameter26) ==
                  [ terminalArg28 \in { "1", "2", "3" } |-> "" ]
                IN
                [ terminalArg29 \in { "1", "2", "3" } |-> "" ]
              IN
              { "value1_OF_MODEL", "value2_OF_MODEL" }:
                FALSE),
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL" }
              \intersect { "value1_OF_MODEL", "value2_OF_MODEL" })
              \union { "value1_OF_MODEL", "value2_OF_MODEL" }
      }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam30 \in {(label31 ::
        (label32 ::
          (CASE ~(CASE TRUE
                -> \A q33 \in {(IF LET (*
                  @type: ((Str, Str, ((MODEL, Set((MODEL -> MODEL))) => Set(Str)), (Set(Str) -> MODEL), ((Set(<<Bool>>), MODEL) => ({ field12: Bool } -> MODEL)), Set(MODEL), ((Seq(Int), <<<<Int>>, Int>>) => Set(Int)), Seq(Set({ field13: Bool }))) => Bool);
                *)
                LocalOp42(parameter34, parameter35, parameter36(_, _), parameter37,
                parameter38(_, _), parameter39, parameter40(_, _), parameter41) ==
                  CASE FALSE /= FALSE -> FALSE
                IN
                FALSE
                THEN [field11 |-> <<FALSE>>]
                ELSE [field11 |-> <<FALSE>>])}:
                  FALSE)
              -> [
                terminalArg43 \in
                  { <<"1", "value1_OF_MODEL", {{1}}>>,
                    <<"2", "value2_OF_MODEL", {{2}}>>,
                    <<"3", "value3_OF_MODEL", {{3}}>> } |->
                  [field10 |-> <<TRUE, FALSE>>]
              ])[
            <<"", "default_OF_MODEL", { {1}, {2}, {3} }>>
          ][
            "field10"
          ]))}:
        step < 5 /\ var0' = "default_OF_MODEL" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  IsFiniteSet({(CASE (LET (*
      @type: (() => { field6: { field7: Set(MODEL) }, field8: <<Set(Str), Bool>>, field9: Bool });
    *)
    LocalOp10 ==
      Head(((LET (*
        @type: ((Set(Int), Seq(<<Int>>)) => MODEL);
      *)
      LocalOp13(parameter11, parameter12) == var0
      IN
      SubSeq((CASE FALSE
          -> <<
            [field6 |-> [field7 |-> {"value1_OF_MODEL"}],
              field8 |-> <<{"1"}, TRUE>>,
              field9 |-> TRUE], [field6 |-> [field7 |-> {"value2_OF_MODEL"}],
              field8 |-> <<{"2"}, FALSE>>,
              field9 |-> FALSE], [field6 |-> [field7 |-> {"value3_OF_MODEL"}],
              field8 |-> <<{"3"}, TRUE>>,
              field9 |-> TRUE]
          >>), step, 1))))
    IN
    [ terminalArg14 \in { <<TRUE>>, <<FALSE>> } |-> <<<<TRUE, FALSE>>>> ])[
      <<TRUE, FALSE>>
    ][
      1
    ][
      step
    ]
      -> [field5 |-> FALSE])})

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
