# Rushell Tasks (`rushell-tasks`)

Google Tasks and Google Calendar integration for [Rushell](https://github.com/rudraksha007/Rushell).

## Features

- **OAuth2 PKCE Backend (`google_tasks.py`)**: Syncs Google Tasks lists, due dates, and upcoming Calendar events with desktop reminder notifications.
- **Desktop Widget (`GoogleTasksWidget.qml`)**: Bottom-layer task checklist with one-click completion.
- **Top-Bar Calendar Popup (`CalendarPanel.qml`)**: Notch calendar and daily agenda view.
- **Full-Screen Tasks Overlay (`GoogleTasksApp.qml`)**: Create, edit, complete, and organize tasks across lists.
- **Rushell Settings Integration (`TasksSettingsPage.qml`)**: Configures Google OAuth credentials, sign-in/sign-out, and sync status inside Rushell Settings.

## Installation & Discovery

This repository is used as the `modules/tasks/` submodule in Rushell and packages independently as `rushell-tasks`:

- **Installed path**: `/usr/share/rushell/tasks/`
- **Manifest**: `manifest.json` (`id: "tasks"`, `api_version: 1`)
- **User configuration**: `~/.config/rushell/tasks/`

Build the Arch Linux package locally:

```bash
makepkg -si
```

## IPC

```bash
quickshell ipc call tasks toggle   # open | close | toggle
```
