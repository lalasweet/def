# 소서러 디펜스: 몬스터 스프라이트 프롬프트 (Gemini용)

몬스터 그림을 Gemini로 뽑는 프롬프트예요. **시트 2장**이면 전부 나와요.
- 걷는 몬스터: **2프레임**(A = 왼발 앞, B = 오른발 앞). 떠다니는 몬스터는 날개 위/아래, 몸 흔들림 2프레임이에요.
- 보스: 1프레임. 움직임은 코드로 줘요(드래곤만 날개 2프레임).
- 속성마다 색이 바뀌는 **정령**과 **키메라 머리**는 하얀색으로 받아서 코드로 색을 입혀요.

## 사용법
1. 시트마다 코드 블록 하나를 **통째로** 복사해서 Gemini에 붙여 넣으세요.
2. 칸이 4×4로 고르게 나뉘고, 배경이 **납작한 자홍색(마젠타) 한 색**인 결과를 고르세요(배경을 지우기 쉬워요).
3. 시트 M1이 마음에 들면 M2는 **같은 대화창에서 이어서** 요청하세요. 스타일이 맞춰져요.
4. Gemini는 진짜 저해상도로는 잘 못 그려서, 조금 매끈하게 나와도 괜찮아요. `tools\monster-sheet.ps1`이 게임 크기(약 16px)로 줄이면서 색을 몬스터마다 9색으로 줄이고 외곽선을 둘러 거친 16비트 느낌으로 바꿔요(눈·구슬처럼 빛나는 색은 살려 둠).
5. 원본 크기로 저장해서 `art/monsters1.png`, `art/monsters2.png`처럼 넣어 주세요. 자르기와 픽셀 정리(배경 지우기, 프레임 높이 맞추기, 팔레트 통일, 외곽선)는 제가 해요.

### 칸 번호 (4×4)
```
 1  2  3  4
 5  6  7  8
 9 10 11 12
13 14 15 16
```

---

## 시트 M1: 일반 몬스터 8종 × 2프레임
한 줄에 몬스터 두 마리예요(1·2칸 = 첫 몬스터 A·B, 3·4칸 = 둘째 몬스터 A·B).

