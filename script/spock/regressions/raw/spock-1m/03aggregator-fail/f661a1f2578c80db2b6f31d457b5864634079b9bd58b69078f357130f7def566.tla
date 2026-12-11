------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Seq(Bool);
  *)
  var0

VARIABLE
  (*
    @type: { field0: { field1: { field2: Int, field3: Bool } } };
  *)
  var1

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((MODEL, Seq(Seq(<<Int, MODEL>>))) => Bool);
*)
Op4(parameter2, parameter3) == FALSE

(*
  @type: ((Bool, Seq({ field56: (Bool -> Int), field57: MODEL, field58: MODEL, field59: Int })) => Bool);
*)
Act203(actionArg201, actionArg202) ==
  IF (IF CHOOSE bound204 \in label205 ::
    (IF (CASE actionArg201
        -> (CHOOSE bound206 \in { [
            indexedArg207 \in {<<1>>} |->
              [field61 |-> [field60 |-> TRUE]]
          ],
          [ indexedArg208 \in {<<2>>} |-> [field61 |-> [field60 |-> FALSE]] ],
          [ indexedArg209 \in {<<3>>} |-> [field61 |-> [field60 |-> TRUE]] ] }:
          IsFiniteSet({(CASE actionArg201
              -> (CASE CASE Head([
                    var0 EXCEPT
                      ![label210(bound206) ::
                        ((LET (*
                          @type: (() => <<Str, Int, Int, { field62: <<Int>> }>>);
                        *)
                        LocalOp211 ==
                          (CHOOSE bound212 \in (Append([field63 |-> 1,
                            field64 |-> FALSE,
                            field65 |->
                              <<
                                <<{<<<<"1", 1, 1, [field62 |-> <<1>>]>>>>}>>, <<
                                  {<<<<"2", 2, 2, [field62 |-> <<2>>]>>>>}
                                >>, <<{<<<<"3", 3, 3, [field62 |-> <<3>>]>>>>}>>
                              >>][
                            "field65"
                          ], (Append(<<
                            {<<<<"1", 1, 1, [field62 |-> <<1>>]>>>>}, {<<
                              <<"2", 2, 2, [field62 |-> <<2>>]>>
                            >>}, {<<<<"3", 3, 3, [field62 |-> <<3>>]>>>>}
                          >>, { <<<<"1", 1, 1, [field62 |-> <<1>>]>>>>,
                            <<<<"2", 2, 2, [field62 |-> <<2>>]>>>>,
                            <<<<"3", 3, 3, [field62 |-> <<3>>]>>>> }))))[
                            (LET (*
                              @type: ((Int, ((Str) => Seq((Str -> Int))), Int) => Bool);
                            *)
                            LocalOp216(parameter213, parameter214(_), parameter215) ==
                              [
                                terminalArg217 \in
                                  { [field66 |-> TRUE,
                                      field67 |->
                                        <<[ indexedArg218 \in {1} |-> TRUE ]>>],
                                    [field66 |-> FALSE,
                                      field67 |->
                                        <<[ indexedArg219 \in {2} |-> FALSE ]>>],
                                    [field66 |-> TRUE,
                                      field67 |->
                                        <<[ indexedArg220 \in {3} |-> TRUE ]>>] } |->
                                  actionArg201
                              ][
                                [field66 |-> FALSE,
                                  field67 |->
                                    <<
                                      [ indexedArg221 \in {1} |-> TRUE ], [
                                        indexedArg222 \in {2} |->
                                          FALSE
                                      ], [ indexedArg223 \in {3} |-> TRUE ]
                                    >>]
                              ]
                            IN
                            label224 :: 1)
                          ][
                            (Head((CHOOSE bound225 \in { <<1, 2, 3>>,
                              <<1, 2, 3>>,
                              <<1, 2, 3>>,
                              <<1, 2, 3>>,
                              <<1, 2, 3>>,
                              <<1, 2, 3>>,
                              <<1, 2, 3>> }:
                              1 >= 1)))
                          ]:
                            IF (label226(bound212) ::
                              <<
                                [
                                  indexedArg227 \in
                                    {[
                                      indexedArg228 \in {<<<<"1">>>>} |->
                                        "value1_OF_MODEL"
                                    ]} |->
                                    TRUE
                                ], [
                                  indexedArg229 \in
                                    {[
                                      indexedArg230 \in {<<<<"2">>>>} |->
                                        "value2_OF_MODEL"
                                    ]} |->
                                    FALSE
                                ], [
                                  indexedArg231 \in
                                    {[
                                      indexedArg232 \in {<<<<"3">>>>} |->
                                        "value3_OF_MODEL"
                                    ]} |->
                                    TRUE
                                ]
                              >>[
                                1
                              ])[
                              [
                                terminalArg233 \in
                                  { <<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>> } |->
                                  "default_OF_MODEL"
                              ]
                            ]
                            THEN Head(var0)
                            ELSE {}
                              \subseteq (CASE actionArg201
                                  -> {[
                                    terminalArg234 \in { <<1>>, <<2>>, <<3>> } |->
                                      1
                                  ]}
                                [] var0[1]
                                  -> <<
                                    "", { [ indexedArg235 \in {<<1>>} |-> 1 ],
                                      [ indexedArg236 \in {<<2>>} |-> 2 ],
                                      [ indexedArg237 \in {<<3>>} |-> 3 ] }
                                  >>[
                                    2
                                  ]
                                [] actionArg201 <=> FALSE
                                  -> { [
                                      terminalArg238 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg239 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg240 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg241 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ] }
                                [] OTHER
                                  -> { [
                                      terminalArg242 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg243 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg244 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg245 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg246 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg247 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ],
                                    [
                                      terminalArg248 \in { <<1>>, <<2>>, <<3>> } |->
                                        1
                                    ] }))[
                            1
                          ]
                        IN
                        IF Op4((Head(<<
                          [
                            terminalArg249 \in
                              { [field68 |->
                                    [
                                      indexedArg250 \in
                                        {[ indexedArg251 \in {"1"} |-> TRUE ]} |->
                                        [
                                          indexedArg252 \in {"value1_OF_MODEL"} |->
                                            "1"
                                        ]
                                    ]],
                                [field68 |->
                                    [
                                      indexedArg253 \in
                                        {[ indexedArg254 \in {"2"} |-> FALSE ]} |->
                                        [
                                          indexedArg255 \in {"value2_OF_MODEL"} |->
                                            "2"
                                        ]
                                    ]],
                                [field68 |->
                                    [
                                      indexedArg256 \in
                                        {[ indexedArg257 \in {"3"} |-> TRUE ]} |->
                                        [
                                          indexedArg258 \in {"value3_OF_MODEL"} |->
                                            "3"
                                        ]
                                    ]] } |->
                              "default_OF_MODEL"
                          ][
                            [field68 |->
                                [
                                  terminalArg259 \in
                                    { [ indexedArg260 \in {"1"} |-> TRUE ],
                                      [ indexedArg261 \in {"2"} |-> FALSE ],
                                      [ indexedArg262 \in {"3"} |-> TRUE ] } |->
                                    [
                                      terminalArg263 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        ""
                                    ]
                                ]]
                          ], (IF actionArg201
                          THEN "default_OF_MODEL"
                          ELSE "default_OF_MODEL")
                        >>)), <<
                          (Tail((CASE FALSE
                              -> <<
                                <<1, "value1_OF_MODEL">>, <<
                                  2, "value2_OF_MODEL"
                                >>, <<3, "value3_OF_MODEL">>
                              >>)))
                        >>)
                          => Op4("model264_OF_MODEL", <<
                            (IF 1 <= 1
                            THEN <<<<1, "default_OF_MODEL">>>>
                            ELSE <<>>)
                          >>)
                        THEN CASE (CHOOSE bound265 \in label266 ::
                            (Head(<<
                              {[field69 |-> TRUE, field70 |-> TRUE]}, {[field69 |->
                                  FALSE,
                                field70 |-> FALSE]}
                            >>)):
                            actionArg201)[
                            "field69"
                          ]
                            -> <<<<"", 1, 1, [field62 |-> <<1>>]>>, "">>[1]
                        ELSE (IF (LET (*
                          @type: (() => Seq(<<Int>>));
                        *)
                        LocalOp267 ==
                          [
                            terminalArg268 \in { "1", "2", "3" } |->
                              <<<<1>>, <<2>>, <<3>>>>
                          ][
                            ""
                          ]
                        IN
                        LET (*
                          @type: (() => Seq(<<Int>>));
                        *)
                        LocalOp269 == <<>>
                        IN
                        CASE actionArg201 -> <<<<1>>, <<2>>, <<3>>>>
                          [] FALSE -> <<<<1>>, <<2>>, <<3>>>>
                          [] OTHER -> <<<<1>>, <<2>>, <<3>>>>)
                          \notin (label270 ::
                            ({ <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }
                              \intersect { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> }))
                        THEN IF 1 <= 1 \/ ~actionArg201
                        THEN CASE TRUE
                            -> [
                              arg271 \in
                                { [field71 |-> 1,
                                    field72 |-> [field73 |-> [field74 |-> "1"]]],
                                  [field71 |-> 2,
                                    field72 |-> [field73 |-> [field74 |-> "2"]]],
                                  [field71 |-> 3,
                                    field72 |-> [field73 |-> [field74 |-> "3"]]]
                                } |->
                                <<"", 1, 1, [field62 |-> <<1>>]>>
                            ]
                          [] { [ indexedArg272 \in {<<1>>} |-> TRUE ],
                            [ indexedArg273 \in {<<2>>} |-> FALSE ],
                            [ indexedArg274 \in {<<3>>} |-> TRUE ] }
                            = { [ indexedArg275 \in {<<1>>} |-> TRUE ],
                              [ indexedArg276 \in {<<2>>} |-> FALSE ],
                              [ indexedArg277 \in {<<3>>} |-> TRUE ] }
                            -> [
                              terminalArg278 \in
                                { [field71 |-> 1,
                                    field72 |-> [field73 |-> [field74 |-> "1"]]],
                                  [field71 |-> 2,
                                    field72 |-> [field73 |-> [field74 |-> "2"]]],
                                  [field71 |-> 3,
                                    field72 |-> [field73 |-> [field74 |-> "3"]]]
                                } |->
                                <<"", 1, 1, [field62 |-> <<1>>]>>
                            ]
                          [] OTHER
                            -> CASE FALSE
                                -> [
                                  terminalArg279 \in
                                    { [field71 |-> 1,
                                        field72 |->
                                          [field73 |-> [field74 |-> "1"]]],
                                      [field71 |-> 2,
                                        field72 |->
                                          [field73 |-> [field74 |-> "2"]]],
                                      [field71 |-> 3,
                                        field72 |->
                                          [field73 |-> [field74 |-> "3"]]] } |->
                                    <<"", 1, 1, [field62 |-> <<1>>]>>
                                ]
                              [] actionArg201
                                -> [
                                  terminalArg280 \in
                                    { [field71 |-> 1,
                                        field72 |->
                                          [field73 |-> [field74 |-> "1"]]],
                                      [field71 |-> 2,
                                        field72 |->
                                          [field73 |-> [field74 |-> "2"]]],
                                      [field71 |-> 3,
                                        field72 |->
                                          [field73 |-> [field74 |-> "3"]]] } |->
                                    <<"", 1, 1, [field62 |-> <<1>>]>>
                                ]
                              [] OTHER
                                -> [
                                  terminalArg281 \in
                                    { [field71 |-> 1,
                                        field72 |->
                                          [field73 |-> [field74 |-> "1"]]],
                                      [field71 |-> 2,
                                        field72 |->
                                          [field73 |-> [field74 |-> "2"]]],
                                      [field71 |-> 3,
                                        field72 |->
                                          [field73 |-> [field74 |-> "3"]]] } |->
                                    <<"", 1, 1, [field62 |-> <<1>>]>>
                                ]
                        ELSE [
                          terminalArg282 \in
                            { [field71 |-> 1,
                                field72 |-> [field73 |-> [field74 |-> "1"]]],
                              [field71 |-> 2,
                                field72 |-> [field73 |-> [field74 |-> "2"]]],
                              [field71 |-> 3,
                                field72 |-> [field73 |-> [field74 |-> "3"]]] } |->
                            <<"", 1, 1, [field62 |-> <<1>>]>>
                        ]
                        ELSE Head(<<
                          [
                            indexedArg283 \in
                              {[field71 |-> 1,
                                field72 |-> [field73 |-> [field74 |-> "1"]]]} |->
                              <<"1", 1, 1, [field62 |-> <<1>>]>>
                          ], [
                            indexedArg284 \in
                              {[field71 |-> 2,
                                field72 |-> [field73 |-> [field74 |-> "2"]]]} |->
                              <<"2", 2, 2, [field62 |-> <<2>>]>>
                          ], [
                            indexedArg285 \in
                              {[field71 |-> 3,
                                field72 |-> [field73 |-> [field74 |-> "3"]]]} |->
                              <<"3", 3, 3, [field62 |-> <<3>>]>>
                          ]
                        >>))[
                          [field75 |->
                              [
                                (label286 ::
                                  [field71 |-> 1,
                                    field72 |-> [field73 |-> [field74 |-> ""]]])
                                  EXCEPT
                                  !["field72"] =
                                    IF FALSE
                                    THEN [field73 |-> [field74 |-> ""]]
                                    ELSE [field73 |-> [field74 |-> ""]]
                              ]][
                            "field75"
                          ]
                        ])[
                          4
                        ][
                          "field62"
                        ][
                          1
                        ]
                          - 2147483647)] =
                        actionArg201
                  ])
                    -> (Append((label287(bound206) ::
                      (LET (*
                        @type: (() => MODEL);
                      *)
                      LocalOp288 ==
                        CHOOSE bound289 \in Head((SubSeq((CASE <<
                            actionArg201, <<{TRUE}, {FALSE}>>, { <<"1">>,
                              <<"2">>,
                              <<"3">> }
                          >>[
                            1
                          ]
                            -> (IF FALSE
                            THEN [field76 |-> { 1, 2, 3 },
                              field77 |->
                                <<
                                  <<<<"">>>>, <<
                                    {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                  >>
                                >>]
                            ELSE [field76 |-> { 1, 2, 3 },
                              field77 |->
                                <<
                                  <<<<"">>>>, <<
                                    {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                  >>
                                >>])[
                              "field77"
                            ]
                          [] actionArg201
                            -> <<
                              <<<<"">>>>, <<
                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                              >>
                            >>
                          [] FALSE
                            -> <<
                              <<<<"">>>>, <<
                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                              >>
                            >>
                          [] actionArg201
                            -> <<
                              <<<<"">>>>, <<
                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                              >>
                            >>
                          [] OTHER
                            -> <<
                              <<<<"">>>>, <<
                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                              >>
                            >>)[
                          2
                        ], 1, 1))):
                          FALSE
                      IN
                      <<TRUE, FALSE>>)), actionArg201))[
                      1
                    ]
                  -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                [] FALSE -> <<"value1_OF_MODEL", "value2_OF_MODEL">>)
                \o <<"value1_OF_MODEL", "value2_OF_MODEL">>
            [] actionArg201 -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
            [] OTHER -> <<"value1_OF_MODEL", "value2_OF_MODEL">>)}))[
          <<1>>
        ]
      [] OTHER -> [field61 |-> [field60 |-> FALSE]])[
      "field61"
    ][
      "field60"
    ]
      => actionArg201
    THEN { TRUE, FALSE }
    ELSE { TRUE, FALSE }):
    actionArg201
  THEN 1
  ELSE 1)
    > 1
  THEN var1'
    \in { [field0 |-> [field1 |-> [field2 |-> 1, field3 |-> TRUE]]],
      [field0 |-> [field1 |-> [field2 |-> 2, field3 |-> FALSE]]],
      [field0 |-> [field1 |-> [field2 |-> 3, field3 |-> TRUE]]] }
  ELSE var1' = [field0 |-> [field1 |-> [field2 |-> 1, field3 |-> actionArg201]]]

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = Tail((Head((label290 ::
        (CASE <<TRUE, FALSE>>[1] = FALSE
            -> CASE \E q291 \in { "default_OF_MODEL",
                [field78 |->
                    [field79 |-> { {TRUE}, {FALSE} },
                      field80 |-> <<<<"1">>, <<"2">>, <<"3">>>>,
                      field81 |-> "default_OF_MODEL"][
                      "field81"
                    ]][
                  "field78"
                ],
                (CASE (Tail([
                    <<
                      (CHOOSE bound292 \in { (label293 ::
                          [
                            arg294 \in
                              label298 ::
                                (CASE LET (*
                                    @type: ((Str) => Bool);
                                  *)
                                  LocalOp300(parameter299) ==
                                    {parameter299}
                                      \ { parameter299, parameter299 }
                                      \subseteq UNION ({ {parameter299},
                                        {(IF LET (*
                                          @type: ((Set({ field89: MODEL }), Bool) => Bool);
                                        *)
                                        LocalOp303(parameter301, parameter302) ==
                                          label304 :: FALSE
                                        IN
                                        LET (*
                                          @type: ((<<MODEL>>) => Bool);
                                        *)
                                        LocalOp306(parameter305) ==
                                          [field90 |->
                                              <<
                                                1, {"value1_OF_MODEL"}, {"value1_OF_MODEL"}
                                              >>,
                                            field91 |-> FALSE][
                                            "field91"
                                          ]
                                        IN
                                        LET (*
                                          @type: (((Int -> { field92: <<Str, Int>> }), Set(Seq(Int))) => Bool);
                                        *)
                                        LocalOp309(parameter307, parameter308) ==
                                          1 > 1
                                        IN
                                        LET (*
                                          @type: (() => MODEL);
                                        *)
                                        LocalOp310 ==
                                          IF FALSE
                                          THEN "default_OF_MODEL"
                                          ELSE "default_OF_MODEL"
                                        IN
                                        FALSE
                                        THEN IF <<
                                          [
                                            indexedArg311 \in {"1"} |->
                                              <<
                                                "1", "1", "value1_OF_MODEL", 1, TRUE,
                                                "1"
                                              >>
                                          ]
                                        >>
                                          \notin {<<
                                            [
                                              indexedArg312 \in {"1"} |->
                                                <<
                                                  "1", "1", "value1_OF_MODEL", 1,
                                                  TRUE, "1"
                                                >>
                                            ]
                                          >>}
                                        THEN parameter299
                                        ELSE parameter299
                                        ELSE label313 :: "")} })
                                  IN
                                  LET (*
                                    @type: (() => Bool);
                                  *)
                                  LocalOp314 ==
                                    (Head((Head((CHOOSE bound315 \in IF IsFiniteSet({
                                    <<TRUE>>,
                                      <<FALSE>> })
                                      => { [
                                          indexedArg316 \in {<<{"1"}>>} |->
                                            1
                                        ],
                                        [ indexedArg317 \in {<<{"2"}>>} |-> 2 ] }
                                        \subseteq { [
                                            indexedArg318 \in {<<{"1"}>>} |->
                                              1
                                          ],
                                          [
                                            indexedArg319 \in {<<{"2"}>>} |->
                                              2
                                          ] }
                                    THEN {(IF FALSE
                                    THEN <<
                                      <<[field93 |-> TRUE, field94 |-> "1"]>>, <<
                                        [field93 |-> FALSE, field94 |-> "2"]
                                      >>
                                    >>
                                    ELSE <<
                                      <<[field93 |-> TRUE, field94 |-> "1"]>>, <<
                                        [field93 |-> FALSE, field94 |-> "2"]
                                      >>
                                    >>)}
                                    ELSE { (SubSeq(<<
                                        <<[field93 |-> TRUE, field94 |-> "1"]>>
                                      >>, 1, 1)),
                                      <<
                                        <<
                                          <<
                                            [field93 |-> TRUE, field94 |-> "1"]
                                          >>
                                        >>, "default_OF_MODEL"
                                      >>[
                                        1
                                      ] }:
                                      Len([field95 |->
                                          <<
                                            {[
                                              indexedArg320 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ]}, {[
                                              indexedArg321 \in {"2"} |->
                                                "value2_OF_MODEL"
                                            ]}
                                          >>][
                                        "field95"
                                      ])
                                        > Head(<<1>>))))))[
                                      "field93"
                                    ]
                                  IN
                                  (LET (*
                                    @type: (() => <<Bool>>);
                                  *)
                                  LocalOp322 ==
                                    LET (*
                                      @type: (((Set(<<Bool>>) -> Seq(Str))) => <<Bool>>);
                                    *)
                                    LocalOp324(parameter323) == <<FALSE>>
                                    IN
                                    [
                                      [
                                        (LET (*
                                          @type: (() => Seq(Int));
                                        *)
                                        LocalOp325 == <<>>
                                        IN
                                        LET (*
                                          @type: ((Set(Set(Int)), Seq({ field96: MODEL })) => <<Bool>>);
                                        *)
                                        LocalOp328(parameter326, parameter327) ==
                                          [ <<FALSE>> EXCEPT ![1] = FALSE ]
                                        IN
                                        LocalOp324([
                                          terminalArg329 \in
                                            { {<<TRUE>>}, {<<FALSE>>} } |->
                                            <<"1">>
                                        ])) EXCEPT
                                          ![1] = FALSE
                                      ] EXCEPT
                                        ![1] =
                                          IsFiniteSet((CASE TRUE
                                              -> [field97 |-> { TRUE, FALSE }][
                                                "field97"
                                              ]))
                                    ]
                                  IN
                                  LET (*
                                    @type: ((((MODEL) => <<Bool, MODEL>>)) => MODEL);
                                  *)
                                  LocalOp331(parameter330(_)) ==
                                    (IF FALSE
                                    THEN Tail(([field98 |->
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>][
                                      "field98"
                                    ]
                                      \o <<>>))
                                    ELSE (label332 ::
                                      (<<"value1_OF_MODEL", "value2_OF_MODEL">>
                                        \o <<
                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                        >>))
                                      \o (LET (*
                                        @type: ((MODEL) => MODEL);
                                      *)
                                      LocalOp334(parameter333) == parameter333
                                      IN
                                      Tail((LET (*
                                        @type: ((<<Int>>, Seq(MODEL), <<<<(Str -> MODEL)>>, MODEL, <<{ field100: Bool, field99: Int }, Int>>, Str>>, <<Seq(Str), Int, { field101: { field102: MODEL }, field103: Int }, <<(MODEL -> Bool)>>>>) => MODEL);
                                      *)
                                      LocalOp339(parameter335, parameter336, parameter337,
                                      parameter338) ==
                                        "default_OF_MODEL"
                                      IN
                                      <<"value1_OF_MODEL", "value2_OF_MODEL">>))))[
                                      (-([
                                        terminalArg340 \in { {"1"}, {"2"} } |->
                                          1
                                      ][
                                        { "1", "2" }
                                      ]
                                        \div (label341 :: 1)
                                        + 99))
                                    ]
                                  IN
                                  <<
                                    (CASE (CASE FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>)[
                                        (CHOOSE bound342 \in { 1, 2 }: FALSE)
                                      ][
                                        1
                                      ]
                                        -> (<<1, 2>> \o <<1, 2>>)[<<1, 2>>[1]]
                                          < 5 \div (1 % 1)
                                      [] OTHER
                                        -> (<<TRUE, FALSE>>[1]
                                          => [field104 |->
                                              <<
                                                [field105 |-> FALSE,
                                                  field106 |-> ""]
                                              >>]
                                            \in { [field104 |->
                                                  <<
                                                    [field105 |-> TRUE,
                                                      field106 |-> "1"]
                                                  >>],
                                              [field104 |->
                                                  <<
                                                    [field105 |-> FALSE,
                                                      field106 |-> "2"]
                                                  >>] })
                                          => FALSE)
                                  >>)[
                                    1
                                  ]
                                    -> [field87 |->
                                        [field86 |-> { TRUE, FALSE }],
                                      field88 |->
                                        { [
                                            indexedArg343 \in {TRUE} |->
                                              "value1_OF_MODEL"
                                          ],
                                          [
                                            indexedArg344 \in {FALSE} |->
                                              "value2_OF_MODEL"
                                          ] }])[
                                  "field88"
                                ],
                            arg295 \in { "value1_OF_MODEL", "value2_OF_MODEL" },
                            arg296 \in
                              { [
                                  indexedArg345 \in {<<"value1_OF_MODEL">>} |->
                                    <<"1">>
                                ],
                                [
                                  indexedArg346 \in {<<"value2_OF_MODEL">>} |->
                                    <<"2">>
                                ] },
                            arg297 \in
                              { [field85 |->
                                    [
                                      indexedArg347 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ]],
                                [field85 |->
                                    [
                                      indexedArg348 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ]] } |->
                              [field83 |-> "", field84 |-> "default_OF_MODEL"]
                          ])[
                          <<
                            [
                              terminalArg349 \in { TRUE, FALSE } |->
                                "default_OF_MODEL"
                            ], "default_OF_MODEL", [
                              terminalArg350 \in
                                { <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">> } |->
                                <<"1">>
                            ], [field85 |->
                                [
                                  terminalArg351 \in { "1", "2" } |->
                                    "default_OF_MODEL"
                                ]]
                          >>
                        ],
                        [field83 |-> "", field84 |-> "default_OF_MODEL"],
                        [field83 |-> "", field84 |-> "default_OF_MODEL"] }:
                        FALSE), [field83 |-> "", field84 |-> "default_OF_MODEL"]
                    >> EXCEPT
                      ![1] = [field83 |-> "", field84 |-> "default_OF_MODEL"]
                  ]))[
                    1
                  ][
                    "field84"
                  ]
                    /= "default_OF_MODEL"
                    -> [field82 |-> "default_OF_MODEL"]
                  [] FALSE -> [field82 |-> "default_OF_MODEL"]
                  [] FALSE -> [field82 |-> "default_OF_MODEL"])[
                  "field82"
                ],
                "default_OF_MODEL",
                "default_OF_MODEL" }:
                FALSE
                -> <<<<<<TRUE>>, <<FALSE>>>>>>
              [] FALSE -> <<<<<<TRUE>>, <<FALSE>>>>>>
          [] OTHER -> <<<<<<TRUE>>, <<FALSE>>>>>>))[
        1
      ])))
    /\ var1
      \in { [field0 |-> [field1 |-> [field2 |-> 1, field3 |-> TRUE]]],
        [field0 |-> [field1 |-> [field2 |-> 2, field3 |-> FALSE]]],
        [field0 |-> [field1 |-> [field2 |-> 3, field3 |-> TRUE]]] }
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0'
          \in { (Head((SubSeq(<<<<<<TRUE>>>>, <<<<FALSE>>>>>>[
              (Cardinality({}) + 1)
            ], (Cardinality(<<
              (label352 ::
                (Head((CASE CASE (CASE 1
                        % (CHOOSE bound353 \in { [
                            [ terminalArg420 \in { 1, 2 } |-> 1 ] EXCEPT
                              ![(CHOOSE bound354 \in {
                                (1):
                                  mapped355 \in
                                    (label357 ::
                                      { <<
                                          [field109 |-> {"value1_OF_MODEL"}], ""
                                        >>,
                                        (LET (*
                                          @type: (((({ field110: MODEL }, Int, MODEL) => <<(Bool -> Int), Set(Str)>>)) => MODEL);
                                        *)
                                        LocalOp359(parameter358(_, _, _)) ==
                                          [
                                            [
                                              (IF 1 < 1
                                              THEN [
                                                terminalArg360 \in
                                                  {"value1_OF_MODEL"} |->
                                                  [
                                                    terminalArg361 \in
                                                      {{{<<TRUE>>}}} |->
                                                      [field111 |->
                                                          "default_OF_MODEL"]
                                                  ]
                                              ][
                                                "default_OF_MODEL"
                                              ]
                                              ELSE <<
                                                [
                                                  indexedArg362 \in
                                                    {{{<<TRUE>>}}} |->
                                                    [field111 |->
                                                        "value1_OF_MODEL"]
                                                ]
                                              >>[
                                                1
                                              ]) EXCEPT
                                                ![{{var0}}] =
                                                  [
                                                    [field112 |-> FALSE,
                                                      field113 |->
                                                        [field111 |->
                                                            "default_OF_MODEL"]]
                                                      EXCEPT
                                                      !["field112"] = FALSE
                                                  ][
                                                    "field113"
                                                  ]
                                            ][
                                              ({{<<TRUE>>}}
                                                \intersect DOMAIN ([
                                                  terminalArg363 \in
                                                    {{<<TRUE>>}} |->
                                                    FALSE
                                                ]))
                                            ] EXCEPT
                                              !["field111"] =
                                                <<>>[(1 + 1)]["field116"][
                                                  <<"1">>
                                                ]
                                          ][
                                            "field111"
                                          ]
                                        IN
                                        [
                                          (CASE FALSE
                                              -> <<
                                                <<
                                                  <<
                                                    [field120 |-> "",
                                                      field121 |->
                                                        [
                                                          terminalArg364 \in
                                                            {TRUE} |->
                                                            ""
                                                        ]], <<
                                                      [field109 |->
                                                          {"value1_OF_MODEL"}], ""
                                                    >>
                                                  >>
                                                >>[
                                                  1
                                                ]
                                              >>
                                            [] (label365 ::
                                              [field122 |-> FALSE])[
                                              "field122"
                                            ]
                                              -> IF Head(var0)
                                              THEN <<
                                                <<
                                                  <<
                                                    [field120 |-> "",
                                                      field121 |->
                                                        [
                                                          terminalArg366 \in
                                                            {TRUE} |->
                                                            ""
                                                        ]], <<
                                                      [field109 |->
                                                          {"value1_OF_MODEL"}], ""
                                                    >>
                                                  >>
                                                >>, <<{"1"}>>, "", FALSE, <<
                                                  <<"1">>
                                                >>
                                              >>[
                                                1
                                              ]
                                              ELSE CHOOSE bound367 \in {<<
                                                <<
                                                  [field120 |-> "1",
                                                    field121 |->
                                                      [
                                                        indexedArg368 \in {TRUE} |->
                                                          "1"
                                                      ]], <<
                                                    [field109 |->
                                                        {"value1_OF_MODEL"}], "1"
                                                  >>
                                                >>
                                              >>}:
                                                FALSE
                                            [] (CASE FALSE
                                                -> [
                                                  terminalArg369 \in {TRUE} |->
                                                    FALSE
                                                ]
                                              [] FALSE
                                                -> [
                                                  terminalArg370 \in {TRUE} |->
                                                    FALSE
                                                ]
                                              [] FALSE
                                                -> [
                                                  terminalArg371 \in {TRUE} |->
                                                    FALSE
                                                ]
                                              [] FALSE
                                                -> [
                                                  terminalArg372 \in {TRUE} |->
                                                    FALSE
                                                ]
                                              [] OTHER
                                                -> [
                                                  terminalArg373 \in {TRUE} |->
                                                    FALSE
                                                ])[
                                              (FALSE <=> FALSE)
                                            ]
                                              -> (Head(<<
                                                <<
                                                  1, <<
                                                    <<
                                                      [field120 |-> "1",
                                                        field121 |->
                                                          [
                                                            indexedArg374 \in
                                                              {TRUE} |->
                                                              "1"
                                                          ]], <<
                                                        [field109 |->
                                                            {"value1_OF_MODEL"}],
                                                        "1"
                                                      >>
                                                    >>
                                                  >>
                                                >>
                                              >>))[
                                                2
                                              ]
                                            [] (label375 :: {"1"})
                                              \subseteq (CHOOSE bound376 \in {{"1"}}:
                                                FALSE)
                                              -> Head((SubSeq(<<
                                                <<
                                                  <<
                                                    [field120 |-> "1",
                                                      field121 |->
                                                        [
                                                          indexedArg377 \in
                                                            {TRUE} |->
                                                            "1"
                                                        ]], <<
                                                      [field109 |->
                                                          {"value1_OF_MODEL"}], "1"
                                                    >>
                                                  >>
                                                >>
                                              >>, 1, 1)))) EXCEPT
                                            ![1] =
                                              [
                                                <<
                                                  [field120 |-> "",
                                                    field121 |->
                                                      [
                                                        terminalArg378 \in
                                                          {TRUE} |->
                                                          ""
                                                      ]], <<
                                                    [field109 |->
                                                        {"value1_OF_MODEL"}], ""
                                                  >>
                                                >> EXCEPT
                                                  ![2] =
                                                    CHOOSE bound379 \in {<<
                                                      [field109 |->
                                                          {"value1_OF_MODEL"}], ""
                                                    >>}:
                                                      <<<<"1">>>>
                                                        \notin {<<<<"1">>>>}
                                              ]
                                        ][
                                          1
                                        ][
                                          2
                                        ]) }),
                                  mapped356 \in
                                    (CHOOSE bound380 \in <<
                                      <<
                                        [
                                          indexedArg381 \in
                                            {[
                                              indexedArg382 \in {"1"} |->
                                                {<<TRUE>>}
                                            ]} |->
                                            {{"1"}}
                                        ]
                                      >>, <<
                                        [
                                          indexedArg383 \in
                                            {[
                                              indexedArg384 \in {"2"} |->
                                                {<<FALSE>>}
                                            ]} |->
                                            {{"2"}}
                                        ]
                                      >>
                                    >>[
                                      (label385 ::
                                        (CASE (LET (*
                                            @type: (() => { field123: MODEL, field124: Str });
                                          *)
                                          LocalOp386 ==
                                            [field123 |-> "default_OF_MODEL",
                                              field124 |-> ""]
                                          IN
                                          LET (*
                                            @type: (() => { field123: MODEL, field124: Str });
                                          *)
                                          LocalOp387 ==
                                            [field123 |-> "default_OF_MODEL",
                                              field124 |-> ""]
                                          IN
                                          [field123 |-> "default_OF_MODEL",
                                            field124 |-> ""])[
                                            "field124"
                                          ]
                                            \notin UNION ([field125 |->
                                                { {"1"}, {"2"} },
                                              field126 |-> { 1, 2 },
                                              field127 |-> FALSE][
                                              "field125"
                                            ])
                                            -> Head((CASE "" \notin { "1", "2" }
                                                -> [field128 |-> <<1, 2>>][
                                                  "field128"
                                                ]))
                                          [] OTHER
                                            -> CHOOSE bound388 \in {(IF FALSE
                                            THEN 1
                                            ELSE 1)}:
                                              LET (*
                                                @type: ((Set(Seq(MODEL)), { field129: (Seq(Bool) -> Seq(Bool)) }, { field130: ({ field131: Str } -> <<Str, Str, Bool>>), field132: Seq(<<MODEL, Str>>) }) => MODEL);
                                              *)
                                              LocalOp392(parameter389, parameter390,
                                              parameter391) ==
                                                label393 :: "default_OF_MODEL"
                                              IN
                                              LET (*
                                                @type: ((Set(Int), <<<<<<Str>>>>, (Bool -> Str), <<Bool>>, { field133: <<Str, Int, Bool>> }>>) => Bool);
                                              *)
                                              LocalOp396(parameter394, parameter395) ==
                                                CASE FALSE -> FALSE
                                                  [] FALSE -> FALSE
                                              IN
                                              LET (*
                                                @type: (() => Bool);
                                              *)
                                              LocalOp397 == <<FALSE>>[1]
                                              IN
                                              LET (*
                                                @type: ((Int, (MODEL -> Bool)) => Str);
                                              *)
                                              LocalOp400(parameter398, parameter399) ==
                                                ""
                                              IN
                                              FALSE => FALSE))
                                    ][
                                      1
                                    ][
                                      [
                                        (label401 ::
                                          (IF LET (*
                                            @type: ((<<{ field135: Int }, <<Set(Bool), MODEL, Bool, Bool>>>>) => Bool);
                                          *)
                                          LocalOp403(parameter402) ==
                                            LET (*
                                              @type: ((Str) => Int);
                                            *)
                                            LocalOp405(parameter404) ==
                                              Cardinality({ 1, 2 })
                                            IN
                                            LET (*
                                              @type: (() => Str);
                                            *)
                                            LocalOp406 ==
                                              [
                                                terminalArg407 \in { 1, 2 } |->
                                                  ""
                                              ][
                                                1
                                              ]
                                            IN
                                            1 > 1
                                          IN
                                          LET (*
                                            @type: ((<<Set(<<Str>>), Str>>, MODEL, (MODEL -> Bool), (Int -> Set(<<Str>>))) => Bool);
                                          *)
                                          LocalOp412(parameter408, parameter409,
                                          parameter410, parameter411) ==
                                            ~({ <<"1">>, <<"2">> }
                                              \subseteq { <<"1">>, <<"2">> })
                                          IN
                                          IF FALSE
                                          THEN <<
                                            FALSE, [field136 |->
                                                [field137 |-> 1],
                                              field138 |-> "default_OF_MODEL"]
                                          >>[
                                            1
                                          ]
                                          ELSE { <<
                                              [field139 |->
                                                  [
                                                    indexedArg413 \in {1} |->
                                                      TRUE
                                                  ],
                                                field140 |-> TRUE,
                                                field141 |-> <<"1">>,
                                                field142 |-> 1,
                                                field143 |-> <<1>>,
                                                field144 |-> {TRUE},
                                                field145 |-> {"value1_OF_MODEL"}]
                                            >>,
                                            <<
                                              [field139 |->
                                                  [
                                                    indexedArg414 \in {2} |->
                                                      FALSE
                                                  ],
                                                field140 |-> FALSE,
                                                field141 |-> <<"2">>,
                                                field142 |-> 2,
                                                field143 |-> <<2>>,
                                                field144 |-> {FALSE},
                                                field145 |-> {"value2_OF_MODEL"}]
                                            >> }
                                            \subseteq { <<
                                                [field139 |->
                                                    [
                                                      indexedArg415 \in {1} |->
                                                        TRUE
                                                    ],
                                                  field140 |-> TRUE,
                                                  field141 |-> <<"1">>,
                                                  field142 |-> 1,
                                                  field143 |-> <<1>>,
                                                  field144 |-> {TRUE},
                                                  field145 |->
                                                    {"value1_OF_MODEL"}]
                                              >>,
                                              <<
                                                [field139 |->
                                                    [
                                                      indexedArg416 \in {2} |->
                                                        FALSE
                                                    ],
                                                  field140 |-> FALSE,
                                                  field141 |-> <<"2">>,
                                                  field142 |-> 2,
                                                  field143 |-> <<2>>,
                                                  field144 |-> {FALSE},
                                                  field145 |->
                                                    {"value2_OF_MODEL"}]
                                              >> }
                                          THEN CASE FALSE
                                              -> [field134 |->
                                                  [
                                                    terminalArg417 \in
                                                      { "1", "2" } |->
                                                      {<<TRUE>>}
                                                  ]]
                                            [] FALSE
                                              -> [field134 |->
                                                  [
                                                    terminalArg418 \in
                                                      { "1", "2" } |->
                                                      {<<TRUE>>}
                                                  ]]
                                          ELSE [field134 |->
                                              [
                                                terminalArg419 \in { "1", "2" } |->
                                                  {<<TRUE>>}
                                              ]]))[
                                          "field134"
                                        ] EXCEPT
                                          ![""] = { <<TRUE>>, <<FALSE>> }
                                      ]
                                    ]:
                                      FALSE)
                              }:
                                FALSE)
                                + 1] =
                                1
                          ][
                            1
                          ],
                          1,
                          1,
                          1,
                          1,
                          1 }:
                          FALSE)
                          \div 1
                        <= 1
                        -> ""
                      [] OTHER -> "")
                      = ""
                      -> FALSE
                    [] OTHER -> FALSE
                    -> <<
                      {<<[field107 |-> "1", field108 |-> TRUE]>>}, {<<
                        [field107 |-> "2", field108 |-> FALSE]
                      >>}, {<<[field107 |-> "3", field108 |-> TRUE]>>}
                    >>))))
            >>[
              1
            ])), 1)))),
            <<TRUE, FALSE>>,
            var0,
            <<TRUE, FALSE>>,
            var0 }
        /\ var1'
          \in { [field0 |-> [field1 |-> [field2 |-> 1, field3 |-> TRUE]]],
            [field0 |-> [field1 |-> [field2 |-> 2, field3 |-> FALSE]]],
            [field0 |-> [field1 |-> [field2 |-> 3, field3 |-> TRUE]]] }
        /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Op4([
    (Head((CASE [
        [field2 |-> -2,
          field3 |->
            (Head((CASE LET (*
                @type: (() => Bool);
              *)
              LocalOp5 ==
                (LET (*
                  @type: ((Bool) => Seq({ field11: Str }));
                *)
                LocalOp7(parameter6) ==
                  ((LET (*
                    @type: (({ field12: (Seq(MODEL) -> MODEL), field13: Set(Str) }, Int, MODEL, Seq({ field14: MODEL, field15: <<MODEL, Bool>>, field16: Seq(Int), field17: <<Str>>, field18: { field19: Bool } }), Seq(Int), Int, Seq(Set(Bool))) => Seq((Int -> <<Seq({ field11: Str })>>)));
                  *)
                  LocalOp15(parameter8, parameter9, parameter10, parameter11, parameter12,
                  parameter13, parameter14) ==
                    CHOOSE bound16 \in { ((CHOOSE bound17 \in { [
                          [
                            [
                              terminalArg18 \in { TRUE, FALSE } |->
                                <<
                                  [field20 |->
                                      <<
                                        "1", <<
                                          [
                                            indexedArg19 \in {1} |->
                                              <<<<[field11 |-> "1"]>>>>
                                          ]
                                        >>, [
                                          indexedArg20 \in
                                            {[
                                              indexedArg21 \in {TRUE} |->
                                                TRUE
                                            ]} |->
                                            TRUE
                                        ], <<"1">>
                                      >>,
                                    field21 |-> "value1_OF_MODEL"]
                                >>
                            ] EXCEPT
                              ![parameter6] =
                                <<
                                  [field20 |->
                                      <<
                                        "1", <<
                                          [
                                            indexedArg22 \in {1} |->
                                              <<<<[field11 |-> "1"]>>>>
                                          ]
                                        >>, [
                                          indexedArg23 \in
                                            {[
                                              indexedArg24 \in {TRUE} |->
                                                TRUE
                                            ]} |->
                                            TRUE
                                        ], <<"1">>
                                      >>,
                                    field21 |-> "value1_OF_MODEL"], [field20 |->
                                      <<
                                        "2", <<
                                          [
                                            indexedArg25 \in {2} |->
                                              <<<<[field11 |-> "2"]>>>>
                                          ]
                                        >>, [
                                          indexedArg26 \in
                                            {[
                                              indexedArg27 \in {FALSE} |->
                                                FALSE
                                            ]} |->
                                            FALSE
                                        ], <<"2">>
                                      >>,
                                    field21 |-> "value2_OF_MODEL"]
                                >>
                          ][
                            ("" \in { "1", "2" })
                          ] EXCEPT
                            ![(LET (*
                              @type: (() => Int);
                            *)
                            LocalOp28 == parameter9
                            IN
                            LET (*
                              @type: (() => Set(((Int -> Bool) -> Str)));
                            *)
                            LocalOp29 ==
                              { [
                                  indexedArg30 \in
                                    {[ indexedArg31 \in {1} |-> TRUE ]} |->
                                    "1"
                                ],
                                [
                                  indexedArg32 \in
                                    {[ indexedArg33 \in {2} |-> FALSE ]} |->
                                    "2"
                                ] }
                            IN
                            parameter13)
                              * (IF FALSE THEN step ELSE 1)] =
                              LET (*
                                @type: (() => { field20: <<Str, Seq((Int -> <<Seq({ field11: Str })>>)), ((Bool -> Bool) -> Bool), Seq(Str)>>, field21: MODEL });
                              *)
                              LocalOp34 ==
                                CHOOSE bound35 \in { [field20 |->
                                      <<
                                        "1", <<
                                          [
                                            indexedArg36 \in {1} |->
                                              <<<<[field11 |-> "1"]>>>>
                                          ]
                                        >>, [
                                          indexedArg37 \in
                                            {[
                                              indexedArg38 \in {TRUE} |->
                                                TRUE
                                            ]} |->
                                            TRUE
                                        ], <<"1">>
                                      >>,
                                    field21 |-> "value1_OF_MODEL"],
                                  [field20 |->
                                      <<
                                        "2", <<
                                          [
                                            indexedArg39 \in {2} |->
                                              <<<<[field11 |-> "2"]>>>>
                                          ]
                                        >>, [
                                          indexedArg40 \in
                                            {[
                                              indexedArg41 \in {FALSE} |->
                                                FALSE
                                            ]} |->
                                            FALSE
                                        ], <<"2">>
                                      >>,
                                    field21 |-> "value2_OF_MODEL"] }:
                                  parameter6
                              IN
                              [field20 |->
                                  <<
                                    "", <<
                                      [
                                        indexedArg42 \in {1} |->
                                          <<<<[field11 |-> "1"]>>>>
                                      ], [
                                        indexedArg43 \in {2} |->
                                          <<<<[field11 |-> "2"]>>>>
                                      ]
                                    >>, [
                                      terminalArg44 \in
                                        { [ indexedArg45 \in {TRUE} |-> TRUE ],
                                          [ indexedArg46 \in {FALSE} |-> FALSE ]
                                        } |->
                                        FALSE
                                    ], <<"1", "2">>
                                  >>,
                                field21 |-> parameter10]
                        ][
                          parameter9
                        ],
                        (IF parameter6
                        THEN IF (label47 :: parameter13) < step ^ 1
                        THEN CASE <<
                            [field22 |-> "value1_OF_MODEL"], [field22 |->
                                "value2_OF_MODEL"]
                          >>
                            \notin { <<[field22 |-> "value1_OF_MODEL"]>>,
                              <<[field22 |-> "value2_OF_MODEL"]>> }
                            -> Head(<<
                              [field20 |->
                                  <<
                                    "1", <<
                                      [
                                        indexedArg48 \in {1} |->
                                          <<<<[field11 |-> "1"]>>>>
                                      ]
                                    >>, [
                                      indexedArg49 \in
                                        {[ indexedArg50 \in {TRUE} |-> TRUE ]} |->
                                        TRUE
                                    ], <<"1">>
                                  >>,
                                field21 |-> "value1_OF_MODEL"], [field20 |->
                                  <<
                                    "2", <<
                                      [
                                        indexedArg51 \in {2} |->
                                          <<<<[field11 |-> "2"]>>>>
                                      ]
                                    >>, [
                                      indexedArg52 \in
                                        {[ indexedArg53 \in {FALSE} |-> FALSE ]} |->
                                        FALSE
                                    ], <<"2">>
                                  >>,
                                field21 |-> "value2_OF_MODEL"]
                            >>)
                          [] parameter6
                            -> LET (*
                              @type: ((Set({ field23: Bool })) => Set(Int));
                            *)
                            LocalOp55(parameter54) == { 1, 2 }
                            IN
                            [field20 |->
                                <<
                                  "", <<
                                    [
                                      indexedArg56 \in {1} |->
                                        <<<<[field11 |-> "1"]>>>>
                                    ], [
                                      indexedArg57 \in {2} |->
                                        <<<<[field11 |-> "2"]>>>>
                                    ]
                                  >>, [
                                    terminalArg58 \in
                                      { [ indexedArg59 \in {TRUE} |-> TRUE ],
                                        [ indexedArg60 \in {FALSE} |-> FALSE ] } |->
                                      FALSE
                                  ], <<"1", "2">>
                                >>,
                              field21 |-> "default_OF_MODEL"]
                          [] CASE parameter6 -> FALSE
                            -> <<
                              [field20 |->
                                  <<
                                    "1", <<
                                      [
                                        indexedArg61 \in {1} |->
                                          <<<<[field11 |-> "1"]>>>>
                                      ]
                                    >>, [
                                      indexedArg62 \in
                                        {[ indexedArg63 \in {TRUE} |-> TRUE ]} |->
                                        TRUE
                                    ], <<"1">>
                                  >>,
                                field21 |-> "value1_OF_MODEL"], [field20 |->
                                  <<
                                    "2", <<
                                      [
                                        indexedArg64 \in {2} |->
                                          <<<<[field11 |-> "2"]>>>>
                                      ]
                                    >>, [
                                      indexedArg65 \in
                                        {[ indexedArg66 \in {FALSE} |-> FALSE ]} |->
                                        FALSE
                                    ], <<"2">>
                                  >>,
                                field21 |-> "value2_OF_MODEL"]
                            >>[
                              parameter9
                            ]
                        ELSE [field20 |->
                            <<
                              "", <<
                                [
                                  indexedArg67 \in {1} |->
                                    <<<<[field11 |-> "1"]>>>>
                                ], [
                                  indexedArg68 \in {2} |->
                                    <<<<[field11 |-> "2"]>>>>
                                ]
                              >>, [
                                terminalArg69 \in
                                  { [ indexedArg70 \in {TRUE} |-> TRUE ],
                                    [ indexedArg71 \in {FALSE} |-> FALSE ] } |->
                                  parameter6
                              ], <<"1", "2">>
                            >>,
                          field21 |-> parameter10]
                        ELSE [field20 |->
                            <<
                              "", <<
                                [
                                  indexedArg72 \in {1} |->
                                    <<<<[field11 |-> "1"]>>>>
                                ], [
                                  indexedArg73 \in {2} |->
                                    <<<<[field11 |-> "2"]>>>>
                                ]
                              >>, [
                                terminalArg74 \in
                                  { [ indexedArg75 \in {TRUE} |-> TRUE ],
                                    [ indexedArg76 \in {FALSE} |-> FALSE ] } |->
                                  FALSE
                              ], <<"1", "2">>
                            >>,
                          field21 |-> "default_OF_MODEL"]),
                        (Head(<<>>)),
                        (label77 ::
                          (label78 ::
                            (CHOOSE bound79 \in {[field20 |->
                                <<
                                  "", <<
                                    [
                                      indexedArg80 \in {1} |->
                                        <<<<[field11 |-> "1"]>>>>
                                    ], [
                                      indexedArg81 \in {2} |->
                                        <<<<[field11 |-> "2"]>>>>
                                    ]
                                  >>, [
                                    terminalArg82 \in
                                      { [ indexedArg83 \in {TRUE} |-> TRUE ],
                                        [ indexedArg84 \in {FALSE} |-> FALSE ] } |->
                                      parameter6
                                  ], <<"1", "2">>
                                >>,
                              field21 |-> parameter10]}:
                              FALSE))) }:
                        IF [
                          [
                            arg90 \in
                              <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>[
                                parameter13
                              ] |->
                              [
                                terminalArg91 \in
                                  { [field24 |-> 1,
                                      field25 |->
                                        [ indexedArg92 \in {<<TRUE>>} |-> TRUE ],
                                      field26 |-> <<"1">>,
                                      field27 |->
                                        <<TRUE, "value1_OF_MODEL", <<1>>>>],
                                    [field24 |-> 2,
                                      field25 |->
                                        [
                                          indexedArg93 \in {<<FALSE>>} |->
                                            FALSE
                                        ],
                                      field26 |-> <<"2">>,
                                      field27 |->
                                        <<FALSE, "value2_OF_MODEL", <<2>>>>],
                                    [field24 |-> 3,
                                      field25 |->
                                        [ indexedArg94 \in {<<TRUE>>} |-> TRUE ],
                                      field26 |-> <<"3">>,
                                      field27 |->
                                        <<TRUE, "value3_OF_MODEL", <<3>>>>] } |->
                                  [ terminalArg95 \in { 1, 2, 3 } |-> "" ]
                              ][
                                [field24 |-> step,
                                  field25 |->
                                    [
                                      terminalArg96 \in { <<TRUE>>, <<FALSE>> } |->
                                        FALSE
                                    ],
                                  field26 |-> <<"">>,
                                  field27 |-> <<parameter6, arg90, parameter12>>]
                              ]
                          ] EXCEPT
                            ![label85(bound17) ::
                              (Head(<<"value1_OF_MODEL", "value2_OF_MODEL">>))] =
                              (IF parameter6
                              THEN <<
                                [ terminalArg86 \in { 1, 2, 3 } |-> "" ], [
                                  terminalArg87 \in
                                    { <<1, 1, "value1_OF_MODEL">>,
                                      <<2, 2, "value2_OF_MODEL">>,
                                      <<3, 3, "value3_OF_MODEL">> } |->
                                    <<"default_OF_MODEL">>
                                ], parameter10
                              >>
                              ELSE <<
                                [ terminalArg88 \in { 1, 2, 3 } |-> "" ], [
                                  terminalArg89 \in
                                    { <<1, 1, "value1_OF_MODEL">>,
                                      <<2, 2, "value2_OF_MODEL">>,
                                      <<3, 3, "value3_OF_MODEL">> } |->
                                    <<"default_OF_MODEL">>
                                ], parameter10
                              >>)[
                                1
                              ]
                        ]
                          = [
                            [
                              terminalArg97 \in
                                { [ indexedArg98 \in {<<<<1>>>>} |-> "1" ],
                                  [ indexedArg99 \in {<<<<2>>>>} |-> "2" ],
                                  [ indexedArg100 \in {<<<<3>>>>} |-> "3" ] } |->
                                <<
                                  [
                                    terminalArg101 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [ terminalArg102 \in {1} |-> "" ]
                                  ], [field28 |-> 1,
                                    field29 |->
                                      { "value1_OF_MODEL", "value2_OF_MODEL" },
                                    field30 |-> <<"1", "2", "3">>], <<
                                    <<"value1_OF_MODEL", TRUE, TRUE>>, <<
                                      "value2_OF_MODEL", FALSE, FALSE
                                    >>
                                  >>, ""
                                >>
                            ] EXCEPT
                              ![[
                                terminalArg103 \in
                                  { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> } |->
                                  ""
                              ]] =
                                <<
                                  [
                                    terminalArg104 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [ terminalArg105 \in { 1, 2, 3 } |-> "" ]
                                  ], [field28 |-> parameter9,
                                    field29 |->
                                      { "value1_OF_MODEL", "value2_OF_MODEL" },
                                    field30 |-> <<"1", "2", "3">>], <<
                                    <<"value1_OF_MODEL", TRUE, TRUE>>, <<
                                      "value2_OF_MODEL", FALSE, FALSE
                                    >>
                                  >>, ""
                                >>
                          ][
                            [
                              [
                                terminalArg106 \in
                                  { <<<<1>>>>, <<<<2>>>>, <<<<3>>>> } |->
                                  ""
                              ] EXCEPT
                                ![<<<<1>>, <<2>>, <<3>>>>] = ""
                            ]
                          ][
                            1
                          ]
                        THEN { (label107(bound17) ::
                            (IF FALSE
                            THEN <<
                              {<<1, TRUE>>}, {<<2, FALSE>>}, {<<3, TRUE>>}
                            >>
                            ELSE <<
                              {<<1, TRUE>>}, {<<2, FALSE>>}, {<<3, TRUE>>}
                            >>)),
                          (SubSeq((Append(<<
                            {<<1, TRUE>>}, {<<2, FALSE>>}, {<<3, TRUE>>}
                          >>, { <<1, TRUE>>, <<2, FALSE>>, <<3, TRUE>> })), (CHOOSE bound108 \in
                          { 1, 2, 3 }:
                            parameter6), (parameter13 \div step))) }
                          \subseteq (LET (*
                            @type: (((Int -> Bool)) => Set(Seq(Set(<<Int, Bool>>))));
                          *)
                          LocalOp110(parameter109) ==
                            { <<{<<1, TRUE>>}, {<<2, FALSE>>}, {<<3, TRUE>>}>>,
                              <<{<<1, TRUE>>}, {<<2, FALSE>>}, {<<3, TRUE>>}>>,
                              <<{<<1, TRUE>>}, {<<2, FALSE>>}, {<<3, TRUE>>}>> }
                          IN
                          LocalOp110([
                            terminalArg111 \in { 1, 2, 3 } |->
                              FALSE
                          ]))
                            \intersect {<<
                              <<{<<1, TRUE>>}>>, <<{<<2, FALSE>>}>>, <<
                                {<<3, TRUE>>}
                              >>
                            >>[
                              1
                            ]}
                        ELSE (LET (*
                          @type: (((Bool -> Bool)) => Str);
                        *)
                        LocalOp113(parameter112) ==
                          CASE parameter6 -> "" [] FALSE -> "" [] OTHER -> ""
                        IN
                        LET (*
                          @type: ((((Seq(Seq(Str))) => Str), Bool) => <<Set(MODEL), <<Seq(<<MODEL, Int, Str, Int, Str, MODEL, Int>>)>>>>);
                        *)
                        LocalOp116(parameter114(_), parameter115) ==
                          CHOOSE bound117 \in { <<
                              {"value1_OF_MODEL"}, <<
                                <<
                                  <<
                                    "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                    1
                                  >>
                                >>
                              >>
                            >>,
                            <<
                              {"value2_OF_MODEL"}, <<
                                <<
                                  <<
                                    "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                    2
                                  >>
                                >>
                              >>
                            >>,
                            <<
                              {"value3_OF_MODEL"}, <<
                                <<
                                  <<
                                    "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                    3
                                  >>
                                >>
                              >>
                            >> }:
                            FALSE
                        IN
                        LET (*
                          @type: ((<<((MODEL -> Str) -> Bool)>>) => <<Set(MODEL), <<Seq(<<MODEL, Int, Str, Int, Str, MODEL, Int>>)>>>>);
                        *)
                        LocalOp119(parameter118) ==
                          <<
                            { "value1_OF_MODEL", "value2_OF_MODEL" }, <<
                              <<
                                <<
                                  "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                  1
                                >>, <<
                                  "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                  2
                                >>, <<
                                  "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                  3
                                >>
                              >>
                            >>
                          >>
                        IN
                        LET (*
                          @type: ((<<MODEL, { field31: { field32: MODEL, field33: Int } }>>) => <<Set(MODEL), <<Seq(<<MODEL, Int, Str, Int, Str, MODEL, Int>>)>>>>);
                        *)
                        LocalOp121(parameter120) ==
                          LocalOp119(<<
                            [
                              terminalArg122 \in
                                { [
                                    indexedArg123 \in {"value1_OF_MODEL"} |->
                                      "1"
                                  ],
                                  [
                                    indexedArg124 \in {"value2_OF_MODEL"} |->
                                      "2"
                                  ],
                                  [
                                    indexedArg125 \in {"value3_OF_MODEL"} |->
                                      "3"
                                  ] } |->
                                FALSE
                            ]
                          >>)
                        IN
                        [
                          <<
                            { "value1_OF_MODEL", "value2_OF_MODEL" }, <<
                              <<
                                <<
                                  "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                  1
                                >>, <<
                                  "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                  2
                                >>, <<
                                  "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                  3
                                >>
                              >>
                            >>
                          >> EXCEPT
                            ![1] = { "value1_OF_MODEL", "value2_OF_MODEL" }
                        ])[
                          2
                        ]
                          /= (LET (*
                            @type: ((Int, <<Bool>>) => <<Seq(<<MODEL, Int, Str, Int, Str, MODEL, Int>>)>>);
                          *)
                          LocalOp128(parameter126, parameter127) ==
                            LET (*
                              @type: (() => Str);
                            *)
                            LocalOp129 ==
                              CHOOSE bound130 \in { "1", "2", "3" }: parameter6
                            IN
                            LET (*
                              @type: ((Seq(Int)) => <<Seq(<<MODEL, Int, Str, Int, Str, MODEL, Int>>)>>);
                            *)
                            LocalOp132(parameter131) ==
                              IF FALSE
                              THEN <<
                                <<
                                  <<
                                    "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                    1
                                  >>, <<
                                    "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                    2
                                  >>, <<
                                    "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                    3
                                  >>
                                >>
                              >>
                              ELSE <<
                                <<
                                  <<
                                    "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                    1
                                  >>, <<
                                    "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                    2
                                  >>, <<
                                    "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                    3
                                  >>
                                >>
                              >>
                            IN
                            label133 ::
                              <<
                                <<
                                  <<
                                    "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                    1
                                  >>, <<
                                    "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                    2
                                  >>, <<
                                    "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                    3
                                  >>
                                >>
                              >>
                          IN
                          LET (*
                            @type: ((<<MODEL>>) => { field34: { field35: Seq(MODEL) } });
                          *)
                          LocalOp135(parameter134) ==
                            <<>>[
                              (IF parameter6 THEN parameter9 ELSE parameter13)
                            ]
                          IN
                          LET (*
                            @type: (((Bool -> Seq(Seq(Int)))) => Bool);
                          *)
                          LocalOp137(parameter136) ==
                            IsFiniteSet({
                              filtered138 \in
                                { [field36 |->
                                      [
                                        indexedArg139 \in {"value1_OF_MODEL"} |->
                                          [field37 |-> "value1_OF_MODEL",
                                            field38 |-> "1"]
                                      ],
                                    field39 |->
                                      [
                                        indexedArg140 \in {<<"1">>} |->
                                          [ indexedArg141 \in {"1"} |-> 1 ]
                                      ]],
                                  [field36 |->
                                      [
                                        indexedArg142 \in {"value2_OF_MODEL"} |->
                                          [field37 |-> "value2_OF_MODEL",
                                            field38 |-> "2"]
                                      ],
                                    field39 |->
                                      [
                                        indexedArg143 \in {<<"2">>} |->
                                          [ indexedArg144 \in {"2"} |-> 2 ]
                                      ]],
                                  [field36 |->
                                      [
                                        indexedArg145 \in {"value3_OF_MODEL"} |->
                                          [field37 |-> "value3_OF_MODEL",
                                            field38 |-> "3"]
                                      ],
                                    field39 |->
                                      [
                                        indexedArg146 \in {<<"3">>} |->
                                          [ indexedArg147 \in {"3"} |-> 3 ]
                                      ]] }:
                                FALSE
                            })
                          IN
                          LET (*@type: (() => Str); *) LocalOp148 == "" IN
                          [
                            [field40 |->
                                <<
                                  <<
                                    <<
                                      "value1_OF_MODEL", 1, "1", 1, "1", "value1_OF_MODEL",
                                      1
                                    >>, <<
                                      "value2_OF_MODEL", 2, "2", 2, "2", "value2_OF_MODEL",
                                      2
                                    >>, <<
                                      "value3_OF_MODEL", 3, "3", 3, "3", "value3_OF_MODEL",
                                      3
                                    >>
                                  >>
                                >>,
                              field41 |-> step][
                              "field40"
                            ] EXCEPT
                              ![1] =
                                <<
                                  <<
                                    parameter10, 1, "", parameter9, "", "default_OF_MODEL",
                                    parameter13
                                  >>, <<
                                    parameter10, step, "", 1, "", "default_OF_MODEL",
                                    parameter9
                                  >>, <<
                                    parameter10, parameter13, "", step, "", "default_OF_MODEL",
                                    1
                                  >>
                                >>
                          ]))[
                        "field20"
                      ][
                        2
                      ]
                        \o [
                          terminalArg149 \in { "1", "2", "3" } |->
                            <<
                              [
                                indexedArg150 \in {1} |->
                                  <<<<[field11 |-> "1"]>>>>
                              ], [
                                indexedArg151 \in {2} |->
                                  <<<<[field11 |-> "2"]>>>>
                              ], [
                                indexedArg152 \in {3} |->
                                  <<<<[field11 |-> "3"]>>>>
                              ]
                            >>
                        ][
                          (CASE Head((LET (*
                              @type: ((Int, <<Set(Set(Str)), Bool, Str>>, { field44: MODEL }, Str) => { field42: (Set(MODEL) -> (Bool -> Bool)), field43: Seq(Bool) });
                            *)
                            LocalOp157(parameter153, parameter154, parameter155,
                            parameter156) ==
                              LET (*
                                @type: ((({ field45: Bool, field46: Bool } -> Set(Int)), Bool) => (Set(Bool) -> { field47: Str, field48: Seq(Bool), field49: <<Str>>, field50: <<MODEL, Bool, MODEL>>, field51: Str }));
                              *)
                              LocalOp160(parameter158, parameter159) ==
                                CASE Head(var0)
                                    -> <<
                                      [field52 |-> step,
                                        field53 |-> parameter10,
                                        field54 |-> <<1>>], [
                                        terminalArg161 \in { {TRUE}, {FALSE} } |->
                                          [field47 |-> parameter156,
                                            field48 |-> <<TRUE, FALSE>>,
                                            field49 |-> <<"">>,
                                            field50 |->
                                              <<
                                                "default_OF_MODEL", FALSE, parameter10
                                              >>,
                                            field51 |-> parameter156]
                                      ]
                                    >>[
                                      2
                                    ]
                                  [] parameter159
                                    -> [
                                      arg162 \in { {TRUE}, {FALSE} } |->
                                        [field47 |-> "",
                                          field48 |-> var0,
                                          field49 |-> <<parameter156>>,
                                          field50 |->
                                            <<
                                              "default_OF_MODEL", parameter159, parameter10
                                            >>,
                                          field51 |-> ""]
                                    ]
                                  [] CASE parameter6 -> FALSE
                                    [] OTHER -> parameter159
                                    -> [
                                      terminalArg163 \in { {TRUE}, {FALSE} } |->
                                        [field47 |-> parameter156,
                                          field48 |-> <<TRUE, FALSE>>,
                                          field49 |-> <<"">>,
                                          field50 |->
                                            <<
                                              "default_OF_MODEL", parameter6, parameter10
                                            >>,
                                          field51 |-> parameter156]
                                    ]
                                  [] OTHER
                                    -> [field55 |->
                                        [
                                          terminalArg164 \in { {TRUE}, {FALSE} } |->
                                            [field47 |-> "",
                                              field48 |-> var0,
                                              field49 |-> <<parameter156>>,
                                              field50 |->
                                                <<
                                                  "default_OF_MODEL", FALSE, parameter10
                                                >>,
                                              field51 |-> ""]
                                        ]][
                                      "field55"
                                    ]
                              IN
                              LET (*
                                @type: ((Set(<<Seq(Bool)>>)) => <<Set(MODEL)>>);
                              *)
                              LocalOp166(parameter165) ==
                                <<{ "value1_OF_MODEL", "value2_OF_MODEL" }>>
                              IN
                              LET (*
                                @type: ((Set(Bool)) => MODEL);
                              *)
                              LocalOp168(parameter167) == "default_OF_MODEL"
                              IN
                              [field42 |->
                                  [
                                    terminalArg169 \in
                                      { {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                      } |->
                                      [
                                        terminalArg170 \in { TRUE, FALSE } |->
                                          FALSE
                                      ]
                                  ],
                                field43 |-> <<TRUE, FALSE>>]
                            IN
                            LET (*
                              @type: ((Set(Str)) => { field42: (Set(MODEL) -> (Bool -> Bool)), field43: Seq(Bool) });
                            *)
                            LocalOp172(parameter171) ==
                              [field42 |->
                                  [
                                    terminalArg173 \in
                                      { {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                      } |->
                                      [
                                        terminalArg174 \in { TRUE, FALSE } |->
                                          parameter6
                                      ]
                                  ],
                                field43 |-> var0]
                            IN
                            [field42 |->
                                [
                                  terminalArg175 \in
                                    { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } |->
                                    [
                                      terminalArg176 \in { TRUE, FALSE } |->
                                        FALSE
                                    ]
                                ],
                              field43 |-> <<TRUE, FALSE>>])[
                              "field43"
                            ])
                              -> "")
                        ]),
                      <<
                        [ indexedArg177 \in {1} |-> <<<<[field11 |-> "1"]>>>> ],
                        [ indexedArg178 \in {2} |-> <<<<[field11 |-> "2"]>>>> ],
                        [ indexedArg179 \in {3} |-> <<<<[field11 |-> "3"]>>>> ]
                      >>,
                      <<
                        [ indexedArg180 \in {1} |-> <<<<[field11 |-> "1"]>>>> ],
                        [ indexedArg181 \in {2} |-> <<<<[field11 |-> "2"]>>>> ],
                        [ indexedArg182 \in {3} |-> <<<<[field11 |-> "3"]>>>> ]
                      >>,
                      <<
                        [ indexedArg183 \in {1} |-> <<<<[field11 |-> "1"]>>>> ],
                        [ indexedArg184 \in {2} |-> <<<<[field11 |-> "2"]>>>> ],
                        [ indexedArg185 \in {3} |-> <<<<[field11 |-> "3"]>>>> ]
                      >>,
                      <<
                        [ indexedArg186 \in {1} |-> <<<<[field11 |-> "1"]>>>> ],
                        [ indexedArg187 \in {2} |-> <<<<[field11 |-> "2"]>>>> ],
                        [ indexedArg188 \in {3} |-> <<<<[field11 |-> "3"]>>>> ]
                      >>,
                      <<
                        [ indexedArg189 \in {1} |-> <<<<[field11 |-> "1"]>>>> ],
                        [ indexedArg190 \in {2} |-> <<<<[field11 |-> "2"]>>>> ],
                        [ indexedArg191 \in {3} |-> <<<<[field11 |-> "3"]>>>> ]
                      >> }:
                      parameter6
                  IN
                  Tail(<<
                    [ indexedArg192 \in {1} |-> <<<<[field11 |-> "1"]>>>> ], [
                      indexedArg193 \in {2} |->
                        <<<<[field11 |-> "2"]>>>>
                    ], [ indexedArg194 \in {3} |-> <<<<[field11 |-> "3"]>>>> ]
                  >>)))[
                    step
                  ][
                    1
                  ][
                    1
                  ]
                IN
                Head(<<
                  <<
                    [field4 |-> "1",
                      field5 |-> [ indexedArg195 \in {1} |-> "value1_OF_MODEL" ],
                      field6 |-> "1"], [field7 |->
                        [field8 |-> "value1_OF_MODEL",
                          field9 |-> "1",
                          field10 |-> "value1_OF_MODEL"]], 1
                  >>, <<
                    [field4 |-> "2",
                      field5 |-> [ indexedArg196 \in {2} |-> "value2_OF_MODEL" ],
                      field6 |-> "2"], [field7 |->
                        [field8 |-> "value2_OF_MODEL",
                          field9 |-> "2",
                          field10 |-> "value2_OF_MODEL"]], 2
                  >>, <<
                    [field4 |-> "3",
                      field5 |-> [ indexedArg197 \in {3} |-> "value3_OF_MODEL" ],
                      field6 |-> "3"], [field7 |->
                        [field8 |-> "value3_OF_MODEL",
                          field9 |-> "3",
                          field10 |-> "value3_OF_MODEL"]], 3
                  >>
                >>))
                  \in { <<
                      [field4 |-> "1",
                        field5 |->
                          [ indexedArg198 \in {1} |-> "value1_OF_MODEL" ],
                        field6 |-> "1"], [field7 |->
                          [field8 |-> "value1_OF_MODEL",
                            field9 |-> "1",
                            field10 |-> "value1_OF_MODEL"]], 1
                    >>,
                    <<
                      [field4 |-> "2",
                        field5 |->
                          [ indexedArg199 \in {2} |-> "value2_OF_MODEL" ],
                        field6 |-> "2"], [field7 |->
                          [field8 |-> "value2_OF_MODEL",
                            field9 |-> "2",
                            field10 |-> "value2_OF_MODEL"]], 2
                    >>,
                    <<
                      [field4 |-> "3",
                        field5 |->
                          [ indexedArg200 \in {3} |-> "value3_OF_MODEL" ],
                        field6 |-> "3"], [field7 |->
                          [field8 |-> "value3_OF_MODEL",
                            field9 |-> "3",
                            field10 |-> "value3_OF_MODEL"]], 3
                    >> }
              IN
              FALSE
                -> <<<<TRUE, <<1>>>>, <<FALSE, <<2>>>>, <<TRUE, <<3>>>>>>)))[
              1
            ]] EXCEPT
          !["field2"] = step
      ][
        "field3"
      ]
        <=> FALSE
        -> <<
          <<1, "value1_OF_MODEL">>, <<2, "value2_OF_MODEL">>, <<
            3, "value3_OF_MODEL"
          >>
        >>
      [] OTHER
        -> <<
          <<1, "value1_OF_MODEL">>, <<2, "value2_OF_MODEL">>, <<
            3, "value3_OF_MODEL"
          >>
        >>))) EXCEPT
      ![1] = 1
  ][
    2
  ], <<
    <<<<1, "value1_OF_MODEL">>>>, <<<<2, "value2_OF_MODEL">>>>, <<
      <<3, "value3_OF_MODEL">>
    >>
  >>)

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
