------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(<<{ field0: Bool }>>);
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((<<Str>>) => MODEL);
*)
Op2(parameter1) == "default_OF_MODEL"

(*
  @type: (() => Bool);
*)
Act3 ==
  var0'
    = [
      (Append(var0, <<[field0 |-> FALSE]>>)) EXCEPT
        ![1] = <<[field0 |-> FALSE]>>
    ]

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { <<
          <<[field0 |-> FALSE]>>, <<[field0 |-> FALSE]>>, <<[field0 |-> FALSE]>>,
          <<[field0 |-> FALSE]>>, <<[field0 |-> FALSE]>>
        >>,
        <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>>,
        <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>>,
        <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>>,
        <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>>,
        <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>>,
        <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>> }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5 /\ (Act3 \/ var0' \in {var0}) /\ step' = step + 1)
      \/ (\E actionParam4 \in DOMAIN ([
        terminalArg5 \in { TRUE, FALSE } |->
          FALSE
      ]):
        step < 5
          /\ var0' = <<<<[field0 |-> TRUE]>>, <<[field0 |-> FALSE]>>>>
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == {} \notin { Int, { 1, 2, 3 } }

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
