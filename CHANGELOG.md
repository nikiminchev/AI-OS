# Changelog / История

## 0.3.10 — 2026-12-17

- `prototype/llm-menu`: three fixes from the first true cross-device session (Fedora laptop and Fedora desktop as LAN clients → Android phone as llama.cpp server, 2026-12-17): (1) a locally started llama-server now writes its output to ~/llm-server.log (override with LLM_SERVER_LOG) instead of printing timing lines into the chat terminal; (2) the model number is validated as a whole number within range before the model list is indexed, so empty, non-numeric, zero or out-of-range input no longer indexes the bash array wrongly (empty/negative-index bug); (3) the "Stop it first?" prompt in the already-running-server path had a broken line join and now reads correctly. New document `prototype/LLM-SERVER.md`: operational lessons for running a phone or tablet as the LAN LLM server — termux-wake-lock before serving; closing the Termux app kills the whole process group including nohup'd servers and sshd (the earlier "server died" incident was manual app closure, not Android doze; nohup protects from SIGHUP only); static DHCP reservations in the router keep the addresses of the home devices stable. `llm-start` is unchanged. No chain or gate changes. / `prototype/llm-menu`: три фикса от първата истинска крос-устройствена сесия (Fedora лаптоп и Fedora десктоп като LAN клиенти → Android телефон като llama.cpp сървър, 17.12.2026): (1) локално стартираният llama-server вече пише изхода си в ~/llm-server.log (през LLM_SERVER_LOG) вместо да залива чат-терминала с timing редове; (2) номерът на модела се валидира като цяло число в обхвата, преди списъкът да се индексира, така че празен, нечислов, нулев или извън обхват вход вече не индексира bash масива грешно (бъг с празен/отрицателен индекс); (3) прозъцът „Stop it first?“ в клоната „вече работещ сървър“ имаше пренаписан ред и сега се чете коректно. Нов документ `prototype/LLM-SERVER.md`: оперативни уроци за телефон или таблет като LAN LLM сървър — termux-wake-lock преди пускане; затварянето на приложението Termux убива цялата процес-група, вкл. nohup-нати сървъри и sshd (по-раншният инцидент „сървърът умря“ бе ръчно затваряне на приложението, не Android doze; nohup предпазва само от SIGHUP); статични DHCP резервации в рутера държат адресите на домашните устройства стабилни. `llm-start` е без промяна. Без промени по веригата или портите.

## 0.3.9 — 2026-12-17

- `prototype/llm-menu`: restored the full option set of the original laptop menu, portable across devices: (1) start a local model, (2) chat with another device on the LAN (OpenAI-compatible endpoint, host remembered in ~/.llm-remote), (3) open Le Chat in a browser (xdg-open on Linux, termux-open-url in Termux; browser method remembered in ~/.llm-browser). Robustness fixes from the tablet field test: menu exit now stops any llama-server on this machine (pkill, not just its own child PID, so no orphan holds the terminal); before starting a server the menu checks whether the port is already answering /health and offers to use the running server instead of failing to bind; empty/invalid menu choice prints "Invalid choice" instead of silently redrawing. `llm-start` is unchanged. No chain or gate changes. / `prototype/llm-menu`: възстановен пълният набор от опции на оригиналното лаптоп меню, преносим между устройства: (1) пускане на локален модел, (2) чат с друго устройство в мрежата (OpenAI-съвместима точка, адресът се помни в ~/.llm-remote), (3) отваряне на Le Chat в браузър (xdg-open на Linux, termux-open-url в Termux; начинът се помни в ~/.llm-browser). О Proposed fixes от полевия тест на таблета: изходът от менюто спира всеки llama-server на машината (pkill, не само собствения PID, за да не остава сирак, държащ терминала); преди старт менюто проверява дали портът вече отговаря на /health и предлага да се ползва работещият сървър вместо bind грешка; празен/невалиден избор печатва "Invalid choice" вместо мълчаливо прерисуване. `llm-start` е без промяна. Без промени по веригата или портите.

## 0.3.8 — 2026-12-17

