<p align="center">
  <img src="https://raw.githubusercontent.com/uranest/core/main/assets/logo.png" width="110" alt="Ura">
</p>

<h1 align="center">llama</h1>

<p align="center">
  llama.cpp for <a href="https://github.com/uranest/ura">ura</a>.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.0.1-2F74E8" alt="version 0.0.1">
  <img src="https://img.shields.io/badge/links-llama-555" alt="links llama">
</p>

---

llama.cpp bindings for Ura. Load a GGUF file and ask for a completion.

```ura
use "@/core"
use "@/llama"

fn main() i32:
    mind Llama = match Llama::open("model.gguf"):
                 case fail(why):
                     io::err(why.chars())
                     return 1
                 case pending():
                     return 1
                 case ok(got):
                     got

    match mind.ask("Say hello in one short sentence.", 32):
        case fail(why):
            io::err(why.chars())
            return 1
        case pending():
            return 1
        case ok(text):
            io::out(text.chars())
            io::out("\n")

    match mind.close():
        case fail(why):
            io::err(why.chars())
            return 1
        case pending():
            return 1
    return 0
```

A dropped `Llama` closes itself. `close()` is still there when you want the status.

`llama.cpp` passes model, context, and sampler params by value. `native/abi.c` is the C ABI for those three calls. Tokenize, decode, and sample stay in Ura.

## API

| Call | Result |
|---|---|
| `Llama::open(path)` | `Promise<Llama>` |
| `mind.ask(prompt, maxTokens)` | `Promise<String>` |
| `mind.ready()` | `bool` |
| `mind.close()` | `Status` |

## Files

```
_.ura
bindings/_.ura
conn/_.ura
conn/open.ura
conn/ask.ura
native/abi.c
```

## Native library

```
make          # clone and build llama.cpp if needed, then libllamaura, any OS and arch
make check
```

`ura install` installs the Ura package. The C library is installed by `make` in that package folder. If the C library is missing, the package prints the full folder path and the command to copy: `make -C` followed by that path.

Needs `libllama` and the `llamaura` ABI library. `make` writes them into `./native`. Point `URA_LIBC` at that folder.

## Install

```
ura install llama
```

## Used by

This library stays in [uranest](https://github.com/uranest).
