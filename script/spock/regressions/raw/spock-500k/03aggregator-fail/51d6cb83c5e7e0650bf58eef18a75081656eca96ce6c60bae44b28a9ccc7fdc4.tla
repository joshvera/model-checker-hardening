------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: Bool;
  *)
  var0

VARIABLE
  (*
    @type: MODEL;
  *)
  var1

VARIABLE
  (*
    @type: <<Set(Set(MODEL)), <<Set(MODEL), Bool, { field0: Bool, field1: Str }>>, MODEL>>;
  *)
  var2

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: ((Int) => Bool);
*)
Act51(actionArg50) ==
  var2'
    \in {(Head([
      [
        arg52 \in { var1, var1 } |->
          <<
            5, (Tail((SubSeq(([
              [
                (SubSeq((Append([
                  (SubSeq((Head((SubSeq(<<
                    (CASE (CASE (IF (LET (*
                          @type: (() => Set(({ field23: (Bool -> Bool) } -> (Set(Int) -> Int))));
                        *)
                        LocalOp53 ==
                          LET (*
                            @type: (((Int -> { field24: { field25: Bool, field26: MODEL }, field27: Str })) => Str);
                          *)
                          LocalOp55(parameter54) ==
                            Head((Append(<<"1", "2", "3">>, "")))
                          IN
                          LET (*
                            @type: (() => Set(<<Str, { field28: Int }>>));
                          *)
                          LocalOp56 ==
                            LET (*
                              @type: (() => Set(<<Str, { field28: Int }>>));
                            *)
                            LocalOp57 == {<<"", [field28 |-> 1]>>}
                            IN
                            {<<"", [field28 |-> actionArg50]>>}
                          IN
                          LET (*
                            @type: (() => Seq(Set((Str -> MODEL))));
                          *)
                          LocalOp58 ==
                            (CHOOSE bound59 \in { [field29 |-> "1",
                                field30 |->
                                  <<
                                    {[
                                      indexedArg60 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ]}
                                  >>,
                                field31 |-> "value1_OF_MODEL"],
                              [field29 |-> "2",
                                field30 |->
                                  <<
                                    {[
                                      indexedArg61 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ]}
                                  >>,
                                field31 |-> "value2_OF_MODEL"],
                              [field29 |-> "3",
                                field30 |->
                                  <<
                                    {[
                                      indexedArg62 \in {"3"} |->
                                        "value3_OF_MODEL"
                                    ]}
                                  >>,
                                field31 |-> "value3_OF_MODEL"] }:
                              var0)[
                              "field30"
                            ]
                          IN
                          { (CASE FALSE
                                -> [
                                  terminalArg63 \in
                                    { [field23 |->
                                          [ indexedArg64 \in {TRUE} |-> TRUE ]],
                                      [field23 |->
                                          [ indexedArg65 \in {FALSE} |-> FALSE ]]
                                    } |->
                                    [ terminalArg66 \in {{1}} |-> 1 ]
                                ]
                              [] OTHER
                                -> [
                                  terminalArg67 \in
                                    { [field23 |->
                                          [ indexedArg68 \in {TRUE} |-> TRUE ]],
                                      [field23 |->
                                          [ indexedArg69 \in {FALSE} |-> FALSE ]]
                                    } |->
                                    [ terminalArg70 \in {{1}} |-> actionArg50 ]
                                ]),
                            (CASE var0
                                -> [
                                  terminalArg71 \in
                                    { [field23 |->
                                          [ indexedArg72 \in {TRUE} |-> TRUE ]],
                                      [field23 |->
                                          [ indexedArg73 \in {FALSE} |-> FALSE ]]
                                    } |->
                                    [ terminalArg74 \in {{1}} |-> 1 ]
                                ]
                              [] OTHER
                                -> [
                                  terminalArg75 \in
                                    { [field23 |->
                                          [ indexedArg76 \in {TRUE} |-> TRUE ]],
                                      [field23 |->
                                          [ indexedArg77 \in {FALSE} |-> FALSE ]]
                                    } |->
                                    [ terminalArg78 \in {{1}} |-> actionArg50 ]
                                ]),
                            [
                              terminalArg79 \in
                                { [field23 |->
                                      [ indexedArg80 \in {TRUE} |-> TRUE ]],
                                  [field23 |->
                                      [ indexedArg81 \in {FALSE} |-> FALSE ]] } |->
                                [ terminalArg82 \in {{1}} |-> 1 ]
                            ],
                            [
                              [
                                [
                                  terminalArg87 \in
                                    { [field23 |->
                                          [ indexedArg88 \in {TRUE} |-> TRUE ]],
                                      [field23 |->
                                          [ indexedArg89 \in {FALSE} |-> FALSE ]]
                                    } |->
                                    [ terminalArg90 \in {{1}} |-> actionArg50 ]
                                ] EXCEPT
                                  ![[field23 |->
                                      [
                                        terminalArg83 \in { TRUE, FALSE } |->
                                          FALSE
                                      ]]] =
                                    [
                                      terminalArg84 \in { {1}, {2} } |->
                                        actionArg50
                                    ]
                              ] EXCEPT
                                ![[field23 |->
                                    [
                                      terminalArg85 \in { TRUE, FALSE } |->
                                        var0
                                    ]]] =
                                  [ terminalArg86 \in { {1}, {2} } |-> 1 ]
                            ],
                            (IF FALSE
                            THEN [
                              terminalArg91 \in
                                { [field23 |->
                                      [ indexedArg92 \in {TRUE} |-> TRUE ]],
                                  [field23 |->
                                      [ indexedArg93 \in {FALSE} |-> FALSE ]] } |->
                                [ terminalArg94 \in {{1}} |-> 1 ]
                            ]
                            ELSE [
                              terminalArg95 \in
                                { [field23 |->
                                      [ indexedArg96 \in {TRUE} |-> TRUE ]],
                                  [field23 |->
                                      [ indexedArg97 \in {FALSE} |-> FALSE ]] } |->
                                [ terminalArg98 \in {{1}} |-> actionArg50 ]
                            ]) }
                        IN
                        IsFiniteSet((LET (*
                          @type: (((Set(Bool) -> Str), Seq(Set(MODEL)), Int, Str) => (MODEL -> ({ field32: Int } -> { field33: Bool, field34: Bool })));
                        *)
                        LocalOp103(parameter99, parameter100, parameter101, parameter102) ==
                          (IF var0
                          THEN <<
                            [
                              indexedArg104 \in {TRUE} |->
                                [
                                  indexedArg105 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg106 \in {[field32 |-> 1]} |->
                                        [field33 |-> TRUE, field34 |-> TRUE]
                                    ]
                                ]
                            ], [
                              indexedArg107 \in {FALSE} |->
                                [
                                  indexedArg108 \in {"value2_OF_MODEL"} |->
                                    [
                                      indexedArg109 \in {[field32 |-> 2]} |->
                                        [field33 |-> FALSE, field34 |-> FALSE]
                                    ]
                                ]
                            ], [
                              indexedArg110 \in {TRUE} |->
                                [
                                  indexedArg111 \in {"value3_OF_MODEL"} |->
                                    [
                                      indexedArg112 \in {[field32 |-> 3]} |->
                                        [field33 |-> TRUE, field34 |-> TRUE]
                                    ]
                                ]
                            ]
                          >>
                          ELSE <<
                            [
                              indexedArg113 \in {TRUE} |->
                                [
                                  indexedArg114 \in {"value1_OF_MODEL"} |->
                                    [
                                      indexedArg115 \in {[field32 |-> 1]} |->
                                        [field33 |-> TRUE, field34 |-> TRUE]
                                    ]
                                ]
                            ], [
                              indexedArg116 \in {FALSE} |->
                                [
                                  indexedArg117 \in {"value2_OF_MODEL"} |->
                                    [
                                      indexedArg118 \in {[field32 |-> 2]} |->
                                        [field33 |-> FALSE, field34 |-> FALSE]
                                    ]
                                ]
                            ], [
                              indexedArg119 \in {TRUE} |->
                                [
                                  indexedArg120 \in {"value3_OF_MODEL"} |->
                                    [
                                      indexedArg121 \in {[field32 |-> 3]} |->
                                        [field33 |-> TRUE, field34 |-> TRUE]
                                    ]
                                ]
                            ]
                          >>)[
                            (1 \div parameter101)
                          ][
                            FALSE
                          ]
                        IN
                        [
                          [
                            [
                              terminalArg140 \in { "1", "2", "3" } |->
                                { [
                                    indexedArg141 \in
                                      {[field23 |->
                                          [ indexedArg142 \in {TRUE} |-> TRUE ]]} |->
                                      [ indexedArg143 \in {{1}} |-> 1 ]
                                  ],
                                  [
                                    indexedArg144 \in
                                      {[field23 |->
                                          [
                                            indexedArg145 \in {FALSE} |->
                                              FALSE
                                          ]]} |->
                                      [ indexedArg146 \in {{2}} |-> 2 ]
                                  ],
                                  [
                                    indexedArg147 \in
                                      {[field23 |->
                                          [ indexedArg148 \in {TRUE} |-> TRUE ]]} |->
                                      [ indexedArg149 \in {{3}} |-> 3 ]
                                  ] }
                            ] EXCEPT
                              ![""] =
                                { [
                                    indexedArg122 \in
                                      {[field23 |->
                                          [ indexedArg123 \in {TRUE} |-> TRUE ]]} |->
                                      [ indexedArg124 \in {{1}} |-> 1 ]
                                  ],
                                  [
                                    indexedArg125 \in
                                      {[field23 |->
                                          [
                                            indexedArg126 \in {FALSE} |->
                                              FALSE
                                          ]]} |->
                                      [ indexedArg127 \in {{2}} |-> 2 ]
                                  ],
                                  [
                                    indexedArg128 \in
                                      {[field23 |->
                                          [ indexedArg129 \in {TRUE} |-> TRUE ]]} |->
                                      [ indexedArg130 \in {{3}} |-> 3 ]
                                  ] }
                          ] EXCEPT
                            ![""] =
                              { [
                                  indexedArg131 \in
                                    {[field23 |->
                                        [ indexedArg132 \in {TRUE} |-> TRUE ]]} |->
                                    [ indexedArg133 \in {{1}} |-> 1 ]
                                ],
                                [
                                  indexedArg134 \in
                                    {[field23 |->
                                        [ indexedArg135 \in {FALSE} |-> FALSE ]]} |->
                                    [ indexedArg136 \in {{2}} |-> 2 ]
                                ],
                                [
                                  indexedArg137 \in
                                    {[field23 |->
                                        [ indexedArg138 \in {TRUE} |-> TRUE ]]} |->
                                    [ indexedArg139 \in {{3}} |-> 3 ]
                                ] }
                        ][
                          (IF var0 THEN "" ELSE "")
                        ]
                          \intersect (IF var0
                          THEN CASE FALSE
                              -> { [
                                  indexedArg150 \in
                                    {[field23 |->
                                        [ indexedArg151 \in {TRUE} |-> TRUE ]]} |->
                                    [ indexedArg152 \in {{1}} |-> 1 ]
                                ],
                                [
                                  indexedArg153 \in
                                    {[field23 |->
                                        [ indexedArg154 \in {FALSE} |-> FALSE ]]} |->
                                    [ indexedArg155 \in {{2}} |-> 2 ]
                                ],
                                [
                                  indexedArg156 \in
                                    {[field23 |->
                                        [ indexedArg157 \in {TRUE} |-> TRUE ]]} |->
                                    [ indexedArg158 \in {{3}} |-> 3 ]
                                ] }
                            [] OTHER
                              -> { [
                                  indexedArg159 \in
                                    {[field23 |->
                                        [ indexedArg160 \in {TRUE} |-> TRUE ]]} |->
                                    [ indexedArg161 \in {{1}} |-> 1 ]
                                ],
                                [
                                  indexedArg162 \in
                                    {[field23 |->
                                        [ indexedArg163 \in {FALSE} |-> FALSE ]]} |->
                                    [ indexedArg164 \in {{2}} |-> 2 ]
                                ],
                                [
                                  indexedArg165 \in
                                    {[field23 |->
                                        [ indexedArg166 \in {TRUE} |-> TRUE ]]} |->
                                    [ indexedArg167 \in {{3}} |-> 3 ]
                                ] }
                          ELSE {[
                            terminalArg168 \in
                              { [field23 |->
                                    [ indexedArg169 \in {TRUE} |-> TRUE ]],
                                [field23 |->
                                    [ indexedArg170 \in {FALSE} |-> FALSE ]] } |->
                              [ terminalArg171 \in { {1}, {2}, {3} } |-> 1 ]
                          ]}))))
                        THEN IsFiniteSet((Head(<<
                          {<<
                            [
                              indexedArg172 \in
                                {[field35 |-> 1,
                                  field36 |-> 1,
                                  field37 |-> "value1_OF_MODEL",
                                  field38 |-> "1"]} |->
                                <<TRUE>>
                            ], [field39 |-> <<"1">>], <<{"1"}>>, <<
                              "value1_OF_MODEL"
                            >>
                          >>}, {<<
                            [
                              indexedArg173 \in
                                {[field35 |-> 2,
                                  field36 |-> 2,
                                  field37 |-> "value2_OF_MODEL",
                                  field38 |-> "2"]} |->
                                <<FALSE>>
                            ], [field39 |-> <<"2">>], <<{"2"}>>, <<
                              "value2_OF_MODEL"
                            >>
                          >>}, {<<
                            [
                              indexedArg174 \in
                                {[field35 |-> 3,
                                  field36 |-> 3,
                                  field37 |-> "value3_OF_MODEL",
                                  field38 |-> "3"]} |->
                                <<TRUE>>
                            ], [field39 |-> <<"3">>], <<{"3"}>>, <<
                              "value3_OF_MODEL"
                            >>
                          >>}
                        >>)))
                        ELSE var0)
                          <=> ((label175(arg52) ::
                            <<
                              [
                                arg176 \in { TRUE, FALSE } |->
                                  <<var1, { TRUE, FALSE }, "default_OF_MODEL">>
                              ][
                                (var0)
                              ], FALSE
                            >>)[
                            2
                          ]
                            => var0)
                          -> [field21 |-> arg52, field22 |-> var1])[
                        "field22"
                      ]
                        = "default_OF_MODEL"
                        -> <<
                          <<
                            <<
                              {{"value1_OF_MODEL"}}, <<
                                {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                                  field1 |-> "1"]
                              >>, "value1_OF_MODEL"
                            >>
                          >>, <<
                            <<
                              {{"value2_OF_MODEL"}}, <<
                                {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                                  field1 |-> "2"]
                              >>, "value2_OF_MODEL"
                            >>
                          >>, <<
                            <<
                              {{"value3_OF_MODEL"}}, <<
                                {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                                  field1 |-> "3"]
                              >>, "value3_OF_MODEL"
                            >>
                          >>
                        >>), <<
                      <<
                        <<
                          {{"value1_OF_MODEL"}}, <<
                            {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "1"]
                          >>, "value1_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value2_OF_MODEL"}}, <<
                            {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                              field1 |-> "2"]
                          >>, "value2_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value3_OF_MODEL"}}, <<
                            {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "3"]
                          >>, "value3_OF_MODEL"
                        >>
                      >>
                    >>, <<
                      <<
                        <<
                          {{"value1_OF_MODEL"}}, <<
                            {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "1"]
                          >>, "value1_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value2_OF_MODEL"}}, <<
                            {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                              field1 |-> "2"]
                          >>, "value2_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value3_OF_MODEL"}}, <<
                            {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "3"]
                          >>, "value3_OF_MODEL"
                        >>
                      >>
                    >>, <<
                      <<
                        <<
                          {{"value1_OF_MODEL"}}, <<
                            {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "1"]
                          >>, "value1_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value2_OF_MODEL"}}, <<
                            {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                              field1 |-> "2"]
                          >>, "value2_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value3_OF_MODEL"}}, <<
                            {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "3"]
                          >>, "value3_OF_MODEL"
                        >>
                      >>
                    >>, <<
                      <<
                        <<
                          {{"value1_OF_MODEL"}}, <<
                            {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "1"]
                          >>, "value1_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value2_OF_MODEL"}}, <<
                            {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                              field1 |-> "2"]
                          >>, "value2_OF_MODEL"
                        >>
                      >>, <<
                        <<
                          {{"value3_OF_MODEL"}}, <<
                            {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "3"]
                          >>, "value3_OF_MODEL"
                        >>
                      >>
                    >>
                  >>, actionArg50, 1)))), actionArg50, 1)) EXCEPT
                    ![actionArg50] =
                      <<
                        <<
                          {{"value1_OF_MODEL"}}, <<
                            {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "1"]
                          >>, "value1_OF_MODEL"
                        >>, <<
                          {{"value2_OF_MODEL"}}, <<
                            {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                              field1 |-> "2"]
                          >>, "value2_OF_MODEL"
                        >>, <<
                          {{"value3_OF_MODEL"}}, <<
                            {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                              field1 |-> "3"]
                          >>, "value3_OF_MODEL"
                        >>
                      >>
                ], <<
                  <<
                    {{"value1_OF_MODEL"}}, <<
                      {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                        field1 |-> "1"]
                    >>, "value1_OF_MODEL"
                  >>, <<
                    {{"value2_OF_MODEL"}}, <<
                      {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                        field1 |-> "2"]
                    >>, "value2_OF_MODEL"
                  >>, <<
                    {{"value3_OF_MODEL"}}, <<
                      {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE,
                        field1 |-> "3"]
                    >>, "value3_OF_MODEL"
                  >>
                >>)), 1, actionArg50))[
                  1
                ] EXCEPT
                  ![actionArg50] = var2
              ] EXCEPT
                ![1] =
                  <<
                    { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }, <<
                      { "value1_OF_MODEL", "value2_OF_MODEL" }, FALSE, [field0 |->
                          var0,
                        field1 |-> ""]
                    >>, arg52
                  >>
            ]
              \o <<
                <<
                  {{"value1_OF_MODEL"}}, <<
                    {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE, field1 |-> "1"]
                  >>, "value1_OF_MODEL"
                >>, <<
                  {{"value2_OF_MODEL"}}, <<
                    {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE,
                      field1 |-> "2"]
                  >>, "value2_OF_MODEL"
                >>, <<
                  {{"value3_OF_MODEL"}}, <<
                    {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE, field1 |-> "3"]
                  >>, "value3_OF_MODEL"
                >>
              >>), actionArg50, 1))))
          >>
      ] EXCEPT
        ![var1] =
          <<
            actionArg50, <<
              <<
                {{"value1_OF_MODEL"}}, <<
                  {"value1_OF_MODEL"}, TRUE, [field0 |-> TRUE, field1 |-> "1"]
                >>, "value1_OF_MODEL"
              >>, <<
                {{"value2_OF_MODEL"}}, <<
                  {"value2_OF_MODEL"}, FALSE, [field0 |-> FALSE, field1 |-> "2"]
                >>, "value2_OF_MODEL"
              >>, <<
                {{"value3_OF_MODEL"}}, <<
                  {"value3_OF_MODEL"}, TRUE, [field0 |-> TRUE, field1 |-> "3"]
                >>, "value3_OF_MODEL"
              >>
            >>
          >>
    ][
      "default_OF_MODEL"
    ][
      2
    ]))}