- `prototype/llm-menu`: conversation history is now persistent — messages (user and assistant turns) are saved to $LLM_HISTORY (default ~/.llm-history.json, jq-managed) after every turn, and at chat start the menu offers to continue the previous conversation or start fresh. A menu exit therefore no longer loses th
e chat. `llm-start` is unchanged. No chain or gate changes. / `prototype/llm-menu`: историята на разговора вече е постоянна — съобщенията (реплики на потребителя и асистента) се записват в $LLM_HISTORY (по подразбиране ~/.llm-history.json, управлявано с jq) след всеки ход, а в началото на чата менюто предлага продължаване на предишния разговор или чисто начало. Изход от менюто вече не губи чата. `llm-start` е без промяна. Без промени по веригата или портите.

## 0.3.7 — 2026-12-17

- `prototype/llm-start`: new optional companion tool — a direct one-command starter for the local llama.cpp server used by the `llm-menu` deployments (Fedora laptop, Android phone and tablet via Termux). Takes the model as a parameter (default Qwen2.5-3B Q4_K_M, substring matching, `-l` list, `--help`/`--usage`), passes any extra arguments to `llama-server`, and binds 0.0.0.0:8080 for terminal or cross-device chat. Environment overrides via MODELS_DIR, LLM_DEFAULT, LLM_PORT. No chain or gate changes — the existing seven `aios-*` scripts are untouched. / `prototype/llm-start`: нов незадължителен спътник — директен стартер с една команда за локалния llama.cpp сървър, ползван от `llm-menu` внедряванията (Fedora лаптоп, Android телефон и таблет през Termux). Приема модела като параметър (по подразбиране Qwen2.5-3B Q4_K_M, търсене по подстринг, `-l` списък, `--help`/`--usage`), подава допълнителните аргументи на `llama-server` и слуша на 0.0.0.0:8080 за терминален или междустствен чат. Променливи на средата: MODELS_DIR, LLM_DEFAULT, LLM_PORT. Без промени по веригата или портите — седемте `aios-*` скрипта са незасегнати.

## 0.3.6 — 2026-12-16

- `aios-record`: personal (type b) content is now ALWAYS stored as a blob, never inline. Empirical finding from the fourth/fifth deployment test (Android 14 tablet, Termux + proot Fedora, 2026-12-16): short type b texts (≤64 KB clean UTF-8) were previously stored inline as plaintext in the artifact JSON, so GPG encryption — which applies to blobs — never
 reached them. A personal record under the inline threshold therefore left the typed gate unencrypted. Fix: type b is forced to blob storage, so it is GPG-encrypted whenever a key is available (with the existing loud warning when no key exists). Type a is unchanged. Existing chains are unaffected; only future records change storage mode. `aios-get`, `aios-list` and `aios-export` already handle blobs regardless of size, so no other script
 changes. / `aios-record`: личното (тип b) съдържание вече винаги се съхранява като blob, никога inline. Емпирична констатация от теста на четвъртото/петото внедряване (таблет с Android 14, Termux + proot Fedora, 16.12.2026): кратки тип b текстове (≤64 KB чист UTF-8) досега се записваха inline като plaintext в JSON-а на артефакта, така че GPG шифроването — което важи за blob-ове — никога не ги достигаше. Личен запис под прага за inline излизаше от типизирания порт нешифрован. Поправка: тип b се пренасочва принудително към blob съхранение и така се шифрова с GPG винаги когато има ключ (съществуващото гласно предупреждение при липса на ключ остава). Тип a е без промяна. Съществуващите вериги не са засегнати; само бъдещи записи променят режима на съхранение. `aios-get`, `aios-list` и `aios-export` вече обработват blob-ове независимо от размера, затова никой друг скрипт не се променя.

## 0.3.5 — 2026-12-16

