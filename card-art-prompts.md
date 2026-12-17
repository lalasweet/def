# 소서러 디펜스: 픽셀 아트 마법 아이콘 시트 프롬프트 (Gemini용)

이미지로 아이콘을 뽑아요(시트 1~24). 시트 1~4는 원래 4속성과 패시브(카드 34장 + 여분 2개), 시트 5~6은 새로 넣은 바람·대지 12개예요.
자를 때는 `powershell -File tools\slice-sheet.ps1 -Image <시트 파일> -Sheet <1-6>`을 쓰면 돼요.
사람은 나오지 않고 **마법 효과 하나를 클로즈업한 정사각형 픽셀 아이콘**이에요. 같은 그림을 카드와 주문 슬롯에 함께 써요.

## 사용법
1. 시트마다 아래 코드 블록 하나를 **통째로** 복사해서 Gemini에 붙여 넣으세요.
   - 1:1 비율, 스타일, "넣지 말 것" 문장이 다 들어 있어요.
2. 9칸이 **고르게 나뉘고 칸 사이에 검은 줄이 있는** 결과를 고르세요.
3. 시트 1이 마음에 들면 시트 2~4는 **같은 대화창에서 이어서** 요청하세요. 스타일이 맞춰져요.
4. 원본 크기로 저장해서 "시트 1"처럼 번호와 함께 올려주세요.

### 칸 번호
```
1 2 3
4 5 6
7 8 9
```

---

## 시트 1: 화염 6 · 냉기 3
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 파이어볼 | 2 | 불기둥 | 3 | 화염 파도 |
| 4 | 불씨 낙인 | 5 | 메테오 (진화) | 6 | 화염의 인장 |
| 7 | 얼음 창 | 8 | 서리 파동 | 9 | 빙벽 |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Icon 1 (top left): a swirling blazing fireball with a white-yellow core and trailing orange flames, ember red background.
Icon 2 (top middle): a tall pillar of fire erupting upward from cracked dark ground, sparks flying.
Icon 3 (top right): a curved crescent wave of fire sweeping across the icon from left to right.
Icon 4 (middle left): a glowing ember rune symbol branded into dark iron, thin smoke rising.
Icon 5 (center): a huge flaming meteor plunging diagonally with a long fiery tail, the most intense and golden of all, with extra sparkle.
Icon 6 (middle right): a round red wax seal stamped with a flame emblem, glowing orange edges.
Icon 7 (bottom left): a sharp ice spear flying diagonally, frost shards breaking off behind it, ice blue and white on deep navy.
Icon 8 (bottom middle): a radiating ring of frost with a snowflake pattern expanding from the center, pale cyan glow.
Icon 9 (bottom right): a wall of jagged blue ice crystals rising from the ground, cold mist at the base.
```

---

## 시트 2: 냉기 3 · 번개 6
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 눈보라 | 2 | 빙하기 (진화) | 3 | 서리의 인장 |
| 4 | 체인 라이트닝 | 5 | 낙뢰 | 6 | 전격 구체 |
| 7 | 과충전 | 8 | 뇌신의 심판 (진화) | 9 | 뇌전의 인장 |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Icon 1 (top left): a swirling vortex of snow and white wind spiraling inward, icy blue and grey.
Icon 2 (top middle): a giant eight-pointed ice crystal star glowing white-cyan, cracks of frost spreading to every edge, the most intense of the ice icons.
Icon 3 (top right): a round pale blue wax seal stamped with a snowflake emblem, frosted edges.
Icon 4 (middle left): a forked lightning bolt zigzagging between three glowing points, electric yellow on deep navy.
Icon 5 (center): a thick lightning bolt striking straight down from a dark storm cloud, bright flash at the bottom.
Icon 6 (middle right): a crackling sphere of yellow electricity with small arcs reaching outward.
Icon 7 (bottom left): a glowing crystal overloaded with electricity, arcs bursting outward, a double flash.
Icon 8 (bottom middle): a storm cloud with a glowing eye at its center and many lightning bolts raining down, the most intense of the lightning icons.
Icon 9 (bottom right): a round yellow wax seal stamped with a lightning emblem, crackling sparks.
```

---

## 시트 3: 암흑 6 · 보너스 3
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 저주 | 2 | 역병 | 3 | 영혼 수확 |
| 4 | 그림자 손 | 5 | 리치의 계약 (진화) | 6 | 공허의 인장 |
| 7 | 마력 결정 | 8 | 마력석 (여분) | 9 | 원소 공명 (여분) |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Icon 1 (top left): a glowing violet skull sigil wrapped in dark chains, purple and black.
Icon 2 (top middle): a sickly green toxic cloud with bubbles and a tiny skull shape inside it.
Icon 3 (top right): ghostly purple souls spiraling inward into a glowing violet orb.
Icon 4 (middle left): a shadowy clawed hand reaching up out of black mist, violet rim light.
Icon 5 (center): a glowing lich skull wearing a dark crown, purple souls orbiting it, the most intense of the dark icons.
Icon 6 (middle right): a round black-violet wax seal stamped with a skull emblem, dripping shadow.
Icon 7 (bottom left): a single faceted golden mana crystal floating, soft golden glow.
Icon 8 (bottom middle): a small cluster of glowing purple mana stones, gem facets catching light.
Icon 9 (bottom right): four small elemental orbs (orange fire, blue ice, yellow lightning, purple shadow) orbiting in a glowing circle.
```

---

## 시트 4: 패시브 9
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 마력 증폭 | 2 | 신속 영창 | 3 | 확장의 룬 |
| 4 | 지속의 룬 | 5 | 분열 마법 | 6 | 치명의 눈 |
| 7 | 지식의 서 | 8 | 행운의 부적 | 9 | 마력 결계 |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG passive skill icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical object or symbol fills each icon, glowing on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges. Use muted gold, lavender and soft white tones.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Icon 1 (top left): a glowing arcane crystal orb radiating rays of energy.
Icon 2 (top middle): an open spellbook with pages flying out fast, motion streaks.
Icon 3 (top right): a glowing magic circle with outer rings expanding outward.
Icon 4 (middle left): an hourglass wrapped in glowing runes, its sand frozen mid-fall.
Icon 5 (center): one glowing magic missile splitting into three missiles.
Icon 6 (middle right): a glowing eye inside a crosshair-like rune ring, red pupil.
Icon 7 (bottom left): an ancient closed leather tome with a glowing rune on its cover.
Icon 8 (bottom middle): a golden four-leaf clover charm with sparkles.
Icon 9 (bottom right): a translucent glowing shield dome with a hexagon pattern.
```

