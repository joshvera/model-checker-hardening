------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Str;
  *)
  var0

VARIABLE
  (*
    @type: MODEL;
  *)
  var1

VARIABLE
  (*
    @type: { field0: Set(MODEL) };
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
      \in { (Head(<<"1", "2", "3">>)),
        (Head(<<"oa", "", "", "", "", "", "">>)),
        "",
        "",
        "" }
    /\ var1 = "default_OF_MODEL"
    /\ var2 = [field0 |-> { "value1_OF_MODEL", "value2_OF_MODEL" }]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (IF (LET (*
          @type: (() => Str);
        *)
        LocalOp6 ==
          CHOOSE bound7 \in DOMAIN (CHOOSE bound8 \in { [
              indexedArg9 \in {"1"} |->
                {"value1_OF_MODEL"}
            ],
            [ indexedArg10 \in {"2"} |-> {"value2_OF_MODEL"} ],
            [ indexedArg11 \in {"3"} |-> {"value3_OF_MODEL"} ] }:
            <<
              ((IF ~FALSE
                THEN (<<>>
                  \o <<{<<"value1_OF_MODEL">>}, {<<"value2_OF_MODEL">>}>>)[
                  1
                ]
                  \subseteq { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                ELSE FALSE)), FALSE, FALSE, FALSE, FALSE, FALSE, FALSE
            >>[
              1
            ])
            \union { "1", "2", "3" }:
            FALSE
        IN
        1)
          <= 1
        THEN var0' = "" /\ UNCHANGED (<<var1, var2>>)
        ELSE var0' = "" /\ UNCHANGED (<<var1, var2>>))
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (LET (*
    @type: ((MODEL) => Set(<<Int, MODEL>>));
  *)
  LocalOp4(parameter3) ==
    { <<<<step, parameter3>>, var1>>[1],
      <<1, "default_OF_MODEL">>,
      <<step, parameter3>>,
      <<1, var1>> }
      \intersect { <<1, "value1_OF_MODEL">>,
        <<2, "value2_OF_MODEL">>,
        <<3, "value3_OF_MODEL">> }
  IN
  [ terminalArg5 \in { "1", "2", "3" } |-> FALSE ])[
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
