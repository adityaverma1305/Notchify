# Notchify

Native SwiftUI + AppKit macOS menu bar app. Notchify runs on Apple Silicon Macs with macOS 13 or later, with no third-party dependencies or server.

## Install

Download `Notchify-1.0-arm64.dmg` from the repository’s Releases page. Quit any running older copy, open the DMG, and drag Notchify into Applications. Open the installed app and eject the disk. To uninstall, use **Quit Notchify** in the menu bar, then delete it from **System Settings → General → Storage → Applications**.

Choose OLED Complete Black, Retro Cassette, Cute, Nature, or Translucent in Settings. The closed notch stays black. Translucent defaults to Balanced blur and also offers Quality glass. On macOS 26 and later, the Translucent theme uses frosted Liquid Glass. Quality adds prismatic edges. With Reduce Transparency enabled, the theme uses a solid finish by default and offers a per-app see-through tint. Settings also contains visualizer styles and colors, with optional system-audio reactivity on macOS 14.2 and later.

Notchify Test uses separate preferences. To package that edition, run `bash scripts/package-dmg.sh --test-build`. Quit one edition before opening the other.

## Use

Move close to the notch to reveal “click to open.” Click to expand the full panel. The panel uses solid OLED black (#000000) and meets the bezel with a square top edge. Its bottom corners stay rounded, with no window outline or drop shadow. Full expansion takes 0.50 seconds; the hover hint takes 0.42 seconds.

When a live activity is present, the closed notch grows sideways by 48 points on each side at the camera housing’s height. Music shows a spinning circular album record and five moving dots. A timer shows its progress icon and remaining time; stopwatch shows elapsed time; keep-awake shows its remaining time or ON. Click either side to reopen your last-used tab. Timer, stopwatch, media, keep-awake, then the pinned System monitor is the priority order. Paused timers and stopwatch sessions stay visible until reset. With no activity or pinned monitor, the notch returns to its quiet black state. The dots are a decorative playback animation; no audio is recorded. Compact media and task indicators can be disabled independently in Settings.

The full panel has Media, Shelf, Clipboard, Time, Calendar, System, and Tools tabs. Press Esc, use the collapse button, or click another app or the desktop to tuck it away. Turn off **Collapse when clicking outside** in Settings to keep the notch open. The app stays in the menu bar. Command-O opens, Command-comma opens Settings, Command-W closes the active window or collapses the panel, and Command-Q quits. Notes support the standard editing shortcuts. A second launch reveals the existing app.

### Shelf and screenshots

Drag files or images onto the notch, or use the Shelf’s + button. Files are referenced in place; they are not moved. Drag a card into another app, double-click to open it, or use its menu to copy, save a copy, reveal in Finder, extract image text, remove the reference, or move the original to Trash. **Remove from shelf** keeps the original. **Move original to Trash** is a separate action and can be undone from Finder’s Trash.

The camera button opens macOS’s interactive screenshot selector. Notchify hides itself during capture and returns afterward. Screen Recording permission may be required. Captures and images explicitly saved from the clipboard are stored under `~/Library/Application Support/Notchify/Captures`; use Save a copy or Reveal in Finder to access them. Clearing the shelf does not delete those files.

Choose **Watch screenshots folder** from the Shelf menu or Settings to automatically add new images from a folder you select. Existing images are not imported. Watching is opt-in and can be stopped. The shelf remembers up to 40 file references across launches. Moved or deleted originals are marked Missing.

**Copy text from image** uses Apple Vision on this Mac. It copies recognized text to the clipboard; it does not upload the image.

### Clipboard

History is off by default. Enable it in its tab or Settings to retain up to 30 recent text, image, or file copies in memory, with a 24 MB history budget. Quit clears the history. Pause/Resume and Clear are available in the tab. Standard concealed, transient, and auto-generated clipboard markers are skipped. This cannot identify every sensitive string; pause history before copying anything you do not want kept.

Click an item to copy it, then use Command-V in the destination app. File and image items can be added to the shelf. Copying a file collection restores all its file references; dragging a collection drags its first file. Text and images can also be dragged out. No accessibility permission or automatic pasting is used.

### Tools

- **Audio output:** choose a connected output and adjust volume where the device exposes it. Fixed-volume outputs show a disabled slider.
- **Brightness:** controls the built-in display where supported; unsupported displays show a disabled slider and a Display Settings shortcut. This local test build uses the private DisplayServices interface, so compatibility can change with macOS and it is not suitable for App Store submission as-is.
- **Keep awake:** 30, 60, 120 minutes, or until stopped. It prevents idle display/system sleep, not lid-close or explicit system sleep. It stops on expiry, Stop, quit, or process exit.
- **Quick note:** text saves locally on this Mac. Pin it to show the first line in the Time tab’s footer.

### System monitor

Open **System** beside Calendar in the notch to see CPU and GPU utilization, CPU temperature, RAM used and available, and power in watts. The **Readings** button opens an editor in the panel. Choose which cards appear and which readings go on the left and right sides, then click **Done**. Changes take effect as soon as you select them. **Pin to notch** shows the two side readings when the notch is closed and idle. **With music** widens the closed notch during playback to show those readings alongside the album record and five dots. The options work independently, and compact timers and stopwatch sessions take priority.

The monitor samples only while the System tab or pinned notch readings are visible. Change the refresh interval in System from 1 to 30 seconds. Sampling pauses while the editor is open. CPU utilization is the share of total CPU time spent working across all cores. Temperature is the hottest available CPU sensor. RAM available estimates how much memory apps can use, including reclaimable cache. Power uses system load telemetry, which excludes battery charging. On supported machines without system load telemetry, it estimates battery draw from voltage and discharge current. Hardware-dependent readings appear as a dash when unavailable. The sampler reads local telemetry without administrator privileges.

### Upcoming meetings

Use the small calendar/clock button in the calendar header to open Upcoming. Connect Calendar only if you want this feature; Notchify requests Calendar access at that point. It reads timed events over the next seven days while Upcoming is visible and never modifies events. Recognized HTTPS Zoom, Google Meet, Microsoft Teams, and Webex links get a Join button. You can refresh or disconnect Calendar from the Upcoming menu or Settings. Permission grants and real meeting links need to be checked in the installed app.

Choose **Set Up Google Calendar…** in Upcoming to open Apple Calendar. Choose **Calendar → Add Account → Google** there and sign in. Once macOS syncs the account, connect Calendar in Notchify. In Upcoming, use **⋯ → Calendars to Show** to choose calendars by account. macOS handles Google authentication and sync. [Add a calendar account on Mac](https://support.apple.com/guide/calendar/add-calendars-and-calendar-accounts-icl4308d6701/mac)

### Media

On launch, Notchify offers to connect Apple Music. Choose **Connect Apple Music** to open Music and authorize playback controls, or **Not now** to dismiss the prompt. You can connect later in Now Playing. Spotify is available as a manual selection from the same menu.

Apple Music and Spotify provide title, artist, album artwork when available, play/pause, previous and next track, and seeking. Artwork loads separately and stale responses are discarded as tracks change.

### Time and calendar

The clock uses your local time zone with optional 24-hour time. Timer presets are 1, 5, 15, 25, and 45 minutes, with pause, resume, reset, and a completion sound. Completion reveals the time panel and keeps `00:00` visible until you restart or reset. Timers use deadlines and stay accurate through display sleep. The stopwatch supports pause, reset, and up to 100 recent lap totals (the last three are displayed).

The calendar follows the locale’s weekday order, supports month navigation and date selection, and links to Apple Calendar. Its selection is retained while switching tabs. The month grid is a date browser; the separate Upcoming view optionally reads Calendar events. Timers and stopwatch reset when the app quits.

### Settings

- Opt-in launch at login using `SMAppService.mainApp`. Move the app to a stable location before enabling it. macOS may require approval in System Settings → General → Login Items.
- Optional automatic opening on hover.
- Optional following of system Reduce Motion. This is off by default so the requested animations still run on a Mac with system Reduce Motion enabled.
- Current, Pixel (Silom), and Cursive (Snell Roundhand) text styles, with previews. Icons retain system typography.
- Classic, Rounded, and Squared bottom-corner styles. All use a square, bezel-attached top edge and a pure black panel.

Preferences persist. The app does not record audio or request microphone or accessibility access. Screenshot capture and Calendar access are only requested through their explicit user actions. The current installers use ad-hoc signatures and have no Apple notarization. macOS may block downloaded copies during verification.

## Develop

This folder contains the source, build scripts, and tests. The current regular and test DMGs live in the sibling `Latest macOS Setup` and `Test Build DMG` folders. Build outputs go in `build`, and SwiftPM recreates its compiler cache in `.build`.

```sh
bash scripts/build.sh
bash scripts/test.sh
bash scripts/package-dmg.sh --skip-build
```

The build script assembles and locally signs `build/.distribution.noindex/Notchify.app`. Packaging verifies and publishes a read-only compressed DMG in the setup folder for that edition, then removes superseded installers for the same edition and architecture. Temporary packaging files are cleaned up on exit. Running the package script without `--skip-build` builds first. Open `Package.swift` in Xcode to work there.

The standalone checks work with Command Line Tools alone. The XCTest target can be used with a full Xcode installation; XCTest is unavailable in the current command-line-only environment.

### Rechecks for 0.3.0

Evidence is in `build/QA-0.3.0/`:

- 75 native view renders across all three fonts, including the new tabs, opt-in states, populated fixtures, and compact media/timer/stopwatch/keep-awake states.
- Native window-frame checks cover open/close, rapid reversals, and compact sideways growth. Top corners remain flush, bottom corners stay rounded, and the mask follows the actual frame. Compact growth adds exactly 96 points in width with no change in height or top edge.
- 20 isolated functional checks cover real Vision OCR on a generated image, clipboard capture/deduplication/markers/pause/limits on a private pasteboard, file/image drops in a diagnostic directory, audio output enumeration, and creation/release of a temporary keep-awake assertion. The real clipboard was untouched, no screenshot of the desktop was taken, and no Calendar permission was requested.
- This Mac reports supported volume and brightness APIs. Tests read capabilities; they do not change audio routing, volume, or brightness.
- Standalone tests cover native media selection, activity priority, meeting-link validation, time calculations, calendar layout, contour geometry, playback parsing, and non-finite values.

Interactive screenshot permission, screenshot-folder watching on a chosen real folder, Calendar permission/data, actual audio and brightness changes, and live Music and Spotify permissions still need hands-on validation in the installed app. No app was installed or replaced during development checks. This machine has Command Line Tools without XCTest, so the standalone checks are used.

Developer diagnostics: `--visual-audit <absolute-directory>`, `--feature-audit <absolute-directory>`, `--motion-audit <absolute-json-path>` (optional `--style Classic|Rounded|Squared` or `--respect-reduce-motion`), and `--artwork-audit <absolute-json-path>`. Visual and motion audits do not connect to media or change preferences. The feature audit uses isolated fixtures and briefly creates/releases a keep-awake assertion. The artwork audit explicitly reads Music without changing playback.

## Source map

- `NotchifyApp.swift`: lifecycle, menu, panel placement, motion driver, and settings.
- `NotchHostingView.swift` and `PanelContour.swift`: live native mask with a flush top and rounded bottom.
- `NotchViews.swift` and `Appearance.swift`: interface and typography.
- `MediaController.swift` and `PlaybackSnapshot.swift`: serialized automation, artwork loading, and validated player data.
- `AppState.swift` and `TimeEngine.swift`: shared state, preferences, timers, stopwatch, and calendar.
- `VisualAudit.swift`: isolated native view rendering for QA.

- `ShelfController.swift`, `ClipboardController.swift`, and `TextRecognition.swift`: local file, screenshot, clipboard, and OCR handling.
- `UtilityController.swift`: audio, display brightness, quick notes, and keep-awake assertions.
- `MeetingController.swift` and `MeetingLink.swift`: opt-in Calendar reads and recognized join links.
- `CompactActivity.swift` and `CompactMediaView.swift`: closed-notch live activities.
- `FeatureViews.swift` and `FeatureAudit.swift`: tool interfaces and isolated native feature checks.

API references: [Apple Vision text recognition](https://developer.apple.com/documentation/vision/vnrecognizetextrequest), [Apple EventKit access](https://developer.apple.com/documentation/eventkit/accessing-the-event-store), [Apple power assertions](https://developer.apple.com/documentation/iokit/1557078-iopmassertioncreatewithdescripti).
