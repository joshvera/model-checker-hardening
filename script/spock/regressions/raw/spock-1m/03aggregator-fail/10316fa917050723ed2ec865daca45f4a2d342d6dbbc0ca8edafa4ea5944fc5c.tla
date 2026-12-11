------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(<<(Int -> Str)>>);
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool) => (Int -> { field0: Set(Int) }));
*)
Op2(parameter1) ==
  <<[ terminalArg3 \in { 1, 2, 3 } |-> [field0 |-> { 1, 2, 3 }] ]>>[1]

(*
  @type: (() => Bool);
*)
Act4 ==
  var0'
      \in { (var0 \o var0),
        <<
          <<[ indexedArg5 \in {1} |-> "1" ]>>, <<
            [ indexedArg6 \in {2} |-> "2" ]
          >>, <<[ indexedArg7 \in {3} |-> "3" ]>>
        >>,
        var0,
        <<
          <<[ indexedArg8 \in {1} |-> "1" ]>>, <<
            [ indexedArg9 \in {2} |-> "2" ]
          >>, <<[ indexedArg10 \in {3} |-> "3" ]>>
        >>,
        var0,
        <<
          <<[ indexedArg11 \in {1} |-> "1" ]>>, <<
            [ indexedArg12 \in {2} |-> "2" ]
          >>, <<[ indexedArg13 \in {3} |-> "3" ]>>
        >> }
    \/ var0'
      = <<
        <<[ indexedArg14 \in {1} |-> "1" ]>>, <<
          [ indexedArg15 \in {2} |-> "2" ]
        >>, <<[ indexedArg16 \in {3} |-> "3" ]>>
      >>

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { [field2 |->
            <<
              <<[ indexedArg17 \in {1} |-> "1" ]>>, <<
                [ indexedArg18 \in {2} |-> "2" ]
              >>, <<[ indexedArg19 \in {3} |-> "3" ]>>
            >>,
          field3 |->
            [field1 |-> [ terminalArg20 \in { TRUE, FALSE } |-> FALSE ]]][
          "field2"
        ],
        <<
          <<[ indexedArg21 \in {1} |-> "1" ]>>, <<
            [ indexedArg22 \in {2} |-> "2" ]
          >>, <<[ indexedArg23 \in {3} |-> "3" ]>>
        >>,
        <<
          <<[ indexedArg24 \in {1} |-> "1" ]>>, <<
            [ indexedArg25 \in {2} |-> "2" ]
          >>, <<[ indexedArg26 \in {3} |-> "3" ]>>
        >>,
        <<
          <<[ indexedArg27 \in {1} |-> "1" ]>>, <<
            [ indexedArg28 \in {2} |-> "2" ]
          >>, <<[ indexedArg29 \in {3} |-> "3" ]>>
        >> }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (TRUE
          \/ (label30 ::
            (IsFiniteSet({(CHOOSE bound31 \in { { <<
                  "default_OF_MODEL", "default_OF_MODEL", "default_OF_MODEL"
                >>,
                <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                <<"value1_OF_MODEL", "value2_OF_MODEL">> },
              { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> },
              { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> },
              { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> },
              { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> },
              { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } }:
              FALSE)}))))
        /\ Act4
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == -Cardinality({ "", "", "" }) + step <= 1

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
