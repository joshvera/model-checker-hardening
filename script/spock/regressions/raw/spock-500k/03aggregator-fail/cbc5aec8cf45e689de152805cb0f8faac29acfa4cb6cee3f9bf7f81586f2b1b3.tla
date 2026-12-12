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
  step

(*
  @type: (() => Bool);
*)
Init == var0 = "" /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ FALSE
        /\ FALSE
        /\ var0'
          \in (CHOOSE bound60 \in { (DOMAIN (label61 ::
              (Head((CASE ~(IF CHOOSE bound62 \in { (~((CHOOSE bound63 \in { (LET (*
                      @type: (() => <<Set(Set(Bool))>>);
                    *)
                    LocalOp64 ==
                      CHOOSE bound65 \in CHOOSE bound66 \in CHOOSE bound67 \in {{}}:
                        \E q68 \in DOMAIN (LET (*
                          @type: ((Str, MODEL) => { field38: Str });
                        *)
                        LocalOp71(parameter69, parameter70) ==
                          (IF (IF LET (*
                            @type: (() => Bool);
                          *)
                          LocalOp72 == FALSE
                          IN
                          LET (*
                            @type: (() => Set(<<MODEL>>));
                          *)
                          LocalOp73 == {<<"value1_OF_MODEL">>}
                          IN
                          FALSE
                          THEN <<parameter70, [ terminalArg74 \in {1} |-> 1 ]>>[
                            2
                          ]
                          ELSE [ arg75 \in {1} |-> arg75 ])[
                            (IF FALSE
                            THEN CHOOSE bound76 \in {1}: FALSE
                            ELSE 1 ^ 1)
                          ]
                            < Len(<<>>) + 1
                            => (\E q77 \in {(IF "" = parameter69
                            THEN [field46 |-> 1,
                              field47 |->
                                <<
                                  1, "default_OF_MODEL", FALSE, [field45 |-> 1],
                                  <<parameter70>>
                                >>,
                              field48 |-> FALSE,
                              field49 |->
                                {[field41 |-> "1",
                                  field42 |->
                                    [
                                      indexedArg78 \in {1} |->
                                        "value1_OF_MODEL"
                                    ],
                                  field43 |-> "value1_OF_MODEL",
                                  field44 |-> 1]}][
                              "field49"
                            ]
                            ELSE {[field41 |-> "1",
                              field42 |->
                                [ indexedArg79 \in {1} |-> "value1_OF_MODEL" ],
                              field43 |-> "value1_OF_MODEL",
                              field44 |-> 1]}
                              \union {[field41 |-> "1",
                                field42 |->
                                  [ indexedArg80 \in {1} |-> "value1_OF_MODEL" ],
                                field43 |-> "value1_OF_MODEL",
                                field44 |-> 1]})}:
                              CHOOSE bound81 \in BOOLEAN:
                                LET (*
                                  @type: ((Int) => Seq((MODEL -> <<Int, Str>>)));
                                *)
                                LocalOp83(parameter82) ==
                                  <<
                                    <<
                                      [
                                        indexedArg84 \in {"value1_OF_MODEL"} |->
                                          <<1, "1">>
                                      ]
                                    >>
                                  >>[
                                    1
                                  ]
                                IN
                                bound81)
                          THEN (LET (*
                            @type: ((Int) => (({ field50: (Str -> Str) } -> (<<MODEL>> -> Int)) -> Seq({ field39: { field38: Str }, field40: Set(Int) })));
                          *)
                          LocalOp86(parameter85) ==
                            <<
                              [
                                indexedArg87 \in
                                  {[
                                    indexedArg88 \in
                                      {[field50 |->
                                          [ indexedArg89 \in {"1"} |-> "1" ]]} |->
                                      [
                                        indexedArg90 \in {<<"value1_OF_MODEL">>} |->
                                          1
                                      ]
                                  ]} |->
                                  <<
                                    [field39 |-> [field38 |-> "1"],
                                      field40 |-> {1}]
                                  >>
                              ]
                            >>[
                              (1 \div parameter85)
                            ]
                          IN
                          CASE FALSE => FALSE
                              -> [
                                terminalArg91 \in
                                  {[
                                    indexedArg92 \in
                                      {[field50 |->
                                          [ indexedArg93 \in {"1"} |-> "1" ]]} |->
                                      [
                                        indexedArg94 \in {<<"value1_OF_MODEL">>} |->
                                          1
                                      ]
                                  ]} |->
                                  <<
                                    [field39 |-> [field38 |-> "1"],
                                      field40 |-> {1}]
                                  >>
                              ]
                            [] FALSE /\ FALSE
                              -> [
                                [
                                  [
                                    terminalArg101 \in
                                      {[
                                        indexedArg102 \in
                                          {[field50 |->
                                              [
                                                indexedArg103 \in {"1"} |->
                                                  "1"
                                              ]]} |->
                                          [
                                            indexedArg104 \in
                                              {<<"value1_OF_MODEL">>} |->
                                              1
                                          ]
                                      ]} |->
                                      <<
                                        [field39 |-> [field38 |-> "1"],
                                          field40 |-> {1}]
                                      >>
                                  ] EXCEPT
                                    ![[
                                      terminalArg95 \in
                                        {[field50 |->
                                            [ indexedArg96 \in {"1"} |-> "1" ]]} |->
                                        [
                                          terminalArg97 \in
                                            {<<"value1_OF_MODEL">>} |->
                                            1
                                        ]
                                    ]] =
                                      <<
                                        [field39 |-> [field38 |-> "1"],
                                          field40 |-> {1}]
                                      >>
                                ] EXCEPT
                                  ![[
                                    terminalArg98 \in
                                      {[field50 |->
                                          [ indexedArg99 \in {"1"} |-> "1" ]]} |->
                                      [
                                        terminalArg100 \in
                                          {<<"value1_OF_MODEL">>} |->
                                          1
                                      ]
                                  ]] =
                                    <<
                                      [field39 |-> [field38 |-> "1"],
                                        field40 |-> {1}]
                                    >>
                              ]
                            [] OTHER
                              -> CHOOSE bound105 \in {[
                                indexedArg106 \in
                                  {[
                                    indexedArg107 \in
                                      {[field50 |->
                                          [ indexedArg108 \in {"1"} |-> "1" ]]} |->
                                      [
                                        indexedArg109 \in
                                          {<<"value1_OF_MODEL">>} |->
                                          1
                                      ]
                                  ]} |->
                                  <<
                                    [field39 |-> [field38 |-> "1"],
                                      field40 |-> {1}]
                                  >>
                              ]}:
                                FALSE)[
                            [
                              arg110 \in
                                CASE CASE FALSE -> FALSE
                                    [] FALSE -> FALSE
                                    [] FALSE -> FALSE
                                    [] FALSE -> FALSE
                                    [] OTHER -> FALSE
                                    -> {[field50 |->
                                        [ indexedArg111 \in {"1"} |-> "1" ]]}
                                      \intersect {[field50 |->
                                          [ indexedArg112 \in {"1"} |-> "1" ]]}
                                  [] FALSE /\ FALSE /\ FALSE
                                    -> {[field50 |->
                                        [ terminalArg113 \in {"1"} |-> var0 ]]}
                                  [] ~FALSE
                                    -> [
                                      terminalArg114 \in
                                        {[
                                          indexedArg115 \in {"1"} |->
                                            [field51 |-> 1,
                                              field52 |-> 1,
                                              field53 |-> "1"]
                                        ]} |->
                                        {[field50 |->
                                            [ indexedArg116 \in {"1"} |-> "1" ]]}
                                    ][
                                      [
                                        terminalArg117 \in {"1"} |->
                                          [field51 |-> 1,
                                            field52 |-> 1,
                                            field53 |-> ""]
                                      ]
                                    ]
                                  [] 1 <= 1
                                    -> {[field50 |->
                                        [
                                          terminalArg118 \in {"1"} |->
                                            parameter69
                                        ]]}
                                  [] FALSE
                                    -> {[field50 |->
                                        [ terminalArg119 \in {"1"} |-> var0 ]]}
                                  [] FALSE \/ FALSE
                                    -> {[field50 |->
                                        [ terminalArg120 \in {"1"} |-> "" ]]} |->
                                [
                                  [
                                    [
                                      [
                                        [
                                          [
                                            [
                                              [
                                                [
                                                  terminalArg171 \in
                                                    {<<"value1_OF_MODEL">>} |->
                                                    1
                                                ] EXCEPT
                                                  ![[field54 |->
                                                      <<"default_OF_MODEL">>][
                                                    "field54"
                                                  ]] =
                                                    <<1>>[1]
                                              ] EXCEPT
                                                ![label121(arg110) ::
                                                  <<parameter70>>] =
                                                  [field55 |-> 1]["field55"]
                                            ] EXCEPT
                                              ![CASE FALSE
                                                  -> <<"default_OF_MODEL">>] =
                                                Cardinality({[field56 |-> {TRUE}]})
                                          ] EXCEPT
                                            ![IF FALSE
                                            THEN <<parameter70>>
                                            ELSE <<"default_OF_MODEL">>] =
                                              1 \div 1
                                        ] EXCEPT
                                          ![LET (*
                                            @type: ((Str, Bool) => Set(Str));
                                          *)
                                          LocalOp124(parameter122, parameter123) ==
                                            {"1"}
                                          IN
                                          LET (*
                                            @type: (() => <<MODEL>>);
                                          *)
                                          LocalOp125 == <<parameter70>>
                                          IN
                                          LET (*
                                            @type: ((((Bool) => (Bool -> { field57: MODEL, field58: MODEL, field59: Str, field60: Bool, field61: Bool, field62: Int }))) => <<MODEL>>);
                                          *)
                                          LocalOp127(parameter126(_)) ==
                                            <<"default_OF_MODEL">>
                                          IN
                                          LET (*
                                            @type: (() => <<MODEL>>);
                                          *)
                                          LocalOp128 == <<parameter70>>
                                          IN
                                          <<"default_OF_MODEL">>] =
                                            IF FALSE THEN 1 ELSE 1
                                      ] EXCEPT
                                        ![LET (*
                                          @type: (((Bool -> Str), { field63: Set(Seq(Bool)), field64: Str, field65: MODEL }, MODEL, Bool, Bool) => Seq(Int));
                                        *)
                                        LocalOp134(parameter129, parameter130, parameter131,
                                        parameter132, parameter133) ==
                                          <<1>>
                                        IN
                                        LET (*
                                          @type: ((Int) => <<MODEL>>);
                                        *)
                                        LocalOp136(parameter135) ==
                                          <<parameter70>>
                                        IN
                                        <<"default_OF_MODEL">>] =
                                          <<1>>[1]
                                    ] EXCEPT
                                      ![LET (*
                                        @type: ((Seq({ field66: Bool, field67: { field68: Int, field69: MODEL, field70: Str, field71: MODEL }, field72: Set(Bool) })) => <<MODEL>>);
                                      *)
                                      LocalOp138(parameter137) ==
                                        <<parameter70>>
                                      IN
                                      LET (*
                                        @type: (() => <<MODEL>>);
                                      *)
                                      LocalOp139 == <<"default_OF_MODEL">>
                                      IN
                                      LET (*
                                        @type: (((MODEL -> { field73: Int }), { field74: Str, field75: <<Str, Str>> }, { field76: Int, field77: Set({ field78: Bool }) }, <<<<Int, { field79: Int, field80: MODEL }, { field81: MODEL, field82: Bool, field83: Int, field84: MODEL }>>, Int, Str, Set(Seq(MODEL))>>) => <<MODEL>>);
                                      *)
                                      LocalOp144(parameter140, parameter141, parameter142,
                                      parameter143) ==
                                        <<parameter70>>
                                      IN
                                      LET (*
                                        @type: (() => <<MODEL>>);
                                      *)
                                      LocalOp145 == <<"default_OF_MODEL">>
                                      IN
                                      <<parameter70>>] =
                                        LET (*
                                          @type: ((MODEL, <<Int, Bool>>, MODEL, Int, Str, MODEL, Set(MODEL)) => Int);
                                        *)
                                        LocalOp153(parameter146, parameter147, parameter148,
                                        parameter149, parameter150, parameter151,
                                        parameter152) ==
                                          1
                                        IN
                                        LET (*
                                          @type: ((((Str) => (Seq(Str) -> MODEL)), Seq(Str)) => (Str -> ({ field85: Bool, field86: MODEL, field87: Int, field88: Int, field89: Bool, field90: Int } -> Set(MODEL))));
                                        *)
                                        LocalOp156(parameter154(_), parameter155) ==
                                          [
                                            terminalArg157 \in {"1"} |->
                                              [
                                                terminalArg158 \in
                                                  {[field85 |-> TRUE,
                                                    field86 |->
                                                      "value1_OF_MODEL",
                                                    field87 |-> 1,
                                                    field88 |-> 1,
                                                    field89 |-> TRUE,
                                                    field90 |-> 1]} |->
                                                  {"value1_OF_MODEL"}
                                              ]
                                          ]
                                        IN
                                        LET (*
                                          @type: ((Bool) => Set(<<MODEL>>));
                                        *)
                                        LocalOp160(parameter159) ==
                                          {<<"value1_OF_MODEL">>}
                                        IN
                                        LET (*
                                          @type: ((<<MODEL, Set(Set(Int))>>, ({ field91: (Int -> Bool) } -> (Bool -> (Bool -> Int))), <<Seq((Str -> Bool))>>, { field92: Str }, MODEL, Seq(<<Seq(MODEL)>>), ((Str, Seq(<<MODEL, Bool>>)) => Bool)) => Int);
                                        *)
                                        LocalOp168(parameter161, parameter162, parameter163,
                                        parameter164, parameter165, parameter166,
                                        parameter167(_, _)) ==
                                          1
                                        IN
                                        LET (*
                                          @type: (() => Seq(Str));
                                        *)
                                        LocalOp169 == <<"1">>
                                        IN
                                        1
                                  ] EXCEPT
                                    ![CHOOSE bound170 \in {<<"value1_OF_MODEL">>}:
                                      FALSE] =
                                      Head(<<1>>)
                                ]
                            ]
                          ][
                            ((CHOOSE bound172 \in DOMAIN <<{{TRUE}}>>:
                              <<TRUE>>[bound172] <=> (FALSE => FALSE))
                              * [field94 |->
                                  [
                                    terminalArg173 \in {[field93 |-> TRUE]} |->
                                      <<1>>
                                  ]][
                                "field94"
                              ][
                                [
                                  terminalArg174 \in {"1"} |->
                                    [field93 |-> FALSE]
                                ][
                                  parameter69
                                ]
                              ][
                                1
                              ])
                          ]
                          ELSE LET (*
                            @type: ((MODEL) => { field39: { field38: Str }, field40: Set(Int) });
                          *)
                          LocalOp176(parameter175) ==
                            [
                              (label177 ::
                                (CASE IsFiniteSet({"1"})
                                    -> <<
                                      [field39 |-> [field38 |-> "1"],
                                        field40 |-> {1}]
                                    >>[
                                      1
                                    ]
                                  [] CHOOSE bound178 \in {TRUE}: bound178
                                    -> CHOOSE bound179 \in {[field39 |->
                                        [field38 |-> "1"],
                                      field40 |-> {1}]}:
                                      FALSE)) EXCEPT
                                !["field39"] =
                                  (CASE Head(<<TRUE>>)
                                      -> IF FALSE
                                      THEN <<[field38 |-> var0], FALSE>>
                                      ELSE <<[field38 |-> ""], FALSE>>
                                    [] OTHER
                                      -> IF FALSE
                                      THEN <<[field38 |-> parameter69], FALSE>>
                                      ELSE <<[field38 |-> var0], FALSE>>)[
                                    1
                                  ]
                            ]
                          IN
                          [
                            (label180 ::
                              [field39 |-> [field38 |-> ""],
                                field40 |-> {1} \ {1}]) EXCEPT
                              !["field40"] = {1}
                          ])[
                            "field39"
                          ]
                        IN
                        LET (*@type: (() => Str); *) LocalOp181 == var0 IN
                        <<
                          [field36 |-> [ indexedArg182 \in {"1"} |-> 1 ],
                            field37 |-> TRUE]
                        >>)
                          \union {1}:
                          FALSE:
                        FALSE:
                        FALSE
                    IN
                    LET (*
                      @type: (() => <<Int, Int, Seq(MODEL), Seq(Bool), { field95: <<Int, Bool>>, field96: Str }>>);
                    *)
                    LocalOp183 ==
                      <<
                        1, 1, <<"value1_OF_MODEL">>, <<TRUE>>, [field95 |->
                            <<1, FALSE>>,
                          field96 |-> ""]
                      >>
                    IN
                    <<{{TRUE}}>>)[
                      1
                    ],
                    {{TRUE}},
                    {{TRUE}},
                    {{TRUE}} }:
                    FALSE)
                    \notin { {{TRUE}}, {{FALSE}} })),
                  FALSE,
                  FALSE,
                  FALSE }:
                  FALSE
                THEN FALSE
                ELSE FALSE)
                  <=> FALSE
                  -> <<
                    [field33 |->
                        {[field29 |-> 1,
                          field30 |-> "1",
                          field31 |-> "1",
                          field32 |-> TRUE]},
                      field34 |-> TRUE,
                      field35 |-> TRUE], [field33 |->
                        {[field29 |-> 2,
                          field30 |-> "2",
                          field31 |-> "2",
                          field32 |-> FALSE]},
                      field34 |-> FALSE,
                      field35 |-> FALSE], [field33 |->
                        {[field29 |-> 3,
                          field30 |-> "3",
                          field31 |-> "3",
                          field32 |-> TRUE]},
                      field34 |-> TRUE,
                      field35 |-> TRUE]
                  >>
                [] OTHER
                  -> <<
                    [field33 |->
                        {[field29 |-> 1,
                          field30 |-> "1",
                          field31 |-> "1",
                          field32 |-> TRUE]},
                      field34 |-> TRUE,
                      field35 |-> TRUE], [field33 |->
                        {[field29 |-> 2,
                          field30 |-> "2",
                          field31 |-> "2",
                          field32 |-> FALSE]},
                      field34 |-> FALSE,
                      field35 |-> FALSE], [field33 |->
                        {[field29 |-> 3,
                          field30 |-> "3",
                          field31 |-> "3",
                          field32 |-> TRUE]},
                      field34 |-> TRUE,
                      field35 |-> TRUE]
                  >>))))),
            { "1", "2", "3" },
            { "1", "2", "3" },
            { "1", "2", "3" } }:
            FALSE)
        /\ step' = step + 1
        /\ FALSE
        /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (CASE ((\A q1 \in {}
        \intersect { ((CASE label2 ::
              (\E q3 \in {}:
                CHOOSE bound4 \in { (LET (*
                    @type: ((((MODEL, Int, Seq(MODEL)) => Int), MODEL) => Bool);
                  *)
                  LocalOp7(parameter5(_, _, _), parameter6) == FALSE
                  IN
                  \A q8 \in label9(q3) ::
                    {<<
                      "model10_OF_MODEL", <<"default_OF_MODEL">>, [
                        [
                          arg11 \in
                            DOMAIN ((Head((label12 :: <<>>)))[
                              (LET (*
                                @type: ((Int, Str) => Bool);
                              *)
                              LocalOp15(parameter13, parameter14) ==
                                Len((CASE (IF FALSE THEN FALSE ELSE FALSE)
                                    <=> FALSE /= FALSE
                                    -> [
                                      [field5 |-> {TRUE},
                                        field6 |->
                                          [
                                            terminalArg16 \in {TRUE} |->
                                              <<[field4 |-> TRUE]>>
                                          ]][
                                        "field6"
                                      ] EXCEPT
                                        ![FALSE \/ FALSE] = <<>>
                                    ]
                                  [] <<parameter14, FALSE>>[2]
                                    /\ ~FALSE
                                    /\ (FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      /\ FALSE
                                      /\ FALSE)
                                    /\ var0 = ""
                                    -> Head((IF FALSE
                                    THEN <<
                                      [
                                        indexedArg17 \in {TRUE} |->
                                          <<[field4 |-> TRUE]>>
                                      ]
                                    >>
                                    ELSE <<
                                      [
                                        indexedArg18 \in {TRUE} |->
                                          <<[field4 |-> TRUE]>>
                                      ]
                                    >>))
                                  [] label19 ::
                                    (<<
                                      [field7 |->
                                          [ indexedArg20 \in {"1"} |-> 1 ],
                                        field8 |-> <<1, 1, "1", "1">>]
                                    >>
                                      = <<
                                        [field7 |->
                                            [ indexedArg21 \in {"1"} |-> 1 ],
                                          field8 |-> <<1, 1, "1", "1">>]
                                      >>)
                                    -> CHOOSE bound22 \in {[
                                      terminalArg23 \in {TRUE} |->
                                        <<[field4 |-> TRUE]>>
                                    ]}:
                                      parameter13 >= step
                                  [] OTHER
                                    -> [field9 |->
                                        {[ indexedArg24 \in {TRUE} |-> TRUE ]},
                                      field10 |-> {{"value1_OF_MODEL"}},
                                      field11 |->
                                        [
                                          terminalArg25 \in {{1}} |->
                                            [
                                              terminalArg26 \in {TRUE} |->
                                                <<[field4 |-> TRUE]>>
                                            ]
                                        ]][
                                      "field11"
                                    ][
                                      ({1} \ {1})
                                    ])[
                                  ((1 - parameter13) \div Len(<<TRUE>>)
                                    >= step - Len(<<"1">>))
                                ])
                                  = parameter13
                              IN
                              (IF (IF (<<TRUE>> \o <<TRUE>>)[
                                (Cardinality({"value1_OF_MODEL"}))
                              ]
                              THEN step
                              ELSE step)
                                = 1
                              THEN (Head([
                                terminalArg27 \in {<<TRUE>>} |->
                                  <<
                                    <<
                                      [field12 |-> "value1_OF_MODEL",
                                        field13 |-> 1]
                                    >>
                                  >>
                              ][
                                [field15 |-> <<FALSE>>,
                                  field16 |-> <<"default_OF_MODEL">>,
                                  field17 |->
                                    [field14 |->
                                        [
                                          terminalArg28 \in {TRUE} |->
                                            "default_OF_MODEL"
                                        ]],
                                  field18 |-> <<<<"", "default_OF_MODEL">>>>,
                                  field19 |->
                                    [
                                      terminalArg29 \in {1} |->
                                        "default_OF_MODEL"
                                    ],
                                  field20 |-> var0][
                                  "field15"
                                ]
                              ]))[
                                1
                              ]
                              ELSE CHOOSE bound30 \in CASE \A q31 \in <<
                                  {<<<<"1">>>>}
                                >>[
                                  1
                                ]:
                                  CASE FALSE -> FALSE
                                  -> {(LET (*
                                    @type: (() => Bool);
                                  *)
                                  LocalOp32 == FALSE
                                  IN
                                  [field12 |-> "default_OF_MODEL",
                                    field13 |-> step])}
                                [] FALSE
                                  -> {(label33 ::
                                    [field12 |-> "default_OF_MODEL",
                                      field13 |-> 1])}:
                                LET (*
                                  @type: (({ field21: MODEL }) => Seq(Set(Seq(Int))));
                                *)
                                LocalOp35(parameter34) == <<>>
                                IN
                                LET (*
                                  @type: ((Seq(Seq(MODEL))) => Bool);
                                *)
                                LocalOp37(parameter36) ==
                                  Head((Head(<<<<TRUE>>>>)))
                                IN
                                LET (*
                                  @type: (() => MODEL);
                                *)
                                LocalOp38 ==
                                  CHOOSE bound39 \in [field22 |->
                                      {"value1_OF_MODEL"}][
                                    "field22"
                                  ]:
                                    label40(bound39) :: FALSE
                                IN
                                LET (*
                                  @type: ((<<{ field23: Bool, field24: Seq(Int) }, Seq(Int)>>) => Int);
                                *)
                                LocalOp42(parameter41) ==
                                  Cardinality({[
                                    indexedArg43 \in
                                      {<<[field25 |-> "value1_OF_MODEL"]>>} |->
                                      <<"1">>
                                  ]})
                                IN
                                LET (*
                                  @type: (() => Seq(Set(MODEL)));
                                *)
                                LocalOp44 ==
                                  [field26 |-> <<{"value1_OF_MODEL"}>>][
                                    "field26"
                                  ]
                                IN
                                label45(bound30) :: FALSE)[
                                "field13"
                              ])
                            ]) |->
                            CASE IsFiniteSet(({(((LET (*
                                  @type: ((MODEL) => Bool);
                                *)
                                LocalOp47(parameter46) ==
                                  \E q48 \in {step}:
                                    [field27 |-> FALSE, field28 |-> q48][
                                      "field27"
                                    ]
                                IN
                                FALSE)
                                /\ (IF \E q49 \in Int:
                                  CASE FALSE -> FALSE
                                    [] FALSE -> FALSE
                                    [] OTHER -> FALSE
                                THEN IF {"1"} \subseteq {"1"}
                                THEN FALSE
                                ELSE Head(<<TRUE>>)
                                ELSE <<1>>[step] = 1 \div step)
                                /\ ((FALSE => FALSE) <=> FALSE)
                                /\ FALSE
                                /\ FALSE)
                                = FALSE)}
                                \intersect {TRUE}))
                                -> <<
                                  1, <<
                                    <<
                                      [
                                        indexedArg50 \in {"1"} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>
                                  >>, <<TRUE>>
                                >>
                              [] OTHER
                                -> <<
                                  step, <<
                                    <<
                                      [
                                        indexedArg51 \in {"1"} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>
                                  >>, <<TRUE>>
                                >>
                        ][
                          [ terminalArg52 \in {{"1"}} |-> 1 ]
                        ][
                          2
                        ] EXCEPT
                          ![1] =
                            <<[ indexedArg53 \in {"1"} |-> "value1_OF_MODEL" ]>>
                      ][
                        1
                      ], "default_OF_MODEL", {TRUE}, {"1"}, <<
                        FALSE, <<"default_OF_MODEL">>, FALSE
                      >>, "default_OF_MODEL"
                    >>}:
                    FALSE),
                  FALSE,
                  FALSE,
                  FALSE,
                  FALSE,
                  FALSE,
                  FALSE }:
                  bound4)
              -> { [field0 |-> [field1 |-> "1"],
                  field2 |-> [ indexedArg54 \in {TRUE} |-> 1 ]],
                [field0 |-> [field1 |-> "2"],
                  field2 |-> [ indexedArg55 \in {FALSE} |-> 2 ]],
                [field0 |-> [field1 |-> "3"],
                  field2 |-> [ indexedArg56 \in {TRUE} |-> 3 ]] })
            /= { [field0 |-> [field1 |-> "1"],
                field2 |-> [ indexedArg57 \in {TRUE} |-> 1 ]],
              [field0 |-> [field1 |-> "2"],
                field2 |-> [ indexedArg58 \in {FALSE} |-> 2 ]],
              [field0 |-> [field1 |-> "3"],
                field2 |-> [ indexedArg59 \in {TRUE} |-> 3 ]] }),
          FALSE,
          FALSE,
          FALSE,
          FALSE }:
        FALSE)
        => FALSE)
      \/ FALSE
      -> FALSE
    [] OTHER -> FALSE)
    <=> FALSE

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
