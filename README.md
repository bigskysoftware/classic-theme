# Classic Grey

A light grey Firefox theme in the style of older Firefox versions.

## Install (temporary)

1. Open `about:debugging#/runtime/this-firefox`.
2. Click "Load Temporary Add-on".
3. Select `manifest.json`.

## Build

```
zip -r -X classic-grey.zip manifest.json images
```

## Limits

A theme can set colors and images only. It cannot change tab shapes or icons.

## Square tabs (optional)

A theme cannot change the tab shape. `userChrome/userChrome.css` makes square tabs that join the toolbar.

1. In `about:config`, set `toolkit.legacyUserProfileCustomizations.stylesheets` to `true`.
2. In `about:support`, find "Profile Folder" and click "Open in Finder".
3. Make a `chrome` folder there. Copy `userChrome.css` into it.
4. Restart Firefox.
