# 素材整理说明

所有图片都是 **1 倍原始像素大小**、透明背景。在 Godot 里请保持 Texture Filter = Nearest，不要缩放图片文件本身。

## 你找到的素材（已整理）

| 文件 | 内容 | 帧 | 处理过什么 |
|---|---|---|---|
| characters/shrimp.png | 虾公公（第 1 关） | 1 帧，31×31 | 原图是 2 倍大，缩回 1 倍 |
| characters/goldfish_red.png | 金鱼（第 2 关） | 1 帧，32×32 | 原图带水和水草背景、有点糊：抠图、整理颜色 |
| characters/turtle_walk.png | 乌龟走路（第 3 关） | 8 帧，每帧 18×16 | 去掉 "walk" "idle" 文字和残留像素 |
| characters/turtle_idle.png | 乌龟待机 | 6 帧，每帧 18×16 | 同上 |
| characters/crab_idle.png | 螃蟹待机 | 4 帧，每帧 32×32 | 按动画拆成四个文件 |
| characters/crab_walk.png | 螃蟹走路 | 4 帧 | |
| characters/crab_hide.png | 螃蟹趴下 / 缩起来 | 4 帧 | |
| characters/crab_attack.png | 螃蟹攻击（举钳、横扫） | 4 帧 | |
| tiles/water.png, water_4variants.png | 清水水面 | 16×16，4 种 | 从 overworld 图块里裁出，缩回 1 倍 |
| tiles/overworld_tileset_1x.png | 草地 / 泥土整张图块 | 16×16 | 缩回 1 倍。可做池塘岸边装饰 |
| tiles/grass_with_flowers.png | 草地和小花 | 16×16 | 裁出 |
| tiles/rock_grey.png, rock_orange.png | 石头 / 岩壁 | 32×32 | 去掉四角的泥土背景 |
| items/exit_arrow.png | 出口箭头 | 27×24 | 从 Rocher 图块里抠出 |
| items/bubble_gem.png | 蓝色气泡（可做回血道具） | 28×26 | 从 Rocher 图块里抠出 |

没用上的：testmap2 / testmapn2.1 是示例地图截图，不是素材；Rocher 的泥土底图和黄色圆球跟水下主题不搭。

## filled_by_claude：我补的（AI 生成）

蝌蚪 4 个阶段和小青蛙、青蛙妈妈、蟾蜍、蝾螈、刺草、菱角、食物、红心、感叹号、荷叶（普通 / 带花 / 会下沉）、急流、洞穴地面、污水、界面面板和按钮、HUD 心形、跳跃阴影、结局插图。

- 荷叶、刺草和青蛙改用了你草地素材里的绿色。
- 洞穴地面和污水是用你的水面图块改色做的，质感一致。
- 写 Credits 时请注明这些是 AI 生成的。主角蝌蚪建议之后换成你自己画的。

## 要注意的地方

1. **大小不一**：乌龟（16 像素）和螃蟹（约 15 像素）比虾公公、金鱼、青蛙（约 32 像素）小一半。可以在 Godot 里把它们的节点 scale 设成 2，但它们的像素会比别的粗一倍。
2. **石头是 32×32**：比 16 像素网格大一倍。TileMap 用 32 像素一格，或者把石头当成大块装饰。
3. **螃蟹的动作**：这套螃蟹的攻击是一只大钳子横扫，没有"两只钳子砸下来"的帧。可以让螃蟹缩在洞口（hide 帧）时安全，举钳攻击（attack 帧）时危险。
4. **授权**：每个你找到的素材都要补上作者、链接和授权，素材清单表里已经标了"待补"。金鱼那张原图带背景，来源要特别确认能不能用。
5. **还缺**：像素字体（去 Google Fonts 下载 Pixelify Sans 或 Silkscreen）和音效（可选）。
