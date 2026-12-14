# 소서러 디펜스: 픽셀 아트 마법 아이콘 시트 프롬프트 (Gemini용)

이미지 **6장**으로 아이콘을 뽑아요. 시트 1~4는 원래 4속성과 패시브(카드 34장 + 여분 2개), 시트 5~6은 새로 넣은 바람·대지 12개예요.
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

## 시트 7: 새 패시브 3 (세 가지 버전)
새 패시브 아이콘 3개를 **줄마다 한 번씩, 세 가지 버전**으로 받아요(시트 6과 같은 방식). 자르면 `exec.png`·`exec_2.png`·`exec_3.png`처럼 나와요. 마음에 드는 버전의 파일 이름을 `exec.png`로 바꾸면 돼요.
자르기: `powershell -File tools\slice-sheet.ps1 -Image <시트> -Sheet 7`

| 칸 | 아이콘 | 칸 | 아이콘 | 칸 | 아이콘 |
|---|---|---|---|---|---|
| 1 | 처형의 낫 | 2 | 메아리 영창 | 3 | 무거운 족쇄 |
| 4 | 처형의 낫 (버전 2) | 5 | 메아리 영창 (버전 2) | 6 | 무거운 족쇄 (버전 2) |
| 7 | 처형의 낫 (버전 3) | 8 | 메아리 영창 (버전 3) | 9 | 무거운 족쇄 (버전 3) |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 3x3 grid of exactly nine square game skill icons of equal size, separated by thin solid black gutters. Never merge icons and keep all nine the same size.
Style for every icon: pixel art RPG passive skill icon, like a 64x64 pixel icon scaled up, large crisp square pixels, no anti-aliasing, limited palette, dithered shading. No characters or people. One bold magical object fills each icon from edge to edge, glowing on a dark background, strong center focus, high contrast, readable at small size, a subtle darker vignette at the icon edges. Use soft lavender, violet and gold on deep dark purple, like the other passive icons.
Do not include any text, letters, numbers, UI frames, borders inside icons or watermarks. No blur, no smooth gradients, not painterly, not 3D.
Each column shows the same subject three times, one per row, as three different takes so I can choose one. Make every take clearly different in composition.
Column 1 (icons 1, 4, 7): a curved reaper's scythe blade glowing with violet light, a thin crescent of light trailing from its edge, a cracked red heart shape fading behind it.
Column 2 (icons 2, 5, 8): a glowing magic rune circle that repeats itself in two or three fading echo rings spreading outward, like a sound echo made of magic.
Column 3 (icons 3, 6, 9): a heavy iron shackle with a thick chain and a glowing purple rune lock, small motes of magic weighing it down.
```

---

## 시트가 잘 안 나올 때 (같은 대화에서 이어서 말하기)
- **칸이 9개가 아니거나 아이콘이 섞이면**: `Redo it as a strict 3x3 grid with exactly nine equal square icons and black gutters.`
- **사람이나 캐릭터가 나오면**: `Remove all characters. Show only the magic effect itself.`
- **글자가 들어가면**: `Same image, but remove all text and letters.`
- **도트가 너무 잘거나 매끈하면**: `Make the pixels much larger and chunkier, like a true 64x64 icon scaled up.`
- **몇 칸만 마음에 안 들면**: `Keep everything else the same and redraw only icon 3.`
