# Cursos PRL · PREVIJOB (web única)

Una sola web estática de Render (`cursos-prl-previjob`) con un curso por carpeta, para no gastar una plaza de Render por curso.
La API, la base de datos y el panel de administrador siguen siendo los de `curso-prl-taf-api` (repo `curso-prl-tecnico-actividad-fisica`).

| Carpeta | Curso | id API | Repo de origen |
|---|---|---|---|
| /actividad-fisica/ | Técnico/a de actividades físicas y entrenamiento | taf | curso-prl-tecnico-actividad-fisica |
| /higienista-bucodental/ | Higienista bucodental | hbd | curso-prl-higienista-bucodental |
| /fisioterapeuta/ | Fisioterapeuta | fis | curso-prl-fisioterapeuta |
| /cocina/ | Personal de cocina | coc | curso-prl-personal-cocina |
| /comercio/ | Comercio | com | curso-prl-comercio |
| /limpieza-general/ | Limpieza general | lmg | curso-prl-limpieza-general |
| /oficinas/ | Personal de oficinas (genérico) | ofg | curso-prl-personal-oficinas |
| /catering/ | Personal de cátering | cat | curso-prl-catering |
| /oficinas-indiba/ | Personal de oficinas – INDIBA (cliente) | ind | curso-prl-oficinas-indiba |
| /camarero/ | Camarero/a | cam | curso-prl-camarero |

## Cambiar un curso
1. Edita y confirma (commit) el cambio en el repo de origen del curso, como siempre.
2. Reimporta la carpeta: `tools/importar.sh <carpeta> <ruta-repo-origen> <id>` (ver `tools/cursos.txt`), o todas:
   `grep -v '^#' tools/cursos.txt | while read s r i; do tools/importar.sh $s $r $i; done`
3. Commit y push de este repo: Render publica solo.

`importar.sh` añade la cabecera `X-Course` a las llamadas a la API (todas las carpetas comparten origen) y fuerza la barra final de la URL.

## Curso nuevo
Crea la carpeta con `importar.sh`, añádela a `tools/cursos.txt` y regístrala en `COURSES` de `server.js` (API) con `url` = `https://cursos-prl-previjob.onrender.com/<carpeta>`.
