------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(<<Str>>);
  *)
  var0

VARIABLE
  (*
    @type: Str;
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Seq(Seq(Str))) => Str);
*)
Op3(parameter2) ==
  (IF [
    [
      (CHOOSE bound4 \in [field1 |->
          { [field0 |-> [ indexedArg5 \in {"1"} |-> TRUE ]],
            [field0 |-> [ indexedArg6 \in {"2"} |-> FALSE ]],
            [field0 |-> [ indexedArg7 \in {"3"} |-> TRUE ]] }][
        "field1"
      ]:
        IsFiniteSet({ (Head(<<>>)
            \notin { (LET (*
                @type: (() => MODEL);
              *)
              LocalOp8 ==
                [
                  (LET (*
                    @type: (() => { field2: MODEL });
                  *)
                  LocalOp9 ==
                    [
                      [
                        (LET (*
                          @type: (() => Seq({ field4: <<{ field3: Bool }, { field2: MODEL }>> }));
                        *)
                        LocalOp10 ==
                          IF (LET (*
                            @type: (((<<<<Int, Bool, Str>>>> -> MODEL), Bool) => Seq(Bool));
                          *)
                          LocalOp13(parameter11, parameter12) ==
                            label14 ::
                              (IF <<parameter11[<<<<1, parameter12, "">>>>]>>[1]
                                  \in DOMAIN (label15 ::
                                    [
                                      [
                                        [
                                          terminalArg16 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            { {1}, {2} }
                                        ] EXCEPT
                                          !["default_OF_MODEL"] =
                                            { {1}, {2}, {3} }
                                      ] EXCEPT
                                        !["default_OF_MODEL"] =
                                          { {1}, {2}, {3} }
                                    ])
                              THEN Tail(((LET (*
                                @type: (() => <<Seq(<<Int>>), <<<<MODEL, Bool>>>>>>);
                              *)
                              LocalOp17 ==
                                (LET (*
                                  @type: (() => Seq(<<Seq(<<Int>>), <<<<MODEL, Bool>>>>>>));
                                *)
                                LocalOp18 ==
                                  <<
                                    <<
                                      <<<<1>>>>, <<<<"value1_OF_MODEL", TRUE>>>>
                                    >>, <<
                                      <<<<2>>>>, <<
                                        <<"value2_OF_MODEL", FALSE>>
                                      >>
                                    >>, <<
                                      <<<<3>>>>, <<<<"value3_OF_MODEL", TRUE>>>>
                                    >>
                                  >>
                                IN
                                Head((LET (*
                                  @type: (() => Str);
                                *)
                                LocalOp19 == ""
                                IN
                                <<
                                  <<<<<<1>>>>, <<<<"value1_OF_MODEL", TRUE>>>>>>,
                                  <<
                                    <<<<2>>>>, <<<<"value2_OF_MODEL", FALSE>>>>
                                  >>, <<
                                    <<<<3>>>>, <<<<"value3_OF_MODEL", TRUE>>>>
                                  >>
                                >>)))
                              IN
                              Head([
                                terminalArg20 \in
                                  { [field6 |-> {TRUE}], [field6 |-> {FALSE}] } |->
                                  [field5 |-> <<<<TRUE>>, <<FALSE>>>>]
                              ][
                                [field6 |-> { TRUE, FALSE }]
                              ][
                                "field5"
                              ]))))
                              ELSE <<
                                (Head((Append((<<FALSE, parameter12>>
                                  \o [field7 |-> <<TRUE, FALSE>>]["field7"]), parameter12)))),
                                (~Head((Head((<<<<TRUE>>, <<FALSE>>>>
                                  \o <<<<TRUE>>, <<FALSE>>>>)))))
                              >>)
                          IN
                          LET (*
                            @type: (() => Seq(Bool));
                          *)
                          LocalOp21 ==
                            (SubSeq((CASE FALSE
                                -> <<
                                  <<<<<<<<TRUE>>>>>>>>, <<<<<<<<FALSE>>>>>>>>
                                >>
                              [] FALSE
                                -> <<
                                  <<<<<<<<TRUE>>>>>>>>, <<<<<<<<FALSE>>>>>>>>
                                >>
                              [] OTHER
                                -> <<
                                  <<<<<<<<TRUE>>>>>>>>, <<<<<<<<FALSE>>>>>>>>
                                >>)[
                              (Len(<<"1", "2", "3">>))
                            ][
                              [ <<1, FALSE, "">> EXCEPT ![1] = 1 ][1]
                            ][
                              1
                            ], ((LET (*
                              @type: ((MODEL, (Int -> { field8: MODEL }), Int) => <<Set((Bool -> Int)), (<<Str, Str>> -> Set(Int))>>);
                            *)
                            LocalOp25(parameter22, parameter23, parameter24) ==
                              <<
                                { [ indexedArg26 \in {TRUE} |-> 1 ],
                                  [ indexedArg27 \in {FALSE} |-> 2 ],
                                  [ indexedArg28 \in {TRUE} |-> 3 ] }, [
                                  terminalArg29 \in
                                    { <<"1", "1">>, <<"2", "2">>, <<"3", "3">> } |->
                                    {1}
                                ]
                              >>
                            IN
                            LET (*
                              @type: (((<<{ field10: MODEL, field9: Int }, MODEL>> -> Int)) => ((Str -> Int) -> Int));
                            *)
                            LocalOp31(parameter30) ==
                              [
                                terminalArg32 \in
                                  { [ indexedArg33 \in {"1"} |-> 1 ],
                                    [ indexedArg34 \in {"2"} |-> 2 ],
                                    [ indexedArg35 \in {"3"} |-> 3 ] } |->
                                  1
                              ]
                            IN
                            label36 ::
                              [
                                terminalArg37 \in
                                  { [ indexedArg38 \in {"1"} |-> 1 ],
                                    [ indexedArg39 \in {"2"} |-> 2 ],
                                    [ indexedArg40 \in {"3"} |-> 3 ] } |->
                                  1
                              ])[
                              (Head([
                                terminalArg41 \in
                                  { <<
                                      [
                                        indexedArg42 \in {"1"} |->
                                          "value1_OF_MODEL"
                                      ]
                                    >>,
                                    <<
                                      [
                                        indexedArg43 \in {"2"} |->
                                          "value2_OF_MODEL"
                                      ]
                                    >>,
                                    <<
                                      [
                                        indexedArg44 \in {"3"} |->
                                          "value3_OF_MODEL"
                                      ]
                                    >> } |->
                                  <<[ indexedArg45 \in {"1"} |-> 1 ]>>
                              ][
                                <<
                                  [
                                    indexedArg46 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ], [
                                    indexedArg47 \in {"2"} |->
                                      "value2_OF_MODEL"
                                  ], [
                                    indexedArg48 \in {"3"} |->
                                      "value3_OF_MODEL"
                                  ]
                                >>
                              ]))
                            ]
                              * 2), <<
                              (IF { "value1_OF_MODEL", "value2_OF_MODEL" }
                                \subseteq { "value1_OF_MODEL", "value2_OF_MODEL"
                                }
                              THEN CHOOSE bound49 \in { 1, 2 }: FALSE
                              ELSE 1 * 1), ((CHOOSE bound50 \in { 1, 2 }: FALSE)
                                % -1)
                            >>[
                              (Len((CASE FALSE
                                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                [] FALSE
                                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                [] FALSE
                                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                [] FALSE
                                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                [] FALSE
                                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                [] OTHER
                                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>))
                                + (IF FALSE THEN 1 ELSE 1)
                                  ^ (CHOOSE bound51 \in { 1, 2, 3 }: FALSE))
                            ])
                              \o (LET (*
                                @type: ((Seq(MODEL)) => Int);
                              *)
                              LocalOp68(parameter67) ==
                                IF -1 >= 1 + 1
                                THEN Head((IF FALSE
                                THEN <<1, 2, 3>>
                                ELSE <<1, 2, 3>>))
                                ELSE label69 :: (Head(<<1, 2, 3>>))
                              IN
                              SubSeq((Head((label52 ::
                                (<<>>
                                  \o <<<<<<<<TRUE>>>>>>, <<<<<<FALSE>>>>>>>>[1])))),
                              ((LET (*
                                @type: (() => (<<(MODEL -> Str)>> -> (Set(Int) -> (Int -> Bool))));
                              *)
                              LocalOp53 ==
                                [
                                  [
                                    terminalArg54 \in
                                      { <<
                                          [
                                            indexedArg55 \in {"value1_OF_MODEL"} |->
                                              "1"
                                          ]
                                        >>,
                                        <<
                                          [
                                            indexedArg56 \in {"value2_OF_MODEL"} |->
                                              "2"
                                          ]
                                        >>,
                                        <<
                                          [
                                            indexedArg57 \in {"value3_OF_MODEL"} |->
                                              "3"
                                          ]
                                        >> } |->
                                      [
                                        terminalArg58 \in {{1}} |->
                                          [ terminalArg59 \in {1} |-> FALSE ]
                                      ]
                                  ] EXCEPT
                                    ![<<
                                      [
                                        terminalArg60 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          ""
                                      ]
                                    >>] =
                                      [
                                        terminalArg61 \in { {1}, {2}, {3} } |->
                                          [ terminalArg62 \in {1} |-> FALSE ]
                                      ]
                                ]
                              IN
                              LET (*
                                @type: ((Set(Set(Seq(Str))), Bool) => Int);
                              *)
                              LocalOp65(parameter63, parameter64) == 1
                              IN
                              <<1>>)[
                                1
                              ]
                                ^ ((CHOOSE bound66 \in DOMAIN (<<1, 2, 3>>):
                                  FALSE)
                                  % -119)), (Head((SubSeq(<<
                                [ indexedArg70 \in {TRUE} |-> 1 ], [
                                  indexedArg71 \in {FALSE} |->
                                    2
                                ], [ indexedArg72 \in {TRUE} |-> 3 ]
                              >>, 1, 1))))[
                                [field11 |->
                                    <<
                                      [
                                        indexedArg73 \in {"1"} |->
                                          "value1_OF_MODEL"
                                      ], [
                                        indexedArg74 \in {"2"} |->
                                          "value2_OF_MODEL"
                                      ], [
                                        indexedArg75 \in {"3"} |->
                                          "value3_OF_MODEL"
                                      ]
                                    >>,
                                  field12 |-> "default_OF_MODEL",
                                  field13 |-> "default_OF_MODEL",
                                  field14 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                  field15 |-> FALSE,
                                  field16 |-> <<TRUE, FALSE>>,
                                  field17 |-> FALSE][
                                  "field15"
                                ]
                              ])))[
                              (IF Len(<<
                                (Head(<<TRUE>>) /\ (FALSE)), FALSE, FALSE, FALSE
                              >>)
                                \notin { 1, 2, 3 }
                              THEN 1
                              ELSE 1)
                            ]
                          IN
                          LET (*
                            @type: ((Bool) => Seq(Bool));
                          *)
                          LocalOp77(parameter76) == <<TRUE, FALSE>>
                          IN
                          <<TRUE, FALSE>>)[
                            1
                          ]
                            => FALSE
                          THEN <<
                            [field4 |->
                                <<
                                  [field3 |-> TRUE], [field2 |->
                                      "value1_OF_MODEL"]
                                >>], [field4 |->
                                <<
                                  [field3 |-> FALSE], [field2 |->
                                      "value2_OF_MODEL"]
                                >>]
                          >>
                          ELSE <<
                            [field4 |->
                                <<
                                  [field3 |-> TRUE], [field2 |->
                                      "value1_OF_MODEL"]
                                >>], [field4 |->
                                <<
                                  [field3 |-> FALSE], [field2 |->
                                      "value2_OF_MODEL"]
                                >>]
                          >>
                        IN
                        LET (*
                          @type: ((<<{ field18: Int, field19: Seq(Bool), field20: (Bool -> Int) }, Seq(MODEL), Seq(Seq(MODEL))>>) => Seq({ field4: <<{ field3: Bool }, { field2: MODEL }>> }));
                        *)
                        LocalOp79(parameter78) ==
                          <<
                            [field4 |->
                                <<
                                  [field3 |-> TRUE], [field2 |->
                                      "value1_OF_MODEL"]
                                >>], [field4 |->
                                <<
                                  [field3 |-> FALSE], [field2 |->
                                      "value2_OF_MODEL"]
                                >>]
                          >>
                        IN
                        <<
                          [field4 |->
                              <<
                                [field3 |-> TRUE], [field2 |-> "value1_OF_MODEL"]
                              >>], [field4 |->
                              <<
                                [field3 |-> FALSE], [field2 |->
                                    "value2_OF_MODEL"]
                              >>]
                        >>)[
                          1
                        ][
                          "field4"
                        ] EXCEPT
                          ![1] = [field3 |-> FALSE]
                      ] EXCEPT
                        ![2] = [field2 |-> "default_OF_MODEL"]
                    ][
                      2
                    ]
                  IN
                  LET (*
                    @type: ((Bool, MODEL, { field21: Bool, field22: <<Str>> }, Seq(<<Bool, Int>>), <<Bool>>) => <<<<(Int -> MODEL)>>>>);
                  *)
                  LocalOp85(parameter80, parameter81, parameter82, parameter83, parameter84) ==
                    <<<<[ terminalArg86 \in { 1, 2, 3 } |-> parameter81 ]>>>>
                  IN
                  LET (*
                    @type: (() => { field2: MODEL });
                  *)
                  LocalOp87 == [field2 |-> "default_OF_MODEL"]
                  IN
                  [field2 |-> "default_OF_MODEL"]) EXCEPT
                    !["field2"] = "default_OF_MODEL"
                ][
                  "field2"
                ]
              IN
              "default_OF_MODEL"),
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL",
              "default_OF_MODEL" }),
          FALSE })) EXCEPT
        !["field0"] = [ terminalArg88 \in { "1", "2", "3" } |-> FALSE ]
    ] EXCEPT
      !["field0"] = [ terminalArg89 \in { "1", "2", "3" } |-> FALSE ]
  ][
    "field0"
  ][
    ""
  ]
  THEN <<"1", "2", "3">>
  ELSE <<"1", "2", "3">>)[
    1
  ]

