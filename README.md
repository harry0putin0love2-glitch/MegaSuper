<p align="center">
  <img src="images/banner.jpg" alt="MegaSuper: one huge synth, a voice thief and 12 effects. Free." width="100%">
</p>

<p align="center">
  <a href="https://github.com/harry0putin0love2-glitch/MegaSuper/releases/latest"><img src="images/download-windows.png" alt="Download for Windows, free, 1.2 GB" width="340"></a>
  <a href="https://github.com/harry0putin0love2-glitch/MegaSuper/releases/download/v1.6/MegaSuper.for.Mac.zip"><img src="images/download-mac.png" alt="Download for Mac, free, for Logic Pro and more" width="340"></a>
</p>

<p align="center"><b>Windows:</b> on the download page, pick <b>MegaSuper.2.zip</b>. Skip "Source code", there are no plugins in that one.<br><b>Mac:</b> the button starts the download. You also need the Windows ZIP, because the sounds are in it. <a href="#mac">Steps are here</a>.</p>

<p align="center">
  <a href="#windows"><b>Install on Windows</b></a> &nbsp;·&nbsp;
  <a href="#mac"><b>Install on Mac</b></a> &nbsp;·&nbsp;
  <a href="#megasynth"><b>Megasynth</b></a> &nbsp;·&nbsp;
  <a href="#soul-thief"><b>Soul Thief</b></a> &nbsp;·&nbsp;
  <a href="#neon-crypt"><b>Neon Crypt</b></a> &nbsp;·&nbsp;
  <a href="#help"><b>Help</b></a>
</p>

## Free plugins for your music

For FL Studio and other programs that load VST3 on Windows, and for Logic Pro, GarageBand and VST3 programs on Mac. No account, no trial, no network code.

| Plugin | What it is |
|---|---|
| **[Megasynth](#megasynth)** | A big synthesizer: 1289 sounds and 191 instruments, from dark fantasy to synthwave |
| **[Soul Thief](#soul-thief)** | Catch a voice, fix its notes, then play it from your keyboard |
| **[Neon Crypt](#neon-crypt)** | 12 effects for mixing and mastering |

## Megasynth

<img src="images/megasynth.png" alt="Megasynth with the Dark Fantasy section open" width="100%">

- **Real players and real synths.** Recorded instruments sit next to analog, FM, organ and voice engines.
- **Easy to find your way.** Six shelves, sorted into pads, leads, basses, keys, bells and strings, plus search and favourites.
- **Sounds that move.** Draw a pattern in Steps, or hold one note in Flow and hear it melt from one instrument into the next.
- **In time with your song.** The arpeggio and the patterns follow your tempo.

## Soul Thief

<img src="images/soul-thief.png" alt="Soul Thief showing the notes of a sung phrase" width="100%">

- Drop in a recording and see every note.
- Move, cut, straighten or retune the notes.
- Play the voice from your keyboard, or drag it out as audio or MIDI.

## Neon Crypt

<p>
  <img src="images/cathedral.png" alt="Cathedral, the reverb" width="48%">
  <img src="images/wraith.png" alt="Wraith, the echo" width="48%">
</p>

- **For the mix and master:** Sigil (EQ), Clarion (clarity), Hydra (multiband), Covenant (bus compressor), Aegis (limiter), Serpent (de-esser)
- **For colour and space:** Wraith (echo), Cathedral (reverb), Relic (retro colour), Forge (saturator), Moongate (filter), Siren (pitch tuning)

## Install

### Windows

You need 64-bit Windows. Have about 4 GB free while you install. Afterwards you can delete the ZIP and the unzipped folder, and it takes up 1.2 GB.

1. [Download the MegaSuper ZIP](https://github.com/harry0putin0love2-glitch/MegaSuper/releases/latest) and unzip all of it.
2. Close your music program.
3. Double-click **Install everything** and say yes when Windows asks.
4. Open your music program and scan for plugins. In FL Studio: **Options > Manage plugins > Find installed plugins**.

To update, do the same again. Your own saved sounds stay where they are.

### Mac

You need macOS 11 or later, with an Apple chip or an Intel chip. All 14 plugins come as Audio Units (for Logic Pro and GarageBand) and as VST3. Have about 4 GB free while you install.

1. Download [MegaSuper for Mac](https://github.com/harry0putin0love2-glitch/MegaSuper/releases/download/v1.6/MegaSuper.for.Mac.zip) and [the Windows ZIP](https://github.com/harry0putin0love2-glitch/MegaSuper/releases/download/v1.6/MegaSuper.2.zip). The Mac one has the plugins, the Windows one has the sounds. Keep both in **Downloads** and unzip both.
2. Open **Terminal** (press Cmd + Space and type Terminal). Type `bash` and a space.
3. Drag the file **install.sh** from the "MegaSuper for Mac" folder into the Terminal window and press Enter. Wait until it says **Done**.
4. Open Logic Pro. Megasynth and Soul Thief are under **Instrument > AU Instruments > Mega**. The effects are under **Audio FX > Audio Units > Neon Crypt**.

Why Terminal? These plugins are free and have no paid Apple certificate, so macOS would block them. The script copies the files into your own Library folder and lifts that block for these plugins only.

The Mac version is new. It passes Apple's own plugin check, the same one Logic Pro uses, on an Intel Mac with macOS 26. It has not been tried on a Mac with an Apple chip or inside Logic Pro itself yet, so reports are very welcome. If something looks or sounds wrong, please [tell me](https://github.com/harry0putin0love2-glitch/MegaSuper/issues).

## Help

<details>
<summary><b>Windows says it doesn't know the publisher</b></summary>
<br>
That is normal for free plugins without a paid certificate. Only download MegaSuper from this page.
</details>

<details>
<summary><b>Megasynth says that recordings are missing</b></summary>
<br>
Unzip the whole download first and keep the folders together, then run <b>Install everything</b> again.
</details>

<details>
<summary><b>The plugins don't show up in Logic Pro</b></summary>
<br>
Close Logic Pro and open it again. If they are still missing, open <b>Logic Pro > Settings > Plug-in Manager</b>, find Mega and Neon Crypt, and press <b>Reset & Rescan Selection</b>.
</details>

<details>
<summary><b>On Mac it says that sound library files were not found</b></summary>
<br>
The sounds are in the big Windows ZIP. Unzip it in <b>Downloads</b>, then run <b>install.sh</b> again.
</details>

Found a bug, or missing a sound? [Tell me here](https://github.com/harry0putin0love2-glitch/MegaSuper/issues).

## Thank you

Real people played the instruments in here. Press the star in Megasynth to meet them, or read [CREDITS.txt](CREDITS.txt).

It uses recordings by VocalSet / thepok, Jeff Learman, Alexander Holm, Greg Sullivan, MTG-UPF, DrumGizmo, SIMPK Berlin and iternetcone (CC BY), and many more who gave theirs away freely.

<sub>VST is a trademark of Steinberg Media Technologies GmbH.</sub>
