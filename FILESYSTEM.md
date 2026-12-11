# Versioned filesystem / Версионна файлова система

AI OS / ИИОС — v0.1.0 — 2026-12-11

## Approved direction / Одобрено направление

Versioning by default. The filesystem belongs to AI OS; Chat-first UI references it as a separate architectural component.

Версионност по подразбиране. Файловата система принадлежи към ИИОС; ЮИ (Chat-first UI) препраща към нея като отделен архитектурен компонент.

## Proposed requirements / Предложени изисквания

The following detail expands the approved direction; it is not an implemented or tested specification. / Следващите подробности развиват одобреното направление; те не са реализирана или тествана спецификация.

| English | Български |
|---|---|
| Maintain file revision history by default. | Поддържане на история на версиите по подразбиране. |
| Attribute changes to the responsible human, AI or system, with time and change details; distinguish initiator from executor where possible. | Проследимост кой, кога и какво е редактирал — човек, ИИ или система; разграничаване на инициатор и изпълнител, когато е възможно. |
| Allow authorized users to inspect, compare and restore previous revisions. | Достъп, сравнение и възстановяване на предишни версии от упълномощени потребители. |
| Control reading, editing, sharing and third-party access separately. | Отделен контрол върху четене, редактиране, споделяне и достъп на трети лица. |
| Provide access to and export of the user's own data, subject to legitimate rights of others. | Достъп и експорт на собствените данни при зачитане на законните права на други лица. |
| Protect revision history against unauthorized modification and detect tampering. | Защита на историята от неразрешени изменения и откриване на манипулации. |
| Define retention and authorized permanent deletion, including revisions, backups and metadata, with disclosed limitations. | Правила за срокове на съхранение и разрешено окончателно изтриване, включително версии, резервни копия и метаданни, с оповестени ограничения. |

## Proposed acceptance tests / Предложени приемателни тестове

1. Edit a file as a human and as an AI; verify attribution and revision history. / Редакция от човек и ИИ; проверка на авторството и историята.
2. Compare revisions and restore one without silently destroying later history. / Сравнение и възстановяване без скрито унищожаване на по-късната история.
3. Deny unauthorized access to both current and historical data. / Отказ на неразрешен достъп до текущи и исторически данни.
4. Export authorized personal data and verify deletion behavior against the published retention policy. / Експорт на разрешени лични данни и проверка на изтриването спрямо публикуваната политика.
5. Attempt unauthorized alteration of audit records and test detection. / Опит за неразрешена промяна на отчетните записи и проверка на откриването.

## Open design questions / Отворени въпроси

Storage backend, revision granularity, identity verification, encryption, concurrency, retention, backup deletion, energy and storage costs, and external data sources remain to be specified. Versioning must not silently override privacy or lawful deletion requirements. External services may not expose complete history; missing provenance must be disclosed.

Предстои избор на механизъм за съхранение, гранулярност на версиите, проверка на самоличността, криптиране, едновременни редакции, срокове за съхранение, изтриване на резервни копия, енергийни и дискови разходи и работа с външни източници. Версионността не трябва скрито да отменя поверителността или законните изисквания за изтриване. Външни услуги може да не предоставят пълна история; липсващият произход трябва да се обозначава.

No implementation or tests have been completed. / Няма завършена реализация или проведени тестове.
