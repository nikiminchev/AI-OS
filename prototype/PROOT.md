# AI-OS прототип в Fedora proot (Termux, на Android)

Алтернативата на [PHONE.md](PHONE.md): когато искате Fedora-подобна среда на Android
устройство — например защото инструментът, който ви трябва, липсва в Termux пакетите,
или защото искате да тествате prototype в среда, близка до десктоп Fedora.
Работи без root (proot не изисква отключен bootloader).

## Кога proot, кога нативен Termux

- Нативен Termux (виж [PHONE.md](PHONE.md)): по-бързо (без proot overhead), по-просто.
- Fedora proot: нужна е dnf среда, скриптовете трябва да се тестват в
  Fedora-идентична среда, или искате отделна верига в отделен "контейнер".

## Инсталация

```bash
# в Termux (хоста):
pkg install proot-distro
proot-distro install fedora
proot-distro login fedora

# отвътре във Fedora:
dnf install -y git jq gnupg pinentry coreutils
git clone https://github.com/nikiminchev/AI-OS
cd AI-OS/prototype
bash install.sh /root/aios
export AIOS_DIR=/root/aios
```

## GPG в headless proot (задължителен фикс)

Командата за генериране на ключ се чупи с "agent_genkey failed: No pinentry" —
headless средата няма GUI pinentry. Фикс:

```bash
dnf install -y pinentry
echo "pinentry-mode loopback" >> ~/.gnupg/gpg.conf
echo "allow-loopback-pinentry" >> ~/.gnupg/gpg-agent.conf
gpgconf --kill gpg-agent
```

## Бележки от жив deployment (таблет, Android 14)

- proot-distro не може да се изпълнява вътре в самия proot: host командите
  се пускат от Termux, а клонирането на хранилището — отвътре във Fedora.
- Пътите не съвпадат: Termux home се вижда през proot под друг път;
  дръжте файловете там, където ги е създала съответната среда.
- aios-record приема аргументи, не интерактивен вход:
  aios-record &lt;a|b|c&gt; &lt;title&gt; &lt;origin&gt; [content-file|-].
- Пълният gate тест (genesis, type b + GPG blob, decrypt, type c DENIED,
  export gate) минава идентично на десктоп Fedora: прототипът е machine-agnostic.
- Termux се замразява при заключен екран: изключете battery optimization
  и/или ползвайте termux-wake-lock за дълги операции.

## Свързано

- Нативен вариант: [PHONE.md](PHONE.md)
- Спецификация: [../FILESYSTEM.md](../FILESYSTEM.md)
- Общ README на прототипа: [README.md](README.md)
