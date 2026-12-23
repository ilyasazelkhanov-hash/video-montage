Видеостудия Video Montage. Автор: @elazart (https://www.instagram.com/elazart/). Обновления: Telegram @OGCRE8R (https://t.me/OGCRE8R).

# Сторонние компоненты

- @modelcontextprotocol/sdk — MIT License, Anthropic and contributors.
- zod — MIT License, Colin McDonnell.
- Шрифты в папке fonts (Montserrat, Inter, Caveat, Manrope, Roboto, JetBrains Mono, Noto Serif) — SIL Open Font License 1.1, ни одно семейство не объявляет зарезервированного имени (Reserved Font Name). Файлы с одним начертанием (Regular, Bold, ExtraBold) получены из вариативных файлов репозитория google/fonts инструментом fontTools (varLib.instancer) без других изменений: субтитры находят в папке только такие файлы. JetBrains Mono версии 2.305 взят из репозитория JetBrains/JetBrainsMono, NotoSerif-BoldItalic.ttf без изменений из notofonts/notofonts.github.io. Вариативные Manrope и JetBrains Mono оставлены для bin/render-creator-reel.py. Строки об авторских правах и текст лицензии: fonts/OFL.txt. Шрифты можно распространять вместе с продуктом, но нельзя продавать отдельно.
- FFmpeg не входит в пакет: покупатель ставит его сам (LGPL/GPL, ffmpeg.org).
- Модели Google Gemini, Veo и OpenAI вызываются через API по ключам покупателя и по их условиям использования.

Код раскладок, рендера, переходов и субтитров написан для этого продукта и не скопирован из сторонних репозиториев.

Документ knowledge/08-pro-motion.md и словари камеры и эффектов в presets/prompts.json написаны своими словами по открытым разборам: обзоры пресетов Higgsfield (aliteq.com, geo.higgsfield.ai), репозиторий osidemedia/higgsfield-ai-prompt-skill (MIT License, Copyright (c) osidemedia), документация Pikaffects (docs.comfy.org), страницы Kling Effects (picsart.com), CapCut и Submagic. Названия сервисов упомянуты только как источники; продукт с ними не связан.


## Идеи и правила из открытых скиллов (с версии 0.4)

Код в src/cutplan.js написан для этого продукта; правила в базе знаний пересказаны своими словами. Источники и лицензии (тексты лицензий в папке licenses):

- Nate Herk, herk-edit-kit — MIT License, Copyright (c) 2026 Nate Herk, и Herk Edit Kit Use Permission. Идеи: резка пауз и оговорок по словам с журналом решений и согласованием (cut-silences, cut-mistakes), правила коротких роликов (short-form-edit), история картинкой и лист кадров для проверки (video-storytelling), окно привязки графики к словам (validate-beat-sync). Бренд-материалы AI Automation Society и примеры роликов из этого репозитория не используются.
- Nate Herk, human-speak — MIT License, Copyright (c) 2026 Nate Herk. Идея: список приёмов ИИ-интонации для чистки сценариев и хуков (раздел «Живой текст» в knowledge/04-scripts-hooks.md). Human-speak сам опирается на No AI Slop Питера Янга (github.com/petergyang/no-ai-slop, MIT License).
- Matt Pocock, skills — MIT License, Copyright (c) 2026 Matt Pocock. Идеи: бриф раундами с вариантом ответа (grilling), тесты до изменений (tdd), шаги с условием завершения в SKILL.md (writing-for-agents).

## Звук (с версии 0.5)

Встроенные звуки (src/sfx.js) синтезируются FFmpeg по формулам, написанным для этого продукта; сэмплов в пакете нет. Пакет не включает код и звуки сторонних проектов, а только советует их в базе знаний:

- earshot, Leon Lin — MIT License (github.com/Leonxlnx/earshot). По README проекта отрендеренные звуки принадлежат тому, кто их отрендерил, и свободны для коммерческого использования без указания автора. Покупатель ставит его сам.
- Real SFX, Clipwing (Alexander Korbanov) — по README скилла: скрипты MIT, звуки uisfx CC0 (github.com/Clipwing/skills). Покупатель ставит его сам. Правила выравнивания звука по громкому моменту и уровни звуков интерфейса в knowledge/10-sound-design.md пересказаны своими словами по его описанию.
- Openverse (api.openverse.org) — открытый поисковик медиа; лицензию каждого звука покупатель проверяет на странице источника.

- **seqwoia / Валерия Антонюк:** «Монтаж-коллаж», выбранные скрипты и оригинальный звук. [Атрибуция и границы поставки](vendor/seqwoia-collage/NOTICE.md).

## Киностудия (с версии 0.9)

Код в film/, src/film.js, src/filmsound.js, src/filmcheck.js, src/matte.js и src/prompter.js написан для этого продукта. Музыка и звуки вычисляются формулами, сэмплов нет.

- Шрифты в film/fonts (Sofia Sans Extra Condensed, Unbounded, Onest, Playfair Display, Marck Script, Pacifico, Caveat, JetBrains Mono) — SIL Open Font License 1.1, тексты лицензий лежат рядом.
- HyperFrames — Apache License 2.0, HeyGen. В пакет не входит, ставится командой film_setup.
- MODNet (ZHKKKe/MODNet, веса Xenova/modnet) — Apache License 2.0. В пакет не входит, загружается командой film_setup с проверкой контрольной суммы.
- onnxruntime-node — MIT License, Microsoft. В пакет не входит, ставится командой film_setup.
- Higgsfield — сторонний платный сервис. Структура промта и названия полей описаны по открытой документации своими словами; клипы создаются по ключу и условиям пользователя.
- transformers.js (@huggingface/transformers) — Apache License 2.0, Hugging Face. В пакет не входит, ставится командой film_setup: распознаёт речь на компьютере человека.
- Модель Whisper (OpenAI), веса для onnx от onnx-community — MIT License у OpenAI, условия весов на странице модели. В пакет не входит, загружается командой film_setup с проверкой контрольной суммы.

## Пульт студии (с версии 0.9)

Страница film/panel.html и её сцены написаны для этого продукта, сторонних библиотек в ней нет.

- Портреты ведущего (film/art) предоставил владелец продукта. Использовать их отдельно от продукта нельзя.
- Короткие показы для подсказок (film/demos) сняты движком этого продукта командой `node desktop/demos.mjs`.
- Metricool — сторонний сервис со своим аккаунтом и условиями. Пульт показывает числа, которые агент получил через официальное подключение Metricool; продукт с сервисом не связан.
- Названия и упрощённые знаки соцсетей обозначают сами сервисы, права на них у владельцев.