---

## 시트 5: 바람 6 · 대지 3
시트 1~4를 만든 **같은 대화창에서** 이어서 요청하면 스타일이 맞춰져요.

| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 돌풍 | 2 | 회오리 | 3 | 칼바람 |
| 4 | 순풍 | 5 | 대폭풍 (진화) | 6 | 질풍의 인장 |
| 7 | 바위 투척 | 8 | 지진 | 9 | 가시 바위 |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Wind icons use mint green, pale teal and white on deep dark teal. Earth icons use warm brown, amber, sand and ochre on dark umber.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Icon 1 (top left): a sharp crescent blade made of wind flying to the right, white streaks of air trailing behind it.
Icon 2 (top middle): a tall spinning tornado funnel of mint green wind with small leaves and dust caught in it.
Icon 3 (top right): three thin diagonal slash marks cutting through the air, bright white edges, tiny sparkles where they cut.
Icon 4 (middle left): a swirling ring of soft green wind wrapped around a glowing feather, speed lines flowing around it.
Icon 5 (center): a massive storm vortex seen from above with a calm glowing eye in the center and several wind blades spinning around it, the most intense of the wind icons.
Icon 6 (middle right): a round mint green wax seal stamped with a spiral wind emblem, small gusts curling off its edges.
Icon 7 (bottom left): a heavy jagged boulder hurtling diagonally, chips of stone and a dust trail behind it.
Icon 8 (bottom middle): cracked dark ground splitting apart with glowing amber light shining up through the cracks, rocks jumping up.
Icon 9 (bottom right): a cluster of sharp brown stone spikes bursting up out of the ground, dust and pebbles flying.
```

---

## 시트 6: 대지 3 (세 가지 버전)
대지 아이콘 3개를 **줄마다 한 번씩, 세 가지 버전**으로 받아요. 자르면 `boulder.png`·`boulder_2.png`·`boulder_3.png`처럼 나와요. 마음에 드는 버전의 파일 이름을 `boulder.png`로 바꾸면 돼요(나머지는 지워도 괜찮아요).

| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 굴림돌 | 2 | 대격변 (진화) | 3 | 대지의 인장 |
| 4 | 굴림돌 (버전 2) | 5 | 대격변 (버전 2) | 6 | 대지의 인장 (버전 2) |
| 7 | 굴림돌 (버전 3) | 8 | 대격변 (버전 3) | 9 | 대지의 인장 (버전 3) |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges. Use warm brown, amber, sand and ochre on dark umber.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Each column shows the same subject three times, one per row, as three different takes so I can choose one. Make every take clearly different in composition.
Column 1 (icons 1, 4, 7): a giant round boulder rolling fast along a dirt path, dust clouds and speed lines behind it.
Column 2 (icons 2, 5, 8): the whole ground shattering into floating chunks of rock with molten amber light bursting from the gaps, the most intense of the earth icons.
Column 3 (icons 3, 6, 9): a round brown wax seal stamped with a mountain emblem, small pebbles crumbling off its edges.
```

---

## 시트 7~12: 각성 48개 + 새 패시브 3개
웨이브 15·25·35에 나오는 **각성** 카드(A·B 두 갈래) 그림이에요. 속성 하나에 8칸씩, 남는 9번 칸에는 새 패시브를 넣었어요(시트 10~12의 9번은 시트 7~9 패시브의 두 번째 버전이에요. 마음에 드는 쪽을 `exec.png`처럼 원래 이름으로 쓰면 돼요).
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 7` (7~12)

모든 시트 공통으로 아래 **공통 머리말**을 먼저 붙이고, 그 아래에 시트별 색과 아이콘 목록을 붙여요.

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
These are upgraded versions of basic spells, so make them look more powerful and more intense than a basic spell icon.
```

### 시트 7: 화염 각성 8 + 처형의 낫
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 파이어볼 A 불꽃 세례 | 2 | 파이어볼 B 태양구 | 3 | 불기둥 A 불기둥 숲 |
| 4 | 불기둥 B 업화 | 5 | 플레임 A 겹불길 | 6 | 플레임 B 작열 |
| 7 | 불씨 낙인 A 낙인 폭주 | 8 | 불씨 낙인 B 지옥 낙인 | 9 | 처형의 낫 (패시브) |
```
Icons 1 to 8 use orange, red, yellow and white-hot colors on dark crimson. Icon 9 uses soft lavender, violet and gold on deep dark purple.
Icon 1 (top left): a fan of five small fireballs spraying outward together like a volley, each with a short flame trail.
Icon 2 (top middle): one huge blazing sun-like fireball with a white-hot core and flaring corona tongues around it.
Icon 3 (top right): many thin pillars of fire rising side by side from the ground like a burning forest.
Icon 4 (middle left): one massive roaring column of hellfire, dark red at the base and bursting upward into white-hot flame.
Icon 5 (center): two crescent waves of fire sweeping in opposite directions around a glowing circle.
Icon 6 (middle right): a scorching wave of white-hot flame with heat shimmer and glowing embers flying off it.
Icon 7 (bottom left): several small glowing brand sigils scattered across the icon, each one burning.
Icon 8 (bottom middle): a single large demonic branding sigil seared into dark stone, glowing molten red.
Icon 9 (bottom right): a curved reaper's scythe blade glowing with violet light, a thin crescent of light trailing from its edge.
```

