# LAN LLM server on a phone or tablet (Termux)

How to run an Android phone or tablet as the home LAN llama.cpp server that other
devices (laptop, desktop) chat with through `llm-menu` option 2. Field-tested
2026-12-17: Fedora laptop and Fedora desktop as clients, Android phone
(Qwen2.5-3B Q4_K_M) as server.

## Setup (Termux)

```bash
pkg install llama-cpp            # provides llama-server
# GGUF models go in ~/models/ (see llm-start)
termux-wake-lock                 # mandatory, see lessons below
nohup ~/llm-start > ~/llm-server.log 2>&1 &
curl -s http://127.0.0.1:8080/health   # {"status":"ok"} when ready
```

Optional remote access from the laptop:

```bash
pkg install openssh
sshd                            # listens on port 8022
# from the laptop: ssh -p 8022 <phone-ip>
```

## Lessons from the first cross-device session (2026-12-17)

- **termux-wake-lock is mandatory** before serving. Without it Android suspends
  Termux and the server stops answering.
- **Closing the Termux app kills everything.** Swiping Termux from the
  recent-apps list ends the whole process group: sshd, llama-server, even
  nohup-started children. `nohup` protects from SIGHUP only, not from the death
  of the parent Termux process group. The earlier "the server died by itself"
  incident was exactly this: manual app closure, not Android doze. Keep Termux
  open (backgrounded is fine) while it serves the LAN.
- **Set static DHCP reservations in the router** for the home devices; the
  router may otherwise swap addresses between the phone, tablet and desktops,
  and remembered hosts stop working.
- **Battery:** Android Settings, Battery, Termux, Unrestricted, for reliable
  serving.
- **Expect tens of seconds to first token** from a 3B model on a phone SoC;
  that is the hardware, not a bug.

Copyright: same terms as the repository (documentation CC BY-SA 4.0, © EU 2026).
