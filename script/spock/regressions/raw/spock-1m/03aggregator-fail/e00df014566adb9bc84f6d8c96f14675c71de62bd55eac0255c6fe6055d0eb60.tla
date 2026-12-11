------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Str;
  *)
  var0

VARIABLE
  (*
    @type: (Str -> Bool);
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
  CHOOSE bound3 \in UNION ({ { "1", "2", "3" },
    { "1", "2", "3" },
    { "1", "2", "3" } }):
    FALSE

(*
  @type: ((Set(<<Str, { field0: Int }, Set(Bool)>>)) => Bool);
*)
Act5(actionArg4) == var0' = ""

(*
  @type: (() => Bool);
*)
Init ==
  var0 \in { (Head((Tail((Tail(<<"1", "2", "3">>)))))), "", "" }
    /\ var1 = [ terminalArg6 \in { "1", "2", "3" } |-> FALSE ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam7 \in <<
        {({
          filtered8 \in
            (CASE FALSE
                -> { [field1 |->
                      [field2 |-> TRUE,
                        field3 |-> "value1_OF_MODEL",
                        field4 |-> TRUE]],
                  [field1 |->
                      [field2 |-> FALSE,
                        field3 |-> "value2_OF_MODEL",
                        field4 |-> FALSE]] }):
            FALSE
        }
          \in { {[field1 |->
                [field2 |-> TRUE, field3 |-> "value1_OF_MODEL", field4 |-> TRUE]]},
            {[field1 |->
                [field2 |-> FALSE,
                  field3 |-> "value2_OF_MODEL",
                  field4 |-> FALSE]]} })}
      >>[
        1
      ]:
        step < 5
          /\ var0' = ""
          /\ UNCHANGED var1
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == [ var1 EXCEPT ![""] = FALSE ][var0]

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
