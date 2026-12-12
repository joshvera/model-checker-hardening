------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(Seq(MODEL));
  *)
  var0

VARIABLE
  (*
    @type: Bool;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((((Int, { field0: { field1: Str } }) => Bool)) => Bool);
*)
Op3(parameter2(_, _)) == FALSE

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in [
        arg4 \in { FALSE, FALSE, FALSE } |->
          { <<<<"value1_OF_MODEL">>>>, <<<<"value2_OF_MODEL">>>> }
      ][
        FALSE
      ]
    /\ var1 = FALSE
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam5 \in { "value1_OF_MODEL", "value2_OF_MODEL" }:
        \E actionParam6 \in UNION {{ actionParam5,
          actionParam5,
          actionParam5,
          (Head(<<"value1_OF_MODEL", "value2_OF_MODEL">>)),
          actionParam5,
          "default_OF_MODEL" }}:
          step < 5
            /\ var0' = <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
            /\ UNCHANGED var1
            /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == {} \subseteq Int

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
