# AI-OS прототип на телефон (Termux, без proot)

Пътевода за пускане на AI-OS прототипа (v0.3.x) директно на Android телефон през Termux.
Прототипът е чист shell код (bash + jq + sha256sum) и не изисква Fedora proot, XFCE или root.

## Защо Termux, а не Play Store

Версията на Termux в Google Play е от 2020 г. (v0.101) и има счупени пакети.
Инсталирайте Termux от **F-Droid** (https://f-droid.org) или от официалните GitHub Releases
(https://github.com/termux/termux-app/releases). Ако Play Store версията вече е на телефона,
премахнете я първо.

## Стъпки

1. Инсталирайте Termux от F-Droid и го стартирайте веднъж.
2. Изключете battery optimization за Termux и задръжте notification-a (wakelock),
   иначе Android убива процеса при заключен екран.
3. Подгответе зависимостите:

   ```bash
   pkg update && pkg install -y git jq gnupg
   ```

4. Клонирайте и инсталирайте прототипа:

   ```bash
   git clone https://github.com/nikiminchev/AI-OS
   cd AI-OS/prototype
   ./install.sh
   ```

5. Тест на веригата:

   ```bash
   ~/aios/aios-record a "Genesis artifact (phone)" "AI-OS on phone" <<<"Chain starts here."
   ~/aios/aios-verify
   ~/aios/aios-list
   ```

## Ограничения и бележки на телефон

- `aios-thunar-record` и zenity диалогът не се отнасят за телефон (няма XFCE/Thunar);
  ползвайте `aios-record` с изричен тип.
- `aios-hw-check` ще даде WARN за AVX (ARM64 CPU) и за Ollama/GPU при липса —
  според v0.3.4 AVX липсата е WARN, не FAIL. Проверките за bash/jq/sha256sum трябва да минат чисто.
- `install.sh` е fail-closed: изисква bash, jq, sha256sum и седемте aios-* скрипта до него.
- GPG криптирането на type b блобове е опционално (`gnupg` е в командата по-горе).
- За по-стари телефонни CPU с малко RAM: прототипът е лек (няма модели в паметта);
  ресурсните изисквания са минимални.

## Свързано

- Спецификация: [../FILESYSTEM.md](../FILESYSTEM.md)
- Общ README на прототипа: [README.md](README.md)