### 시트 8: 냉기 각성 8 + 메아리 영창
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 얼음 창 A 얼음 비 | 2 | 얼음 창 B 빙결 창 | 3 | 서리 파동 A 서리 폭풍 |
| 4 | 서리 파동 B 절대 영도 | 5 | 빙벽 A 얼음 성벽 | 6 | 빙벽 B 빙하 |
| 7 | 눈보라 A 대설 | 8 | 눈보라 B 얼음 감옥 | 9 | 메아리 영창 (패시브) |
```
Icons 1 to 8 use icy blue, cyan and white on deep navy. Icon 9 uses soft lavender, violet and gold on deep dark purple.
Icon 1 (top left): a rain of many sharp ice spears falling diagonally from above.
Icon 2 (top middle): one heavy ice lance piercing a block of solid ice that cracks and freezes around its tip.
Icon 3 (top right): two rings of frosty wind expanding outward one after the other, snowflakes on their edges.
Icon 4 (middle left): a perfect glowing snowflake crystal in the center with everything around it frozen solid, white glow.
Icon 5 (center): a tall fortress wall of ice blocks with battlements, frost mist at its base.
Icon 6 (middle right): a wall of ice exploding outward into flying ice shards and frost dust.
Icon 7 (bottom left): a huge swirling snowstorm filling the whole icon, dense snow and wind streaks.
Icon 8 (bottom middle): a cage of ice bars with frost chains wrapped around it, cold mist inside.
Icon 9 (bottom right): a glowing magic rune circle that repeats itself in two or three fading echo rings spreading outward.
```

### 시트 9: 번개 각성 8 + 무거운 족쇄
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 체인 라이트닝 A 갈라진 번개 | 2 | 체인 라이트닝 B 축전 | 3 | 낙뢰 A 뇌우 |
| 4 | 낙뢰 B 천벌 | 5 | 전격 구체 A 쌍성 | 6 | 전격 구체 B 뇌광구 |
| 7 | 과충전 A 과부하 | 8 | 과충전 B 폭주 회로 | 9 | 무거운 족쇄 (패시브) |
```
Icons 1 to 8 use bright yellow, gold and white on dark navy purple. Icon 9 uses soft lavender, violet and gold on deep dark purple.
Icon 1 (top left): a jagged lightning bolt splitting into two forks that race off in different directions.
Icon 2 (top middle): a lightning bolt that grows thicker and brighter along its path, sparks gathering into a blazing head.
Icon 3 (top right): several lightning bolts falling at once from dark storm clouds.
Icon 4 (middle left): one gigantic pillar of lightning striking straight down with a flat shockwave ring on the ground.
Icon 5 (center): three glowing electric orbs orbiting each other, linked by thin arcs.
Icon 6 (middle right): one giant crackling ball of lightning with arcs lashing out of it.
Icon 7 (bottom left): a glowing crystal core overloading, cracking with light, sparks and steam bursting out.
Icon 8 (bottom middle): glowing golden rune circuit lines running wild in tangled loops around a bright center.
Icon 9 (bottom right): a heavy iron shackle with a thick chain and a glowing purple rune lock, small motes of magic weighing it down.
```

### 시트 10: 암흑 각성 8 + 처형의 낫 (두 번째 버전)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 저주 A 만연한 저주 | 2 | 저주 B 파멸의 저주 | 3 | 역병 A 대역병 |
| 4 | 역병 B 썩은 피 | 5 | 영혼 수확 A 영혼 폭풍 | 6 | 영혼 수확 B 영혼 포식 |
| 7 | 그림자 손 A 그림자 군단 | 8 | 그림자 손 B 죽음의 손아귀 | 9 | 처형의 낫 (버전 2) |
```
Icons 1 to 8 use deep purple, magenta and sickly green accents on black. Icon 9 uses soft lavender, violet and gold on deep dark purple.
Icon 1 (top left): a swarm of many small floating curse sigils spreading out across the icon.
Icon 2 (top middle): a single large cursed sigil cracking apart with harsh purple light leaking from the cracks.
Icon 3 (top right): a wide cloud of green plague spores and bubbles spreading in every direction.
Icon 4 (middle left): thick dark rotten blood dripping and bubbling, green and purple, with sickly glow.
Icon 5 (center): a storm of many teal soul flames swirling in a spiral.
Icon 6 (middle right): a dark vortex like a hungry maw swallowing glowing souls into its center.
Icon 7 (bottom left): several shadow hands with hooked fingers reaching up out of a dark pool.
Icon 8 (bottom middle): one huge shadow hand with long claws clenching tightly around a fading glowing wisp.
Icon 9 (bottom right): a reaper's scythe seen from a different angle, its violet blade sweeping across a pale moon.
```

### 시트 11: 바람 각성 8 + 메아리 영창 (두 번째 버전)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 돌풍 A 삼중 칼날 | 2 | 돌풍 B 폭풍 칼날 | 3 | 회오리 A 돌개바람 |
| 4 | 회오리 B 태풍 | 5 | 칼바람 A 사나운 바람 | 6 | 칼바람 B 핏빛 바람 |
| 7 | 순풍 A 질풍노도 | 8 | 순풍 B 폭풍 전야 | 9 | 메아리 영창 (버전 2) |
```
Icons 1 to 8 use mint green, pale teal and white on deep dark teal. Icon 9 uses soft lavender, violet and gold on deep dark purple.
Icon 1 (top left): three crescent wind blades flying side by side to the right, white air streaks behind them.
Icon 2 (top middle): one huge crescent wind blade wrapped in a raging gale, leaves and debris torn along with it.
Icon 3 (top right): four small tornadoes spinning in a row across the ground.
Icon 4 (middle left): one giant tornado filling the icon, a wide open swirling mouth on top narrowing to a thin curling tail.
Icon 5 (center): many thin razor-sharp slash lines crossing in every direction, tiny sparkles where they cut.
Icon 6 (middle right): three sharp claw slashes of wind with thin crimson red streaks along their edges.
Icon 7 (bottom left): long flowing ribbons of wind looping around and around in an endless figure eight.
Icon 8 (bottom middle): a glowing feather floating in a calm bright eye, surrounded by a fierce ring of storm wind.
Icon 9 (bottom right): a glowing magic sigil with ripples of sound-like echo waves bouncing off it to both sides.
```

