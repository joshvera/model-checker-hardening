------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(Bool);
  *)
  var0

VARIABLE
  (*
    @type: (Set(Bool) -> Seq(MODEL));
  *)
  var1

VARIABLE
  (*
    @type: Str;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Str);
*)
Op3 ==
  IF CASE (CHOOSE bound4 \in (LET (*
      @type: (() => Seq(({ field0: MODEL } -> Bool)));
    *)
    LocalOp5 ==
      Tail(<<
        (CASE (\A q6 \in { (Head((SubSeq((CHOOSE bound7 \in {
                ([field13 |-> <<"1", "2", "3">>]):
                  mapped8 \in
                    {(UNION ((label9 ::
                      { (CHOOSE bound10 \in { {FALSE},
                          (IF FALSE
                          THEN [field14 |-> { TRUE, FALSE }, field15 |-> FALSE]
                          ELSE [field14 |-> { TRUE, FALSE }, field15 |-> FALSE])[
                            "field14"
                          ] }
                          \union (CHOOSE bound11 \in { {{TRUE}},
                            <<{{TRUE}}, "">>[1],
                            {{TRUE}},
                            {} }:
                            FALSE):
                          (CASE FALSE -> <<bound10>>
                              [] FALSE -> <<{ TRUE, FALSE }>>
                              [] FALSE -> <<bound10>>)[
                              1
                            ]
                              = {
                                (FALSE /\ FALSE):
                                  mapped12 \in
                                    { {"value1_OF_MODEL"},
                                      {"value1_OF_MODEL"},
                                      {"value1_OF_MODEL"},
                                      {"value1_OF_MODEL"},
                                      {"value1_OF_MODEL"},
                                      {"value1_OF_MODEL"} },
                                  mapped13 \in
                                    { [field16 |->
                                          [ terminalArg14 \in {"1"} |-> {TRUE} ]],
                                      [field16 |->
                                          [
                                            terminalArg15 \in {"1"} |->
                                              bound10
                                          ]],
                                      [field16 |->
                                          [ terminalArg16 \in {"1"} |-> {TRUE} ]],
                                      [field16 |->
                                          [
                                            terminalArg17 \in {"1"} |->
                                              bound10
                                          ]],
                                      [field16 |->
                                          [ terminalArg18 \in {"1"} |-> {TRUE} ]]
                                    }
                              }
                            /\ ~(1 \div 1 <= 1 ^ 1)),
                        (CASE (IF IsFiniteSet({
                            filtered19 \in { "1", "2", "3" }:
                              FALSE
                          })
                          THEN IF FALSE => FALSE
                          THEN LET (*
                            @type: (() => <<Seq(Seq(MODEL)), Bool, (Str -> Set(Int))>>);
                          *)
                          LocalOp20 ==
                            <<
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, FALSE,
                              [
                                terminalArg21 \in { "1", "2", "3" } |->
                                  { 1, 2 }
                              ]
                            >>
                          IN
                          LET (*
                            @type: (() => <<Seq(Seq(MODEL)), Bool, (Str -> Set(Int))>>);
                          *)
                          LocalOp22 ==
                            <<
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, FALSE,
                              [
                                terminalArg23 \in { "1", "2", "3" } |->
                                  { 1, 2 }
                              ]
                            >>
                          IN
                          LET (*
                            @type: ((MODEL, (Str -> (Set(MODEL) -> MODEL)), Str) => <<Seq(Seq(MODEL)), Bool, (Str -> Set(Int))>>);
                          *)
                          LocalOp27(parameter24, parameter25, parameter26) ==
                            <<
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, FALSE,
                              [
                                terminalArg28 \in { "1", "2", "3" } |->
                                  { 1, 2 }
                              ]
                            >>
                          IN
                          <<
                            <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, FALSE,
                            [ terminalArg29 \in { "1", "2", "3" } |-> { 1, 2 } ]
                          >>
                          ELSE LET (*
                            @type: (() => <<Seq(Seq(MODEL)), Bool, (Str -> Set(Int))>>);
                          *)
                          LocalOp30 ==
                            <<
                              <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, FALSE,
                              [
                                terminalArg31 \in { "1", "2", "3" } |->
                                  { 1, 2 }
                              ]
                            >>
                          IN
                          LET (*
                            @type: ((Bool) => MODEL);
                          *)
                          LocalOp33(parameter32) == "default_OF_MODEL"
                          IN
                          <<
                            <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>, FALSE,
                            [ terminalArg34 \in { "1", "2", "3" } |-> { 1, 2 } ]
                          >>
                          ELSE (CASE FALSE
                              -> <<
                                <<
                                  <<
                                    <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  >>, FALSE, [
                                    terminalArg35 \in { "1", "2", "3" } |->
                                      { 1, 2 }
                                  ]
                                >>, FALSE, "default_OF_MODEL"
                              >>)[
                            1
                          ])[
                            2
                          ]
                            -> { (~([ <<<<1>>>> EXCEPT ![1] = <<1>> ]
                                = <<<<<<1>>>>>>[1])),
                              TRUE,
                              ((<<
                                <<
                                  <<{"value1_OF_MODEL"}>>, [field17 |->
                                      [field18 |-> ""],
                                    field19 |-> "",
                                    field20 |-> <<"">>], "default_OF_MODEL", {"1"}
                                >>, {"1"}
                              >>[
                                1
                              ]
                                = <<
                                  <<{"value1_OF_MODEL"}>>, [field17 |->
                                      [field18 |-> ""],
                                    field19 |-> "",
                                    field20 |-> <<"">>], "default_OF_MODEL", {"1"}
                                >>)
                                \notin [field21 |-> {TRUE},
                                  field22 |-> <<{TRUE}>>][
                                  "field22"
                                ][
                                  (1 + 1)
                                ]),
                              (<<[ indexedArg36 \in {<<"1">>} |-> "1" ]>>
                                \in <<
                                  <<
                                    {<<[ indexedArg37 \in {<<"1">>} |-> "1" ]>>}
                                  >>
                                >>[
                                  1
                                ][
                                  1
                                ]),
                              FALSE }
                          [] OTHER
                            -> (Head((Tail([
                              <<<<{TRUE}>>, <<{FALSE}>>>> EXCEPT
                                ![1] = <<{ TRUE, FALSE }>>
                            ]))))[
                              1
                            ]),
                        {({ (CASE FALSE -> ""),
                          (label38 :: [field23 |-> ""])["field23"],
                          "",
                          (label39 :: (CHOOSE bound40 \in {"1"}: FALSE)),
                          (Head((Tail(<<"1">>)))),
                          (LET (*
                            @type: (() => Str);
                          *)
                          LocalOp41 == IF FALSE THEN "" ELSE ""
                          IN
                          LET (*@type: (() => Bool); *) LocalOp42 == FALSE IN
                          LET (*@type: (() => Str); *) LocalOp43 == "" IN "") }
                          \subseteq (IF label44 :: FALSE
                          THEN [field24 |-> <<{"1"}, {"2"}, {"3"}>>]["field24"]
                          ELSE [field25 |-> <<{"1"}, {"2"}, {"3"}>>]["field25"])[
                            (CASE 1 > 1 -> 1 - 1
                              [] CHOOSE bound45 \in { TRUE, FALSE }: bound45
                                -> -3)
                          ])} })
                      \ { (DOMAIN Head(<<
                          [ indexedArg46 \in {TRUE} |-> "1" ], [
                            indexedArg47 \in {FALSE} |->
                              "2"
                          ], [ indexedArg48 \in {TRUE} |-> "3" ]
                        >>)),
                        { (LET (*
                            @type: ((MODEL) => Str);
                          *)
                          LocalOp50(parameter49) ==
                            CASE ~(\A q51 \in {[
                                terminalArg52 \in {{{TRUE}}} |->
                                  <<<<TRUE>>>>
                              ]}:
                                [
                                  terminalArg53 \in
                                    {[field26 |->
                                        [
                                          indexedArg54 \in {"value1_OF_MODEL"} |->
                                            TRUE
                                        ]]} |->
                                    {TRUE}
                                ]
                                  = [
                                    terminalArg55 \in
                                      {[field26 |->
                                          [
                                            indexedArg56 \in {"value1_OF_MODEL"} |->
                                              TRUE
                                          ]]} |->
                                      {TRUE}
                                  ])
                                -> IF FALSE
                                THEN CASE <<TRUE>>[1]
                                    -> [field27 |-> "", field28 |-> FALSE][
                                      "field27"
                                    ]
                                ELSE ""
                          IN
                          FALSE),
                          FALSE,
                          FALSE,
                          FALSE,
                          FALSE },
                        { TRUE, FALSE },
                        { TRUE, FALSE } }))}
              }
                \union { [field13 |-> <<"1">>],
                  [field13 |-> <<"2">>],
                  [field13 |-> <<"3">>] }:
                FALSE)[
                "field13"
              ], 1, 1)))),
              "",
              "" }:
              FALSE)
            -> [field12 |->
                [
                  terminalArg57 \in
                    { [field1 |-> {{"value1_OF_MODEL"}},
                        field2 |-> <<<<TRUE>>, {1}>>,
                        field3 |-> 1,
                        field4 |->
                          [field5 |-> <<1>>,
                            field6 |-> [field7 |-> "value1_OF_MODEL"],
                            field8 |-> <<"1">>],
                        field9 |->
                          [field10 |-> {"value1_OF_MODEL"}, field11 |-> "1"]],
                      [field1 |-> {{"value2_OF_MODEL"}},
                        field2 |-> <<<<FALSE>>, {2}>>,
                        field3 |-> 2,
                        field4 |->
                          [field5 |-> <<2>>,
                            field6 |-> [field7 |-> "value2_OF_MODEL"],
                            field8 |-> <<"2">>],
                        field9 |->
                          [field10 |-> {"value2_OF_MODEL"}, field11 |-> "2"]],
                      [field1 |-> {{"value3_OF_MODEL"}},
                        field2 |-> <<<<TRUE>>, {3}>>,
                        field3 |-> 3,
                        field4 |->
                          [field5 |-> <<3>>,
                            field6 |-> [field7 |-> "value3_OF_MODEL"],
                            field8 |-> <<"3">>],
                        field9 |->
                          [field10 |-> {"value3_OF_MODEL"}, field11 |-> "3"]] } |->
                    <<
                      <<
                        1, [
                          terminalArg58 \in
                            { [field0 |-> "value1_OF_MODEL"],
                              [field0 |-> "value2_OF_MODEL"] } |->
                            FALSE
                        ], <<<<FALSE>>, 1>>
                      >>, 1, [
                        terminalArg59 \in { {"1"}, {"2"}, {"3"} } |->
                          { TRUE, FALSE }
                      ]
                    >>
                ]])[
          "field12"
        ][
          [field1 |-> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
            field2 |-> <<<<FALSE>>, { 1, 2, 3 }>>,
            field3 |-> 1,
            field4 |->
              [field5 |-> <<1>>,
                field6 |-> [field7 |-> "default_OF_MODEL"],
                field8 |-> <<"1", "2", "3">>],
            field9 |->
              [field10 |-> { "value1_OF_MODEL", "value2_OF_MODEL" },
                field11 |-> ""]]
        ][
          1
        ][
          2
        ]
      >>)
    IN
    Head(<<{<<TRUE>>}, {<<FALSE>>}>>)):
      FALSE)[
      1
    ]
      -> FALSE
  THEN ""
  ELSE ""

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in (LET (*
        @type: ((MODEL, Seq(<<{ field75: MODEL, field76: Str, field77: Bool }, Str>>), Int, MODEL, (MODEL -> Int), { field78: Int }, { field79: Seq(Set(MODEL)), field80: Int }) => Int);
      *)
      LocalOp145(parameter138, parameter139, parameter140, parameter141, parameter142,
      parameter143, parameter144) ==
        Cardinality({ "value1_OF_MODEL", "value2_OF_MODEL" })
      IN
      [field73 |->
          ({}
            \intersect { (Head((SubSeq(((LET (*
                @type: (({ field81: MODEL, field82: MODEL, field83: (<<MODEL>> -> Set(Int)) }) => Seq(Seq(Bool)));
              *)
              LocalOp147(parameter146) == <<<<TRUE>>, <<FALSE>>>>
              IN
              SubSeq((CHOOSE bound148 \in <<
                (DOMAIN ((Append(<<
                  [field84 |->
                      <<<<[ indexedArg149 \in {<<<<TRUE>>>>} |-> 1 ]>>>>]
                >>, (label150 ::
                  [field84 |->
                      Head([
                        <<
                          (Append([
                            [
                              [
                                [
                                  [
                                    [
                                      [
                                        (label183 ::
                                          (CASE FALSE
                                              -> <<
                                                [
                                                  terminalArg184 \in {{1}} |->
                                                    <<
                                                      <<
                                                        <<
                                                          [
                                                            indexedArg185 \in
                                                              {<<<<TRUE>>>>} |->
                                                              1
                                                          ]
                                                        >>
                                                      >>
                                                    >>
                                                ], [field101 |->
                                                    [
                                                      terminalArg186 \in {1} |->
                                                        1
                                                    ]]
                                              >>
                                            [] FALSE
                                              -> <<
                                                [
                                                  terminalArg187 \in {{1}} |->
                                                    <<
                                                      <<
                                                        <<
                                                          [
                                                            indexedArg188 \in
                                                              {<<<<TRUE>>>>} |->
                                                              1
                                                          ]
                                                        >>
                                                      >>
                                                    >>
                                                ], [field101 |->
                                                    [
                                                      terminalArg189 \in {1} |->
                                                        1
                                                    ]]
                                              >>)[
                                            1
                                          ]) EXCEPT
                                          ![{(label151 :: <<1>>)[(1 \div 1)]}] =
                                            (LET (*
                                              @type: (() => <<Seq(Seq(<<Seq((Seq(Seq(Bool)) -> Int))>>)), Bool>>);
                                            *)
                                            LocalOp152 ==
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      <<
                                                        [
                                                          indexedArg153 \in
                                                            {<<<<TRUE>>>>} |->
                                                            1
                                                        ]
                                                      >>
                                                    >>
                                                  >>
                                                >>, FALSE
                                              >>
                                            IN
                                            LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp154 == 1
                                            IN
                                            <<
                                              <<
                                                <<
                                                  <<
                                                    <<
                                                      [
                                                        indexedArg155 \in
                                                          {<<<<TRUE>>>>} |->
                                                          1
                                                      ]
                                                    >>
                                                  >>
                                                >>
                                              >>, FALSE
                                            >>)[
                                              1
                                            ][
                                              (LET (*
                                                @type: (() => <<MODEL, <<Bool>>, Seq(Set(Bool))>>);
                                              *)
                                              LocalOp156 ==
                                                [field85 |-> {TRUE},
                                                  field86 |->
                                                    <<
                                                      "default_OF_MODEL", <<
                                                        FALSE
                                                      >>, <<{TRUE}>>
                                                    >>,
                                                  field87 |-> "default_OF_MODEL"][
                                                  "field86"
                                                ]
                                              IN
                                              -1)
                                            ]
                                      ] EXCEPT
                                        ![{(CHOOSE bound157 \in [field88 |-> {1},
                                          field89 |-> FALSE,
                                          field90 |-> "default_OF_MODEL",
                                          field91 |-> FALSE,
                                          field92 |->
                                            [
                                              terminalArg158 \in {{TRUE}} |->
                                                [
                                                  terminalArg159 \in {"1"} |->
                                                    ""
                                                ]
                                            ]][
                                          "field88"
                                        ]:
                                          FALSE <=> FALSE)}] =
                                          Head(<<
                                            <<
                                              <<
                                                <<
                                                  [
                                                    indexedArg160 \in
                                                      {<<<<TRUE>>>>} |->
                                                      1
                                                  ]
                                                >>
                                              >>
                                            >>
                                          >>)
                                    ] EXCEPT
                                      ![(LET (*
                                        @type: ((Str, MODEL, Seq(<<Bool, <<MODEL, Str, MODEL, Str>>, Set(Str), <<Bool, Bool>>>>)) => Bool);
                                      *)
                                      LocalOp164(parameter161, parameter162, parameter163) ==
                                        1 < 1
                                      IN
                                      Head(<<<<{1}>>>>[1]))] =
                                        IF LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp165 == FALSE
                                        IN
                                        1 < 1
                                        THEN <<
                                          [field93 |->
                                              <<
                                                <<
                                                  <<
                                                    [
                                                      indexedArg166 \in
                                                        {<<<<TRUE>>>>} |->
                                                        1
                                                    ]
                                                  >>
                                                >>
                                              >>,
                                            field94 |-> <<{1}>>]
                                        >>[
                                          1
                                        ][
                                          "field93"
                                        ]
                                        ELSE <<>>[
                                          [
                                            terminalArg167 \in
                                              {"value1_OF_MODEL"} |->
                                              1
                                          ][
                                            "default_OF_MODEL"
                                          ]
                                        ]
                                  ] EXCEPT
                                    ![{((CASE FALSE -> 1 [] FALSE -> 1)
                                      % [field95 |-> 1,
                                        field96 |->
                                          [
                                            terminalArg168 \in {<<"1">>} |->
                                              {"1"}
                                          ]][
                                        "field95"
                                      ])}] =
                                      <<>>
                                ] EXCEPT
                                  ![Nat] =
                                    Tail((CHOOSE bound169 \in {[
                                      indexedArg170 \in {{[field97 |-> TRUE]}} |->
                                        <<
                                          <<
                                            <<
                                              [
                                                indexedArg171 \in {<<<<TRUE>>>>} |->
                                                  1
                                              ]
                                            >>
                                          >>
                                        >>
                                    ]}:
                                      FALSE)[
                                      {[field97 |-> FALSE]}
                                    ])
                              ] EXCEPT
                                ![{((IF FALSE THEN 1 ELSE 1) % (1 + 1))}] =
                                  <<
                                    <<
                                      <<
                                        <<
                                          <<
                                            [
                                              indexedArg172 \in {<<<<TRUE>>>>} |->
                                                1
                                            ]
                                          >>
                                        >>
                                      >>
                                    >>[
                                      1
                                    ][
                                      (LocalOp145("default_OF_MODEL", <<
                                        <<
                                          [field75 |-> "value1_OF_MODEL",
                                            field76 |-> "1",
                                            field77 |-> TRUE], "1"
                                        >>
                                      >>, 1, "default_OF_MODEL", [
                                        terminalArg173 \in {"value1_OF_MODEL"} |->
                                          1
                                      ], [field78 |-> 1], [field79 |->
                                          <<{"value1_OF_MODEL"}>>,
                                        field80 |-> 1]))
                                    ]
                                  >>
                            ] EXCEPT
                              ![{(LET (*
                                @type: ((Set({ field98: { field100: MODEL, field99: Bool } }), Str) => Int);
                              *)
                              LocalOp176(parameter174, parameter175) ==
                                LET (*
                                  @type: (() => Set(Bool));
                                *)
                                LocalOp177 == {TRUE}
                                IN
                                1
                              IN
                              LET (*@type: (() => Int); *) LocalOp178 == -1 IN
                              Cardinality({<<<<<<"1">>>>>>}))}] =
                                Tail(((CHOOSE bound179 \in {<<
                                  <<
                                    <<
                                      [ indexedArg180 \in {<<<<TRUE>>>>} |-> 1 ]
                                    >>
                                  >>
                                >>}:
                                  FALSE)
                                  \o (<<
                                    <<
                                      <<
                                        [
                                          indexedArg181 \in {<<<<TRUE>>>>} |->
                                            1
                                        ]
                                      >>
                                    >>
                                  >>
                                    \o <<
                                      <<
                                        <<
                                          [
                                            indexedArg182 \in {<<<<TRUE>>>>} |->
                                              1
                                          ]
                                        >>
                                      >>
                                    >>)))
                          ][
                            ({((LET (*@type: (() => Str); *) LocalOp190 == "" IN
                            1)
                              - [ terminalArg191 \in {"value1_OF_MODEL"} |-> 1 ][
                                "default_OF_MODEL"
                              ])}
                              \intersect {(<<1>>[1] * <<1>>[1])})
                          ], (CASE TRUE
                              -> [
                                [
                                  (CHOOSE bound192 \in {[
                                    indexedArg193 \in {TRUE} |->
                                      <<
                                        <<
                                          [
                                            indexedArg194 \in {<<<<TRUE>>>>} |->
                                              1
                                          ]
                                        >>
                                      >>
                                  ]}:
                                    FALSE) EXCEPT
                                    ![FALSE = FALSE] =
                                      <<
                                        <<
                                          <<
                                            [
                                              indexedArg195 \in {<<<<TRUE>>>>} |->
                                                1
                                            ]
                                          >>
                                        >>, "default_OF_MODEL", ""
                                      >>[
                                        1
                                      ]
                                ] EXCEPT
                                  ![FALSE /\ FALSE <=> 1 <= 1] =
                                    <<
                                      <<
                                        <<
                                          [
                                            indexedArg196 \in {<<<<TRUE>>>>} |->
                                              1
                                          ]
                                        >>
                                      >>
                                    >>[
                                      1
                                    ]
                              ])[
                            ((Head((Head(<<
                              <<
                                [ indexedArg197 \in {"value1_OF_MODEL"} |-> 1 ]
                              >>
                            >>))))[
                              <<>>[(CHOOSE bound198 \in {1}: FALSE)]
                            ]
                              > (LET (*
                                @type: ((Str) => Seq(Bool));
                              *)
                              LocalOp200(parameter199) ==
                                IF LET (*
                                  @type: (() => Bool);
                                *)
                                LocalOp201 == FALSE
                                IN
                                FALSE
                                THEN <<<<TRUE>>>>[1]
                                ELSE <<>>
                              IN
                              LET (*
                                @type: (() => Str);
                              *)
                              LocalOp202 == [field102 |-> ""]["field102"]
                              IN
                              1))
                          ]))[
                            1
                          ]
                        >> EXCEPT
                          ![1] =
                            <<<<[ indexedArg203 \in {<<<<TRUE>>>>} |-> 1 ]>>>>
                      ])])))[
                  1
                ][
                  "field84"
                ][
                  1
                ][
                  1
                ])
                  \intersect {<<<<TRUE>>>>}), {<<<<TRUE>>>>}, {<<<<TRUE>>>>}, {<<
                  <<TRUE>>
                >>}, {<<<<TRUE>>>>}, {<<<<TRUE>>>>}, {<<<<TRUE>>>>}
              >>[
                1
              ]:
                FALSE), 1, 1))), 1, 1)))),
              <<TRUE, FALSE>>,
              <<TRUE, FALSE>>,
              <<TRUE, FALSE>>,
              <<TRUE, FALSE>>,
              <<TRUE, FALSE>>,
              <<TRUE, FALSE>> })
            \ { <<TRUE>>, <<FALSE>> },
        field74 |-> 1])[
        "field73"
      ]
    /\ var1
      = [
        terminalArg204 \in { {TRUE}, {FALSE} } |->
          <<"value1_OF_MODEL", "value2_OF_MODEL">>
      ]
    /\ var2 = ""
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (IF ({ (LET (*
            @type: (() => { field103: <<MODEL, { field104: MODEL, field105: Int, field106: Bool }, Int, (Bool -> Str)>>, field107: Str });
          *)
          LocalOp205 ==
            label206 ::
              (IF LET (*
                @type: ((Seq({ field108: MODEL })) => Bool);
              *)
              LocalOp208(parameter207) ==
                ((label209 ::
                  (([
                    (label210 ::
                      [field111 |->
                          LET (*
                            @type: (({ field113: Seq(MODEL), field114: { field115: { field116: MODEL } } }) => { field109: MODEL, field110: Str });
                          *)
                          LocalOp212(parameter211) ==
                            label213 ::
                              (CHOOSE bound214 \in { [field117 |->
                                    (CHOOSE bound215 \in IF <<FALSE>>[1]
                                    THEN {
                                      filtered216 \in
                                        { <<
                                            [field119 |-> [field120 |-> "1"],
                                              field121 |->
                                                <<"value1_OF_MODEL", 1>>], <<
                                              <<TRUE>>
                                            >>, "1", {1}, [
                                              indexedArg217 \in {1} |->
                                                <<
                                                  [field109 |->
                                                      "value1_OF_MODEL",
                                                    field110 |-> "1"]
                                                >>
                                            ]
                                          >>,
                                          <<
                                            [field119 |-> [field120 |-> "2"],
                                              field121 |->
                                                <<"value2_OF_MODEL", 2>>], <<
                                              <<FALSE>>
                                            >>, "2", {2}, [
                                              indexedArg218 \in {2} |->
                                                <<
                                                  [field109 |->
                                                      "value2_OF_MODEL",
                                                    field110 |-> "2"]
                                                >>
                                            ]
                                          >>,
                                          <<
                                            [field119 |-> [field120 |-> "3"],
                                              field121 |->
                                                <<"value3_OF_MODEL", 3>>], <<
                                              <<TRUE>>
                                            >>, "3", {3}, [
                                              indexedArg219 \in {3} |->
                                                <<
                                                  [field109 |->
                                                      "value3_OF_MODEL",
                                                    field110 |-> "3"]
                                                >>
                                            ]
                                          >> }:
                                        FALSE
                                    }
                                    ELSE { <<
                                        [field119 |-> [field120 |-> "1"],
                                          field121 |-> <<"value1_OF_MODEL", 1>>],
                                        <<<<TRUE>>>>, "1", {1}, [
                                          indexedArg220 \in {1} |->
                                            <<
                                              [field109 |-> "value1_OF_MODEL",
                                                field110 |-> "1"]
                                            >>
                                        ]
                                      >>,
                                      <<
                                        [field119 |-> [field120 |-> "2"],
                                          field121 |-> <<"value2_OF_MODEL", 2>>],
                                        <<<<FALSE>>>>, "2", {2}, [
                                          indexedArg221 \in {2} |->
                                            <<
                                              [field109 |-> "value2_OF_MODEL",
                                                field110 |-> "2"]
                                            >>
                                        ]
                                      >>,
                                      <<
                                        [field119 |-> [field120 |-> "3"],
                                          field121 |-> <<"value3_OF_MODEL", 3>>],
                                        <<<<TRUE>>>>, "3", {3}, [
                                          indexedArg222 \in {3} |->
                                            <<
                                              [field109 |-> "value3_OF_MODEL",
                                                field110 |-> "3"]
                                            >>
                                        ]
                                      >> }:
                                      FALSE \/ FALSE => 1 > 1)[
                                      5
                                    ][
                                      (Cardinality((Head(<<
                                        <<
                                          {<<
                                            [
                                              indexedArg223 \in {{"1"}} |->
                                                [
                                                  indexedArg224 \in {TRUE} |->
                                                    TRUE
                                                ]
                                            ]
                                          >>}
                                        >>, <<
                                          {<<
                                            [
                                              indexedArg225 \in {{"2"}} |->
                                                [
                                                  indexedArg226 \in {FALSE} |->
                                                    FALSE
                                                ]
                                            ]
                                          >>}
                                        >>, <<
                                          {<<
                                            [
                                              indexedArg227 \in {{"3"}} |->
                                                [
                                                  indexedArg228 \in {TRUE} |->
                                                    TRUE
                                                ]
                                            ]
                                          >>}
                                        >>
                                      >>))[
                                        (-17)
                                      ])
                                        \div 1)
                                    ],
                                  field118 |->
                                    [field122 |-> [field123 |-> <<1, 2, 3>>],
                                      field124 |-> [field125 |-> FALSE],
                                      field126 |-> 1,
                                      field127 |-> "default_OF_MODEL"]
                                      = (IF (CASE [field128 |->
                                              <<<<1>>, <<2>>, <<3>>>>,
                                            field129 |-> <<var0>>,
                                            field130 |-> <<TRUE, FALSE>>,
                                            field131 |-> FALSE,
                                            field132 |-> FALSE][
                                            "field132"
                                          ]
                                            -> [field133 |-> FALSE]["field133"]
                                          [] CASE FALSE -> FALSE
                                            [] FALSE -> FALSE
                                            [] OTHER -> FALSE
                                            -> 1 <= 1
                                          [] CHOOSE bound229 \in { TRUE, FALSE }:
                                            bound229
                                            -> 1 < 1
                                          [] FALSE
                                            -> { <<
                                                [
                                                  indexedArg230 \in
                                                    {{"value1_OF_MODEL"}} |->
                                                    "value1_OF_MODEL"
                                                ]
                                              >>,
                                              <<
                                                [
                                                  indexedArg231 \in
                                                    {{"value2_OF_MODEL"}} |->
                                                    "value2_OF_MODEL"
                                                ]
                                              >> }
                                              \subseteq { <<
                                                  [
                                                    indexedArg232 \in
                                                      {{"value1_OF_MODEL"}} |->
                                                      "value1_OF_MODEL"
                                                  ]
                                                >>,
                                                <<
                                                  [
                                                    indexedArg233 \in
                                                      {{"value2_OF_MODEL"}} |->
                                                      "value2_OF_MODEL"
                                                  ]
                                                >> }
                                          [] OTHER
                                            -> IsFiniteSet({ TRUE, FALSE }))
                                      THEN LET (*
                                        @type: ((Bool) => { field122: { field123: Seq(Int) }, field124: { field125: Bool }, field126: Int, field127: MODEL });
                                      *)
                                      LocalOp235(parameter234) ==
                                        <<
                                          var2, <<
                                            var0, <<1, 2, 3>>, "default_OF_MODEL",
                                            ""
                                          >>, 1, [
                                            terminalArg236 \in { TRUE, FALSE } |->
                                              1
                                          ], <<
                                            1, <<"1", "2", "3">>, { 1, 2, 3 }, [field134 |->
                                                var2,
                                              field135 |-> FALSE,
                                              field136 |-> "default_OF_MODEL",
                                              field137 |-> ""], [
                                              terminalArg237 \in
                                                { "1", "2", "3" } |->
                                                1
                                            ], { 1, 2, 3 }
                                          >>, { 1, 2, 3 }, [field122 |->
                                              [field123 |-> <<1, 2, 3>>],
                                            field124 |->
                                              [field125 |-> parameter234],
                                            field126 |-> 1,
                                            field127 |-> "default_OF_MODEL"], var2
                                        >>[
                                          7
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => Set(<<(Str -> Str)>>));
                                      *)
                                      LocalOp238 ==
                                        { <<
                                            [ terminalArg239 \in {"1"} |-> "" ]
                                          >>,
                                          <<
                                            <<
                                              [
                                                indexedArg240 \in {"1"} |->
                                                  "1"
                                              ]
                                            >>
                                          >>[
                                            1
                                          ],
                                          [
                                            <<
                                              [
                                                terminalArg241 \in {"1"} |->
                                                  var2
                                              ]
                                            >> EXCEPT
                                              ![1] =
                                                [
                                                  terminalArg242 \in {"1"} |->
                                                    ""
                                                ]
                                          ] }
                                      IN
                                      LET (*
                                        @type: ((MODEL, MODEL, Int) => { field122: { field123: Seq(Int) }, field124: { field125: Bool }, field126: Int, field127: MODEL });
                                      *)
                                      LocalOp246(parameter243, parameter244, parameter245) ==
                                        [field122 |-> [field123 |-> <<1, 2, 3>>],
                                          field124 |-> [field125 |-> FALSE],
                                          field126 |-> 1,
                                          field127 |-> "default_OF_MODEL"]
                                      IN
                                      (label247 ::
                                        [
                                          terminalArg248 \in
                                            { <<<<{1}>>>>,
                                              <<<<{2}>>>>,
                                              <<<<{3}>>>> } |->
                                            [field122 |-> [field123 |-> <<1>>],
                                              field124 |-> [field125 |-> FALSE],
                                              field126 |-> 1,
                                              field127 |-> "default_OF_MODEL"]
                                        ])[
                                        [
                                          <<<<{1}>>, <<{2}>>, <<{3}>>>> EXCEPT
                                            ![1] = <<{1}, {2}, {3}>>
                                        ]
                                      ]
                                      ELSE (CASE Head(<<TRUE, FALSE>>)
                                          -> IF FALSE
                                          THEN [
                                            terminalArg249 \in
                                              { <<
                                                  <<TRUE, "value1_OF_MODEL">>, {1}
                                                >>,
                                                <<
                                                  <<FALSE, "value2_OF_MODEL">>, {2}
                                                >>,
                                                <<
                                                  <<TRUE, "value3_OF_MODEL">>, {3}
                                                >> } |->
                                              [field122 |-> [field123 |-> <<1>>],
                                                field124 |->
                                                  [field125 |-> FALSE],
                                                field126 |-> 1,
                                                field127 |-> "default_OF_MODEL"]
                                          ]
                                          ELSE [
                                            terminalArg250 \in
                                              { <<
                                                  <<TRUE, "value1_OF_MODEL">>, {1}
                                                >>,
                                                <<
                                                  <<FALSE, "value2_OF_MODEL">>, {2}
                                                >>,
                                                <<
                                                  <<TRUE, "value3_OF_MODEL">>, {3}
                                                >> } |->
                                              [field122 |-> [field123 |-> <<1>>],
                                                field124 |->
                                                  [field125 |-> FALSE],
                                                field126 |-> 1,
                                                field127 |-> "default_OF_MODEL"]
                                          ]
                                        [] LET (*
                                          @type: ((<<Int, { field138: Str, field139: MODEL }>>) => MODEL);
                                        *)
                                        LocalOp252(parameter251) ==
                                          "default_OF_MODEL"
                                        IN
                                        FALSE
                                          -> IF FALSE
                                          THEN [
                                            terminalArg253 \in
                                              { <<
                                                  <<TRUE, "value1_OF_MODEL">>, {1}
                                                >>,
                                                <<
                                                  <<FALSE, "value2_OF_MODEL">>, {2}
                                                >>,
                                                <<
                                                  <<TRUE, "value3_OF_MODEL">>, {3}
                                                >> } |->
                                              [field122 |-> [field123 |-> <<1>>],
                                                field124 |->
                                                  [field125 |-> FALSE],
                                                field126 |-> 1,
                                                field127 |-> "default_OF_MODEL"]
                                          ]
                                          ELSE [
                                            terminalArg254 \in
                                              { <<
                                                  <<TRUE, "value1_OF_MODEL">>, {1}
                                                >>,
                                                <<
                                                  <<FALSE, "value2_OF_MODEL">>, {2}
                                                >>,
                                                <<
                                                  <<TRUE, "value3_OF_MODEL">>, {3}
                                                >> } |->
                                              [field122 |-> [field123 |-> <<1>>],
                                                field124 |->
                                                  [field125 |-> FALSE],
                                                field126 |-> 1,
                                                field127 |-> "default_OF_MODEL"]
                                          ]
                                        [] OTHER
                                          -> [
                                            arg255 \in
                                              { <<TRUE, "value1_OF_MODEL">>,
                                                <<FALSE, "value2_OF_MODEL">> },
                                            arg256 \in { {1}, {2}, {3} } |->
                                              [field122 |->
                                                  [field123 |-> <<1, 2, 3>>],
                                                field124 |->
                                                  [field125 |-> FALSE],
                                                field126 |-> 1,
                                                field127 |-> "default_OF_MODEL"]
                                          ])[
                                        [
                                          terminalArg257 \in
                                            { [field141 |-> "1"],
                                              [field141 |-> "2"],
                                              [field141 |-> "3"] } |->
                                            [field140 |->
                                                <<
                                                  <<FALSE, "default_OF_MODEL">>,
                                                  {1}
                                                >>]
                                        ][
                                          [field141 |-> var2]
                                        ][
                                          "field140"
                                        ]
                                      ])],
                                [
                                  (Head((label258 ::
                                    (SubSeq((SubSeq(<<
                                      [field117 |->
                                          <<
                                            [field109 |-> "value1_OF_MODEL",
                                              field110 |-> "1"]
                                          >>,
                                        field118 |-> TRUE], [field117 |->
                                          <<
                                            [field109 |-> "value2_OF_MODEL",
                                              field110 |-> "2"]
                                          >>,
                                        field118 |-> FALSE], [field117 |->
                                          <<
                                            [field109 |-> "value3_OF_MODEL",
                                              field110 |-> "3"]
                                          >>,
                                        field118 |-> TRUE]
                                    >>, 0, (1 ^ 1))), (CHOOSE bound259 \in { 1,
                                      2,
                                      3 }
                                      \intersect { 1, 2, 3 }:
                                      { [
                                          indexedArg260 \in {1} |->
                                            "value1_OF_MODEL"
                                        ],
                                        [
                                          indexedArg261 \in {2} |->
                                            "value2_OF_MODEL"
                                        ],
                                        [
                                          indexedArg262 \in {3} |->
                                            "value3_OF_MODEL"
                                        ] }
                                        \subseteq { [
                                            indexedArg263 \in {1} |->
                                              "value1_OF_MODEL"
                                          ],
                                          [
                                            indexedArg264 \in {2} |->
                                              "value2_OF_MODEL"
                                          ],
                                          [
                                            indexedArg265 \in {3} |->
                                              "value3_OF_MODEL"
                                          ] }), ([field142 |-> 1]["field142"]
                                      \div 1)))))) EXCEPT
                                    !["field117"] =
                                      [
                                        <<
                                          [
                                            terminalArg266 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              <<
                                                FALSE, 1, <<
                                                  FALSE, <<
                                                    [field109 |->
                                                        "default_OF_MODEL",
                                                      field110 |-> ""]
                                                  >>, var2
                                                >>, 1
                                              >>
                                          ]
                                        >>[
                                          1
                                        ][
                                          (IF FALSE
                                          THEN "default_OF_MODEL"
                                          ELSE "default_OF_MODEL")
                                        ][
                                          3
                                        ][
                                          2
                                        ] EXCEPT
                                          ![1] =
                                            CASE CHOOSE bound267 \in { var0[1],
                                                ({"value1_OF_MODEL"}
                                                  \subseteq {"value1_OF_MODEL"}),
                                                (FALSE) }:
                                                IsFiniteSet({<<
                                                  "default_OF_MODEL"
                                                >>})
                                                -> Head(<<>>[<<1, 2, 3>>[1]])
                                              [] \A q268 \in DOMAIN (<<
                                                [
                                                  indexedArg269 \in
                                                    {{<<{TRUE}>>}} |->
                                                    "1"
                                                ], [
                                                  indexedArg270 \in
                                                    {{<<{FALSE}>>}} |->
                                                    "2"
                                                ], [
                                                  indexedArg271 \in
                                                    {{<<{TRUE}>>}} |->
                                                    "3"
                                                ]
                                              >>[
                                                1
                                              ]):
                                                LET (*
                                                  @type: (((Seq(Str) -> Bool)) => (Seq((MODEL -> Bool)) -> Set({ field143: Int, field144: Bool, field145: MODEL })));
                                                *)
                                                LocalOp273(parameter272) ==
                                                  CHOOSE bound274 \in { [
                                                      indexedArg275 \in
                                                        {<<
                                                          [
                                                            indexedArg276 \in
                                                              {"value1_OF_MODEL"} |->
                                                              TRUE
                                                          ]
                                                        >>} |->
                                                        {[field143 |-> 1,
                                                          field144 |-> TRUE,
                                                          field145 |->
                                                            "value1_OF_MODEL"]}
                                                    ],
                                                    [
                                                      indexedArg277 \in
                                                        {<<
                                                          [
                                                            indexedArg278 \in
                                                              {"value2_OF_MODEL"} |->
                                                              FALSE
                                                          ]
                                                        >>} |->
                                                        {[field143 |-> 2,
                                                          field144 |-> FALSE,
                                                          field145 |->
                                                            "value2_OF_MODEL"]}
                                                    ],
                                                    [
                                                      indexedArg279 \in
                                                        {<<
                                                          [
                                                            indexedArg280 \in
                                                              {"value3_OF_MODEL"} |->
                                                              TRUE
                                                          ]
                                                        >>} |->
                                                        {[field143 |-> 3,
                                                          field144 |-> TRUE,
                                                          field145 |->
                                                            "value3_OF_MODEL"]}
                                                    ] }:
                                                    FALSE
                                                IN
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }
                                                  \subseteq { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" }
                                                -> (LET (*
                                                  @type: ((Set(Str), Str) => (MODEL -> Int));
                                                *)
                                                LocalOp283(parameter281, parameter282) ==
                                                  [field146 |->
                                                      [
                                                        terminalArg284 \in
                                                          { "value1_OF_MODEL",
                                                            "value2_OF_MODEL" } |->
                                                          1
                                                      ]][
                                                    "field146"
                                                  ]
                                                IN
                                                Head((LET (*
                                                  @type: (() => { field147: MODEL });
                                                *)
                                                LocalOp285 ==
                                                  <<
                                                    [field147 |->
                                                        "value1_OF_MODEL"], [field147 |->
                                                        "value2_OF_MODEL"]
                                                  >>[
                                                    1
                                                  ]
                                                IN
                                                LET (*
                                                  @type: (() => Seq(Int));
                                                *)
                                                LocalOp286 ==
                                                  [
                                                    <<1, 2, 3>> EXCEPT
                                                      ![1] = 1
                                                  ]
                                                IN
                                                LET (*
                                                  @type: (() => Seq({ field109: MODEL, field110: Str }));
                                                *)
                                                LocalOp287 ==
                                                  IF FALSE
                                                  THEN <<
                                                    [field109 |->
                                                        "value1_OF_MODEL",
                                                      field110 |-> "1"], [field109 |->
                                                        "value2_OF_MODEL",
                                                      field110 |-> "2"], [field109 |->
                                                        "value3_OF_MODEL",
                                                      field110 |-> "3"]
                                                  >>
                                                  ELSE <<
                                                    [field109 |->
                                                        "value1_OF_MODEL",
                                                      field110 |-> "1"], [field109 |->
                                                        "value2_OF_MODEL",
                                                      field110 |-> "2"], [field109 |->
                                                        "value3_OF_MODEL",
                                                      field110 |-> "3"]
                                                  >>
                                                IN
                                                <<
                                                  [field109 |->
                                                      "default_OF_MODEL",
                                                    field110 |-> ""], [field109 |->
                                                      "default_OF_MODEL",
                                                    field110 |-> var2], [field109 |->
                                                      "default_OF_MODEL",
                                                    field110 |-> ""]
                                                >>)))
                                              [] ~((CASE FALSE -> 1
                                                [] FALSE -> 1
                                                [] OTHER -> 1)
                                                <= 1 + 1)
                                                -> IF FALSE
                                                THEN [field109 |->
                                                    "default_OF_MODEL",
                                                  field110 |-> var2]
                                                ELSE [field109 |->
                                                    "default_OF_MODEL",
                                                  field110 |-> ""]
                                              [] FALSE
                                                -> [field109 |->
                                                    "default_OF_MODEL",
                                                  field110 |-> var2]
                                      ]
                                ],
                                [field117 |->
                                    <<
                                      [field109 |-> "default_OF_MODEL",
                                        field110 |-> ""]
                                    >>,
                                  field118 |-> FALSE],
                                [field117 |->
                                    <<
                                      [field109 |-> "default_OF_MODEL",
                                        field110 |-> var2]
                                    >>,
                                  field118 |-> FALSE],
                                [field117 |->
                                    <<
                                      [field109 |-> "default_OF_MODEL",
                                        field110 |-> ""]
                                    >>,
                                  field118 |-> FALSE] }:
                                FALSE)[
                                "field117"
                              ][
                                1
                              ]
                          IN
                          LET (*
                            @type: ((Bool) => { field148: (MODEL -> MODEL), field149: <<{ field150: Int }>> });
                          *)
                          LocalOp289(parameter288) ==
                            [field148 |->
                                [
                                  terminalArg290 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    "default_OF_MODEL"
                                ],
                              field149 |-> <<[field150 |-> 1]>>]
                          IN
                          LET (*
                            @type: ((Seq((MODEL -> Int)), <<{ field151: <<Bool>> }>>, Set(Int), Seq(Str), Int) => <<MODEL, { field152: Seq(Int) }, Str>>);
                          *)
                          LocalOp296(parameter291, parameter292, parameter293, parameter294,
                          parameter295) ==
                            <<
                              "default_OF_MODEL", [field152 |-> <<1, 2, 3>>], var2
                            >>
                          IN
                          LET (*
                            @type: (() => { field109: MODEL, field110: Str });
                          *)
                          LocalOp297 ==
                            [field109 |-> "default_OF_MODEL", field110 |-> ""]
                          IN
                          LET (*
                            @type: (() => (<<Str, (MODEL -> Str), (Int -> Int)>> -> <<Int>>));
                          *)
                          LocalOp298 ==
                            [
                              terminalArg299 \in
                                { <<
                                    "1", [
                                      indexedArg300 \in {"value1_OF_MODEL"} |->
                                        "1"
                                    ], [ indexedArg301 \in {1} |-> 1 ]
                                  >>,
                                  <<
                                    "2", [
                                      indexedArg302 \in {"value2_OF_MODEL"} |->
                                        "2"
                                    ], [ indexedArg303 \in {2} |-> 2 ]
                                  >>,
                                  <<
                                    "3", [
                                      indexedArg304 \in {"value3_OF_MODEL"} |->
                                        "3"
                                    ], [ indexedArg305 \in {3} |-> 3 ]
                                  >> } |->
                                <<1>>
                            ]
                          IN
                          LET (*
                            @type: ((((Seq(Set(Bool))) => Seq((Str -> Bool))), Seq(Int), Int, Int) => Set(Bool));
                          *)
                          LocalOp310(parameter306(_), parameter307, parameter308,
                          parameter309) ==
                            { TRUE, FALSE }
                          IN
                          LET (*
                            @type: ((<<Set(Seq(MODEL)), Bool>>, Set(Int), Set(Str), (((<<Bool, Int, Str, MODEL, Str>> -> { field153: Int, field154: MODEL, field155: MODEL })) => Bool), <<{ field156: Int }, MODEL, { field157: Bool }>>, Str) => (Str -> Bool));
                          *)
                          LocalOp317(parameter311, parameter312, parameter313, parameter314(_),
                          parameter315, parameter316) ==
                            [ terminalArg318 \in { "1", "2", "3" } |-> FALSE ]
                          IN
                          [field109 |-> "default_OF_MODEL", field110 |-> var2],
                        field112 |-> 1]) EXCEPT
                      !["field112"] = 1
                  ][
                    "field112"
                  ]
                    * 1
                    + 1)
                    \div 1))
                  % 1)
                  ^ 1
                  <= 1
              IN
              FALSE
              THEN [field103 |->
                  <<
                    "default_OF_MODEL", [field104 |-> "default_OF_MODEL",
                      field105 |-> 1,
                      field106 |-> FALSE], 1, [
                      terminalArg319 \in { TRUE, FALSE } |->
                        ""
                    ]
                  >>,
                field107 |-> var2]
              ELSE [field103 |->
                  <<
                    "default_OF_MODEL", [field104 |-> "default_OF_MODEL",
                      field105 |-> 1,
                      field106 |-> FALSE], 1, [
                      terminalArg320 \in { TRUE, FALSE } |->
                        ""
                    ]
                  >>,
                field107 |-> var2])
          IN
          [field103 |->
              <<
                "default_OF_MODEL", [field104 |-> "default_OF_MODEL",
                  field105 |-> 1,
                  field106 |-> FALSE], 1, [
                  terminalArg321 \in { TRUE, FALSE } |->
                    ""
                ]
              >>,
            field107 |-> var2]),
          [field103 |->
              <<
                "default_OF_MODEL", [field104 |-> "default_OF_MODEL",
                  field105 |-> 1,
                  field106 |-> FALSE], 1, [
                  terminalArg322 \in { TRUE, FALSE } |->
                    ""
                ]
              >>,
            field107 |-> var2],
          [field103 |->
              <<
                "default_OF_MODEL", [field104 |-> "default_OF_MODEL",
                  field105 |-> 1,
                  field106 |-> FALSE], 1, [
                  terminalArg323 \in { TRUE, FALSE } |->
                    ""
                ]
              >>,
            field107 |-> var2],
          [field103 |->
              <<
                "default_OF_MODEL", [field104 |-> "default_OF_MODEL",
                  field105 |-> 1,
                  field106 |-> FALSE], 1, [
                  terminalArg324 \in { TRUE, FALSE } |->
                    ""
                ]
              >>,
            field107 |-> var2] }
          \subseteq { [field103 |->
                <<
                  "value1_OF_MODEL", [field104 |-> "value1_OF_MODEL",
                    field105 |-> 1,
                    field106 |-> TRUE], 1, [ indexedArg325 \in {TRUE} |-> "1" ]
                >>,
              field107 |-> "1"],
            [field103 |->
                <<
                  "value2_OF_MODEL", [field104 |-> "value2_OF_MODEL",
                    field105 |-> 2,
                    field106 |-> FALSE], 2, [
                    indexedArg326 \in {FALSE} |->
                      "2"
                  ]
                >>,
              field107 |-> "2"],
            [field103 |->
                <<
                  "value3_OF_MODEL", [field104 |-> "value3_OF_MODEL",
                    field105 |-> 3,
                    field106 |-> TRUE], 3, [ indexedArg327 \in {TRUE} |-> "3" ]
                >>,
              field107 |-> "3"] })
          = FALSE
        THEN FALSE
        ELSE FALSE)
        /\ var0' = <<TRUE, FALSE>>
        /\ UNCHANGED (<<var1, var2>>)
        /\ step' = step + 1
        /\ FALSE
        /\ FALSE))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  ~({(label60 ::
    (LET (*
      @type: (() => { field32: <<Str, (Int -> { field30: <<{ field29: Set(<<Str>>) }>>, field31: Int })>> });
    *)
    LocalOp61 ==
      IF (LET (*
        @type: ((Seq(Int)) => Seq(Set(Bool)));
      *)
      LocalOp63(parameter62) == Head(<<<<{TRUE}>>, <<{FALSE}>>>>)
      IN
      LET (*
        @type: (() => Seq(Set(Bool)));
      *)
      LocalOp64 ==
        Tail((CHOOSE bound65 \in (LET (*
          @type: ((MODEL, { field34: Set(<<MODEL, Int, Bool>>), field35: { field36: { field37: Str, field38: Int }, field39: (Int -> Int) }, field40: { field41: Set(Bool), field42: Bool, field43: (Int -> Str) } }) => (Bool -> { field33: Set(Seq(Set(Bool))) }));
        *)
        LocalOp68(parameter66, parameter67) ==
          (Head((Head((Head((Head((CASE (IF ((LET (*
                  @type: (() => { field46: Int, field47: Str, field48: Set(Seq(Bool)), field49: (Bool -> Seq(Int)), field50: (Set(Int) -> (Bool -> MODEL)), field51: (MODEL -> MODEL) });
                *)
                LocalOp69 ==
                  [field46 |-> step,
                    field47 |-> var2,
                    field48 |-> { <<TRUE>>, <<FALSE>> },
                    field49 |->
                      [ terminalArg70 \in { TRUE, FALSE } |-> <<1, 2, 3>> ],
                    field50 |->
                      [
                        terminalArg71 \in { {1}, {2}, {3} } |->
                          [ terminalArg72 \in { TRUE, FALSE } |-> parameter66 ]
                      ],
                    field51 |->
                      [
                        terminalArg73 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          "default_OF_MODEL"
                      ]]
                IN
                FALSE => FALSE))
              \/ (CHOOSE bound74 \in { [ indexedArg75 \in {"1"} |-> <<TRUE>> ],
                [ indexedArg76 \in {"2"} |-> <<FALSE>> ],
                [ indexedArg77 \in {"3"} |-> <<TRUE>> ] }:
                FALSE)[
                var2
              ][
                1
              ]
              \/ (CHOOSE bound78 \in { ([field52 |-> FALSE,
                  field53 |-> parameter66,
                  field54 |-> "default_OF_MODEL",
                  field55 |-> "",
                  field56 |-> 1]
                  \notin { [field52 |-> TRUE,
                      field53 |-> "value1_OF_MODEL",
                      field54 |-> "value1_OF_MODEL",
                      field55 |-> "1",
                      field56 |-> 1],
                    [field52 |-> FALSE,
                      field53 |-> "value2_OF_MODEL",
                      field54 |-> "value2_OF_MODEL",
                      field55 |-> "2",
                      field56 |-> 2],
                    [field52 |-> TRUE,
                      field53 |-> "value3_OF_MODEL",
                      field54 |-> "value3_OF_MODEL",
                      field55 |-> "3",
                      field56 |-> 3] }),
                (FALSE \/ FALSE \/ FALSE),
                <<FALSE>>[1],
                <<parameter66, step, FALSE>>[3],
                ([
                  terminalArg79 \in { TRUE, FALSE } |->
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> }
                ]
                  \in { [ indexedArg80 \in {TRUE} |-> {<<"value1_OF_MODEL">>} ],
                    [ indexedArg81 \in {FALSE} |-> {<<"value2_OF_MODEL">>} ] }) }:
                var2 /= var2)
              \/ ((IF FALSE
              THEN [field41 |-> { TRUE, FALSE },
                field42 |-> FALSE,
                field43 |-> [ terminalArg82 \in { 1, 2, 3 } |-> var2 ]]
              ELSE [field41 |-> { TRUE, FALSE },
                field42 |-> FALSE,
                field43 |-> [ terminalArg83 \in { 1, 2, 3 } |-> "" ]])[
                "field42"
              ]
                <=> step < 1 ^ step)
              \/ <<1, 2, 3>>[1]
                - Len(<<
                  [ indexedArg84 \in {TRUE} |-> TRUE ], [
                    indexedArg85 \in {FALSE} |->
                      FALSE
                  ]
                >>)
                = step * (LET (*@type: (() => Int); *) LocalOp86 == step IN 1)
            THEN (\A q87 \in {
              filtered88 \in
                (CASE FALSE -> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }
                  [] OTHER -> { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }):
                FALSE
            }:
              <<
                [
                  terminalArg89 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    <<[field57 |-> TRUE], [field57 |-> FALSE]>>
                ], [
                  terminalArg90 \in { "1", "2", "3" } |->
                    [field58 |-> step,
                      field59 |-> 1,
                      field60 |-> step,
                      field61 |-> FALSE,
                      field62 |-> 1,
                      field63 |-> FALSE,
                      field64 |-> FALSE,
                      field65 |-> "default_OF_MODEL"]
                ], { <<"1">>, <<"2">>, <<"3">> }
              >>[
                1
              ]
                \notin {[
                  terminalArg91 \in
                    { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                    <<[field57 |-> TRUE], [field57 |-> FALSE]>>
                ]})
              /= ((FALSE <=> (FALSE => FALSE)))
            ELSE (LET (*
              @type: (() => Set(MODEL));
            *)
            LocalOp92 == {parameter66}
            IN
            (label93 :: <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>)[
              (Len(<<<<1>>, <<2>>, <<3>>>>))
            ])
              \notin Head((label94 :: <<>>)))
              => {(CHOOSE bound95 \in {[
                terminalArg96 \in { 1, 2, 3 } |->
                  step
              ]}:
                bound95
                  \in { [ indexedArg97 \in {1} |-> 1 ],
                    [ indexedArg98 \in {2} |-> 2 ],
                    [ indexedArg99 \in {3} |-> 3 ] })[
                (Cardinality({ 1, step }))
              ]}
                \subseteq { ((-1)
                    \div (IF LET (*
                      @type: (((Int -> Bool), Bool) => Seq(Set(Set(Bool))));
                    *)
                    LocalOp102(parameter100, parameter101) ==
                      <<{{TRUE}}, {{FALSE}}>>
                    IN
                    FALSE
                    THEN 1 ^ step
                    ELSE step)),
                  (CHOOSE bound103 \in { <<1>>, <<step>> }: 1 >= step)[1],
                  step,
                  (CASE (CHOOSE bound104 \in { "value1_OF_MODEL",
                      "value2_OF_MODEL" }:
                      FALSE)
                      \in { parameter66,
                        "default_OF_MODEL",
                        parameter66,
                        "default_OF_MODEL" }
                      -> [field66 |-> <<parameter66, 1, FALSE>>]["field66"][2]
                    [] step > 1 /\ ~FALSE
                      -> LET (*
                        @type: ((Bool, Str, <<<<<<MODEL, Str>>, MODEL>>>>) => <<Bool, <<<<MODEL>>, Seq(Str)>>, <<{ field67: Bool, field68: Int }>>, <<Seq(MODEL)>>>>);
                      *)
                      LocalOp108(parameter105, parameter106, parameter107) ==
                        IF FALSE
                        THEN <<
                          parameter105, <<
                            <<"default_OF_MODEL">>, <<"1", "2", "3">>
                          >>, <<[field67 |-> FALSE, field68 |-> step]>>, <<
                            <<"value1_OF_MODEL", "value2_OF_MODEL">>
                          >>
                        >>
                        ELSE <<
                          parameter105, <<<<parameter66>>, <<"1", "2", "3">>>>, <<
                            [field67 |-> FALSE, field68 |-> 1]
                          >>, <<<<"value1_OF_MODEL", "value2_OF_MODEL">>>>
                        >>
                      IN
                      LET (*
                        @type: ((Int) => Int);
                      *)
                      LocalOp110(parameter109) ==
                        LET (*
                          @type: (() => ((<<MODEL>> -> (MODEL -> Str)) -> <<Int, { field69: Int, field70: Str }, Bool, Int>>));
                        *)
                        LocalOp111 ==
                          [
                            terminalArg112 \in
                              { [
                                  indexedArg113 \in {<<"value1_OF_MODEL">>} |->
                                    [
                                      indexedArg114 \in {"value1_OF_MODEL"} |->
                                        "1"
                                    ]
                                ],
                                [
                                  indexedArg115 \in {<<"value2_OF_MODEL">>} |->
                                    [
                                      indexedArg116 \in {"value2_OF_MODEL"} |->
                                        "2"
                                    ]
                                ],
                                [
                                  indexedArg117 \in {<<"value3_OF_MODEL">>} |->
                                    [
                                      indexedArg118 \in {"value3_OF_MODEL"} |->
                                        "3"
                                    ]
                                ] } |->
                              <<
                                1, [field69 |-> parameter109, field70 |-> var2],
                                FALSE, step
                              >>
                          ]
                        IN
                        1
                      IN
                      LET (*
                        @type: ((Str) => MODEL);
                      *)
                      LocalOp120(parameter119) == parameter66
                      IN
                      LET (*@type: (() => Int); *) LocalOp121 == step IN
                      Head(<<1, 2, 3>>)
                    [] TRUE
                      -> step - [field37 |-> "", field38 |-> step]["field38"]
                    [] [ arg122 \in { {1}, {2}, {3} } |-> FALSE ][
                      { 1, step, 1 }
                    ]
                      -> step
                    [] FALSE -> step
                    [] FALSE -> 1
                    [] FALSE -> step
                    [] OTHER -> 1),
                  step }
              -> <<
                <<
                  <<
                    <<
                      <<
                        [field44 |->
                            [
                              indexedArg123 \in {TRUE} |->
                                [field33 |-> {<<{TRUE}>>}]
                            ],
                          field45 |-> {"value1_OF_MODEL"}]
                      >>
                    >>
                  >>, <<"value1_OF_MODEL">>
                >>, <<
                  <<
                    <<
                      <<
                        [field44 |->
                            [
                              indexedArg124 \in {FALSE} |->
                                [field33 |-> {<<{FALSE}>>}]
                            ],
                          field45 |-> {"value2_OF_MODEL"}]
                      >>
                    >>
                  >>, <<"value2_OF_MODEL">>
                >>
              >>
            [] FALSE
              -> <<
                <<
                  <<
                    <<
                      <<
                        [field44 |->
                            [
                              indexedArg125 \in {TRUE} |->
                                [field33 |-> {<<{TRUE}>>}]
                            ],
                          field45 |-> {"value1_OF_MODEL"}]
                      >>
                    >>
                  >>, <<"value1_OF_MODEL">>
                >>, <<
                  <<
                    <<
                      <<
                        [field44 |->
                            [
                              indexedArg126 \in {FALSE} |->
                                [field33 |-> {<<{FALSE}>>}]
                            ],
                          field45 |-> {"value2_OF_MODEL"}]
                      >>
                    >>
                  >>, <<"value2_OF_MODEL">>
                >>
              >>
            [] OTHER
              -> <<
                <<
                  <<
                    <<
                      <<
                        [field44 |->
                            [
                              indexedArg127 \in {TRUE} |->
                                [field33 |-> {<<{TRUE}>>}]
                            ],
                          field45 |-> {"value1_OF_MODEL"}]
                      >>
                    >>
                  >>, <<"value1_OF_MODEL">>
                >>, <<
                  <<
                    <<
                      <<
                        [field44 |->
                            [
                              indexedArg128 \in {FALSE} |->
                                [field33 |-> {<<{FALSE}>>}]
                            ],
                          field45 |-> {"value2_OF_MODEL"}]
                      >>
                    >>
                  >>, <<"value2_OF_MODEL">>
                >>
              >>)))[
            1
          ]))))))[
            "field44"
          ]
        IN
        [
          terminalArg129 \in { TRUE, FALSE } |->
            [field33 |-> { <<{TRUE}>>, <<{FALSE}>> }]
        ])[
          FALSE
        ][
          "field33"
        ]:
          FALSE))
      IN
      LET (*
        @type: ((MODEL) => { field71: Str, field72: MODEL });
      *)
      LocalOp131(parameter130) ==
        [field71 |-> var2, field72 |-> "default_OF_MODEL"]
      IN
      <<{TRUE}, {FALSE}>>)[
        1
      ]
        \subseteq { TRUE, FALSE }
      THEN [field32 |->
          <<
            "", [
              terminalArg132 \in { 1, 2, 3 } |->
                [field30 |-> <<[field29 |-> { <<"1">>, <<"2">>, <<"3">> }]>>,
                  field31 |-> step]
            ]
          >>]
      ELSE [field32 |->
          <<
            var2, [
              terminalArg133 \in { 1, 2, 3 } |->
                [field30 |-> <<[field29 |-> { <<"1">>, <<"2">>, <<"3">> }]>>,
                  field31 |-> 1]
            ]
          >>]
    IN
    LET (*
      @type: (() => (Str -> <<Set(Int)>>));
    *)
    LocalOp134 == [ terminalArg135 \in { "1", "2", "3" } |-> <<{ 1, 2, 3 }>> ]
    IN
    LET (*@type: (() => Int); *) LocalOp136 == step IN
    [field32 |->
        <<
          "", [
            terminalArg137 \in { 1, 2, 3 } |->
              [field30 |-> <<[field29 |-> { <<"1">>, <<"2">>, <<"3">> }]>>,
                field31 |-> 1]
          ]
        >>])[
      "field32"
    ][
      2
    ])[
    step
  ][
    "field30"
  ][
    1
  ]}
    \subseteq { [field29 |-> {<<"1">>}],
      [field29 |-> {<<"2">>}],
      [field29 |-> {<<"3">>}] })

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
