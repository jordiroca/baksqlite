# =============================================================================
# baksqlite - SQLite backup plugin for Zsh
# =============================================================================

# VERSION: 1.0.0
#
# AUTHOR: Jordi Roca
# CREATED: 2026/04/28 10:09
#
# GITHUB: https://github.com/jordiroca/baksqlite
#
# LICENSE: See LICENSE file.
#

__BAKSQLITE_VERSION=1.0.0

# Guard against double loading
[[ -n "${__BAKSQLITE_LOADED:-}" ]] && return 0
__BAKSQLITE_LOADED=1

# Dependencies check
if ! command -v sqlite3 >/dev/null; then
  echo "baksqlite: 'sqlite3' command not found. Please install it." >&2
  return 1
fi

baksqlite() {
  local db backup_dir timestamp base ext outfile

  # === 1. Get database (arg or fzf) ===
  if [[ -z "$1" ]]; then
    local dbs=(*.(db|sqlite|sqlite3)(N))
    if (( $#dbs == 0 )); then
      echo "No database files found (.db, .sqlite, .sqlite3)" >&2
      return 1
    fi

    if (( $#dbs == 1 )); then
      db="$dbs[1]"
      echo "Using: $db" >&2
    else
      db=$(printf '%s\n' $dbs | fzf --prompt="Select database to backup > ")
      [[ -z "$db" ]] && return 1
    fi
  else
    db="$1"
  fi

  # === 2. Config ===
  backup_dir="${BAKSQLITE_DIR:-.baksqlite}"
  timestamp=$(date +%F_%H-%M-%S)

  base="${db:t:r}"
  ext="${db:e}"
  [[ -z "$ext" ]] && ext="sqlite"

  outfile="${backup_dir}/${base}.${timestamp}.${ext}"

  # === 3. Checks ===
  [[ ! -f "$db" ]] && { echo "Error: '$db' not found" >&2; return 1; }

  mkdir -p "$backup_dir" || { echo "Error creating directory $backup_dir" >&2; return 1; }

  # === 4. Backup ===
  echo "Backing up: $db → $outfile"
  sqlite3 "$db" ".backup '$outfile'" || { echo "Backup failed" >&2; return 1; }

  # === 5. Compress ===
  if command -v xz >/dev/null; then
    xz -T0 -9 "$outfile" && outfile="${outfile}.xz"
  elif command -v gzip >/dev/null; then
    gzip -9 "$outfile" && outfile="${outfile}.gz"
  fi

  echo "✅ Backup completed → $outfile"
}

