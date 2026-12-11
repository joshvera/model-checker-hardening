------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Str;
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
Init ==
  var0
      \in { "sD",
        [ terminalArg5 \in { TRUE, FALSE } |-> <<"1", "2", "3">> ][FALSE][1],
        "",
        "",
        "",
        "",
        "" }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam6 \in {{ {(label7 ::
          (Head((Head((CASE [
              (label8 ::
                (LET (*
                  @type: (() => <<Bool>>);
                *)
                LocalOp9 == <<<<<<FALSE>>>>[1]>>[1]
                IN
                <<FALSE>>)) EXCEPT
                ![1] = FALSE
            ]
              \notin { <<TRUE>>, <<FALSE>> }
              -> <<
                <<[ indexedArg10 \in {{"1"}} |-> [field7 |-> TRUE] ]>>, <<
                  [ indexedArg11 \in {{"2"}} |-> [field7 |-> FALSE] ]
                >>, <<[ indexedArg12 \in {{"3"}} |-> [field7 |-> TRUE] ]>>
              >>)))))[
            { "1", "2", "3" }
          ])},
        { [field7 |-> TRUE], [field7 |-> FALSE] },
        { [field7 |-> TRUE], [field7 |-> FALSE] },
        { [field7 |-> TRUE], [field7 |-> FALSE] } }}:
        step < 5 /\ var0' = "" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  label1 ::
    (label2 ::
      (CASE [field0 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
          field1 |-> <<"1", "2", "3">>,
          field2 |-> step,
          field3 |-> [ terminalArg3 \in { TRUE, FALSE } |-> "default_OF_MODEL" ],
          field4 |-> [field5 |-> var0],
          field6 |-> 1]
          = [field0 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
            field1 |-> <<"1", "2", "3">>,
            field2 |-> step,
            field3 |->
              [ terminalArg4 \in { TRUE, FALSE } |-> "default_OF_MODEL" ],
            field4 |-> [field5 |-> ""],
            field6 |-> 1]
          -> FALSE))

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
