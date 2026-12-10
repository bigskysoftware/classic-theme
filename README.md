# Classic Grey

A light grey Firefox theme in the style of older Firefox versions.

## Install the theme

Not yet signed by Mozilla. Firefox installs only signed add-ons for good, so use the temporary load below for now.

To try it without install: open `about:debugging#/runtime/this-firefox`, click "Load Temporary Add-on", and select `manifest.json`.

## Build

```
make xpi
```

## Square tabs (optional)

A theme cannot change the tab shape. `userChrome/userChrome.css` makes square tabs that join the toolbar.

On macOS or Linux, quit Firefox, then run:

```
./install-userchrome.sh
```

The script copies the file into your default profile and turns on `toolkit.legacyUserProfileCustomizations.stylesheets` in `user.js`. It backs up an old `userChrome.css` first.

To remove it: delete `<profile>/chrome/userChrome.css`, then restart Firefox.