| 줄 | 1 · 2칸 | 3 · 4칸 |
|---|---|---|
| 1 | 고블린 | 늑대 |
| 2 | 오크 | 박쥐 (날개 위·아래) |
| 3 | 슬라임 (눌림·늘어남) | 해골 병사 |
| 4 | 망령 (떠다님) | 고블린 샤먼 |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 4x4 grid of sixteen equal square cells. Every cell has the same perfectly flat solid magenta background (#FF00FF), with no gradient, no texture, no floor, no cast shadow and no gutters drawn between cells. Each cell holds exactly one small monster, centered, its feet on the same height near the bottom of the cell, filling about 70 percent of the cell.
Style for every sprite: rough low-resolution 16-bit era dark fantasy game sprite, like a tiny 24x24 pixel sprite scaled up with nearest neighbor, so every pixel is a big visible square block. Very low detail: simple chunky shapes, no fine lines, no texture noise, a limited palette of about 8 muted colors per monster with 3 flat shading steps (dark, mid, light) and a few hard dithering checkers, a thick dark outline, muted desaturated colors, small 1-pixel glowing eyes. A strong readable silhouette matters more than detail. Side view in three-quarter angle, every monster faces RIGHT.
This is a walk cycle sheet. Each row holds two monsters, two frames each: cells 1 and 2 are frames A and B of the first monster, cells 3 and 4 are frames A and B of the second monster. The two frames of the same monster must be the exact same character with identical proportions, colors, size, equipment and position; only the legs (or wings, or body squash) change. Frame A: left leg forward, right leg back. Frame B: right leg forward, left leg back.
Do not include any text, letters, numbers, labels, UI, borders or watermarks. Not painterly, not 3D, no smooth gradients.
Row 1, cells 1-2: a small green goblin with big pointed ears, a yellow-eyed grin, a ragged brown leather tunic and a short rusty dagger held forward.
Row 1, cells 3-4: a lean grey wolf with a bushy tail, yellow eyes and bared fangs, trotting.
Row 2, cells 5-6: a bulky green orc with tusks and red eyes, wearing dented iron shoulder plates and chest armor, holding a heavy axe.
Row 2, cells 7-8: a purple cave bat with red eyes and small fangs, flying; frame A wings raised high, frame B wings swept down low. Its body stays at the same height in both frames.
Row 3, cells 9-10: a round teal-green slime with a glossy highlight and two simple dark eyes; frame A squashed wide and low, frame B stretched tall and narrow, its bottom always on the same line.
Row 3, cells 11-12: a skeleton warrior with glowing cyan eye sockets, visible ribs and a notched rusty sword.
Row 4, cells 13-14: a floating hooded wraith in a tattered pale blue cloak, a black void inside the hood with two glowing cyan eyes, clawed hands; frame A and frame B differ only in how the ragged bottom of the cloak sways. It floats slightly above the bottom of the cell.
Row 4, cells 15-16: a goblin shaman in a red tribal robe with a feathered headdress and a bone necklace, holding a wooden staff topped with a glowing green orb.
```

---

## 시트 M2: 정령 · 트롤 · 작은 슬라임 · 보스
| 칸 | 그림 | 칸 | 그림 | 칸 | 그림 | 칸 | 그림 |
|---|---|---|---|---|---|---|---|
| 1 | 정령 A (하얀색) | 2 | 정령 B | 3 | 트롤 A | 4 | 트롤 B |
| 5 | 작은 슬라임 A | 6 | 작은 슬라임 B | 7 | 드래곤 (날개 위) | 8 | 드래곤 (날개 아래) |
| 9 | 고블린 왕 | 10 | 히드라 몸통 | 11 | 히드라 머리 | 12 | 시간의 파수꾼 |
| 13 | 키메라 몸통 | 14 | 키메라 머리 (하얀색) | 15 | 고블린 왕 (두 번째 버전) | 16 | 시간의 파수꾼 (두 번째 버전) |

```
Create one square image (1:1 aspect ratio) at the highest resolution you can. It is a strict 4x4 grid of sixteen equal square cells. Every cell has the same perfectly flat solid magenta background (#FF00FF), with no gradient, no texture, no floor, no cast shadow and no gutters drawn between cells. Each cell holds exactly one sprite, centered, filling about 75 percent of the cell.
Style for every sprite: rough low-resolution 16-bit era dark fantasy game sprite, like a tiny 24x24 pixel sprite (the bosses 40x40) scaled up with nearest neighbor, so every pixel is a big visible square block. Very low detail: simple chunky shapes, no fine lines, no texture noise, a limited palette of about 8 muted colors per creature with 3 flat shading steps (dark, mid, light) and a few hard dithering checkers, a thick dark outline, muted desaturated colors, small glowing eyes. A strong readable silhouette matters more than detail. Side view in three-quarter angle, every creature faces RIGHT, except the dragon and the clock guardian which face the viewer.
When two cells show frames A and B of the same creature, they must be the exact same character with identical proportions, colors, size and position; only the stated part moves.
Do not include any text, letters, numbers, labels, UI, borders or watermarks. Not painterly, not 3D, no smooth gradients.
Cells 1-2: a small floating elemental wisp spirit made of pure white and very light grey flame (no other colors, it will be recolored later), with a brighter core and two small dark eyes; frame A flame tips lean left, frame B flame tips lean right.
Cells 3-4: a huge hunched cave troll with grey-green skin, moss growing on its back, small yellow eyes, lower tusks, a ragged loincloth and a spiked wooden club; frame A left leg forward, frame B right leg forward.
Cells 5-6: a tiny round teal-green slime with a glossy highlight and two dot eyes; frame A squashed wide, frame B stretched tall.
Cells 7-8: a red dragon boss seen from the front, horned head, glowing yellow eyes, pale golden belly scales, a tail curling below, big bat-like wings with visible wing bones; cell 7 wings raised high, cell 8 wings lowered. Same body in both.
Cell 9: a goblin king boss, a fat green goblin with a small golden crown, a red cape, a gold chest plate and a huge cleaver blade.
Cell 10: the body of a swamp hydra boss WITHOUT any heads or necks, a low teal scaly mound with four short legs and a row of orange back spikes.
Cell 11: one single hydra head on a short neck stump, teal scales, a yellow eye, an open jaw with white teeth, facing right.
Cell 12: a clock guardian boss, a floating round golden clock frame with a deep purple starry void inside, glowing hour marks around the rim and a single glowing cyan eye in the center. No clock hands.
Cell 13: the body of a chimera boss WITHOUT heads, a dark purple-grey hulking beast torso with three short neck stumps on top and four clawed legs.
Cell 14: one single chimera beast head on a short neck stump, a snarling lion-like head made of pure white and very light grey only (it will be recolored later), dark eyes and white fangs, facing right.
Cell 15: the same goblin king boss as cell 9, in a slightly different heroic pose.
Cell 16: the same clock guardian boss as cell 12, with a slightly different rim decoration.
```

---

## 잘 안 나올 때 (같은 대화에서 이어서 말하기)
- **칸이 16개가 아니거나 섞이면**: `Redo it as a strict 4x4 grid with sixteen equal square cells, one sprite per cell.`
- **배경이 마젠타 한 색이 아니면**: `Make every cell background perfectly flat solid magenta #FF00FF, with no shadows or gradients.`
- **A·B 프레임이 서로 다른 캐릭터처럼 보이면**: `Make frame B an exact copy of frame A, changing only the legs.`
- **도트가 너무 잘거나 매끈하면**: `Make it much rougher and blockier, like a true 24x24 sprite scaled up, with fewer colors and less detail.`
- **몇 칸만 마음에 안 들면**: `Keep everything else the same and redraw only cells 7 and 8.`
- **왼쪽을 보고 있으면**: 괜찮아요. 제가 코드로 뒤집을 수 있어요.
