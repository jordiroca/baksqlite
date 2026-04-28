# baksqlite

A convenient Zsh plugin to backup SQLite databases.

### Features
- Supports `.db`, `.sqlite`, `.sqlite3` extensions
- No argument → interactive selection with **fzf**
- Preserves original extension in backup
- Uses `sqlite3 .backup` (consistent & safe)
- Auto-compresses with `xz` (preferred) or `gzip`
- Configurable backup directory via `$BAKSQLITE_DIR`

### Installation

#### Oh My Zsh
```zsh
git clone https://github.com/jordiroca/baksqlite.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/baksqlite
# Add baksqlite to plugins array (idempotent - won't duplicate)
# Then add `baksqlite` to your `plugins=(...)` array in `~/.zshrc`.
grep -q 'baksqlite' ~/.zshrc && echo "✅ baksqlite already in ~/.zshrc" || { sed -i.bak '/^plugins=(/ s/)/ baksqlite)/' ~/.zshrc && echo "✅ baksqlite added to plugins array" || echo "⚠️  Add baksqlite to plugins array manually"; }
```


#### Zinit (recommended)
```zsh
zinit light jordiroca/baksqlite
```

#### Manual
```zsh
# Clonar el repo
git clone https://github.com/jordiroca/baksqlite.git
cd baksqlite

# Añadir la función a tu Zsh
echo "source \"$(pwd)/baksqlite.plugin.zsh\"" >> ~/.zshrc
```

### Usage

```zsh
baksqlite                    # → fzf selector (if multiple .db/.sqlite files)
baksqlite myapp.db
baksqlite production.sqlite3
```

### Configuration

```zsh
export BAKSQLITE_DIR="$HOME/backups/sqlite"   # default: .baksqlite
```

### License
MIT © jordiroca
