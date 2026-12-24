# Brainniack ISO — fish só no perfil do terminal; bash continua login.
if status is-interactive
    starship init fish | source
end
