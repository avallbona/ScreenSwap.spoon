# ScreenSwap.spoon

A [Hammerspoon](https://www.hammerspoon.org) Spoon that swaps the windows between two screens with one hotkey. For example, the windows on your laptop screen go to your external screen, and the windows on the external screen go to the laptop screen.

## Install

1. Install Hammerspoon:

   ```sh
   brew install --cask hammerspoon
   ```

2. Start Hammerspoon. In **System Settings > Privacy & Security > Accessibility**, turn on Hammerspoon.

3. Install the Spoon:

   ```sh
   git clone https://github.com/avallbona/ScreenSwap.spoon.git ~/.hammerspoon/Spoons/ScreenSwap.spoon
   ```

4. Add these lines to `~/.hammerspoon/init.lua`. If the file does not exist, make it.

   ```lua
   hs.loadSpoon("ScreenSwap")
   spoon.ScreenSwap:bindHotkeys({ swap = {{"ctrl", "cmd"}, "a"} })

   -- Optional: start Hammerspoon at login
   hs.autoLaunch(true)
   ```

5. Click the Hammerspoon menu bar icon and select **Reload Config**.

To update, run `git -C ~/.hammerspoon/Spoons/ScreenSwap.spoon pull` and reload the configuration.

## Use

Press `Ctrl` + `Cmd` + `A`. The visible windows move to the other screen and scale to fit it.

To use a different shortcut, change `{"ctrl", "cmd"}, "a"` in step 4.

You can also call the swap from your own code:

```lua
spoon.ScreenSwap:swap()
```

## Limits

- It works with two screens only.
- It does not move full-screen apps, minimized windows, or windows in other Spaces.

## License

MIT. See [LICENSE](LICENSE).