### 시트 12: 대지 각성 8 + 무거운 족쇄 (두 번째 버전)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 바위 투척 A 돌무더기 | 2 | 바위 투척 B 운석 바위 | 3 | 지진 A 여진 |
| 4 | 지진 B 지각 붕괴 | 5 | 가시 바위 A 가시밭 | 6 | 가시 바위 B 꿰뚫는 가시 |
| 7 | 굴림돌 A 산사태 | 8 | 굴림돌 B 거신의 돌 | 9 | 무거운 족쇄 (버전 2) |
```
Icons 1 to 8 use warm brown, amber, sand and ochre on dark umber. Icon 9 uses soft lavender, violet and gold on deep dark purple.
Icon 1 (top left): three jagged boulders flying together in an arc, dust trails behind them.
Icon 2 (top middle): a burning meteor-like boulder smashing down, the ground cracking with amber light beneath it.
Icon 3 (top right): cracked ground rippling outward in two rings of tremors, dust and pebbles jumping.
Icon 4 (middle left): the ground collapsing into a deep glowing chasm, rocks lifting and floating around the edges.
Icon 5 (center): a wide field of many sharp stone spikes rising from the ground.
Icon 6 (middle right): one massive razor-sharp stone spike bursting straight up, rock shards flying.
Icon 7 (bottom left): an avalanche of many rolling boulders tumbling down together with a dust cloud.
Icon 8 (bottom middle): one enormous rune-carved boulder rolling forward, glowing amber runes on its surface.
Icon 9 (bottom right): a heavy iron ball and chain glowing with violet runes, sinking into a small cloud of magic dust.
```

---