- `aios-export` — type b blob export decryption policy decided and implemented: exports are now self-contained (artifact JSON + referenced blob); by default blobs leave as stored — an encrypted type b blob leaves as ciphertext (.gpg), neve
r decrypted at the gate. New explicit `--decrypt` opt-in: type b only, refused without an interactive terminal (never scriptable), asks for the passphrase (no `--batch`, mirroring aios-get), verifies the decrypted content against the artifact's SHA-256 reference, and logs a separate DECRYPT line in `export-permits.log` so the audit history shows the artifact left readable. Missing blobs warn and e
xport the JSON without the blob; a type mismatch removes the plaintext and fails the export. / Решена и реализирана политиката за дешифроване на тип b blob-ове при износ: износът вече е самодостатъчен (JSON на артефакта + соченият blob); по подразбиране blob-овете излизат както са съхранени — шифрован тип b blob излиза като ciphertext (.gpg), никога не се дешифрова на портата. Ново изрично `--decrypt`: само за тип b, отказва без интеракти
вен терминал (никога скриптируемо), пита за парола (без `--batch`, като aios-get), проверява дешифрованото съдържание срещу SHA-256 референцията на артефакта и записва отделен DECRYPT ред в `export-permits.log`, така че одитната история показва, че артефактът е излязъл четим. Липсващ blob дава предупреждение и изнася JSON без blob; несъответствие на типа изтрива plaintext-а и проваля износа.

## 0.3.2 — 2026-12-15

- `prototype/install.sh`: fail-closed installer for the prototype — checks for bash, jq and sha256sum, refuses to run without the seven `aios-*` scripts, creates the chain/blobs/logs layout, makes scripts executable and verifies the chain afterwards (or notes a fresh install). One command instead of manual copy+chmod. / `prototype/install.sh`: fail-closed инсталатор на прототипа — проверява bash, jq и sha256sum, отказва да тръгне без седемте `aios-*` скрипта, създава структурата chain/blobs/logs, прави скриптовете изпълними и верифицира веригата след това. Една команда вместо ръчно копиране.
- `prototype/README.md`: optional "local Mistral model as origin" section — an open-weight Mistral model via Ollama can produce `aios-dialog
` answers fully offline (declared origin, e.g. `mistral:7b (local, ollama)`); noted that hosted models run only through the Mistral API, and a local model is the cleanest personal (type b) environment. / Секция в `prototype/README.md`: опционален „локален модел Mistral като origin“ — отворен модел през Ollama може да генерира отговори за `aios-dialog` изцяло офлайн с деклариран origin; отбелязан
о, че хостваните модели работят само през API, а локалният модел е най-чистата лична (тип b) среда.

## 0.3.1 — 2026-12-15

- `aios-get` fix: removed `--batch` from the GPG decrypt invocation. `--batch` suppresses passphrase prompts entirely, so encrypted (type b) blobs could not be decrypted with a passphrase-protected key when the passphrase was not already cached by gpg-agent. Decryption now stops and asks for the passphrase when needed
, which is the correct fail-closed behavior. / Фикс в `aios-get`: премахнат `--batch` от извикването за GPG дешифроване. `--batch` подтиска изцяло запитването за парола, така че шифровани (тип b) blob-ове не можеха да се дешифроват с ключ, защитен с парола, когато паролата не е вече кеширана от gpg-agent. Дешифроването сега спира и пита за парола при нужда — коректно fail-closed поведение.
- First multi-operator deployment: the prototype now runs with a second operator account on the same machine, with an independent keychain and per-user GPG key; the whole chain was re-verified intact by the second operator. Generic multi-operator setup notes added to `prototype/README.md` (environment, keychain and pinentry considerations — no personal data). / Първо внедряване с няколко оператори: прототипът работи с втори операционен профил на същата машина, с независим ключерин и GPG ключ за потребителя; цялата верига е препроверена от втория оператор. Добавени са общи бележки за настройка с няколко оператора в `prototype/README.md` (среда, ключерин и pinentry — без лични данни).

## 0.3.0 — 2026-12-15