(*
  @type: ((Int, Str, MODEL) => Str);
*)
Op93(parameter90, parameter91, parameter92) == parameter91

(*
  @type: (() => Bool);
*)
Act214 ==
  var0'
    = Head((label215 ::
      (CASE CASE Head((CHOOSE bound216 \in (Head(<<>>))[1][
            ((label217 ::
              (Tail((Head(<<<<1>>, <<2>>, <<3>>>>))))[
                ((Cardinality({ "",
                  (Head((SubSeq([
                    <<
                      [
                        indexedArg218 \in
                          {<<
                            1, <<
                              "1", [
                                indexedArg219 \in {TRUE} |->
                                  "value1_OF_MODEL"
                              ]
                            >>, TRUE
                          >>} |->
                          [field55 |-> "value1_OF_MODEL",
                            field56 |-> "1",
                            field57 |-> TRUE,
                            field58 |-> <<1, {TRUE}>>,
                            field59 |-> "1"]
                      ], [
                        indexedArg220 \in
                          {<<
                            2, <<
                              "2", [
                                indexedArg221 \in {FALSE} |->
                                  "value2_OF_MODEL"
                              ]
                            >>, FALSE
                          >>} |->
                          [field55 |-> "value2_OF_MODEL",
                            field56 |-> "2",
                            field57 |-> FALSE,
                            field58 |-> <<2, {FALSE}>>,
                            field59 |-> "2"]
                      ], [
                        indexedArg222 \in
                          {<<
                            3, <<
                              "3", [
                                indexedArg223 \in {TRUE} |->
                                  "value3_OF_MODEL"
                              ]
                            >>, TRUE
                          >>} |->
                          [field55 |-> "value3_OF_MODEL",
                            field56 |-> "3",
                            field57 |-> TRUE,
                            field58 |-> <<3, {TRUE}>>,
                            field59 |-> "3"]
                      ]
                    >> EXCEPT
                      ![Head(<<
                        (((CASE <<1>>[
                            (Len(<<"value1_OF_MODEL", "value2_OF_MODEL">>))
                          ]
                            \in { (IF FALSE THEN 1 ELSE 1),
                              [field63 |-> <<<<var1>>>>,
                                field64 |-> 1,
                                field65 |->
                                  [field60 |-> [field61 |-> ""], field62 |-> 1]][
                                "field64"
                              ] }
                            <=> (CASE FALSE -> 1
                                [] FALSE -> 1
                                [] FALSE -> 1
                                [] FALSE -> 1
                                [] OTHER -> 1)
                                >= [field66 |-> 1]["field66"]
                            -> <<1, 2, 3>>)[
                          [
                            [field73 |->
                                <<
                                  [
                                    terminalArg228 \in
                                      { [
                                          indexedArg229 \in {"value1_OF_MODEL"} |->
                                            1
                                        ],
                                        [
                                          indexedArg230 \in {"value2_OF_MODEL"} |->
                                            2
                                        ],
                                        [
                                          indexedArg231 \in {"value3_OF_MODEL"} |->
                                            3
                                        ] } |->
                                      1
                                  ]
                                >>[
                                  1
                                ],
                              field74 |->
                                IF FALSE
                                THEN "default_OF_MODEL"
                                ELSE "default_OF_MODEL"][
                              "field73"
                            ] EXCEPT
                              ![(CHOOSE bound224 \in { [field71 |->
                                    [
                                      terminalArg225 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        1
                                    ],
                                  field72 |->
                                    [field67 |->
                                        [field68 |-> "default_OF_MODEL",
                                          field69 |-> 1,
                                          field70 |-> FALSE]]],
                                [field71 |->
                                    [
                                      terminalArg226 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        1
                                    ],
                                  field72 |->
                                    [field67 |->
                                        [field68 |-> "default_OF_MODEL",
                                          field69 |-> 1,
                                          field70 |-> FALSE]]] }:
                                CHOOSE bound227 \in { TRUE, FALSE }: FALSE)[
                                "field71"
                              ]] =
                                (Head(<<<<1>>, <<1>>, <<1>>, <<1>>, <<1>>>>))[1]
                          ][
                            (IF [
                              terminalArg232 \in
                                { <<
                                    [
                                      indexedArg233 \in {"value1_OF_MODEL"} |->
                                        1
                                    ]
                                  >>,
                                  <<
                                    [
                                      indexedArg234 \in {"value2_OF_MODEL"} |->
                                        2
                                    ]
                                  >>,
                                  <<
                                    [
                                      indexedArg235 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]
                                  >> } |->
                                1
                            ][
                              <<
                                [ indexedArg236 \in {"value1_OF_MODEL"} |-> 1 ],
                                [ indexedArg237 \in {"value2_OF_MODEL"} |-> 2 ],
                                [ indexedArg238 \in {"value3_OF_MODEL"} |-> 3 ]
                              >>
                            ]
                              > [field78 |-> 1]["field78"]
                            THEN [field75 |->
                                [
                                  [
                                    terminalArg239 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      1
                                  ] EXCEPT
                                    !["default_OF_MODEL"] = 1
                                ],
                              field76 |->
                                [
                                  terminalArg240 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    <<FALSE>>
                                ][
                                  "default_OF_MODEL"
                                ],
                              field77 |->
                                [
                                  <<
                                    [ terminalArg241 \in { 1, 2, 3 } |-> FALSE ],
                                    [ terminalArg242 \in { 1, 2, 3 } |-> var1 ],
                                    "default_OF_MODEL", "", "default_OF_MODEL"
                                  >> EXCEPT
                                    ![5] = "default_OF_MODEL"
                                ]]
                            ELSE [
                              arg243 \in { TRUE, FALSE } |->
                                [field75 |->
                                    [
                                      terminalArg244 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        1
                                    ],
                                  field76 |-> <<arg243>>,
                                  field77 |->
                                    <<
                                      [
                                        terminalArg245 \in { 1, 2, 3 } |->
                                          FALSE
                                      ], [
                                        terminalArg246 \in { 1, 2, 3 } |->
                                          var1
                                      ], "default_OF_MODEL", "", "default_OF_MODEL"
                                    >>]
                            ][
                              (FALSE <=> FALSE)
                            ])[
                              "field75"
                            ]
                          ]
                        ]
                          - (label247 ::
                            (CHOOSE bound248 \in DOMAIN ((LET (*
                              @type: (() => <<Bool>>);
                            *)
                            LocalOp249 == <<FALSE>>
                            IN
                            <<
                              [
                                terminalArg250 \in
                                  { [ indexedArg251 \in {<<<<"1">>>>} |-> 1 ],
                                    [ indexedArg252 \in {<<<<"2">>>>} |-> 2 ],
                                    [ indexedArg253 \in {<<<<"3">>>>} |-> 3 ] } |->
                                  <<
                                    [field79 |-> var1], "default_OF_MODEL", [field80 |->
                                        1]
                                  >>
                              ]
                            >>)[
                              1
                            ]):
                              [field81 |-> FALSE]["field81"]))[
                            <<
                              (LET (*
                                @type: ((Bool, Seq(Str)) => MODEL);
                              *)
                              LocalOp256(parameter254, parameter255) ==
                                CHOOSE bound257 \in <<>>[(1 + 1)]: parameter254
                              IN
                              LET (*
                                @type: (() => <<Str>>);
                              *)
                              LocalOp258 ==
                                IF 1 \div 1 <= Head(<<1, 2, 3>>)
                                THEN LET (*
                                  @type: (() => <<Str>>);
                                *)
                                LocalOp259 == label260 :: <<"">>
                                IN
                                LET (*
                                  @type: (() => (((Bool -> Bool) -> <<Bool>>) -> Bool));
                                *)
                                LocalOp261 ==
                                  IF FALSE
                                  THEN [
                                    terminalArg262 \in
                                      { [
                                          indexedArg263 \in
                                            {[
                                              indexedArg264 \in {TRUE} |->
                                                TRUE
                                            ]} |->
                                            <<TRUE>>
                                        ],
                                        [
                                          indexedArg265 \in
                                            {[
                                              indexedArg266 \in {FALSE} |->
                                                FALSE
                                            ]} |->
                                            <<FALSE>>
                                        ] } |->
                                      FALSE
                                  ]
                                  ELSE [
                                    terminalArg267 \in
                                      { [
                                          indexedArg268 \in
                                            {[
                                              indexedArg269 \in {TRUE} |->
                                                TRUE
                                            ]} |->
                                            <<TRUE>>
                                        ],
                                        [
                                          indexedArg270 \in
                                            {[
                                              indexedArg271 \in {FALSE} |->
                                                FALSE
                                            ]} |->
                                            <<FALSE>>
                                        ] } |->
                                      FALSE
                                  ]
                                IN
                                [field82 |-> <<var1>>]["field82"]
                                ELSE <<"">>
                              IN
                              [
                                <<var1>> EXCEPT
                                  ![1] =
                                    LET (*
                                      @type: (() => Str);
                                    *)
                                    LocalOp272 == ""
                                    IN
                                    LET (*
                                      @type: (() => Str);
                                    *)
                                    LocalOp273 == <<"">>[1]
                                    IN
                                    LET (*
                                      @type: (() => Str);
                                    *)
                                    LocalOp274 == var1
                                    IN
                                    var1
                              ])
                            >>
                          ])
                          ^ 0), (CHOOSE bound275 \in { (Len((CASE CHOOSE bound276 \in
                            {FALSE}:
                              "model277_OF_MODEL"
                                \notin {
                                  (mapped281):
                                    mapped278 \in {1},
                                    mapped279 \in {[field83 |-> bound276]},
                                    mapped280 \in {1},
                                    mapped281 \in
                                      (CHOOSE bound285 \in {{"value1_OF_MODEL"}}:
                                        FALSE),
                                    mapped282 \in {<<{[field84 |-> "1"]}>>},
                                    mapped283 \in {1},
                                    mapped284 \in (label286(bound276) :: {"1"})
                                }
                              -> SubSeq((IF FALSE THEN <<"1">> ELSE <<"1">>), 1,
                              1)
                                \o <<"1">>
                            [] FALSE -> <<"1">>))),
                          1,
                          1,
                          1 }:
                          FALSE), 1, 1, 1, 1
                      >>)] =
                        [
                          terminalArg287 \in
                            { <<
                                1, <<
                                  "1", [
                                    indexedArg288 \in {TRUE} |->
                                      "value1_OF_MODEL"
                                  ]
                                >>, TRUE
                              >>,
                              <<
                                2, <<
                                  "2", [
                                    indexedArg289 \in {FALSE} |->
                                      "value2_OF_MODEL"
                                  ]
                                >>, FALSE
                              >>,
                              <<
                                3, <<
                                  "3", [
                                    indexedArg290 \in {TRUE} |->
                                      "value3_OF_MODEL"
                                  ]
                                >>, TRUE
                              >> } |->
                            [field55 |-> "default_OF_MODEL",
                              field56 |-> var1,
                              field57 |-> FALSE,
                              field58 |-> <<1, { TRUE, FALSE }>>,
                              field59 |-> ""]
                        ]
                  ], 1, 1))))[
                    <<
                      1, <<
                        var1, [
                          terminalArg291 \in { TRUE, FALSE } |->
                            "default_OF_MODEL"
                        ]
                      >>, FALSE
                    >>
                  ][
                    "field59"
                  ] })
                  * 1)
                  \div 1
                  - 1)
              ])
              * 1)
          ]:
            FALSE))
            -> FALSE
          [] FALSE -> FALSE
          [] FALSE -> FALSE
          [] OTHER -> FALSE
          -> <<<<<<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>>>>>>
        [] OTHER -> <<<<<<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>>>>>>))[
      1
    ])

