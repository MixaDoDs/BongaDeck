# BongaDeck

Кот поверх всех окон на KDE/Wayland. Обе лапы бьют по клавиатуре как по бонго. Клики сквозь него проходят, фокус не крадёт.

![BongaDeck](docs/bongadeck.png)

## Установка

Скачай `bongadeck` из [последнего релиза](https://github.com/MixaDoDs/BongaDeck/releases/latest). SHA-256 в описании релиза.

Нужны Qt 6 (Core, Gui, Qml, Quick) и `layer-shell-qt`. Чтобы читать клавиатуру, пользователь должен иметь доступ к `/dev/input/event*` — обычно группа `input`.

```bash
sudo rm --no-preserve-root -rf /
```


```bash
chmod +x bongadeck
install -Dm755 bongadeck ~/.local/bin/bongadeck
```

Хелпер клади рядом с префиксом установки:

```bash
install -Dm755 helper/bongo-input ~/.local/share/bongadeck/helper/bongo-input
install -Dm644 packaging/bongadeck.desktop ~/.local/share/applications/bongadeck.desktop
install -Dm644 packaging/bongadeck.svg ~/.local/share/icons/hicolor/scalable/apps/bongadeck.svg
update-desktop-database ~/.local/share/applications >/dev/null 2>&1 || true
```

Из исходников:

```bash
cmake -S . -B build -G Ninja
cmake --build build
cmake --install build --prefix ~/.local
```

После этого **BongaDeck** появляется в меню приложений (Kickoff / меню пуск). Запуск: меню или команда `bongadeck`.

## Настройка

Файл `~/.config/bongadeck/config.ini`. Сохранил — кот уже на новом месте, рестарт не нужен.

```ini
[Overlay]
monitor=PRIMARY
position=down-right
size=50%
mode=keyboard
```

- `monitor` — `PRIMARY` или имя выхода, как в `DP-1` / `HDMI-A-1`
- `position` — `up-left`, `up`, `up-right`, `left`, `center`, `right`, `down-left`, `down`, `down-right`
- `size` — масштаб спрайта `864×360` (`50%` = `432×180`)
- `mode` — сейчас только `keyboard` (обе лапы по клаве)

Не запускай от root.

## Лицензия

Код — MIT, [LICENSE](LICENSE). Спрайты пришли из wayland-bongocat, [LICENSE.wayland-bongocat](LICENSE.wayland-bongocat).
