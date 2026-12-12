------------------------------- MODULE FuzzInput -------------------------------

EXTENDS Integers, Sequences, FiniteSets, TLC, Apalache, Variants

VARIABLE
  (*
    @type: <<Int>>;
  *)
  var0

VARIABLE
  (*
    @type: Int;
  *)
  step

(*
  @type: (() => Set(<<{ field0: MODEL, field1: Int }>>));
*)
Op1 ==
  {[field3 |->
      (Head((Tail((CHOOSE bound2 \in [field11 |->
          (label3 ::
            (LET (*
              @type: (() => ({ field12: Bool } -> Seq(((({ field10: MODEL, field7: Str, field8: Str, field9: Str } -> Bool) -> Int) -> Set((Str -> Seq({ field4: { field2: <<{ field0: MODEL, field1: Int }>> }, field5: Int, field6: Seq((MODEL -> Bool)) })))))));
            *)
            LocalOp4 ==
              CHOOSE bound5 \in [{ ((CASE CASE CASE CHOOSE bound6 \in { (LET (*
                          @type: (() => Bool);
                        *)
                        LocalOp7 ==
                          ((IF FALSE
                            THEN [field13 |-> <<"", { TRUE, FALSE }>>,
                              field14 |->
                                { [
                                    indexedArg8 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [
                                    indexedArg9 \in {"2"} |->
                                      "value2_OF_MODEL"
                                  ],
                                  [
                                    indexedArg10 \in {"3"} |->
                                      "value3_OF_MODEL"
                                  ] }]
                            ELSE [field13 |-> <<"", { TRUE, FALSE }>>,
                              field14 |->
                                { [
                                    indexedArg11 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [
                                    indexedArg12 \in {"2"} |->
                                      "value2_OF_MODEL"
                                  ],
                                  [
                                    indexedArg13 \in {"3"} |->
                                      "value3_OF_MODEL"
                                  ] }])
                              = (CHOOSE bound14 \in { [field13 |->
                                    <<"1", {TRUE}>>,
                                  field14 |->
                                    {[
                                      indexedArg15 \in {"1"} |->
                                        "value1_OF_MODEL"
                                    ]}],
                                [field13 |-> <<"2", {FALSE}>>,
                                  field14 |->
                                    {[
                                      indexedArg16 \in {"2"} |->
                                        "value2_OF_MODEL"
                                    ]}],
                                [field13 |-> <<"3", {TRUE}>>,
                                  field14 |->
                                    {[
                                      indexedArg17 \in {"3"} |->
                                        "value3_OF_MODEL"
                                    ]}] }:
                                FALSE)
                              => Head(<<
                                [
                                  indexedArg18 \in {TRUE} |->
                                    "value1_OF_MODEL"
                                ], [
                                  indexedArg19 \in {FALSE} |->
                                    "value2_OF_MODEL"
                                ]
                              >>)
                                \in (IF FALSE
                                THEN { [
                                    indexedArg20 \in {TRUE} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [
                                    indexedArg21 \in {FALSE} |->
                                      "value2_OF_MODEL"
                                  ] }
                                ELSE { [
                                    indexedArg22 \in {TRUE} |->
                                      "value1_OF_MODEL"
                                  ],
                                  [
                                    indexedArg23 \in {FALSE} |->
                                      "value2_OF_MODEL"
                                  ] }))
                        IN
                        \E q24 \in { (CASE 1 <= 1 -> label25 :: 1
                            [] IF FALSE THEN FALSE ELSE FALSE
                              -> [field15 |-> 1,
                                field16 |->
                                  <<"value1_OF_MODEL", "value2_OF_MODEL">>][
                                "field15"
                              ]
                            [] FALSE /\ FALSE /\ FALSE -> 1 ^ 1
                            [] OTHER -> -1),
                          (label26 :: <<1, 2>>)[34],
                          <<
                            <<1>>, "default_OF_MODEL", { "value1_OF_MODEL",
                              "value2_OF_MODEL" }
                          >>[
                            1
                          ][
                            1
                          ] }:
                          (CHOOSE bound27 \in { [
                              indexedArg28 \in {<<"value1_OF_MODEL">>} |->
                                1
                            ],
                            [ indexedArg29 \in {<<"value2_OF_MODEL">>} |-> 2 ],
                            [ indexedArg30 \in {<<"value3_OF_MODEL">>} |-> 3 ] }:
                            FALSE)[
                            (LET (*
                              @type: (() => Seq(MODEL));
                            *)
                            LocalOp31 ==
                              <<"value1_OF_MODEL", "value2_OF_MODEL">>
                            IN
                            LET (*
                              @type: (() => MODEL);
                            *)
                            LocalOp32 == "default_OF_MODEL"
                            IN
                            <<"value1_OF_MODEL", "value2_OF_MODEL">>)
                          ]
                            <= Head((Tail(<<1, 2, 3>>)))),
                        (CASE -(1 % 1) < (1 * 1) * 1 ^ 1
                            -> (Head((Head(<<
                              <<<<<<TRUE>>>>>>, <<<<<<FALSE>>>>>>
                            >>))))[
                              (CHOOSE bound33 \in { 1, 2, 3 } \ { 1, 2, 3 }:
                                TRUE)
                            ])[
                          (Append(((label34 :: <<1, 2, 3>>)
                            \o (CASE FALSE -> <<1, 2, 3>>
                              [] FALSE -> <<1, 2, 3>>
                              [] FALSE -> <<1, 2, 3>>)), (Cardinality({
                            (<<1, 2, 3>>):
                              mapped35 \in { <<TRUE>>, <<FALSE>> }
                          }))))[
                            <<1, 2, 3>>[
                              (Head(<<
                                { <<"1">>, <<"2">>, <<"3">> }, <<1, 2, 3>>
                              >>[
                                2
                              ]))
                            ]
                          ]
                        ] }:
                        (label36(bound6) ::
                          (CHOOSE bound37 \in {
                            (Head(<<
                              <<
                                1, "1", [
                                  indexedArg39 \in {<<TRUE>>} |->
                                    [field17 |-> 1]
                                ]
                              >>, <<
                                2, "2", [
                                  indexedArg40 \in {<<FALSE>>} |->
                                    [field17 |-> 2]
                                ]
                              >>, <<
                                3, "3", [
                                  indexedArg41 \in {<<TRUE>>} |->
                                    [field17 |-> 3]
                                ]
                              >>
                            >>)):
                              mapped38 \in
                                { <<<<TRUE>>>>, <<<<FALSE>>>> }
                                  \intersect { <<<<TRUE>>>>, <<<<FALSE>>>> }
                          }:
                            { (""): mapped42 \in { TRUE, FALSE } }
                              \subseteq DOMAIN ([field18 |->
                                  [
                                    terminalArg43 \in
                                      { [ indexedArg44 \in {1} |-> "1" ],
                                        [ indexedArg45 \in {2} |-> "2" ],
                                        [ indexedArg46 \in {3} |-> "3" ] } |->
                                      ""
                                  ],
                                field19 |->
                                  <<{"value1_OF_MODEL"}, {"value2_OF_MODEL"}>>,
                                field20 |-> bound6])))[
                          1
                        ]
                          \in { ((label47(bound6) ::
                              (Len(<<
                                [field21 |-> <<"1">>], [field21 |-> <<"1">>], [field21 |->
                                    <<"1">>], [field21 |-> <<"1">>], [field21 |->
                                    <<"1">>], [field21 |-> <<"1">>]
                              >>)))
                              * [field23 |-> "default_OF_MODEL",
                                field24 |->
                                  <<
                                    1, <<FALSE, [field22 |-> 1]>>, <<
                                      {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                    >>, ""
                                  >>][
                                "field24"
                              ][
                                1
                              ]),
                            (((LET (*
                              @type: (() => Bool);
                            *)
                            LocalOp48 == bound6
                            IN
                            LET (*
                              @type: ((Str) => Int);
                            *)
                            LocalOp50(parameter49) == 1
                            IN
                            LET (*
                              @type: (({ field25: Seq({ field26: Int, field27: Bool, field28: Str, field29: Bool }), field30: Int }, Bool) => Bool);
                            *)
                            LocalOp53(parameter51, parameter52) == parameter52
                            IN
                            1)
                              - Head((CASE bound6 -> <<1, 2, 3>>
                                [] FALSE -> <<1, 2, 3>>)))
                              ^ (CASE bound6
                                  -> [
                                    terminalArg54 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg55 \in
                                          { [field31 |-> "1",
                                              field32 |-> "1",
                                              field33 |-> TRUE],
                                            [field31 |-> "2",
                                              field32 |-> "2",
                                              field33 |-> FALSE],
                                            [field31 |-> "3",
                                              field32 |-> "3",
                                              field33 |-> TRUE] } |->
                                          1
                                      ]
                                  ]
                                [] FALSE
                                  -> [
                                    terminalArg56 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg57 \in
                                          { [field31 |-> "1",
                                              field32 |-> "1",
                                              field33 |-> TRUE],
                                            [field31 |-> "2",
                                              field32 |-> "2",
                                              field33 |-> FALSE],
                                            [field31 |-> "3",
                                              field32 |-> "3",
                                              field33 |-> TRUE] } |->
                                          1
                                      ]
                                  ]
                                [] bound6
                                  -> [
                                    terminalArg58 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg59 \in
                                          { [field31 |-> "1",
                                              field32 |-> "1",
                                              field33 |-> TRUE],
                                            [field31 |-> "2",
                                              field32 |-> "2",
                                              field33 |-> FALSE],
                                            [field31 |-> "3",
                                              field32 |-> "3",
                                              field33 |-> TRUE] } |->
                                          1
                                      ]
                                  ]
                                [] OTHER
                                  -> [
                                    terminalArg60 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      [
                                        terminalArg61 \in
                                          { [field31 |-> "1",
                                              field32 |-> "1",
                                              field33 |-> TRUE],
                                            [field31 |-> "2",
                                              field32 |-> "2",
                                              field33 |-> FALSE],
                                            [field31 |-> "3",
                                              field32 |-> "3",
                                              field33 |-> TRUE] } |->
                                          1
                                      ]
                                  ])[
                                <<"default_OF_MODEL", "">>[1]
                              ][
                                (IF FALSE
                                THEN [field34 |->
                                    [field31 |-> "",
                                      field32 |-> "",
                                      field33 |-> bound6]]
                                ELSE [field34 |->
                                    [field31 |-> "",
                                      field32 |-> "",
                                      field33 |-> FALSE]])[
                                  "field34"
                                ]
                              ]) }
                        -> [
                          (CHOOSE bound62 \in {
                            filtered63 \in
                              {<<
                                [field35 |-> 1, field36 |-> ""], [
                                  terminalArg64 \in { <<TRUE>>, <<FALSE>> } |->
                                    1
                                ], "default_OF_MODEL", FALSE, { <<"1", TRUE>>,
                                  <<"2", FALSE>>,
                                  <<"3", TRUE>> }, <<<<TRUE, FALSE>>>>
                              >>}:
                              1 < 1
                          }:
                            [field37 |-> bound62,
                              field38 |-> "default_OF_MODEL"][
                              "field37"
                            ][
                              4
                            ])[
                            6
                          ][
                            1
                          ] EXCEPT
                            ![(CHOOSE bound65 \in DOMAIN (IF CHOOSE bound66 \in {
                            TRUE,
                              FALSE }:
                              bound66
                            THEN <<
                              [ indexedArg67 \in {<<"value1_OF_MODEL">>} |-> 1 ],
                              [ indexedArg68 \in {<<"value2_OF_MODEL">>} |-> 2 ],
                              [ indexedArg69 \in {<<"value3_OF_MODEL">>} |-> 3 ]
                            >>
                            ELSE <<
                              [ indexedArg70 \in {<<"value1_OF_MODEL">>} |-> 1 ],
                              [ indexedArg71 \in {<<"value2_OF_MODEL">>} |-> 2 ],
                              [ indexedArg72 \in {<<"value3_OF_MODEL">>} |-> 3 ]
                            >>):
                              FALSE)
                              + 1] =
                              FALSE
                        ][
                          1
                        ]
                      -> FALSE
                    -> <<[field12 |-> TRUE], [field12 |-> FALSE]>>
                  [] FALSE -> <<[field12 |-> TRUE], [field12 |-> FALSE]>>)
                  \o <<[field12 |-> TRUE], [field12 |-> FALSE]>>)[
                  1
                ],
                [field12 |-> FALSE],
                [field12 |-> FALSE],
                [field12 |-> FALSE] }
                -> { <<
                    [
                      indexedArg73 \in
                        {[
                          indexedArg74 \in
                            {[
                              indexedArg75 \in
                                {[field7 |-> "1",
                                  field8 |-> "1",
                                  field9 |-> "1",
                                  field10 |-> "value1_OF_MODEL"]} |->
                                TRUE
                            ]} |->
                            1
                        ]} |->
                        {[
                          indexedArg76 \in {"1"} |->
                            <<
                              [field4 |->
                                  [field2 |->
                                      <<
                                        [field0 |-> "value1_OF_MODEL",
                                          field1 |-> 1]
                                      >>],
                                field5 |-> 1,
                                field6 |->
                                  <<
                                    [
                                      indexedArg77 \in {"value1_OF_MODEL"} |->
                                        TRUE
                                    ]
                                  >>]
                            >>
                        ]}
                    ]
                  >>,
                  <<
                    [
                      indexedArg78 \in
                        {[
                          indexedArg79 \in
                            {[
                              indexedArg80 \in
                                {[field7 |-> "2",
                                  field8 |-> "2",
                                  field9 |-> "2",
                                  field10 |-> "value2_OF_MODEL"]} |->
                                FALSE
                            ]} |->
                            2
                        ]} |->
                        {[
                          indexedArg81 \in {"2"} |->
                            <<
                              [field4 |->
                                  [field2 |->
                                      <<
                                        [field0 |-> "value2_OF_MODEL",
                                          field1 |-> 2]
                                      >>],
                                field5 |-> 2,
                                field6 |->
                                  <<
                                    [
                                      indexedArg82 \in {"value2_OF_MODEL"} |->
                                        FALSE
                                    ]
                                  >>]
                            >>
                        ]}
                    ]
                  >>,
                  <<
                    [
                      indexedArg83 \in
                        {[
                          indexedArg84 \in
                            {[
                              indexedArg85 \in
                                {[field7 |-> "3",
                                  field8 |-> "3",
                                  field9 |-> "3",
                                  field10 |-> "value3_OF_MODEL"]} |->
                                TRUE
                            ]} |->
                            3
                        ]} |->
                        {[
                          indexedArg86 \in {"3"} |->
                            <<
                              [field4 |->
                                  [field2 |->
                                      <<
                                        [field0 |-> "value3_OF_MODEL",
                                          field1 |-> 3]
                                      >>],
                                field5 |-> 3,
                                field6 |->
                                  <<
                                    [
                                      indexedArg87 \in {"value3_OF_MODEL"} |->
                                        TRUE
                                    ]
                                  >>]
                            >>
                        ]}
                    ]
                  >> }]:
                FALSE
            IN
            LET (*
              @type: (() => { field39: { field40: { field41: MODEL }, field42: <<Int, MODEL, Bool, Int, MODEL>>, field43: (MODEL -> Bool) }, field44: Seq({ field45: Bool }), field46: Set(Set(Str)) });
            *)
            LocalOp88 ==
              [field39 |->
                  [field40 |-> [field41 |-> "default_OF_MODEL"],
                    field42 |->
                      <<1, "default_OF_MODEL", FALSE, 1, "default_OF_MODEL">>,
                    field43 |->
                      [
                        terminalArg89 \in
                          { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                          FALSE
                      ]],
                field44 |-> <<[field45 |-> TRUE], [field45 |-> FALSE]>>,
                field46 |-> { {"1"}, {"2"}, {"3"} }]
            IN
            LET (*
              @type: (() => ({ field12: Bool } -> Seq(((({ field10: MODEL, field7: Str, field8: Str, field9: Str } -> Bool) -> Int) -> Set((Str -> Seq({ field4: { field2: <<{ field0: MODEL, field1: Int }>> }, field5: Int, field6: Seq((MODEL -> Bool)) })))))));
            *)
            LocalOp90 ==
              [
                terminalArg91 \in { [field12 |-> TRUE], [field12 |-> FALSE] } |->
                  <<
                    [
                      indexedArg92 \in
                        {[
                          indexedArg93 \in
                            {[
                              indexedArg94 \in
                                {[field7 |-> "1",
                                  field8 |-> "1",
                                  field9 |-> "1",
                                  field10 |-> "value1_OF_MODEL"]} |->
                                TRUE
                            ]} |->
                            1
                        ]} |->
                        {[
                          indexedArg95 \in {"1"} |->
                            <<
                              [field4 |->
                                  [field2 |->
                                      <<
                                        [field0 |-> "value1_OF_MODEL",
                                          field1 |-> 1]
                                      >>],
                                field5 |-> 1,
                                field6 |->
                                  <<
                                    [
                                      indexedArg96 \in {"value1_OF_MODEL"} |->
                                        TRUE
                                    ]
                                  >>]
                            >>
                        ]}
                    ], [
                      indexedArg97 \in
                        {[
                          indexedArg98 \in
                            {[
                              indexedArg99 \in
                                {[field7 |-> "2",
                                  field8 |-> "2",
                                  field9 |-> "2",
                                  field10 |-> "value2_OF_MODEL"]} |->
                                FALSE
                            ]} |->
                            2
                        ]} |->
                        {[
                          indexedArg100 \in {"2"} |->
                            <<
                              [field4 |->
                                  [field2 |->
                                      <<
                                        [field0 |-> "value2_OF_MODEL",
                                          field1 |-> 2]
                                      >>],
                                field5 |-> 2,
                                field6 |->
                                  <<
                                    [
                                      indexedArg101 \in {"value2_OF_MODEL"} |->
                                        FALSE
                                    ]
                                  >>]
                            >>
                        ]}
                    ], [
                      indexedArg102 \in
                        {[
                          indexedArg103 \in
                            {[
                              indexedArg104 \in
                                {[field7 |-> "3",
                                  field8 |-> "3",
                                  field9 |-> "3",
                                  field10 |-> "value3_OF_MODEL"]} |->
                                TRUE
                            ]} |->
                            3
                        ]} |->
                        {[
                          indexedArg105 \in {"3"} |->
                            <<
                              [field4 |->
                                  [field2 |->
                                      <<
                                        [field0 |-> "value3_OF_MODEL",
                                          field1 |-> 3]
                                      >>],
                                field5 |-> 3,
                                field6 |->
                                  <<
                                    [
                                      indexedArg106 \in {"value3_OF_MODEL"} |->
                                        TRUE
                                    ]
                                  >>]
                            >>
                        ]}
                    ]
                  >>
              ]
            IN
            [
              terminalArg107 \in { [field12 |-> TRUE], [field12 |-> FALSE] } |->
                <<
                  [
                    indexedArg108 \in
                      {[
                        indexedArg109 \in
                          {[
                            indexedArg110 \in
                              {[field7 |-> "1",
                                field8 |-> "1",
                                field9 |-> "1",
                                field10 |-> "value1_OF_MODEL"]} |->
                              TRUE
                          ]} |->
                          1
                      ]} |->
                      {[
                        indexedArg111 \in {"1"} |->
                          <<
                            [field4 |->
                                [field2 |->
                                    <<
                                      [field0 |-> "value1_OF_MODEL",
                                        field1 |-> 1]
                                    >>],
                              field5 |-> 1,
                              field6 |->
                                <<
                                  [
                                    indexedArg112 \in {"value1_OF_MODEL"} |->
                                      TRUE
                                  ]
                                >>]
                          >>
                      ]}
                  ], [
                    indexedArg113 \in
                      {[
                        indexedArg114 \in
                          {[
                            indexedArg115 \in
                              {[field7 |-> "2",
                                field8 |-> "2",
                                field9 |-> "2",
                                field10 |-> "value2_OF_MODEL"]} |->
                              FALSE
                          ]} |->
                          2
                      ]} |->
                      {[
                        indexedArg116 \in {"2"} |->
                          <<
                            [field4 |->
                                [field2 |->
                                    <<
                                      [field0 |-> "value2_OF_MODEL",
                                        field1 |-> 2]
                                    >>],
                              field5 |-> 2,
                              field6 |->
                                <<
                                  [
                                    indexedArg117 \in {"value2_OF_MODEL"} |->
                                      FALSE
                                  ]
                                >>]
                          >>
                      ]}
                  ], [
                    indexedArg118 \in
                      {[
                        indexedArg119 \in
                          {[
                            indexedArg120 \in
                              {[field7 |-> "3",
                                field8 |-> "3",
                                field9 |-> "3",
                                field10 |-> "value3_OF_MODEL"]} |->
                              TRUE
                          ]} |->
                          3
                      ]} |->
                      {[
                        indexedArg121 \in {"3"} |->
                          <<
                            [field4 |->
                                [field2 |->
                                    <<
                                      [field0 |-> "value3_OF_MODEL",
                                        field1 |-> 3]
                                    >>],
                              field5 |-> 3,
                              field6 |->
                                <<
                                  [
                                    indexedArg122 \in {"value3_OF_MODEL"} |->
                                      TRUE
                                  ]
                                >>]
                          >>
                      ]}
                  ]
                >>
            ]))[
            [field12 |-> FALSE]
          ][
            1
          ]][
        "field11"
      ][
        [
          terminalArg123 \in
            { [
                indexedArg124 \in
                  {[field7 |-> "1",
                    field8 |-> "1",
                    field9 |-> "1",
                    field10 |-> "value1_OF_MODEL"]} |->
                  TRUE
              ],
              [
                indexedArg125 \in
                  {[field7 |-> "2",
                    field8 |-> "2",
                    field9 |-> "2",
                    field10 |-> "value2_OF_MODEL"]} |->
                  FALSE
              ],
              [
                indexedArg126 \in
                  {[field7 |-> "3",
                    field8 |-> "3",
                    field9 |-> "3",
                    field10 |-> "value3_OF_MODEL"]} |->
                  TRUE
              ] } |->
            1
        ]
      ]
        \union { [
            indexedArg127 \in {"1"} |->
              <<
                [field4 |->
                    [field2 |-> <<[field0 |-> "value1_OF_MODEL", field1 |-> 1]>>],
                  field5 |-> 1,
                  field6 |->
                    <<[ indexedArg128 \in {"value1_OF_MODEL"} |-> TRUE ]>>]
              >>
          ],
          [
            indexedArg129 \in {"2"} |->
              <<
                [field4 |->
                    [field2 |-> <<[field0 |-> "value2_OF_MODEL", field1 |-> 2]>>],
                  field5 |-> 2,
                  field6 |->
                    <<[ indexedArg130 \in {"value2_OF_MODEL"} |-> FALSE ]>>]
              >>
          ],
          [
            indexedArg131 \in {"3"} |->
              <<
                [field4 |->
                    [field2 |-> <<[field0 |-> "value3_OF_MODEL", field1 |-> 3]>>],
                  field5 |-> 3,
                  field6 |->
                    <<[ indexedArg132 \in {"value3_OF_MODEL"} |-> TRUE ]>>]
              >>
          ] }:
        FALSE)[
        ""
      ]))))[
        "field4"
      ]][
    "field3"
  ][
    "field2"
  ]}

(*
  @type: (() => Bool);
*)
Op133 ==
  (CASE Head([field47 |-> <<1, 2, 3>>]["field47"]) < <<1, 2, 3>>[(-2)]
      -> CASE CASE label134 ::
            (-1
              >= (LET (*
                @type: ((MODEL, Set({ field48: Set(MODEL), field49: Bool, field50: Set(Str) })) => MODEL);
              *)
              LocalOp137(parameter135, parameter136) == "model138_OF_MODEL"
              IN
              (CHOOSE bound139 \in { (Len((label140 ::
                  (LET (*
                    @type: (() => { field56: { field51: { field52: Str }, field53: <<Bool, Int, Str, Int>>, field54: Int, field55: MODEL }, field57: Seq(Str) });
                  *)
                  LocalOp141 ==
                    (LET (*
                      @type: (() => { field58: Str, field59: (<<Bool, Int, Str>> -> Bool) });
                    *)
                    LocalOp142 ==
                      [
                        (label143 ::
                          (label144 ::
                            [
                              terminalArg145 \in
                                { {"value1_OF_MODEL"}, {"value2_OF_MODEL"} } |->
                                <<
                                  [field58 |-> "1",
                                    field59 |->
                                      [
                                        indexedArg146 \in {<<TRUE, 1, "1">>} |->
                                          TRUE
                                      ]], [field58 |-> "2",
                                    field59 |->
                                      [
                                        indexedArg147 \in {<<FALSE, 2, "2">>} |->
                                          FALSE
                                      ]], [field58 |-> "3",
                                    field59 |->
                                      [
                                        indexedArg148 \in {<<TRUE, 3, "3">>} |->
                                          TRUE
                                      ]]
                                >>
                            ][
                              { (CASE (IF (label149 ::
                                    [
                                      terminalArg150 \in
                                        { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                        "default_OF_MODEL"
                                    ])
                                    \in { (CHOOSE bound151 \in IF LET (*
                                        @type: (() => Bool);
                                      *)
                                      LocalOp152 ==
                                        IF IsFiniteSet({ "value1_OF_MODEL",
                                          "value2_OF_MODEL" })
                                        THEN FALSE
                                        ELSE 1 > 1
                                      IN
                                      {""} = { "", "" }
                                      THEN { [
                                          [field60 |->
                                              [
                                                terminalArg153 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "default_OF_MODEL"
                                              ]][
                                            "field60"
                                          ] EXCEPT
                                            ![LET (*
                                              @type: ((<<Set(Str)>>) => <<{ field61: (Int -> Str), field62: (Bool -> Int), field63: Bool }, MODEL>>);
                                            *)
                                            LocalOp155(parameter154) ==
                                              <<
                                                [field61 |->
                                                    [
                                                      terminalArg156 \in {1} |->
                                                        ""
                                                    ],
                                                  field62 |->
                                                    [
                                                      terminalArg157 \in {TRUE} |->
                                                        1
                                                    ],
                                                  field63 |-> FALSE], "default_OF_MODEL"
                                              >>
                                            IN
                                            LET (*
                                              @type: ((Seq((Bool -> Set(Int)))) => MODEL);
                                            *)
                                            LocalOp159(parameter158) ==
                                              "default_OF_MODEL"
                                            IN
                                            LET (*
                                              @type: (() => Str);
                                            *)
                                            LocalOp160 == ""
                                            IN
                                            LET (*
                                              @type: (() => Int);
                                            *)
                                            LocalOp161 == 1
                                            IN
                                            LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp162 == "default_OF_MODEL"
                                            IN
                                            LET (*
                                              @type: (((MODEL -> Str), Set(Str)) => { field64: Str, field65: Str });
                                            *)
                                            LocalOp165(parameter163, parameter164) ==
                                              [field64 |-> "", field65 |-> ""]
                                            IN
                                            LET (*
                                              @type: (() => MODEL);
                                            *)
                                            LocalOp166 == "default_OF_MODEL"
                                            IN
                                            "default_OF_MODEL"] =
                                              CHOOSE bound167 \in {"value1_OF_MODEL"}:
                                                FALSE
                                        ],
                                        [field66 |->
                                            [
                                              terminalArg168 \in
                                                {"value1_OF_MODEL"} |->
                                                "default_OF_MODEL"
                                            ]][
                                          "field66"
                                        ] }
                                      ELSE CASE (IF FALSE THEN FALSE ELSE FALSE)
                                          => <<
                                            [field67 |-> FALSE,
                                              field68 |-> "default_OF_MODEL",
                                              field69 |->
                                                <<
                                                  "default_OF_MODEL", "", "default_OF_MODEL"
                                                >>,
                                              field70 |-> "default_OF_MODEL"]
                                          >>
                                            = <<
                                              [field67 |-> FALSE,
                                                field68 |-> "default_OF_MODEL",
                                                field69 |->
                                                  <<
                                                    "default_OF_MODEL", "", "default_OF_MODEL"
                                                  >>,
                                                field70 |-> "default_OF_MODEL"]
                                            >>
                                          -> UNION ([
                                            terminalArg169 \in
                                              { <<{<<TRUE>>}>>, <<{<<FALSE>>}>> } |->
                                              {{[
                                                indexedArg170 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "value1_OF_MODEL"
                                              ]}}
                                          ][
                                            <<{<<TRUE>>}, {<<FALSE>>}>>
                                          ])
                                        [] IsFiniteSet((UNION ({ {[
                                            indexedArg171 \in
                                              {[
                                                indexedArg172 \in {1} |->
                                                  [
                                                    indexedArg173 \in {TRUE} |->
                                                      "1"
                                                  ]
                                              ]} |->
                                              <<
                                                [
                                                  indexedArg174 \in {1} |->
                                                    "value1_OF_MODEL"
                                                ]
                                              >>
                                          ]},
                                          {[
                                            indexedArg175 \in
                                              {[
                                                indexedArg176 \in {2} |->
                                                  [
                                                    indexedArg177 \in {FALSE} |->
                                                      "2"
                                                  ]
                                              ]} |->
                                              <<
                                                [
                                                  indexedArg178 \in {2} |->
                                                    "value2_OF_MODEL"
                                                ]
                                              >>
                                          ]} })))
                                          -> UNION ({ {[
                                              indexedArg179 \in
                                                {"value1_OF_MODEL"} |->
                                                "value1_OF_MODEL"
                                            ]},
                                            {[
                                              indexedArg180 \in
                                                {"value2_OF_MODEL"} |->
                                                "value2_OF_MODEL"
                                            ]} }
                                            \ { {[
                                                indexedArg181 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "value1_OF_MODEL"
                                              ]},
                                              {[
                                                indexedArg182 \in
                                                  {"value2_OF_MODEL"} |->
                                                  "value2_OF_MODEL"
                                              ]} })
                                        [] OTHER
                                          -> label183 ::
                                            { [
                                                indexedArg184 \in
                                                  {"value1_OF_MODEL"} |->
                                                  "value1_OF_MODEL"
                                              ],
                                              [
                                                indexedArg185 \in
                                                  {"value2_OF_MODEL"} |->
                                                  "value2_OF_MODEL"
                                              ] }:
                                        (CASE FALSE -> <<FALSE>>[1])
                                          \/ ((IF FALSE
                                            THEN [
                                              terminalArg186 \in { TRUE, FALSE } |->
                                                FALSE
                                            ]
                                            ELSE [
                                              terminalArg187 \in { TRUE, FALSE } |->
                                                FALSE
                                            ])[
                                              (1 = 1)
                                            ])),
                                      <<
                                        (Head(<<
                                          [field72 |-> "1"], [field72 |-> "2"]
                                        >>)), (CHOOSE bound188 \in { <<<<1>>>>,
                                          <<<<2>>>> }:
                                          FALSE)[
                                          (Cardinality({ [field73 |-> TRUE,
                                              field74 |-> "value1_OF_MODEL",
                                              field75 |-> {"1"}],
                                            [field73 |-> FALSE,
                                              field74 |-> "value2_OF_MODEL",
                                              field75 |-> {"2"}] }))
                                        ], [
                                          <<
                                            [field71 |->
                                                [
                                                  indexedArg189 \in
                                                    {"value1_OF_MODEL"} |->
                                                    "value1_OF_MODEL"
                                                ]], [field71 |->
                                                [
                                                  indexedArg190 \in
                                                    {"value2_OF_MODEL"} |->
                                                    "value2_OF_MODEL"
                                                ]]
                                          >> EXCEPT
                                            ![1] =
                                              [field71 |->
                                                  [
                                                    terminalArg191 \in
                                                      { "value1_OF_MODEL",
                                                        "value2_OF_MODEL" } |->
                                                      "default_OF_MODEL"
                                                  ]]
                                        ][
                                          (LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp192 == 1
                                          IN
                                          LET (*
                                            @type: (() => Str);
                                          *)
                                          LocalOp193 == ""
                                          IN
                                          LET (*
                                            @type: (() => MODEL);
                                          *)
                                          LocalOp194 == "default_OF_MODEL"
                                          IN
                                          LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp195 == 1
                                          IN
                                          LET (*
                                            @type: (() => <<Str>>);
                                          *)
                                          LocalOp196 == <<"">>
                                          IN
                                          LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp197 == 1
                                          IN
                                          LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp198 == 1
                                          IN
                                          1)
                                        ]
                                      >>[
                                        3
                                      ][
                                        "field71"
                                      ] }
                                  THEN Len(<<
                                    ((LET (*
                                      @type: (() => Str);
                                    *)
                                    LocalOp199 == [field76 |-> ""]["field76"]
                                    IN
                                    <<<<TRUE>>>>)
                                      \o <<<<TRUE>>>>), <<<<TRUE>>>>, <<
                                      <<TRUE>>
                                    >>, <<<<TRUE>>>>, <<<<TRUE>>>>
                                  >>)
                                  ELSE 1)
                                    < 1
                                    -> "default_OF_MODEL"),
                                "default_OF_MODEL" }
                            ][
                              1
                            ])) EXCEPT
                          !["field58"] = ""
                      ]
                    IN
                    Head(<<
                      [field56 |->
                          [field51 |-> [field52 |-> "1"],
                            field53 |-> <<TRUE, 1, "1", 1>>,
                            field54 |-> 1,
                            field55 |-> "value1_OF_MODEL"],
                        field57 |-> <<"1">>], [field56 |->
                          [field51 |-> [field52 |-> "2"],
                            field53 |-> <<FALSE, 2, "2", 2>>,
                            field54 |-> 2,
                            field55 |-> "value2_OF_MODEL"],
                        field57 |-> <<"2">>], [field56 |->
                          [field51 |-> [field52 |-> "3"],
                            field53 |-> <<TRUE, 3, "3", 3>>,
                            field54 |-> 3,
                            field55 |-> "value3_OF_MODEL"],
                        field57 |-> <<"3">>]
                    >>))
                  IN
                  [field56 |->
                      [field51 |-> [field52 |-> ""],
                        field53 |-> <<FALSE, 1, "", 1>>,
                        field54 |-> 1,
                        field55 |-> "default_OF_MODEL"],
                    field57 |-> <<"1", "2", "3">>])[
                    "field57"
                  ]))),
                1,
                1,
                1,
                1,
                1 }:
                FALSE)
                - 1))
            -> FALSE
          -> <<"default_OF_MODEL", "default_OF_MODEL">>)
    /= <<"default_OF_MODEL", "default_OF_MODEL">>

(*
  @type: (() => Bool);
*)
Act271 ==
  IF (IF \A q272 \in { (UNION DOMAIN (LET (*
      @type: (({ field113: Seq(Set(Int)), field114: Int, field115: Int }) => (Set(Set(Bool)) -> ({ field108: Int, field109: { field110: MODEL, field111: Bool } } -> { field112: Bool })));
    *)
    LocalOp274(parameter273) ==
      [
        terminalArg275 \in { {{TRUE}}, {{FALSE}} } |->
          [
            terminalArg276 \in
              { [field108 |-> 1,
                  field109 |->
                    [field110 |-> "value1_OF_MODEL", field111 |-> TRUE]],
                [field108 |-> 2,
                  field109 |->
                    [field110 |-> "value2_OF_MODEL", field111 |-> FALSE]],
                [field108 |-> 3,
                  field109 |->
                    [field110 |-> "value3_OF_MODEL", field111 |-> TRUE]] } |->
              [field112 |-> FALSE]
          ]
      ]
    IN
    LET (*
      @type: (() => <<Bool, MODEL>>);
    *)
    LocalOp277 ==
      (label278 :: (Head(<<>>)))[
        (LET (*
          @type: (() => Set(Set(Set(Bool))));
        *)
        LocalOp279 ==
          {{ {(CASE IF CASE (label280 ::
                    (Head((Tail((Head((CASE ~((label281 ::
                          (IF (CASE Head(<<TRUE, FALSE>>) -> 2 [] OTHER -> 1 * 1)
                            >= Len(<<TRUE, FALSE>>)
                              - Cardinality({ "value1_OF_MODEL",
                                "value2_OF_MODEL" })
                          THEN LET (*
                            @type: ((Set(Str)) => { field116: Int, field117: (<<MODEL, Int>> -> Set(MODEL)) });
                          *)
                          LocalOp283(parameter282) ==
                            (Head(<<
                              [field118 |->
                                  [field116 |-> 1,
                                    field117 |->
                                      [
                                        indexedArg284 \in
                                          {<<"value1_OF_MODEL", 1>>} |->
                                          {"value1_OF_MODEL"}
                                      ]]], [field118 |->
                                  [field116 |-> 2,
                                    field117 |->
                                      [
                                        indexedArg285 \in
                                          {<<"value2_OF_MODEL", 2>>} |->
                                          {"value2_OF_MODEL"}
                                      ]]], [field118 |->
                                  [field116 |-> 3,
                                    field117 |->
                                      [
                                        indexedArg286 \in
                                          {<<"value3_OF_MODEL", 3>>} |->
                                          {"value3_OF_MODEL"}
                                      ]]]
                            >>))[
                              "field118"
                            ]
                          IN
                          [field110 |->
                              <<"value1_OF_MODEL", "value2_OF_MODEL">>[1],
                            field111 |-> Op133]
                          ELSE (CASE 1 > 1
                              -> <<
                                <<
                                  [field110 |-> "value1_OF_MODEL",
                                    field111 |-> TRUE]
                                >>, <<
                                  [field110 |-> "value2_OF_MODEL",
                                    field111 |-> FALSE]
                                >>
                              >>[
                                1
                              ]
                            [] FALSE
                              -> [
                                <<
                                  [field110 |-> "value1_OF_MODEL",
                                    field111 |-> TRUE], [field110 |->
                                      "value2_OF_MODEL",
                                    field111 |-> FALSE]
                                >> EXCEPT
                                  ![1] =
                                    [field110 |-> "default_OF_MODEL",
                                      field111 |-> FALSE]
                              ]
                            [] CHOOSE bound287 \in { TRUE, FALSE }: FALSE
                              -> CASE FALSE
                                  -> <<
                                    [field110 |-> "value1_OF_MODEL",
                                      field111 |-> TRUE], [field110 |->
                                        "value2_OF_MODEL",
                                      field111 |-> FALSE]
                                  >>
                                [] FALSE
                                  -> <<
                                    [field110 |-> "value1_OF_MODEL",
                                      field111 |-> TRUE], [field110 |->
                                        "value2_OF_MODEL",
                                      field111 |-> FALSE]
                                  >>
                                [] OTHER
                                  -> <<
                                    [field110 |-> "value1_OF_MODEL",
                                      field111 |-> TRUE], [field110 |->
                                        "value2_OF_MODEL",
                                      field111 |-> FALSE]
                                  >>
                            [] 1 >= 1
                              -> LET (*
                                @type: ((Bool, Int) => <<<<MODEL>>>>);
                              *)
                              LocalOp290(parameter288, parameter289) ==
                                <<<<"default_OF_MODEL">>>>
                              IN
                              <<
                                [field110 |-> "value1_OF_MODEL",
                                  field111 |-> TRUE], [field110 |->
                                    "value2_OF_MODEL",
                                  field111 |-> FALSE]
                              >>
                            [] CASE FALSE -> FALSE [] FALSE -> FALSE
                              -> [field120 |->
                                  [field119 |-> <<"default_OF_MODEL", "">>],
                                field121 |-> FALSE,
                                field122 |->
                                  <<
                                    [field110 |-> "value1_OF_MODEL",
                                      field111 |-> TRUE], [field110 |->
                                        "value2_OF_MODEL",
                                      field111 |-> FALSE]
                                  >>,
                                field123 |-> FALSE][
                                "field122"
                              ]
                            [] OTHER
                              -> (LET (*
                                @type: ((Int) => Seq({ field110: MODEL, field111: Bool }));
                              *)
                              LocalOp292(parameter291) ==
                                <<
                                  [field110 |-> "value1_OF_MODEL",
                                    field111 |-> TRUE], [field110 |->
                                      "value2_OF_MODEL",
                                    field111 |-> FALSE]
                                >>
                              IN
                              LET (*
                                @type: (() => Seq({ field110: MODEL, field111: Bool }));
                              *)
                              LocalOp293 ==
                                <<
                                  [field110 |-> "value1_OF_MODEL",
                                    field111 |-> TRUE], [field110 |->
                                      "value2_OF_MODEL",
                                    field111 |-> FALSE]
                                >>
                              IN
                              <<
                                [field110 |-> "value1_OF_MODEL",
                                  field111 |-> TRUE], [field110 |->
                                    "value2_OF_MODEL",
                                  field111 |-> FALSE]
                              >>))[
                            1
                          ]))[
                          "field111"
                        ]
                          => (LET (*
                              @type: ((Bool, MODEL) => { field125: (MODEL -> MODEL), field126: <<Int, <<Bool>>, <<Bool>>>>, field127: Int, field128: <<Str>> });
                            *)
                            LocalOp296(parameter294, parameter295) ==
                              (LET (*
                                @type: (() => { field129: { field125: (MODEL -> MODEL), field126: <<Int, <<Bool>>, <<Bool>>>>, field127: Int, field128: <<Str>> } });
                              *)
                              LocalOp297 ==
                                <<
                                  [field129 |->
                                      [field125 |->
                                          [
                                            indexedArg298 \in
                                              {"value1_OF_MODEL"} |->
                                              "value1_OF_MODEL"
                                          ],
                                        field126 |-> <<1, <<TRUE>>, <<TRUE>>>>,
                                        field127 |-> 1,
                                        field128 |-> <<"1">>]], [field129 |->
                                      [field125 |->
                                          [
                                            indexedArg299 \in
                                              {"value2_OF_MODEL"} |->
                                              "value2_OF_MODEL"
                                          ],
                                        field126 |-> <<2, <<FALSE>>, <<FALSE>>>>,
                                        field127 |-> 2,
                                        field128 |-> <<"2">>]], [field129 |->
                                      [field125 |->
                                          [
                                            indexedArg300 \in
                                              {"value3_OF_MODEL"} |->
                                              "value3_OF_MODEL"
                                          ],
                                        field126 |-> <<3, <<TRUE>>, <<TRUE>>>>,
                                        field127 |-> 3,
                                        field128 |-> <<"3">>]]
                                >>[
                                  1
                                ]
                              IN
                              [field129 |->
                                  [field125 |->
                                      [
                                        terminalArg301 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          "default_OF_MODEL"
                                      ],
                                    field126 |->
                                      <<1, <<parameter294>>, <<FALSE>>>>,
                                    field127 |-> 1,
                                    field128 |-> <<"">>]])[
                                "field129"
                              ]
                            IN
                            LET (*
                              @type: (() => { field124: Bool });
                            *)
                            LocalOp302 ==
                              label303 ::
                                (CHOOSE bound304 \in { [field124 |-> TRUE],
                                  [field124 |-> FALSE] }:
                                  FALSE)
                            IN
                            [
                              [
                                [
                                  terminalArg305 \in
                                    { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                    [field124 |-> FALSE]
                                ] EXCEPT
                                  !["default_OF_MODEL"] = [field124 |-> FALSE]
                              ] EXCEPT
                                !["default_OF_MODEL"] = [field124 |-> FALSE]
                            ][
                              (CHOOSE bound306 \in { "value1_OF_MODEL",
                                "value2_OF_MODEL" }:
                                FALSE)
                            ])[
                              "field124"
                            ])
                          -> SubSeq((IF CHOOSE bound307 \in {(~Op133
                            => <<
                              [field137 |->
                                  { "value1_OF_MODEL", "value2_OF_MODEL" },
                                field138 |-> { <<TRUE>>, <<FALSE>> },
                                field139 |->
                                  <<
                                    [field130 |-> "value1_OF_MODEL",
                                      field131 |-> 1,
                                      field132 |-> "1",
                                      field133 |-> TRUE,
                                      field134 |-> "1"], [field130 |->
                                        "value2_OF_MODEL",
                                      field131 |-> 2,
                                      field132 |-> "2",
                                      field133 |-> FALSE,
                                      field134 |-> "2"], [field130 |->
                                        "value3_OF_MODEL",
                                      field131 |-> 3,
                                      field132 |-> "3",
                                      field133 |-> TRUE,
                                      field134 |-> "3"]
                                  >>,
                                field140 |-> "",
                                field141 |->
                                  <<[field135 |-> FALSE, field136 |-> FALSE]>>,
                                field142 |-> 1]
                            >>[
                              1
                            ][
                              "field140"
                            ]
                              = "")}:
                            (\A q308 \in { (Len(<<"1">>)
                                  % (IF bound307 THEN 1 ELSE 1)),
                                ((IF FALSE THEN 1 ELSE 1) - -1),
                                (1 * 1 % 1) }:
                                ([field143 |-> <<TRUE, FALSE>>]["field143"]
                                  \o (IF bound307
                                  THEN <<TRUE, FALSE>>
                                  ELSE <<TRUE, FALSE>>))[
                                  ([field108 |-> q308,
                                    field109 |->
                                      [field110 |-> "default_OF_MODEL",
                                        field111 |-> FALSE]][
                                    "field108"
                                  ]
                                    \div q308)
                                ])
                              \/ Cardinality(<<
                                { 1, 2, 3 }, { TRUE, FALSE }, <<1, 2, 3>>
                              >>[
                                1
                              ])
                                <= [
                                  terminalArg309 \in { "1", "2", "3" } |->
                                    <<<<1>>>>
                                ][
                                  ""
                                ][
                                  1
                                ][
                                  ([field144 |-> 1]["field144"]
                                    \div <<
                                      1, [field145 |-> { 1, 2, 3 }], 1, { <<
                                          "value1_OF_MODEL"
                                        >>,
                                        <<"value2_OF_MODEL">> }, 1, [field146 |->
                                          [
                                            terminalArg310 \in { TRUE, FALSE } |->
                                              "default_OF_MODEL"
                                          ],
                                        field147 |-> 1,
                                        field148 |-> "",
                                        field149 |->
                                          [
                                            terminalArg311 \in { "1", "2", "3" } |->
                                              "default_OF_MODEL"
                                          ],
                                        field150 |-> ""]
                                    >>[
                                      5
                                    ])
                                ]
                              \/ { [field151 |-> "default_OF_MODEL"]["field151"],
                                "default_OF_MODEL" }
                                \subseteq {(CASE label312(bound307) :: bound307
                                    -> CHOOSE bound313 \in { "value1_OF_MODEL",
                                      "value2_OF_MODEL" }:
                                      FALSE
                                  [] OTHER
                                    -> label314(bound307) :: "default_OF_MODEL")}
                              \/ IsFiniteSet({ (IF bound307
                                THEN {[field152 |-> TRUE,
                                  field153 |-> <<"1">>,
                                  field154 |-> 1,
                                  field155 |-> <<TRUE>>]}
                                ELSE {[field152 |-> TRUE,
                                  field153 |-> <<"1">>,
                                  field154 |-> 1,
                                  field155 |-> <<TRUE>>]}),
                                {[field152 |-> TRUE,
                                  field153 |-> <<"1">>,
                                  field154 |-> 1,
                                  field155 |-> <<TRUE>>]},
                                {[field152 |-> TRUE,
                                  field153 |-> <<"1">>,
                                  field154 |-> 1,
                                  field155 |-> <<TRUE>>]},
                                {[field152 |-> TRUE,
                                  field153 |-> <<"1">>,
                                  field154 |-> 1,
                                  field155 |-> <<TRUE>>]},
                                {[field152 |-> TRUE,
                                  field153 |-> <<"1">>,
                                  field154 |-> 1,
                                  field155 |-> <<TRUE>>]} })
                          THEN <<<<TRUE>>, <<FALSE>>>>
                          ELSE <<<<TRUE>>, <<FALSE>>>>), 1, 1)
                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                        [] FALSE -> <<<<TRUE>>, <<FALSE>>>>
                        [] OTHER -> <<<<TRUE>>, <<FALSE>>>>))))))))
                  /\ FALSE
                  -> FALSE
                [] OTHER -> FALSE
              THEN FALSE
              ELSE FALSE
                -> FALSE
              [] FALSE -> FALSE)},
            { TRUE, FALSE },
            { TRUE, FALSE } }}
        IN
        <<1, 2, 3>>)[
          1
        ]
      ]
    IN
    [
      terminalArg315 \in { {{TRUE}}, {{FALSE}} } |->
        [
          terminalArg316 \in
            { [field108 |-> 1,
                field109 |-> [field110 |-> "value1_OF_MODEL", field111 |-> TRUE]],
              [field108 |-> 2,
                field109 |->
                  [field110 |-> "value2_OF_MODEL", field111 |-> FALSE]],
              [field108 |-> 3,
                field109 |-> [field110 |-> "value3_OF_MODEL", field111 |-> TRUE]]
            } |->
            [field112 |-> FALSE]
        ]
    ])),
    { {TRUE}, {FALSE} },
    { {TRUE}, {FALSE} },
    { {TRUE}, {FALSE} } }:
    FALSE
  THEN 1
  ELSE 1)
    = 1
  THEN var0' = <<1>>
  ELSE var0' \in { <<1>>, <<2>>, <<3>> }

(*
  @type: (() => Bool);
*)
Init ==
  var0
      = (CASE FALSE
          -> CASE (Tail((IF (2
                <= <<
                  [field0 |->
                      label317 ::
                        (CASE ((Head((IF (LET (*
                            @type: (() => <<{ field160: Int, field161: Set(MODEL), field162: MODEL, field163: (Str -> Bool), field164: Str, field165: Set(Bool) }>>);
                          *)
                          LocalOp318 ==
                            label319 ::
                              <<
                                (LET (*
                                  @type: (() => { field160: Int, field161: Set(MODEL), field162: MODEL, field163: (Str -> Bool), field164: Str, field165: Set(Bool) });
                                *)
                                LocalOp320 ==
                                  label321 ::
                                    (Head(<<
                                      [field160 |-> 1,
                                        field161 |-> {"value1_OF_MODEL"},
                                        field162 |-> "value1_OF_MODEL",
                                        field163 |->
                                          [ indexedArg322 \in {"1"} |-> TRUE ],
                                        field164 |-> "1",
                                        field165 |-> {TRUE}], [field160 |-> 2,
                                        field161 |-> {"value2_OF_MODEL"},
                                        field162 |-> "value2_OF_MODEL",
                                        field163 |->
                                          [ indexedArg323 \in {"2"} |-> FALSE ],
                                        field164 |-> "2",
                                        field165 |-> {FALSE}], [field160 |-> 3,
                                        field161 |-> {"value3_OF_MODEL"},
                                        field162 |-> "value3_OF_MODEL",
                                        field163 |->
                                          [ indexedArg324 \in {"3"} |-> TRUE ],
                                        field164 |-> "3",
                                        field165 |-> {TRUE}]
                                    >>))
                                IN
                                <<>>[1])
                              >>
                          IN
                          label325 ::
                            <<
                              [
                                terminalArg326 \in
                                  { <<
                                      <<[ indexedArg327 \in {TRUE} |-> 1 ]>>, [field159 |->
                                          [
                                            indexedArg328 \in
                                              {"value1_OF_MODEL"} |->
                                              1
                                          ]], 1, [
                                        indexedArg329 \in
                                          {[ indexedArg330 \in {1} |-> "1" ]} |->
                                          1
                                      ]
                                    >>,
                                    <<
                                      <<[ indexedArg331 \in {FALSE} |-> 2 ]>>, [field159 |->
                                          [
                                            indexedArg332 \in
                                              {"value2_OF_MODEL"} |->
                                              2
                                          ]], 2, [
                                        indexedArg333 \in
                                          {[ indexedArg334 \in {2} |-> "2" ]} |->
                                          2
                                      ]
                                    >>,
                                    <<
                                      <<[ indexedArg335 \in {TRUE} |-> 3 ]>>, [field159 |->
                                          [
                                            indexedArg336 \in
                                              {"value3_OF_MODEL"} |->
                                              3
                                          ]], 3, [
                                        indexedArg337 \in
                                          {[ indexedArg338 \in {3} |-> "3" ]} |->
                                          3
                                      ]
                                    >> } |->
                                  <<FALSE, "", FALSE, <<FALSE>>>>
                              ]
                            >>)[
                            1
                          ][
                            (label339 ::
                              (CHOOSE bound340 \in CHOOSE bound341 \in {
                                ({ [
                                    [
                                      terminalArg380 \in { {TRUE}, {FALSE} } |->
                                        <<
                                          <<
                                            [ indexedArg381 \in {TRUE} |-> 1 ], [
                                              indexedArg382 \in {FALSE} |->
                                                2
                                            ]
                                          >>, [field159 |->
                                              [
                                                terminalArg383 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ]], 1, [
                                            terminalArg384 \in
                                              { [
                                                  indexedArg385 \in {1} |->
                                                    "1"
                                                ],
                                                [
                                                  indexedArg386 \in {2} |->
                                                    "2"
                                                ] } |->
                                              1
                                          ]
                                        >>
                                    ] EXCEPT
                                      ![{ TRUE, FALSE }] =
                                        <<
                                          <<
                                            [ indexedArg372 \in {TRUE} |-> 1 ], [
                                              indexedArg373 \in {FALSE} |->
                                                2
                                            ], [
                                              indexedArg374 \in {TRUE} |->
                                                3
                                            ]
                                          >>, [field159 |->
                                              [
                                                terminalArg375 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ]], 1, [
                                            terminalArg376 \in
                                              { [
                                                  indexedArg377 \in {1} |->
                                                    "1"
                                                ],
                                                [
                                                  indexedArg378 \in {2} |->
                                                    "2"
                                                ],
                                                [
                                                  indexedArg379 \in {3} |->
                                                    "3"
                                                ] } |->
                                              1
                                          ]
                                        >>
                                  ],
                                  [field176 |->
                                      [
                                        terminalArg387 \in { {TRUE}, {FALSE} } |->
                                          <<
                                            <<
                                              [ indexedArg388 \in {TRUE} |-> 1 ],
                                              [
                                                indexedArg389 \in {FALSE} |->
                                                  2
                                              ]
                                            >>, [field159 |->
                                                [
                                                  terminalArg390 \in
                                                    { "value1_OF_MODEL",
                                                      "value2_OF_MODEL" } |->
                                                    1
                                                ]], 1, [
                                              terminalArg391 \in
                                                { [
                                                    indexedArg392 \in {1} |->
                                                      "1"
                                                  ],
                                                  [
                                                    indexedArg393 \in {2} |->
                                                      "2"
                                                  ] } |->
                                                1
                                            ]
                                          >>
                                      ]][
                                    "field176"
                                  ],
                                  [
                                    arg394 \in { {TRUE}, {FALSE} } |->
                                      <<
                                        <<
                                          [ indexedArg395 \in {TRUE} |-> 1 ], [
                                            indexedArg396 \in {FALSE} |->
                                              2
                                          ], [ indexedArg397 \in {TRUE} |-> 3 ]
                                        >>, [field159 |->
                                            [
                                              terminalArg398 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                1
                                            ]], 1, [
                                          terminalArg399 \in
                                            { [ indexedArg400 \in {1} |-> "1" ],
                                              [ indexedArg401 \in {2} |-> "2" ],
                                              [ indexedArg402 \in {3} |-> "3" ] } |->
                                            1
                                        ]
                                      >>
                                  ],
                                  <<
                                    [
                                      indexedArg403 \in {{TRUE}} |->
                                        <<
                                          <<[ indexedArg404 \in {TRUE} |-> 1 ]>>,
                                          [field159 |->
                                              [
                                                indexedArg405 \in
                                                  {"value1_OF_MODEL"} |->
                                                  1
                                              ]], 1, [
                                            indexedArg406 \in
                                              {[ indexedArg407 \in {1} |-> "1" ]} |->
                                              1
                                          ]
                                        >>
                                    ], [
                                      indexedArg408 \in {{FALSE}} |->
                                        <<
                                          <<
                                            [ indexedArg409 \in {FALSE} |-> 2 ]
                                          >>, [field159 |->
                                              [
                                                indexedArg410 \in
                                                  {"value2_OF_MODEL"} |->
                                                  2
                                              ]], 2, [
                                            indexedArg411 \in
                                              {[ indexedArg412 \in {2} |-> "2" ]} |->
                                              2
                                          ]
                                        >>
                                    ], [
                                      indexedArg413 \in {{TRUE}} |->
                                        <<
                                          <<[ indexedArg414 \in {TRUE} |-> 3 ]>>,
                                          [field159 |->
                                              [
                                                indexedArg415 \in
                                                  {"value3_OF_MODEL"} |->
                                                  3
                                              ]], 3, [
                                            indexedArg416 \in
                                              {[ indexedArg417 \in {3} |-> "3" ]} |->
                                              3
                                          ]
                                        >>
                                    ]
                                  >>[
                                    1
                                  ],
                                  [
                                    [
                                      terminalArg426 \in { {TRUE}, {FALSE} } |->
                                        <<
                                          <<
                                            [ indexedArg427 \in {TRUE} |-> 1 ], [
                                              indexedArg428 \in {FALSE} |->
                                                2
                                            ]
                                          >>, [field159 |->
                                              [
                                                terminalArg429 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ]], 1, [
                                            terminalArg430 \in
                                              { [
                                                  indexedArg431 \in {1} |->
                                                    "1"
                                                ],
                                                [
                                                  indexedArg432 \in {2} |->
                                                    "2"
                                                ] } |->
                                              1
                                          ]
                                        >>
                                    ] EXCEPT
                                      ![{ TRUE, FALSE }] =
                                        <<
                                          <<
                                            [ indexedArg418 \in {TRUE} |-> 1 ], [
                                              indexedArg419 \in {FALSE} |->
                                                2
                                            ], [
                                              indexedArg420 \in {TRUE} |->
                                                3
                                            ]
                                          >>, [field159 |->
                                              [
                                                terminalArg421 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ]], 1, [
                                            terminalArg422 \in
                                              { [
                                                  indexedArg423 \in {1} |->
                                                    "1"
                                                ],
                                                [
                                                  indexedArg424 \in {2} |->
                                                    "2"
                                                ],
                                                [
                                                  indexedArg425 \in {3} |->
                                                    "3"
                                                ] } |->
                                              1
                                          ]
                                        >>
                                  ],
                                  [
                                    [
                                      terminalArg433 \in { {TRUE}, {FALSE} } |->
                                        <<
                                          <<
                                            [ indexedArg434 \in {TRUE} |-> 1 ], [
                                              indexedArg435 \in {FALSE} |->
                                                2
                                            ]
                                          >>, [field159 |->
                                              [
                                                terminalArg436 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ]], 1, [
                                            terminalArg437 \in
                                              { [
                                                  indexedArg438 \in {1} |->
                                                    "1"
                                                ],
                                                [
                                                  indexedArg439 \in {2} |->
                                                    "2"
                                                ] } |->
                                              1
                                          ]
                                        >>
                                    ] EXCEPT
                                      ![{ TRUE, FALSE }] =
                                        <<
                                          <<
                                            [ indexedArg440 \in {TRUE} |-> 1 ], [
                                              indexedArg441 \in {FALSE} |->
                                                2
                                            ], [
                                              indexedArg442 \in {TRUE} |->
                                                3
                                            ]
                                          >>, [field159 |->
                                              [
                                                terminalArg443 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  1
                                              ]], 1, [
                                            terminalArg444 \in
                                              { [
                                                  indexedArg445 \in {1} |->
                                                    "1"
                                                ],
                                                [
                                                  indexedArg446 \in {2} |->
                                                    "2"
                                                ],
                                                [
                                                  indexedArg447 \in {3} |->
                                                    "3"
                                                ] } |->
                                              1
                                          ]
                                        >>
                                  ],
                                  (IF FALSE
                                  THEN [
                                    terminalArg448 \in { {TRUE}, {FALSE} } |->
                                      <<
                                        <<
                                          [ indexedArg449 \in {TRUE} |-> 1 ], [
                                            indexedArg450 \in {FALSE} |->
                                              2
                                          ]
                                        >>, [field159 |->
                                            [
                                              terminalArg451 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                1
                                            ]], 1, [
                                          terminalArg452 \in
                                            { [ indexedArg453 \in {1} |-> "1" ],
                                              [ indexedArg454 \in {2} |-> "2" ] } |->
                                            1
                                        ]
                                      >>
                                  ]
                                  ELSE [
                                    terminalArg455 \in { {TRUE}, {FALSE} } |->
                                      <<
                                        <<
                                          [ indexedArg456 \in {TRUE} |-> 1 ], [
                                            indexedArg457 \in {FALSE} |->
                                              2
                                          ]
                                        >>, [field159 |->
                                            [
                                              terminalArg458 \in
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" } |->
                                                1
                                            ]], 1, [
                                          terminalArg459 \in
                                            { [ indexedArg460 \in {1} |-> "1" ],
                                              [ indexedArg461 \in {2} |-> "2" ] } |->
                                            1
                                        ]
                                      >>
                                  ]) }):
                                  mapped342 \in
                                    { [
                                        terminalArg345 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          <<[field166 |-> ""]>>
                                      ],
                                      [field167 |->
                                          [
                                            terminalArg346 \in
                                              { <<"1">>, <<"2">>, <<"3">> } |->
                                              <<[field166 |-> ""]>>
                                          ]][
                                        "field167"
                                      ],
                                      (Head(<<
                                        [
                                          indexedArg347 \in {<<"1">>} |->
                                            <<[field166 |-> "1"]>>
                                        ], [
                                          indexedArg348 \in {<<"2">>} |->
                                            <<[field166 |-> "2"]>>
                                        ], [
                                          indexedArg349 \in {<<"3">>} |->
                                            <<[field166 |-> "3"]>>
                                        ]
                                      >>)),
                                      [
                                        terminalArg350 \in
                                          { [field168 |-> "1"],
                                            [field168 |-> "2"],
                                            [field168 |-> "3"] } |->
                                          [
                                            terminalArg351 \in {<<"1">>} |->
                                              <<[field166 |-> ""]>>
                                          ]
                                      ][
                                        [field168 |-> ""]
                                      ],
                                      (Head(<<
                                        [
                                          indexedArg352 \in {<<"1">>} |->
                                            <<[field166 |-> "1"]>>
                                        ], [
                                          indexedArg353 \in {<<"2">>} |->
                                            <<[field166 |-> "2"]>>
                                        ], [
                                          indexedArg354 \in {<<"3">>} |->
                                            <<[field166 |-> "3"]>>
                                        ]
                                      >>)),
                                      (LET (*
                                        @type: ((<<Seq(Bool)>>, <<Bool>>) => Int);
                                      *)
                                      LocalOp357(parameter355, parameter356) ==
                                        1
                                      IN
                                      [
                                        terminalArg358 \in
                                          { <<"1">>, <<"2">>, <<"3">> } |->
                                          <<[field166 |-> ""]>>
                                      ]),
                                      [
                                        terminalArg359 \in { TRUE, FALSE } |->
                                          [
                                            terminalArg360 \in
                                              { <<"1">>, <<"2">> } |->
                                              <<[field166 |-> ""]>>
                                          ]
                                      ][
                                        FALSE
                                      ] },
                                  mapped343 \in
                                    { <<
                                        <<
                                          [
                                            terminalArg361 \in { 1, 2, 3 } |->
                                              ""
                                          ], FALSE, FALSE, 1
                                        >>
                                      >>[
                                        1
                                      ],
                                      (label362 ::
                                        <<
                                          [
                                            terminalArg363 \in { 1, 2, 3 } |->
                                              ""
                                          ], FALSE, FALSE, 1
                                        >>),
                                      <<
                                        [
                                          terminalArg364 \in { 1, 2, 3 } |->
                                            ""
                                        ], FALSE, FALSE, 1
                                      >>,
                                      [
                                        terminalArg365 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          <<
                                            [
                                              terminalArg366 \in { 1, 2 } |->
                                                ""
                                            ], FALSE, FALSE, 1
                                          >>
                                      ][
                                        "default_OF_MODEL"
                                      ],
                                      [field169 |->
                                          <<
                                            [
                                              terminalArg367 \in { 1, 2, 3 } |->
                                                ""
                                            ], FALSE, FALSE, 1
                                          >>][
                                        "field169"
                                      ],
                                      [
                                        terminalArg368 \in
                                          { <<
                                              [field170 |->
                                                  [field171 |-> 1,
                                                    field172 |-> 1,
                                                    field173 |-> 1],
                                                field174 |-> {"value1_OF_MODEL"},
                                                field175 |-> <<TRUE>>]
                                            >>,
                                            <<
                                              [field170 |->
                                                  [field171 |-> 2,
                                                    field172 |-> 2,
                                                    field173 |-> 2],
                                                field174 |-> {"value2_OF_MODEL"},
                                                field175 |-> <<FALSE>>]
                                            >>,
                                            <<
                                              [field170 |->
                                                  [field171 |-> 3,
                                                    field172 |-> 3,
                                                    field173 |-> 3],
                                                field174 |-> {"value3_OF_MODEL"},
                                                field175 |-> <<TRUE>>]
                                            >> } |->
                                          <<
                                            [ terminalArg369 \in {1} |-> "" ], FALSE,
                                            FALSE, 1
                                          >>
                                      ][
                                        <<
                                          [field170 |->
                                              [field171 |-> 1,
                                                field172 |-> 1,
                                                field173 |-> 1],
                                            field174 |-> {"value1_OF_MODEL"},
                                            field175 |-> <<TRUE>>], [field170 |->
                                              [field171 |-> 2,
                                                field172 |-> 2,
                                                field173 |-> 2],
                                            field174 |-> {"value2_OF_MODEL"},
                                            field175 |-> <<FALSE>>], [field170 |->
                                              [field171 |-> 3,
                                                field172 |-> 3,
                                                field173 |-> 3],
                                            field174 |-> {"value3_OF_MODEL"},
                                            field175 |-> <<TRUE>>]
                                        >>
                                      ],
                                      [
                                        terminalArg370 \in
                                          { <<"1", "value1_OF_MODEL">>,
                                            <<"2", "value2_OF_MODEL">>,
                                            <<"3", "value3_OF_MODEL">> } |->
                                          <<
                                            [ terminalArg371 \in {1} |-> "" ], FALSE,
                                            FALSE, 1
                                          >>
                                      ][
                                        <<"", "default_OF_MODEL">>
                                      ] },
                                  mapped344 \in
                                    [
                                      <<
                                        {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                      >> EXCEPT
                                        ![1] =
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          }
                                    ][
                                      1
                                    ]
                              }:
                                [
                                  <<<<TRUE>>, <<FALSE>>>> EXCEPT
                                    ![1] = <<TRUE, FALSE>>
                                ][
                                  (label462(bound341) :: 1)
                                ][
                                  ([
                                    terminalArg463 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      1
                                  ][
                                    "default_OF_MODEL"
                                  ]
                                    + [
                                      terminalArg464 \in { TRUE, FALSE } |->
                                        1
                                    ][
                                      FALSE
                                    ])
                                ]:
                                IsFiniteSet({[
                                    terminalArg465 \in
                                      { [
                                          indexedArg466 \in
                                            {[
                                              indexedArg467 \in {<<1>>} |->
                                                "value1_OF_MODEL"
                                            ]} |->
                                            [field178 |-> TRUE]
                                        ],
                                        [
                                          indexedArg468 \in
                                            {[
                                              indexedArg469 \in {<<2>>} |->
                                                "value2_OF_MODEL"
                                            ]} |->
                                            [field178 |-> FALSE]
                                        ],
                                        [
                                          indexedArg470 \in
                                            {[
                                              indexedArg471 \in {<<3>>} |->
                                                "value3_OF_MODEL"
                                            ]} |->
                                            [field178 |-> TRUE]
                                        ] } |->
                                      <<
                                        [field177 |->
                                            [
                                              indexedArg472 \in
                                                {"value1_OF_MODEL"} |->
                                                "1"
                                            ]], [field177 |->
                                            [
                                              indexedArg473 \in
                                                {"value2_OF_MODEL"} |->
                                                "2"
                                            ]], [field177 |->
                                            [
                                              indexedArg474 \in
                                                {"value3_OF_MODEL"} |->
                                                "3"
                                            ]]
                                      >>
                                  ][
                                    [
                                      terminalArg475 \in
                                        { [
                                            indexedArg476 \in {<<1>>} |->
                                              "value1_OF_MODEL"
                                          ],
                                          [
                                            indexedArg477 \in {<<2>>} |->
                                              "value2_OF_MODEL"
                                          ],
                                          [
                                            indexedArg478 \in {<<3>>} |->
                                              "value3_OF_MODEL"
                                          ] } |->
                                        [field178 |-> FALSE]
                                    ]
                                  ]})
                                  \/ {[field179 |->
                                      <<"value1_OF_MODEL", "value2_OF_MODEL">>][
                                    "field179"
                                  ]}
                                    \subseteq { (label479(bound340) ::
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>),
                                      [
                                        <<"value1_OF_MODEL", "value2_OF_MODEL">>
                                          EXCEPT
                                          ![1] = "default_OF_MODEL"
                                      ],
                                      (CHOOSE bound480 \in { <<
                                          "value1_OF_MODEL"
                                        >>,
                                        <<"value2_OF_MODEL">> }:
                                        FALSE),
                                      (Tail(<<
                                        "value1_OF_MODEL", "value2_OF_MODEL"
                                      >>)),
                                      <<
                                        <<"value1_OF_MODEL">>, <<
                                          "value2_OF_MODEL"
                                        >>
                                      >>[
                                        1
                                      ] })[
                                { FALSE,
                                  [
                                    [
                                      <<<<TRUE>>, <<FALSE>>>> EXCEPT
                                        ![1] = <<TRUE, FALSE>>
                                    ] EXCEPT
                                      ![32767] =
                                        [
                                          terminalArg481 \in
                                            { [field180 |->
                                                  <<<<"value1_OF_MODEL">>>>,
                                                field181 |-> "1",
                                                field182 |->
                                                  <<{"value1_OF_MODEL"}>>,
                                                field183 |-> 1],
                                              [field180 |->
                                                  <<<<"value2_OF_MODEL">>>>,
                                                field181 |-> "2",
                                                field182 |->
                                                  <<{"value2_OF_MODEL"}>>,
                                                field183 |-> 2],
                                              [field180 |->
                                                  <<<<"value3_OF_MODEL">>>>,
                                                field181 |-> "3",
                                                field182 |->
                                                  <<{"value3_OF_MODEL"}>>,
                                                field183 |-> 3] } |->
                                            <<TRUE, FALSE>>
                                        ][
                                          [field180 |->
                                              <<<<"default_OF_MODEL">>>>,
                                            field181 |-> "",
                                            field182 |->
                                              <<
                                                {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                              >>,
                                            field183 |-> 1]
                                        ]
                                  ][
                                    ((1 - 1)
                                      \div [
                                        terminalArg482 \in
                                          { "value1_OF_MODEL", "value2_OF_MODEL"
                                          } |->
                                          1
                                      ][
                                        "default_OF_MODEL"
                                      ])
                                  ][
                                    ((CHOOSE bound483 \in { [field0 |->
                                          "value1_OF_MODEL",
                                        field1 |-> 1],
                                      [field0 |-> "value2_OF_MODEL",
                                        field1 |-> 2],
                                      [field0 |-> "value3_OF_MODEL",
                                        field1 |-> 3] }:
                                      FALSE)[
                                      "field1"
                                    ]
                                      \div ([field184 |-> 1, field185 |-> ""][
                                        "field184"
                                      ]
                                        - <<1>>[1]))
                                  ] }
                              ])
                          ][
                            1
                          ]
                          THEN (CHOOSE bound484 \in {(Append((label485 ::
                            <<
                              <<
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>, <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>, <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>, <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>, <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>, <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>, <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>, <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>, <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>, <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>, <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                              >>, <<
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>, <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>, <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                              >>
                            >>[
                              (1 - 1)
                            ]), (IF FALSE <=> FALSE
                          THEN [
                            arg486 \in { "1", "2", "3" } |->
                              <<
                                <<
                                  "", "default_OF_MODEL", <<
                                    [field158 |-> 1], [field158 |-> 2], [field158 |->
                                        3]
                                  >>
                                >>
                              >>
                          ]
                          ELSE CHOOSE bound487 \in { [
                              indexedArg488 \in {"1"} |->
                                <<
                                  <<
                                    "1", "value1_OF_MODEL", <<[field158 |-> 1]>>
                                  >>
                                >>
                            ],
                            [
                              indexedArg489 \in {"2"} |->
                                <<
                                  <<
                                    "2", "value2_OF_MODEL", <<[field158 |-> 2]>>
                                  >>
                                >>
                            ],
                            [
                              indexedArg490 \in {"3"} |->
                                <<
                                  <<
                                    "3", "value3_OF_MODEL", <<[field158 |-> 3]>>
                                  >>
                                >>
                            ] }:
                            FALSE)[
                            (LET (*
                              @type: (() => Str);
                            *)
                            LocalOp491 == <<"1", "2", "3">>[1]
                            IN
                            LET (*
                              @type: (() => MODEL);
                            *)
                            LocalOp492 == "model493_OF_MODEL"
                            IN
                            "")
                          ]))[
                            (-1)
                          ]}:
                            FALSE)[
                            1
                          ][
                            3
                          ]
                          ELSE <<
                            [field158 |-> 1], [field158 |-> 2], [field158 |-> 3]
                          >>)))[
                            "field158"
                          ]
                            * 1)
                            ^ 1
                            >= 1
                            => FALSE
                            -> [field156 |-> FALSE,
                              field157 |->
                                <<"value1_OF_MODEL", "value2_OF_MODEL">>])[
                          "field157"
                        ][
                          1
                        ],
                    field1 |-> 1], [field0 |-> "default_OF_MODEL", field1 |-> 1]
                >>[
                  1
                ][
                  "field1"
                ])
                \in { TRUE, FALSE }
              THEN <<TRUE, FALSE>>
              ELSE <<TRUE, FALSE>>)))[
                1
              ]
              -> <<1>>
            [] FALSE -> <<1>>
            [] FALSE -> <<1>>
        [] FALSE -> <<1>>
        [] FALSE -> <<1>>
        [] FALSE -> <<1>>
        [] FALSE -> <<1>>
        [] OTHER -> <<1>>)
    /\ step = 0

(*
  @type: (() => Bool);
*)
Next ==
  ((step < 5
        /\ var0' \in { var0, <<1>> }
        /\ step' = step + 1
        /\ (((CASE (-3)' \div Len(<<>>)
              < (label494 ::
                ((<<>>[
                  (CHOOSE bound495 \in {(label496 :: <<<<1, 2, 3>>>>)[1][
                    (CASE (label497 ::
                        [
                          terminalArg498 \in
                            { [field187 |->
                                  [
                                    indexedArg499 \in {"1"} |->
                                      "value1_OF_MODEL"
                                  ],
                                field188 |-> 1,
                                field189 |-> "value1_OF_MODEL"],
                              [field187 |->
                                  [
                                    indexedArg500 \in {"2"} |->
                                      "value2_OF_MODEL"
                                  ],
                                field188 |-> 2,
                                field189 |-> "value2_OF_MODEL"],
                              [field187 |->
                                  [
                                    indexedArg501 \in {"3"} |->
                                      "value3_OF_MODEL"
                                  ],
                                field188 |-> 3,
                                field189 |-> "value3_OF_MODEL"] } |->
                            <<[field186 |-> FALSE]>>
                        ])[
                        ([field187 |->
                            [
                              terminalArg502 \in { "1", "2", "3" } |->
                                "default_OF_MODEL"
                            ],
                          field188 |-> 1,
                          field189 |-> "default_OF_MODEL"]')
                      ][
                        1
                      ]
                        = (LET (*
                          @type: (((Set(Seq(Str)) -> <<{ field190: Str, field191: Int }>>), MODEL) => Seq({ field186: Bool }));
                        *)
                        LocalOp505(parameter503, parameter504) ==
                          CASE (CHOOSE bound506 \in {(LET (*
                              @type: ((Int) => (<<MODEL, MODEL>> -> Seq(Bool)));
                            *)
                            LocalOp508(parameter507) ==
                              [
                                arg509 \in {},
                                arg510 \in
                                  { (CHOOSE bound511 \in LET (*
                                      @type: ((MODEL, { field192: Set({ field193: Bool }), field194: Str, field195: MODEL, field196: (Seq(Bool) -> Seq(Bool)), field197: Set(Str) }, (Set({ field198: Str, field199: MODEL }) -> MODEL)) => Set(MODEL));
                                    *)
                                    LocalOp515(parameter512, parameter513, parameter514) ==
                                      (CHOOSE bound516 \in {}:
                                        parameter507 > parameter507)[
                                        1
                                      ]
                                    IN
                                    {
                                      (parameter504):
                                        mapped517 \in
                                          { {},
                                            (UNION ({ {<<{TRUE}>>}, {<<{TRUE}>>}
                                            })),
                                            {
                                              filtered518 \in
                                                { <<{TRUE}>>, <<{FALSE}>> }
                                                  \union { <<{TRUE}>>,
                                                    <<{FALSE}>> }:
                                                parameter504
                                                  /= "default_OF_MODEL"
                                            },
                                            (CHOOSE bound519 \in { {<<{TRUE}>>},
                                              {<<{TRUE}>>} }:
                                              1 >= parameter507),
                                            (Head(<<
                                              [
                                                terminalArg520 \in
                                                  { [
                                                      indexedArg521 \in {TRUE} |->
                                                        "value1_OF_MODEL"
                                                    ],
                                                    [
                                                      indexedArg522 \in {FALSE} |->
                                                        "value2_OF_MODEL"
                                                    ] } |->
                                                  <<FALSE>>
                                              ], <<{<<{TRUE}>>}, {<<{FALSE}>>}>>
                                            >>[
                                              2
                                            ])),
                                            {(Head(<<<<{TRUE}>>, <<{FALSE}>>>>))}
                                          }
                                    }:
                                      <<
                                        parameter507, (-parameter507), (label523(bound511) ::
                                          parameter507)
                                      >>
                                        \notin { <<1>>, <<2>>, <<3>> }),
                                    parameter504,
                                    (label524 :: parameter504),
                                    (Head((label525 ::
                                      (LET (*
                                        @type: (() => (Set(Set(MODEL)) -> Seq(MODEL)));
                                      *)
                                      LocalOp526 ==
                                        IF CASE FALSE -> FALSE [] FALSE -> FALSE
                                        THEN <<
                                          [
                                            indexedArg527 \in
                                              {{{"value1_OF_MODEL"}}} |->
                                              <<"value1_OF_MODEL">>
                                          ], [
                                            indexedArg528 \in
                                              {{{"value2_OF_MODEL"}}} |->
                                              <<"value2_OF_MODEL">>
                                          ]
                                        >>[
                                          1
                                        ]
                                        ELSE IF FALSE
                                        THEN [
                                          terminalArg529 \in
                                            { {{"value1_OF_MODEL"}},
                                              {{"value2_OF_MODEL"}} } |->
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>
                                        ]
                                        ELSE [
                                          terminalArg530 \in
                                            { {{"value1_OF_MODEL"}},
                                              {{"value2_OF_MODEL"}} } |->
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>
                                        ]
                                      IN
                                      LET (*
                                        @type: (() => Seq({ field200: Seq(Int), field201: Seq(Int) }));
                                      *)
                                      LocalOp531 ==
                                        Append((Tail(<<
                                          [field200 |-> <<1>>,
                                            field201 |-> <<1>>], [field200 |->
                                              <<2>>,
                                            field201 |-> <<2>>], [field200 |->
                                              <<3>>,
                                            field201 |-> <<3>>]
                                        >>)), [
                                          terminalArg532 \in
                                            { [
                                                indexedArg533 \in
                                                  {<<<<"value1_OF_MODEL">>>>} |->
                                                  1
                                              ],
                                              [
                                                indexedArg534 \in
                                                  {<<<<"value2_OF_MODEL">>>>} |->
                                                  2
                                              ],
                                              [
                                                indexedArg535 \in
                                                  {<<<<"value3_OF_MODEL">>>>} |->
                                                  3
                                              ] } |->
                                            [field200 |-> <<1, 2, 3>>,
                                              field201 |-> <<1, 2, 3>>]
                                        ][
                                          [
                                            terminalArg536 \in
                                              { <<<<"value1_OF_MODEL">>>>,
                                                <<<<"value2_OF_MODEL">>>> } |->
                                              parameter507
                                          ]
                                        ])
                                      IN
                                      LET (*
                                        @type: (() => (Set(Set(MODEL)) -> Seq(MODEL)));
                                      *)
                                      LocalOp537 ==
                                        CHOOSE bound538 \in {[
                                          terminalArg539 \in
                                            { {{"value1_OF_MODEL"}},
                                              {{"value2_OF_MODEL"}} } |->
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>
                                        ]}:
                                          Op133
                                      IN
                                      LET (*
                                        @type: ((((Int -> Int) -> Seq((Int -> Str)))) => (MODEL -> Seq(Set(MODEL))));
                                      *)
                                      LocalOp541(parameter540) ==
                                        [
                                          [
                                            [
                                              [
                                                terminalArg543 \in
                                                  { "value1_OF_MODEL",
                                                    "value2_OF_MODEL" } |->
                                                  <<
                                                    {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                                  >>
                                              ] EXCEPT
                                                !["default_OF_MODEL"] =
                                                  <<
                                                    {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                                  >>
                                            ] EXCEPT
                                              !["model542_OF_MODEL"] =
                                                <<
                                                  {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                                >>
                                                  \o <<
                                                    {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                                  >>
                                          ] EXCEPT
                                            ![parameter504] =
                                              <<
                                                { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }, { "value1_OF_MODEL",
                                                  "value2_OF_MODEL" }
                                              >>
                                        ]
                                      IN
                                      (LET (*
                                        @type: (() => <<(Set(Set(MODEL)) -> Seq(MODEL))>>);
                                      *)
                                      LocalOp544 ==
                                        <<
                                          [
                                            terminalArg545 \in
                                              { {{"value1_OF_MODEL"}},
                                                {{"value2_OF_MODEL"}} } |->
                                              <<
                                                "value1_OF_MODEL", "value2_OF_MODEL"
                                              >>
                                          ]
                                        >>
                                      IN
                                      <<
                                        [
                                          terminalArg546 \in
                                            { {{"value1_OF_MODEL"}},
                                              {{"value2_OF_MODEL"}} } |->
                                            <<
                                              "value1_OF_MODEL", "value2_OF_MODEL"
                                            >>
                                        ]
                                      >>)[
                                        1
                                      ])[
                                        { (IF FALSE
                                          THEN <<
                                            {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                          >>
                                          ELSE <<
                                            {"value1_OF_MODEL"}, {"value2_OF_MODEL"}
                                          >>)[
                                            (label547 :: 1)
                                          ],
                                          [field202 |->
                                              { "value1_OF_MODEL",
                                                "value2_OF_MODEL" },
                                            field203 |-> FALSE,
                                            field204 |-> parameter507][
                                            "field202"
                                          ] }
                                      ]))) } |->
                                  CHOOSE bound548 \in {
                                    filtered549 \in
                                      { ((label550(arg509, arg510) ::
                                          <<
                                            [field205 |-> <<TRUE>>,
                                              field206 |-> 1,
                                              field207 |->
                                                <<
                                                  {"value1_OF_MODEL"}, {"1"}, 1,
                                                  "value1_OF_MODEL", <<"1">>, <<
                                                    "1"
                                                  >>, <<
                                                    1, "1", TRUE, "1", TRUE, 1, "1",
                                                    TRUE
                                                  >>, {"1"}
                                                >>], [field205 |-> <<FALSE>>,
                                              field206 |-> 2,
                                              field207 |->
                                                <<
                                                  {"value2_OF_MODEL"}, {"2"}, 2,
                                                  "value2_OF_MODEL", <<"2">>, <<
                                                    "2"
                                                  >>, <<
                                                    2, "2", FALSE, "2", FALSE, 2,
                                                    "2", FALSE
                                                  >>, {"2"}
                                                >>], [field205 |-> <<TRUE>>,
                                              field206 |-> 3,
                                              field207 |->
                                                <<
                                                  {"value3_OF_MODEL"}, {"3"}, 3,
                                                  "value3_OF_MODEL", <<"3">>, <<
                                                    "3"
                                                  >>, <<
                                                    3, "3", TRUE, "3", TRUE, 3, "3",
                                                    TRUE
                                                  >>, {"3"}
                                                >>]
                                          >>)[
                                          (LET (*
                                            @type: (() => <<Int, <<MODEL>>, Int>>);
                                          *)
                                          LocalOp551 ==
                                            <<1, <<arg509>>, parameter507>>
                                          IN
                                          LET (*
                                            @type: (() => Int);
                                          *)
                                          LocalOp552 == 1
                                          IN
                                          parameter507)
                                        ][
                                          "field205"
                                        ]
                                          \o <<TRUE, FALSE>>),
                                        (CASE (FALSE
                                              => (LET (*
                                                @type: (() => Seq(<<(Bool -> MODEL)>>));
                                              *)
                                              LocalOp553 ==
                                                <<
                                                  <<
                                                    [
                                                      indexedArg554 \in {TRUE} |->
                                                        "value1_OF_MODEL"
                                                    ]
                                                  >>, <<
                                                    [
                                                      indexedArg555 \in {FALSE} |->
                                                        "value2_OF_MODEL"
                                                    ]
                                                  >>
                                                >>
                                              IN
                                              FALSE))
                                            -> LET (*
                                              @type: (() => Seq(Bool));
                                            *)
                                            LocalOp556 ==
                                              IF 1 >= parameter507
                                              THEN <<TRUE, FALSE>>
                                              ELSE <<
                                                FALSE, FALSE, FALSE, FALSE, FALSE,
                                                FALSE, FALSE
                                              >>
                                            IN
                                            SubSeq(<<TRUE, FALSE>>, 1, parameter507)
                                          [] FALSE -> <<TRUE, FALSE>>),
                                        <<TRUE, FALSE>> }:
                                      FALSE
                                  }:
                                    FALSE
                              ]
                            IN
                            LET (*
                              @type: ((Int, (Str -> Int), Int, (({ field208: Str }, Str, <<(Int -> Bool), Int, { field209: Bool }, { field210: Int, field211: Bool, field212: Int }>>) => MODEL)) => { field213: Str });
                            *)
                            LocalOp561(parameter557, parameter558, parameter559,
                            parameter560(_, _, _)) ==
                              [field213 |-> ""]
                            IN
                            [
                              terminalArg562 \in
                                { <<"value1_OF_MODEL", "value1_OF_MODEL">>,
                                  <<"value2_OF_MODEL", "value2_OF_MODEL">> } |->
                                <<TRUE, FALSE>>
                            ])}:
                              FALSE)[
                              <<"default_OF_MODEL", parameter504>>
                            ][
                              1
                            ]
                              -> <<[field186 |-> TRUE], [field186 |-> FALSE]>>
                        IN
                        Head((LET (*
                          @type: ((Str) => Seq(((Int -> Str) -> <<Bool>>)));
                        *)
                        LocalOp564(parameter563) ==
                          <<
                            [
                              indexedArg565 \in
                                {[ indexedArg566 \in {1} |-> "1" ]} |->
                                <<TRUE>>
                            ], [
                              indexedArg567 \in
                                {[ indexedArg568 \in {2} |-> "2" ]} |->
                                <<FALSE>>
                            ], [
                              indexedArg569 \in
                                {[ indexedArg570 \in {3} |-> "3" ]} |->
                                <<TRUE>>
                            ]
                          >>
                        IN
                        LET (*
                          @type: (() => Set({ field214: Str }));
                        *)
                        LocalOp571 ==
                          { [field214 |-> "1"],
                            [field214 |-> "2"],
                            [field214 |-> "3"] }
                        IN
                        LET (*
                          @type: ((MODEL, (<<Int, Int>> -> Seq(Int))) => <<Set(Set(Bool)), Set(<<Bool, MODEL, MODEL, MODEL, Int>>), Set(Str)>>);
                        *)
                        LocalOp574(parameter572, parameter573) ==
                          <<
                            { {TRUE}, {FALSE} }, { <<
                                TRUE, "value1_OF_MODEL", "value1_OF_MODEL", "value1_OF_MODEL",
                                1
                              >>,
                              <<
                                FALSE, "value2_OF_MODEL", "value2_OF_MODEL", "value2_OF_MODEL",
                                2
                              >>,
                              <<
                                TRUE, "value3_OF_MODEL", "value3_OF_MODEL", "value3_OF_MODEL",
                                3
                              >> }, { "1", "2", "3" }
                          >>
                        IN
                        <<[field186 |-> TRUE], [field186 |-> FALSE]>>)))
                        -> 1)
                  ]}:
                    FALSE)
                ]
                  % 1)
                  % 1))
              -> 1
            [] OTHER -> 1)
            % 1)
            * 1
            < 1)
        /\ FALSE))
    \/ UNCHANGED (<<var0, step>>)

(*
  @type: (() => Bool);
*)
Inv ==
  IF (LET (*
      @type: (() => Int);
    *)
    LocalOp200 ==
      Head((Head((Tail((label201 ::
        [
          <<
            <<
              <<<<"value1_OF_MODEL", [field77 |-> <<<<1>>>>]>>>>, <<
                <<"value2_OF_MODEL", [field77 |-> <<<<2>>>>]>>
              >>, <<<<"value3_OF_MODEL", [field77 |-> <<<<3>>>>]>>>>
            >>
          >>[
            1
          ] EXCEPT
            ![(((-12)
              \div (IF (LET (*
                @type: ((MODEL) => { field78: <<<<Bool>>>>, field79: Int });
              *)
              LocalOp203(parameter202) ==
                [field78 |->
                    CASE \E q204 \in (Head((Tail(<<>>))))[1]:
                        (CHOOSE bound205 \in Head((label206(q204) ::
                          (LET (*
                            @type: ((Int, Bool) => Str);
                          *)
                          LocalOp209(parameter207, parameter208) == q204
                          IN
                          LET (*
                            @type: ((((Seq((Bool -> Str)), Seq(Set(Bool)), { field80: (MODEL -> MODEL), field81: MODEL, field82: (Str -> MODEL) }) => Str), Str, Str, Seq(Str), Bool) => Seq(Str));
                          *)
                          LocalOp215(parameter210(_, _, _), parameter211, parameter212,
                          parameter213, parameter214) ==
                            LET (*
                              @type: (() => Seq(Str));
                            *)
                            LocalOp216 == parameter213
                            IN
                            LET (*
                              @type: (({ field83: (Str -> Int), field84: MODEL, field85: Int, field86: Seq(Set(Bool)) }, MODEL) => Bool);
                            *)
                            LocalOp219(parameter217, parameter218) ==
                              parameter214
                            IN
                            LET (*
                              @type: ((((Seq(MODEL)) => Seq({ field87: Int, field88: MODEL, field89: MODEL, field90: MODEL }))) => Seq(Str));
                            *)
                            LocalOp221(parameter220(_)) == Tail(parameter213)
                            IN
                            LET (*
                              @type: (() => Seq(Str));
                            *)
                            LocalOp222 == <<<<"1">>, <<"2">>, <<"3">>>>[step]
                            IN
                            CHOOSE bound223 \in { <<"1">>, <<"2">>, <<"3">> }:
                              FALSE
                          IN
                          LET (*
                            @type: (((MODEL -> Str)) => Int);
                          *)
                          LocalOp225(parameter224) ==
                            CASE \A q226 \in { {{"value1_OF_MODEL"}},
                                {{"value2_OF_MODEL"}} }:
                                FALSE
                                -> label227 :: 1
                              [] OTHER -> IF FALSE THEN step ELSE 1
                          IN
                          LET (*
                            @type: ((Bool) => Seq(Set(Bool)));
                          *)
                          LocalOp229(parameter228) ==
                            LET (*
                              @type: (() => { field91: { field92: Seq(Str) } });
                            *)
                            LocalOp230 ==
                              <<
                                [field91 |-> [field92 |-> <<"1">>]], [field91 |->
                                    [field92 |-> <<"2">>]], [field91 |->
                                    [field92 |-> <<"3">>]]
                              >>[
                                step
                              ]
                            IN
                            LET (*
                              @type: ((Str) => Seq(Set(Bool)));
                            *)
                            LocalOp232(parameter231) ==
                              <<
                                <<{TRUE}, {FALSE}>>, [
                                  terminalArg233 \in { "1", "2", "3" } |->
                                    [
                                      terminalArg234 \in { 1, 2, 3 } |->
                                        parameter228
                                    ]
                                ], parameter202
                              >>[
                                1
                              ]
                            IN
                            LET (*
                              @type: ((Str) => <<Bool, Bool, Seq({ field93: Str })>>);
                            *)
                            LocalOp236(parameter235) ==
                              <<
                                <<
                                  FALSE, parameter228, <<
                                    [field93 |-> "1"], [field93 |-> "2"], [field93 |->
                                        "3"]
                                  >>
                                >>
                              >>[
                                1
                              ]
                            IN
                            IF FALSE
                            THEN <<{TRUE}, {FALSE}>>
                            ELSE <<{TRUE}, {FALSE}>>
                          IN
                          <<>>))):
                          ({(CHOOSE bound237 \in { <<<<[field94 |-> TRUE]>>>>,
                            <<<<[field94 |-> FALSE]>>>> }:
                            bound205)[
                            (1 * step)
                          ]}
                            \subseteq {})
                            \in (LET (*
                              @type: (() => (Set(Set(Bool)) -> Set(Bool)));
                            *)
                            LocalOp238 ==
                              LET (*
                                @type: ((Bool) => { field95: Int, field96: (Int -> Int) });
                              *)
                              LocalOp240(parameter239) ==
                                [
                                  [field95 |-> 1,
                                    field96 |->
                                      [
                                        terminalArg241 \in { 1, 2, 3 } |->
                                          step
                                      ]] EXCEPT
                                    !["field95"] = 1
                                ]
                              IN
                              LET (*
                                @type: ((Int, Int) => <<Bool, Str, Str>>);
                              *)
                              LocalOp244(parameter242, parameter243) ==
                                <<FALSE, q204, "">>
                              IN
                              [
                                terminalArg245 \in { {{TRUE}}, {{FALSE}} } |->
                                  { TRUE, FALSE }
                              ]
                            IN
                            [
                              arg246 \in
                                { {{TRUE}}, {{FALSE}} }
                                  \union { {{TRUE}}, {{FALSE}} } |->
                                { bound205,
                                  FALSE,
                                  bound205,
                                  FALSE,
                                  bound205,
                                  FALSE,
                                  bound205 }
                            ])[
                              {{ [field99 |->
                                    <<"value1_OF_MODEL", "value2_OF_MODEL">>,
                                  field100 |-> step,
                                  field101 |->
                                    { "value1_OF_MODEL", "value2_OF_MODEL" },
                                  field102 |-> FALSE,
                                  field103 |->
                                    [
                                      terminalArg247 \in
                                        { [field97 |-> 1, field98 |-> TRUE],
                                          [field97 |-> 2, field98 |-> FALSE],
                                          [field97 |-> 3, field98 |-> TRUE] } |->
                                        q204
                                    ]][
                                  "field102"
                                ],
                                (bound205 <=> FALSE),
                                (Head(<<TRUE, FALSE>>)),
                                (bound205),
                                (CASE FALSE -> bound205
                                  [] FALSE -> bound205
                                  [] FALSE -> bound205
                                  [] OTHER -> FALSE) }}
                            ])
                          <=> (CHOOSE bound248 \in { (step
                              - Cardinality({[field104 |-> "default_OF_MODEL",
                                field105 |-> <<{ 1, 2, 3 }, parameter202>>,
                                field106 |-> FALSE]})),
                            (CHOOSE bound249 \in { [
                                terminalArg250 \in { "1", "2", "3" } |->
                                  1
                              ],
                              [ terminalArg251 \in { "1", "2", "3" } |-> step ],
                              [ terminalArg252 \in { "1", "2", "3" } |-> 1 ],
                              [ terminalArg253 \in { "1", "2", "3" } |-> step ] }:
                              [
                                terminalArg254 \in
                                  { <<
                                      [
                                        indexedArg255 \in {"value1_OF_MODEL"} |->
                                          {1}
                                      ]
                                    >>,
                                    <<
                                      [
                                        indexedArg256 \in {"value2_OF_MODEL"} |->
                                          {2}
                                      ]
                                    >>,
                                    <<
                                      [
                                        indexedArg257 \in {"value3_OF_MODEL"} |->
                                          {3}
                                      ]
                                    >> } |->
                                  FALSE
                              ][
                                <<
                                  [
                                    terminalArg258 \in
                                      { "value1_OF_MODEL", "value2_OF_MODEL" } |->
                                      { 1, 2, 3 }
                                  ]
                                >>
                              ])[
                              <<<<"1", TRUE>>, <<"2", FALSE>>, <<"3", TRUE>>>>[
                                1
                              ][
                                1
                              ]
                            ],
                            (Cardinality([
                              <<{<<{"1"}>>}, {<<{"2"}>>}, {<<{"3"}>>}>> EXCEPT
                                ![step] = { <<{"1"}>>, <<{"2"}>>, <<{"3"}>> }
                            ][
                              (-1)
                            ])),
                            step }:
                            (CHOOSE bound259 \in BOOLEAN:
                              CASE <<bound259>>[1]
                                  -> CHOOSE bound260 \in { TRUE, FALSE }:
                                    bound260
                                [] OTHER
                                  -> CHOOSE bound261 \in { TRUE, FALSE }:
                                    bound259)
                              = (<<1, 2, 3>>[bound248] >= bound248))
                            >= [
                              (label262(q204) ::
                                <<
                                  <<
                                    <<1>>, [field107 |->
                                        [ indexedArg263 \in {"1"} |-> TRUE ]]
                                  >>, <<
                                    <<2>>, [field107 |->
                                        [ indexedArg264 \in {"2"} |-> FALSE ]]
                                  >>, <<
                                    <<3>>, [field107 |->
                                        [ indexedArg265 \in {"3"} |-> TRUE ]]
                                  >>
                                >>[
                                  1
                                ])[
                                1
                              ] EXCEPT
                                ![((CASE FALSE -> step
                                  [] FALSE -> 1
                                  [] FALSE -> step)
                                  + step)
                                  % step] =
                                  step
                            ][
                              step
                            ]
                        -> [
                          <<
                            (CHOOSE bound266 \in {(Append((Head((Append(<<
                              <<<<TRUE>>>>, <<<<FALSE>>>>
                            >>, <<<<TRUE>>, <<FALSE>>>>)))), (Head((Head(<<
                              <<<<TRUE>>>>, <<<<FALSE>>>>
                            >>))))))}:
                              <<FALSE>>[1])[
                              1
                            ]
                          >> EXCEPT
                            ![1] = <<FALSE>>
                        ]
                      [] FALSE -> <<<<FALSE>>>>
                      [] FALSE -> <<<<FALSE>>>>
                      [] OTHER -> <<<<FALSE>>>>,
                  field79 |-> step]
              IN
              LET (*
                @type: ((((<<MODEL>> -> Seq(Int)) -> Int)) => { field78: <<<<Bool>>>>, field79: Int });
              *)
              LocalOp268(parameter267) ==
                [field78 |-> <<<<FALSE>>>>, field79 |-> 1]
              IN
              [field78 |-> <<<<FALSE>>>>, field79 |-> step])[
                "field78"
              ][
                1
              ][
                1
              ]
              THEN 1
              ELSE step))
              \div 1)
              \div step] =
              <<
                <<"value1_OF_MODEL", [field77 |-> <<<<1>>>>]>>, <<
                  "value2_OF_MODEL", [field77 |-> <<<<2>>>>]
                >>, <<"value3_OF_MODEL", [field77 |-> <<<<3>>>>]>>
              >>
        ])[
        1
      ]))))[
        2
      ][
        "field77"
      ][
        step
      ])
        + 1
    IN
    LET (*
      @type: ((Bool) => MODEL);
    *)
    LocalOp270(parameter269) == "default_OF_MODEL"
    IN
    "default_OF_MODEL")
      /= "default_OF_MODEL"
  THEN FALSE
  ELSE FALSE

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
