# Kanti Tiny for Linux screen readers

A small English voice for Orca that speaks offline, 254 KB. It answers at once and stops at once.

![A window that Orca reads aloud with the Kanti voice](preview.png)

**[Hear it](https://kantiai.com/?utm_source=linux&utm_medium=listing)**: type a sentence and listen in your browser.

It is an output module for Speech Dispatcher, so it works in Orca, `spd-say` and every other program that speaks through it. The voice runs on your computer. There is no account and no network request when it speaks.

## Quick start

1. Download the package for your system from the [latest release](https://github.com/kantiai/kanti-tts-speechd/releases/latest) and install it:

   ```sh
   sudo apt install ./speech-dispatcher-kanti_1.0.1_amd64.deb      # Debian, Ubuntu, Mint
   sudo dnf install ./speech-dispatcher-kanti-1.0.1-1.*.rpm        # Fedora
   ```

2. Hear it: `spd-say -o kanti "Your coffee is ready."`
3. In Orca, open **Preferences > Voice** and choose **kanti** as the speech synthesizer.

To use it in every program, add the line `DefaultModule kanti` to `/etc/speech-dispatcher/speechd.conf` and log in again.

## What it does

- Stops within 8 milliseconds of a key press, because it speaks in small pieces.
- Speaks from half speed to four times normal speed and keeps its natural pitch.
- Names every character and punctuation mark when you read letter by letter.
- Tells Orca where it is in the text, so Say All continues at the right place.
- Plays through PipeWire, PulseAudio or ALSA. Change it in `/etc/speech-dispatcher/modules/kanti.conf`.

English only, one voice.

## Build from source

```sh
git clone https://github.com/kantiai/kanti-tts-speechd
cd kanti-tts-speechd
make test
sudo make install
```

You need a C compiler, `make` and Python 3 for the test. An Arch `PKGBUILD` and a Fedora spec are in [packaging](packaging).

## Tested

[Every change runs with the real Orca and Speech Dispatcher](.github/workflows/test.yml) on Ubuntu 22.04 and 24.04 (x64 and arm64): Orca reads a window, and a recording proves that the speech reaches the sound card. The packages for Arch and Fedora are built and installed too.

Do you use it every day? Tell us what is missing: [open an issue](https://github.com/kantiai/kanti-tts-speechd/issues) or write to desk@kantiai.com.

## Licence

Code and voice are Apache-2.0. The speed control is the [Sonic library](https://github.com/waywardgeek/sonic) by Bill Cox, Apache-2.0. Keep `LICENSE`, `NOTICE` and `CMUDICT-LICENSE` with copies.
