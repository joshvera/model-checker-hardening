------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Int;
  *)
  var0

VARIABLE
  (*
    @type: Bool;
  *)
  var1

VARIABLE
  (*
    @type: (MODEL -> Str);
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Int);
*)
Op3 ==
  (CHOOSE bound4 \in DOMAIN Tail([
    terminalArg5 \in { [field0 |-> TRUE], [field0 |-> FALSE] } |->
      <<"value1_OF_MODEL", "value2_OF_MODEL">>
  ][
    [field0 |-> FALSE]
  ]):
    FALSE)
    % 1

(*
  @type: ((Set(Int)) => Bool);
*)
Act8(actionArg7) ==
  var2' = [ terminalArg9 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |-> "" ]

(*
  @type: (() => Bool);
*)
Act10 == Act8([field1 |-> { 1, 2, 3 }]["field1"]) /\ UNCHANGED var1

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { (Cardinality({ <<[field2 |-> <<"">>]["field2"]>>,
          <<<<"">>>>,
          <<<<"">>>>,
          <<<<"">>>> })),
        1,
        1,
        1 }
    /\ var1 = FALSE
    /\ var2
      = [ terminalArg11 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |-> "" ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam12 \in { [
          (LET (*
            @type: ((MODEL, Seq({ field3: Int })) => (MODEL -> Set(Str)));
          *)
          LocalOp15(parameter13, parameter14) ==
            [
              [
                terminalArg19 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  { "1", "2", "3" }
              ] EXCEPT
                ![<<
                  "model16_OF_MODEL", (CHOOSE bound17 \in { parameter13,
                    (IF \E q18 \in {{<<TRUE>>}}: FALSE
                    THEN parameter13
                    ELSE "default_OF_MODEL"),
                    parameter13,
                    "default_OF_MODEL" }:
                    var1)
                >>[
                  var0
                ]] =
                  { "1", "2", "3" }
            ]
          IN
          [
            terminalArg20 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
              { "1", "2", "3" }
          ]) EXCEPT
            !["default_OF_MODEL"] = { "1", "2", "3" }
        ],
        [
          terminalArg21 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            { "1", "2", "3" }
        ],
        [
          terminalArg22 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            { "1", "2", "3" }
        ],
        [
          terminalArg23 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            { "1", "2", "3" }
        ],
        [
          terminalArg24 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            { "1", "2", "3" }
        ],
        [
          terminalArg25 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            { "1", "2", "3" }
        ],
        [
          terminalArg26 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            { "1", "2", "3" }
        ] }:
        step < 5
          /\ var0' = 1
          /\ UNCHANGED (<<var1, var2>>)
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  -var0
    \notin (CASE IsFiniteSet({"model6_OF_MODEL"}) -> Nat
      [] (var1) \in { TRUE, FALSE } -> { 1, 2, 3 })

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