## 시트 13~17: 자연·빛 속성, 해금 패시브, 보스 유물 (2026-12-14)
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 13` (13~17)
- 시트 13: 자연·빛의 기본 주문 8개와 생명의 인장. 시트 1~6처럼 **기본 주문 머리말**을 써요(시트 1 코드 블록의 첫 세 줄).
- 시트 14·15: 해금 패시브와 보스 유물. 유물은 마법 효과가 아니라 **빛나는 물건**이라서 아래 **유물 머리말**을 따로 써요.
- 시트 16·17: 자연·빛 각성 16개. **각성 머리말**(시트 7~12와 같은 공통 머리말)을 써요. 9번 칸은 두 인장의 두 번째 버전이에요(`sealnature_2`·`seallight_2`, 마음에 드는 쪽을 원래 이름으로 바꾸면 돼요).

유물 머리말 (시트 14·15 첫 줄들):
```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game item icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG item icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One single magical object sits in the center of each icon, glowing softly with magic light on a dark background, strong silhouette, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
```

### 시트 13: 자연 4 · 빛 4 · 생명의 인장
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 가시 씨앗 | 2 | 얽힘 덩굴 | 3 | 개화 |
| 4 | 세계수의 가호 | 5 | 빛줄기 | 6 | 후광 |
| 7 | 심판의 빛 | 8 | 성역 | 9 | 생명의 인장 |
```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Icons 1 to 4 and 9 use leaf green, lime and moss green with small pink or violet accents on deep dark forest green. Icons 5 to 8 use warm gold, pale yellow and white on deep navy.
Icon 1 (top left): a sharp thorny seed flying diagonally, dripping sickly green poison, a small trail of spinning leaves behind it.
Icon 2 (top middle): thick twisting green vines bursting up from the ground and coiling into a tight knot.
Icon 3 (top right): a big magical flower bud bursting open, pink petals and green poison pollen exploding outward.
Icon 4 (middle left): a glowing tree of life with wide branches, a ring of green leaves swirling around its trunk.
Icon 5 (center): a straight piercing beam of holy light shooting diagonally across the icon, white-hot core, gold edges.
Icon 6 (middle right): a radiant golden halo ring glowing above, soft rays of light pouring down from it.
Icon 7 (bottom left): a massive pillar of light crashing straight down from the sky onto the ground, a flat bright shockwave ring at its base.
Icon 8 (bottom middle): a glowing golden magic circle on the ground with small holy crosses standing around its edge, light rising from it.
Icon 9 (bottom right): a round green wax seal stamped with a leaf emblem, glowing lime edges.
```

### 시트 14: 광휘의 인장 · 해금 패시브 3 · 유물 5
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 광휘의 인장 | 2 | 사냥꾼의 표식 | 3 | 탐욕의 주머니 |
| 4 | 원소 촉매 | 5 | 불씨 항아리 (유물) | 6 | 모래시계 (유물) |
| 7 | 도둑의 왕관 (유물) | 8 | 현자의 안경 (유물) | 9 | 납 장화 (유물) |
```
(유물 머리말 세 줄을 여기에 붙이기)
Icons 1 to 4 use soft lavender, violet and gold on deep dark purple. Icons 5 to 9 use warm brass, gold and amber light on a very dark brown background.
Icon 1 (top left): a round golden wax seal stamped with a radiant sun emblem, glowing white-gold edges.
Icon 2 (top middle): a glowing red hunter's crosshair mark painted over a large beast's claw print, violet glow.
Icon 3 (top right): a small bulging leather coin pouch tied with string, glowing purple mana stones spilling out of the top.
Icon 4 (middle left): a round alchemy flask holding swirling liquid of several element colors, red, blue, yellow and green, mixing inside.
Icon 5 (center): a clay jar with a cracked lid, glowing embers and small flames leaking from the cracks.
Icon 6 (middle right): an ornate brass hourglass with glowing golden sand flowing down.
Icon 7 (bottom left): a slightly tilted golden crown with a few missing gems, a sly glint of light on it.
Icon 8 (bottom middle): a pair of round brass spectacles, one lens glowing with a magnifying shine.
Icon 9 (bottom right): a pair of heavy dull grey lead boots, thick and clunky, sinking slightly into the ground.
```

### 시트 15: 유물 9
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 금지된 마도서 | 2 | 마나 심장 | 3 | 쌍둥이 거울 |
| 4 | 해골 성배 | 5 | 결계석 | 6 | 떨어진 별 |
| 7 | 무지개 프리즘 | 8 | 고목의 뿌리 | 9 | 독사의 송곳니 |
```
(유물 머리말 세 줄을 여기에 붙이기)
All icons use warm brass, gold and amber light on a very dark brown background, with each object's own magic color as an accent.
Icon 1 (top left): a closed black leather spellbook bound with iron chains and a lock, sinister red light leaking from its pages.
Icon 2 (top middle): a glowing blue crystal heart, beating with pulses of mana light.
Icon 3 (top right): two small ornate hand mirrors facing each other, the same purple magic spark reflected in both.
Icon 4 (middle left): a goblet made from a skull, glowing purple liquid inside with a faint mist rising.
Icon 5 (center): a standing rune stone carved with a glowing cyan barrier symbol, a faint dome of light around it.
Icon 6 (middle right): a small fallen star lying in a little crater, glowing bright yellow with sparkles.
Icon 7 (bottom left): a clear triangular prism splitting one beam of light into a rainbow.
Icon 8 (bottom middle): a gnarled ancient tree root twisted into a knot, faint green moss glow.
Icon 9 (bottom right): one long curved snake fang dripping glowing green venom.
```

### 시트 16: 자연 각성 8 · 광휘의 인장 (버전 2)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 가시 씨앗 A 가시 폭풍 | 2 | 가시 씨앗 B 맹독 씨앗 | 3 | 얽힘 덩굴 A 덩굴 숲 |
| 4 | 얽힘 덩굴 B 조이는 덩굴 | 5 | 개화 A 꽃밭 | 6 | 개화 B 시체꽃 |
| 7 | 세계수의 가호 A 울창한 숲 | 8 | 세계수의 가호 B 가시 열매 | 9 | 광휘의 인장 (버전 2) |
```
(각성 머리말 = 시트 7~12의 공통 머리말 네 줄을 여기에 붙이기)
Icons 1 to 8 use leaf green, lime and moss green with pink, violet or sickly yellow accents on deep dark forest green. Icon 9 uses warm gold, pale yellow and white on deep navy.
Icon 1 (top left): a storm of many thorny seeds flying outward in every direction, leaves swirling between them.
Icon 2 (top middle): one big swollen seed oozing thick glowing toxic green venom, poison bubbles around it.
Icon 3 (top right): a dense thicket of many vines rising from the ground side by side like a small jungle.
Icon 4 (middle left): heavy vines wrapped tightly into a crushing coil, squeezing so hard that thorns stick out.
Icon 5 (center): a whole field of small magic flowers blooming at once, petals and pollen in the air.
Icon 6 (middle right): one giant dark corpse flower, deep red and purple petals, releasing a toxic purple cloud.
Icon 7 (bottom left): a huge ancient tree with a wide glowing green canopy filling the whole icon.
Icon 8 (bottom middle): a branch heavy with spiky glowing thorn fruits, one fruit bursting into flying thorns.
Icon 9 (bottom right): a golden seal with a radiant sun emblem seen at an angle, a halo of light rays behind it.
```

### 시트 17: 빛 각성 8 · 생명의 인장 (버전 2)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 빛줄기 A 분광 | 2 | 빛줄기 B 태양 광선 | 3 | 후광 A 이중 후광 |
| 4 | 후광 B 정화의 빛 | 5 | 심판의 빛 A 연속 심판 | 6 | 심판의 빛 B 천상의 철퇴 |
| 7 | 성역 A 영원한 성역 | 8 | 성역 B 찬란한 성역 | 9 | 생명의 인장 (버전 2) |
```
(각성 머리말 = 시트 7~12의 공통 머리말 네 줄을 여기에 붙이기)
Icons 1 to 8 use warm gold, pale yellow and white on deep navy, with small rainbow accents only in icon 1. Icon 9 uses leaf green, lime and moss green on deep dark forest green.
Icon 1 (top left): several beams of light fanning out from one bright point, each beam a slightly different rainbow tint.
Icon 2 (top middle): one enormous thick solar beam blasting across the icon, white-hot core and a blazing sun at its source.
Icon 3 (top right): two golden halo rings, one inside the other, glowing and pulsing outward.
Icon 4 (middle left): a pure white flame of holy light burning away dark purple smoke and a cracking skull.
Icon 5 (center): three pillars of light striking down one after another in a row.
Icon 6 (middle right): a giant glowing golden hammer of light crashing down, a wide bright shockwave beneath it.
Icon 7 (bottom left): a golden magic circle wrapped by a gentle ring that loops around forever like an infinity sign.
Icon 8 (bottom middle): an extremely bright magic circle blazing with dazzling light, light pillars shooting up from its edge.
Icon 9 (bottom right): a green seal with a leaf emblem seen at an angle, small vines curling around its rim.
```

---

## 시트 18~20: 다섯 번째 주문 8개 + 각성 16개 + 확장 수련 (2026-12-15)
속성마다 새로 넣은 다섯 번째 주문이에요. 시트 18은 기본 주문 8개, 시트 19·20은 각성 A·B예요. 9번 칸은 두 번째 버전(`titan_2`·`frostcore_2`·`prism_2`)이라 마음에 드는 쪽을 원래 이름으로 바꾸면 돼요.
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 18` (18~20)
시트 18은 시트 1과 같은 머리말(앞 세 줄), 시트 19·20은 **각성 머리말**(시트 7~12 공통 머리말 네 줄)을 먼저 붙여요.

### 시트 18: 새 주문 8 · 거신의 주먹 (버전 2)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 봉화 (화염) | 2 | 서리 핵 (냉기) | 3 | 전류 표식 (번개) |
| 4 | 공포 (암흑) | 5 | 진공 (바람) | 6 | 거신의 주먹 (대지) |
| 7 | 식인꽃 (자연) | 8 | 프리즘 (빛) | 9 | 거신의 주먹 (버전 2) |
```
(시트 1 머리말 세 줄을 여기에 붙이기)
Each icon uses the colors of its own element on a dark background: fire is orange and red on dark crimson, frost is ice blue and white on deep navy, lightning is yellow and white on dark indigo, dark is violet and purple on near black, wind is mint and pale teal on dark teal, earth is ochre and brown on dark umber, nature is leaf green and lime on deep forest green, light is gold and white on deep navy.
Icon 1 (top left): a tall signal bonfire blazing on a stone brazier, sparks spiraling upward and a warm glow spreading around it.
Icon 2 (top middle): a glowing diamond-shaped core of ice lodged in a dark shape, cracks of frost spreading out from it, about to burst.
Icon 3 (top right): a glowing lightning sigil mark with five small charge dots around it, electric sparks jumping between them.
Icon 4 (middle left): a pair of wide terrified glowing eyes in purple shadow, dark wisps fleeing away from them.
Icon 5 (center): a spiral vortex of wind sucking leaves and dust inward to one bright point in the middle.
Icon 6 (middle right): a giant fist made of rock and stone smashing down from above, cracks and rubble bursting below it.
Icon 7 (bottom left): a carnivorous plant with a wide open red mouth full of thorny teeth, curling green leaves and vines.
Icon 8 (bottom middle): a floating golden crystal prism splitting one beam of light into many bright rays fanning outward.
Icon 9 (bottom right): a giant stone fist punching down onto a glowing ochre crater, drawn a little differently from icon 6.
```

