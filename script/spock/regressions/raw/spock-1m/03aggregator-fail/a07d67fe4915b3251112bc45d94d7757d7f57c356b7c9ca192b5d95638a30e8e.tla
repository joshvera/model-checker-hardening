------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: MODEL;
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
Init == var0 = "model114_OF_MODEL" /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam115 \in { (\E q116 \in {(CHOOSE bound117 \in { "1", "2", "3" }:
          { (IF (CHOOSE bound118 \in {(IF (IF (CHOOSE bound119 \in { <<TRUE>>,
              <<FALSE>> }:
              (-(label120(bound119, bound117) ::
                (label121 ::
                  (Tail((label122 ::
                    <<
                      (CHOOSE bound123 \in DOMAIN ([
                        (SubSeq(bound119, 1, 1)) EXCEPT
                          ![2] = 1 >= 1
                      ]
                        \o [field15 |->
                            [ terminalArg124 \in { "1", "2" } |-> bound117 ],
                          field16 |-> [field14 |-> 1],
                          field17 |-> <<<<TRUE>>, <<FALSE>>>>][
                          "field17"
                        ][
                          (1 - 1)
                        ]):
                        (LET (*
                          @type: ((<<Str, <<{ field18: Int }>>>>, Set(Set((Str -> MODEL)))) => Bool);
                        *)
                        LocalOp127(parameter125, parameter126) == FALSE => FALSE
                        IN
                        LET (*
                          @type: (() => Int);
                        *)
                        LocalOp128 ==
                          LET (*
                            @type: (({ field19: Set(Bool) }) => Seq(Bool));
                          *)
                          LocalOp130(parameter129) == <<TRUE, FALSE>>
                          IN
                          bound123
                        IN
                        LET (*@type: (() => Int); *) LocalOp131 == bound123 IN
                        CHOOSE bound132 \in { 1, 2 }: FALSE)
                          < (LET (*
                            @type: ((Int, ((({ field20: Int } -> <<Int, MODEL>>)) => Set(MODEL)), Str, Set(MODEL), Bool, Str) => Int);
                          *)
                          LocalOp139(parameter133, parameter134(_), parameter135,
                          parameter136, parameter137, parameter138) ==
                            bound123 + 1
                          IN
                          bound123)
                          => (\A q140 \in { (label141(bound123) :: ""),
                            (LET (*
                              @type: ((Int) => Bool);
                            *)
                            LocalOp143(parameter142) == FALSE
                            IN
                            LET (*
                              @type: ((Int) => { field21: <<Str, { field22: MODEL }, { field23: Int, field24: Int, field25: Str, field26: Str, field27: Str, field28: MODEL }, { field29: Str }>>, field30: Str, field31: Set({ field32: MODEL }) });
                            *)
                            LocalOp145(parameter144) ==
                              [field21 |->
                                  <<
                                    bound117, [field22 |-> var0], [field23 |->
                                        parameter144,
                                      field24 |-> bound123,
                                      field25 |-> "",
                                      field26 |-> bound117,
                                      field27 |-> "",
                                      field28 |-> "default_OF_MODEL"], [field29 |->
                                        bound117]
                                  >>,
                                field30 |-> "",
                                field31 |-> {[field32 |-> "value1_OF_MODEL"]}]
                            IN
                            LET (*@type: (() => Bool); *) LocalOp146 == FALSE IN
                            LET (*
                              @type: ((Seq(MODEL), (MODEL -> Seq(Str))) => (<<<<MODEL, Int>>, MODEL>> -> Int));
                            *)
                            LocalOp149(parameter147, parameter148) ==
                              [
                                terminalArg150 \in
                                  {<<
                                    <<"value1_OF_MODEL", 1>>, "value1_OF_MODEL"
                                  >>} |->
                                  1
                              ]
                            IN
                            bound117) }:
                            LET (*
                              @type: (((Int -> Bool), Str, { field33: { field34: <<MODEL, Bool, MODEL>> }, field35: Set(Bool), field36: (Seq(MODEL) -> <<MODEL, Int>>), field37: Int }) => Bool);
                            *)
                            LocalOp154(parameter151, parameter152, parameter153) ==
                              FALSE => FALSE
                            IN
                            LET (*
                              @type: (() => Seq(Seq(Bool)));
                            *)
                            LocalOp155 ==
                              Append(<<<<TRUE>>, <<FALSE>>>>, bound119)
                            IN
                            label156(q140, bound123) :: FALSE))
                    >>))))[
                  (Len((SubSeq((Tail(<<>>))[
                    (LET (*
                      @type: (((Str -> Str)) => (MODEL -> Int));
                    *)
                    LocalOp158(parameter157) ==
                      <<
                        [ indexedArg159 \in {"value1_OF_MODEL"} |-> 1 ], [
                          indexedArg160 \in {"value2_OF_MODEL"} |->
                            2
                        ]
                      >>[
                        5
                      ]
                    IN
                    LET (*
                      @type: ((Bool, Seq(<<Bool, Set(Int), Bool, Seq(Bool), <<Int, Str>>, MODEL>>), <<Str>>, Bool, Set({ field38: <<Bool, Int, Str>>, field39: Bool, field40: { field41: Int, field42: Int }, field43: Int }), (MODEL -> Seq(<<Str>>))) => Set(<<MODEL>>));
                    *)
                    LocalOp167(parameter161, parameter162, parameter163, parameter164,
                    parameter165, parameter166) ==
                      label168 :: {<<var0>>}
                    IN
                    1)
                  ][
                    (CASE Len((CHOOSE bound169 \in { <<TRUE>>, <<FALSE>> }:
                        FALSE))
                        >= (label170 :: (Head(<<1, 2>>)))
                        -> [
                          (CHOOSE bound171 \in { [
                              indexedArg172 \in {1} |->
                                <<1>>
                            ],
                            [ indexedArg173 \in {2} |-> <<2>> ] }:
                            FALSE) EXCEPT
                            ![Cardinality({ "1", "2" })] = <<>>
                        ][
                          (CASE 1 <= 1 -> 0)
                        ]
                      [] (LET (*
                        @type: (() => Bool);
                      *)
                      LocalOp174 == \A q175 \in { 1, 2 }: FALSE
                      IN
                      LET (*
                        @type: ((Bool) => Seq(Bool));
                      *)
                      LocalOp177(parameter176) ==
                        CHOOSE bound178 \in { <<TRUE>>, <<FALSE>> }: FALSE
                      IN
                      LET (*
                        @type: ((((Int) => Int)) => (MODEL -> Seq(Set(MODEL))));
                      *)
                      LocalOp180(parameter179(_)) ==
                        CHOOSE bound181 \in { [
                            indexedArg182 \in {"value1_OF_MODEL"} |->
                              <<{"value1_OF_MODEL"}>>
                          ],
                          [
                            indexedArg183 \in {"value2_OF_MODEL"} |->
                              <<{"value2_OF_MODEL"}>>
                          ] }:
                          FALSE
                      IN
                      LET (*
                        @type: (({ field44: <<Bool, (Bool -> MODEL), (Int -> Bool)>> }, Bool, { field45: Int, field46: Set(MODEL), field47: Bool }, { field48: Seq({ field49: Str }) }) => Seq(Bool));
                      *)
                      LocalOp188(parameter184, parameter185, parameter186, parameter187) ==
                        bound119
                      IN
                      LET (*
                        @type: ((Set(Seq(Int)), ((<<{ field50: MODEL, field51: Int }, Int, MODEL, Int>>, ({ field52: MODEL, field53: Bool } -> Str), Str, Int, Seq(Int)) => Seq(Set(Str)))) => Seq(Bool));
                      *)
                      LocalOp191(parameter189, parameter190(_, _, _, _, _)) ==
                        <<TRUE, FALSE>>
                      IN
                      LET (*
                        @type: (() => Seq(Bool));
                      *)
                      LocalOp192 ==
                        LET (*@type: (() => Int); *) LocalOp193 == 1 IN
                        LET (*@type: (() => Str); *) LocalOp194 == "" IN
                        LET (*
                          @type: (() => Set(Set(MODEL)));
                        *)
                        LocalOp195 ==
                          { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }
                        IN
                        LET (*
                          @type: (() => (<<{ field54: Str }>> -> (Seq(MODEL) -> Set(MODEL))));
                        *)
                        LocalOp196 ==
                          [
                            terminalArg197 \in
                              { <<[field54 |-> "1"]>>, <<[field54 |-> "2"]>> } |->
                              [
                                terminalArg198 \in {<<"value1_OF_MODEL">>} |->
                                  {"value1_OF_MODEL"}
                              ]
                          ]
                        IN
                        bound119
                      IN
                      Tail(<<TRUE, FALSE>>))[
                        <<
                          <<{"value1_OF_MODEL"}, 1, <<"1">>>>, <<
                            {"value2_OF_MODEL"}, 2, <<"2">>
                          >>
                        >>[
                          1
                        ][
                          2
                        ]
                      ]
                        -> <<1, 2>>
                      [] (LET (*
                          @type: ((Int) => MODEL);
                        *)
                        LocalOp200(parameter199) == "default_OF_MODEL"
                        IN
                        [field55 |-> FALSE])[
                          "field55"
                        ]
                        \/ <<1>>[1] > 1 - 1
                        \/ IsFiniteSet((CASE FALSE
                            -> { [field56 |-> "value1_OF_MODEL",
                                field57 |-> <<TRUE>>],
                              [field56 |-> "value2_OF_MODEL",
                                field57 |-> <<FALSE>>] }
                          [] FALSE
                            -> { [field56 |-> "value1_OF_MODEL",
                                field57 |-> <<TRUE>>],
                              [field56 |-> "value2_OF_MODEL",
                                field57 |-> <<FALSE>>] }
                          [] FALSE
                            -> { [field56 |-> "value1_OF_MODEL",
                                field57 |-> <<TRUE>>],
                              [field56 |-> "value2_OF_MODEL",
                                field57 |-> <<FALSE>>] }))
                        -> IF (CASE FALSE -> bound119
                          [] FALSE -> <<TRUE, FALSE>>
                          [] FALSE -> bound119
                          [] FALSE -> <<TRUE, FALSE>>
                          [] FALSE -> bound119
                          [] FALSE -> <<TRUE, FALSE>>
                          [] FALSE -> bound119
                          [] OTHER -> <<TRUE, FALSE>>)[
                          (Len(bound119))
                        ]
                        THEN <<
                          (LET (*
                            @type: ((<<Set(Str)>>) => Int);
                          *)
                          LocalOp202(parameter201) == 1
                          IN
                          1), (LET (*
                            @type: ((Set(Bool), (Str -> Set(Set(Int)))) => Str);
                          *)
                          LocalOp205(parameter203, parameter204) == bound117
                          IN
                          LET (*@type: (() => Int); *) LocalOp206 == 1 IN
                          LET (*@type: (() => MODEL); *) LocalOp207 == var0 IN 1)
                        >>
                        ELSE Tail((Tail(<<1, 2>>)))
                      [] OTHER
                        -> [
                          (Head((Append(<<<<1>>, <<2>>>>, <<1, 2>>)))) EXCEPT
                            ![1 \div 1 + (CHOOSE bound208 \in { 1, 2 }: FALSE)] =
                              <<1, 2>>[1] * (IF FALSE THEN 1 ELSE 1)
                        ])
                  ][
                    (label209 :: 1)
                  ], (CHOOSE bound210 \in {}: FALSE)[1], 1)))
                    * 1)
                ]))
                * 1
                <= 1)[
              1
            ]
            THEN "default_OF_MODEL"
            ELSE var0)
              \notin { "value1_OF_MODEL", "value2_OF_MODEL" }
            THEN <<<<<<1>>>>, <<<<2>>>>>>
            ELSE <<<<<<1>>>>, <<<<2>>>>>>)[
              1
            ]}:
              FALSE)[
              1
            ]
              /= <<1, 2>>
            THEN ""
            ELSE bound117),
            "",
            bound117,
            "",
            bound117 }
            \subseteq { "1", "2", "3" })}:
          FALSE),
        FALSE,
        FALSE,
        FALSE,
        FALSE }:
        step < 5
          /\ actionParam115
          /\ var0' \in { "value1_OF_MODEL", "value2_OF_MODEL" }
          /\ step' = step + 1
          /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  CASE step > step
      -> CASE ((CASE IsFiniteSet((DOMAIN (label1 ::
              (label2 ::
                (label3 ::
                  (Head((CHOOSE bound4 \in { (Append((label5 ::
                      (label6 ::
                        [
                          arg7 \in
                            LET (*
                              @type: (() => Set(Set({ field3: Seq(MODEL) })));
                            *)
                            LocalOp8 ==
                              {(Head((label9 ::
                                (label10 ::
                                  (CHOOSE bound11 \in {<<
                                    { [field3 |-> <<"value1_OF_MODEL">>],
                                      [field3 |-> <<"value1_OF_MODEL">>] }, ({ [field3 |->
                                          <<"value1_OF_MODEL">>],
                                      [field3 |-> <<"value2_OF_MODEL">>] }
                                      \union { [field3 |-> <<"value1_OF_MODEL">>],
                                        [field3 |-> <<"value2_OF_MODEL">>] }), {[field3 |->
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>]},
                                    { [field3 |-> <<"value1_OF_MODEL">>],
                                      [field3 |-> <<"value1_OF_MODEL">>] }
                                  >>}:
                                    TRUE)))))}
                            IN
                            CHOOSE bound12 \in [
                              (LET (*
                                @type: (() => <<Set(Set(Set({ field3: Seq(MODEL) })))>>);
                              *)
                              LocalOp13 ==
                                <<
                                  { {{[field3 |-> <<"value1_OF_MODEL">>]}},
                                    {{[field3 |-> <<"value2_OF_MODEL">>]}} }
                                >>
                              IN
                              LET (*
                                @type: (() => <<Set(Set(Set({ field3: Seq(MODEL) })))>>);
                              *)
                              LocalOp14 ==
                                (Head(<<
                                  <<
                                    [field4 |-> "1"], [field4 |-> "2"], [field4 |->
                                        "3"]
                                  >>, <<
                                    <<
                                      <<
                                        <<
                                          {{{[field3 |-> <<"value1_OF_MODEL">>]}}}
                                        >>
                                      >>
                                    >>, <<
                                      <<
                                        <<
                                          {{{[field3 |-> <<"value2_OF_MODEL">>]}}}
                                        >>
                                      >>
                                    >>
                                  >>, step
                                >>[
                                  2
                                ]))[
                                  1
                                ][
                                  (Len(<<
                                    [field5 |->
                                        [
                                          indexedArg15 \in {"value1_OF_MODEL"} |->
                                            {"1"}
                                        ]], [field5 |->
                                        [
                                          indexedArg16 \in {"value2_OF_MODEL"} |->
                                            {"2"}
                                        ]], [field5 |->
                                        [
                                          indexedArg17 \in {"value3_OF_MODEL"} |->
                                            {"3"}
                                        ]]
                                  >>))
                                ]
                              IN
                              LET (*
                                @type: ((Bool, <<Seq(<<Int, Str>>), (Str -> (Int -> Bool))>>) => Set(<<Seq(Str), Int, Set(Bool), Bool, Bool>>));
                              *)
                              LocalOp20(parameter18, parameter19) ==
                                [
                                  [
                                    [
                                      [
                                        [
                                          [
                                            [field6 |->
                                                <<
                                                  [
                                                    indexedArg38 \in
                                                      {"value1_OF_MODEL"} |->
                                                      {<<
                                                        <<"1">>, 1, {TRUE}, TRUE,
                                                        TRUE
                                                      >>}
                                                  ], [
                                                    indexedArg39 \in
                                                      {"value2_OF_MODEL"} |->
                                                      {<<
                                                        <<"2">>, 2, {FALSE}, FALSE,
                                                        FALSE
                                                      >>}
                                                  ], [
                                                    indexedArg40 \in
                                                      {"value3_OF_MODEL"} |->
                                                      {<<
                                                        <<"3">>, 3, {TRUE}, TRUE,
                                                        TRUE
                                                      >>}
                                                  ]
                                                >>][
                                              "field6"
                                            ][
                                              (IF parameter18 THEN 1 ELSE step)
                                            ] EXCEPT
                                              ![var0] =
                                                {<<"1", "2", "3">>}
                                                  \X (IF parameter18
                                                  THEN { 1, 2, 3 }
                                                  ELSE { 1, 2, 3 })
                                                  \X {{ TRUE, FALSE }}
                                                  \X (IF FALSE
                                                  THEN { TRUE, FALSE }
                                                  ELSE { TRUE, FALSE })
                                                  \X { parameter18, FALSE }
                                          ] EXCEPT
                                            ![var0] =
                                              {
                                                filtered21 \in
                                                  UNION ({ {<<
                                                      <<"1">>, 1, {TRUE}, TRUE, TRUE
                                                    >>},
                                                    {<<
                                                      <<"2">>, 2, {FALSE}, FALSE,
                                                      FALSE
                                                    >>},
                                                    {<<
                                                      <<"3">>, 3, {TRUE}, TRUE, TRUE
                                                    >>} }):
                                                  1 \in { 1, 2, 3 }
                                              }
                                        ] EXCEPT
                                          ![var0] =
                                            { <<
                                                <<"1", "2">>, step, { TRUE,
                                                  FALSE }, parameter18, FALSE
                                              >>,
                                              <<
                                                <<"1", "2">>, 1, { TRUE, FALSE },
                                                parameter18, FALSE
                                              >>,
                                              <<
                                                <<"1", "2">>, step, { TRUE,
                                                  FALSE }, parameter18, FALSE
                                              >>,
                                              <<
                                                <<"1", "2">>, 1, { TRUE, FALSE },
                                                parameter18, FALSE
                                              >>,
                                              <<
                                                <<"1", "2">>, step, { TRUE,
                                                  FALSE }, parameter18, FALSE
                                              >> }
                                              \intersect DOMAIN ([
                                                terminalArg22 \in
                                                  { <<
                                                      <<"1">>, 1, {TRUE}, TRUE, TRUE
                                                    >>,
                                                    <<
                                                      <<"2">>, 2, {FALSE}, FALSE,
                                                      FALSE
                                                    >>,
                                                    <<
                                                      <<"3">>, 3, {TRUE}, TRUE, TRUE
                                                    >> } |->
                                                  1
                                              ])
                                      ] EXCEPT
                                        ![(Head(<<
                                          <<"value1_OF_MODEL">>, <<
                                            "value2_OF_MODEL"
                                          >>
                                        >>))[
                                          (step * 1)
                                        ]] =
                                          { [
                                              terminalArg23 \in
                                                { "1", "2", "3" } |->
                                                <<
                                                  <<"1">>, step, {TRUE}, parameter18,
                                                  FALSE
                                                >>
                                            ][
                                              ""
                                            ],
                                            (LET (*
                                              @type: ((Str) => <<Seq(Str), Int, Set(Bool), Bool, Bool>>);
                                            *)
                                            LocalOp25(parameter24) ==
                                              <<
                                                <<"1", "2", "3">>, 1, { TRUE,
                                                  FALSE }, parameter18, FALSE
                                              >>
                                            IN
                                            <<
                                              <<"1", "2", "3">>, step, { TRUE,
                                                FALSE }, parameter18, FALSE
                                            >>),
                                            (CASE parameter18
                                                -> <<
                                                  <<"1", "2", "3">>, 1, { TRUE,
                                                    FALSE }, FALSE, parameter18
                                                >>
                                              [] OTHER
                                                -> <<
                                                  <<"1", "2", "3">>, step, { TRUE,
                                                    FALSE }, FALSE, parameter18
                                                >>) }
                                    ] EXCEPT
                                      ![var0] =
                                        DOMAIN (LET (*
                                          @type: (() => MODEL);
                                        *)
                                        LocalOp26 == "default_OF_MODEL"
                                        IN
                                        LET (*
                                          @type: ((MODEL) => Str);
                                        *)
                                        LocalOp28(parameter27) == ""
                                        IN
                                        [
                                          terminalArg29 \in
                                            { <<<<"1">>, 1, {TRUE}, TRUE, TRUE>>,
                                              <<
                                                <<"2">>, 2, {FALSE}, FALSE, FALSE
                                              >>,
                                              <<<<"3">>, 3, {TRUE}, TRUE, TRUE>>
                                            } |->
                                            FALSE
                                        ])
                                  ] EXCEPT
                                    ![LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp30 ==
                                      CASE parameter18 -> var0
                                        [] FALSE -> "default_OF_MODEL"
                                        [] OTHER -> var0
                                    IN
                                    LET (*
                                      @type: (() => MODEL);
                                    *)
                                    LocalOp31 == label32 :: "default_OF_MODEL"
                                    IN
                                    var0] =
                                      UNION ([
                                        terminalArg33 \in
                                          { {[
                                              indexedArg34 \in {TRUE} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg35 \in {FALSE} |->
                                                "value2_OF_MODEL"
                                            ]} } |->
                                          { {<<<<"1">>, 1, {TRUE}, TRUE, TRUE>>},
                                            {<<
                                              <<"2">>, 2, {FALSE}, FALSE, FALSE
                                            >>},
                                            {<<<<"3">>, 3, {TRUE}, TRUE, TRUE>>}
                                          }
                                      ][
                                        { [
                                            indexedArg36 \in {TRUE} |->
                                              "value1_OF_MODEL"
                                          ],
                                          [
                                            indexedArg37 \in {FALSE} |->
                                              "value2_OF_MODEL"
                                          ] }
                                      ])
                                ][
                                  var0
                                ]
                              IN
                              label41 ::
                                <<
                                  { {{[field3 |-> <<"value1_OF_MODEL">>]}},
                                    {{[field3 |-> <<"value2_OF_MODEL">>]}} }
                                >>) EXCEPT
                                ![1] =
                                  { { {[
                                        terminalArg42 \in {{<<"1">>}} |->
                                          <<
                                            [field3 |-> <<"value1_OF_MODEL">>], <<
                                              [field7 |-> 1, field8 |-> var0], <<
                                                TRUE
                                              >>, ""
                                            >>
                                          >>
                                      ][
                                        {<<"1">>}
                                      ][
                                        1
                                      ]},
                                      {
                                        (Head((Head(<<
                                          <<[field3 |-> <<"value1_OF_MODEL">>]>>
                                        >>)))):
                                          mapped43 \in
                                            (SUBSET {TRUE}) \union {{TRUE}},
                                          mapped44 \in
                                            (IF step >= 1 THEN {step} ELSE Int)
                                      },
                                      (CASE FALSE => FALSE
                                          -> Head(<<
                                            <<
                                              {[field3 |-> <<"value1_OF_MODEL">>]}
                                            >>
                                          >>)
                                        [] OTHER
                                          -> <<
                                            {[field3 |-> <<"value1_OF_MODEL">>]}
                                          >>)[
                                        1
                                      ],
                                      {[
                                        terminalArg45 \in
                                          {[field9 |-> "value1_OF_MODEL"]} |->
                                          <<[field3 |-> <<"value1_OF_MODEL">>]>>
                                      ][
                                        [field9 |-> "default_OF_MODEL"]
                                      ][
                                        1
                                      ]},
                                      {
                                        ([
                                          [field3 |-> <<"value1_OF_MODEL">>] EXCEPT
                                            !["field3"] = <<>>
                                        ]):
                                          mapped46 \in
                                            {<<
                                              TRUE, [field10 |->
                                                  [field11 |-> "1"],
                                                field12 |->
                                                  [
                                                    indexedArg49 \in {"1"} |->
                                                      "1"
                                                  ]]
                                            >>},
                                          mapped47 \in
                                            (LET (*
                                              @type: ((((Set(Int) -> Str) -> Seq((Str -> Int)))) => Int);
                                            *)
                                            LocalOp51(parameter50) ==
                                              Len(<<[field13 |-> {<<"1">>}]>>)
                                            IN
                                            LET (*
                                              @type: ((((Seq(Bool)) => Int), Set(Int)) => Seq(Str));
                                            *)
                                            LocalOp54(parameter52(_), parameter53) ==
                                              CASE FALSE -> <<"1">>
                                                [] FALSE -> <<"1">>
                                                [] FALSE -> <<"1">>
                                            IN
                                            LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp55 ==
                                              IF FALSE
                                              THEN var0
                                              ELSE "default_OF_MODEL"
                                            IN
                                            Head(<<{"1"}>>)),
                                          mapped48 \in
                                            <<{{TRUE}}>>[1] \union {{TRUE}}
                                      } },
                                    (CASE { <<1>>, <<2>>, <<3>> }
                                        = { <<1>>, <<2>>, <<3>> }
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>
                                      [] FALSE
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>
                                      [] FALSE
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>
                                      [] FALSE
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>
                                      [] FALSE
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>
                                      [] FALSE
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>
                                      [] FALSE
                                        -> <<
                                          "", { {[field3 |->
                                                <<"value1_OF_MODEL">>]},
                                            {[field3 |-> <<"value2_OF_MODEL">>]}
                                          }
                                        >>)[
                                      2
                                    ] }
                            ][
                              1
                            ]:
                              FALSE |->
                            [field2 |->
                                <<
                                  [field0 |-> <<"1", <<"value1_OF_MODEL">>>>,
                                    field1 |->
                                      <<
                                        [
                                          indexedArg56 \in {1} |->
                                            <<
                                              <<
                                                [
                                                  indexedArg57 \in
                                                    {[
                                                      indexedArg58 \in
                                                        {"value1_OF_MODEL"} |->
                                                        "value1_OF_MODEL"
                                                    ]} |->
                                                    {1}
                                                ]
                                              >>
                                            >>
                                        ]
                                      >>], [field0 |->
                                      <<"2", <<"value2_OF_MODEL">>>>,
                                    field1 |->
                                      <<
                                        [
                                          indexedArg59 \in {2} |->
                                            <<
                                              <<
                                                [
                                                  indexedArg60 \in
                                                    {[
                                                      indexedArg61 \in
                                                        {"value2_OF_MODEL"} |->
                                                        "value2_OF_MODEL"
                                                    ]} |->
                                                    {2}
                                                ]
                                              >>
                                            >>
                                        ]
                                      >>], [field0 |->
                                      <<"3", <<"value3_OF_MODEL">>>>,
                                    field1 |->
                                      <<
                                        [
                                          indexedArg62 \in {3} |->
                                            <<
                                              <<
                                                [
                                                  indexedArg63 \in
                                                    {[
                                                      indexedArg64 \in
                                                        {"value3_OF_MODEL"} |->
                                                        "value3_OF_MODEL"
                                                    ]} |->
                                                    {3}
                                                ]
                                              >>
                                            >>
                                        ]
                                      >>]
                                >>]
                        ]))[
                      { [field3 |-> <<"value1_OF_MODEL">>],
                        [field3 |-> <<"value2_OF_MODEL">>] }
                    ][
                      "field2"
                    ][
                      step
                    ][
                      "field1"
                    ], [
                      terminalArg65 \in { 1, 2, 3 } |->
                        <<
                          <<
                            [
                              terminalArg66 \in
                                { [
                                    indexedArg67 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [
                                    indexedArg68 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ] } |->
                                {1}
                            ]
                          >>
                        >>
                    ])),
                    <<
                      [
                        indexedArg69 \in {1} |->
                          <<
                            <<
                              [
                                indexedArg70 \in
                                  {[
                                    indexedArg71 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]} |->
                                  {1}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg72 \in {2} |->
                          <<
                            <<
                              [
                                indexedArg73 \in
                                  {[
                                    indexedArg74 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]} |->
                                  {2}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg75 \in {3} |->
                          <<
                            <<
                              [
                                indexedArg76 \in
                                  {[
                                    indexedArg77 \in {"value3_OF_MODEL"} |->
                                      "value3_OF_MODEL"
                                  ]} |->
                                  {3}
                              ]
                            >>
                          >>
                      ]
                    >>,
                    <<
                      [
                        indexedArg78 \in {1} |->
                          <<
                            <<
                              [
                                indexedArg79 \in
                                  {[
                                    indexedArg80 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]} |->
                                  {1}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg81 \in {2} |->
                          <<
                            <<
                              [
                                indexedArg82 \in
                                  {[
                                    indexedArg83 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]} |->
                                  {2}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg84 \in {3} |->
                          <<
                            <<
                              [
                                indexedArg85 \in
                                  {[
                                    indexedArg86 \in {"value3_OF_MODEL"} |->
                                      "value3_OF_MODEL"
                                  ]} |->
                                  {3}
                              ]
                            >>
                          >>
                      ]
                    >>,
                    <<
                      [
                        indexedArg87 \in {1} |->
                          <<
                            <<
                              [
                                indexedArg88 \in
                                  {[
                                    indexedArg89 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]} |->
                                  {1}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg90 \in {2} |->
                          <<
                            <<
                              [
                                indexedArg91 \in
                                  {[
                                    indexedArg92 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]} |->
                                  {2}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg93 \in {3} |->
                          <<
                            <<
                              [
                                indexedArg94 \in
                                  {[
                                    indexedArg95 \in {"value3_OF_MODEL"} |->
                                      "value3_OF_MODEL"
                                  ]} |->
                                  {3}
                              ]
                            >>
                          >>
                      ]
                    >>,
                    <<
                      [
                        indexedArg96 \in {1} |->
                          <<
                            <<
                              [
                                indexedArg97 \in
                                  {[
                                    indexedArg98 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]} |->
                                  {1}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg99 \in {2} |->
                          <<
                            <<
                              [
                                indexedArg100 \in
                                  {[
                                    indexedArg101 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]} |->
                                  {2}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg102 \in {3} |->
                          <<
                            <<
                              [
                                indexedArg103 \in
                                  {[
                                    indexedArg104 \in {"value3_OF_MODEL"} |->
                                      "value3_OF_MODEL"
                                  ]} |->
                                  {3}
                              ]
                            >>
                          >>
                      ]
                    >>,
                    <<
                      [
                        indexedArg105 \in {1} |->
                          <<
                            <<
                              [
                                indexedArg106 \in
                                  {[
                                    indexedArg107 \in {"value1_OF_MODEL"} |->
                                      "value1_OF_MODEL"
                                  ]} |->
                                  {1}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg108 \in {2} |->
                          <<
                            <<
                              [
                                indexedArg109 \in
                                  {[
                                    indexedArg110 \in {"value2_OF_MODEL"} |->
                                      "value2_OF_MODEL"
                                  ]} |->
                                  {2}
                              ]
                            >>
                          >>
                      ], [
                        indexedArg111 \in {3} |->
                          <<
                            <<
                              [
                                indexedArg112 \in
                                  {[
                                    indexedArg113 \in {"value3_OF_MODEL"} |->
                                      "value3_OF_MODEL"
                                  ]} |->
                                  {3}
                              ]
                            >>
                          >>
                      ]
                    >> }:
                    FALSE)))[
                    1
                  ]))[
                1
              ])))
              -> FALSE
            [] FALSE -> FALSE))
          \in { TRUE, FALSE }
          -> FALSE
    [] FALSE -> FALSE
    [] FALSE -> FALSE
    [] OTHER -> FALSE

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
