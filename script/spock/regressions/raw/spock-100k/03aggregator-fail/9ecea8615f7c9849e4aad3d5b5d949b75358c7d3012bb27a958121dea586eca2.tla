------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: <<<<(Bool -> Int)>>>>;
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
Act2 ==
  var0' \in {var0} \/ var0' = <<<<[ terminalArg3 \in { TRUE, FALSE } |-> 1 ]>>>>

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in [field0 |->
          { <<<<[ indexedArg4 \in {TRUE} |-> 1 ]>>>>,
            <<<<[ indexedArg5 \in {FALSE} |-> 2 ]>>>>,
            <<<<[ indexedArg6 \in {TRUE} |-> 3 ]>>>> }][
        "field0"
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in (CASE IsFiniteSet(Nat)
              \/ { TRUE, FALSE } \notin { {TRUE}, {FALSE} }
              -> <<
                <<{<<<<[ indexedArg7 \in {TRUE} |-> 1 ]>>>>}>>, <<
                  {<<<<[ indexedArg8 \in {FALSE} |-> 2 ]>>>>}
                >>, <<{<<<<[ indexedArg9 \in {TRUE} |-> 3 ]>>>>}>>
              >>)[
            1
          ][
            1
          ]
            \intersect { <<<<[ indexedArg10 \in {TRUE} |-> 1 ]>>>>,
              <<<<[ indexedArg11 \in {FALSE} |-> 2 ]>>>>,
              <<<<[ indexedArg12 \in {TRUE} |-> 3 ]>>>> }
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (LET (*@type: (() => Int); *) LocalOp1 == step IN step)
    >= Len(<<TRUE, FALSE>>)
    <=> FALSE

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
