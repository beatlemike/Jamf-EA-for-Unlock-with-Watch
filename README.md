<img src="Apple%20Watch%20Unlock%20EA%20Icon.png" alt="Apple Watch Unlock EA" width="128">

# Unlock with Apple Watch EA
![platform][platform-Jamf-shield] ![language][language-zshell-shield]

**macOS** extension attribute for use in **Jamf Pro** that reports which users have Apple Watch auto-unlock enabled.

---

## Overview

| Extension Attribute | Checks Pairing Record | Checks Key Data | Skips System Accounts | Reports Multiple Users |
|---------------------|-----------------------|-----------------|-----------------------|------------------------|
| [Unlock with Apple Watch EA](Unlock%20with%20Watch%20EA.zsh) | ✅ | ✅ | ✅ | ✅ |

---

## Table of Contents

- [What It Does](#what-it-does)
- [Where It Looks](#where-it-looks)
- [How It Works](#how-it-works)
- [Usage](#usage)
- [Notes for Developers](#notes-for-developers)

---

## What It Does

- Finds local users with a UID over 500
- Checks each user for an Apple Watch pairing record
- Confirms the pairing record contains active key data
- Reports every user with Apple Watch unlock enabled

---

## Where It Looks

**Pairing records file:**
```
/Users/<username>/Library/Sharing/AutoUnlock/pairing-records.plist
```

**System-level paths:**
- `/usr/bin/dscl`
- `/usr/bin/plutil`

---

## How It Works

1. **Get users**
   - Lists local users with `dscl` and keeps only those with a UID over 500

2. **Check for a pairing record**
   - Skips any user without a `pairing-records.plist`

3. **Check the record contents**
   - Reads the plist with `plutil -p` and confirms at least one key is present
   - Users with an empty record are skipped

4. **Report the result**
   - `Active Users: <username>` when one or more users have Apple Watch unlock enabled
   - `Not Enabled for Unlock` when no users do

---

## Usage

Intended to be deployed as a Jamf Pro extension attribute:

- Runs as root (handled by Jamf Pro)
- Runs at inventory update on all managed Mac computers
- Does not require a logged-in user

---

## Notes for Developers

- File existence is checked before the plist is parsed
- `plutil -p` output is checked for `=>` to confirm at least one key exists
- Only users with a UID over 500 are checked, which excludes system and shared accounts
- Apple only supports one Watch unlock user at a time, but an array is used in case that changes; multiple users are space-separated

[platform-Jamf-shield]: https://img.shields.io/badge/platform-Jamf-blue
[language-zshell-shield]: https://img.shields.io/badge/language-zshell-green