### 시트 19: 화염·냉기·번개·암흑 각성 (새 주문)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 봉화 A 대화재 | 2 | 봉화 B 불사조 | 3 | 서리 핵 A 절대영도 |
| 4 | 서리 핵 B 쌍핵 | 5 | 전류 표식 A 연쇄 방전 | 6 | 전류 표식 B 영구 전도체 |
| 7 | 공포 A 광기 | 8 | 공포 B 악몽 | 9 | 서리 핵 (버전 2) |
```
(각성 머리말 = 시트 7~12의 공통 머리말 네 줄을 여기에 붙이기)
Icons 1 and 2 use fire colors on dark crimson, 3 and 4 frost colors on deep navy, 5 and 6 lightning yellow on dark indigo, 7 and 8 violet on near black, icon 9 ice blue and white on deep navy.
Icon 1 (top left): a whole ring of wildfire burning all around a circle, flames leaping high everywhere.
Icon 2 (top middle): a blazing phoenix with spread wings made of fire, flying in a curve and leaving a burning trail.
Icon 3 (top right): an ice core shattering in a huge burst that freezes everything around it into sharp crystals.
Icon 4 (middle left): two glowing ice cores side by side, linked by a thin line of frost.
Icon 5 (center): a lightning sigil releasing a huge discharge that forks into three bolts in different directions.
Icon 6 (middle right): a lightning sigil engraved permanently into metal, crackling forever inside a closed circuit ring.
Icon 7 (bottom left): many crazed glowing purple eyes in darkness clashing into each other with sharp violet sparks.
Icon 8 (bottom middle): a nightmare face of dark smoke with a curse rune on its forehead, chains of shadow trailing behind.
Icon 9 (bottom right): a glowing ice core crystal pulsing with stored cold, frost cracks radiating, drawn a little differently from sheet 18.
```

### 시트 20: 바람·대지·자연·빛 각성 (새 주문)
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 진공 A 폭풍의 눈 | 2 | 진공 B 진공 칼날 | 3 | 거신의 주먹 A 산맥 붕괴 |
| 4 | 거신의 주먹 B 거신의 낙인 | 5 | 식인꽃 A 거대 식인꽃 | 6 | 식인꽃 B 꽃밭 |
| 7 | 프리즘 A 무지개 | 8 | 프리즘 B 집광 | 9 | 프리즘 (버전 2) |
```
(각성 머리말 = 시트 7~12의 공통 머리말 네 줄을 여기에 붙이기)
Icons 1 and 2 use mint and teal on dark teal, 3 and 4 ochre and brown on dark umber, 5 and 6 leaf green and red on deep forest green, 7 to 9 gold and white on deep navy with rainbow accents only in icon 7.
Icon 1 (top left): a calm bright eye at the center of a vortex that explodes outward in a ring of wind blades.
Icon 2 (top middle): a vortex holding trapped dark shapes while thin razor wind blades slice across it.
Icon 3 (top right): three huge rock fists slamming down one after another, a mountain range crumbling below.
Icon 4 (middle left): a glowing ochre brand mark stamped into cracked ground by a giant stone fist.
Icon 5 (center): an enormous carnivorous plant towering up with a huge red mouth wide open, thick thorny vines.
Icon 6 (middle right): a garden of four small carnivorous plants with snapping red mouths among flowers.
Icon 7 (bottom left): a crystal prism splitting light into a fan of rainbow-colored rays: red, blue and green.
Icon 8 (bottom middle): a crystal prism focusing all light into one single blinding white-gold beam shooting forward.
Icon 9 (bottom right): a floating golden crystal prism spraying many bright rays, drawn a little differently from sheet 18.
```

---
## 시트 21~24: 결속 주문 28개 (2026-12-15)
두 속성의 개수 합이 6 이상이면 생기는 **결속 주문** 그림이에요. 파일 이름은 `art/k_<id>.png`예요.
시트 24의 2~9번 칸은 마음에 드는 쪽을 고를 수 있게 그린 두 번째 버전(`k_magma_2` 등)이에요. 두 번째 버전이 더 마음에 들면 원래 이름으로 바꾸면 돼요.
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 21` (21~24)

네 장 모두 아래 **결속 머리말**을 먼저 붙이고, 그 아래에 시트별 아이콘 목록을 붙여요. 첫 장이 마음에 들면 나머지는 같은 대화창에서 이어서 요청하세요.

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical effect fills each icon from edge to edge, glowing brightly on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Every icon is a fusion spell that binds two elements into one, so each icon clearly mixes the colors of both of its elements, one on each side or swirling together, and looks rarer and more powerful than a basic spell. Element colors: fire is orange and red, frost is ice blue and white, lightning is yellow and white, dark is violet and purple, wind is mint and pale teal, earth is ochre and brown, nature is leaf green and lime, light is gold and white.
```

