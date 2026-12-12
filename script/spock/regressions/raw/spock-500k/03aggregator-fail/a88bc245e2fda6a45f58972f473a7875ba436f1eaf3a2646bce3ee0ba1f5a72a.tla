------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
  *)
  var0

VARIABLE
  (*
    @type: { field0: MODEL };
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => (MODEL -> Str));
*)
Op2 ==
  CASE ~([ terminalArg3 \in { 1, 2, 3 } |-> FALSE ][1])
      -> [ terminalArg4 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |-> "" ]

(*
  @type: (({ field1: Str, field2: Int }, Seq(<<Seq(Str)>>), <<Seq(MODEL), Bool>>) => Bool);
*)
Act8(actionArg5, actionArg6, actionArg7) == var0' = FALSE

(*
  @type: (() => Bool);
*)
Init ==
  var0 = (({} \subseteq Nat))
    /\ var1 = [field0 |-> "default_OF_MODEL"]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (LET (*
          @type: (() => Seq(Set(Bool)));
        *)
        LocalOp9 == <<<<<<{TRUE}, {FALSE}>>>>>>[1][1]
        IN
        Act8([field1 |-> "", field2 |-> 1], <<>>[1], [
          <<<<"value1_OF_MODEL", "value2_OF_MODEL">>, FALSE>> EXCEPT
            ![1] = <<"value1_OF_MODEL", "value2_OF_MODEL">>
        ]))
        /\ UNCHANGED var1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == var0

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
