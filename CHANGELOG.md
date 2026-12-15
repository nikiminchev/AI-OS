# Changelog / История

## 0.3.4 — 2026-12-16

- `prototype/aios-hw-check.sh`: AVX verdict corrected from FAIL to WARN. Older Ollama builds crash on non-AVX CPUs (illegal instruction), but current builds have been verified working on a non-AVX CPU (Intel Pentium N3540, empirical test 2026-12-15: a small model loaded and answered). The check now advises an empirical small-model test, with a CPU-only llama.cpp build as fallback; the empirical result supersedes the documented claim. / Присъдата за AVX е коригирана от FAIL на WARN. По-стари версии на Ollama се сриват на CPU без AVX (illegal instruction), но текущи версии са проверени работещи на CPU без AVX (Intel Pentium N3540, емпиричен тест на 15.12.2026: малък модел се зареди и отговори). Проверката сега препоръчва емпиричен тест с малък модел, с CPU-only llama.cpp като алтернатива; емпиричният резултат надделява над документирания.
- `prototype/README.md`: title updated to v0.3.4; hardware pre-check section reflects the corrected AVX verdict. / `prototype/README.md`: заглавието е обновено на v0.3.4; секцията за хардуерна проверка отразява коригираната присъда за AVX.

## 0.3.3 — 2026-12-16

- `prototype/aios-hw-check.sh` added: fail-closed hardware pre-check before install or local-model setup — CPU (incl. AVX), available RAM versus the model size, free disk space, GPU accelerability, Ollama status, prototype dependencies; explicit OK/WARN/FAIL verdicts, non-zero exit on any failure. / Добавен `prototype/aios-hw-check.sh`: fail-closed хардуерна предварителна проверка преди инсталация или локален модел — CPU (вкл. AVX), налична RAM спрямо размера на модела, свободно дисково пространство, GPU, статус на Ollama, зависимости на прототипа; изрични присъди OK/WARN/FAIL, ненулев код при неуспех.
- `prototype/README.md`: `aios-hw-check` entry in Components and a new "Hardware pre-check (optional)" section. / `prototype/README.md`: запис за `aios-hw-check` в Components и нова секция „Hardware pre-check (optional)“.

## 0.3.2 — 2026-12-15

- `prototype/install.sh`: fail-closed installer for the prototype — checks for bash, jq and sha256sum, refuses to run without the seven `aios-*` scripts, creates the chain/blobs/logs layout, makes scripts executable and verifies the chain afterwards (or notes a fresh install). One command instead of manual copy+chmod. / `prototype/install.sh`: fail-closed инсталатор на прототипа — проверява bash, jq и sha256sum, отказва да тръгне без седемте `aios-*` скрипта, създава структурата chain/blobs/logs, прави скриптовете изпълними и верифицира веригата след това. Една команда вместо ръчно копиране.
- `prototype/README.md`: optional "local Mistral model as origin" section — an open-weight Mistral model via Ollama can produce `aios-dialog` answers fully offline (declared origin, e.g. `mistral:7b (local, ollama)`); noted that hosted models run only through the Mistral API, and a local model is the cleanest personal (type b) environment. / Секция в `prototype/README.md`: опционален „локален модел Mistral като origin“ — отворен модел през Ollama може да генерира отговори за `aios-dialog` изцяло офлайн с деклариран origin; отбелязано, че хостваните модели работят само през API, а локалният модел е най-чистата лична (тип b) среда.

## 0.3.1 — 2026-12-15

- `aios-get` fix: removed `--batch` from the GPG decrypt invocation. `--batch` suppresses passphrase prompts entirely, so encrypted (type b) blobs could not be decrypted with a passphrase-protected key when the passphrase was not already cached by gpg-agent. Decryption now stops and asks for the passphrase when needed, which is the correct fail-closed behavior. / Фикс в `aios-get`: премахнат `--batch` от извикването за GPG дешифроване. `--batch` подтиска изцяло запитването за парола, така че шифровани (тип b) blob-ове не можеха да се дешифроват с ключ, защитен с парола, когато паролата не е вече кеширана от gpg-agent. Дешифроването сега спира и пита за парола при нужда — коректно fail
-closed поведение.
- First multi-operator deployment: the prototype now runs with a second operator account on the same machine, with an independent keychain and per-user GPG key; the whole chain was re-verified intact by the second operator. Generic multi-operator setup notes added to `prototype/README.md` (environment, keychain and pinentry considerations — no personal data). / Първо внедряване с няколко оператори: прототипът работи с втори операционен профил на същата машина, с независим ключерин и GPG ключ за потребителя; цялата верига е препроверена от втория оператор. Добавени са общи бележки за настройка с няколко оператори в `prototype/README.md` (среда, ключерин и pinentry — без лични данни).