### 시트 21: 화염 결속 7 · 우박 폭풍 · 영혼 서리
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 마그마 지대 (화염+대지) | 2 | 증기 폭발 (화염+냉기) | 3 | 플라즈마 구 (화염+번개) |
| 4 | 지옥불 (화염+암흑) | 5 | 불의 회오리 (화염+바람) | 6 | 들불 (화염+자연) |
| 7 | 태양 플레어 (화염+빛) | 8 | 우박 폭풍 (번개+냉기) | 9 | 영혼 서리 (냉기+암흑) |
```
(결속 머리말 네 줄을 여기에 붙이기)
Icon 1 (top left): a pool of glowing molten lava on cracked dark brown rock, orange cracks spreading and bubbles bursting, fire and earth.
Icon 2 (top middle): a white cloud of hot steam bursting out of a cracking block of blue ice, orange heat glowing inside, fire and frost.
Icon 3 (top right): a rolling ball of pink-white plasma wrapped in crackling yellow lightning arcs, flames trailing behind it, fire and lightning.
Icon 4 (middle left): black and violet flames with a dark purple core burning upward, small purple embers, fire and dark.
Icon 5 (center): a spinning tornado made of fire, orange flames swirling with mint wind streaks, fire and wind.
Icon 6 (middle right): a wildfire spreading across green grass and leaves, green poison drops bursting into orange flame, fire and nature.
Icon 7 (bottom left): a blazing sun flare shooting one long hot beam of gold and orange light across the icon, fire and light.
Icon 8 (bottom middle): a dark storm cloud raining big white-blue hailstones with yellow lightning forking through it, lightning and frost.
Icon 9 (bottom right): a violet ghostly soul trapped inside a cracking ice crystal, frozen shards flying off it, frost and dark.
```

### 시트 22: 냉기·번개 결속 9
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 눈보라 회랑 (냉기+바람) | 2 | 영구 동토 (냉기+대지) | 3 | 서리꽃 (냉기+자연) |
| 4 | 다이아몬드 더스트 (냉기+빛) | 5 | 검은 번개 (번개+암흑) | 6 | 천둥새 (번개+바람) |
| 7 | 피뢰 바위 (번개+대지) | 8 | 뇌목 (번개+자연) | 9 | 하늘의 망치 (번개+빛) |
```
(결속 머리말 네 줄을 여기에 붙이기)
Icon 1 (top left): a long corridor of driving snow and mint wind streaks blowing sideways across the icon, frost and wind.
Icon 2 (top middle): jagged ice spikes and brown rock spikes erupting together from frozen cracked ground, frost and earth.
Icon 3 (top right): a flower with pale ice crystal petals on a green stem with leaves, frost mist around it, frost and nature.
Icon 4 (middle left): a cloud of sparkling ice crystals refracting golden light beams in many directions, frost and light.
Icon 5 (center): a forked lightning bolt that is black and violet with a bright purple edge, dark sparks, lightning and dark.
Icon 6 (middle right): a large bird made of yellow lightning with spread wings, mint wind trailing behind its wings, lightning and wind.
Icon 7 (bottom left): a tall brown stone pillar planted in the ground with a yellow lightning bolt striking its tip and arcs jumping off it, lightning and earth.
Icon 8 (bottom middle): a small green tree with crackling yellow electricity running through its branches and leaves, lightning and nature.
Icon 9 (bottom right): a giant hammer made of golden holy lightning smashing down from the sky, white light bursting below, lightning and light.
```

### 시트 23: 암흑·바람·대지·자연 결속 9
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 블랙홀 (대지+암흑) | 2 | 망령 폭풍 (암흑+바람) | 3 | 부패의 늪 (암흑+자연) |
| 4 | 일식 (암흑+빛) | 5 | 모래 폭풍 (바람+대지) | 6 | 꽃보라 (바람+자연) |
| 7 | 천상의 깃털 (바람+빛) | 8 | 혜성 (빛+대지) | 9 | 거목의 진격 (대지+자연) |
```
(결속 머리말 네 줄을 여기에 붙이기)
Icon 1 (top left): a black hole with a pitch black center and a swirling violet ring, brown rocks and dust being sucked into it, earth and dark.
Icon 2 (top middle): a swirling storm of pale violet ghosts with mint wind streaks spinning around, dark and wind.
Icon 3 (top right): a murky purple and green swamp with bubbles rising and rotten roots, dark and nature.
Icon 4 (middle left): a solar eclipse, a pitch black disc with a blazing golden corona ring around it on a violet sky, dark and light.
Icon 5 (center): a swirling storm of ochre sand and dust blowing sideways with mint wind lines, wind and earth.
Icon 6 (middle right): a whirlwind of pink and green flower petals and leaves spinning, wind and nature.
Icon 7 (bottom left): glowing golden feathers falling like rain with mint wind lines between them, wind and light.
Icon 8 (bottom middle): a bright white-gold comet with a long glowing tail plunging diagonally toward brown cracked ground, light and earth.
Icon 9 (bottom right): enormous green tree roots bursting up out of cracked brown earth in a line, leaves and rocks flying, earth and nature.
```

### 시트 24: 광합성 · 두 번째 버전 8
| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 광합성 (자연+빛) | 2 | 마그마 지대 (버전 2) | 3 | 우박 폭풍 (버전 2) |
| 4 | 블랙홀 (버전 2) | 5 | 혜성 (버전 2) | 6 | 플라즈마 구 (버전 2) |
| 7 | 일식 (버전 2) | 8 | 천둥새 (버전 2) | 9 | 증기 폭발 (버전 2) |
```
(결속 머리말 네 줄을 여기에 붙이기)
Icons 2 to 9 are second versions of icons from the earlier sheets: draw each one a little differently from before.
Icon 1 (top left): a sunflower with golden petals soaking up sunlight and shooting a bright beam of light from its center, green leaves, nature and light.
Icon 2 (top middle): a lava field seen from above with glowing orange rivers between dark brown rocks, fire and earth.
Icon 3 (top right): big hailstones falling between two yellow lightning bolts from a heavy dark cloud, lightning and frost.
Icon 4 (middle left): a black hole seen at an angle with a bright violet accretion disc and rocks spiraling in, earth and dark.
Icon 5 (center): a comet hitting the ground in a huge golden explosion with brown rocks flying up, light and earth.
Icon 6 (middle right): a sphere of plasma with a white core, pink flames and yellow lightning swirling around it, fire and lightning.
Icon 7 (bottom left): a black sun with a golden diamond ring flash at its edge, violet rays around it, dark and light.
Icon 8 (bottom middle): a lightning bird diving down with its wings folded back, yellow bolts and mint wind around it, lightning and wind.
Icon 9 (bottom right): a frozen enemy-shaped block of ice exploding in a blast of steam and orange fire, fire and frost.
```

