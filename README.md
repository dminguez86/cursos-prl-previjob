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
| /nordeste/ | Auxiliar de Servicios – NORDESTE (cliente) | nor | curso-prl-auxiliar-servicios-nordeste |
| /profesor-autoescuela/ | Profesor/a de autoescuela | aut | curso-prl-profesor-autoescuela |
| /enfermero-residencia/ | Enfermero/a en residencia geriátrica | enf | curso-prl-enfermero-residencia |
| /auxiliar-enfermeria-residencia/ | Auxiliar de enfermería en residencia geriátrica | tca | curso-prl-auxiliar-enfermeria-residencia |
| /barista/ | Barista | bar | curso-prl-barista |
| /limpieza-clumtel/ | Personal de limpieza – Clumtel Premium (cliente) | lim | curso-prl-personal-limpieza |

## Cambiar un curso
1. Edita y confirma (commit) el cambio en el repo de origen del curso, como siempre.
2. Reimporta la carpeta: `tools/importar.sh <carpeta> <ruta-repo-origen> <id>` (ver `tools/cursos.txt`), o todas:
   `grep -v '^#' tools/cursos.txt | while read s r i; do tools/importar.sh $s $r $i; done`
3. Commit y push de este repo: Render publica solo.

`importar.sh` añade la cabecera `X-Course` a las llamadas a la API (todas las carpetas comparten origen) y fuerza la barra final de la URL.

## Curso nuevo
Crea la carpeta con `importar.sh`, añádela a `tools/cursos.txt` y regístrala en `COURSES` de `server.js` (API) con `url` = `https://cursos-prl-previjob.onrender.com/<carpeta>`.

## Juegos (Genially) con código de desbloqueo
Un apartado de un curso puede llevar un juego exportado de Genially (HTML sin conexión). El juego se sirve como recurso estático de la propia web
(`<carpeta>/genially/<nombre>/genially.html`, dentro de un iframe del curso) y el test de ese apartado —y todo lo posterior— queda bloqueado hasta que
el alumno escribe el código que da el juego. El código **no está en el navegador**: lo valida la API y guarda quién lo ha superado.
`importar.sh` copia la carpeta `genially/` del repo de origen, así que basta con reimportar. Cómo añadir uno nuevo: ver el README del curso (sección «Juegos con código»)
y el de la API. Resumen: 1) descomprimir el ZIP en `genially/<nombre>/` del repo del curso, 2) `game:{src:"genially/<nombre>/genially.html",t:"…"}` en la lección,
3) compilar, commit, reimportar y push, 4) dar de alta el código en el panel (🎮 Juegos) o en la variable `JUEGOS_CODES` de la API.
