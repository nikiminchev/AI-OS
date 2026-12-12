# Architecture / Архитектура

## Recorded direction / Записано направление

A versioned filesystem is an architectural direction of AI OS. It is also referenced from the separate Chat-first UI project. / Версионната файлова система е архитектурно направление на ИИОС. Към него има препратка от отделния проект Chat-first UI (ЮИ).

## Proposed design, not implemented / Предложен дизайн, без реализация

- Version history, attribution of edits, comparison and restoration; access control and privacy. / История на версиите, авторство на редакциите, сравнение и възстановяване; контрол на достъпа и поверителност.
- Modular isolation of AI components, potentially using virtual machines, with controlled communication. / Модулна изолация на ИИ компоненти, потенциално чрез виртуални машини, с контролиран обмен.
- Energy efficiency and auditable security. / Енергийна ефективност и проверима сигурност.

Storage semantics, threat model, interfaces and implementation choices remain open. / Семантиката на съхранението, моделът на заплахите, интерфейсите и реализацията остават отворени.

Detailed proposed requirements and tests / Подробни предложени изисквания и тестове: [FILESYSTEM.md](FILESYSTEM.md).


## Approved architectural principle / Одобрен архитектурен принцип

Independence of user interaction from operating-system multitasking.

Независимост на потребителското взаимодействие от многозадачността на операционната система.

Single-task, multitasking and hybrid interaction modes are equally valid. The user may freely choose and change the mode. Hybrid interaction permits one active user task alongside authorized background tasks.

Еднозадачният, многозадачният и хибридният режим на взаимодействие са равноправни. Потребителят свободно избира и променя режима. Хибридният режим допуска една активна потребителска задача наред с разрешени фонови задачи.

## Project independence / Самостоятелност на проектите

AI-OS, Chat-first UI and AI-first-OS remain independent projects. Architectural interoperability does not imply project identity or mandatory dependence.

ИИОС, ЮИ (Chat-first UI) и AI-first-OS остават самостоятелни проекти. Архитектурната съвместимост не означава идентичност или задължителна зависимост между проектите.
