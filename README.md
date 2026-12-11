# HotKeyboard
A simple 
[AutoHotkey script](https://github.com/mattludma/hotkeyboard/raw/master/release/hotkeyboard.zip)
that adds nifty multilingual support to your keyboard using right Alt key (a.k.a. `AltGr`)

## What is it for

- Are you constantly switching between different keyboard layouts?
- Are you fed up with all the typos made when you forget to check which one is active?

HotKeyboard is a script that will add all the missing characters to your
main keyboard layout, so you won't have to bother with switching layouts
ever again. You can access these extra characters by holding `AltGr`
(right Alt) key and then pressing the base key of a character.

**Some examples:**

| Keys combination     | Outcome  | Languages character occurs in |
|----------------------|----------|-------------------------------|
| `AlrGr + a`          | á        | Czech, Slovak , ...           |
| `AlrGr + Shift + a`  | Á        | Czech, Slovak, ...            |
| `AlrGr + e`          | é        | Czech, Slovak, French, ...    |
| `AlrGr + e + e`      | ě        | Czech                         |
| `AlrGr + s`          | š        | Czech, Slovak, ...            |
| `AlrGr + s + s`      | ß        | German                        |
| `AltGr + ?`          | ¿        | Spanish                       |
        
Your base keyboard layout is unaffected by the script. The only ecxeption is
the right Alt key, which will stop acting as an "Alt" key, as it will become
a new modifier key.

This concept is similar to the "International US keyboard" that is present on
Windows operating system but has several advantages over it:

1) **It fully covers multiple latin alphabets**.
   - You can get to different special characters by pressing the base key repeatedly.
   - e.g. `AltGr + n` will give you "ň" (Slovak) but `AltGr + n + n` will give you "ñ" (Spanish)
2) **It's adjustable to your specific needs**.
   - You can easily modify the keyboard based on your language preferences. Just change the
   `hotkeyboard.ahk` file and create your very own version. It's easier then you might think.
3) **It's compatibile with any base keyboard layout**.
   - Your base layout will stay the same, so your colleagues and friends won't have a hard time
   when typing on your computer (and vice versa).

## Usage

1) Download and unzip the
[current version](https://github.com/mattludma/hotkeyboard/raw/master/release/hotkeyboard.zip)
of HotKeyboard
2) Run the stand-alone `hotkeyboard.exe` file.
   - A green icon indicating that the script is running should appear in your system tray.
   - ![tray](./resources/tray.png)
3) If you want to run the HotKeyboard on each startup, run the `enable_exe_on_startup.bat` file.

Alternatively you can install [AutoHotkey](https://www.autohotkey.com/) scripting
lnaguage and then run the `hotkeyboard.ahk` source file. Use this option if you want
to customize the keyboard (`hotkeyboard.ahk` is esentially just a text file that you
can edit according to
[AutoHothey syntax](https://www.autohotkey.com/docs/FAQ.htm#language-syntax)).

I recommend using a standard US keyboard as the base layout, especially if you are
a programmer.

## Supported languages

- Croatian
- Czech
- Danish
- Dutch
- Estonian
- English
- Icelandic
- Italian
- Finnish
- French
- German
- Hungarian
- Norwegian
- Slovak
- Slovene
- Spanish
- Swedish
- Polish
- Portuguese

### Language alternatives

As of now, there are 4 different HotKeyboards you can choose from:

| File name                       | Description              |
|---------------------------------|--------------------------|
| hotkeyboard_sk.ahk              | Slovak characters only.   |
| hotkeyboard_cz.ahk              | Czech characters only.    |
| hotkeyboard_cz+eu.ahk           | **Default**. Characters from all supported languages. Optimised for Czech. |
| hotkeyboard_cz+eu+scripts.ahk   | Same as above but with Capslock key set to execute custom users scripts.   |

The `hotkeyboard.exe` file is a compiled equivalent of a `hotkeyboard_cz+eu.ahk` file.

## Hammerspoon shortcuts (macOS)

The `hammerspoon` folder contains the macOS configuration. With Fn held, these
shortcuts are available:

| Shortcut | Assignment |
|----------|------------|
| ``Fn + ` `` | Lock the screen |
| `Fn + 1` / `Fn + 2` | Delete / Command + Delete |
| `Fn + 3` | Forward Delete |
| `Fn + Delete` / `Fn + Forward Delete` | Forward Delete |
| `Fn + J` / `K` / `L` / `;` | Left / Up / Down / Right |
| `Fn + U` / `I` / `O` / `P` | Home / Delete / Forward Delete / End |
| `Fn + G` / `H` | Return / Escape |
| `Fn + R` / `T` / `W` | Command + R / Command + T / Command + W |
| `Fn + A` / `S` / `Z` / `X` / `C` / `V` / `B` / `Y` | Command + the same key |
| `Fn + Q` | Command + Q |
| `Fn + F` / `D` | Switch to next / previous app |
| `Fn + 4` / `5` | Insert short date (`YYYY-MM-DD`) / long date (`(YYYY-MM-DD, Ddd)`) |
| `Fn + ,` / `.` | Snap window to left / right half; repeat to move it to the adjacent display |
| `Fn + M` | Snap window to full display |
| `Fn + N` | Resize window to 75% of its current width and height, centered |
| `Fn + Esc` | Open the restart confirmation dialog |

The same configuration also provides cycling character input with Option
(Alt). Hold Option and press a key; press that same key again to cycle through
its characters. Hold Shift as well for uppercase characters.

| Option + key | Characters (in cycling order) |
|--------------|-------------------------------|
| `` ` `` | `~` |
| `Tab` | Tab |
| `E` | é, ě, ę, è, ê, ë |
| `R` | ř, ŕ |
| `T` | ť, þ |
| `Y` | ý |
| `U` | ú, ů, ù, û, ü, ű |
| `I` | í, ì, î, ï |
| `O` | ó, ô, ò, ö, ő, õ, ø, œ |
| `[` / `]` | « / » |
| `A` | á, ä, ą, à, â, ã, å, æ |
| `S` | š, ś, ß |
| `D` | ď, đ, ð |
| `L` | ľ, ĺ, ł |
| `;` | „ |
| `'` / `\` | “ / ” |
| `Z` | ž, ż, ź |
| `C` | č, ć, ç |
| `N` | ň, ń, ñ |
| `.` | … |
| `Space` | Non-breaking space |

## License

**Feel free to create new versions** optimised for different language combinations!

- You can check for more info on [github](https://github.com/mattludma/hotkeyboard).
- Scancodes for keyboard keys can be found [here](http://www.seasip.info/Misc/1227T.html).
