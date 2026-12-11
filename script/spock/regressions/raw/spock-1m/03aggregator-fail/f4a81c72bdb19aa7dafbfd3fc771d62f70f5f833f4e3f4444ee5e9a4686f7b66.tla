------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq({ field0: Str });
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool, ((Int) => Seq(Bool))) => Str);
*)
Op3(parameter1, parameter2(_)) == ""

(*
  @type: (() => Bool);
*)
Act4 ==
  var0'
      \in { (var0 \o var0),
        <<[field0 |-> "1"], [field0 |-> "2"], [field0 |-> "3"]>>,
        var0,
        <<[field0 |-> "1"], [field0 |-> "2"], [field0 |-> "3"]>>,
        var0,
        <<[field0 |-> "1"], [field0 |-> "2"], [field0 |-> "3"]>> }
    \/ var0' = <<[field0 |-> "1"], [field0 |-> "2"], [field0 |-> "3"]>>

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in UNION ({
        ({ <<[field0 |-> "1"]>>, <<[field0 |-> "2"]>>, <<[field0 |-> "3"]>> }):
          mapped5 \in { TRUE, FALSE },
          mapped6 \in
            { [
                indexedArg7 \in
                  {[field1 |-> [ indexedArg8 \in {TRUE} |-> TRUE ]]} |->
                  TRUE
              ],
              [
                indexedArg9 \in
                  {[field1 |-> [ indexedArg10 \in {FALSE} |-> FALSE ]]} |->
                  FALSE
              ] }
      })
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (TRUE
          \/ (\A q11 \in (CHOOSE bound12 \in {
            filtered13 \in
              (CHOOSE bound14 \in { { <<{TRUE}, {TRUE}, {TRUE}>>,
                  <<{TRUE}, {FALSE}>>,
                  <<{TRUE}, {FALSE}>> },
                { <<{TRUE}>>, <<{FALSE}>> },
                { <<{TRUE}>>, <<{FALSE}>> },
                { <<{TRUE}>>, <<{FALSE}>> },
                { <<{TRUE}>>, <<{FALSE}>> },
                { <<{TRUE}>>, <<{FALSE}>> } }:
                FALSE):
              FALSE
          }:
            FALSE)[
            1
          ]:
            q11))
        /\ Act4
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == -Cardinality({ "h", "" }) + step <= 1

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
