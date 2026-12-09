# homebrew-tap

## Bregda

```sh
brew install --cask sheathedsharp/tap/bregda
```

安装 [Bregda](https://github.com/SheathedSharp/bregda)（macOS 键盘优先默认浏览器切换器，支持原生液态玻璃浮窗与 Chrome 多 Profile 切换，仅支持 Apple Silicon 与 macOS 15+）。
cask 定义与校验和写在 `Casks/bregda.rb`，升级用 `brew upgrade --cask bregda`。

## Oberth

```sh
brew install sheathedsharp/tap/oberth
```

这安装的是 [option-berth](https://github.com/SheathedSharp/option-berth) 的引擎 CLI
（`oberth` 和 `jev-attention`），不是 macOS 客户端。
formula 指向已发布的压缩包，校验和写在 `Formula/oberth.rb`。
升级用 `brew upgrade oberth`。
