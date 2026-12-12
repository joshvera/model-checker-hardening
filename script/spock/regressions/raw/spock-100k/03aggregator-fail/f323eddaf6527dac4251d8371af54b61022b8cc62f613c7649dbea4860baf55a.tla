------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: Seq(Set(MODEL)), field1: Set({ field2: Str }), field3: Set(MODEL), field4: Int, field5: Int };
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
Init ==
  var0
      \in {(Head((Append([
        <<
          (LET (*
            @type: (((MODEL -> { field10: Int, field11: Seq(Int), field12: Str, field6: Seq(MODEL), field7: <<Int, Str, Int>>, field8: Bool, field9: Set(MODEL) }), Str) => Seq({ field0: Seq(Set(MODEL)), field1: Set({ field2: Str }), field3: Set(MODEL), field4: Int, field5: Int }));
          *)
          LocalOp3(parameter1, parameter2) ==
            (LET (*
              @type: (() => Set(MODEL));
            *)
            LocalOp4 ==
              CASE (LET (*
                  @type: (() => { field13: Str });
                *)
                LocalOp5 ==
                  [
                    (IF <<<<FALSE>>[1], FALSE, FALSE, FALSE, FALSE>>[1] => FALSE
                    THEN [field13 |-> parameter2]
                    ELSE [field13 |-> ""]) EXCEPT
                      !["field13"] = parameter2
                  ]
                IN
                <<
                  [
                    terminalArg6 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      1
                  ]
                >>)[
                  1
                ]
                  /= [
                    terminalArg7 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                      1
                  ]
                  -> { "value1_OF_MODEL", "value2_OF_MODEL" }
            IN
            Tail(<<
              [field0 |-> <<{"value1_OF_MODEL"}>>,
                field1 |-> {[field2 |-> "1"]},
                field3 |-> {"value1_OF_MODEL"},
                field4 |-> 1,
                field5 |-> 1], [field0 |-> <<{"value2_OF_MODEL"}>>,
                field1 |-> {[field2 |-> "2"]},
                field3 |-> {"value2_OF_MODEL"},
                field4 |-> 2,
                field5 |-> 2], [field0 |-> <<{"value3_OF_MODEL"}>>,
                field1 |-> {[field2 |-> "3"]},
                field3 |-> {"value3_OF_MODEL"},
                field4 |-> 3,
                field5 |-> 3]
            >>))
          IN
          <<
            [field0 |-> <<{"value1_OF_MODEL"}>>,
              field1 |-> {[field2 |-> "1"]},
              field3 |-> {"value1_OF_MODEL"},
              field4 |-> 1,
              field5 |-> 1], [field0 |-> <<{"value2_OF_MODEL"}>>,
              field1 |-> {[field2 |-> "2"]},
              field3 |-> {"value2_OF_MODEL"},
              field4 |-> 2,
              field5 |-> 2], [field0 |-> <<{"value3_OF_MODEL"}>>,
              field1 |-> {[field2 |-> "3"]},
              field3 |-> {"value3_OF_MODEL"},
              field4 |-> 3,
              field5 |-> 3]
          >>), <<
            [field0 |-> <<{"value1_OF_MODEL"}>>,
              field1 |-> {[field2 |-> "1"]},
              field3 |-> {"value1_OF_MODEL"},
              field4 |-> 1,
              field5 |-> 1], [field0 |-> <<{"value2_OF_MODEL"}>>,
              field1 |-> {[field2 |-> "2"]},
              field3 |-> {"value2_OF_MODEL"},
              field4 |-> 2,
              field5 |-> 2], [field0 |-> <<{"value3_OF_MODEL"}>>,
              field1 |-> {[field2 |-> "3"]},
              field3 |-> {"value3_OF_MODEL"},
              field4 |-> 3,
              field5 |-> 3]
          >>
        >> EXCEPT
          ![1] =
            <<
              [field0 |-> <<{"value1_OF_MODEL"}>>,
                field1 |-> {[field2 |-> "1"]},
                field3 |-> {"value1_OF_MODEL"},
                field4 |-> 1,
                field5 |-> 1], [field0 |-> <<{"value2_OF_MODEL"}>>,
                field1 |-> {[field2 |-> "2"]},
                field3 |-> {"value2_OF_MODEL"},
                field4 |-> 2,
                field5 |-> 2], [field0 |-> <<{"value3_OF_MODEL"}>>,
                field1 |-> {[field2 |-> "3"]},
                field3 |-> {"value3_OF_MODEL"},
                field4 |-> 3,
                field5 |-> 3]
            >>
      ], <<
        [field0 |-> <<{"value1_OF_MODEL"}>>,
          field1 |-> {[field2 |-> "1"]},
          field3 |-> {"value1_OF_MODEL"},
          field4 |-> 1,
          field5 |-> 1], [field0 |-> <<{"value2_OF_MODEL"}>>,
          field1 |-> {[field2 |-> "2"]},
          field3 |-> {"value2_OF_MODEL"},
          field4 |-> 2,
          field5 |-> 2], [field0 |-> <<{"value3_OF_MODEL"}>>,
          field1 |-> {[field2 |-> "3"]},
          field3 |-> {"value3_OF_MODEL"},
          field4 |-> 3,
          field5 |-> 3]
      >>))))[
        1
      ]}
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ FALSE
        /\ (var0'
            = [field0 |-> <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>,
              field1 |->
                { [field2 |-> "1"], [field2 |-> "2"], [field2 |-> "3"] },
              field3 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
              field4 |-> 1,
              field5 |-> 1]
          \/ var0' \in {var0})
        /\ step' = step + 1)
      \/ (\E actionParam8 \in DOMAIN ([
        arg9 \in { "1", "2", "3" } |->
          <<>>[
            (CHOOSE bound10 \in LET (*
              @type: ((Set(Set(Str))) => Set(Int));
            *)
            LocalOp12(parameter11) ==
              { (-((Len(<<>>) * 63)
                  * (Cardinality((Head(<<
                    { (LET (*
                        @type: (() => Bool);
                      *)
                      LocalOp13 ==
                        (label14 ::
                          (Append((Head((SubSeq(<<>>, (-(IF (1 >= 1
                              => (label15 :: FALSE))
                          THEN (LET (*
                            @type: (() => Seq(Int));
                          *)
                          LocalOp16 == <<1>>
                          IN
                          LET (*
                            @type: ((<<Set(MODEL), (Seq(Bool) -> Str), <<Bool>>>>) => Seq(Int));
                          *)
                          LocalOp18(parameter17) ==
                            label19 :: <<(LocalOp16)>>[(-1)]
                          IN
                          label20 ::
                            [
                              (CASE [ <<TRUE>> EXCEPT ![1] = FALSE ][(1 ^ 1)]
                                  -> CHOOSE bound21 \in LET (*
                                    @type: ((<<{ field15: (Str -> Int), field16: Seq(MODEL) }, Bool, MODEL>>, (<<Seq(Str), Bool>> -> Bool)) => Set(Seq(Int)));
                                  *)
                                  LocalOp24(parameter22, parameter23) == {<<1>>}
                                  IN
                                  {<<1>>}:
                                    FALSE) EXCEPT
                                ![1] = 1
                            ])[
                            1
                          ]
                          ELSE 1)), 1)))), [
                            terminalArg25 \in {"value1_OF_MODEL"} |->
                              <<FALSE>>
                          ]))[
                            1
                          ][
                            "default_OF_MODEL"
                          ])[
                          1
                        ]
                      IN
                      FALSE),
                      FALSE,
                      FALSE,
                      FALSE }, { TRUE, FALSE }
                  >>)))
                    % 1)
                  - 1)),
                1,
                1,
                1,
                1,
                1,
                1 }
            IN
            { 1, 2, 3 }:
              FALSE)
          ]
      ]):
        step < 5
          /\ var0'
            = [field0 |-> <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>,
              field1 |->
                { [field2 |-> "1"], [field2 |-> "2"], [field2 |-> "3"] },
              field3 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
              field4 |-> 1,
              field5 |-> 1]
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv == TRUE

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