- First executable component: the versioned chain 
prototype with typed gates (`prototype/`). / Първи изпълним компонент: прототип на версионната верига с типизирани портове (`prototype/`).
- `aios-record`: typed entry gate (a public, b personal, c ambiguous = denied, fail-closed); hash-chained artifacts (prev_hash + sha256 of canonical JSON); inline content for small clean UTF-8 text; blob storage (SHA-256-referenced) for large or binary cont
ent; GPG encryption of personal (type b) blobs when a key is available; corrupt-state guard. / `aios-record`: типизиран входен порт (a публичен, b личен, c неясен = отказан, fail-closed); хеш-верижни артефакти; inline съдържание за малък чист текст; blob съхранение за големи или двоични файлове; GPG шифроване на лични blob-ове; защита срещу повредено състояние.
- `aios-verify`: whole-chain recomputation and tamper detection (seq order, prev
_hash, content hash, head). / `aios-verify`: преизчисление на цялата верига и откриване на подмяна.
- `aios-export`: egress gate — type a free pass; type b only with an explicitly declared existing destination; nonexistent destination always refused; every export logged in a permit log. / `aios-export`: изходен порт — тип a свободно; тип b само с изрично декларирана съществуваща дестинация; всеки износ се записва в лог с разрешения.
- `aios-get`: artifact retrieval; blobs decrypted and SHA-256-verified against the artifact reference. / `aios-get`: извличане на артефакт; blob-овете се дешифроват и проверяват по SHA-256.
- `aios-list`: readable chain overview with filters. / `aios-list`: четим преглед на веригата с филтри.
- `aios-dialog`: conversational artifacts (human turn + AI answer + model identity), per the conversational-history concept. / `aios-dialog`: разговорни артефакти (човешки реплика + отговор на ИИ + идентичност на модела).
- `aios-thunar-record`: XFCE/Thunar desktop integration with a type-selection dialog; personal (b) is the default, public (a) is a deliberate opt-in. / `aios-thunar-record`: интеграция с XFCE/Thunar с диалог
 за избор на тип; по подразбиране е личният (b).
- Verified on Fedora + XFCE by the author. / Проверено на Fedora + XFCE от автора.
- Copyright dedicated to the European Union (© EU 2026) per the author's declaration of 2026-11-08; code under AGPL-3.0-only, documentation under CC BY-SA 4.0. / Авторските права са посветени на Европейския съюз (© ЕС 2026) съгласно декларацията на автора от 08.
11.2026.

## 0.2.0 — 2026-12-12

- Removed personal identification information from AUTHORS.md for privacy. / Премахнати лични идентификационни данни от AUTHORS.md с цел поверителност.

- Extended versioned filesystem architecture. / Разширена архитектура на версионната файлова система.
- Separated evaluation, modification and presentation histories and ordering. / Разграничени оценяване, изменения и ред на представяне.
- Added persistent re
source identity and versioned evaluation policies. / Добавени постоянна идентичност на ресурсите и версионни политики за оценяване.
- Added verified archival deletion. / Добавено изтриване чрез проверено архивиране.
- Added independence from operating-system multitasking. / Добавена независимост от многозадачността на ОС.
- Added general compliance criterion. / Добавен общ критерий за съответствие.
- Preserved licensing and ethical governance requirements. / Запазени лицензионните и етичните изисквания.
- Distinguished the previous Zenodo publication from the current GitHub version. / Разграничена предходната публикация в Zenodo от текущата версия в GitHub.
- No implementation or completed validation. / Без реализация или завършено валидиране.

## 0.1.0 — 2026-12-11

- Initial documentation release candidate. / Начален кандидат за документална публикация.
- Recorded the versioned filesystem direction. / Записано направление за версионна файлова система.
- Recorded approved licensing and ethical governance requirements. / Записани одобрените лицензионни и етични изисквания.
- Distinguished official implementations from independent forks. / Разг
раничени официални реализации и независими производни версии.
- No code, completed compliance tests or certification. / Без код, завършени тестове за съответствие или сертификация.

- Added a standalone bilingual filesystem specification before publication; version unchanged. / Добавена самостоятелна двуезична спецификация на файловата система преди публикуване; номерът е непроменен.

- Ad
ded author attribution and citation metadata before publication; version unchanged. / Добавено авторство и метаданни за цитиране преди публикуване; номерът е непроменен.

- Updated author's full name and added author-supplied BGid to AUTHORS.md. / Обновено пълното име на автора и добавен предоставеният от него BGid в AUTHORS.md.
