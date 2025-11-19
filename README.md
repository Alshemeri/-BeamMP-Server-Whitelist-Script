# BeamMP-Server-Whitelist-Script

A simple and optimized whitelist plugin for BeamMP servers
This updated version improves stability, removes deprecated features,  
and ensures clean and reliable whitelist verification

---

## 📝 Credits

Original script by **[Race-Life](https://github.com/RaceLifeNet/BeamMP-Server-Whitelist-Script)**  

---

## 🔄 Updates from the Original Script

✅ **Switched from `onPlayerConnecting` to `onPlayerAuth`**  
   - Uses the modern authentication event for better stability and early player validation

✅ **Improved file handling**  
   - Fixed file path to use absolute path: `Resources/Server/whitelist/whitelist.json`
   - Better error handling with detailed logging

✅ **Simplified JSON structure**  
   - Removed unnecessary nested `{"whitelist": [...]}` wrapper
   - Now uses a clean array format: `["player1", "player2"]`

✅ **Enhanced whitelist verification**  
   - Faster looping with early break when match is found
   - More descriptive denial messages

✅ **Better error handling**  
   - Validates empty or corrupted JSON files
   - Graceful fallback with clear error messages

✅ **Code quality improvements**  
   - Cleaner structure and better readability
   - Improved logging for debugging

---

## 📂 Files Included

- **main.lua** → The main whitelist logic
- **whitelist.json** → List of allowed usernames

---

## 📥 Installation

1. Download or clone this repository
2. Copy the `whitelist` folder to: `Resources/Server/`
3. Your structure should look like:
```
   Resources/
   └── Server/
       └── whitelist/
           ├── main.lua
           └── whitelist.json
```
4. Restart your BeamMP server

---

## ⚙️ How It Works

The plugin intercepts players during the authentication phase (`onPlayerAuth`) 
- If the player's **exact username** matches an entry in `whitelist.json`, they are granted access.  
- If not, they receive a custom denial message and cannot join

---

## 📘 Usage Instructions

To allow players to join your server:

1. Open `whitelist.json`
2. Add player usernames to the list (case-sensitive):
```json
[
    "PlayerName1",
    "PlayerName2",
    "AnotherPlayer"
]
```

3. Save the file and restart your server

⚠️ **Important Notes:**
- Usernames are **case-sensitive**
- Use the **exact** username as it appears in-game
- For guest players, use format: `guest7048171` (check server logs for exact name)

---

## 🐛 Troubleshooting

**Players can't connect even though they're on the whitelist?**
- Check that the username is spelled exactly as in-game (case-sensitive)
- Look at server logs to see the exact username being used
- Make sure `whitelist.json` is valid JSON (use a JSON validator)

**"Could not read whitelist.json" error?**
- Verify the file exists at: `Resources/Server/whitelist/whitelist.json`
- Check file permissions

**"Could not decode whitelist.json" error?**
- Validate your JSON syntax (no trailing commas, proper brackets)
- Use a JSON validator like jsonlint.com

---

## 📋 Example Logs

**Successful connection:**
```
[LUA] Player authenticating: PlayerName1
[LUA] Player PlayerName1 allowed by whitelist
```

**Denied connection:**
```
[LUA] Player authenticating: UnknownPlayer
[LUA] Player UnknownPlayer denied by whitelist
```

---

## 📜 License

This project is released under the **Unlicense** - free for public use

---

## 🤝 Contributing

Feel free to submit issues or pull requests to improve this plugin 
[![Join our Discord](https://img.shields.io/badge/Discord-Join%20Server-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://discord.gg/toxicplayers)