(*
  @type: (() => Bool);
*)
Init ==
  var0 \in {FALSE}
    /\ var1
      \in {}
        \intersect (UNION (<<
          [field40 |->
              UNION ({ {(DOMAIN ([
                  arg177 \in {"model178_OF_MODEL"} |->
                    IF [
                      [
                        [ terminalArg199 \in { 1, 2, 3 } |-> FALSE ] EXCEPT
                          ![Head((CASE Head(<<>>)
                              -> (CASE CHOOSE bound179 \in <<
                                  [ indexedArg180 \in {"1"} |-> {TRUE} ], [
                                    indexedArg181 \in {"2"} |->
                                      {FALSE}
                                  ], [ indexedArg182 \in {"3"} |-> {TRUE} ]
                                >>[
                                  (IF Head((Head((CASE (CASE (LET (*
                                          @type: ((Str) => <<Set((MODEL -> MODEL)), Bool>>);
                                        *)
                                        LocalOp184(parameter183) ==
                                          [field41 |->
                                              <<
                                                { [
                                                    indexedArg185 \in
                                                      {"value1_OF_MODEL"} |->
                                                      "value1_OF_MODEL"
                                                  ],
                                                  [
                                                    indexedArg186 \in
                                                      {"value2_OF_MODEL"} |->
                                                      "value2_OF_MODEL"
                                                  ] }, FALSE
                                              >>][
                                            "field41"
                                          ]
                                        IN
                                        CASE FALSE
                                            -> <<
                                              { [
                                                  indexedArg187 \in
                                                    {"value1_OF_MODEL"} |->
                                                    "value1_OF_MODEL"
                                                ],
                                                [
                                                  indexedArg188 \in
                                                    {"value2_OF_MODEL"} |->
                                                    "value2_OF_MODEL"
                                                ] }, FALSE
                                            >>)[
                                          2
                                        ]
                                          -> [field43 |->
                                              <<
                                                [field42 |->
                                                    [
                                                      terminalArg189 \in
                                                        { "1", "2", "3" } |->
                                                        FALSE
                                                    ]]
                                              >>,
                                            field44 |-> FALSE][
                                            "field43"
                                          ][
                                            1
                                          ][
                                            "field42"
                                          ]
                                        [] OTHER
                                          -> CASE 16 <= 1 \div 1
                                              -> [
                                                terminalArg190 \in
                                                  { "1", "2", "3" } |->
                                                  FALSE
                                              ]
                                            [] FALSE
                                              -> <<
                                                [field46 |-> 1,
                                                  field47 |->
                                                    [field45 |->
                                                        [
                                                          indexedArg191 \in
                                                            {TRUE} |->
                                                            "value1_OF_MODEL"
                                                        ]],
                                                  field48 |->
                                                    [
                                                      indexedArg192 \in {"1"} |->
                                                        TRUE
                                                    ],
                                                  field49 |-> TRUE,
                                                  field50 |-> "value1_OF_MODEL",
                                                  field51 |->
                                                    <<"value1_OF_MODEL">>], [field46 |->
                                                    2,
                                                  field47 |->
                                                    [field45 |->
                                                        [
                                                          indexedArg193 \in
                                                            {FALSE} |->
                                                            "value2_OF_MODEL"
                                                        ]],
                                                  field48 |->
                                                    [
                                                      indexedArg194 \in {"2"} |->
                                                        FALSE
                                                    ],
                                                  field49 |-> FALSE,
                                                  field50 |-> "value2_OF_MODEL",
                                                  field51 |->
                                                    <<"value2_OF_MODEL">>], [field46 |->
                                                    3,
                                                  field47 |->
                                                    [field45 |->
                                                        [
                                                          indexedArg195 \in
                                                            {TRUE} |->
                                                            "value3_OF_MODEL"
                                                        ]],
                                                  field48 |->
                                                    [
                                                      indexedArg196 \in {"3"} |->
                                                        TRUE
                                                    ],
                                                  field49 |-> TRUE,
                                                  field50 |-> "value3_OF_MODEL",
                                                  field51 |->
                                                    <<"value3_OF_MODEL">>]
                                              >>[
                                                1
                                              ][
                                                "field48"
                                              ])[
                                        (Head(<<"1", "2", "3">>))
                                      ]
                                      -> <<
                                        (SubSeq((label197(arg177) ::
                                          (CASE [field55 |-> FALSE]["field55"]
                                              -> [field52 |->
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" },
                                                field53 |-> { 1, 2, 3 },
                                                field54 |-> <<TRUE, FALSE>>]))[
                                          "field54"
                                        ], 1, 1))
                                      >>))))
                                  THEN 1
                                  ELSE 1)
                                ][
                                  ""
                                ]:
                                  FALSE
                                  -> [
                                    terminalArg198 \in { {"1"}, {"2"}, {"3"} } |->
                                      <<1>>
                                  ])[
                                { "1", "2", "3" }
                              ]))] =
                            FALSE
                      ] EXCEPT
                        ![1] = FALSE
                    ][
                      1
                    ]
                    THEN arg177
                    ELSE "default_OF_MODEL"
                ]))},
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} },
                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } })][
            "field40"
          ], { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }, { {"value1_OF_MODEL"},
            {"value2_OF_MODEL"} }
        >>[
          1
        ]))
    /\ var2
      = <<
        { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} }, <<
          { "value1_OF_MODEL", "value2_OF_MODEL" }, FALSE, [field0 |-> FALSE,
            field1 |-> ""]
        >>, "default_OF_MODEL"
      >>
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' = FALSE
        /\ UNCHANGED (<<var1, var2>>)
        /\ step' = step + 1)
      \/ (\E actionParam200 \in { [ terminalArg201 \in { 1, 2, 3 } |-> var0 ],
        (label202 ::
          (Head((label203 ::
            (SubSeq(((LET (*
              @type: ((<<<<Seq(Bool), Int>>, Int, <<Bool, { field60: Int }>>, <<<<MODEL, Int>>, <<Bool, MODEL, MODEL>>>>, Bool>>, Int) => Int);
            *)
            LocalOp206(parameter204, parameter205) ==
              (CASE (label207 ::
                  (LET (*
                    @type: (() => <<Bool, (Bool -> Bool)>>);
                  *)
                  LocalOp208 ==
                    [
                      [
                        [field61 |-> <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                          field62 |->
                            [
                              terminalArg209 \in { 1, 2, 3 } |->
                                <<
                                  var1, [
                                    terminalArg210 \in
                                      { {<<TRUE, TRUE, <<"1">>>>},
                                        {<<FALSE, FALSE, <<"2">>>>},
                                        {<<TRUE, TRUE, <<"3">>>>} } |->
                                      [
                                        terminalArg211 \in {1} |->
                                          <<
                                            FALSE, [
                                              terminalArg212 \in {TRUE} |->
                                                var0
                                            ]
                                          >>
                                      ]
                                  ]
                                >>
                            ]][
                          "field62"
                        ][
                          parameter205
                        ][
                          2
                        ][
                          (IF var0
                          THEN Head((Append((Head(<<
                            <<{<<TRUE, TRUE, <<"1">>>>}>>, <<
                              {<<FALSE, FALSE, <<"2">>>>}
                            >>, <<{<<TRUE, TRUE, <<"3">>>>}>>
                          >>)), { (CASE label213 ::
                                (LET (*
                                  @type: ((Set(Set(Set(MODEL)))) => (Str -> Str));
                                *)
                                LocalOp215(parameter214) ==
                                  [
                                    arg216 \in
                                      { [field63 |-> <<<<"1">>>>],
                                        [field63 |-> <<<<"1">>>>],
                                        [field63 |-> <<<<"1">>>>] } |->
                                      Tail(<<
                                        [ indexedArg217 \in {"1"} |-> "1" ], [
                                          indexedArg218 \in {"2"} |->
                                            "2"
                                        ], [ indexedArg219 \in {"3"} |-> "3" ]
                                      >>)
                                  ][
                                    (label220 ::
                                      [
                                        [field63 |->
                                            <<<<"1">>, <<"2">>, <<"3">>>>] EXCEPT
                                          !["field63"] =
                                            <<<<"1">>, <<"2">>, <<"3">>>>
                                      ])
                                  ][
                                    (1 * parameter205)
                                  ]
                                IN
                                \E q221 \in Head((label222 ::
                                  [field64 |-> 1,
                                    field65 |-> "",
                                    field66 |->
                                      <<
                                        {<<{<<"1", 1>>}>>}, {<<{<<"2", 2>>}>>}, {<<
                                          {<<"3", 3>>}
                                        >>}
                                      >>,
                                    field67 |-> parameter205][
                                    "field66"
                                  ])):
                                  var0)
                                -> [
                                  [
                                    [
                                      <<
                                        FALSE, [
                                          terminalArg244 \in
                                            { "value1_OF_MODEL",
                                              "value2_OF_MODEL" } |->
                                            <<var0, FALSE, <<"1">>>>
                                        ], <<1, 2, 3>>
                                      >>[
                                        2
                                      ] EXCEPT
                                        ![IF label223 :: var0
                                        THEN label224 ::
                                          (label225 :: "default_OF_MODEL")
                                        ELSE CHOOSE bound226 \in { var1,
                                          "default_OF_MODEL",
                                          var1 }:
                                          CHOOSE bound227 \in { TRUE, FALSE }:
                                            bound227] =
                                          <<
                                            (IsFiniteSet({ [field68 |->
                                                  [field69 |->
                                                      [
                                                        terminalArg228 \in
                                                          {"value1_OF_MODEL"} |->
                                                          1
                                                      ],
                                                    field70 |-> "",
                                                    field71 |-> var0,
                                                    field72 |->
                                                      [
                                                        terminalArg229 \in
                                                          {TRUE} |->
                                                          FALSE
                                                      ]],
                                                field73 |->
                                                  [
                                                    terminalArg230 \in {1} |->
                                                      <<"default_OF_MODEL">>
                                                  ]],
                                              [field68 |->
                                                  [field69 |->
                                                      [
                                                        terminalArg231 \in
                                                          {"value1_OF_MODEL"} |->
                                                          parameter205
                                                      ],
                                                    field70 |-> "",
                                                    field71 |-> var0,
                                                    field72 |->
                                                      [
                                                        terminalArg232 \in
                                                          {TRUE} |->
                                                          FALSE
                                                      ]],
                                                field73 |->
                                                  [
                                                    terminalArg233 \in {1} |->
                                                      <<var1>>
                                                  ]],
                                              [field68 |->
                                                  [field69 |->
                                                      [
                                                        terminalArg234 \in
                                                          {"value1_OF_MODEL"} |->
                                                          1
                                                      ],
                                                    field70 |-> "",
                                                    field71 |-> var0,
                                                    field72 |->
                                                      [
                                                        terminalArg235 \in
                                                          {TRUE} |->
                                                          FALSE
                                                      ]],
                                                field73 |->
                                                  [
                                                    terminalArg236 \in {1} |->
                                                      <<"default_OF_MODEL">>
                                                  ]] })), (parameter205 + 1
                                              > [
                                                terminalArg237 \in
                                                  { "1", "2", "3" } |->
                                                  parameter205
                                              ][
                                                ""
                                              ]), (CHOOSE bound238 \in { <<
                                                TRUE, [
                                                  indexedArg239 \in {{TRUE}} |->
                                                    [field74 |-> "1",
                                                      field75 |-> TRUE]
                                                ], "1", {1}, <<"1">>, "1", 1, <<
                                                  <<"value1_OF_MODEL">>
                                                >>
                                              >>,
                                              <<
                                                FALSE, [
                                                  indexedArg240 \in {{FALSE}} |->
                                                    [field74 |-> "2",
                                                      field75 |-> FALSE]
                                                ], "2", {2}, <<"2">>, "2", 2, <<
                                                  <<"value2_OF_MODEL">>
                                                >>
                                              >>,
                                              <<
                                                TRUE, [
                                                  indexedArg241 \in {{TRUE}} |->
                                                    [field74 |-> "3",
                                                      field75 |-> TRUE]
                                                ], "3", {3}, <<"3">>, "3", 3, <<
                                                  <<"value3_OF_MODEL">>
                                                >>
                                              >> }:
                                              var0)[
                                              5
                                            ]
                                          >>
                                    ] EXCEPT
                                      ![var1] =
                                        CHOOSE bound242 \in { (CHOOSE bound243 \in
                                          {<<TRUE, TRUE, <<"1">>>>}:
                                            FALSE),
                                          [
                                            <<var0, FALSE, <<"1">>>> EXCEPT
                                              ![1] = var0
                                          ],
                                          <<<<TRUE, TRUE, <<"1">>>>>>[1] }:
                                          var0
                                  ] EXCEPT
                                    ![CASE [
                                        terminalArg245 \in
                                          { [field76 |->
                                                [field77 |-> "1", field78 |-> 1],
                                              field79 |->
                                                [field80 |->
                                                    <<"value1_OF_MODEL">>,
                                                  field81 |-> 1,
                                                  field82 |->
                                                    [
                                                      indexedArg246 \in {1} |->
                                                        "1"
                                                    ],
                                                  field83 |-> <<"1">>],
                                              field84 |-> TRUE,
                                              field85 |-> "value1_OF_MODEL",
                                              field86 |-> "1",
                                              field87 |-> 1],
                                            [field76 |->
                                                [field77 |-> "2", field78 |-> 2],
                                              field79 |->
                                                [field80 |->
                                                    <<"value2_OF_MODEL">>,
                                                  field81 |-> 2,
                                                  field82 |->
                                                    [
                                                      indexedArg247 \in {2} |->
                                                        "2"
                                                    ],
                                                  field83 |-> <<"2">>],
                                              field84 |-> FALSE,
                                              field85 |-> "value2_OF_MODEL",
                                              field86 |-> "2",
                                              field87 |-> 2],
                                            [field76 |->
                                                [field77 |-> "3", field78 |-> 3],
                                              field79 |->
                                                [field80 |->
                                                    <<"value3_OF_MODEL">>,
                                                  field81 |-> 3,
                                                  field82 |->
                                                    [
                                                      indexedArg248 \in {3} |->
                                                        "3"
                                                    ],
                                                  field83 |-> <<"3">>],
                                              field84 |-> TRUE,
                                              field85 |-> "value3_OF_MODEL",
                                              field86 |-> "3",
                                              field87 |-> 3] } |->
                                          var0
                                      ][
                                        (CASE parameter205 < 1
                                            -> [
                                              [field76 |->
                                                  [field77 |-> "",
                                                    field78 |-> parameter205],
                                                field79 |->
                                                  [field80 |->
                                                      <<
                                                        "value1_OF_MODEL", "value2_OF_MODEL"
                                                      >>,
                                                    field81 |-> 1,
                                                    field82 |->
                                                      [
                                                        terminalArg249 \in
                                                          { 1, 2, 3 } |->
                                                          ""
                                                      ],
                                                    field83 |-> <<"">>],
                                                field84 |-> FALSE,
                                                field85 |-> var1,
                                                field86 |-> "",
                                                field87 |-> parameter205] EXCEPT
                                                !["field86"] = ""
                                            ]
                                          [] OTHER
                                            -> [field88 |->
                                                [field76 |->
                                                    [field77 |-> "",
                                                      field78 |-> 1],
                                                  field79 |->
                                                    [field80 |->
                                                        <<
                                                          "value1_OF_MODEL", "value2_OF_MODEL"
                                                        >>,
                                                      field81 |-> parameter205,
                                                      field82 |->
                                                        [
                                                          terminalArg250 \in
                                                            { 1, 2, 3 } |->
                                                            ""
                                                        ],
                                                      field83 |-> <<"">>],
                                                  field84 |-> var0,
                                                  field85 |-> "default_OF_MODEL",
                                                  field86 |-> "",
                                                  field87 |-> 1]][
                                              "field88"
                                            ])
                                      ]
                                        -> var1
                                      [] OTHER -> var1] =
                                      IF (CHOOSE bound251 \in { 1, 2, 3 }
                                        \intersect { 1, 2, 3 }:
                                        var0)
                                        > parameter205
                                      THEN <<
                                        [
                                          terminalArg252 \in { TRUE, FALSE } |->
                                            <<<<FALSE, var0, <<"1">>>>>>
                                        ]
                                      >>[
                                        1
                                      ][
                                        (LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp253 == FALSE
                                        IN
                                        LET (*
                                          @type: (() => Bool);
                                        *)
                                        LocalOp254 == var0
                                        IN
                                        FALSE)
                                      ][
                                        1
                                      ]
                                      ELSE (Head((<<
                                        <<<<TRUE, TRUE, <<"1">>>>>>, <<
                                          <<FALSE, FALSE, <<"2">>>>
                                        >>, <<<<TRUE, TRUE, <<"3">>>>>>
                                      >>
                                        \o <<
                                          <<<<TRUE, TRUE, <<"1">>>>>>, <<
                                            <<FALSE, FALSE, <<"2">>>>
                                          >>, <<<<TRUE, TRUE, <<"3">>>>>>
                                        >>)))[
                                        1
                                      ]
                                ][
                                  var1
                                ]
                              [] OTHER -> <<var0, FALSE, <<"1", "2", "3">>>>),
                            (CHOOSE bound255 \in {}
                              \ [
                                [
                                  terminalArg256 \in { 1, 2, 3 } |->
                                    [
                                      terminalArg257 \in {[field89 |-> 1]} |->
                                        [
                                          terminalArg258 \in
                                            {{[
                                              indexedArg259 \in {<<"1">>} |->
                                                {TRUE}
                                            ]}} |->
                                            <<{<<TRUE, TRUE, <<"1">>>>}>>
                                        ]
                                    ]
                                ][
                                  parameter205
                                ] EXCEPT
                                  ![IF var0
                                  THEN [field89 |-> 1]
                                  ELSE [field89 |-> parameter205]] =
                                    LET (*
                                      @type: ((Str) => (Set((Seq(Str) -> Set(Bool))) -> <<Set(<<Bool, Bool, Seq(Str)>>)>>));
                                    *)
                                    LocalOp261(parameter260) ==
                                      [
                                        terminalArg262 \in
                                          { {[
                                              indexedArg263 \in {<<"1">>} |->
                                                {TRUE}
                                            ]},
                                            {[
                                              indexedArg264 \in {<<"2">>} |->
                                                {FALSE}
                                            ]},
                                            {[
                                              indexedArg265 \in {<<"3">>} |->
                                                {TRUE}
                                            ]} } |->
                                          <<{<<TRUE, TRUE, <<"1">>>>}>>
                                      ]
                                    IN
                                    LET (*
                                      @type: (() => (Set((Seq(Str) -> Set(Bool))) -> <<Set(<<Bool, Bool, Seq(Str)>>)>>));
                                    *)
                                    LocalOp266 ==
                                      [
                                        terminalArg267 \in
                                          { {[
                                              indexedArg268 \in {<<"1">>} |->
                                                {TRUE}
                                            ]},
                                            {[
                                              indexedArg269 \in {<<"2">>} |->
                                                {FALSE}
                                            ]},
                                            {[
                                              indexedArg270 \in {<<"3">>} |->
                                                {TRUE}
                                            ]} } |->
                                          <<{<<TRUE, TRUE, <<"1">>>>}>>
                                      ]
                                    IN
                                    [
                                      terminalArg271 \in
                                        { {[
                                            indexedArg272 \in {<<"1">>} |->
                                              {TRUE}
                                          ]},
                                          {[
                                            indexedArg273 \in {<<"2">>} |->
                                              {FALSE}
                                          ]},
                                          {[
                                            indexedArg274 \in {<<"3">>} |->
                                              {TRUE}
                                          ]} } |->
                                        <<{<<TRUE, TRUE, <<"1">>>>}>>
                                    ]
                              ][
                                [field89 |-> 1]
                              ][
                                { [ indexedArg275 \in {<<"1">>} |-> {TRUE} ],
                                  [ indexedArg276 \in {<<"2">>} |-> {FALSE} ],
                                  [ indexedArg277 \in {<<"3">>} |-> {TRUE} ] }
                              ][
                                1
                              ]:
                              FALSE),
                            <<var0, FALSE, <<"1", "2", "3">>>>,
                            <<var0, FALSE, <<"1", "2", "3">>>> })
                            \o <<
                              {<<TRUE, TRUE, <<"1">>>>}, {<<
                                FALSE, FALSE, <<"2">>
                              >>}, {<<TRUE, TRUE, <<"3">>>>}
                            >>))
                          ELSE { <<TRUE, TRUE, <<"1">>>>,
                            <<FALSE, FALSE, <<"2">>>>,
                            <<TRUE, TRUE, <<"3">>>> })
                        ][
                          parameter205
                        ] EXCEPT
                          ![1] = var0
                      ] EXCEPT
                        ![1] = FALSE
                    ]
                  IN
                  <<var0, [ terminalArg278 \in { TRUE, FALSE } |-> FALSE ]>>))
                  = <<var0, [ terminalArg279 \in { TRUE, FALSE } |-> FALSE ]>>
                  -> 1)
                ^ parameter205
            IN
            Head(<<
              <<
                [field56 |->
                    <<
                      <<{"value1_OF_MODEL"}>>, <<<<1>>>>, <<
                        [ indexedArg280 \in {1} |-> TRUE ]
                      >>, <<<<"value1_OF_MODEL">>>>
                    >>,
                  field57 |-> {[ indexedArg281 \in {1} |-> "value1_OF_MODEL" ]},
                  field58 |-> "value1_OF_MODEL",
                  field59 |-> "value1_OF_MODEL"]
              >>, <<
                [field56 |->
                    <<
                      <<{"value2_OF_MODEL"}>>, <<<<2>>>>, <<
                        [ indexedArg282 \in {2} |-> FALSE ]
                      >>, <<<<"value2_OF_MODEL">>>>
                    >>,
                  field57 |-> {[ indexedArg283 \in {2} |-> "value2_OF_MODEL" ]},
                  field58 |-> "value2_OF_MODEL",
                  field59 |-> "value2_OF_MODEL"]
              >>, <<
                [field56 |->
                    <<
                      <<{"value3_OF_MODEL"}>>, <<<<3>>>>, <<
                        [ indexedArg284 \in {3} |-> TRUE ]
                      >>, <<<<"value3_OF_MODEL">>>>
                    >>,
                  field57 |-> {[ indexedArg285 \in {3} |-> "value3_OF_MODEL" ]},
                  field58 |-> "value3_OF_MODEL",
                  field59 |-> "value3_OF_MODEL"]
              >>
            >>))), 1, 1))))))[
          "field56"
        ][
          3
        ][
          1
        ],
        [ terminalArg286 \in { 1, 2, 3 } |-> var0 ],
        [ terminalArg287 \in { 1, 2, 3 } |-> FALSE ],
        [ terminalArg288 \in { 1, 2, 3 } |-> var0 ] }:
        step < 5
          /\ var0' = FALSE
          /\ UNCHANGED (<<var1, var2>>)
          /\ step' = step + 1))
    \/ UNCHANGED (<<var0, var1, var2, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  Cardinality({})
    + Head((Head(<<>>[
      (((Cardinality((UNION ((LET (*
        @type: (() => Set(Str));
      *)
      LocalOp3 ==
        [field6 |->
            (((CASE FALSE
                -> <<
                  [
                    (Head([
                      (CHOOSE bound4 \in {(LET (*
                        @type: ((<<(Int -> Set(Int)), Str, Set(Int)>>) => (Bool -> Int));
                      *)
                      LocalOp6(parameter5) ==
                        CASE var0 <=> FALSE => ~var0
                            -> Head(<<
                              [ indexedArg7 \in {TRUE} |-> 1 ], [
                                indexedArg8 \in {FALSE} |->
                                  2
                              ], [ indexedArg9 \in {TRUE} |-> 3 ]
                            >>)
                          [] var0
                            -> (CASE FALSE
                                -> <<
                                  [ indexedArg10 \in {TRUE} |-> 1 ], [
                                    indexedArg11 \in {FALSE} |->
                                      2
                                  ], [ indexedArg12 \in {TRUE} |-> 3 ]
                                >>
                              [] var0
                                -> <<
                                  [ indexedArg13 \in {TRUE} |-> 1 ], [
                                    indexedArg14 \in {FALSE} |->
                                      2
                                  ], [ indexedArg15 \in {TRUE} |-> 3 ]
                                >>
                              [] FALSE
                                -> <<
                                  [ indexedArg16 \in {TRUE} |-> 1 ], [
                                    indexedArg17 \in {FALSE} |->
                                      2
                                  ], [ indexedArg18 \in {TRUE} |-> 3 ]
                                >>
                              [] var0
                                -> <<
                                  [ indexedArg19 \in {TRUE} |-> 1 ], [
                                    indexedArg20 \in {FALSE} |->
                                      2
                                  ], [ indexedArg21 \in {TRUE} |-> 3 ]
                                >>)[
                              (-step)
                            ]
                      IN
                      [
                        (label22 ::
                          <<
                            <<
                              <<<<"value1_OF_MODEL">>>>, <<
                                <<"value2_OF_MODEL">>
                              >>
                            >>
                          >>) EXCEPT
                          ![1] =
                            Tail([
                              <<
                                <<<<"value1_OF_MODEL">>>>, <<
                                  <<"value2_OF_MODEL">>
                                >>
                              >> EXCEPT
                                ![1] =
                                  <<
                                    <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                                  >>
                            ])
                      ])[
                        1
                      ]}:
                        label23(bound4) :: var0) EXCEPT
                        ![3] =
                          [
                            ((CASE {(LET (*
                                @type: (() => <<Str>>);
                              *)
                              LocalOp24 ==
                                CHOOSE bound25 \in { <<"1">>, <<"2">>, <<"3">> }:
                                  FALSE
                              IN
                              CHOOSE bound26 \in { <<"1">>, <<"2">>, <<"3">> }:
                                var0)}
                                \subseteq (LET (*
                                  @type: (() => Seq(<<Bool, Str>>));
                                *)
                                LocalOp27 ==
                                  [
                                    <<
                                      <<<<TRUE, "1">>>>, <<<<FALSE, "2">>>>, <<
                                        <<TRUE, "3">>
                                      >>
                                    >>[
                                      step
                                    ] EXCEPT
                                      ![step] =
                                        LET (*
                                          @type: (() => { field14: Bool, field15: Seq(Bool) });
                                        *)
                                        LocalOp28 ==
                                          [field14 |-> FALSE,
                                            field15 |-> <<TRUE, FALSE>>]
                                        IN
                                        <<var0, "">>
                                  ]
                                IN
                                LET (*
                                  @type: (() => Seq(Int));
                                *)
                                LocalOp29 ==
                                  Head(<<<<1>>, <<2>>, <<3>>>>)
                                    \o [field16 |-> <<1, 2, 3>>,
                                      field17 |->
                                        <<
                                          [
                                            terminalArg30 \in { 1, 2, 3 } |->
                                              1
                                          ]
                                        >>][
                                      "field16"
                                    ]
                                IN
                                LET (*
                                  @type: ((MODEL) => (MODEL -> Int));
                                *)
                                LocalOp32(parameter31) ==
                                  (CASE FALSE
                                      -> [
                                        terminalArg33 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          [
                                            terminalArg34 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              step
                                          ]
                                      ]
                                    [] var0
                                      -> [
                                        terminalArg35 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          [
                                            terminalArg36 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              1
                                          ]
                                      ]
                                    [] OTHER
                                      -> [
                                        terminalArg37 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          [
                                            terminalArg38 \in
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" } |->
                                              step
                                          ]
                                      ])[
                                    [
                                      terminalArg39 \in { {1}, {2}, {3} } |->
                                        <<"1", "2", "3">>
                                    ][
                                      { 1, 2, 3 }
                                    ]
                                  ]
                                IN
                                { (CHOOSE bound40 \in { <<"1">>,
                                    <<"2">>,
                                    <<"3">> }:
                                    FALSE),
                                  [
                                    terminalArg41 \in
                                      { [field18 |-> TRUE,
                                          field19 |-> "value1_OF_MODEL",
                                          field20 |-> TRUE],
                                        [field18 |-> FALSE,
                                          field19 |-> "value2_OF_MODEL",
                                          field20 |-> FALSE] } |->
                                      <<"">>
                                  ][
                                    [field18 |-> var0,
                                      field19 |-> var1,
                                      field20 |-> FALSE]
                                  ],
                                  (Head(<<<<"1">>, <<"2">>, <<"3">>>>)),
                                  <<<<"1">>, <<"2">>, <<"3">>>>[1],
                                  (CHOOSE bound42 \in { <<"1">>,
                                    <<"2">>,
                                    <<"3">> }:
                                    var0) })
                                -> CASE <<
                                    { "value1_OF_MODEL", "value2_OF_MODEL" }, FALSE,
                                    [field0 |-> var0, field1 |-> ""]
                                  >>[
                                    2
                                  ]
                                    -> <<
                                      <<"value1_OF_MODEL">>, <<
                                        "value2_OF_MODEL"
                                      >>
                                    >>)
                              \o <<
                                <<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>
                              >>) EXCEPT
                              ![step] = <<"default_OF_MODEL">>
                          ]
                    ])) EXCEPT
                      ![1] = <<var1>>
                  ][
                    step
                  ], <<"default_OF_MODEL">>
                >>)
              \o <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>)
              \o <<<<"value1_OF_MODEL">>, <<"value2_OF_MODEL">>>>)[
              1
            ],
          field7 |-> FALSE,
          field8 |-> { "1", "2", "3" },
          field9 |-> step,
          field10 |-> [ terminalArg43 \in { 1, 2, 3 } |-> { 1, 2, 3 } ],
          field11 |-> <<{ "1", "2", "3" }>>,
          field12 |-> "",
          field13 |-> <<{"1"}, {"2"}, {"3"}>>][
          "field8"
        ]
          \intersect { "1", "2", "3" }
      IN
      [field5 |->
          { {[
              indexedArg44 \in {[field4 |-> TRUE]} |->
                [ indexedArg45 \in {{1}} |-> <<TRUE, 1>> ]
            ]},
            {[
              indexedArg46 \in {[field4 |-> FALSE]} |->
                [ indexedArg47 \in {{2}} |-> <<FALSE, 2>> ]
            ]},
            {[
              indexedArg48 \in {[field4 |-> TRUE]} |->
                [ indexedArg49 \in {{3}} |-> <<TRUE, 3>> ]
            ]} }])[
        "field5"
      ])))
        - 1)
        % step)
        * 1)
    ]))[
      "field3"
    ])
    < step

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
