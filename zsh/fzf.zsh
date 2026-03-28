# ==========================================
# CONFIGURACIÓN DE FZF (Catppuccin Mocha)
# ==========================================

# 1. Inicializar fzf (Key bindings y completion)
eval "$(fzf --zsh)"

# 2. Configuración de Colores Catppuccin Mocha y Layout
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#f5e0dc,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--multi --height=45% --layout=reverse --border --prompt='󰭎 ' \
--pointer='󰁔' --marker='󰄵 '"

# 3. Comandos por defecto usando 'fd' en lugar de 'find'
# --max-depth 1 para que no se vuelva loco indexando todo
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --max-depth 1 --hidden --strip-cwd-prefix --exclude .git"

# 4. Opciones específicas para cada atajo
# CTRL-T: Buscar archivos con preview de bat
export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :500 {}' --header 'Archivos'"

# ALT-C: Cambiar de directorio con preview de eza
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200' --header 'Directorios'"

# CTRL-R: Buscar en el historial con preview de comando y copia rápida
export FZF_CTRL_R_OPTS=" \
  --preview 'echo {}' --preview-window down:3:hidden:wrap \
  --bind 'ctrl-/:toggle-preview' \
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort' \
  --header '󱁐 CTRL-/ (Preview) | CTRL-Y (Copy)'"

# 5. Funciones de completado (usando fd)
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

_fzf_compgen_dir() {
  fd --type=d --max-depth 1 --hidden --exclude .git . "$1"
}

# 6. Integración con fzf-git (si lo tienes instalado)
[[ -f ~/fzf-git.sh/fzf-git.sh ]] && source ~/fzf-git.sh/fzf-git.sh

# 7. Personalización avanzada de comportamientos (fzf_comprun)
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo $'{}"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "bat -n --color=always --line-range :500 {}" \
                      --header "Buscando en: $PWD" "$@" ;;
  esac
}
