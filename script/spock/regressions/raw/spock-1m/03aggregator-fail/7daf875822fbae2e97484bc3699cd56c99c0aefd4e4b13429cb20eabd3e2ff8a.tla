------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: { field0: Bool };
  *)
  var0

VARIABLE
  (*
    @type: <<Seq(Int)>>;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Bool);
*)
Init ==
  var0 \in <<{ [field0 |-> TRUE], [field0 |-> FALSE] }>>[1]
    /\ var1
      = (LET (*
        @type: ((<<Int>>, Seq(MODEL), Bool) => <<Seq(Int)>>);
      *)
      LocalOp5(parameter2, parameter3, parameter4) ==
        Head(<<
          ((LET (*
            @type: (() => Seq(<<Seq(Int)>>));
          *)
          LocalOp6 ==
            CHOOSE bound7 \in {
              (<<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>):
                mapped8 \in
                  (LET (*
                    @type: (({ field1: <<Set(Int), Bool, Int>>, field2: Bool }) => (<<Str>> -> <<Bool, Bool>>));
                  *)
                  LocalOp11(parameter10) ==
                    [
                      [field6 |->
                          CHOOSE bound12 \in { [field11 |->
                                CASE CASE (LET (*
                                      @type: ((Str, Set(Int)) => (((MODEL -> MODEL) -> Seq(MODEL)) -> { field12: Bool, field13: Seq(Str) }));
                                    *)
                                    LocalOp15(parameter13, parameter14) ==
                                      (LET (*
                                        @type: ((Seq(Seq(Int)), Int) => Set(Int));
                                      *)
                                      LocalOp18(parameter16, parameter17) ==
                                        (Head([
                                          [field17 |->
                                              [
                                                terminalArg19 \in
                                                  { [
                                                      indexedArg20 \in {"1"} |->
                                                        "1"
                                                    ],
                                                    [
                                                      indexedArg21 \in {"2"} |->
                                                        "2"
                                                    ],
                                                    [
                                                      indexedArg22 \in {"3"} |->
                                                        "3"
                                                    ] } |->
                                                  [
                                                    terminalArg23 \in
                                                      { "1", "2", "3" } |->
                                                      parameter4
                                                  ]
                                              ],
                                            field18 |-> FALSE,
                                            field19 |->
                                              <<
                                                <<
                                                  [
                                                    indexedArg24 \in {1} |->
                                                      {1}
                                                  ], "value1_OF_MODEL", [field14 |->
                                                      "1"], <<{TRUE}>>
                                                >>, <<
                                                  [
                                                    indexedArg25 \in {2} |->
                                                      {2}
                                                  ], "value2_OF_MODEL", [field14 |->
                                                      "2"], <<{FALSE}>>
                                                >>, <<
                                                  [
                                                    indexedArg26 \in {3} |->
                                                      {3}
                                                  ], "value3_OF_MODEL", [field14 |->
                                                      "3"], <<{TRUE}>>
                                                >>
                                              >>,
                                            field20 |->
                                              [field15 |->
                                                  [field16 |-> parameter13]],
                                            field21 |-> parameter4,
                                            field22 |->
                                              [
                                                terminalArg27 \in
                                                  { <<"1">>, <<"2">>, <<"3">> } |->
                                                  ""
                                              ]] EXCEPT
                                            !["field19"] =
                                              LET (*
                                                @type: (() => Seq(<<(Int -> Set(Int)), MODEL, { field14: Str }, <<Set(Bool)>>>>));
                                              *)
                                              LocalOp28 ==
                                                <<
                                                  <<
                                                    [
                                                      indexedArg29 \in {1} |->
                                                        {1}
                                                    ], "value1_OF_MODEL", [field14 |->
                                                        "1"], <<{TRUE}>>
                                                  >>, <<
                                                    [
                                                      indexedArg30 \in {2} |->
                                                        {2}
                                                    ], "value2_OF_MODEL", [field14 |->
                                                        "2"], <<{FALSE}>>
                                                  >>, <<
                                                    [
                                                      indexedArg31 \in {3} |->
                                                        {3}
                                                    ], "value3_OF_MODEL", [field14 |->
                                                        "3"], <<{TRUE}>>
                                                  >>
                                                >>
                                              IN
                                              <<
                                                <<
                                                  [
                                                    indexedArg32 \in {1} |->
                                                      {1}
                                                  ], "value1_OF_MODEL", [field14 |->
                                                      "1"], <<{TRUE}>>
                                                >>, <<
                                                  [
                                                    indexedArg33 \in {2} |->
                                                      {2}
                                                  ], "value2_OF_MODEL", [field14 |->
                                                      "2"], <<{FALSE}>>
                                                >>, <<
                                                  [
                                                    indexedArg34 \in {3} |->
                                                      {3}
                                                  ], "value3_OF_MODEL", [field14 |->
                                                      "3"], <<{TRUE}>>
                                                >>
                                              >>
                                        ][
                                          "field19"
                                        ]))[
                                          1
                                        ][
                                          (Len([
                                            arg35 \in
                                              [field23 |->
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" }][
                                                "field23"
                                              ]
                                                \intersect {"default_OF_MODEL"} |->
                                              CHOOSE bound36 \in <<
                                                {<<
                                                  [
                                                    indexedArg37 \in {{TRUE}} |->
                                                      TRUE
                                                  ]
                                                >>}, {<<
                                                  [
                                                    indexedArg38 \in {{FALSE}} |->
                                                      FALSE
                                                  ]
                                                >>}
                                              >>[
                                                parameter17
                                              ]:
                                                ~FALSE
                                          ][
                                            (<<
                                              <<"value1_OF_MODEL">>, <<
                                                "value2_OF_MODEL"
                                              >>
                                            >>
                                              \o <<
                                                <<"value1_OF_MODEL">>, <<
                                                  "value2_OF_MODEL"
                                                >>
                                              >>)[
                                              (label39 :: 1)
                                            ][
                                              parameter17
                                            ]
                                          ]))
                                        ]
                                      IN
                                      (label40 ::
                                        <<
                                          parameter4, { "value1_OF_MODEL",
                                            "value2_OF_MODEL" }, "default_OF_MODEL",
                                          <<
                                            <<
                                              [
                                                indexedArg41 \in {TRUE} |->
                                                  [
                                                    indexedArg42 \in
                                                      {[
                                                        indexedArg43 \in
                                                          {[
                                                            indexedArg44 \in
                                                              {"value1_OF_MODEL"} |->
                                                              "value1_OF_MODEL"
                                                          ]} |->
                                                          <<"value1_OF_MODEL">>
                                                      ]} |->
                                                      [field12 |-> TRUE,
                                                        field13 |-> <<"1">>]
                                                  ]
                                              ]
                                            >>, <<
                                              [
                                                indexedArg45 \in {FALSE} |->
                                                  [
                                                    indexedArg46 \in
                                                      {[
                                                        indexedArg47 \in
                                                          {[
                                                            indexedArg48 \in
                                                              {"value2_OF_MODEL"} |->
                                                              "value2_OF_MODEL"
                                                          ]} |->
                                                          <<"value2_OF_MODEL">>
                                                      ]} |->
                                                      [field12 |-> FALSE,
                                                        field13 |-> <<"2">>]
                                                  ]
                                              ]
                                            >>, <<
                                              [
                                                indexedArg49 \in {TRUE} |->
                                                  [
                                                    indexedArg50 \in
                                                      {[
                                                        indexedArg51 \in
                                                          {[
                                                            indexedArg52 \in
                                                              {"value3_OF_MODEL"} |->
                                                              "value3_OF_MODEL"
                                                          ]} |->
                                                          <<"value3_OF_MODEL">>
                                                      ]} |->
                                                      [field12 |-> TRUE,
                                                        field13 |-> <<"3">>]
                                                  ]
                                              ]
                                            >>
                                          >>
                                        >>)[
                                        4
                                      ][
                                        (CASE IF parameter4
                                          THEN (label53 :: <<{1}, {2}, {3}>>)
                                            \in (label54 ::
                                              { <<{1}>>, <<{2}>>, <<{3}>> })
                                          ELSE <<
                                            <<[field24 |-> "value1_OF_MODEL"]>>,
                                            <<[field24 |-> "value2_OF_MODEL"]>>
                                          >>
                                            \notin { <<
                                                <<
                                                  [field24 |-> "value1_OF_MODEL"]
                                                >>
                                              >>,
                                              <<
                                                <<
                                                  [field24 |-> "value2_OF_MODEL"]
                                                >>
                                              >> }
                                            <=> parameter13
                                              \notin { "1", "2", "3" }
                                            -> (CHOOSE bound55 \in parameter14
                                              \union { 1, 2, 3 }:
                                              ~FALSE)
                                              * (1 + 1 \div 1))
                                      ][
                                        1
                                      ])[
                                        (CASE parameter4 -> parameter4
                                          [] ((label56 ::
                                            <<
                                              [field25 |-> 1], [field25 |-> 2], [field25 |->
                                                  3]
                                            >>)[
                                            (LET (*
                                              @type: ((Set(Bool), MODEL, { field26: Seq(Set(MODEL)), field27: Str, field28: Set(Bool) }) => Int);
                                            *)
                                            LocalOp60(parameter57, parameter58, parameter59) ==
                                              1
                                            IN
                                            1)
                                          ][
                                            "field25"
                                          ]
                                            \div ((label61 ::
                                              (CHOOSE bound62 \in parameter14:
                                                FALSE))
                                              - (IF 1 > 1
                                              THEN 1
                                              ELSE label63 :: 1)))
                                            \div Head((CHOOSE bound64 \in IF parameter4
                                            THEN { <<<<1>>>>,
                                              <<<<2>>>>,
                                              <<<<3>>>> }
                                            ELSE { <<<<1>>>>,
                                              <<<<2>>>>,
                                              <<<<3>>>> }:
                                              CHOOSE bound65 \in { TRUE, FALSE }:
                                                bound65)[
                                              ((1 * 1) ^ (1 - 1))
                                            ])
                                            <= 1
                                            -> parameter4)
                                      ]
                                    IN
                                    [
                                      terminalArg66 \in
                                        { [
                                            indexedArg67 \in
                                              {[
                                                indexedArg68 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "value1_OF_MODEL"
                                              ]} |->
                                              <<"value1_OF_MODEL">>
                                          ],
                                          [
                                            indexedArg69 \in
                                              {[
                                                indexedArg70 \in
                                                  {"value2_OF_MODEL"} |->
                                                  "value2_OF_MODEL"
                                              ]} |->
                                              <<"value2_OF_MODEL">>
                                          ] } |->
                                        [field12 |-> FALSE,
                                          field13 |-> <<"1", "2", "3">>]
                                    ])[
                                      [
                                        terminalArg71 \in
                                          { [
                                              indexedArg72 \in
                                                {"value1_OF_MODEL"} |->
                                                "value1_OF_MODEL"
                                            ],
                                            [
                                              indexedArg73 \in
                                                {"value2_OF_MODEL"} |->
                                                "value2_OF_MODEL"
                                            ] } |->
                                          parameter3
                                      ]
                                    ][
                                      "field12"
                                    ]
                                      -> parameter4
                                    -> <<
                                      FALSE, [
                                        terminalArg74 \in { {TRUE}, {FALSE} } |->
                                          parameter4
                                      ]
                                    >>][
                              "field11"
                            ][
                              2
                            ],
                            [ terminalArg75 \in { {TRUE}, {FALSE} } |-> FALSE ],
                            [
                              terminalArg76 \in { {TRUE}, {FALSE} } |->
                                parameter4
                            ],
                            [ terminalArg77 \in { {TRUE}, {FALSE} } |-> FALSE ],
                            [
                              terminalArg78 \in { {TRUE}, {FALSE} } |->
                                parameter4
                            ],
                            [ terminalArg79 \in { {TRUE}, {FALSE} } |-> FALSE ] }:
                            parameter4,
                        field7 |-> "default_OF_MODEL",
                        field8 |->
                          [field3 |-> <<1, 2, 3>>,
                            field4 |-> FALSE,
                            field5 |-> ""],
                        field9 |->
                          [
                            terminalArg80 \in { <<"1">>, <<"2">>, <<"3">> } |->
                              <<parameter4, FALSE>>
                          ],
                        field10 |-> <<"1", "2", "3">>] EXCEPT
                        !["field9"] =
                          [
                            terminalArg81 \in { <<"1">>, <<"2">>, <<"3">> } |->
                              <<parameter4, FALSE>>
                          ]
                    ][
                      "field9"
                    ]
                  IN
                  <<<<{1}>>, <<{2}>>, <<{3}>>>>)[
                    1
                  ][
                    1
                  ],
                mapped9 \in { TRUE, FALSE }
            }:
              parameter4
          IN
          Append(<<<<<<1>>>>, <<<<2>>>>, <<<<3>>>>>>, <<<<1, 2, 3>>>>)))
        >>[
          1
        ])
      IN
      <<<<1, 2, 3>>>>)
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam82 \in {(((Len((label83 ::
        [
          <<
            (label84 ::
              (LET (*
                @type: ((Seq(Set(Seq(MODEL)))) => Bool);
              *)
              LocalOp86(parameter85) ==
                \E q87 \in Head((IF CASE IsFiniteSet({(LET (*
                    @type: (() => MODEL);
                  *)
                  LocalOp88 == label89 :: (Head(<<>>))
                  IN
                  "model90_OF_MODEL")})
                    -> [field29 |->
                        \A q91 \in { (IF label92 :: TRUE
                          THEN [
                            [
                              (CASE IF <<>>
                                  = (LET (*
                                    @type: (() => Seq(Bool));
                                  *)
                                  LocalOp93 ==
                                    Tail((CASE IF { FALSE,
                                        FALSE,
                                        FALSE,
                                        FALSE,
                                        FALSE }
                                        = { FALSE, FALSE }
                                      THEN <<"", "default_OF_MODEL", FALSE>>[3]
                                        = <<FALSE, 1>>[1]
                                      ELSE 1 \div 1
                                        > [
                                          terminalArg94 \in { "1", "2", "3" } |->
                                            1
                                        ][
                                          ""
                                        ]
                                        -> (LET (*
                                          @type: (() => Seq(Bool));
                                        *)
                                        LocalOp95 == <<TRUE, FALSE>>
                                        IN
                                        LET (*
                                          @type: ((Bool, (Seq(<<Int, Bool, Str, Bool, Bool>>) -> Int), MODEL, Bool, Set(Set(<<Bool, Int, Str, Bool, Bool, Bool, Bool>>))) => Seq(Bool));
                                        *)
                                        LocalOp101(parameter96, parameter97, parameter98,
                                        parameter99, parameter100) ==
                                          [
                                            <<TRUE, FALSE>> EXCEPT
                                              ![1] = parameter96
                                          ]
                                        IN
                                        label102 :: <<TRUE, FALSE>>)
                                          \o (IF CASE FALSE -> FALSE
                                            [] FALSE -> FALSE
                                            [] FALSE -> FALSE
                                          THEN <<TRUE, FALSE>>
                                          ELSE LET (*
                                            @type: (() => Seq(Bool));
                                          *)
                                          LocalOp103 == <<TRUE, FALSE>>
                                          IN
                                          <<TRUE, FALSE>>)
                                      [] (LET (*
                                          @type: (({ field32: { field33: (Str -> Str), field34: Seq(MODEL) }, field35: Seq(MODEL) }, (Set(Bool) -> <<(Str -> Str)>>)) => Str);
                                        *)
                                        LocalOp106(parameter104, parameter105) ==
                                          CHOOSE bound107 \in { "1", "2", "3" }:
                                            FALSE
                                        IN
                                        LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp108 == 1 > 1
                                        IN
                                        LET (*
                                          @type: ((Str) => Bool);
                                        *)
                                        LocalOp110(parameter109) ==
                                          \A q111 \in { <<1>>, <<2>>, <<3>> }:
                                            FALSE
                                        IN
                                        LET (*
                                          @type: ((MODEL, Str, Set({ field36: { field37: Str }, field38: <<Bool>>, field39: Bool, field40: MODEL })) => Bool);
                                        *)
                                        LocalOp115(parameter112, parameter113, parameter114) ==
                                          [field41 |->
                                              { <<"1", 1>>,
                                                <<"2", 2>>,
                                                <<"3", 3>> },
                                            field42 |-> FALSE][
                                            "field42"
                                          ]
                                        IN
                                        <<TRUE, FALSE>>[1])
                                        \/ Append(<<<<TRUE>>, <<FALSE>>>>, <<
                                          TRUE, FALSE
                                        >>)
                                          /= (CASE FALSE
                                              -> <<<<TRUE>>, <<FALSE>>>>
                                            [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                            [] OTHER -> <<<<TRUE>>, <<FALSE>>>>)
                                        \/ (LET (*
                                          @type: (() => ({ field43: <<MODEL>> } -> Seq(Int)));
                                        *)
                                        LocalOp116 ==
                                          Head(<<
                                            [
                                              indexedArg117 \in
                                                {[field43 |->
                                                    <<"value1_OF_MODEL">>]} |->
                                                <<1>>
                                            ], [
                                              indexedArg118 \in
                                                {[field43 |->
                                                    <<"value2_OF_MODEL">>]} |->
                                                <<2>>
                                            ], [
                                              indexedArg119 \in
                                                {[field43 |->
                                                    <<"value3_OF_MODEL">>]} |->
                                                <<3>>
                                            ]
                                          >>)
                                        IN
                                        LET (*
                                          @type: (((Int -> Set(Int)), Str, (Seq(Str) -> Int), <<({ field44: Int } -> <<Str, Str, Bool, Int, Str, Bool, MODEL>>)>>) => Bool);
                                        *)
                                        LocalOp124(parameter120, parameter121, parameter122,
                                        parameter123) ==
                                          FALSE
                                        IN
                                        FALSE)
                                        \/ (FALSE \/ FALSE)
                                          /= ({ "1", "2", "3" }
                                            \subseteq { "1", "2", "3" })
                                        -> SubSeq(((IF FALSE
                                        THEN <<TRUE, FALSE>>
                                        ELSE <<TRUE, FALSE>>)
                                          \o Head(<<<<TRUE>>, <<FALSE>>>>)), (label125 ::
                                          (1 \div 1)), ((1 + 1)
                                          \div Len(<<"1", "2", "3">>)))
                                      [] OTHER
                                        -> (LET (*
                                          @type: ((((<<{ field45: Bool, field46: Str }, Bool>>) => <<{ field47: Int }, Str>>)) => Seq(Bool));
                                        *)
                                        LocalOp127(parameter126(_)) ==
                                          LET (*
                                            @type: ((Str, (MODEL -> Int)) => Seq(Bool));
                                          *)
                                          LocalOp130(parameter128, parameter129) ==
                                            CASE FALSE -> <<TRUE, FALSE>>
                                              [] OTHER -> <<TRUE, FALSE>>
                                          IN
                                          <<
                                            <<TRUE, FALSE>>, [
                                              terminalArg131 \in
                                                { [field48 |-> "1",
                                                    field49 |-> 1],
                                                  [field48 |-> "2",
                                                    field49 |-> 2],
                                                  [field48 |-> "3",
                                                    field49 |-> 3] } |->
                                                <<"">>
                                            ]
                                          >>[
                                            1
                                          ]
                                        IN
                                        (CASE FALSE -> <<TRUE, FALSE>>
                                          [] OTHER -> <<TRUE, FALSE>>)
                                          \o (CHOOSE bound132 \in { <<TRUE>>,
                                            <<FALSE>> }:
                                            FALSE))))
                                  IN
                                  CASE { [field50 |-> "default_OF_MODEL",
                                        field51 |-> 1,
                                        field52 |->
                                          <<
                                            [
                                              terminalArg133 \in { 1, 2 } |->
                                                ""
                                            ]
                                          >>,
                                        field53 |-> "default_OF_MODEL"][
                                        "field50"
                                      ],
                                      [field54 |-> "default_OF_MODEL",
                                        field55 |-> "default_OF_MODEL"][
                                        "field55"
                                      ],
                                      "model134_OF_MODEL",
                                      [
                                        terminalArg135 \in { "1", "2" } |->
                                          [
                                            terminalArg136 \in {TRUE} |->
                                              "default_OF_MODEL"
                                          ]
                                      ][
                                        ""
                                      ][
                                        (\A q137 \in { <<1>>, <<2>> }: FALSE)
                                      ],
                                      (label138 :: <<1, "default_OF_MODEL">>[2]),
                                      (label139 ::
                                        [
                                          terminalArg140 \in
                                            { <<{<<"value1_OF_MODEL">>}>>,
                                              <<{<<"value2_OF_MODEL">>}>> } |->
                                            "default_OF_MODEL"
                                        ][
                                          parameter85
                                        ]),
                                      "model141_OF_MODEL" }
                                      = {(Head((CHOOSE bound142 \in { <<
                                          "value1_OF_MODEL"
                                        >>,
                                        <<"value2_OF_MODEL">> }:
                                        FALSE)))}
                                      -> CASE IF [field56 |-> 1]["field56"]
                                          /= (IF FALSE THEN 1 ELSE 1)
                                        THEN "default_OF_MODEL"
                                            \in { "value1_OF_MODEL",
                                              "value2_OF_MODEL" }
                                        ELSE <<
                                          <<FALSE>>, <<<<TRUE>>, <<FALSE>>>>
                                        >>[
                                          1
                                        ][
                                          1
                                        ]
                                          -> IF -1 >= 1 \div 1
                                          THEN SubSeq((CASE FALSE
                                              -> <<TRUE, FALSE>>
                                            [] FALSE -> <<TRUE, FALSE>>
                                            [] FALSE -> <<TRUE, FALSE>>
                                            [] OTHER -> <<TRUE, FALSE>>), (Len(<<
                                            "value1_OF_MODEL", "value2_OF_MODEL"
                                          >>)), (label143 :: 1))
                                          ELSE Head((IF FALSE
                                          THEN <<<<TRUE>>, <<FALSE>>>>
                                          ELSE <<<<TRUE>>, <<FALSE>>>>))
                                        [] 1 > 1 -> <<TRUE, FALSE>>
                                        [] FALSE -> <<TRUE, FALSE>>
                                    [] FALSE -> <<TRUE, FALSE>>
                                    [] OTHER -> <<TRUE, FALSE>>)
                                THEN FALSE
                                ELSE FALSE
                                  -> [
                                    terminalArg144 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg145 \in
                                          { <<
                                              [field30 |-> 1, field31 |-> TRUE]
                                            >>,
                                            <<
                                              [field30 |-> 2, field31 |-> FALSE]
                                            >>,
                                            <<
                                              [field30 |-> 3, field31 |-> TRUE]
                                            >> } |->
                                          "default_OF_MODEL"
                                      ]
                                  ]
                                [] FALSE
                                  -> [
                                    terminalArg146 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg147 \in
                                          { <<
                                              [field30 |-> 1, field31 |-> TRUE]
                                            >>,
                                            <<
                                              [field30 |-> 2, field31 |-> FALSE]
                                            >>,
                                            <<
                                              [field30 |-> 3, field31 |-> TRUE]
                                            >> } |->
                                          "default_OF_MODEL"
                                      ]
                                  ]
                                [] FALSE
                                  -> [
                                    terminalArg148 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg149 \in
                                          { <<
                                              [field30 |-> 1, field31 |-> TRUE]
                                            >>,
                                            <<
                                              [field30 |-> 2, field31 |-> FALSE]
                                            >>,
                                            <<
                                              [field30 |-> 3, field31 |-> TRUE]
                                            >> } |->
                                          "default_OF_MODEL"
                                      ]
                                  ]
                                [] FALSE
                                  -> [
                                    terminalArg150 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg151 \in
                                          { <<
                                              [field30 |-> 1, field31 |-> TRUE]
                                            >>,
                                            <<
                                              [field30 |-> 2, field31 |-> FALSE]
                                            >>,
                                            <<
                                              [field30 |-> 3, field31 |-> TRUE]
                                            >> } |->
                                          "default_OF_MODEL"
                                      ]
                                  ]) EXCEPT
                                !["default_OF_MODEL"] =
                                  [
                                    terminalArg152 \in
                                      { <<[field30 |-> 1, field31 |-> TRUE]>>,
                                        <<[field30 |-> 2, field31 |-> FALSE]>>,
                                        <<[field30 |-> 3, field31 |-> TRUE]>> } |->
                                      "default_OF_MODEL"
                                  ]
                            ][
                              "default_OF_MODEL"
                            ] EXCEPT
                              ![<<[field30 |-> 1, field31 |-> FALSE]>>] =
                                "default_OF_MODEL"
                          ]
                          ELSE [
                            terminalArg153 \in
                              { <<[field30 |-> 1, field31 |-> TRUE]>>,
                                <<[field30 |-> 2, field31 |-> FALSE]>>,
                                <<[field30 |-> 3, field31 |-> TRUE]>> } |->
                              "default_OF_MODEL"
                          ]),
                          [
                            terminalArg154 \in
                              { <<[field30 |-> 1, field31 |-> TRUE]>>,
                                <<[field30 |-> 2, field31 |-> FALSE]>>,
                                <<[field30 |-> 3, field31 |-> TRUE]>> } |->
                              "default_OF_MODEL"
                          ],
                          [
                            terminalArg155 \in
                              { <<[field30 |-> 1, field31 |-> TRUE]>>,
                                <<[field30 |-> 2, field31 |-> FALSE]>>,
                                <<[field30 |-> 3, field31 |-> TRUE]>> } |->
                              "default_OF_MODEL"
                          ],
                          [
                            terminalArg156 \in
                              { <<[field30 |-> 1, field31 |-> TRUE]>>,
                                <<[field30 |-> 2, field31 |-> FALSE]>>,
                                <<[field30 |-> 3, field31 |-> TRUE]>> } |->
                              "default_OF_MODEL"
                          ] }:
                          FALSE][
                      "field29"
                    ]
                  [] FALSE -> FALSE
                  [] OTHER -> FALSE
                THEN <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>
                ELSE <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>)):
                  FALSE
              IN
              LET (*
                @type: ((MODEL) => Set((MODEL -> MODEL)));
              *)
              LocalOp158(parameter157) ==
                { [
                    indexedArg159 \in {"value1_OF_MODEL"} |->
                      "value1_OF_MODEL"
                  ],
                  [
                    indexedArg160 \in {"value2_OF_MODEL"} |->
                      "value2_OF_MODEL"
                  ] }
              IN
              LET (*
                @type: (((MODEL -> MODEL), { field57: Set(Seq(Bool)), field58: Seq({ field59: Str }) }) => { field60: Seq(Seq(Str)) });
              *)
              LocalOp163(parameter161, parameter162) ==
                [field60 |-> <<<<"1">>, <<"2">>, <<"3">>>>]
              IN
              FALSE))
          >> EXCEPT
            ![1] = FALSE
        ]))
        + 1)
        + 1)
        - 1)}:
        step < 5
          /\ FALSE
          /\ var0' = [field0 |-> FALSE]
          /\ UNCHANGED var1
          /\ step' = step + 1)
      \/ (step < 5
        /\ var0' = [field0 |-> FALSE]
        /\ var1' = var1
        /\ step' = step + 1
        /\ (var1' = var1
          \/ (CHOOSE bound164 \in { [
              (CASE IF FALSE
                THEN IF Cardinality({ (label165 ::
                    [
                      [
                        terminalArg188 \in {"value1_OF_MODEL"} |->
                          <<{1}, 1, <<FALSE>>>>
                      ] EXCEPT
                        ![Head((Tail((CASE (CASE label166 ::
                              ((CHOOSE bound167 \in {(-Len((((label168 ::
                                (CASE FALSE -> <<[field61 |-> <<1>>]>>
                                  [] OTHER -> <<[field61 |-> <<1>>]>>)[
                                  (CHOOSE bound169 \in {1}: FALSE)
                                ])[
                                "field61"
                              ]
                                \o <<1>>)
                                \o Head((Head([field62 |-> <<<<<<1>>>>>>,
                                  field63 |-> "",
                                  field64 |-> FALSE][
                                  "field62"
                                ]))))))}:
                                label170(bound167) :: var0["field0"])
                                \div ((IF ([
                                  <<
                                    ((CASE {"1"} \subseteq {"1"} -> <<>>
                                      [] {"1"} \subseteq {"1"}
                                        -> LET (*
                                          @type: (() => Seq(Bool));
                                        *)
                                        LocalOp171 == <<TRUE>>
                                        IN
                                        LET (*
                                          @type: ((Set((Set(MODEL) -> Str))) => Seq(Bool));
                                        *)
                                        LocalOp173(parameter172) == <<TRUE>>
                                        IN
                                        LET (*
                                          @type: ((Int) => MODEL);
                                        *)
                                        LocalOp175(parameter174) ==
                                          "default_OF_MODEL"
                                        IN
                                        LET (*
                                          @type: ((Str) => (Set((Bool -> Int)) -> { field65: Set(MODEL), field66: MODEL }));
                                        *)
                                        LocalOp177(parameter176) ==
                                          [
                                            terminalArg178 \in
                                              {{[
                                                indexedArg179 \in {TRUE} |->
                                                  1
                                              ]}} |->
                                              [field65 |-> {"value1_OF_MODEL"},
                                                field66 |-> "default_OF_MODEL"]
                                          ]
                                        IN
                                        LET (*
                                          @type: ((Int) => Int);
                                        *)
                                        LocalOp181(parameter180) == parameter180
                                        IN
                                        <<TRUE>>
                                      [] FALSE
                                        /\ FALSE
                                        /\ FALSE
                                        /\ FALSE
                                        -> Tail(<<TRUE>>)
                                      [] OTHER
                                        -> IF FALSE THEN <<TRUE>> ELSE <<TRUE>>)[
                                      [field69 |->
                                          [field67 |-> {TRUE}, field68 |-> 1],
                                        field70 |-> <<1>>][
                                        "field70"
                                      ][
                                        1
                                      ]
                                    ]
                                      <=> (label182 :: (IsFiniteSet({""}))))
                                  >> EXCEPT
                                    ![1] =
                                      IsFiniteSet({
                                        filtered183 \in
                                          (CASE (CASE FALSE -> {1}
                                              [] FALSE -> {1}
                                              [] OTHER -> {1})
                                              \subseteq Int
                                              -> {[field74 |->
                                                  [
                                                    terminalArg184 \in
                                                      {<<
                                                        <<"1">>, {"1"}, 1, [field71 |->
                                                            "1"]
                                                      >>} |->
                                                      [
                                                        terminalArg185 \in
                                                          {<<"value1_OF_MODEL">>} |->
                                                          [field72 |-> FALSE,
                                                            field73 |-> 1]
                                                      ]
                                                  ]][
                                                "field74"
                                              ]}):
                                          \A q186 \in {(CASE FALSE
                                              -> <<{[field75 |-> 1]}>>
                                            [] FALSE -> <<{[field75 |-> 1]}>>
                                            [] FALSE -> <<{[field75 |-> 1]}>>
                                            [] FALSE -> <<{[field75 |-> 1]}>>
                                            [] FALSE -> <<{[field75 |-> 1]}>>
                                            [] OTHER -> <<{[field75 |-> 1]}>>)}:
                                            <<<<1>>>>[1] \in {<<1>>}
                                      })
                                ]')[
                                  1
                                ]
                                THEN (LET (*
                                  @type: (() => Int);
                                *)
                                LocalOp187 ==
                                  ((SubSeq(<<1>>, (Cardinality({{<<
                                    [field76 |-> "value1_OF_MODEL",
                                      field77 |-> "value1_OF_MODEL"], <<
                                      TRUE, "1", "1"
                                    >>, TRUE
                                  >>}})), 1)
                                    \o <<1>>)[
                                    1
                                  ]
                                    - 1)
                                    - 1
                                IN
                                1)
                                  ^ 1
                                ELSE 1)
                                  + 1)
                                = 1)
                              -> 1)
                            = 1
                            -> <<"value1_OF_MODEL">>))))] =
                          <<{1}, 1, <<FALSE>>>>
                    ]),
                  [
                    terminalArg189 \in {"value1_OF_MODEL"} |->
                      <<{1}, 1, <<FALSE>>>>
                  ],
                  [
                    terminalArg190 \in {"value1_OF_MODEL"} |->
                      <<{1}, 1, <<FALSE>>>>
                  ],
                  [
                    terminalArg191 \in {"value1_OF_MODEL"} |->
                      <<{1}, 1, <<FALSE>>>>
                  ],
                  [
                    terminalArg192 \in {"value1_OF_MODEL"} |->
                      <<{1}, 1, <<FALSE>>>>
                  ],
                  [
                    terminalArg193 \in {"value1_OF_MODEL"} |->
                      <<{1}, 1, <<FALSE>>>>
                  ],
                  [
                    terminalArg194 \in {"value1_OF_MODEL"} |->
                      <<{1}, 1, <<FALSE>>>>
                  ] })
                  < 1
                THEN FALSE
                ELSE FALSE
                ELSE FALSE
                  -> <<<<1, 2, 3>>>>) EXCEPT
                ![1] = <<1, 2, 3>>
            ],
            var1,
            <<<<1, 2, 3>>>>,
            var1,
            <<<<1, 2, 3>>>> }:
            FALSE)
            \in { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> })))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv == step >= step

(*
  @type: (() => Bool);
*)
Fairness == TRUE

(*
  @type: (() => Bool);
*)
Spec == Init /\ []([Next]_(<<var0, var1, step>>)) /\ Fairness

(*
  @type: (() => Bool);
*)
Prop == TRUE

(*
  @type: (() => Bool);
*)
Liveness == Fairness => Prop

================================================================================
