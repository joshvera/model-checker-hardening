------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set({ field0: Str, field1: Bool });
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Bool) => Bool);
*)
Op2(parameter1) ==
  IsFiniteSet({((label3 :: "")
    \in { (IF (IF [field2 |->
          Head(<<
            [field6 |-> "",
              field7 |-> 1,
              field8 |-> "",
              field9 |->
                [
                  terminalArg4 \in
                    { [field3 |-> "value1_OF_MODEL"],
                      [field3 |-> "value2_OF_MODEL"] } |->
                    [field4 |-> "", field5 |-> parameter1]
                ],
              field10 |->
                [
                  terminalArg5 \in { <<"1", 1>>, <<"2", 2>> } |->
                    [
                      terminalArg6 \in {"value1_OF_MODEL"} |->
                        "default_OF_MODEL"
                    ]
                ],
              field11 |-> "",
              field12 |-> ""][
              "field6"
            ], "", "", ""
          >>)
            /= ""]
        = [field2 |-> FALSE]
      THEN ""
      ELSE "")
        \in { "1", "2", "3" }
      THEN ""
      ELSE ""),
      "",
      "",
      "",
      "",
      "",
      "" })})

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { { [field0 |-> "",
            field1 |->
              { <<TRUE>>, <<FALSE>> }
                \in { {
                    (<<TRUE>>):
                      mapped27 \in
                        {(LET (*
                          @type: (() => Seq({ field21: Str }));
                        *)
                        LocalOp28 ==
                          <<
                            (Append((label29 ::
                              <<
                                <<"default_OF_MODEL">>, <<
                                  [
                                    terminalArg30 \in {"1"} |->
                                      [field22 |-> 1,
                                        field23 |-> "default_OF_MODEL"]
                                  ], [field24 |->
                                      [field25 |-> 1, field26 |-> ""]], <<
                                    [field21 |-> "1"]
                                  >>
                                >>
                              >>)[
                              2
                            ][
                              3
                            ], [field21 |-> ""]))[
                              1
                            ]
                          >>
                        IN
                        <<[field21 |-> "1"]>>)}
                  },
                  {<<TRUE>>},
                  {<<TRUE>>},
                  {<<TRUE>>},
                  {<<TRUE>>} }],
          [field0 |-> "", field1 |-> FALSE] },
        { [field0 |-> "1", field1 |-> TRUE],
          [field0 |-> "2", field1 |-> FALSE],
          [field0 |-> "3", field1 |-> TRUE] },
        { [field0 |-> "1", field1 |-> TRUE],
          [field0 |-> "2", field1 |-> FALSE],
          [field0 |-> "3", field1 |-> TRUE] },
        { [field0 |-> "1", field1 |-> TRUE],
          [field0 |-> "2", field1 |-> FALSE],
          [field0 |-> "3", field1 |-> TRUE] },
        { [field0 |-> "1", field1 |-> TRUE],
          [field0 |-> "2", field1 |-> FALSE],
          [field0 |-> "3", field1 |-> TRUE] },
        { [field0 |-> "1", field1 |-> TRUE],
          [field0 |-> "2", field1 |-> FALSE],
          [field0 |-> "3", field1 |-> TRUE] } }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam31 \in { [
          (Head((Head(<<>>))))[
            (CASE CASE (label32 :: <<1>>)[1]
                    * (LET (*
                      @type: ((Seq((Seq(Bool) -> <<Int>>)), Bool) => { field29: Seq(Bool) });
                    *)
                    LocalOp35(parameter33, parameter34) ==
                      CHOOSE bound36 \in {
                        ([field29 |-> <<TRUE, FALSE>>]):
                          mapped37 \in
                            { (LET (*
                                @type: (() => <<Seq((Set(Bool) -> Seq(Str)))>>);
                              *)
                              LocalOp38 ==
                                <<
                                  <<
                                    [ indexedArg39 \in {{TRUE}} |-> <<"1">> ], [
                                      indexedArg40 \in {{FALSE}} |->
                                        <<"2">>
                                    ], [ indexedArg41 \in {{TRUE}} |-> <<"3">> ]
                                  >>
                                >>
                              IN
                              CHOOSE bound42 \in DOMAIN (IF UNION Head((CASE IsFiniteSet({
                                    ([
                                      terminalArg50 \in { <<TRUE>>, <<FALSE>> } |->
                                        "default_OF_MODEL"
                                    ]):
                                      mapped43 \in
                                        { ("model44_OF_MODEL"
                                            /= (IF (<<TRUE>> \o <<TRUE>>)[
                                              (1 + 1)
                                            ]
                                            THEN (LET (*
                                              @type: ((MODEL) => { field30: Int, field31: Set(Seq(Int)) });
                                            *)
                                            LocalOp46(parameter45) ==
                                              [field30 |-> 1,
                                                field31 |-> {<<1>>}]
                                            IN
                                            LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp47 == "default_OF_MODEL"
                                            IN
                                            <<
                                              "default_OF_MODEL", [
                                                terminalArg48 \in
                                                  {<<1, TRUE, 1>>} |->
                                                  <<"default_OF_MODEL", 1>>
                                              ], <<
                                                [ terminalArg49 \in {1} |-> "" ]
                                              >>
                                            >>)[
                                              1
                                            ]
                                            ELSE (IF parameter34
                                            THEN <<"default_OF_MODEL">>
                                            ELSE <<"default_OF_MODEL">>)[
                                              1
                                            ])),
                                          (CASE FALSE -> parameter34),
                                          FALSE }
                                  })
                                    -> <<{{"1"}}, {{"2"}}, {{"3"}}>>))
                                  \subseteq { "1", "2", "3" }
                              THEN [
                                terminalArg51 \in
                                  { <<
                                      <<
                                        [
                                          indexedArg52 \in {{TRUE}} |->
                                            <<"1">>
                                        ]
                                      >>
                                    >>,
                                    <<
                                      <<
                                        [
                                          indexedArg53 \in {{FALSE}} |->
                                            <<"2">>
                                        ]
                                      >>
                                    >>,
                                    <<
                                      <<
                                        [
                                          indexedArg54 \in {{TRUE}} |->
                                            <<"3">>
                                        ]
                                      >>
                                    >> } |->
                                  <<
                                    [
                                      terminalArg55 \in {<<1>>} |->
                                        <<"value1_OF_MODEL">>
                                    ]
                                  >>
                              ]
                              ELSE [
                                terminalArg56 \in
                                  { <<
                                      <<
                                        [
                                          indexedArg57 \in {{TRUE}} |->
                                            <<"1">>
                                        ]
                                      >>
                                    >>,
                                    <<
                                      <<
                                        [
                                          indexedArg58 \in {{FALSE}} |->
                                            <<"2">>
                                        ]
                                      >>
                                    >>,
                                    <<
                                      <<
                                        [
                                          indexedArg59 \in {{TRUE}} |->
                                            <<"3">>
                                        ]
                                      >>
                                    >> } |->
                                  <<
                                    [
                                      terminalArg60 \in {<<1>>} |->
                                        <<"value1_OF_MODEL">>
                                    ]
                                  >>
                              ]):
                                parameter34)[
                                1
                              ],
                              <<
                                [ indexedArg61 \in {{TRUE}} |-> <<"1">> ], [
                                  indexedArg62 \in {{FALSE}} |->
                                    <<"2">>
                                ], [ indexedArg63 \in {{TRUE}} |-> <<"3">> ]
                              >>,
                              <<
                                [ indexedArg64 \in {{TRUE}} |-> <<"1">> ], [
                                  indexedArg65 \in {{FALSE}} |->
                                    <<"2">>
                                ], [ indexedArg66 \in {{TRUE}} |-> <<"3">> ]
                              >>,
                              <<
                                [ indexedArg67 \in {{TRUE}} |-> <<"1">> ], [
                                  indexedArg68 \in {{FALSE}} |->
                                    <<"2">>
                                ], [ indexedArg69 \in {{TRUE}} |-> <<"3">> ]
                              >>,
                              <<
                                [ indexedArg70 \in {{TRUE}} |-> <<"1">> ], [
                                  indexedArg71 \in {{FALSE}} |->
                                    <<"2">>
                                ], [ indexedArg72 \in {{TRUE}} |-> <<"3">> ]
                              >> }
                      }:
                        FALSE
                    IN
                    [field28 |-> 1])[
                      "field28"
                    ]
                    > 1
                  -> FALSE
                -> 1)
          ] EXCEPT
            !["field27"] = <<<<1>>, <<2>>, <<3>>>>
        ][
          "field27"
        ],
        <<<<1>>, <<2>>, <<3>>>>,
        <<<<1>>, <<2>>, <<3>>>>,
        <<<<1>>, <<2>>, <<3>>>> }:
        step < 5
          /\ var0'
            = { [field0 |-> "1", field1 |-> TRUE],
              [field0 |-> "2", field1 |-> FALSE],
              [field0 |-> "3", field1 |-> TRUE] }
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  TRUE
      /= Op2(((CHOOSE bound7 \in (CHOOSE bound8 \in { (Head((Head([
          (Tail((label9 :: <<>>))) EXCEPT
            ![(LET (*
              @type: ((<<Str>>, Str, Set(Str)) => Int);
            *)
            LocalOp13(parameter10, parameter11, parameter12) ==
              (LET (*
                @type: ((<<{ field14: Seq(Bool), field15: MODEL }>>) => { field16: Bool, field17: <<{ field18: Int, field19: MODEL, field20: Bool }, Bool, Set(Str)>> });
              *)
              LocalOp15(parameter14) ==
                LET (*
                  @type: ((Int) => { field16: Bool, field17: <<{ field18: Int, field19: MODEL, field20: Bool }, Bool, Set(Str)>> });
                *)
                LocalOp17(parameter16) ==
                  [field16 |-> FALSE,
                    field17 |->
                      <<
                        [field18 |-> parameter16,
                          field19 |-> "default_OF_MODEL",
                          field20 |-> FALSE], FALSE, parameter12
                      >>]
                IN
                [field16 |-> FALSE,
                  field17 |->
                    <<
                      [field18 |-> 1,
                        field19 |-> "default_OF_MODEL",
                        field20 |-> FALSE], FALSE, { "1", "2", "3" }
                    >>]
              IN
              Head(<<1, 2, 3>>))
            IN
            step)
              + 1] =
              <<
                <<
                  <<[field13 |-> "value1_OF_MODEL"]>>, 1, <<
                    [ indexedArg18 \in {1} |-> {"1"} ]
                  >>, "value1_OF_MODEL"
                >>, <<
                  <<[field13 |-> "value2_OF_MODEL"]>>, 2, <<
                    [ indexedArg19 \in {2} |-> {"2"} ]
                  >>, "value2_OF_MODEL"
                >>, <<
                  <<[field13 |-> "value3_OF_MODEL"]>>, 3, <<
                    [ indexedArg20 \in {3} |-> {"3"} ]
                  >>, "value3_OF_MODEL"
                >>
              >>
        ]))))[
          3
        ],
        <<[ terminalArg21 \in { 1, 2, 3 } |-> { "1", "2", "3" } ]>>,
        <<[ terminalArg22 \in { 1, 2, 3 } |-> { "1", "2", "3" } ]>>,
        <<[ terminalArg23 \in { 1, 2, 3 } |-> { "1", "2", "3" } ]>> }
        \union { <<[ indexedArg24 \in {1} |-> {"1"} ]>>,
          <<[ indexedArg25 \in {2} |-> {"2"} ]>>,
          <<[ indexedArg26 \in {3} |-> {"3"} ]>> }:
        FALSE)[
        1
      ][
        step
      ]:
        FALSE)
        \in { "1", "2", "3" }))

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