## 시트 25: 웨이브 이벤트 9개 (2026-12-17)
웨이브 4·8·13·17·22·27·32·37·43·47에 고르는 **이벤트 카드** 그림이에요. 파일 이름은 `art/ev_<id>.png`예요. 위쪽 다섯 칸은 저주(붉고 불길하게), 아래 네 칸은 축복(밝고 반가운 느낌)이에요.
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 25`

| 칸 | 그림 | 칸 | 그림 | 칸 | 그림 |
|---|---|---|---|---|---|
| 1 | 피의 달 (저주) | 2 | 대군세 (저주) | 3 | 질주의 저주 (저주) |
| 4 | 정예의 행진 (저주) | 5 | 침묵의 안개 (저주) | 6 | 황금 쥐 (축복) |
| 7 | 마나 폭주 (축복) | 8 | 별똥비 (축복) | 9 | 원소의 축복 (축복) |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game event card illustrations of equal size, separated by thin solid black gutters. Never merge illustrations and keep all nine the same size.
Style for every illustration: pixel art fantasy RPG event card, like a 64x64 pixel image scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading, strong silhouettes, high contrast, readable at small size, a subtle darker vignette at the edges. Each one shows a single dramatic scene or omen on a dark night background. Small monster silhouettes are fine, but no people, no heroes, no faces of humans.
Do not include any text, letters, numbers, UI frames, card borders or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Illustrations 1 to 5 are curses: ominous, blood red, dark purple and sickly colors. Illustrations 6 to 9 are blessings: bright, hopeful, gold, mint and sky colors.
Illustration 1 (top left): a huge blood red full moon over a dark hill, red mist rising, glowing red monster eyes in the shadows.
Illustration 2 (top middle): an endless horde of small dark monster silhouettes pouring over a hill toward the viewer under a stormy sky, torches and spears.
Illustration 3 (top right): a cursed hourglass shattering, red sand streaming out sideways, speed lines and running monster footprints glowing red.
Illustration 4 (middle left): a tattered dark war banner with a horned skull emblem planted in the ground, golden glowing armored silhouettes marching behind it.
Illustration 5 (center): a thick grey-violet fog swallowing a glowing spell rune, the rune fading and cracking, faint ghost wisps.
Illustration 6 (middle right): a shiny golden rat with a sparkling tail running over a small pile of gold coins and blue mana gems, sparkles everywhere.
Illustration 7 (bottom left): an overflowing crystal fountain of bright blue and white mana bursting upward, lightning sparks, glowing runes circling it.
Illustration 8 (bottom middle): a shower of golden shooting stars streaking down from a starry night sky and exploding into light on the ground.
Illustration 9 (bottom right): eight small glowing elemental orbs (fire, ice, lightning, dark, wind, earth, leaf, light) circling a bright white star in a ring.
```

## 시트 26: 궁극 주문 8개 (2026-12-17)
한 속성 7콤보(주문 5개 + 인장 Lv.5 + 스킨 ★★★)로 열리는 **궁극 주문** 그림이에요. 파일 이름은 `art/u_<속성>.png`예요. 9번 칸은 뇌신 강림의 두 번째 버전(`u_bolt_2`)이에요. 더 마음에 들면 `u_bolt.png`로 이름을 바꾸면 돼요.
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 26`

| 칸 | 그림 | 칸 | 그림 | 칸 | 그림 |
|---|---|---|---|---|---|
| 1 | 태양 강림 (화염) | 2 | 절대영도 (냉기) | 3 | 뇌신 강림 (번개) |
| 4 | 종말의 문 (암흑) | 5 | 천공의 폭풍 (바람) | 6 | 대륙 붕괴 (대지) |
| 7 | 세계수 강림 (자연) | 8 | 최후의 심판 (빛) | 9 | 뇌신 강림 (버전 2) |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG ultimate spell icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One overwhelming, world-ending magical event fills each icon from edge to edge, much grander and more epic than a normal spell: huge scale, glowing brightly on a dark background, a thin ornate golden ring of light framing the effect, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Every icon uses only its own element's colors: fire is orange, red and yellow; frost is ice blue and white; lightning is yellow and white with a little blue; dark is violet, purple and black; wind is mint and pale teal; earth is ochre, brown and orange cracks; nature is leaf green, lime and a little pink; light is gold and white.
Icon 1 (top left): a small blazing sun descending from the sky onto a ring of burning ground, rays of fire radiating out, the whole world below glowing orange.
Icon 2 (top middle): an entire circular landscape frozen solid in one instant, a giant snowflake sigil above it and shattered ice shards flying outward, absolute cold.
Icon 3 (top right): a raging storm sky splitting open as dozens of lightning bolts rain down at once onto the ground, one huge central bolt with white core.
Icon 4 (middle left): a colossal black gate of doom opening in the ground, a violet vortex inside it pulling glowing purple wisps and shadows into the dark.
Icon 5 (center): a gigantic mint green hurricane seen from above, spiral arms sweeping around a calm eye, leaves and debris flung outward.
Icon 6 (middle right): the ground of a whole continent cracking apart into floating chunks, glowing orange magma lines between the plates, rocks erupting upward.
Icon 7 (bottom left): an enormous glowing world tree rising up with a lush green crown and golden blossoms, thick roots spreading in every direction across the ground.
Icon 8 (bottom middle): a blinding final judgment, a huge golden cross of light in the sky and many pillars of holy light striking down, white flash at the center.
Icon 9 (bottom right): a second version of icon 3: a thunder god's giant lightning spear striking down from a swirling storm eye, branching bolts across the whole icon.
```

---

## 시트가 잘 안 나올 때 (같은 대화에서 이어서 말하기)
- **칸이 9개가 아니거나 아이콘이 섞이면**: `Redo it as a strict 3x3 grid with exactly nine equal square icons and black gutters.`
- **사람이나 캐릭터가 나오면**: `Remove all characters. Show only the magic effect itself.`
- **글자가 들어가면**: `Same image, but remove all text and letters.`
- **도트가 너무 잘거나 매끈하면**: `Make the pixels much larger and chunkier, like a true 64x64 icon scaled up.`
- **몇 칸만 마음에 안 들면**: `Keep everything else the same and redraw only icon 3.`
