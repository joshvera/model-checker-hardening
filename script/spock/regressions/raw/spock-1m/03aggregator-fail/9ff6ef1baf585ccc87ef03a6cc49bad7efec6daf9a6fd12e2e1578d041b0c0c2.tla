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
  @type: ((Set(Bool), { field23: <<{ field24: MODEL, field25: Str, field26: Bool }>> }, Str) => Bool);
*)
Act103(actionArg100, actionArg101, actionArg102) ==
  var0'
    = (CHOOSE bound104 \in {var0}:
      (IF (label105(bound104) ::
        (CHOOSE bound106 \in {(IF ~((LET (*
          @type: (() => Seq((MODEL -> MODEL)));
        *)
        LocalOp107 ==
          (Head((Tail((CASE <<
              (Head((CASE (CHOOSE bound108 \in {[field45 |->
                    [
                      [field44 |->
                          <<
                            [
                              terminalArg109 \in { TRUE, FALSE } |->
                                [
                                  terminalArg110 \in { "1", "2", "3" } |->
                                    FALSE
                                ]
                            ]
                          >>] EXCEPT
                        !["field44"] =
                          <<
                            [
                              terminalArg111 \in { TRUE, FALSE } |->
                                [
                                  terminalArg112 \in { "1", "2", "3" } |->
                                    FALSE
                                ]
                            ]
                          >>
                    ]][
                  "field45"
                ][
                  "field44"
                ][
                  1
                ][
                  (1073741824
                    <= (CASE IsFiniteSet((DOMAIN (<<TRUE, FALSE>>)))
                        -> CHOOSE bound113 \in { <<
                            <<{ "1", "2", "3" }>>, <<<<"1">>, <<"2">>, <<"3">>>>,
                            actionArg102, FALSE, 1
                          >>,
                          <<
                            <<{ "1", "2", "3" }>>, <<<<"1">>, <<"2">>, <<"3">>>>,
                            "", FALSE, 1
                          >> }:
                          FALSE => FALSE
                      [] 1 * 1 <= <<1>>[1]
                        -> (Head(<<
                          [
                            indexedArg114 \in {"value1_OF_MODEL"} |->
                              <<<<{"1"}>>, <<<<"1">>>>, "1", TRUE, 1>>
                          ], [
                            indexedArg115 \in {"value2_OF_MODEL"} |->
                              <<<<{"2"}>>, <<<<"2">>>>, "2", FALSE, 2>>
                          ], [
                            indexedArg116 \in {"value3_OF_MODEL"} |->
                              <<<<{"3"}>>, <<<<"3">>>>, "3", TRUE, 3>>
                          ]
                        >>))[
                          (CASE FALSE -> var0)
                        ]
                      [] FALSE <=> FALSE => Head(<<TRUE, FALSE>>)
                        -> [
                          <<
                            <<{ "1", "2", "3" }>>, <<<<"1">>, <<"2">>, <<"3">>>>,
                            actionArg102, FALSE, 1
                          >> EXCEPT
                            ![4] = 1 < 1
                        ]
                      [] "default_OF_MODEL" = bound104
                        => IsFiniteSet({ "1", "2", "3" })
                        -> <<
                          <<{ "1", "2", "3" }>>, <<<<"1">>, <<"2">>, <<"3">>>>, "",
                          FALSE, 1
                        >>
                      [] OTHER
                        -> IF <<TRUE, FALSE>>[1]
                        THEN Head(<<
                          <<<<{"1"}>>, <<<<"1">>>>, "1", TRUE, 1>>, <<
                            <<{"2"}>>, <<<<"2">>>>, "2", FALSE, 2
                          >>, <<<<{"3"}>>, <<<<"3">>>>, "3", TRUE, 3>>
                        >>)
                        ELSE [
                          terminalArg117 \in
                            { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                            <<
                              <<{ "1", "2", "3" }>>, <<
                                <<"1">>, <<"2">>, <<"3">>
                              >>, actionArg102, FALSE, 1
                            >>
                        ][
                          var0
                        ])[
                      5
                    ])
                ]}:
                  <<
                    (CHOOSE bound118 \in {(Tail(<<
                      [field46 |-> TRUE,
                        field47 |->
                          [field48 |-> "1",
                            field49 |-> 1,
                            field50 |-> "value1_OF_MODEL"]], [field46 |-> FALSE,
                        field47 |->
                          [field48 |-> "2",
                            field49 |-> 2,
                            field50 |-> "value2_OF_MODEL"]], [field46 |-> TRUE,
                        field47 |->
                          [field48 |-> "3",
                            field49 |-> 3,
                            field50 |-> "value3_OF_MODEL"]]
                    >>)
                      \in { (label119(bound108) ::
                          <<
                            [field46 |-> TRUE,
                              field47 |->
                                [field48 |-> "1",
                                  field49 |-> 1,
                                  field50 |-> "value1_OF_MODEL"]], [field46 |->
                                FALSE,
                              field47 |->
                                [field48 |-> "2",
                                  field49 |-> 2,
                                  field50 |-> "value2_OF_MODEL"]], [field46 |->
                                TRUE,
                              field47 |->
                                [field48 |-> "3",
                                  field49 |-> 3,
                                  field50 |-> "value3_OF_MODEL"]]
                          >>),
                        <<
                          [field46 |-> TRUE,
                            field47 |->
                              [field48 |-> "1",
                                field49 |-> 1,
                                field50 |-> "value1_OF_MODEL"]], [field46 |->
                              FALSE,
                            field47 |->
                              [field48 |-> "2",
                                field49 |-> 2,
                                field50 |-> "value2_OF_MODEL"]], [field46 |->
                              TRUE,
                            field47 |->
                              [field48 |-> "3",
                                field49 |-> 3,
                                field50 |-> "value3_OF_MODEL"]]
                        >> })}:
                      bound118), (\A q120 \in { (-(-(label121(bound108) :: 1))),
                      (label122(bound108) ::
                        [field51 |-> <<1>>]["field51"][(1 * 1)]),
                      (Cardinality({(CASE FALSE
                          -> <<"", [field52 |-> "default_OF_MODEL"], FALSE>>
                        [] FALSE
                          -> <<actionArg102, [field52 |-> bound104], FALSE>>
                        [] OTHER -> <<"", [field52 |-> var0], FALSE>>)})),
                      ((1 \div 1)
                        ^ [field54 |-> 1,
                          field55 |-> 1,
                          field56 |-> <<1, [field53 |-> "default_OF_MODEL"], 1>>][
                          "field55"
                        ]
                        % Len((SubSeq(<<"1">>, 1, 1)))),
                      15,
                      65536 }:
                      TRUE <=> ~FALSE), (IF <<(IsFiniteSet({1}))>>[
                      [
                        terminalArg123 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          [field57 |-> actionArg102, field58 |-> 1]
                      ][
                        bound104
                      ][
                        "field58"
                      ]
                    ]
                    THEN (CASE FALSE
                          -> (CHOOSE bound124 \in { 1, 2, 3 }: FALSE) > -1
                        [] (label125(bound108) :: 1)
                          <= Len(<<
                            {[field59 |-> 1, field60 |-> 1]}, {[field59 |-> 2,
                              field60 |-> 2]}, {[field59 |-> 3, field60 |-> 3]}
                          >>)
                          -> <<FALSE, FALSE, <<[field61 |-> 1]>>>>
                              /= <<FALSE, FALSE, <<[field61 |-> 1]>>>>)
                    ELSE FALSE), FALSE, FALSE, FALSE
                  >>[
                    1
                  ])[
                  ""
                ]
                  -> [field41 |->
                      <<
                        {[field37 |-> "1",
                          field38 |-> TRUE,
                          field39 |-> "1",
                          field40 |-> 1]}, {[field37 |-> "2",
                          field38 |-> FALSE,
                          field39 |-> "2",
                          field40 |-> 2]}, {[field37 |-> "3",
                          field38 |-> TRUE,
                          field39 |-> "3",
                          field40 |-> 3]}
                      >>,
                    field42 |-> FALSE,
                    field43 |-> <<<<TRUE>>, <<FALSE>>>>])[
                "field41"
              ])), 1, FALSE
            >>[
              3
            ]
              -> <<
                <<
                  <<
                    [
                      indexedArg126 \in {"value1_OF_MODEL"} |->
                        "value1_OF_MODEL"
                    ]
                  >>
                >>, <<
                  <<
                    [
                      indexedArg127 \in {"value2_OF_MODEL"} |->
                        "value2_OF_MODEL"
                    ]
                  >>
                >>
              >>)))))[
            1
          ]
        IN
        <<
          [field32 |-> actionArg102,
            field33 |-> 1,
            field34 |-> "",
            field35 |-> bound104,
            field36 |->
              [field27 |-> FALSE,
                field28 |-> 1,
                field29 |-> <<1, 2, 3>>,
                field30 |-> 1,
                field31 |-> FALSE]], <<
            <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
          >>
        >>)[
          1
        ][
          "field33"
        ]
          <= 1)
        THEN 1
        ELSE 1)}:
          FALSE))
        >= 1
      THEN FALSE
      ELSE FALSE)
        <=> FALSE)

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = <<
        [field62 |-> FALSE, field63 |-> "default_OF_MODEL", field64 |-> 1], { <<
            1
          >>,
          <<2>>,
          <<3>> }
      >>[
        1
      ][
        "field63"
      ]
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((\E actionParam128 \in { (~(\E q129 \in {(IF [
          (CASE label130 ::
              ((([
                  (LET (*
                    @type: ((<<MODEL>>, Bool, Set((MODEL -> { field65: MODEL, field66: MODEL, field67: Str, field68: Bool })), Set(Str)) => MODEL);
                  *)
                  LocalOp135(parameter131, parameter132, parameter133, parameter134) ==
                    var0
                  IN
                  LET (*
                    @type: (() => Seq(MODEL));
                  *)
                  LocalOp136 ==
                    CASE (CHOOSE bound137 \in {
                          filtered138 \in
                            {[
                              (label139 ::
                                (IF { [
                                    (CHOOSE bound140 \in {[
                                      indexedArg141 \in
                                        {[field73 |-> "1",
                                          field74 |-> "value1_OF_MODEL",
                                          field75 |-> TRUE]} |->
                                        "value1_OF_MODEL"
                                    ]}:
                                      FALSE) EXCEPT
                                      ![Head(<<
                                        [field73 |-> "1",
                                          field74 |-> "value1_OF_MODEL",
                                          field75 |-> TRUE]
                                      >>)] =
                                        var0
                                  ],
                                  [
                                    terminalArg142 \in
                                      {[field73 |-> "1",
                                        field74 |-> "value1_OF_MODEL",
                                        field75 |-> TRUE]} |->
                                      var0
                                  ],
                                  (label143 ::
                                    [
                                      terminalArg144 \in
                                        {[field73 |-> "1",
                                          field74 |-> "value1_OF_MODEL",
                                          field75 |-> TRUE]} |->
                                        "default_OF_MODEL"
                                    ]),
                                  [
                                    arg145 \in
                                      {[field73 |-> "",
                                        field74 |-> var0,
                                        field75 |-> FALSE]} |->
                                      "default_OF_MODEL"
                                  ],
                                  (CHOOSE bound146 \in {
                                    ([
                                      terminalArg148 \in
                                        {[field73 |-> "1",
                                          field74 |-> "value1_OF_MODEL",
                                          field75 |-> TRUE]} |->
                                        var0
                                    ]):
                                      mapped147 \in {1}
                                  }:
                                    label149(bound146) :: FALSE),
                                  [
                                    (LET (*
                                      @type: (() => (MODEL -> Seq(Str)));
                                    *)
                                    LocalOp150 ==
                                      [
                                        terminalArg151 \in {"value1_OF_MODEL"} |->
                                          <<"1">>
                                      ]
                                    IN
                                    [
                                      terminalArg152 \in
                                        {[field73 |-> "1",
                                          field74 |-> "value1_OF_MODEL",
                                          field75 |-> TRUE]} |->
                                        "default_OF_MODEL"
                                    ]) EXCEPT
                                      ![[field73 |-> "",
                                        field74 |-> var0,
                                        field75 |-> FALSE]] =
                                        var0
                                  ],
                                  (CHOOSE bound153 \in {<<
                                    [
                                      indexedArg154 \in
                                        {[field73 |-> "1",
                                          field74 |-> "value1_OF_MODEL",
                                          field75 |-> TRUE]} |->
                                        "value1_OF_MODEL"
                                    ]
                                  >>}:
                                    FALSE)[
                                    [field76 |-> 1]["field76"]
                                  ] }
                                  = [{ (Head(<<
                                      [field73 |-> "1",
                                        field74 |-> "value1_OF_MODEL",
                                        field75 |-> TRUE]
                                    >>)),
                                    <<
                                      [field73 |-> "1",
                                        field74 |-> "value1_OF_MODEL",
                                        field75 |-> TRUE]
                                    >>[
                                      1
                                    ],
                                    (label155 ::
                                      [field73 |-> "",
                                        field74 |-> "default_OF_MODEL",
                                        field75 |-> FALSE]),
                                    [
                                      [field73 |-> "",
                                        field74 |-> var0,
                                        field75 |-> FALSE] EXCEPT
                                        !["field74"] = "default_OF_MODEL"
                                    ],
                                    <<
                                      [field77 |-> var0,
                                        field78 |->
                                          [field79 |-> FALSE,
                                            field80 |-> "default_OF_MODEL"],
                                        field81 |-> {1},
                                        field82 |->
                                          [ terminalArg156 \in {TRUE} |-> 1 ]], [field73 |->
                                          "",
                                        field74 |-> var0,
                                        field75 |-> FALSE]
                                    >>[
                                      2
                                    ],
                                    [field73 |-> "",
                                      field74 |-> "default_OF_MODEL",
                                      field75 |-> FALSE] }
                                    -> { var0,
                                      (label157 :: var0),
                                      var0,
                                      var0,
                                      "model158_OF_MODEL" }]
                                THEN [
                                  [field83 |->
                                      [
                                        terminalArg159 \in { "1", "2", "3" } |->
                                          [field71 |-> <<"default_OF_MODEL">>,
                                            field72 |->
                                              [
                                                terminalArg160 \in
                                                  { [field69 |-> "1",
                                                      field70 |->
                                                        <<<<1, "1", "1">>>>],
                                                    [field69 |-> "2",
                                                      field70 |->
                                                        <<<<2, "2", "2">>>>],
                                                    [field69 |-> "3",
                                                      field70 |->
                                                        <<<<3, "3", "3">>>>] } |->
                                                  <<
                                                    FALSE, [
                                                      terminalArg161 \in {"1"} |->
                                                        <<
                                                          1, "", var0, "default_OF_MODEL"
                                                        >>
                                                    ]
                                                  >>
                                              ]]
                                      ]][
                                    "field83"
                                  ] EXCEPT
                                    ![label162 ::
                                      (CHOOSE bound163 \in { "1", "2", "3" }:
                                        FALSE)] =
                                      CHOOSE bound164 \in { [field71 |->
                                            <<var0>>,
                                          field72 |->
                                            [
                                              terminalArg165 \in
                                                { [field69 |-> "1",
                                                    field70 |->
                                                      <<<<1, "1", "1">>>>],
                                                  [field69 |-> "2",
                                                    field70 |->
                                                      <<<<2, "2", "2">>>>],
                                                  [field69 |-> "3",
                                                    field70 |->
                                                      <<<<3, "3", "3">>>>] } |->
                                                <<
                                                  FALSE, [
                                                    terminalArg166 \in {"1"} |->
                                                      <<
                                                        1, "", "default_OF_MODEL",
                                                        var0
                                                      >>
                                                  ]
                                                >>
                                            ]],
                                        [field71 |-> <<"default_OF_MODEL">>,
                                          field72 |->
                                            [
                                              terminalArg167 \in
                                                { [field69 |-> "1",
                                                    field70 |->
                                                      <<<<1, "1", "1">>>>],
                                                  [field69 |-> "2",
                                                    field70 |->
                                                      <<<<2, "2", "2">>>>],
                                                  [field69 |-> "3",
                                                    field70 |->
                                                      <<<<3, "3", "3">>>>] } |->
                                                <<
                                                  FALSE, [
                                                    terminalArg168 \in {"1"} |->
                                                      <<
                                                        1, "", var0, "default_OF_MODEL"
                                                      >>
                                                  ]
                                                >>
                                            ]] }:
                                        [
                                          terminalArg169 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            [
                                              terminalArg170 \in
                                                { <<"value1_OF_MODEL">>,
                                                  <<"value2_OF_MODEL">> } |->
                                                ""
                                            ]
                                        ]
                                          /= [
                                            terminalArg171 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              [
                                                terminalArg172 \in
                                                  { <<"value1_OF_MODEL">>,
                                                    <<"value2_OF_MODEL">> } |->
                                                  ""
                                              ]
                                          ]
                                ][
                                  (Head((Head((Head(<<
                                    <<<<"1">>>>, <<<<"2">>>>, <<<<"3">>>>
                                  >>))))))
                                ]
                                ELSE [
                                  <<
                                    <<
                                      [field84 |->
                                          [field71 |-> <<"value1_OF_MODEL">>,
                                            field72 |->
                                              [
                                                indexedArg173 \in
                                                  {[field69 |-> "1",
                                                    field70 |->
                                                      <<<<1, "1", "1">>>>]} |->
                                                  <<
                                                    TRUE, [
                                                      indexedArg174 \in {"1"} |->
                                                        <<
                                                          1, "1", "value1_OF_MODEL",
                                                          "value1_OF_MODEL"
                                                        >>
                                                    ]
                                                  >>
                                              ]]], "1"
                                    >>, <<
                                      [field84 |->
                                          [field71 |-> <<"value2_OF_MODEL">>,
                                            field72 |->
                                              [
                                                indexedArg175 \in
                                                  {[field69 |-> "2",
                                                    field70 |->
                                                      <<<<2, "2", "2">>>>]} |->
                                                  <<
                                                    FALSE, [
                                                      indexedArg176 \in {"2"} |->
                                                        <<
                                                          2, "2", "value2_OF_MODEL",
                                                          "value2_OF_MODEL"
                                                        >>
                                                    ]
                                                  >>
                                              ]]], "2"
                                    >>, <<
                                      [field84 |->
                                          [field71 |-> <<"value3_OF_MODEL">>,
                                            field72 |->
                                              [
                                                indexedArg177 \in
                                                  {[field69 |-> "3",
                                                    field70 |->
                                                      <<<<3, "3", "3">>>>]} |->
                                                  <<
                                                    TRUE, [
                                                      indexedArg178 \in {"3"} |->
                                                        <<
                                                          3, "3", "value3_OF_MODEL",
                                                          "value3_OF_MODEL"
                                                        >>
                                                    ]
                                                  >>
                                              ]]], "3"
                                    >>
                                  >>[
                                    1
                                  ][
                                    1
                                  ] EXCEPT
                                    !["field84"] =
                                      [field86 |->
                                          [field85 |->
                                              [field71 |-> <<var0>>,
                                                field72 |->
                                                  [
                                                    terminalArg179 \in
                                                      { [field69 |-> "1",
                                                          field70 |->
                                                            <<<<1, "1", "1">>>>],
                                                        [field69 |-> "2",
                                                          field70 |->
                                                            <<<<2, "2", "2">>>>],
                                                        [field69 |-> "3",
                                                          field70 |->
                                                            <<<<3, "3", "3">>>>]
                                                      } |->
                                                      <<
                                                        FALSE, [
                                                          terminalArg180 \in
                                                            { "1", "2", "3" } |->
                                                            <<
                                                              1, "", "default_OF_MODEL",
                                                              var0
                                                            >>
                                                        ]
                                                      >>
                                                  ]]]][
                                        "field86"
                                      ][
                                        "field85"
                                      ]
                                ][
                                  "field84"
                                ])[
                                  "field72"
                                ]) EXCEPT
                                ![[field69 |-> "",
                                  field70 |-> <<<<1, "", "">>>>]] =
                                  (CASE <<TRUE>>[1]
                                      -> (CASE CHOOSE bound181 \in { (CHOOSE bound182 \in
                                          { TRUE, FALSE }:
                                            bound182),
                                          (1 <= 1),
                                          (FALSE <=> FALSE),
                                          (IF FALSE THEN FALSE ELSE FALSE) }:
                                          bound181
                                          -> [
                                            arg183 \in { 1, 1 } |->
                                              [field103 |->
                                                  [field95 |->
                                                      [field88 |->
                                                          [
                                                            terminalArg184 \in
                                                              { TRUE, FALSE } |->
                                                              FALSE
                                                          ],
                                                        field89 |-> arg183,
                                                        field90 |->
                                                          <<"default_OF_MODEL">>],
                                                    field96 |->
                                                      { <<1>>, <<2>>, <<3>> },
                                                    field97 |->
                                                      [
                                                        terminalArg185 \in
                                                          { <<
                                                              [field87 |->
                                                                  <<
                                                                    "value1_OF_MODEL"
                                                                  >>]
                                                            >>,
                                                            <<
                                                              [field87 |->
                                                                  <<
                                                                    "value2_OF_MODEL"
                                                                  >>]
                                                            >> } |->
                                                          <<
                                                            FALSE, [
                                                              terminalArg186 \in
                                                                { "1", "2", "3" } |->
                                                                <<
                                                                  1, "", var0, "default_OF_MODEL"
                                                                >>
                                                            ]
                                                          >>
                                                      ],
                                                    field98 |->
                                                      <<
                                                        [field91 |-> FALSE,
                                                          field92 |-> var0,
                                                          field93 |-> arg183,
                                                          field94 |-> FALSE]
                                                      >>,
                                                    field99 |-> "",
                                                    field100 |-> FALSE],
                                                field104 |->
                                                  <<
                                                    <<"value1_OF_MODEL", "1">>, <<
                                                      "value2_OF_MODEL", "2"
                                                    >>, <<
                                                      "value3_OF_MODEL", "3"
                                                    >>
                                                  >>,
                                                field105 |->
                                                  [field101 |-> <<1, 2, 3>>,
                                                    field102 |-> FALSE]][
                                                "field103"
                                              ]
                                          ][
                                            (IF FALSE
                                            THEN [field106 |-> "",
                                              field107 |-> { 1, 2, 3 },
                                              field108 |->
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" },
                                              field109 |-> { 1, 2, 3 },
                                              field110 |->
                                                <<
                                                  1, 1, <<
                                                    "default_OF_MODEL", var0, 1
                                                  >>, "default_OF_MODEL", 1, <<
                                                    var0
                                                  >>, 1
                                                >>,
                                              field111 |-> 1]
                                            ELSE [field106 |-> "",
                                              field107 |-> { 1, 2, 3 },
                                              field108 |->
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" },
                                              field109 |-> { 1, 2, 3 },
                                              field110 |->
                                                <<
                                                  1, 1, <<
                                                    "default_OF_MODEL", var0, 1
                                                  >>, "default_OF_MODEL", 1, <<
                                                    var0
                                                  >>, 1
                                                >>,
                                              field111 |-> 1])[
                                              "field111"
                                            ]
                                          ]
                                        [] OTHER
                                          -> [field95 |->
                                              [field88 |->
                                                  [
                                                    terminalArg187 \in
                                                      { TRUE, FALSE } |->
                                                      FALSE
                                                  ],
                                                field89 |-> 1,
                                                field90 |->
                                                  <<"default_OF_MODEL">>],
                                            field96 |-> { <<1>>, <<2>>, <<3>> },
                                            field97 |->
                                              [
                                                terminalArg188 \in
                                                  { <<
                                                      [field87 |->
                                                          <<"value1_OF_MODEL">>]
                                                    >>,
                                                    <<
                                                      [field87 |->
                                                          <<"value2_OF_MODEL">>]
                                                    >> } |->
                                                  <<
                                                    FALSE, [
                                                      terminalArg189 \in
                                                        { "1", "2", "3" } |->
                                                        <<
                                                          1, "", var0, "default_OF_MODEL"
                                                        >>
                                                    ]
                                                  >>
                                              ],
                                            field98 |->
                                              <<
                                                [field91 |-> FALSE,
                                                  field92 |-> var0,
                                                  field93 |-> 1,
                                                  field94 |-> FALSE]
                                              >>,
                                            field99 |-> "",
                                            field100 |-> FALSE])[
                                        "field97"
                                      ]
                                    [] OTHER
                                      -> Head(<<
                                        [
                                          indexedArg190 \in
                                            {<<
                                              [field87 |-> <<"value1_OF_MODEL">>]
                                            >>} |->
                                            <<
                                              TRUE, [
                                                indexedArg191 \in {"1"} |->
                                                  <<
                                                    1, "1", "value1_OF_MODEL", "value1_OF_MODEL"
                                                  >>
                                              ]
                                            >>
                                        ], [
                                          indexedArg192 \in
                                            {<<
                                              [field87 |-> <<"value2_OF_MODEL">>]
                                            >>} |->
                                            <<
                                              FALSE, [
                                                indexedArg193 \in {"2"} |->
                                                  <<
                                                    2, "2", "value2_OF_MODEL", "value2_OF_MODEL"
                                                  >>
                                              ]
                                            >>
                                        ], [
                                          indexedArg194 \in
                                            {<<
                                              [field87 |-> <<"value3_OF_MODEL">>]
                                            >>} |->
                                            <<
                                              TRUE, [
                                                indexedArg195 \in {"3"} |->
                                                  <<
                                                    3, "3", "value3_OF_MODEL", "value3_OF_MODEL"
                                                  >>
                                              ]
                                            >>
                                        ]
                                      >>))[
                                    (LET (*
                                      @type: ((Set(Int), (<<<<MODEL, Bool>>, (MODEL -> MODEL), { field112: Str, field113: MODEL, field114: Str }>> -> Str)) => Bool);
                                    *)
                                    LocalOp198(parameter196, parameter197) ==
                                      [
                                          terminalArg199 \in { 1, 2, 3 } |->
                                            <<
                                              <<
                                                <<
                                                  [
                                                    indexedArg200 \in {"1"} |->
                                                      TRUE
                                                  ]
                                                >>
                                              >>, <<
                                                <<
                                                  [
                                                    indexedArg201 \in {"2"} |->
                                                      FALSE
                                                  ]
                                                >>
                                              >>, <<
                                                <<
                                                  [
                                                    indexedArg202 \in {"3"} |->
                                                      TRUE
                                                  ]
                                                >>
                                              >>
                                            >>
                                        ][
                                          (IF FALSE THEN 1 ELSE 1)
                                        ][
                                          1
                                        ]
                                          /= <<
                                            <<
                                              [
                                                terminalArg203 \in
                                                  { [field115 |->
                                                        "value1_OF_MODEL",
                                                      field116 |->
                                                        "value1_OF_MODEL"],
                                                    [field115 |->
                                                        "value2_OF_MODEL",
                                                      field116 |->
                                                        "value2_OF_MODEL"] } |->
                                                  "default_OF_MODEL"
                                              ], <<
                                                <<
                                                  [
                                                    indexedArg204 \in {"1"} |->
                                                      TRUE
                                                  ], [
                                                    indexedArg205 \in {"2"} |->
                                                      FALSE
                                                  ], [
                                                    indexedArg206 \in {"3"} |->
                                                      TRUE
                                                  ]
                                                >>
                                              >>, [
                                                terminalArg207 \in
                                                  { <<"1">>, <<"2">>, <<"3">> } |->
                                                  var0
                                              ], { <<TRUE>>, <<FALSE>> }
                                            >>[
                                              2
                                            ][
                                              1
                                            ]
                                          >>
                                        /\ (TRUE /\ FALSE)
                                    IN
                                    (LET (*
                                      @type: (() => { field117: <<{ field87: Seq(MODEL) }>>, field118: Bool });
                                    *)
                                    LocalOp208 ==
                                      CHOOSE bound209 \in Head(<<>>):
                                        IsFiniteSet({ <<
                                            <<{"value1_OF_MODEL"}>>, [
                                              terminalArg210 \in {1} |->
                                                <<"", 1>>
                                            ]
                                          >>,
                                          <<
                                            <<{"value1_OF_MODEL"}>>, [
                                              terminalArg211 \in {1} |->
                                                <<"", 1>>
                                            ]
                                          >>,
                                          <<
                                            <<{"value1_OF_MODEL"}>>, [
                                              terminalArg212 \in {1} |->
                                                <<"", 1>>
                                            ]
                                          >>,
                                          <<
                                            <<{"value1_OF_MODEL"}>>, [
                                              terminalArg213 \in {1} |->
                                                <<"", 1>>
                                            ]
                                          >>,
                                          <<
                                            <<{"value1_OF_MODEL"}>>, [
                                              terminalArg214 \in {1} |->
                                                <<"", 1>>
                                            ]
                                          >> })
                                    IN
                                    LET (*
                                      @type: ((Int, Seq(Int), Set({ field119: Bool })) => MODEL);
                                    *)
                                    LocalOp218(parameter215, parameter216, parameter217) ==
                                      LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp219 == FALSE
                                      IN
                                      LET (*
                                        @type: (() => MODEL);
                                      *)
                                      LocalOp220 == "default_OF_MODEL"
                                      IN
                                      var0
                                    IN
                                    LET (*
                                      @type: (() => { field117: <<{ field87: Seq(MODEL) }>>, field118: Bool });
                                    *)
                                    LocalOp221 ==
                                      [field117 |->
                                          <<
                                            [field87 |->
                                                <<
                                                  "value1_OF_MODEL", "value2_OF_MODEL"
                                                >>]
                                          >>,
                                        field118 |-> FALSE]
                                    IN
                                    [field117 |->
                                        <<
                                          [field87 |->
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>]
                                        >>,
                                      field118 |-> FALSE])[
                                      "field117"
                                    ])
                                  ]
                            ][
                              [field69 |-> "", field70 |-> <<<<1, "", "">>>>]
                            ][
                              2
                            ]}:
                            FALSE
                        }:
                          FALSE)
                          /= [
                            terminalArg222 \in { "1", "2", "3" } |->
                              <<1, "", "default_OF_MODEL", var0>>
                          ]
                        -> <<"value1_OF_MODEL", "value2_OF_MODEL">>
                  IN
                  <<"value1_OF_MODEL", "value2_OF_MODEL">>) EXCEPT
                    ![1] = "default_OF_MODEL"
                ]
                  /= <<"value1_OF_MODEL", "value2_OF_MODEL">>
                  <=> FALSE)
                  <=> FALSE))
              -> <<TRUE, FALSE>>
            [] FALSE -> <<TRUE, FALSE>>
            [] FALSE -> <<TRUE, FALSE>>
            [] OTHER -> <<TRUE, FALSE>>) EXCEPT
            ![1] = FALSE
        ][
          1
        ]
        THEN ""
        ELSE "")}:
          FALSE)),
        FALSE,
        FALSE,
        FALSE,
        FALSE,
        FALSE,
        FALSE }:
        step < 5
          /\ var0' = "default_OF_MODEL"
          /\ step' = step + 1
          /\ FALSE)
      \/ (\E actionParam223 \in CASE CHOOSE bound224 \in { TRUE, FALSE }:
          bound224
          -> { { { "default_OF_MODEL",
                (IF (LET (*
                  @type: ((MODEL) => (Int -> Seq(Bool)));
                *)
                LocalOp226(parameter225) ==
                  CASE Head((Tail((SubSeq((label227 ::
                      (<<>>
                        \o (CHOOSE bound228 \in {<<
                          "default_OF_MODEL", <<TRUE>>
                        >>}:
                          FALSE)[
                          2
                        ])), (-(label229 ::
                      (LET (*
                        @type: (((Seq(MODEL) -> Str), (Str -> Str), (Seq((Str -> Int)) -> <<Str>>)) => Int);
                      *)
                      LocalOp233(parameter230, parameter231, parameter232) ==
                        Cardinality((CASE CHOOSE bound234 \in <<
                            <<{TRUE}>>, [field120 |-> <<parameter225>>,
                              field121 |-> var0,
                              field122 |-> 1,
                              field123 |-> <<"value1_OF_MODEL">>,
                              field124 |-> <<"value1_OF_MODEL">>,
                              field125 |-> FALSE]
                          >>[
                            1
                          ][
                            1
                          ]:
                            bound234
                            -> {[
                              indexedArg235 \in
                                {[ indexedArg236 \in {TRUE} |-> {1} ]} |->
                                [ indexedArg237 \in {"value1_OF_MODEL"} |-> 1 ]
                            ]}))
                      IN
                      1))), 1)))))
                      -> [ terminalArg238 \in {1} |-> <<TRUE>> ]
                IN
                [ terminalArg239 \in {1} |-> <<TRUE>> ])[
                  1
                ][
                  1
                ]
                  <=> FALSE
                THEN "default_OF_MODEL"
                ELSE var0),
                "default_OF_MODEL" },
              { "value1_OF_MODEL", "value2_OF_MODEL" },
              { "value1_OF_MODEL", "value2_OF_MODEL" } },
            { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
            { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
            { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } }:
        step < 5 /\ var0' = "default_OF_MODEL" /\ step' = step + 1))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Len([
    <<
      3, [
        arg1 \in {FALSE} |->
          IF (label2(arg1) ::
            (CASE (CASE CASE label3 :: arg1
                    -> step
                      - (IF (arg1
                          \/ (label4 ::
                            (Append(<<>>, (\A q5 \in { [field4 |-> var0,
                                field5 |->
                                  [field6 |-> <<arg1, FALSE, step>>,
                                    field7 |->
                                      [
                                        terminalArg6 \in { "1", "2", "3" } |->
                                          "default_OF_MODEL"
                                      ]],
                                field8 |-> <<TRUE, FALSE>>,
                                field9 |->
                                  [
                                    terminalArg7 \in { {1}, {2}, {3} } |->
                                      { "value1_OF_MODEL", "value2_OF_MODEL" }
                                  ]],
                              (label8 ::
                                (IF <<var0>>
                                  = <<
                                    <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  >>[
                                    1
                                  ]
                                THEN [field10 |->
                                    <<
                                      <<
                                        [field4 |-> "value1_OF_MODEL",
                                          field5 |->
                                            [field6 |-> <<TRUE, TRUE, 1>>,
                                              field7 |->
                                                [
                                                  indexedArg9 \in {"1"} |->
                                                    "value1_OF_MODEL"
                                                ]],
                                          field8 |-> <<TRUE>>,
                                          field9 |->
                                            [
                                              indexedArg10 \in {{1}} |->
                                                {"value1_OF_MODEL"}
                                            ]], [field4 |-> "value2_OF_MODEL",
                                          field5 |->
                                            [field6 |-> <<FALSE, FALSE, 2>>,
                                              field7 |->
                                                [
                                                  indexedArg11 \in {"2"} |->
                                                    "value2_OF_MODEL"
                                                ]],
                                          field8 |-> <<FALSE>>,
                                          field9 |->
                                            [
                                              indexedArg12 \in {{2}} |->
                                                {"value2_OF_MODEL"}
                                            ]], [field4 |-> "value3_OF_MODEL",
                                          field5 |->
                                            [field6 |-> <<TRUE, TRUE, 3>>,
                                              field7 |->
                                                [
                                                  indexedArg13 \in {"3"} |->
                                                    "value3_OF_MODEL"
                                                ]],
                                          field8 |-> <<TRUE>>,
                                          field9 |->
                                            [
                                              indexedArg14 \in {{3}} |->
                                                {"value3_OF_MODEL"}
                                            ]]
                                      >>, <<<<"1", 1>>, <<"2", 2>>, <<"3", 3>>>>
                                    >>][
                                  "field10"
                                ][
                                  1
                                ]
                                ELSE LET (*
                                  @type: (((Int -> ({ field11: MODEL } -> <<MODEL>>))) => Seq({ field4: MODEL, field5: { field6: <<Bool, Bool, Int>>, field7: (Str -> MODEL) }, field8: Seq(Bool), field9: (Set(Int) -> Set(MODEL)) }));
                                *)
                                LocalOp16(parameter15) ==
                                  LET (*
                                    @type: ((Int, MODEL) => Seq({ field4: MODEL, field5: { field6: <<Bool, Bool, Int>>, field7: (Str -> MODEL) }, field8: Seq(Bool), field9: (Set(Int) -> Set(MODEL)) }));
                                  *)
                                  LocalOp19(parameter17, parameter18) ==
                                    <<
                                      [field4 |-> "value1_OF_MODEL",
                                        field5 |->
                                          [field6 |-> <<TRUE, TRUE, 1>>,
                                            field7 |->
                                              [
                                                indexedArg20 \in {"1"} |->
                                                  "value1_OF_MODEL"
                                              ]],
                                        field8 |-> <<TRUE>>,
                                        field9 |->
                                          [
                                            indexedArg21 \in {{1}} |->
                                              {"value1_OF_MODEL"}
                                          ]], [field4 |-> "value2_OF_MODEL",
                                        field5 |->
                                          [field6 |-> <<FALSE, FALSE, 2>>,
                                            field7 |->
                                              [
                                                indexedArg22 \in {"2"} |->
                                                  "value2_OF_MODEL"
                                              ]],
                                        field8 |-> <<FALSE>>,
                                        field9 |->
                                          [
                                            indexedArg23 \in {{2}} |->
                                              {"value2_OF_MODEL"}
                                          ]], [field4 |-> "value3_OF_MODEL",
                                        field5 |->
                                          [field6 |-> <<TRUE, TRUE, 3>>,
                                            field7 |->
                                              [
                                                indexedArg24 \in {"3"} |->
                                                  "value3_OF_MODEL"
                                              ]],
                                        field8 |-> <<TRUE>>,
                                        field9 |->
                                          [
                                            indexedArg25 \in {{3}} |->
                                              {"value3_OF_MODEL"}
                                          ]]
                                    >>
                                  IN
                                  LET (*
                                    @type: ((((Set(Int)) => (Bool -> Int)), Int, MODEL, ((Int, <<Bool>>) => Str)) => { field12: (<<Bool>> -> MODEL) });
                                  *)
                                  LocalOp30(parameter26(_), parameter27, parameter28,
                                  parameter29(_, _)) ==
                                    [field12 |->
                                        [
                                          terminalArg31 \in
                                            { <<TRUE>>, <<FALSE>> } |->
                                            parameter28
                                        ]]
                                  IN
                                  LET (*
                                    @type: (((Bool -> Set(Set(Str)))) => Seq((Str -> Seq(Str))));
                                  *)
                                  LocalOp33(parameter32) ==
                                    <<
                                      [ indexedArg34 \in {"1"} |-> <<"1">> ], [
                                        indexedArg35 \in {"2"} |->
                                          <<"2">>
                                      ], [ indexedArg36 \in {"3"} |-> <<"3">> ]
                                    >>
                                  IN
                                  <<
                                    [field4 |-> "value1_OF_MODEL",
                                      field5 |->
                                        [field6 |-> <<TRUE, TRUE, 1>>,
                                          field7 |->
                                            [
                                              indexedArg37 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ]],
                                      field8 |-> <<TRUE>>,
                                      field9 |->
                                        [
                                          indexedArg38 \in {{1}} |->
                                            {"value1_OF_MODEL"}
                                        ]], [field4 |-> "value2_OF_MODEL",
                                      field5 |->
                                        [field6 |-> <<FALSE, FALSE, 2>>,
                                          field7 |->
                                            [
                                              indexedArg39 \in {"2"} |->
                                                "value2_OF_MODEL"
                                            ]],
                                      field8 |-> <<FALSE>>,
                                      field9 |->
                                        [
                                          indexedArg40 \in {{2}} |->
                                            {"value2_OF_MODEL"}
                                        ]], [field4 |-> "value3_OF_MODEL",
                                      field5 |->
                                        [field6 |-> <<TRUE, TRUE, 3>>,
                                          field7 |->
                                            [
                                              indexedArg41 \in {"3"} |->
                                                "value3_OF_MODEL"
                                            ]],
                                      field8 |-> <<TRUE>>,
                                      field9 |->
                                        [
                                          indexedArg42 \in {{3}} |->
                                            {"value3_OF_MODEL"}
                                        ]]
                                  >>
                                IN
                                Head(<<
                                  <<
                                    [field4 |-> "value1_OF_MODEL",
                                      field5 |->
                                        [field6 |-> <<TRUE, TRUE, 1>>,
                                          field7 |->
                                            [
                                              indexedArg43 \in {"1"} |->
                                                "value1_OF_MODEL"
                                            ]],
                                      field8 |-> <<TRUE>>,
                                      field9 |->
                                        [
                                          indexedArg44 \in {{1}} |->
                                            {"value1_OF_MODEL"}
                                        ]]
                                  >>, <<
                                    [field4 |-> "value2_OF_MODEL",
                                      field5 |->
                                        [field6 |-> <<FALSE, FALSE, 2>>,
                                          field7 |->
                                            [
                                              indexedArg45 \in {"2"} |->
                                                "value2_OF_MODEL"
                                            ]],
                                      field8 |-> <<FALSE>>,
                                      field9 |->
                                        [
                                          indexedArg46 \in {{2}} |->
                                            {"value2_OF_MODEL"}
                                        ]]
                                  >>, <<
                                    [field4 |-> "value3_OF_MODEL",
                                      field5 |->
                                        [field6 |-> <<TRUE, TRUE, 3>>,
                                          field7 |->
                                            [
                                              indexedArg47 \in {"3"} |->
                                                "value3_OF_MODEL"
                                            ]],
                                      field8 |-> <<TRUE>>,
                                      field9 |->
                                        [
                                          indexedArg48 \in {{3}} |->
                                            {"value3_OF_MODEL"}
                                        ]]
                                  >>
                                >>))[
                                  (CHOOSE bound49 \in { 1, 2, 3 }: arg1)
                                ]) }:
                              arg1)))[
                              (-(LET (*
                                @type: (() => MODEL);
                              *)
                              LocalOp50 == var0
                              IN
                              LET (*
                                @type: (() => (Seq({ field13: MODEL, field14: MODEL }) -> Seq(Str)));
                              *)
                              LocalOp51 ==
                                CHOOSE bound52 \in IF step
                                  > (Head((Tail(<<
                                    [
                                      indexedArg53 \in
                                        {[field15 |->
                                            [
                                              indexedArg54 \in {"1"} |->
                                                {"value1_OF_MODEL"}
                                            ],
                                          field16 |->
                                            [
                                              indexedArg55 \in {<<TRUE>>} |->
                                                TRUE
                                            ]]} |->
                                        1
                                    ], [
                                      indexedArg56 \in
                                        {[field15 |->
                                            [
                                              indexedArg57 \in {"2"} |->
                                                {"value2_OF_MODEL"}
                                            ],
                                          field16 |->
                                            [
                                              indexedArg58 \in {<<FALSE>>} |->
                                                FALSE
                                            ]]} |->
                                        2
                                    ], [
                                      indexedArg59 \in
                                        {[field15 |->
                                            [
                                              indexedArg60 \in {"3"} |->
                                                {"value3_OF_MODEL"}
                                            ],
                                          field16 |->
                                            [
                                              indexedArg61 \in {<<TRUE>>} |->
                                                TRUE
                                            ]]} |->
                                        3
                                    ]
                                  >>))))[
                                    <<
                                      [field15 |->
                                          [
                                            terminalArg62 \in { "1", "2", "3" } |->
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }
                                          ],
                                        field16 |->
                                          [
                                            terminalArg63 \in
                                              { <<TRUE>>, <<FALSE>> } |->
                                              arg1
                                          ]], [field15 |->
                                          [
                                            terminalArg64 \in { "1", "2", "3" } |->
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" }
                                          ],
                                        field16 |->
                                          [
                                            terminalArg65 \in
                                              { <<TRUE>>, <<FALSE>> } |->
                                              FALSE
                                          ]]
                                    >>[
                                      (step * 1)
                                    ]
                                  ]
                                THEN { [
                                    terminalArg66 \in
                                      { <<
                                          [field13 |-> "value1_OF_MODEL",
                                            field14 |-> "value1_OF_MODEL"]
                                        >>,
                                        <<
                                          [field13 |-> "value2_OF_MODEL",
                                            field14 |-> "value2_OF_MODEL"]
                                        >> } |->
                                      <<"1", "2", "3">>
                                  ],
                                  [
                                    terminalArg67 \in
                                      { <<
                                          [field13 |-> "value1_OF_MODEL",
                                            field14 |-> "value1_OF_MODEL"]
                                        >>,
                                        <<
                                          [field13 |-> "value2_OF_MODEL",
                                            field14 |-> "value2_OF_MODEL"]
                                        >> } |->
                                      <<"1", "2", "3">>
                                  ],
                                  (Head((CHOOSE bound68 \in <<
                                    { <<
                                        [
                                          indexedArg69 \in
                                            {<<
                                              [field13 |-> "value1_OF_MODEL",
                                                field14 |-> "value1_OF_MODEL"]
                                            >>} |->
                                            <<"1">>
                                        ]
                                      >>,
                                      <<
                                        [
                                          indexedArg70 \in
                                            {<<
                                              [field13 |-> "value2_OF_MODEL",
                                                field14 |-> "value2_OF_MODEL"]
                                            >>} |->
                                            <<"2">>
                                        ]
                                      >>,
                                      <<
                                        [
                                          indexedArg71 \in
                                            {<<
                                              [field13 |-> "value3_OF_MODEL",
                                                field14 |-> "value3_OF_MODEL"]
                                            >>} |->
                                            <<"3">>
                                        ]
                                      >> }, <<var0, step, 1>>
                                  >>[
                                    1
                                  ]:
                                    <<TRUE, FALSE>>[step]))),
                                  [
                                    [
                                      arg72 \in
                                        CASE arg1
                                            -> { <<
                                                [field13 |-> "value1_OF_MODEL",
                                                  field14 |-> "value1_OF_MODEL"]
                                              >>,
                                              <<
                                                [field13 |-> "value2_OF_MODEL",
                                                  field14 |-> "value2_OF_MODEL"]
                                              >> }
                                          [] FALSE
                                            -> { <<
                                                [field13 |-> "value1_OF_MODEL",
                                                  field14 |-> "value1_OF_MODEL"]
                                              >>,
                                              <<
                                                [field13 |-> "value2_OF_MODEL",
                                                  field14 |-> "value2_OF_MODEL"]
                                              >> }
                                          [] OTHER
                                            -> { <<
                                                [field13 |-> "value1_OF_MODEL",
                                                  field14 |-> "value1_OF_MODEL"]
                                              >>,
                                              <<
                                                [field13 |-> "value2_OF_MODEL",
                                                  field14 |-> "value2_OF_MODEL"]
                                              >> } |->
                                        Tail(<<"1", "2", "3">>)
                                    ] EXCEPT
                                      ![label73 ::
                                        (CHOOSE bound74 \in { <<
                                            [field13 |-> "value1_OF_MODEL",
                                              field14 |-> "value1_OF_MODEL"]
                                          >>,
                                          <<
                                            [field13 |-> "value2_OF_MODEL",
                                              field14 |-> "value2_OF_MODEL"]
                                          >> }:
                                          arg1)] =
                                        <<>>
                                          \o SubSeq(<<"1", "2", "3">>, 1, step)
                                  ] }
                                ELSE CHOOSE bound75 \in { (CHOOSE bound76 \in {{
                                  [
                                      indexedArg77 \in
                                        {<<
                                          [field13 |-> "value1_OF_MODEL",
                                            field14 |-> "value1_OF_MODEL"]
                                        >>} |->
                                        <<"1">>
                                    ],
                                    [
                                      indexedArg78 \in
                                        {<<
                                          [field13 |-> "value2_OF_MODEL",
                                            field14 |-> "value2_OF_MODEL"]
                                        >>} |->
                                        <<"2">>
                                    ],
                                    [
                                      indexedArg79 \in
                                        {<<
                                          [field13 |-> "value3_OF_MODEL",
                                            field14 |-> "value3_OF_MODEL"]
                                        >>} |->
                                        <<"3">>
                                    ] }}:
                                    IF FALSE THEN arg1 ELSE FALSE),
                                  {<<
                                    [
                                      terminalArg80 \in { 1, 2, 3 } |->
                                        { "value1_OF_MODEL", "value2_OF_MODEL" }
                                    ], [
                                      terminalArg81 \in
                                        { <<
                                            [field13 |-> "value1_OF_MODEL",
                                              field14 |-> "value1_OF_MODEL"]
                                          >>,
                                          <<
                                            [field13 |-> "value2_OF_MODEL",
                                              field14 |-> "value2_OF_MODEL"]
                                          >> } |->
                                        <<"1", "2", "3">>
                                    ], 1
                                  >>[
                                    2
                                  ]} }:
                                  (arg1
                                      <=> [field17 |-> "default_OF_MODEL",
                                        field18 |-> var0,
                                        field19 |-> { {1}, {2}, {3} },
                                        field20 |-> "default_OF_MODEL",
                                        field21 |->
                                          <<
                                            [
                                              terminalArg82 \in { TRUE, FALSE } |->
                                                arg1
                                            ], step
                                          >>,
                                        field22 |->
                                          <<
                                            [
                                              indexedArg83 \in
                                                {"value1_OF_MODEL"} |->
                                                TRUE
                                            ], [
                                              indexedArg84 \in
                                                {"value2_OF_MODEL"} |->
                                                FALSE
                                            ]
                                          >>]
                                        = [field17 |-> var0,
                                          field18 |-> "default_OF_MODEL",
                                          field19 |-> { {1}, {2}, {3} },
                                          field20 |-> var0,
                                          field21 |->
                                            <<
                                              [
                                                terminalArg85 \in
                                                  { TRUE, FALSE } |->
                                                  FALSE
                                              ], 1
                                            >>,
                                          field22 |->
                                            <<
                                              [
                                                indexedArg86 \in
                                                  {"value1_OF_MODEL"} |->
                                                  TRUE
                                              ], [
                                                indexedArg87 \in
                                                  {"value2_OF_MODEL"} |->
                                                  FALSE
                                              ]
                                            >>]):
                                  LET (*
                                    @type: (() => Str);
                                  *)
                                  LocalOp88 ==
                                    (CHOOSE bound89 \in { (Append(<<
                                        "1", "2", "3"
                                      >>, "")),
                                      (label90 :: <<"1", "2", "3">>),
                                      (label91 :: <<"1", "2", "3">>),
                                      <<"1", "2", "3">>,
                                      (Tail(<<"1", "2", "3">>)),
                                      (label92 :: <<"1", "2", "3">>) }:
                                      <<<<TRUE>>, <<FALSE>>>>[step][1])[
                                      (label93 :: <<1, { 1, 2, 3 }, arg1>>[1])
                                    ]
                                  IN
                                  FALSE
                              IN
                              step))
                            ]))
                      THEN <<1>>
                      ELSE <<step>>)[
                        1
                      ]
                      >= 1
                  -> arg1)
                => FALSE
                -> [
                  terminalArg94 \in
                    { [ indexedArg95 \in {TRUE} |-> <<<<1>>>> ],
                      [ indexedArg96 \in {FALSE} |-> <<<<2>>>> ],
                      [ indexedArg97 \in {TRUE} |-> <<<<3>>>> ] } |->
                    [
                      terminalArg98 \in
                        { <<{"value1_OF_MODEL"}>>, <<{"value2_OF_MODEL"}>> } |->
                        [field3 |-> ""]
                    ]
                ])[
              [ terminalArg99 \in { TRUE, FALSE } |-> <<<<1>>, <<2>>, <<3>>>> ]
            ])[
            <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>
          ][
            "field3"
          ]
            = ""
          THEN step
          ELSE 1
      ], "", <<"1", "2", "3">>, [field0 |->
          [field1 |-> "default_OF_MODEL", field2 |-> FALSE]], var0
    >>[
      4
    ] EXCEPT
      ![step] = ""
  ])
    >= 1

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