(*
  @type: (() => Bool);
*)
Init ==
  var0
      \in { <<
          (label292 ::
            (CASE [field91 |-> FALSE]["field91"]
                -> [field86 |->
                    [
                      terminalArg293 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        { TRUE, FALSE }
                    ],
                  field87 |-> "",
                  field88 |->
                    [
                      terminalArg294 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        [field85 |-> 1]
                    ],
                  field89 |-> <<"">>,
                  field90 |-> ""]
              [] <<FALSE>>[1]
                -> CASE (Head((CHOOSE bound295 \in CHOOSE bound296 \in { {(label297 ::
                      (Head((IF Cardinality({[
                        [field93 |-> <<>>] EXCEPT
                          !["field93"] =
                            CHOOSE bound298 \in {(IF [
                              (LET (*
                                @type: ((((MODEL) => <<Str, Set(MODEL)>>), Set({ field94: Seq(Bool), field95: Bool })) => Set(<<{ field96: Bool }, Seq(Int), Set(Str), { field97: Str }, { field98: MODEL, field99: MODEL }>>));
                              *)
                              LocalOp301(parameter299(_), parameter300) ==
                                {<<
                                  [field96 |-> TRUE], <<1>>, {"1"}, [field97 |->
                                      "1"], [field98 |-> "value1_OF_MODEL",
                                    field99 |-> "value1_OF_MODEL"]
                                >>}
                              IN
                              <<TRUE>>) EXCEPT
                                ![Cardinality({"1"})] = 1 < 1
                            ][
                              1
                            ]
                            THEN (IF FALSE
                            THEN [
                              terminalArg302 \in {1} |->
                                [field100 |-> <<1>>]
                            ]
                            ELSE [
                              terminalArg303 \in {1} |->
                                [field100 |-> <<1>>]
                            ])[
                              (-1)
                            ][
                              "field100"
                            ]
                            ELSE [
                              (CHOOSE bound304 \in {<<1>>}:
                                [field101 |-> <<<<"value1_OF_MODEL">>>>,
                                  field102 |-> FALSE][
                                  "field102"
                                ]) EXCEPT
                                ![1
                                  + (LET (*
                                    @type: ((Int) => Int);
                                  *)
                                  LocalOp306(parameter305) == parameter305
                                  IN
                                  1)] =
                                  Len([ <<{"1"}>> EXCEPT ![1] = {"1"} ])
                            ])}:
                              (CHOOSE bound307 \in (CASE FALSE
                                  -> Append(<<{1}>>, {1})
                                [] FALSE -> SubSeq(<<{1}>>, 1, 1))[
                                (CHOOSE bound308 \in {1}: ~FALSE)
                              ]:
                                <<1>>[1]
                                  <= bound307
                                    % (CASE FALSE -> bound307
                                      [] FALSE -> 1
                                      [] OTHER -> bound307))
                                >= (Cardinality((CHOOSE bound309 \in {{[
                                  indexedArg310 \in {{"1"}} |->
                                    [
                                      indexedArg311 \in
                                        {[
                                          indexedArg312 \in {"value1_OF_MODEL"} |->
                                            "1"
                                        ]} |->
                                        <<1>>
                                    ]
                                ]}}:
                                  FALSE))
                                  + [field103 |-> 1]["field103"]
                                    ^ <<"default_OF_MODEL", 1>>[2])
                                  - -1
                      ][
                        "field93"
                      ]})
                        <= (Head(<<
                          {}, (Head(<<[ <<1>> EXCEPT ![1] = 1 ][1]>>)), [
                            (LET (*
                              @type: (() => Int);
                            *)
                            LocalOp313 ==
                              CASE FALSE -> 1
                                [] FALSE -> 1
                                [] FALSE -> 1
                                [] FALSE -> 1
                            IN
                            LET (*
                              @type: ((Seq(Str), (MODEL -> { field104: Seq(MODEL) }), MODEL) => (MODEL -> Seq(Seq(Int))));
                            *)
                            LocalOp317(parameter314, parameter315, parameter316) ==
                              IF FALSE
                              THEN [
                                terminalArg318 \in {"value1_OF_MODEL"} |->
                                  <<<<1>>>>
                              ]
                              ELSE [
                                terminalArg319 \in {"value1_OF_MODEL"} |->
                                  <<<<1>>>>
                              ]
                            IN
                            <<
                              [
                                indexedArg320 \in {"value1_OF_MODEL"} |->
                                  <<<<1>>>>
                              ]
                            >>[
                              1
                            ])[
                              (CHOOSE bound321 \in {"default_OF_MODEL"}:
                                CHOOSE bound322 \in {TRUE}: bound322)
                            ] EXCEPT
                              ![label323 ::
                                <<[ indexedArg324 \in {"1"} |-> 1 ]>>[1][
                                  (label325 :: "")
                                ]] =
                                CASE (FALSE \in {TRUE}) \notin {FALSE} -> <<1>>
                                  [] 65536 > 1 % 1
                                    -> [ <<<<1>>>> EXCEPT ![1] = <<1>> ][
                                      (Len(<<"value1_OF_MODEL">>))
                                    ]
                          ]
                        >>[
                          3
                        ]))[
                          1
                        ]
                          - Cardinality((UNION (SUBSET (CASE TRUE
                              -> CASE (Tail(<<>>))[
                                  (Cardinality((UNION {{<<
                                    [
                                      indexedArg326 \in {"value1_OF_MODEL"} |->
                                        "value1_OF_MODEL"
                                    ]
                                  >>}})))
                                ]
                                  -> {<<1>>}
                            [] FALSE -> {<<1>>}
                            [] FALSE -> {<<1>>}
                            [] FALSE -> {<<1>>}))))
                          + 1
                      THEN [field92 |->
                          <<
                            <<
                              "value1_OF_MODEL", <<
                                <<<<<<<<TRUE>>>>, "value1_OF_MODEL">>>>
                              >>
                            >>
                          >>]
                      ELSE [field92 |->
                          <<
                            <<
                              "value1_OF_MODEL", <<
                                <<<<<<<<TRUE>>>>, "value1_OF_MODEL">>>>
                              >>
                            >>
                          >>])[
                        "field92"
                      ])))[
                      2
                    ][
                      1
                    ][
                      1
                    ][
                      1
                    ]},
                    {<<<<TRUE>>>>},
                    {<<<<TRUE>>>>},
                    {<<<<TRUE>>>>} }:
                    FALSE:
                    FALSE)))[
                    1
                  ]
                    -> [field86 |->
                        [
                          terminalArg327 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            { TRUE, FALSE }
                        ],
                      field87 |-> "",
                      field88 |->
                        [
                          terminalArg328 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            [field85 |-> 1]
                        ],
                      field89 |-> <<"">>,
                      field90 |-> ""]
              [] FALSE
                -> [field86 |->
                    [
                      terminalArg329 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        { TRUE, FALSE }
                    ],
                  field87 |-> "",
                  field88 |->
                    [
                      terminalArg330 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        [field85 |-> 1]
                    ],
                  field89 |-> <<"">>,
                  field90 |-> ""]
              [] FALSE
                -> [field86 |->
                    [
                      terminalArg331 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        { TRUE, FALSE }
                    ],
                  field87 |-> "",
                  field88 |->
                    [
                      terminalArg332 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        [field85 |-> 1]
                    ],
                  field89 |-> <<"">>,
                  field90 |-> ""]
              [] FALSE
                -> [field86 |->
                    [
                      terminalArg333 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        { TRUE, FALSE }
                    ],
                  field87 |-> "",
                  field88 |->
                    [
                      terminalArg334 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        [field85 |-> 1]
                    ],
                  field89 |-> <<"">>,
                  field90 |-> ""]
              [] OTHER
                -> [field86 |->
                    [
                      terminalArg335 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        { TRUE, FALSE }
                    ],
                  field87 |-> "",
                  field88 |->
                    [
                      terminalArg336 \in
                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                        [field85 |-> 1]
                    ],
                  field89 |-> <<"">>,
                  field90 |-> ""])[
              "field89"
            ]), <<"">>, <<"">>, <<"">>
        >>,
        <<<<"1">>, <<"2">>, <<"3">>>>,
        <<<<"1">>, <<"2">>, <<"3">>>>,
        <<<<"1">>, <<"2">>, <<"3">>>> }
        \intersect { <<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>> }
    /\ var1 \in { "1", "2", "3" }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ (IF (CASE IsFiniteSet({ <<
              [ terminalArg337 \in { <<1>>, <<2>>, <<3>> } |-> FALSE ][
                (Head((CHOOSE bound338 \in {(label339 ::
                  (CASE LET (*
                      @type: (() => Seq(Int));
                    *)
                    LocalOp340 ==
                      CHOOSE bound341 \in {
                        (<<1, 2, 3>>):
                          mapped342 \in
                            DOMAIN ([
                              arg343 \in
                                { (IF (LET (*
                                    @type: ((Seq(Bool)) => Seq(Int));
                                  *)
                                  LocalOp345(parameter344) ==
                                    SubSeq((Head(<<
                                      "default_OF_MODEL", 1, <<
                                        <<
                                          [field112 |-> <<<<1>>>>], "value1_OF_MODEL"
                                        >>, <<
                                          [field112 |-> <<<<2>>>>], "value2_OF_MODEL"
                                        >>, <<
                                          [field112 |-> <<<<3>>>>], "value3_OF_MODEL"
                                        >>
                                      >>, <<
                                        { "value1_OF_MODEL", "value2_OF_MODEL" },
                                        1
                                      >>
                                    >>[
                                      3
                                    ]))[
                                      1
                                    ][
                                      "field112"
                                    ][
                                      (IF ~(\E q346 \in {
                                        (<<"1", "2", "3">>):
                                          mapped347 \in
                                            { {<<"1">>}, {<<"2">>}, {<<"3">>} }
                                      }:
                                        parameter344[1])
                                      THEN label348 ::
                                        (LET (*
                                          @type: ((Set(Int), (Str -> { field113: Seq(Bool), field114: { field115: MODEL }, field116: (Str -> MODEL), field117: Set(MODEL) })) => Int);
                                        *)
                                        LocalOp351(parameter349, parameter350) ==
                                          -3
                                        IN
                                        1 - 1)
                                      ELSE Head((Head(<<>>))))
                                    ], (CHOOSE bound352 \in {
                                      filtered353 \in
                                        { (LET (*
                                            @type: (() => { field126: Int, field127: Bool, field128: (Set(Int) -> { field129: Bool, field130: Int }) });
                                          *)
                                          LocalOp354 ==
                                            [field126 |-> 1,
                                              field127 |-> FALSE,
                                              field128 |->
                                                [
                                                  terminalArg355 \in
                                                    { {1}, {2} } |->
                                                    [field129 |-> FALSE,
                                                      field130 |-> 1]
                                                ]]
                                          IN
                                          LET (*
                                            @type: ((<<(MODEL -> MODEL)>>) => Str);
                                          *)
                                          LocalOp357(parameter356) == ""
                                          IN
                                          [field122 |-> 1,
                                            field123 |->
                                              [field118 |-> var1,
                                                field119 |-> { 1, 2 },
                                                field120 |-> 1,
                                                field121 |->
                                                  [
                                                    terminalArg358 \in
                                                      { "value1_OF_MODEL",
                                                        "value2_OF_MODEL" } |->
                                                      FALSE
                                                  ]],
                                            field124 |-> 1,
                                            field125 |-> { TRUE, FALSE }]),
                                          [field122 |-> 1,
                                            field123 |->
                                              [field118 |-> "",
                                                field119 |-> { 1, 2 },
                                                field120 |-> 1,
                                                field121 |->
                                                  [
                                                    terminalArg359 \in
                                                      { "value1_OF_MODEL",
                                                        "value2_OF_MODEL" } |->
                                                      FALSE
                                                  ]],
                                            field124 |-> 1,
                                            field125 |-> { TRUE, FALSE }],
                                          [
                                            [field122 |-> 1,
                                              field123 |->
                                                [field118 |-> var1,
                                                  field119 |-> { 1, 2 },
                                                  field120 |-> 1,
                                                  field121 |->
                                                    [
                                                      terminalArg360 \in
                                                        { "value1_OF_MODEL",
                                                          "value2_OF_MODEL" } |->
                                                        FALSE
                                                    ]],
                                              field124 |-> 1,
                                              field125 |-> { TRUE, FALSE }] EXCEPT
                                              !["field125"] = { TRUE, FALSE }
                                          ] }:
                                        1 % 1 \in <<{1}, {2}, {3}>>[1]
                                    }:
                                      <<TRUE, FALSE>>[
                                        (CASE FALSE -> [field131 |-> 1]
                                          [] FALSE -> [field131 |-> 1]
                                          [] FALSE -> [field131 |-> 1]
                                          [] OTHER -> [field131 |-> 1])[
                                          "field131"
                                        ]
                                      ])[
                                      "field124"
                                    ], (Cardinality((IF CHOOSE bound361 \in { (label362 ::
                                        FALSE),
                                      (\A q363 \in { "value1_OF_MODEL",
                                        "value2_OF_MODEL" }:
                                        FALSE) }:
                                      FALSE => parameter344[1]
                                    THEN UNION (CASE \A q364 \in { TRUE, FALSE }:
                                        q364
                                        -> UNION ({ {{1}}, {{2}}, {{3}} })
                                      [] FALSE -> { {1}, {1}, {1}, {1}, {1} }
                                      [] OTHER -> { {1}, {1}, {1}, {1}, {1} })
                                    ELSE {}))))
                                  IN
                                  LET (*
                                    @type: ((Int, (Str -> Set(Bool)), Seq({ field132: Bool, field133: Set(Str) })) => MODEL);
                                  *)
                                  LocalOp368(parameter365, parameter366, parameter367) ==
                                    IF parameter365
                                      > Len((Append((Append(<<
                                        {[
                                          indexedArg369 \in
                                            {[ indexedArg370 \in {1} |-> "1" ]} |->
                                            "1"
                                        ]}, {[
                                          indexedArg371 \in
                                            {[ indexedArg372 \in {2} |-> "2" ]} |->
                                            "2"
                                        ]}, {[
                                          indexedArg373 \in
                                            {[ indexedArg374 \in {3} |-> "3" ]} |->
                                            "3"
                                        ]}
                                      >>, { [
                                          indexedArg375 \in
                                            {[ indexedArg376 \in {1} |-> "1" ]} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg377 \in
                                            {[ indexedArg378 \in {2} |-> "2" ]} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg379 \in
                                            {[ indexedArg380 \in {3} |-> "3" ]} |->
                                            "3"
                                        ] })), ({ [
                                          indexedArg381 \in
                                            {[ indexedArg382 \in {1} |-> "1" ]} |->
                                            "1"
                                        ],
                                        [
                                          indexedArg383 \in
                                            {[ indexedArg384 \in {2} |-> "2" ]} |->
                                            "2"
                                        ],
                                        [
                                          indexedArg385 \in
                                            {[ indexedArg386 \in {3} |-> "3" ]} |->
                                            "3"
                                        ] }
                                        \ { [
                                            indexedArg387 \in
                                              {[ indexedArg388 \in {1} |-> "1" ]} |->
                                              "1"
                                          ],
                                          [
                                            indexedArg389 \in
                                              {[ indexedArg390 \in {2} |-> "2" ]} |->
                                              "2"
                                          ],
                                          [
                                            indexedArg391 \in
                                              {[ indexedArg392 \in {3} |-> "3" ]} |->
                                              "3"
                                          ] }))
                                        \o Tail((label393 ::
                                          <<
                                            {[
                                              indexedArg394 \in
                                                {[
                                                  indexedArg395 \in {1} |->
                                                    "1"
                                                ]} |->
                                                "1"
                                            ]}, {[
                                              indexedArg396 \in
                                                {[
                                                  indexedArg397 \in {2} |->
                                                    "2"
                                                ]} |->
                                                "2"
                                            ]}, {[
                                              indexedArg398 \in
                                                {[
                                                  indexedArg399 \in {3} |->
                                                    "3"
                                                ]} |->
                                                "3"
                                            ]}
                                          >>))))
                                    THEN (LET (*
                                      @type: (() => { field134: MODEL, field135: Bool });
                                    *)
                                    LocalOp400 ==
                                      CHOOSE bound401 \in { (label402 ::
                                          [field134 |-> "default_OF_MODEL",
                                            field135 |-> FALSE]),
                                        [field134 |-> "default_OF_MODEL",
                                          field135 |-> FALSE],
                                        <<
                                          [field134 |-> "value1_OF_MODEL",
                                            field135 |-> TRUE], [field134 |->
                                              "value2_OF_MODEL",
                                            field135 |-> FALSE]
                                        >>[
                                          1
                                        ] }:
                                        (CHOOSE bound403 \in { 1, 2, 3 }: FALSE)
                                          <= Head(<<1, 2, 3>>)
                                    IN
                                    LET (*
                                      @type: (() => { field134: MODEL, field135: Bool });
                                    *)
                                    LocalOp404 ==
                                      IF { {[field136 |-> "value1_OF_MODEL"]},
                                        {[field136 |-> "value1_OF_MODEL"]},
                                        {[field136 |-> "value1_OF_MODEL"]},
                                        {[field136 |-> "value1_OF_MODEL"]},
                                        {[field136 |-> "value1_OF_MODEL"]},
                                        {[field136 |-> "value1_OF_MODEL"]},
                                        {[field136 |-> "value1_OF_MODEL"]} }
                                        \subseteq { { [field136 |->
                                                "value1_OF_MODEL"],
                                            [field136 |-> "value2_OF_MODEL"] },
                                          { [field136 |-> "value1_OF_MODEL"],
                                            [field136 |-> "value2_OF_MODEL"] },
                                          { [field136 |-> "value1_OF_MODEL"],
                                            [field136 |-> "value2_OF_MODEL"] } }
                                      THEN CHOOSE bound405 \in { [field134 |->
                                            "value1_OF_MODEL",
                                          field135 |-> TRUE],
                                        [field134 |-> "value2_OF_MODEL",
                                          field135 |-> FALSE] }
                                        \union { [field134 |-> "value1_OF_MODEL",
                                            field135 |-> TRUE],
                                          [field134 |-> "value2_OF_MODEL",
                                            field135 |-> FALSE] }:
                                        Head(<<TRUE, FALSE>>)
                                      ELSE LocalOp400
                                    IN
                                    <<>>[
                                      (LocalOp345(<<TRUE, FALSE>>))[
                                        (-parameter365)
                                      ]
                                    ])[
                                      "field134"
                                    ]
                                    ELSE Head([
                                      terminalArg406 \in { {"1"}, {"2"}, {"3"} } |->
                                        <<
                                          "default_OF_MODEL", <<
                                            <<"value1_OF_MODEL">>, <<
                                              "value2_OF_MODEL"
                                            >>
                                          >>, <<{"1"}, {"2"}>>, "default_OF_MODEL"
                                        >>
                                    ][
                                      <<{"1"}, {"2"}, {"3"}>>[1]
                                    ][
                                      2
                                    ][
                                      (Head([
                                        (<<1, 2, 3>> \o <<1, 2, 3>>) EXCEPT
                                          ![LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp407 == FALSE
                                          IN
                                          LET (*
                                            @type: ((Set(Bool)) => Int);
                                          *)
                                          LocalOp409(parameter408) ==
                                            parameter365
                                          IN
                                          LET (*
                                            @type: ((MODEL, Int, Seq(Bool)) => { field137: Int, field138: Seq(Str) });
                                          *)
                                          LocalOp413(parameter410, parameter411,
                                          parameter412) ==
                                            [field137 |-> parameter411,
                                              field138 |-> <<"1", "2", "3">>]
                                          IN
                                          LET (*
                                            @type: (((<<MODEL>> -> Int), Str, ((<<(Str -> Bool), <<Int>>>>) => Set((Int -> Str)))) => Int);
                                          *)
                                          LocalOp417(parameter414, parameter415,
                                          parameter416(_)) ==
                                            parameter365
                                          IN
                                          LET (*
                                            @type: (() => Bool);
                                          *)
                                          LocalOp418 == FALSE
                                          IN
                                          1] =
                                            parameter365
                                      ]))
                                    ])
                                  IN
                                  LET (*
                                    @type: ((Bool) => <<MODEL, <<(Int -> <<Str, Int, Int>>), Str, Str, Bool>>>>);
                                  *)
                                  LocalOp420(parameter419) ==
                                    [
                                      (Head((Append(<<
                                        (label421 ::
                                          <<
                                            "default_OF_MODEL", <<
                                              [
                                                terminalArg422 \in {1} |->
                                                  <<"", 1, 1>>
                                              ], var1, "", FALSE
                                            >>
                                          >>), [
                                          (label423 ::
                                            <<
                                              "default_OF_MODEL", <<
                                                [
                                                  terminalArg424 \in {1} |->
                                                    <<var1, 1, 1>>
                                                ], "", var1, parameter419
                                              >>
                                            >>) EXCEPT
                                            ![1] = "default_OF_MODEL"
                                        ], <<
                                          "default_OF_MODEL", <<
                                            [
                                              terminalArg425 \in {1} |->
                                                <<"", 1, 1>>
                                            ], var1, "", FALSE
                                          >>
                                        >>, <<
                                          "default_OF_MODEL", <<
                                            [
                                              terminalArg426 \in {1} |->
                                                <<var1, 1, 1>>
                                            ], "", var1, parameter419
                                          >>
                                        >>, <<
                                          "default_OF_MODEL", <<
                                            [
                                              terminalArg427 \in {1} |->
                                                <<"", 1, 1>>
                                            ], var1, "", FALSE
                                          >>
                                        >>
                                      >>, <<
                                        "default_OF_MODEL", <<
                                          [
                                            terminalArg428 \in { 1, 2, 3 } |->
                                              <<var1, 1, 1>>
                                          ], "", var1, parameter419
                                        >>
                                      >>)))) EXCEPT
                                        ![2] =
                                          <<
                                            [
                                              terminalArg429 \in { 1, 2, 3 } |->
                                                <<"", 1, 1>>
                                            ], var1, "", FALSE
                                          >>
                                    ]
                                  IN
                                  <<
                                    "default_OF_MODEL", <<
                                      [
                                        terminalArg430 \in { 1, 2, 3 } |->
                                          <<var1, 1, 1>>
                                      ], "", var1, FALSE
                                    >>
                                  >>)[
                                    2
                                  ][
                                    4
                                  ]
                                  THEN [
                                    terminalArg431 \in { {"1"}, {"2"}, {"3"} } |->
                                      { <<"value1_OF_MODEL">>,
                                        <<"value2_OF_MODEL">> }
                                  ]
                                  ELSE [
                                    terminalArg432 \in { {"1"}, {"2"}, {"3"} } |->
                                      { <<"value1_OF_MODEL">>,
                                        <<"value2_OF_MODEL">> }
                                  ]),
                                  [
                                    terminalArg433 \in { {"1"}, {"2"}, {"3"} } |->
                                      { <<"value1_OF_MODEL">>,
                                        <<"value2_OF_MODEL">> }
                                  ],
                                  [
                                    terminalArg434 \in { {"1"}, {"2"}, {"3"} } |->
                                      { <<"value1_OF_MODEL">>,
                                        <<"value2_OF_MODEL">> }
                                  ],
                                  [
                                    terminalArg435 \in { {"1"}, {"2"}, {"3"} } |->
                                      { <<"value1_OF_MODEL">>,
                                        <<"value2_OF_MODEL">> }
                                  ] } |->
                                { <<1>>, <<2>>, <<3>> }
                            ])
                      }:
                        FALSE
                    IN
                    LET (*
                      @type: ((Set(Int), (Int -> Bool), Set(Str), Set(MODEL)) => Bool);
                    *)
                    LocalOp440(parameter436, parameter437, parameter438, parameter439) ==
                      FALSE
                    IN
                    FALSE
                      -> [field111 |->
                          <<
                            [field110 |->
                                [
                                  indexedArg441 \in {"value1_OF_MODEL"} |->
                                    <<1>>
                                ]], [field110 |->
                                [
                                  indexedArg442 \in {"value2_OF_MODEL"} |->
                                    <<2>>
                                ]], [field110 |->
                                [
                                  indexedArg443 \in {"value3_OF_MODEL"} |->
                                    <<3>>
                                ]]
                          >>]
                    [] OTHER
                      -> [field111 |->
                          <<
                            [field110 |->
                                [
                                  indexedArg444 \in {"value1_OF_MODEL"} |->
                                    <<1>>
                                ]], [field110 |->
                                [
                                  indexedArg445 \in {"value2_OF_MODEL"} |->
                                    <<2>>
                                ]], [field110 |->
                                [
                                  indexedArg446 \in {"value3_OF_MODEL"} |->
                                    <<3>>
                                ]]
                          >>]))}:
                  FALSE)[
                  "field111"
                ]))[
                  "field110"
                ][
                  "default_OF_MODEL"
                ]
              ], <<
                <<"1", "2", "3">>, "", 1, <<1, 2, 3>>, [field105 |-> var1,
                  field106 |-> 1,
                  field107 |-> 1], FALSE, FALSE, [field108 |-> 1,
                  field109 |-> ""]
              >>
            >>,
            <<
              FALSE, <<
                <<"1", "2", "3">>, var1, 1, <<1, 2, 3>>, [field105 |-> "",
                  field106 |-> 1,
                  field107 |-> 1], FALSE, FALSE, [field108 |-> 1,
                  field109 |-> var1]
              >>
            >> })
            -> 1
          [] FALSE -> 1
          [] FALSE -> 1
          [] OTHER -> 1)
          + 1
          >= 1
        THEN var1' \in { "1", "2", "3" } /\ UNCHANGED var0
        ELSE var1' \in { "1", "2", "3" } /\ UNCHANGED var0)
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  (IF ~Head((Append((label94 ::
    ([
      (LET (*
        @type: ((MODEL) => (Bool -> { field23: Seq(Bool) }));
      *)
      LocalOp96(parameter95) ==
        [
          (IF var1 = var1
          THEN Head((Append((CASE ~IsFiniteSet({ (Head(<<>>)),
              (LET (*
                @type: (() => ((Bool -> Set(Str)) -> Seq(<<MODEL>>)));
              *)
              LocalOp97 ==
                [
                  [
                    terminalArg151 \in
                      { [ indexedArg152 \in {TRUE} |-> {"1"} ],
                        [ indexedArg153 \in {FALSE} |-> {"2"} ],
                        [ indexedArg154 \in {TRUE} |-> {"3"} ] } |->
                      <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
                  ] EXCEPT
                    ![[
                      terminalArg98 \in { TRUE, FALSE } |->
                        { "1", "2", "3" }
                    ]] =
                      CASE 4
                            < (IF FALSE
                            THEN [field31 |-> <<step, 1>>]["field31"]
                            ELSE [
                              terminalArg99 \in { {<<TRUE>>}, {<<FALSE>>} } |->
                                <<step, 1>>
                            ][
                              { <<TRUE>>, <<FALSE>> }
                            ])[
                              1
                            ]
                          \/ (LET (*
                            @type: (() => <<Bool, Set(MODEL), Set(MODEL), Str, { field32: Str }>>);
                          *)
                          LocalOp100 ==
                            Head((SubSeq((IF FALSE
                            THEN <<
                              <<
                                TRUE, {"value1_OF_MODEL"}, {"value1_OF_MODEL"}, "1",
                                [field32 |-> "1"]
                              >>, <<
                                FALSE, {"value2_OF_MODEL"}, {"value2_OF_MODEL"},
                                "2", [field32 |-> "2"]
                              >>, <<
                                TRUE, {"value3_OF_MODEL"}, {"value3_OF_MODEL"}, "3",
                                [field32 |-> "3"]
                              >>
                            >>
                            ELSE <<
                              <<
                                TRUE, {"value1_OF_MODEL"}, {"value1_OF_MODEL"}, "1",
                                [field32 |-> "1"]
                              >>, <<
                                FALSE, {"value2_OF_MODEL"}, {"value2_OF_MODEL"},
                                "2", [field32 |-> "2"]
                              >>, <<
                                TRUE, {"value3_OF_MODEL"}, {"value3_OF_MODEL"}, "3",
                                [field32 |-> "3"]
                              >>
                            >>), step, (step - 1))))
                          IN
                          LET (*
                            @type: (() => Str);
                          *)
                          LocalOp101 ==
                            (CHOOSE bound102 \in { [
                                terminalArg103 \in
                                  { [
                                      indexedArg104 \in {"value1_OF_MODEL"} |->
                                        1
                                    ],
                                    [
                                      indexedArg105 \in {"value2_OF_MODEL"} |->
                                        2
                                    ],
                                    [
                                      indexedArg106 \in {"value3_OF_MODEL"} |->
                                        3
                                    ] } |->
                                  var1
                              ],
                              [
                                terminalArg107 \in
                                  { [
                                      indexedArg108 \in {"value1_OF_MODEL"} |->
                                        1
                                    ],
                                    [
                                      indexedArg109 \in {"value2_OF_MODEL"} |->
                                        2
                                    ],
                                    [
                                      indexedArg110 \in {"value3_OF_MODEL"} |->
                                        3
                                    ] } |->
                                  ""
                              ],
                              [
                                terminalArg111 \in
                                  { [
                                      indexedArg112 \in {"value1_OF_MODEL"} |->
                                        1
                                    ],
                                    [
                                      indexedArg113 \in {"value2_OF_MODEL"} |->
                                        2
                                    ],
                                    [
                                      indexedArg114 \in {"value3_OF_MODEL"} |->
                                        3
                                    ] } |->
                                  var1
                              ] }:
                              "default_OF_MODEL"
                                \notin { "value1_OF_MODEL", "value2_OF_MODEL" })[
                              (CASE <<
                                  FALSE, { "value1_OF_MODEL", "value2_OF_MODEL" },
                                  { "value1_OF_MODEL", "value2_OF_MODEL" }, "", [field32 |->
                                      var1]
                                >>[
                                  1
                                ]
                                  -> <<
                                    [
                                      indexedArg115 \in {"value1_OF_MODEL"} |->
                                        1
                                    ], [
                                      indexedArg116 \in {"value2_OF_MODEL"} |->
                                        2
                                    ], [
                                      indexedArg117 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]
                                  >>[
                                    step
                                  ]
                                [] TRUE
                                  -> [
                                    [
                                      terminalArg118 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        1
                                    ] EXCEPT
                                      ![parameter95] = step
                                  ]
                                [] <<TRUE, FALSE>>[1]
                                  -> Head(<<
                                    [
                                      indexedArg119 \in {"value1_OF_MODEL"} |->
                                        1
                                    ], [
                                      indexedArg120 \in {"value2_OF_MODEL"} |->
                                        2
                                    ], [
                                      indexedArg121 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]
                                  >>)
                                [] FALSE = FALSE
                                  -> Head(<<
                                    [
                                      indexedArg122 \in {"value1_OF_MODEL"} |->
                                        1
                                    ], [
                                      indexedArg123 \in {"value2_OF_MODEL"} |->
                                        2
                                    ], [
                                      indexedArg124 \in {"value3_OF_MODEL"} |->
                                        3
                                    ]
                                  >>)
                                [] FALSE
                                  -> IF FALSE
                                  THEN [
                                    terminalArg125 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      step
                                  ]
                                  ELSE [
                                    terminalArg126 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      1
                                  ])
                            ]
                          IN
                          TRUE)
                          \/ (Head((Head(<<
                              <<<<"value1_OF_MODEL", "value1_OF_MODEL">>>>, <<
                                <<"value2_OF_MODEL", "value2_OF_MODEL">>
                              >>
                            >>)))
                              \notin {
                                (CHOOSE bound130 \in { <<
                                    "value1_OF_MODEL", "value1_OF_MODEL"
                                  >>,
                                  <<"value2_OF_MODEL", "value2_OF_MODEL">> }:
                                  mapped127):
                                  mapped127 \in
                                    { filtered129 \in { TRUE, FALSE }: FALSE },
                                  mapped128 \in {"default_OF_MODEL"}
                              }
                            /\ IsFiniteSet((CASE Head(<<TRUE, FALSE>>)
                                -> CASE FALSE
                                    -> { [field33 |->
                                          [
                                            indexedArg131 \in
                                              {[
                                                indexedArg132 \in {TRUE} |->
                                                  TRUE
                                              ]} |->
                                              [field34 |-> TRUE]
                                          ]],
                                      [field33 |->
                                          [
                                            indexedArg133 \in
                                              {[
                                                indexedArg134 \in {FALSE} |->
                                                  FALSE
                                              ]} |->
                                              [field34 |-> FALSE]
                                          ]] }
                                  [] OTHER
                                    -> { [field33 |->
                                          [
                                            indexedArg135 \in
                                              {[
                                                indexedArg136 \in {TRUE} |->
                                                  TRUE
                                              ]} |->
                                              [field34 |-> TRUE]
                                          ]],
                                      [field33 |->
                                          [
                                            indexedArg137 \in
                                              {[
                                                indexedArg138 \in {FALSE} |->
                                                  FALSE
                                              ]} |->
                                              [field34 |-> FALSE]
                                          ]] }))
                            /\ <<
                              [field36 |-> <<TRUE, FALSE>>,
                                field37 |-> [field35 |-> ""],
                                field38 |->
                                  [
                                    terminalArg139 \in { {TRUE}, {FALSE} } |->
                                      <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                  ],
                                field39 |-> parameter95,
                                field40 |-> step,
                                field41 |->
                                  [
                                    terminalArg140 \in { TRUE, FALSE } |->
                                      { 1, 2, 3 }
                                  ],
                                field42 |-> "default_OF_MODEL"], [field43 |->
                                  <<"1", "2", "3">>,
                                field44 |-> [field45 |-> parameter95],
                                field46 |-> <<"1", "2", "3">>]
                            >>[
                              1
                            ][
                              "field36"
                            ][
                              <<1>>[1]
                            ]
                            /\ (\A q141 \in Nat:
                              IsFiniteSet({ var1, "", var1, "", var1, "", var1 })))
                          \/ [
                            <<step, 1, step>> EXCEPT
                              ![1 \div step] = IF FALSE THEN 1 ELSE step
                          ][
                            (Head((Append(<<1, 2, 3>>, 1))))
                          ]
                            \notin {step}
                          -> Tail([
                            [
                              terminalArg142 \in
                                { <<<<<<TRUE, 1>>>>>>,
                                  <<<<<<FALSE, 2>>>>>>,
                                  <<<<<<TRUE, 3>>>>>> } |->
                                [
                                  terminalArg143 \in
                                    { <<
                                        <<
                                          "value1_OF_MODEL", 1, "value1_OF_MODEL"
                                        >>
                                      >>,
                                      <<
                                        <<
                                          "value2_OF_MODEL", 2, "value2_OF_MODEL"
                                        >>
                                      >>,
                                      <<
                                        <<
                                          "value3_OF_MODEL", 3, "value3_OF_MODEL"
                                        >>
                                      >> } |->
                                    [field47 |-> <<<<"value1_OF_MODEL">>>>]
                                ]
                            ][
                              <<<<<<TRUE, 1>>, <<FALSE, 2>>, <<TRUE, 3>>>>>>
                            ][
                              [
                                terminalArg144 \in
                                  { <<<<"1", TRUE, "1", 1>>>>,
                                    <<<<"2", FALSE, "2", 2>>>>,
                                    <<<<"3", TRUE, "3", 3>>>> } |->
                                  <<<<"default_OF_MODEL", 1, parameter95>>>>
                              ][
                                <<
                                  <<"1", TRUE, "1", 1>>, <<"2", FALSE, "2", 2>>,
                                  <<"3", TRUE, "3", 3>>
                                >>
                              ]
                            ] EXCEPT
                              !["field47"] =
                                [
                                  [field48 |-> "",
                                    field49 |->
                                      <<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>][
                                    "field49"
                                  ] EXCEPT
                                    ![<<1, 2, 3>>[step]] =
                                      Head(<<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>)
                                ]
                          ][
                            "field47"
                          ])
                        [] (IF ~({ [field50 |->
                              [field51 |->
                                  [ terminalArg145 \in { TRUE, FALSE } |-> 1 ]]],
                          [field50 |->
                              [field51 |->
                                  [
                                    terminalArg146 \in { TRUE, FALSE } |->
                                      step
                                  ]]],
                          [field50 |->
                              [field51 |->
                                  [ terminalArg147 \in { TRUE, FALSE } |-> 1 ]]]
                        }
                          \subseteq <<
                            {[field50 |->
                                [field51 |-> [ indexedArg148 \in {TRUE} |-> 1 ]]]},
                            {[field50 |->
                                [field51 |-> [ indexedArg149 \in {FALSE} |-> 2 ]]]},
                            {[field50 |->
                                [field51 |-> [ indexedArg150 \in {TRUE} |-> 3 ]]]}
                          >>[
                            step
                          ])
                        THEN step + -step
                        ELSE Len(<<
                          [{ <<1>>, <<2>>, <<3>> }
                            -> { [field52 |-> "value1_OF_MODEL"],
                              [field52 |-> "value2_OF_MODEL"] }]
                        >>))
                          <= <<(-(1 \div step))>>[1]
                          -> (CASE <<TRUE, FALSE>>[1]
                              -> <<
                                [field53 |-> <<"default_OF_MODEL">>,
                                  field54 |->
                                    <<
                                      <<<<"value1_OF_MODEL">>>>, <<
                                        <<"value2_OF_MODEL">>
                                      >>
                                    >>], <<<<FALSE>>>>
                              >>)[
                            1
                          ][
                            "field54"
                          ][
                            (Head(<<1, 2, 3>>))
                          ]
                ]
              IN
              [
                terminalArg155 \in
                  { [ indexedArg156 \in {TRUE} |-> {"1"} ],
                    [ indexedArg157 \in {FALSE} |-> {"2"} ],
                    [ indexedArg158 \in {TRUE} |-> {"3"} ] } |->
                  <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
              ]),
              [
                terminalArg159 \in
                  { [ indexedArg160 \in {TRUE} |-> {"1"} ],
                    [ indexedArg161 \in {FALSE} |-> {"2"} ],
                    [ indexedArg162 \in {TRUE} |-> {"3"} ] } |->
                  <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
              ],
              [
                terminalArg163 \in
                  { [ indexedArg164 \in {TRUE} |-> {"1"} ],
                    [ indexedArg165 \in {FALSE} |-> {"2"} ],
                    [ indexedArg166 \in {TRUE} |-> {"3"} ] } |->
                  <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
              ],
              [
                terminalArg167 \in
                  { [ indexedArg168 \in {TRUE} |-> {"1"} ],
                    [ indexedArg169 \in {FALSE} |-> {"2"} ],
                    [ indexedArg170 \in {TRUE} |-> {"3"} ] } |->
                  <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
              ],
              [
                terminalArg171 \in
                  { [ indexedArg172 \in {TRUE} |-> {"1"} ],
                    [ indexedArg173 \in {FALSE} |-> {"2"} ],
                    [ indexedArg174 \in {TRUE} |-> {"3"} ] } |->
                  <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
              ],
              [
                terminalArg175 \in
                  { [ indexedArg176 \in {TRUE} |-> {"1"} ],
                    [ indexedArg177 \in {FALSE} |-> {"2"} ],
                    [ indexedArg178 \in {TRUE} |-> {"3"} ] } |->
                  <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>
              ] })
              -> [field30 |->
                  [field28 |-> <<<<var1, step, 1, FALSE>>>>,
                    field29 |->
                      <<
                        [field24 |-> TRUE,
                          field25 |->
                            [
                              indexedArg179 \in {"value1_OF_MODEL"} |->
                                {"value1_OF_MODEL"}
                            ],
                          field26 |->
                            [
                              indexedArg180 \in {1} |->
                                [ indexedArg181 \in {TRUE} |-> 1 ]
                            ],
                          field27 |->
                            [
                              indexedArg182 \in {TRUE} |->
                                [field23 |-> <<TRUE>>]
                            ]], [field24 |-> FALSE,
                          field25 |->
                            [
                              indexedArg183 \in {"value2_OF_MODEL"} |->
                                {"value2_OF_MODEL"}
                            ],
                          field26 |->
                            [
                              indexedArg184 \in {2} |->
                                [ indexedArg185 \in {FALSE} |-> 2 ]
                            ],
                          field27 |->
                            [
                              indexedArg186 \in {FALSE} |->
                                [field23 |-> <<FALSE>>]
                            ]], [field24 |-> TRUE,
                          field25 |->
                            [
                              indexedArg187 \in {"value3_OF_MODEL"} |->
                                {"value3_OF_MODEL"}
                            ],
                          field26 |->
                            [
                              indexedArg188 \in {3} |->
                                [ indexedArg189 \in {TRUE} |-> 3 ]
                            ],
                          field27 |->
                            [
                              indexedArg190 \in {TRUE} |->
                                [field23 |-> <<TRUE>>]
                            ]]
                      >>]])[
            "field30"
          ][
            "field29"
          ], [field24 |-> FALSE,
            field25 |->
              [
                terminalArg191 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  { "value1_OF_MODEL", "value2_OF_MODEL" }
              ],
            field26 |->
              [
                terminalArg192 \in { 1, 2, 3 } |->
                  [ terminalArg193 \in { TRUE, FALSE } |-> step ]
              ],
            field27 |->
              [
                terminalArg194 \in { TRUE, FALSE } |->
                  [field23 |-> <<TRUE, FALSE>>]
              ]])
            \o <<
              [field24 |-> TRUE,
                field25 |->
                  [
                    indexedArg195 \in {"value1_OF_MODEL"} |->
                      {"value1_OF_MODEL"}
                  ],
                field26 |->
                  [
                    indexedArg196 \in {1} |->
                      [ indexedArg197 \in {TRUE} |-> 1 ]
                  ],
                field27 |->
                  [ indexedArg198 \in {TRUE} |-> [field23 |-> <<TRUE>>] ]], [field24 |->
                  FALSE,
                field25 |->
                  [
                    indexedArg199 \in {"value2_OF_MODEL"} |->
                      {"value2_OF_MODEL"}
                  ],
                field26 |->
                  [
                    indexedArg200 \in {2} |->
                      [ indexedArg201 \in {FALSE} |-> 2 ]
                  ],
                field27 |->
                  [ indexedArg202 \in {FALSE} |-> [field23 |-> <<FALSE>>] ]], [field24 |->
                  TRUE,
                field25 |->
                  [
                    indexedArg203 \in {"value3_OF_MODEL"} |->
                      {"value3_OF_MODEL"}
                  ],
                field26 |->
                  [
                    indexedArg204 \in {3} |->
                      [ indexedArg205 \in {TRUE} |-> 3 ]
                  ],
                field27 |->
                  [ indexedArg206 \in {TRUE} |-> [field23 |-> <<TRUE>>] ]]
            >>))
          ELSE [field24 |-> FALSE,
            field25 |->
              [
                terminalArg207 \in { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                  { "value1_OF_MODEL", "value2_OF_MODEL" }
              ],
            field26 |->
              [
                terminalArg208 \in { 1, 2, 3 } |->
                  [ terminalArg209 \in { TRUE, FALSE } |-> 1 ]
              ],
            field27 |->
              [
                terminalArg210 \in { TRUE, FALSE } |->
                  [field23 |-> <<TRUE, FALSE>>]
              ]])[
            "field27"
          ] EXCEPT
            ![FALSE] = [field23 |-> <<TRUE, FALSE>>]
        ]
      IN
      [ terminalArg211 \in { TRUE, FALSE } |-> [field23 |-> <<TRUE, FALSE>>] ]) EXCEPT
        ![FALSE] = [field23 |-> <<TRUE, FALSE>>]
    ][
      FALSE
    ][
      "field23"
    ]
      \o <<TRUE, FALSE>>)), FALSE)
    \o <<TRUE, FALSE>>))
  THEN [ terminalArg212 \in { {1}, {2}, {3} } |-> FALSE ]
  ELSE [ terminalArg213 \in { {1}, {2}, {3} } |-> FALSE ])[
    { 1, 2, 3 }
  ]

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
