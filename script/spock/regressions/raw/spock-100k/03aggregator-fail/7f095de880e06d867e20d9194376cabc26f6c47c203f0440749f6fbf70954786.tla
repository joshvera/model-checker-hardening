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
  var1

VARIABLE
  (*
    @type: Int;
  *)
  var2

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
      \in { [
          terminalArg8 \in { <<<<TRUE>>>>, <<<<FALSE>>>> } |->
            <<"1", "2", "3">>
        ][
          <<<<FALSE>>>>
        ][
          1
        ],
        "",
        "",
        "",
        "",
        "",
        "" }
    /\ var1 = 1
    /\ var2 = 1
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in { var0,
            (LET (*
              @type: (() => { field0: Set(Int), field1: { field2: Bool, field3: Set(MODEL), field4: <<MODEL>>, field5: Str }, field6: (Str -> Bool) });
            *)
            LocalOp9 ==
              [field0 |-> { 1, 2, 3 },
                field1 |->
                  [field2 |-> FALSE,
                    field3 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
                    field4 |-> <<"default_OF_MODEL">>,
                    field5 |-> ""],
                field6 |-> [ terminalArg10 \in { "1", "2", "3" } |-> FALSE ]]
            IN
            var0),
            "",
            var0,
            "" }
        /\ var2' = var1
        /\ UNCHANGED var1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (CASE {
      (FALSE):
        mapped3 \in
          { [ terminalArg4 \in { "1", "2", "3" } |-> { <<1>>, <<2>>, <<3>> } ],
            [ terminalArg5 \in { "1", "2", "3" } |-> { <<1>>, <<2>>, <<3>> } ],
            [ terminalArg6 \in { "1", "2", "3" } |-> { <<1>>, <<2>>, <<3>> } ] }
    }
      \subseteq { TRUE, FALSE }
      -> [ terminalArg7 \in { "1", "2", "3" } |-> FALSE ])[
    var0
  ]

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
