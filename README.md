# marcelo-flow — flujo de desarrollo para Claude Code

Flujo de trabajo "plan-first" con checkpoints humanos: planear, implementar,
revisar, iterar sobre los issues, review final y resumen.

Este repo es la **única fuente de verdad**. Editás acá, y lo aplicás a cada
máquina con el script de instalación.

## Contenido

Comandos (`plugins/feature-flow/commands/`):

- `/plan <req>` — planificación read-only (lee `knowledge/` o `docs/`, espera aprobación)
- `/implement` — implementa el plan aprobado, mínimo cambio seguro
- `/fix-issue <issue>` — plan + implement de un solo issue, sin review
- `/feature-flow <req>` — orquesta el flujo completo de 7 pasos
- `/summary` — checklist de lo hecho

Subagente (`plugins/feature-flow/agents/`):

- `code-reviewer` — revisa el diff en contexto aislado y devuelve una tabla de issues

## Instalar / actualizar (aplicación de Claude Code)

La app lee archivos sueltos de `~/.claude/`, no usa `/plugin`. En cada máquina:

```powershell
# primera vez:
git clone https://github.com/marcelo-schild/claude-marketplace.git
cd claude-marketplace

# o, si ya lo clonaste antes, para traer cambios:
git pull

# aplicar a ~/.claude:
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Después reiniciá Claude Code y vas a tener `/feature-flow`, `/plan`, etc.

## Editar el flujo

1. Editá los `.md` dentro de `plugins/feature-flow/`.
2. `./install.ps1` para aplicarlo en esta máquina.
3. `git commit` + `git push` para versionarlo y poder traerlo en las otras.

> El repo también está estructurado como un *plugin* (`.claude-plugin/`), por si
> en el futuro usás el Claude Code de terminal: ahí sí servirían
> `/plugin marketplace add` + `/plugin install feature-flow@marcelo-flow`.
> Para la app, ignoralo y usá `install.ps1`.

## Layout

```
.claude-plugin/marketplace.json     <- manifiesto de marketplace (solo terminal)
install.ps1                         <- instalador para la app (copia a ~/.claude)
plugins/feature-flow/
  .claude-plugin/plugin.json        <- manifiesto de plugin (solo terminal)
  commands/*.md
  agents/code-reviewer.md
```
