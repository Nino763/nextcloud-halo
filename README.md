<img src="logo.png" width="96" alt="Halo logo">

# Halo for Nextcloud

A cinematic dark theme for Nextcloud, with frosted glass, floating capsules in the top bar and folders in the Nextcloud accent color. Pure CSS, with no external fonts or images. Includes matching styles for the LaunchPad dashboard.

## Installation

Install the **Custom CSS** app (`theming_customcss`) first.

### Option 1: paste the files

1. Open **Administration settings > Theming > Custom CSS**.
2. Paste the whole content of `halo-nextcloud.css`, then `halo-launchpad.css` below it if LaunchPad is used.
3. Save, then reload the page.

### Option 2: load it from GitHub

Nextcloud blocks external stylesheets by default. The **CSP Editor** app (`csp_editor`) can allow this account's files only.

1. Install **CSP Editor**, then open **Administration settings > Additional settings**.
2. Choose the **Style** policy type, enter `https://cdn.jsdelivr.net/gh/Nino763/` and create it.
3. Replace the custom CSS with these lines (the second one is for LaunchPad):

   ```css
   @import url("https://cdn.jsdelivr.net/gh/Nino763/nextcloud-halo@main/halo-nextcloud.css");
   @import url("https://cdn.jsdelivr.net/gh/Nino763/nextcloud-halo@main/halo-launchpad.css");
   ```

### Option 3: update with a script

`update-halo.sh` runs on the server, without changing the security policy: it downloads the files and saves them in the Custom CSS app. It replaces everything in that field.

1. Download `update-halo.sh` to the server and read it.
2. Run it with the `occ` command of the installation:

   ```sh
   # Docker, with a container named "nextcloud"
   OCC="docker exec -u www-data nextcloud php occ" sh update-halo.sh

   # Without Docker
   OCC="sudo -u www-data php /var/www/nextcloud/occ" sh update-halo.sh
   ```

3. For automatic updates, add the same command to `crontab -e`, for example every night at 4:00:

   ```
   0 4 * * * OCC="docker exec -u www-data nextcloud php occ" sh /path/to/update-halo.sh
   ```

If LaunchPad already has custom CSS from this theme, clear it in the LaunchPad settings.

## Customization

The settings are at the top of `halo-nextcloud.css`.

| Variable | Purpose | Default |
| --- | --- | --- |
| `--s-accent` | Buttons, active item | `#fff` |
| `--s-folder` | Folder icons | Nextcloud accent color |
| `--s-backdrop-dim` | Background darkness (`0` to `1`) | `.72` |
| `--s-blur` | Frosted glass strength (`0px` for slow devices) | `28px` |

## Compatibility

- Tested with Nextcloud 33 and 35 in Chromium, and LaunchPad 1.1.41.
- Dark for every account, including those set to light or high contrast.
- Has no effect on the Nextcloud mobile and desktop apps.

---

Independent project, not affiliated with Nextcloud.
