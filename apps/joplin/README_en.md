# Joplin (Browser Edition)

## Introduction
Joplin (Browser Edition) uses the LinuxServer Joplin image to provide a browser-accessible desktop interface.

## Features
- Use the Joplin desktop interface in a browser.
- Protect web access with Basic Auth.
- Store configuration in the `joplin-config` Docker named volume.

## Upgrade and Data Retention
- Upgrades from 3.7.27 to 3.7.28 reuse the `joplin-config` named volume.
- The upgrade script only adds defaults for missing LinuxServer settings. Existing non-empty passwords and custom values are preserved; an empty password is replaced with a generated value.
- Uninstall removes the container but keeps the `joplin-config` volume. Remove that volume manually only after making a backup.
