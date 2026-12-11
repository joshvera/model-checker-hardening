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
          mapped5 \in
            { <<[field1 |-> [ indexedArg6 \in {"value1_OF_MODEL"} |-> "1" ]]>>,
              <<[field1 |-> [ indexedArg7 \in {"value2_OF_MODEL"} |-> "2" ]]>>,
              <<[field1 |-> [ indexedArg8 \in {"value3_OF_MODEL"} |-> "3" ]]>> }
      })
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (TRUE
          \/ (\A q9 \in label10 ::
            (CHOOSE bound11 \in {
              filtered12 \in
                (CHOOSE bound13 \in { { { {TRUE}, {TRUE}, {TRUE} },
                    { {TRUE}, {FALSE} },
                    { {TRUE}, {FALSE} } },
                  { {{TRUE}}, {{FALSE}} },
                  { {{TRUE}}, {{FALSE}} },
                  { {{TRUE}}, {{FALSE}} },
                  { {{TRUE}}, {{FALSE}} },
                  { {{TRUE}}, {{FALSE}} } }:
                  FALSE):
                FALSE
            }:
              FALSE):
            FALSE))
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
