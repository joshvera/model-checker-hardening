------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Set(MODEL);
  *)
  var0

VARIABLE
  (*
    @type: <<{ field0: { field1: MODEL } }>>;
  *)
  var1

VARIABLE
  (*
    @type: Bool;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => { field2: Bool, field3: Str });
*)
Op3 ==
  CHOOSE bound4 \in { [field2 |-> FALSE, field3 |-> ""],
    [field2 |->
        <<
          FALSE, "", <<
            <<"1", "value1_OF_MODEL">>, <<"2", "value2_OF_MODEL">>, <<
              "3", "value3_OF_MODEL"
            >>
          >>, [field4 |-> { TRUE, FALSE }, field5 |-> <<"", "", FALSE>>]
        >>
          /= <<
            ((CHOOSE bound5 \in CHOOSE bound6 \in { { (-2
                    <= (CASE (Tail([field6 |-> <<1>>]["field6"]))[
                        (Head((LET (*
                          @type: ((Str, Bool) => <<Set(<<Bool>>)>>);
                        *)
                        LocalOp9(parameter7, parameter8) ==
                          <<
                            {(Head((Append(<<
                              (IF parameter8 THEN <<FALSE>> ELSE <<parameter8>>)
                            >>, <<FALSE>>))))}
                          >>
                        IN
                        [field9 |-> <<1>>,
                          field10 |->
                            <<
                              "", <<FALSE>>, [field7 |-> "default_OF_MODEL",
                                field8 |-> ""], {TRUE}
                            >>])[
                          "field9"
                        ]))
                      ]
                        >= 1
                        -> 1)),
                  FALSE },
                { TRUE, FALSE },
                { TRUE, FALSE },
                { TRUE, FALSE },
                { TRUE, FALSE },
                { TRUE, FALSE } }:
                FALSE:
                bound5)), "", <<
              <<"1", "value1_OF_MODEL">>, <<"2", "value2_OF_MODEL">>, <<
                "3", "value3_OF_MODEL"
              >>
            >>, [field4 |-> { TRUE, FALSE }, field5 |-> <<"", "", FALSE>>]
          >>,
      field3 |-> ""],
    [field2 |-> FALSE, field3 |-> ""],
    [field2 |-> FALSE, field3 |-> ""],
    [field2 |-> FALSE, field3 |-> ""] }:
    FALSE

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = {(CHOOSE bound10 \in { "default_OF_MODEL",
        (label11 ::
          (Head([field13 |-> "",
            field14 |-> <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>][
            "field14"
          ][
            (CASE label12 :: (FALSE) -> Head(<<>>) [] OTHER -> 1)
          ]))) }:
        (SubSeq((IF LET (*
          @type: (() => Seq(Set(MODEL)));
        *)
        LocalOp13 ==
          Head([
            (label14 ::
              (Head(<<
                [field15 |-> <<<<<<{"value1_OF_MODEL"}>>>>>>], [field15 |->
                    <<<<<<{"value2_OF_MODEL"}>>>>>>]
              >>)))[
              "field15"
            ] EXCEPT
              ![1] =
                IF (CASE (CHOOSE bound15 \in { (CASE (CASE TRUE
                          -> (Head([field18 |->
                              [field17 |->
                                  [
                                    terminalArg16 \in { "1", "2", "3" } |->
                                      <<
                                        <<[field16 |-> 1], TRUE>>, <<
                                          [field16 |-> 2], FALSE
                                        >>, <<[field16 |-> 3], TRUE>>
                                      >>
                                  ]]][
                            "field18"
                          ][
                            "field17"
                          ][
                            ""
                          ]))[
                            1
                          ])[
                        "field16"
                      ]
                        <= 1
                        -> [ terminalArg17 \in { "1", "2", "3" } |-> 1 ]),
                    [ terminalArg18 \in { "1", "2", "3" } |-> 1 ] }:
                    FALSE)[
                    ""
                  ]
                    >= 1
                    -> 1)
                  % 1
                  < 1
                THEN <<<<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>>>>
                ELSE <<<<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>>>>
          ][
            1
          ])
        IN
        FALSE
        THEN [
          terminalArg19 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            <<TRUE, FALSE>>
        ]
        ELSE [
          terminalArg20 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
            <<TRUE, FALSE>>
        ])[
          bound10
        ], 1, 1))[
          1
        ])}
    /\ var1 = <<[field0 |-> [field1 |-> "default_OF_MODEL"]]>>
    /\ var2 = FALSE
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          = { (Head((CHOOSE bound21 \in [
              (CASE var2
                  -> [
                    [
                      terminalArg65 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        { <<[field19 |-> "value1_OF_MODEL"]>>,
                          <<[field19 |-> "value2_OF_MODEL"]>> }
                    ] EXCEPT
                      ![(Head((CHOOSE bound22 \in {}:
                        LET (*
                          @type: ((Str, Str) => Str);
                        *)
                        LocalOp25(parameter23, parameter24) ==
                          label26 :: (label27 :: parameter23)
                        IN
                        (CHOOSE bound28 \in {[
                          (Head(<<>>)) EXCEPT
                            !["model29_OF_MODEL"] =
                              \E q30 \in { (CHOOSE bound31 \in { [field22 |->
                                      (CHOOSE bound32 \in { (CHOOSE bound33 \in CASE var2
                                            /\ FALSE
                                            /\ var2
                                            /\ FALSE
                                            -> Head(<<
                                              {<<
                                                1, [field23 |->
                                                    "value1_OF_MODEL",
                                                  field24 |-> TRUE], <<
                                                  [field21 |->
                                                      [
                                                        indexedArg34 \in
                                                          {[field20 |->
                                                              [
                                                                indexedArg35 \in
                                                                  {1} |->
                                                                  "value1_OF_MODEL"
                                                              ]]} |->
                                                          <<1>>
                                                      ]]
                                                >>
                                              >>}
                                            >>)
                                          [] OTHER
                                            -> IF var2
                                            THEN {<<
                                              1, [field23 |-> "value1_OF_MODEL",
                                                field24 |-> TRUE], <<
                                                [field21 |->
                                                    [
                                                      indexedArg36 \in
                                                        {[field20 |->
                                                            [
                                                              indexedArg37 \in
                                                                {1} |->
                                                                "value1_OF_MODEL"
                                                            ]]} |->
                                                        <<1>>
                                                    ]]
                                              >>
                                            >>}
                                            ELSE {<<
                                              1, [field23 |-> "value1_OF_MODEL",
                                                field24 |-> TRUE], <<
                                                [field21 |->
                                                    [
                                                      indexedArg38 \in
                                                        {[field20 |->
                                                            [
                                                              indexedArg39 \in
                                                                {1} |->
                                                                "value1_OF_MODEL"
                                                            ]]} |->
                                                        <<1>>
                                                    ]]
                                              >>
                                            >>}:
                                          (CASE FALSE
                                              -> [
                                                terminalArg40 \in {1} |->
                                                  var2
                                              ])[
                                            <<1, 1, "">>[1]
                                          ]),
                                        (CHOOSE bound41 \in {1}
                                          \X {[field23 |-> "default_OF_MODEL",
                                            field24 |-> FALSE]}
                                          \X (CHOOSE bound42 \in {{<<
                                            [field21 |->
                                                [
                                                  indexedArg43 \in
                                                    {[field20 |->
                                                        [
                                                          indexedArg44 \in {1} |->
                                                            "value1_OF_MODEL"
                                                        ]]} |->
                                                    <<1>>
                                                ]]
                                          >>}}:
                                            var2):
                                          IF "" = "" THEN var2 ELSE <<TRUE>>[1])
                                      }:
                                        \A q45 \in { (Head(<<
                                            <<
                                              [field25 |->
                                                  {<<"value1_OF_MODEL">>},
                                                field26 |-> <<"1">>,
                                                field27 |->
                                                  <<
                                                    "value1_OF_MODEL", <<"1">>, "value1_OF_MODEL",
                                                    TRUE
                                                  >>,
                                                field28 |-> 1]
                                            >>
                                          >>))[
                                            (IF FALSE THEN 1 ELSE 1)
                                          ],
                                          (IF var2
                                          THEN IF var2
                                          THEN [field25 |->
                                              {<<"value1_OF_MODEL">>},
                                            field26 |-> <<"1">>,
                                            field27 |->
                                              <<
                                                "default_OF_MODEL", <<"">>, "default_OF_MODEL",
                                                FALSE
                                              >>,
                                            field28 |-> 1]
                                          ELSE [field25 |->
                                              {<<"value1_OF_MODEL">>},
                                            field26 |-> <<"1">>,
                                            field27 |->
                                              <<
                                                "default_OF_MODEL", <<"">>, "default_OF_MODEL",
                                                var2
                                              >>,
                                            field28 |-> 1]
                                          ELSE Head(<<
                                            [field25 |-> {<<"value1_OF_MODEL">>},
                                              field26 |-> <<"1">>,
                                              field27 |->
                                                <<
                                                  "value1_OF_MODEL", <<"1">>, "value1_OF_MODEL",
                                                  TRUE
                                                >>,
                                              field28 |-> 1]
                                          >>)) }:
                                          (CASE FALSE
                                              -> [
                                                terminalArg46 \in
                                                  { TRUE, FALSE } |->
                                                  [field29 |-> var2]
                                              ]
                                            [] FALSE
                                              -> [
                                                terminalArg47 \in
                                                  { TRUE, FALSE } |->
                                                  [field29 |-> var2]
                                              ]
                                            [] OTHER
                                              -> [
                                                terminalArg48 \in
                                                  { TRUE, FALSE } |->
                                                  [field29 |-> FALSE]
                                              ])[
                                            (1 \notin { 1, 2 })
                                          ][
                                            "field29"
                                          ])[
                                        3
                                      ]][
                                    "field22"
                                  ][
                                    1
                                  ][
                                    "field21"
                                  ][
                                    (CHOOSE bound49 \in {}: var2)
                                  ],
                                  [
                                    (CASE var2
                                        -> CHOOSE bound50 \in IF CHOOSE bound51 \in
                                        { (TRUE
                                            <=> Head((Append(<<"1">>, "")))
                                              \in {<<"">>[1]}),
                                          ((CASE IsFiniteSet({[field32 |->
                                                [field33 |-> TRUE,
                                                  field34 |-> 1]]})
                                              -> IF var2
                                              THEN [field30 |->
                                                  "default_OF_MODEL",
                                                field31 |->
                                                  [
                                                    terminalArg52 \in {"1"} |->
                                                      FALSE
                                                  ]]
                                              ELSE [field30 |->
                                                  "default_OF_MODEL",
                                                field31 |->
                                                  [
                                                    terminalArg53 \in {"1"} |->
                                                      var2
                                                  ]]
                                            [] FALSE
                                              -> <<
                                                [field30 |-> "default_OF_MODEL",
                                                  field31 |->
                                                    [
                                                      terminalArg54 \in {"1"} |->
                                                        var2
                                                    ]], 1, "", <<TRUE>>, FALSE, [field35 |->
                                                    var0]
                                              >>[
                                                1
                                              ])
                                            \in {[field30 |-> "value1_OF_MODEL",
                                              field31 |->
                                                [
                                                  indexedArg55 \in {"1"} |->
                                                    TRUE
                                                ]]}
                                            => var2) }:
                                          var2
                                        THEN { [
                                            indexedArg56 \in
                                              {[
                                                indexedArg57 \in {TRUE} |->
                                                  "1"
                                              ]} |->
                                              <<1>>
                                          ],
                                          [
                                            indexedArg58 \in
                                              {[
                                                indexedArg59 \in {FALSE} |->
                                                  "2"
                                              ]} |->
                                              <<2>>
                                          ] }
                                        ELSE { [
                                            indexedArg60 \in
                                              {[
                                                indexedArg61 \in {TRUE} |->
                                                  "1"
                                              ]} |->
                                              <<1>>
                                          ],
                                          [
                                            indexedArg62 \in
                                              {[
                                                indexedArg63 \in {FALSE} |->
                                                  "2"
                                              ]} |->
                                              <<2>>
                                          ] }:
                                          var2)[
                                      [
                                        terminalArg64 \in { TRUE, FALSE } |->
                                          ""
                                      ]
                                    ] EXCEPT
                                      ![1] = 1
                                  ],
                                  <<1, 2>>,
                                  <<1, 2>> }:
                                  FALSE),
                                <<1, 2, 3>>,
                                <<1, 2, 3>>,
                                <<1, 2, 3>> }:
                                var2
                        ]}:
                          FALSE)[
                          "default_OF_MODEL"
                        ])))[
                        { TRUE, FALSE }
                      ]] =
                        { <<[field19 |-> "value1_OF_MODEL"]>>,
                          <<[field19 |-> "value2_OF_MODEL"]>> }
                  ]) EXCEPT
                !["default_OF_MODEL"] =
                  { <<[field19 |-> "value1_OF_MODEL"]>>,
                    <<[field19 |-> "value2_OF_MODEL"]>> }
            ][
              "default_OF_MODEL"
            ]:
              var2)))[
              "field19"
            ],
            "default_OF_MODEL" }
        /\ var2' = FALSE
        /\ UNCHANGED var1
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv == [field11 |-> <<[field12 |-> FALSE], step>>[1]["field12"]]["field11"]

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