## 0.3.0 — 2026-12-15

- First executable component: the versioned chain prototype with typed gates (`prototype/`). / Първи изпълним компонент: прототип на версионната верига с типизирани портове (`prototype/`).
- `aios-record`: typed entry gate (a public, b personal, c ambiguous = denied, fail-closed); hash-chained artifacts (prev_hash + sha256 of canonical JSON); inline content for small clean UTF-8 text; blob storage (SHA-256-referenced) for large or binary content; GPG encryption of personal (type b) blobs when a key is available; corrupt-state guard. / `aios-record`: типизиран входен порт (a публичен, b личен, c неясен = отказан, fail-closed); хеш-верижни артефакти; inline съдържание за малък чист текст; blob съхранение за големи или двоични файлове; GPG шифроване на лични blob-ове; защита срещу повредено състояние.
- `aios-verify`: whole-chain recomputation and tamper detection (seq order, prev_hash, content hash, head). / `aios-verify`: преизчисление на цялата верига и откриване на подмяна.
- `aios-export`: egress gate — type a free pass; type b only with an explicitly declared existing destination; nonexistent destination always refused; every export logged in a permit log. / `aios-export`: изходен порт — тип a свободно; тип b само с изрично декларирана същест
вуваща дестинация; всеки износ се записва в лог с разрешения.
- `aios-get`: artifact retrieval; blobs decrypted and SHA-256-verified against the artifact reference. / `aios-get`: извличане на артефакт; blob-овете се дешифроват и проверяват по SHA-256.
- `aios-list`: readable chain overview with filters. / `aios-list`: четим преглед на веригата с филтри.
- `aios-dialog`: conversational artifacts (human turn + AI answer + model identity), per the conversational-history concept. / `aios-dialog`: разговорни артефакти (човешки реплика + отговор на ИИ + идентичност на модела).
- `aios-thunar-record`: XFCE/Thunar desktop integration with a type-selection dialog; personal (b) is the default, public (a) is a deliberate opt-in. / `aios-thunar-record`: интеграция с XFCE/Thunar с диалог за избор на тип; по подразбиране е личният (b).
- Verified on Fedora + XFCE by the author. / Проверено на Fedora + XFCE от автора.
- Copyright dedicated to the European Union (© EU 2026) per the author's declaration of 2026-11-08; code under AGPL-3.0-only, documentation under CC BY-SA 4.0. / Авторските права са посветени на Европейския съюз (© ЕС 2026) съгласно декларацията на автора от 08.11.2026.

## 0.2.0 — 2026-12-12

- Removed personal identification information from AUTHORS.md for privacy. / Премахнати лични идентификационни данни от AUTHORS.md с цел поверителност.

- Extended versioned filesystem architecture. / Разширена архитектура на версионната файлова система.
- Separated evaluation, modification and presentation histories and ordering. / Разграничени оценяване, изменения и ред на представяне.
- Added persistent resource identity and versioned evaluation policies. / Добавени постоянна идентичност на ресурсите и версионни политики за оценяване.
- Added verified archival deletion. / Добавено изтриване чрез проверено архивиране.
- Added independence from operating-system multitasking. / Добавена независимост от многозадачността на ОС.
- Added general compliance criterion. / Добавен общ 
критерий за съответствие.
- Preserved licensing and ethical governance requirements. / Запазени лицензионните и етичните изисквания.
- Distinguished the previous Zenodo publication from the current GitHub version. / Разграничена предходната публикация в Zenodo от текущата версия в GitHub.
- No implementation or completed validation. / Без реализация или завършено валидиране.

## 0.1.0 — 2026-12-11

- Initial documentation release candidate. / Начален кандидат за документална публикация.
- Recorded the versioned filesystem direction. / Записано направление за версионна файлова система.
- Recorded approved licensing and ethical governance requirements. / Записани одобрените лицензионни и етични изисквания.
- Distinguished official implementations from independent forks. / Разграничени официални реализации и независими производни версии.
- No code, completed compliance tests or certification. / Без код, завършени тестове за съответствие или сертификация.

- Added a standalone bilingual filesystem specification before publication; version unchanged. / Добавена самостоятелна двуезична спецификация на файловата система преди публикуване; номерът е непроменен.

- Added author attribution and citation metadata before publication; version unchanged. / Добавени авторство и метаданни за цитиране преди публикуване; номерът е непроменен.

- Updated author's full name and added author-supplied BGid to AUTHORS.md. / Обновено пълното име на автора и добавен предоставеният от него BGid в AUTHORS.md.
