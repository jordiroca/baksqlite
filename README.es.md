# baksqlite

Un plugin ligero para Zsh que facilita el backup de bases de datos SQLite.

### Características
- Soporta extensiones `.db`, `.sqlite`, `.sqlite3`
- Sin argumentos → selección interactiva con **fzf**
- Mantiene la extensión original en el backup
- Usa `sqlite3 .backup` (seguro y consistente)
- Comprime automáticamente con `xz` o `gzip`
- Carpeta configurable con `$BAKSQLITE_DIR`

### Instalación

#### Oh My Zsh
```zsh
git clone https://github.com/jordiroca/baksqlite.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/baksqlite
grep -q 'baksqlite' ~/.zshrc && echo "✅ baksqlite ya está en ~/.zshrc" || { sed -i.bak '/^plugins=(/ s/)/ baksqlite)/' ~/.zshrc && echo "✅ baksqlite añadido al array de plugins" || echo "⚠️  Añade baksqlite al array de plugins manualmente"; }
```

#### Zinit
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


### Uso

```zsh
baksqlite                    # selector fzf
baksqlite miapp.db
```

### Configuración

```zsh
export BAKSQLITE_DIR="$HOME/backups/sqlite"
```

### Licencia
MIT © jordiroca
