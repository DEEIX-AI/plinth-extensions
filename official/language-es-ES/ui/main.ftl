## commands
cmd-add-cursor-above = Añadir cursor arriba
cmd-add-cursor-below = Añadir cursor abajo
cmd-add-cursors-to-line-ends = Añadir cursores al final de las líneas
cmd-add-folder = Añadir carpeta a la ventana…
cmd-add-next-occurrence = Añadir selección a la siguiente coincidencia
cmd-always-on-top = Alternar siempre encima
cmd-change-end-of-line = Cambiar secuencia de fin de línea
cmd-change-language-mode = Cambiar idioma del archivo…
cmd-chord-pending = Se ha pulsado { $key }. Pulsa la segunda tecla…
cmd-chord-unassigned = { $keys } no está asignado a ningún comando
cmd-clear-bookmarks = Borrar todos los marcadores
cmd-clear-recent = Limpiar recientes
cmd-clear-terminal = Terminal: Limpiar
cmd-clear-word-highlights = Limpiar resaltados de palabras
cmd-cli-bad-link = No se puede abrir el enlace «{ $link }»: se esperaba plinth://file/ seguido de una ruta absoluta
cmd-cli-event-loop-failed = No se pudo crear el bucle de eventos: { $error }
cmd-cli-inspect-incomplete = Resultados parciales. Algunas entradas no estaban disponibles, eran enlaces o marcadores de posición en la nube, o superaban los límites del análisis.
cmd-cli-inspect-review = Revisa los archivos que no estén en la categoría de ajustes antes de compartirlos o eliminarlos.
cmd-cli-invalid-path = Se esperaba una ruta local dentro de la carpeta de trabajo sin enlaces simbólicos: { $path }
cmd-cli-missing-path = Archivo o carpeta no disponible: { $path }
cmd-cli-moved-partial = Archivo movido. Algunos enlaces no se pudieron actualizar.
cmd-cli-no-config = No se puede determinar la carpeta de configuración del usuario
cmd-cli-open-failed = No se pudo abrir «{ $path }»: { $error }
cmd-cli-unknown-option = Opción no reconocida: «{ $flag }»
cmd-cli-usage =
    Uso: plinth [opciones] [archivos o carpetas ...]
    
      plinth                  Restaura la última carpeta abierta
      plinth .                Abre la carpeta actual
      plinth archivo:línea[:col]  Abre un archivo y ve a esa línea
      plinth open PATH[:LINE[:COL]]           Abre un archivo en una línea o abre una carpeta
      plinth mv [--dry-run] SRC DST           Mueve un archivo y actualiza los enlaces de la carpeta actual
      plinth workspaces [ID|NAME]             Lista los espacios de trabajo o abre uno por ID o nombre único
      plinth config path                      Muestra la ruta de configuración del usuario
      plinth config inspect-workspace         Muestra el número de archivos y bytes de .plinth en la carpeta actual
      plinth -- PATH                          Trata un nombre de comando como ruta
      plinth ssh://host/folder [ssh://host/file:line[:col]]
                            Abre una carpeta en un host remoto y los archivos en ella (requiere el módulo Remoto)
      plinth -                Lee la entrada estándar (p. ej., cargo build 2>&1 | plinth -)
      -w, --wait            Sale al cerrar todas las pestañas de los archivos (p. ej., git config core.editor "plinth -w")
      -n, --new-instance    Inicia un proceso independiente en lugar de delegar en la instancia de Plinth en ejecución
      -h, --help            Muestra esta ayuda
      -v, --version         Muestra la versión
cmd-cli-wait-folder = «{ $path }» es una carpeta; --wait solo puede abrir archivos
cmd-cli-wait-needs-file = --wait requiere un archivo
cmd-cli-wait-needs-openable-file = --wait requiere al menos un archivo que se pueda abrir
cmd-cli-workspace-unknown = Ningún espacio de trabajo único coincide con «{ $key }». Usa un ID de plinth workspaces.
cmd-close-all-tabs = Cerrar todas las pestañas
cmd-close-folder = Cerrar carpeta
cmd-close-other-tabs = Cerrar las demás pestañas
cmd-close-tab = Cerrar pestaña
cmd-close-terminal = Terminal: Cerrar pestaña
cmd-close-window = Cerrar ventana
cmd-column-select-down = Selección de columna: abajo
cmd-column-select-left = Selección de columna: izquierda
cmd-column-select-right = Selección de columna: derecha
cmd-column-select-up = Selección de columna: arriba
cmd-convert-indentation-to-spaces = Convertir sangría a espacios
cmd-convert-indentation-to-tabs = Convertir sangría a tabulaciones
cmd-copy = Copiar
cmd-copy-absolute-reference = Copiar referencia de código (ruta absoluta)
cmd-copy-active-path = Copiar ruta del archivo actual
cmd-copy-key-path = Copiar ruta de clave
cmd-copy-lines-down = Copiar línea hacia abajo
cmd-copy-lines-up = Copiar línea hacia arriba
cmd-copy-path = Copiar ruta
cmd-copy-reference = Copiar referencia de código
cmd-copy-relative-path = Copiar ruta relativa
cmd-cursor-redo = Rehacer cambio de cursor
cmd-cursor-undo = Deshacer cambio de cursor
cmd-cut = Cortar
cmd-decrease-font-size = Reducir tamaño de fuente
cmd-delete-all-left = Eliminar hasta el inicio de la línea
cmd-delete-file = Eliminar
cmd-delete-file-permanently = Eliminar permanentemente
cmd-delete-line = Eliminar línea
cmd-detect-indentation = Detectar sangría del contenido
cmd-enable-terminal = Terminal: Activar terminal integrado
cmd-expand-selection = Ampliar selección
cmd-export-docx = Exportar como DOCX (Pandoc)…
cmd-export-epub = Exportar como EPUB (Pandoc)…
cmd-export-html = Exportar como HTML…
cmd-export-image = Exportar como imagen PNG…
cmd-export-latex = Exportar como LaTeX (Pandoc)…
cmd-export-markdown = Exportar como Markdown estándar…
cmd-export-pdf = Exportar como PDF…
cmd-export-rtf = Exportar como RTF (Pandoc)…
cmd-filter-lines = Mostrar solo líneas coincidentes
cmd-find = Buscar
cmd-find-in-files = Buscar en archivos
cmd-find-in-folder = Buscar en carpeta…
cmd-find-in-terminal = Terminal: Buscar
cmd-find-next = Buscar siguiente
cmd-find-previous = Buscar anterior
cmd-focus-sidebar = Enfocar barra lateral
cmd-fold = Plegar
cmd-fold-all = Plegar todo
cmd-fold-level-1 = Plegar nivel 1
cmd-fold-level-2 = Plegar nivel 2
cmd-fold-level-3 = Plegar nivel 3
cmd-fold-level-4 = Plegar nivel 4
cmd-fold-level-5 = Plegar nivel 5
cmd-fold-level-6 = Plegar nivel 6
cmd-fold-level-7 = Plegar nivel 7
cmd-fold-output = Terminal: Plegar salida del comando
cmd-fold-recursively = Plegar recursivamente
cmd-format-cjk-spacing = Formatear espaciado CJK y latino
cmd-go-back = Atrás
cmd-go-forward = Adelante
cmd-go-to-line = Ir a la línea…
cmd-go-to-symbol = Ir al encabezado…
cmd-group-edit = Editar
cmd-group-file = Archivos y espacio de trabajo
cmd-group-search = Búsqueda y navegación
cmd-group-terminal = Terminal
cmd-group-view = Vista y ventana
cmd-group-writing = Escritura y formato
cmd-highlight-word = Alternar resaltado de palabra
cmd-import-auto = Importar desde archivo o comprimido…
cmd-import-docx = Importar documento de Word (.docx)…
cmd-import-feishu = Importar paquete de Feishu…
cmd-import-markdown-folder = Importar carpeta de Markdown…
cmd-import-notion = Importar exportación de Notion…
cmd-increase-font-size = Aumentar tamaño de fuente
cmd-indent-lines = Aplicar sangría a la línea
cmd-indent-using-spaces = Aplicar sangría con espacios
cmd-indent-using-tabs = Aplicar sangría con tabulaciones
cmd-insert-current-date = Insertar fecha actual
cmd-insert-current-time = Insertar hora actual
cmd-insert-template = Insertar plantilla…
cmd-install-shell-command = Comando de shell: instalar el comando plinth
cmd-join-lines = Unir líneas
cmd-jump-to-bracket = Ir al corchete
cmd-keyboard-shortcuts = Atajos de teclado
cmd-last-image-upload-result = Ver el resultado de la última subida de imágenes…
cmd-list-bookmarks = Listar marcadores
cmd-local-history = Historial de versiones local…
cmd-markdown-bold = Negrita
cmd-markdown-bullet-list = Lista con viñetas
cmd-markdown-code = Código en línea
cmd-markdown-code-block = Bloque de código
cmd-markdown-copy = Copiar como Markdown
cmd-markdown-copy-html = Copiar como HTML
cmd-markdown-copy-plain = Copiar como texto sin formato
cmd-markdown-copy-rich = Copiar como texto enriquecido
cmd-markdown-focus-mode = Modo concentración
cmd-markdown-heading-1 = Encabezado 1
cmd-markdown-heading-2 = Encabezado 2
cmd-markdown-heading-3 = Encabezado 3
cmd-markdown-heading-4 = Encabezado 4
cmd-markdown-heading-5 = Encabezado 5
cmd-markdown-heading-6 = Encabezado 6
cmd-markdown-highlight = Resaltar
cmd-markdown-image = Insertar imagen
cmd-markdown-italic = Cursiva
cmd-markdown-link = Insertar enlace
cmd-markdown-math-block = Bloque de fórmulas
cmd-markdown-ordered-list = Lista numerada
cmd-markdown-paragraph = Párrafo
cmd-markdown-paste-plain = Pegar como texto sin formato
cmd-markdown-preserve-line-breaks = Alternar saltos de línea visibles
cmd-markdown-quote = Cita
cmd-markdown-source-mode = Alternar modo fuente
cmd-markdown-strikethrough = Tachado
cmd-markdown-table = Insertar tabla
cmd-markdown-table-format = Dar formato y alinear la tabla
cmd-markdown-toggle-task = Lista de tareas
cmd-markdown-typewriter-mode = Modo máquina de escribir
cmd-maximize-terminal = Terminal: Maximizar panel
cmd-move-lines-down = Mover línea hacia abajo
cmd-move-lines-up = Mover línea hacia arriba
cmd-move-tab-to-window = Mover pestaña a una ventana nueva
cmd-move-to-split-down = Mover a un nuevo panel dividido abajo
cmd-move-to-split-right = Mover a un nuevo panel dividido a la derecha
cmd-new-file = Nueva nota
cmd-new-from-template = Nueva nota a partir de una plantilla…
cmd-new-terminal = Nuevo terminal
cmd-new-window = Nueva ventana
cmd-next-bookmark = Siguiente marcador
cmd-next-command = Terminal: Siguiente comando
cmd-next-difference = Siguiente cambio
cmd-next-error = Terminal: Siguiente error
cmd-next-pane = Siguiente panel dividido
cmd-next-result = Siguiente resultado de búsqueda
cmd-next-tab = Siguiente pestaña
cmd-next-terminal = Terminal: Siguiente pestaña
cmd-next-terminal-pane = Siguiente panel del terminal
cmd-no-file-for-tab = La pestaña actual no tiene ningún archivo
cmd-no-selected-file = No hay ningún archivo seleccionado
cmd-one-off-no-new-window = No se puede abrir una ventana nueva desde una ventana temporal
cmd-open-file = Abrir…
cmd-open-folder = Abrir carpeta…
cmd-open-in-new-tab = Abrir en una pestaña nueva
cmd-open-in-terminal = Abrir en terminal externo
cmd-open-recent = Abrir recientes…
cmd-open-selected = Abrir
cmd-open-templates-folder = Abrir carpeta de plantillas
cmd-outdent-lines = Reducir sangría de la línea
cmd-paste = Pegar
cmd-preview-selected = Abrir (mantener el foco en el árbol de archivos)
cmd-previous-bookmark = Marcador anterior
cmd-previous-command = Terminal: Comando anterior
cmd-previous-difference = Cambio anterior
cmd-previous-error = Terminal: Error anterior
cmd-previous-pane = Panel dividido anterior
cmd-previous-result = Resultado de búsqueda anterior
cmd-previous-tab = Pestaña anterior
cmd-previous-terminal = Terminal: Pestaña anterior
cmd-previous-terminal-pane = Panel anterior del terminal
cmd-quick-open = Ir al archivo…
cmd-quit = Salir
cmd-recent-files = Archivos recientes en el espacio de trabajo
cmd-record-keys = Grabar teclas
cmd-redo = Rehacer
cmd-release-notes = Notas de la versión
cmd-reload-all = Recargar todos los archivos desde el disco
cmd-remove-secondary-cursors = Conservar solo el cursor principal
cmd-rename-file = Renombrar…
cmd-rename-terminal = Terminal: Renombrar
cmd-reopen-closed = Volver a abrir pestaña cerrada
cmd-reopen-with-encoding = Volver a abrir con codificación
cmd-replace = Reemplazar
cmd-replace-all = Reemplazar todo
cmd-replace-all-in-files = Reemplazar todo en archivos
cmd-replace-in-files = Reemplazar en archivos
cmd-replace-one = Reemplazar esta coincidencia
cmd-reset-font-size = Restablecer tamaño de fuente
cmd-reset-zoom = Restablecer zoom
cmd-reveal-active-file-in-finder = Mostrar archivo actual en el Finder
cmd-reveal-active-file-in-folder = Mostrar archivo actual en la carpeta
cmd-save = Guardar
cmd-save-all = Guardar todo
cmd-save-as = Guardar como…
cmd-save-as-template = Guardar como plantilla
cmd-save-with-encoding = Guardar con codificación
cmd-scroll-terminal-bottom = Terminal: Desplazarse al final
cmd-scroll-terminal-top = Terminal: Desplazarse al principio
cmd-select-all = Seleccionar todo
cmd-select-all-matches = Seleccionar todos los resultados de búsqueda
cmd-select-all-occurrences = Seleccionar todas las coincidencias
cmd-send-to-terminal = Terminal: Ejecutar el código seleccionado
cmd-settings = Configuración
cmd-show-commands = Mostrar todos los comandos
cmd-show-files = Mostrar archivos
cmd-show-outline = Mostrar esquema
cmd-shrink-selection = Reducir selección
cmd-skip-to-next-occurrence = Mover la última selección a la siguiente coincidencia
cmd-sort-lines-ascending = Ordenar líneas en orden ascendente
cmd-sort-lines-descending = Ordenar líneas en orden descendente
cmd-split-down = Dividir hacia abajo
cmd-split-right = Dividir a la derecha
cmd-split-terminal = Dividir terminal
cmd-sync-workspace = Sincronizar espacio de trabajo actual
cmd-terminal-1 = Terminal: Enfocar pestaña 1
cmd-terminal-2 = Terminal: Enfocar pestaña 2
cmd-terminal-3 = Terminal: Enfocar pestaña 3
cmd-terminal-4 = Terminal: Enfocar pestaña 4
cmd-terminal-5 = Terminal: Enfocar pestaña 5
cmd-terminal-6 = Terminal: Enfocar pestaña 6
cmd-terminal-7 = Terminal: Enfocar pestaña 7
cmd-terminal-8 = Terminal: Enfocar pestaña 8
cmd-terminal-9 = Terminal: Enfocar pestaña 9
cmd-terminal-copy = Terminal: Copiar
cmd-terminal-paste = Terminal: Pegar
cmd-theme-auto = Tema: Seguir al sistema
cmd-theme-dark = Tema: Oscuro
cmd-theme-light = Tema: Claro
cmd-toggle-auto-correct-spelling = Corrector ortográfico: corregir ortografía automáticamente
cmd-toggle-bookmark = Alternar marcador
cmd-toggle-case = Distinguir mayúsculas y minúsculas
cmd-toggle-comment = Alternar comentario de línea
cmd-toggle-diff-layout = Alternar vista de diferencias en línea
cmd-toggle-fold = Alternar plegado
cmd-toggle-hide-markdown-syntax = Alternar ocultación de la sintaxis Markdown
cmd-toggle-line-numbers = Mostrar u ocultar números de línea
cmd-toggle-minimap = Alternar minimapa
cmd-toggle-preview = Alternar vista previa
cmd-toggle-read-only = Alternar solo lectura
cmd-toggle-read-only-all = Alternar solo lectura para todos los archivos
cmd-toggle-regex = Usar expresión regular
cmd-toggle-sidebar = Mostrar u ocultar barra lateral
cmd-toggle-smart-dashes = Puntuación inteligente: guiones inteligentes
cmd-toggle-smart-quotes = Puntuación inteligente: comillas inteligentes
cmd-toggle-status-bar = Mostrar u ocultar barra de estado
cmd-toggle-sticky-scroll = Alternar desplazamiento fijo
cmd-toggle-terminal = Enfocar u ocultar terminal
cmd-toggle-terminal-panel = Terminal: Mostrar u ocultar panel
cmd-toggle-terminal-position = Terminal: Cambiar posición del panel
cmd-toggle-text-replacements = Puntuación inteligente: sustituciones de texto
cmd-toggle-whitespace = Alternar visualización de espacios en blanco
cmd-toggle-word = Coincidir solo palabras completas
cmd-toggle-word-wrap = Alternar ajuste de línea
cmd-transform-to-lowercase = Convertir a minúsculas
cmd-transform-to-titlecase = Convertir a mayúsculas iniciales
cmd-transform-to-uppercase = Convertir a mayúsculas
cmd-trim-trailing-whitespace = Recortar espacios en blanco al final de línea
cmd-undo = Deshacer
cmd-unfold = Desplegar
cmd-unfold-all = Desplegar todo
cmd-unfold-output = Terminal: Desplegar salida del comando
cmd-unfold-recursively = Desplegar recursivamente
cmd-uninstall-shell-command = Comando de shell: desinstalar el comando plinth
cmd-unsplit = Unir todos los paneles divididos
cmd-upload-local-images = Subir imágenes locales del documento…
cmd-when-editor = Editor
cmd-when-editor-or-find = Editor, barra de búsqueda
cmd-when-keys-page = Búsqueda de atajos
cmd-when-markdown = Vista de escritura
cmd-when-panel = Vista de búsqueda
cmd-when-replace-input = Campo de reemplazo
cmd-when-terminal = Terminal
cmd-when-tree = Árbol de archivos
cmd-zoom-in = Aumentar zoom
cmd-zoom-out = Reducir zoom
shell-command-failed = No se pudo modificar { $path }: { $error }
shell-command-installed = Comando plinth instalado: { $path }
shell-command-installed-hint = Comando plinth instalado: { $path }. Si el terminal no lo encuentra, añade { $dir } a PATH.
shell-command-not-installed = El comando plinth no está instalado
shell-command-occupied = { $path } pertenece a otro programa y no se ha modificado
shell-command-uninstalled = Comando plinth desinstalado
## common
app-move-button = Mover a la carpeta Aplicaciones
app-move-copy-failed = Error al copiar ({ $status })
app-move-detail = Plinth se está ejecutando directamente desde «{ $folder }» y no puede actualizarse automáticamente. Tras moverlo a la carpeta Aplicaciones, el original se moverá a la Papelera y solo quedará esta copia de Plinth en tu Mac.
app-move-detail-image = Plinth se está ejecutando desde una imagen de disco y no puede actualizarse automáticamente. Tras moverlo a la carpeta Aplicaciones, se expulsará la imagen de disco y solo quedará esta copia de Plinth en tu Mac.
app-move-failed = No se ha podido mover a la carpeta Aplicaciones: { $error }
app-move-relaunch-failed = No se ha podido reiniciar Plinth: { $error }
app-move-stay = No mover
app-move-target-running = La copia de Plinth en la carpeta Aplicaciones está en ejecución. Ciérrala primero
app-move-title = ¿Mover Plinth a la carpeta Aplicaciones?
app-move-trash-failed = No se ha podido mover «{ $path }» a la Papelera
app-move-unknown-location = No se ha podido determinar la ubicación de Plinth
close-confirm-quit = ¿Salir?
close-confirm-window = ¿Cerrar esta ventana?
common-cancel = Cancelar
common-close = Cerrar
common-close-dialog-first = Cierra primero el cuadro de diálogo abierto
common-delete-button = Eliminar permanentemente
common-deleted-item = Eliminado: { $name }
common-deleted-items =
    { $count ->
        [one] Se ha eliminado { $count } elemento
       *[other] Se han eliminado { $count } elementos
    }
common-dont-ask = No volver a preguntar
common-key-enter =
    { $platform ->
        [macos] ↩
       *[other] Intro
    }
common-link-scheme-not-allowed = Solo se admiten enlaces http, https y mailto
common-list-separator = { ", " }
common-open = Abrir
common-reveal-in-finder = Mostrar en el Finder
common-reveal-in-folder =
    { $platform ->
        [windows] Mostrar en el Explorador de archivos
       *[other] Mostrar en la carpeta
    }
common-save = Guardar
common-save-as-label = Guardar como:
common-trash =
    { $platform ->
        [windows] Papelera de reciclaje
       *[other] Papelera
    }
common-trash-cancelled = Cancelado; no se ha movido nada a la { common-trash }
common-trash-delete-failed = No se ha podido eliminar «{ $name }» ({ common-trash }): { $error }
common-trash-failed = No se ha podido mover a la { common-trash }
common-trash-failed-code = No se ha podido mover a la { common-trash } (error { $code })
common-trash-in-progress = Ya hay una eliminación en curso ({ common-trash })
common-trash-invalid-path = Ruta no válida ({ common-trash })
common-trash-item-changed = El elemento ha cambiado. Vuelve a confirmar la eliminación.
common-trash-mixed = Selecciona por separado los elementos dentro y fuera de .trash/. La eliminación permanente requiere confirmación.
common-trash-move = Mover a la { common-trash }
common-trash-moved-item = Movido a la { common-trash }: { $name }
common-trash-moved-items =
    { $count ->
        [one] Se ha movido { $count } elemento a la { common-trash }
       *[other] Se han movido { $count } elementos a la { common-trash }
    }
common-trash-no-file-manager = El servicio de archivos del sistema no está disponible ({ common-trash })
common-trash-unsupported = No se admite mover a la { common-trash } en esta plataforma
common-trash-workspace-changed = El espacio de trabajo ha cambiado. Vuelve a seleccionar los elementos que quieras eliminar.
common-trash-workspace-moved =
    { $count ->
        [one] Se ha movido { $count } elemento a .trash/ del espacio de trabajo
       *[other] Se han movido { $count } elementos a .trash/ del espacio de trabajo
    }
net-certificate = No se ha podido verificar el certificado del servidor
net-invalid = La respuesta no es válida
net-network = No se ha podido conectar con el servidor
net-proxy = No se ha podido conectar con el servidor proxy
net-proxy-auth = El servidor proxy requiere autenticación
net-server = El servidor ha devuelto un error
net-timeout = Se ha agotado el tiempo de espera de la conexión
workspace-links-confirm-button = Actualizar enlaces
workspace-links-confirm-detail = Se han encontrado { $links } enlace(s) en { $files } nota(s) que hacen referencia a la ruta anterior.
workspace-links-confirm-title = ¿Actualizar los enlaces a «{ $name }»?
## config
config-accent-color-invalid = { $name } debe ser un color hexadecimal #RRGGBB; se ha ignorado
config-auto-save-invalid = { $name } debe ser off, onFocusChange o afterDelay; se ha ignorado
config-bullet-marker-invalid = { $name } debe ser "-", "*" o "+"; se ha ignorado
config-default-extension-invalid = { $name } debe ser "md", "markdown" o "txt"; se ha ignorado
config-default-file-name-invalid = { $name } debe ser "untitled" o "heading"; se ha ignorado
config-drop-file-action-invalid = { $name } debe ser "open", "insertLink" o "ask"
config-drop-folder-invalid = { $name } debe ser ask, add o open; se ha ignorado
config-duplicate-language = «{ $language }» en { $name } hace referencia al mismo idioma que otra entrada; se usa «{ $language }»
config-empty = { $name } está vacío; se ha ignorado
config-eol-invalid = { $name } debe ser "lf" o "crlf"; se ha ignorado
config-export-after-action-invalid = { $name } debe ser "none", "reveal" o "open"; se ha ignorado
config-export-image-scale-invalid = { $name } debe ser "1x", "2x", "3x" o un número de 1 a 3; se ha ignorado
config-external-file-open-invalid = { $name } debe ser "standalone", "new-tab" o "new-window"; se ha ignorado
config-file-icons-invalid = { $name } debe ser "plinth" o "system"; se ha ignorado
config-files-filter-mode-invalid = { $name } debe ser «blacklist» o «whitelist». Se ha ignorado el valor.
config-files-visibility-invalid = { $name } debe ser "all", "supported" o "custom"; se ha ignorado
config-focus-mode-invalid = { $name } debe ser "off", "sentence", "paragraph" o un valor booleano; se ha ignorado
config-front-matter-export-invalid = { $name } debe ser "keep" o "strip"; se ha ignorado
config-front-matter-view-invalid = { $name } debe ser "properties", "source" o "hidden"; se ha ignorado
config-icon-style-invalid = { $name } debe ser "smart", "regular" o "filled"; se ha ignorado
config-image-insert-action-invalid = { $name } debe ser "copy-external", "copy-always" o "keep-path"; se ha ignorado
config-image-path-style-invalid = { $name } debe ser "relative", "dot-slash" o "absolute"; se ha ignorado
config-image-upload-port-invalid = { $name } debe ser un número entero entre 1 y 65535.
config-invalid-json = El archivo de configuración no es un JSON válido; se usan los ajustes predeterminados
config-item-not-string = Los elementos de { $name } deben ser cadenas; se ha ignorado
config-label-content-width = ancho del contenido
config-label-contrast = contraste
config-label-first-line-indent = sangría de primera línea
config-label-font-size = tamaño de fuente
config-label-font-weight = grosor de la fuente del cuerpo del texto
config-label-letter-spacing = espaciado entre letras
config-label-line-height = altura de línea
config-label-lines = número de líneas
config-label-paragraph-spacing = espaciado entre párrafos
config-label-sidebar-transparency = transparencia del cristal
config-label-tab-width = ancho de tabulación
config-label-zoom = zoom
config-language-invalid = { $name } debe ser auto, zh-CN o en-US; se ha ignorado
config-layout-preset-invalid = { $name } debe ser "minimal", "document" o "workbench"; se ha ignorado
config-line-numbers-invalid = { $name } debe ser sparse, all, off o un valor booleano. Se ha ignorado el valor.
config-link-click-invalid = { $name } debe ser "edit" o "open"; se ha ignorado
config-link-update-policy-invalid = { $name } debe ser "always", "ask" o "never"; se ha ignorado
config-math-align-invalid = { $name } debe ser "center" o "left"; se ha ignorado
config-not-array = { $name } debe ser una matriz; se ha ignorado
config-not-bool = { $name } debe ser true o false; se ha ignorado
config-not-integer = { $name } debe ser un número entero (actualmente { $value }); se ha ignorado
config-not-number = { $name } debe ser un número; se ha ignorado
config-not-object = { $name } debe ser un objeto; se ha ignorado
config-not-string = { $name } debe ser una cadena; se ha ignorado
config-option-as-meta-invalid = { $name } debe ser "left", "right", "both" o "none"; se ha ignorado
config-out-of-range = { $setting } está fuera del rango de { $label } ({ $range }); se ha ignorado
config-outline-side-invalid = { $name } debe ser "left" o "right"; se ha ignorado
config-pdf-page-size-invalid = { $name } debe ser "a4", "letter" o "a5"; se ha ignorado
config-project-ignore-failed = Se han guardado los ajustes del espacio de trabajo, pero no se ha podido actualizar .plinth/.gitignore. { $error }
config-project-invalid-json = No es un objeto JSON válido; se ha ignorado
config-project-read-failed = No se ha podido leer ({ $error }); se ha ignorado
config-project-unsupported-key = Se ha ignorado { $key }. La configuración del proyecto solo admite format y algunas opciones de adjuntos de Markdown.
config-read-failed = No se ha podido leer el archivo de configuración ({ $error }); se usan los ajustes predeterminados
config-render-whitespace-invalid = { $name } debe ser none, selection, trailing o all; se ha ignorado
config-root-not-object = El nivel superior del archivo de configuración debe ser un objeto; se usan los ajustes predeterminados
config-shortcut-invalid-key = «{ $key }» en keyboard.shortcuts.{ $name } no es una tecla válida; se ha ignorado
config-shortcut-unknown-command = Comando desconocido «{ $name }» en keyboard.shortcuts; se ha ignorado
config-shortcuts-invalid = { $name } debe ser un objeto cuyos valores sean matrices de teclas; se ha ignorado
config-sort-order-invalid = { $name } debe ser "name-asc", "name-desc", "modified-desc" o "created-desc"; se ha ignorado
config-startup-behavior-invalid = { $name } debe ser "new-file", "restore-folders" o "restore-files-and-folders"; se ha ignorado
config-status-bar-date-format-invalid = { $name } debe ser "relative", "short", "full" o "date"; se ha ignorado
config-status-bar-mode-invalid = { $name } debe ser "hidden", "bar" o "floating"; se ha ignorado
config-surface-invalid = { $name } solo admite "theme", "flat" o "card"; se ha ignorado
config-sync-conflict-policy-invalid = { $name } debe ser "auto-merge" o "always-ask"; se ha ignorado
config-tab-bar-mode-invalid = { $name } debe ser "multi-only" o "always"; se ha ignorado
config-tab-style-invalid = { $name } debe ser "joined" o "pill"; se ha ignorado
config-terminal-position-invalid = { $name } debe ser "bottom" o "right"; se ha ignorado
config-text-direction-invalid = { $name } debe ser "auto", "ltr" o "rtl"; se ha ignorado
config-text-width-invalid = { $name } debe ser standard, wide o full; se ha ignorado
config-theme-invalid = { $name } debe ser auto, dark o light; se ha ignorado
config-title-bar-style-invalid = { $name } debe ser "custom" o "native"; se ha ignorado
config-trash-destination-invalid = { $name } debe ser "system-trash", "workspace-trash" o "permanent"; se ha ignorado
config-tree-menu-style-invalid = { $name } debe ser "note-first" o "file-explorer"; se ha ignorado
config-ui-density-invalid = { $name } debe ser "compact" o "comfortable"; se ha ignorado
config-unknown-key = Ajuste desconocido { $key }; se ha ignorado
config-unknown-language = Idioma desconocido «{ $language }» en { $name }; se ha ignorado
config-update-channel-invalid = { $name } debe ser "stable" o "beta"; se ha ignorado
config-word-count-unit-invalid = { $name } debe ser "words", "characters" o "characters-with-spaces"; se ha ignorado
## editor
editor-bookmark-added = Marcador añadido
editor-bookmark-cleared = { $count ->
        [one] Se ha borrado { $count } marcador
       *[other] Se han borrado { $count } marcadores
    }
editor-bookmark-none = No hay marcadores en este archivo
editor-bookmark-removed = Marcador eliminado
editor-cjk-spacing-clean = El espaciado ya es correcto
editor-cjk-spacing-formatted = Espaciado entre CJK y texto latino ajustado
editor-diff-empty-file = Archivo vacío
editor-diff-identical = Sin diferencias
editor-diff-identical-sides = Ambos lados son idénticos
editor-diff-no-next = Ya estás en el último cambio
editor-diff-no-previous = Ya estás en el primer cambio
editor-diff-unchanged-lines = { $count ->
        [one] { $count } línea sin cambios
       *[other] { $count } líneas sin cambios
    }
editor-disk-conflict-auto-merged = Se han combinado los cambios externos en { $names }
editor-disk-conflict-choose-first = «{ $name }» ha sido modificado por otra aplicación. Elige primero qué versión conservar en el aviso de conflicto de la esquina superior derecha
editor-disk-conflict-compare = Comparar
editor-disk-conflict-compare-title = Comparar: { $name }
editor-disk-conflict-identical = «{ $name }» coincide con la versión del disco; el conflicto se ha resuelto
editor-disk-conflict-keep-both = Conservar ambas
editor-disk-conflict-keep-both-failed = No se ha podido guardar la copia del conflicto: { $error }
editor-disk-conflict-keep-mine = Conservar mis cambios
editor-disk-conflict-kept-both = Tus cambios se han guardado en «{ $name }» y se ha recargado la versión del disco
editor-disk-conflict-kept-mine = Se han conservado tus cambios; el próximo guardado sobrescribirá la versión del disco
editor-disk-conflict-modified = «{ $name }» ha sido modificado por otra aplicación
editor-disk-conflict-modified-detail = Al guardar se sobrescribirá la versión del disco con el contenido de esta ventana. Conviene comparar ambas primero.
editor-disk-conflict-overwrite = Sobrescribir
editor-disk-conflict-reloaded = Se ha recargado «{ $name }»; los cambios no guardados se han descartado
editor-disk-conflict-review-again = Guardado en pausa. Puede que el archivo haya vuelto a cambiar. Compara las versiones antes de guardar.
editor-disk-conflict-side-disk = Versión en el disco
editor-disk-conflict-side-unsaved = Cambios sin guardar
editor-disk-conflict-take-disk = Usar la versión del disco
editor-disk-conflict-took-disk = «{ $name }» usa ahora la versión del disco. Deshaz para recuperar los cambios sin guardar
editor-disk-conflict-took-disk-key = «{ $name }» usa ahora la versión del disco. Pulsa { $key } para recuperar los cambios sin guardar
editor-encoding-big5 = Chino tradicional (Big5)
editor-encoding-binary = Binario
editor-encoding-euc-jp = Japonés (EUC-JP)
editor-encoding-euc-kr = Coreano (EUC-KR)
editor-encoding-gb18030 = Chino simplificado (GB18030)
editor-encoding-gbk = Chino simplificado (GBK)
editor-encoding-koi8-r = Cirílico (KOI8-R)
editor-encoding-lossy = No UTF-8
editor-encoding-mac-roman = Occidental (Mac Roman)
editor-encoding-shift-jis = Japonés (Shift JIS)
editor-encoding-unencodable = «{ $char }» no se puede guardar en { $encoding }; usa «Guardar con codificación» para guardarlo como UTF-8
editor-encoding-windows-1250 = Centroeuropeo (Windows 1250)
editor-encoding-windows-1251 = Cirílico (Windows 1251)
editor-encoding-windows-1252 = Occidental (Windows 1252)
editor-encoding-windows-1253 = Griego (Windows 1253)
editor-encoding-windows-1254 = Turco (Windows 1254)
editor-encoding-windows-1255 = Hebreo (Windows 1255)
editor-encoding-windows-1256 = Árabe (Windows 1256)
editor-encoding-windows-1257 = Báltico (Windows 1257)
editor-encoding-windows-1258 = Vietnamita (Windows 1258)
editor-encoding-windows-874 = Tailandés (Windows 874)
editor-file-no-path = El archivo aún no tiene ruta
editor-file-read-only = El archivo es de solo lectura
editor-find-large-filter = El archivo es demasiado grande para mostrar solo las líneas coincidentes
editor-find-large-multiline = La búsqueda en varias líneas no está disponible en archivos grandes
editor-fold-large = El archivo es demasiado grande para plegarlo
editor-in-place-recovery = { $error }. No se ha podido restaurar el archivo original. Hay una copia disponible en { $path }.
editor-large-cannot-compare = El archivo es demasiado grande para compararlo
editor-large-handed-save = Los archivos grandes no se pueden guardar como administrador
editor-large-identity = El archivo tiene varios enlaces duros o pertenece a otro usuario, y guardar un archivo grande lo reemplaza, lo que rompería los enlaces o cambiaría el propietario
editor-large-no-multi-cursor = El archivo es demasiado grande para la búsqueda con varios cursores
editor-large-original-truncated = No se ha podido leer el archivo original o se ha truncado; el contenido está incompleto
editor-large-utf8-only = El archivo es demasiado grande; solo se puede abrir como UTF-8
editor-large-whole-file = El archivo es demasiado grande para realizar esta operación en todo el archivo
editor-line-show-whole = Mostrar línea completa
editor-line-truncated = … Línea demasiado larga; se muestran los primeros { $count } caracteres
editor-merge-after = Borrador tras la combinación
editor-merge-before = Borrador antes de la combinación
editor-merge-review = Revisar cambios
editor-merge-stale = El documento o la comparación han cambiado. Se ha cancelado la acción.
editor-merge-title = { $name } · Cambios externos
editor-merge-undo = Deshacer combinación
editor-merge-undo-detail = Al deshacer se restaura tu borrador. El archivo en disco no cambia.
editor-moved-while-saving = El archivo se ha movido mientras se estaba guardando
editor-no-comment = { $language } no tiene sintaxis de comentarios
editor-no-match = Sin coincidencias
editor-no-open-file = Ningún archivo abierto
editor-no-other-match = No hay más coincidencias
editor-open-anyway = Abrir como texto
editor-open-binary = Este archivo es binario y no se puede abrir
editor-open-in-browser = Ver en el navegador
editor-open-too-large = El archivo es demasiado grande ({ $size } MB); el límite es { $limit } GB
editor-open-with-default-app = Abrir con la aplicación predeterminada
editor-original-changed = Otro programa ha modificado el archivo en el disco después de abrirlo
editor-paste-cannot-copy = No se puede copiar este elemento
editor-paste-clipboard-empty = El portapapeles está vacío
editor-paste-clipboard-unavailable = No se ha podido escribir en el portapapeles del sistema
editor-paste-copied-item = Se ha copiado «{ $name }»
editor-paste-copied-items = { $count ->
        [one] Se ha copiado { $count } elemento
       *[other] Se han copiado { $count } elementos
    }
editor-paste-copy-failed = No se ha podido copiar «{ $name }»: { $error }
editor-paste-copy-name = { $stem } copia{ $ext }
editor-paste-copy-name-numbered = { $stem } copia { $number }{ $ext }
editor-paste-cut-item = Se ha cortado «{ $name }»
editor-paste-cut-items = { $count ->
        [one] Se ha cortado { $count } elemento
       *[other] Se han cortado { $count } elementos
    }
editor-paste-failed = No se ha podido pegar «{ $name }»: { $error }
editor-paste-image-markdown-only = Las imágenes solo se pueden pegar en archivos Markdown o en el árbol de archivos
editor-paste-image-save-failed = No se ha podido guardar la imagen: { $error }
editor-paste-image-save-first = Guarda el documento antes de pegar una imagen
editor-paste-into-itself = No se puede copiar un elemento dentro de sí mismo
editor-places-bookmarks = Marcadores
editor-places-bookmarks-count = { $count ->
        [one] { $count } marcador
       *[other] { $count } marcadores
    }
editor-places-no-match = No hay ubicaciones que coincidan
editor-preview-failed = No se ha podido mostrar la vista previa: { $reason }
editor-process-cancelled = Cancelado
editor-process-timeout = Tiempo de espera agotado
editor-process-too-large = Demasiada salida
editor-read-file-failed = No se ha podido leer «{ $name }»: { $error }
editor-reading = Leyendo «{ $name }»…
editor-reading-failed = No se ha podido cargar «{ $name }»
editor-reading-progress = Leyendo «{ $name }»… { $percent } %
editor-readonly-all = Todos los archivos están configurados como solo lectura
editor-readonly-binary = Archivo binario; abierto como solo lectura
editor-readonly-locked = El archivo está configurado como solo lectura
editor-readonly-long-lines = El archivo tiene líneas de más de 16 MB; abierto como solo lectura
editor-readonly-not-utf8 = El archivo no está codificado en UTF-8; abierto como solo lectura
editor-readonly-pending = El archivo aún no se ha leído
editor-readonly-previewing = Vista previa activa; cambia al código fuente para editar
editor-readonly-tab = Esta pestaña es de solo lectura
editor-readonly-unsupported = No se puede previsualizar ni editar el archivo
editor-replace-all-gave-up = La expresión regular ha hecho demasiados retrocesos en algunas líneas y los resultados están incompletos; no se puede reemplazar todo
editor-replace-all-pending = La búsqueda aún no ha terminado; vuelve a intentar Reemplazar todo en un momento
editor-replace-all-too-many = Hay más de 10 000 coincidencias; no se puede reemplazar todo
editor-replace-none = No hay coincidencias para reemplazar
editor-replace-too-long = El texto coincidente es demasiado largo para reemplazarlo
editor-replaced = { $count ->
        [one] Se ha reemplazado { $count } coincidencia
       *[other] Se han reemplazado { $count } coincidencias
    }
editor-retry = Reintentar
editor-selection-copied = Selección copiada
editor-selection-too-large-to-copy = La selección supera los { $size } MB y no se puede copiar
editor-selection-too-large-to-edit = La selección supera los 16 MB y no se puede editar
editor-show-source = Mostrar código fuente
editor-size-bytes = { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }
editor-symbol-function = Función
editor-symbol-heading = Título
editor-symbol-method = Método
editor-symbol-module = Módulo
editor-symbol-section = Sección
editor-symbol-type = Tipo
editor-symbol-variable = Variable
editor-table-formatted = Tabla alineada
editor-temp-file-failed = No se ha podido crear un archivo temporal
editor-too-many-cursors = Demasiados cursores; se han conservado solo { $count }
editor-too-many-matches = Demasiadas coincidencias; se han seleccionado solo las primeras { $count }
editor-unreadable-failed = Error de lectura ({ $error })
editor-unreadable-not-found = El archivo no existe
editor-unreadable-permission = No tienes permiso para leer el archivo
editor-unsupported-binary = Archivo binario o codificación de texto no compatible ({ $size }); no se puede mostrar una vista previa
editor-unsupported-docx = Documento de Word
editor-unsupported-docxml = Documento DocxXML
editor-unsupported-epub = Libro EPUB
editor-unsupported-image = Imagen
editor-unsupported-pdf = Documento PDF
editor-unsupported-too-large = El archivo es demasiado grande ({ $size } GB, límite { $limit } GB) para mostrar una vista previa
editor-unsupported-unreadable = { $reason }; no se puede mostrar una vista previa
editor-unsupported-workbook = Libro de trabajo
editor-welcome-find-in-files = Buscar en archivos
editor-welcome-go-to-file = Ir al archivo
editor-welcome-new-file = Nueva nota
editor-welcome-open = Abrir archivo o carpeta
editor-welcome-open-file = Abrir archivo
editor-welcome-open-folder = Abrir carpeta
editor-welcome-settings = Configuración
editor-welcome-toggle-sidebar = Mostrar u ocultar barra lateral
editor-word-wrap-off = Ajuste de línea desactivado
editor-word-wrap-on = Ajuste de línea activado
editor-word-wrap-on-large = El archivo es demasiado grande para el ajuste de línea
editor-word-wrap-on-pending = Ajuste de línea activado (modo de archivo grande)
editor-word-wrap-on-table = Las tablas alineadas por columnas no admiten ajuste de línea
source-fence-preview = Previsualizar diagrama de Mermaid
source-fold-tip-fence = Bloque de código · { $lines ->
        [one] { $lines } línea
       *[other] { $lines } líneas
    }
source-fold-tip-fence-lang = Bloque de código en { $lang } · { $lines ->
        [one] { $lines } línea
       *[other] { $lines } líneas
    }
source-fold-tip-frontmatter = Propiedades del documento · { $lines ->
        [one] { $lines } línea
       *[other] { $lines } líneas
    }
source-fold-tip-heading = Sección: { $lines ->
        [one] { $lines } línea
       *[other] { $lines } líneas
    } · { $words ->
        [one] { $words } palabra
       *[other] { $words } palabras
    }
source-folded-lines = { $count ->
        [one] { $count } línea
       *[other] { $count } líneas
    }
source-preview-esc-hint = Pulsa Esc para cerrar
source-preview-image = Vista previa de la imagen
source-preview-link = Vista previa del enlace
source-preview-math = Vista previa de la fórmula
source-preview-mermaid = Vista previa de Mermaid
source-table-align-tip = Dar formato y alinear la tabla
source-table-col = Col. { $col }
source-table-col-named = Col. { $col } · { $name }
spell-check-clean = No se han encontrado errores ortográficos
spell-check-found = { $count ->
        [one] Se ha encontrado { $count } error ortográfico
       *[other] Se han encontrado { $count } errores ortográficos
    }
upload-image-busy = Ya se está subiendo una imagen…
upload-image-cancelled = Se han detenido las subidas en cola. Las solicitudes ya enviadas aún pueden completarse.
upload-image-confirm = ¿Subir { $files ->
        [one] { $files } imagen
       *[other] { $files } imágenes
    } ({ $size }) y actualizar { $refs ->
        [one] { $refs } referencia
       *[other] { $refs } referencias
    }?
upload-image-copy = Copiar enlaces
upload-image-copy-failed = No se han podido copiar los enlaces de las imágenes.
upload-image-details = Ver resultados
upload-image-document = Abre un documento Markdown editable, guardado en este equipo y de hasta 8 MiB.
upload-image-finalization = Imagen enviada. Comprueba el procesamiento final en PicList.
upload-image-include = ¿Incluir «{ $name }»?
upload-image-invalid = El servicio de subida no ha devuelto un enlace HTTPS válido a la imagen.
upload-image-keep = Incluir
upload-image-limit = Revisa la carpeta del documento. En cada subida se admiten hasta 100 imágenes, 128 MiB en total y 1.000 referencias locales.
upload-image-none = No hay imágenes locales aptas. Solo se admiten imágenes en línea de Markdown e imágenes HTML con un único origen. { $skipped }
upload-image-not-verified = El servicio de alojamiento ha devuelto un enlace. Plinth no lo ha abierto ni ha comprobado si es de acceso público.
upload-image-policy = { $names }. Se enviarán copias de las imágenes a { $destination }. Los originales permanecerán en este equipo. Deshacer solo restaura el documento. { $skipped }
upload-image-preview-off = La vista previa de imágenes remotas está desactivada.
upload-image-rejected = Se ha rechazado la subida. Revisa los ajustes del alojamiento de imágenes.
upload-image-retry = Reintentar subidas fallidas
upload-image-scan = Comprobando las imágenes de este documento…
upload-image-select = Elegir una a una…
upload-image-send = Subir
upload-image-sending = Subiendo { $name } ({ $index }/{ $total })…
upload-image-skip = Omitir
upload-image-skipped = Se han omitido referencias no disponibles o fuera del ámbito permitido ({ $unavailable }), formatos no compatibles ({ $unsupported }) y archivos de más de 20 MiB ({ $oversized }).
upload-image-source = Comprueba si el archivo ha cambiado, el formato de la imagen y los permisos de lectura.
upload-image-stale = El archivo o la referencia ha cambiado. El enlace se ha dejado intacto.
upload-image-stopped = Se ha detenido la subida. No se ha modificado ningún enlace.
upload-image-summary = Imágenes subidas: { $sent }/{ $total }. Referencias actualizadas: { $count }/{ $refs }.
upload-image-test-confirm = Se enviará una imagen de ejemplo a { $destination }. El servicio de alojamiento podría conservarla de forma permanente.
upload-image-test-title = ¿Subir una imagen de ejemplo?
upload-image-tested = Se ha recibido un enlace de imagen de { $host }
upload-image-testing = Probando la subida…
upload-image-unavailable = No se puede conectar con el servicio de subida local. Revisa la aplicación y el puerto.
upload-image-unknown = Se desconoce el resultado. Comprueba el alojamiento de imágenes antes de volver a intentarlo.
## git
editor-process-no-stdout = No se pudo obtener la salida estándar
git-branch-no-upstream = «{ $name }» no tiene rama upstream
git-compare-no-fork = No se encontró ningún punto de bifurcación entre las dos ramas
git-conflict-accept-both = Aceptar ambos
git-conflict-accept-current = Aceptar actual
git-conflict-accept-incoming = Aceptar entrante
git-file-outside-repository = El archivo no está en un repositorio Git
git-go-to-unresolved = No hay ningún commit, rama ni etiqueta coincidente
git-list-separator = { ", " }
git-no-remote = No hay ningún repositorio remoto configurado
git-not-a-repository = La carpeta actual no es un repositorio Git
git-operation-cherry-pick = Cherry-Pick
git-operation-merge = Fusión
git-operation-rebase = Rebase
git-operation-revert = Reversión
git-output-exit-code = Código de salida: { $code }
git-output-no-exit-code = Sin código de salida
git-patch-merge = Git no genera parches para commits de fusión
git-push-no-remote = Este repositorio no tiene ningún repositorio remoto configurado
git-rebase-has-merges = Hay commits de fusión posteriores a este commit, por lo que no se puede reescribir su historial
git-rebase-moved = La rama actual ha cambiado mientras tanto. Inténtalo de nuevo
git-rebase-not-on-branch = Este commit no está en la rama actual
git-run-failed = Git ha fallado
git-run-spawn-failed = No se pudo ejecutar Git ({ $error })
git-stash-gone = Este stash ya no existe
git-stash-too-many = Se han seleccionado demasiados archivos para guardar en stash de una vez en Windows. Selecciona carpetas completas o hazlo en varias partes.
git-status-unreadable = No se pudo leer la salida de git status
git-trust-config-unreadable = No se pudo leer la configuración del repositorio
git-trust-required = Este repositorio ejecuta programas automáticamente durante las operaciones de Git ({ $commands }). Confía primero en el repositorio
git-unavailable-no-developer-tools = Las herramientas de línea de comandos para desarrolladores no están instaladas
git-unavailable-not-found = No se encontró el programa Git configurado «{ $program }». Comprueba la ruta del ejecutable
git-unavailable-not-installed = No se encontró Git. Instala Git o especifica la ruta de su ejecutable
git-worktree-copy-failed = No se pudo copiar «{ $path }»: { $error }
git-worktree-copy-invalid-glob = Patrón no válido «{ $glob }» en git.worktreeCopy: { $error }
## menu
menu-add-bookmark = Añadir marcador
menu-always-on-top = Siempre encima
menu-app-about = Acerca de
menu-app-hide = Ocultar { $app }
menu-app-hide-others = Ocultar otros
menu-app-quit = Salir de { $app }
menu-app-quit-keep-windows = Salir y conservar las ventanas
menu-app-services = Servicios
menu-app-show-all = Mostrar todo
menu-auto-correct-spelling = Corregir ortografía automáticamente
menu-auto-pair-brackets = Emparejar corchetes y comillas automáticamente
menu-auto-pair-cjk-quotes = Emparejar corchetes y comillas CJK automáticamente
menu-auto-space-cjk = Añadir espacios entre CJK y texto latino
menu-auto-space-cjk-typing = Añadir espacios entre CJK y texto latino al escribir
menu-auto-typography-group = Tipografía automática
menu-callout-caution = Precaución
menu-callout-group = Cuadro destacado
menu-callout-important = Importante
menu-callout-note = Nota
menu-callout-tip = Consejo
menu-callout-warning = Advertencia
menu-check-spelling-now = Revisar documento ahora
menu-check-spelling-while-typing = Revisar ortografía al escribir
menu-check-updates = Buscar actualizaciones…
menu-cjk-markdown-shortcuts = Atajos de Markdown para CJK
menu-clear-formatting = Borrar formato
menu-clear-read-only = Quitar solo lectura
menu-clear-read-only-all = Quitar solo lectura de todos
menu-close-saved-tabs = Cerrar pestañas guardadas
menu-close-tabs-left = Cerrar pestañas a la izquierda
menu-close-tabs-right = Cerrar pestañas a la derecha
menu-code-and-math-group = Código y fórmulas
menu-command-palette = Paleta de comandos…
menu-compare-selected = Comparar archivos seleccionados
menu-copied-path = Ruta copiada
menu-copied-reference = Se ha copiado { $reference }
menu-copied-relative-path = Ruta relativa copiada
menu-copy-as-group = Copiar como
menu-copy-file-path = Copiar ruta del archivo
menu-copy-reference-unsaved = El archivo no se ha guardado y no tiene ruta
menu-current-date = Fecha y hora actuales
menu-demote-heading = Disminuir nivel de encabezado
menu-detect-language = Detectar por nombre de archivo
menu-duplicate = Duplicar
menu-edit = Editar
menu-editor-options-group = Opciones del editor y del código fuente
menu-encoding-group = Codificación
menu-ensure-final-newline = Asegurar salto de línea final al guardar
menu-export-group = Exportar
menu-export-last = Exportar con la última configuración
menu-export-settings = Configuración de exportación…
menu-file = Archivo
menu-file-location-group = Ubicación y ruta del archivo
menu-filter-no-match = Sin coincidencias
menu-find-and-jump-group = Buscar e ir a
menu-focus-mode-group = Modo de enfoque
menu-focus-paragraph = Enfocar párrafo
menu-focus-sentence = Enfocar frase
menu-fold-group = Plegado
menu-footnote = Nota al pie
menu-format = Formato
menu-fullscreen = Entrar o salir de pantalla completa
menu-heading-group = Encabezado
menu-help = Ayuda
menu-hide-markdown-syntax = Ocultar sintaxis de Markdown
menu-horizontal-rule = Línea horizontal
menu-image-global-settings = Configuración de imágenes…
menu-image-group = Imagen
menu-image-original-size = Tamaño original
menu-image-size = Tamaño de imagen
menu-import-group = Importar
menu-indent-size = Tamaño de sangría
menu-inline-math = Fórmula en línea
menu-insert-group = Insertar
menu-insert-paragraph-above = Insertar párrafo arriba
menu-insert-paragraph-below = Insertar párrafo abajo
menu-layout-preset-document = Documento
menu-layout-preset-group = Preajuste de diseño
menu-layout-preset-minimal = Minimalista
menu-layout-preset-workbench = Área de trabajo
menu-line-ending-group = Finales de línea
menu-line-ops-group = Línea y bloque
menu-link-group = Enlace
menu-list-and-task-group = Listas y tareas
menu-markdown-code-line-numbers = Mostrar números de línea en bloques de código
menu-markdown-line-numbers = Mostrar números de línea
menu-markdown-reference = Referencia de Markdown
menu-move-to = Mover a…
menu-move-to-trash = Mover a la Papelera
menu-new-base = Nueva base de datos
menu-new-file = Nuevo archivo…
menu-new-folder = Nueva carpeta…
menu-new-note-from-selection = Nueva nota a partir de la selección
menu-open-file = Abrir archivo…
menu-open-group = Abrir este grupo de carpetas
menu-open-image = Abrir imagen en una nueva pestaña
menu-open-in-new-window = Abrir en una ventana nueva
menu-open-in-standalone-window = Abrir en una ventana independiente
menu-open-in-terminal = Abrir en la terminal
menu-open-link = Abrir enlace
menu-open-recent-in-new-window = Abrir «{ $name }» en una ventana nueva
menu-page-setup = Configurar página…
menu-paste-from-group = Pegar desde
menu-paste-plain = Pegar como texto sin formato
menu-print = Imprimir…
menu-privacy = Privacidad
menu-promote-heading = Aumentar nivel de encabezado
menu-quick-start = Inicio rápido
menu-quit = Salir
menu-read-only = Solo lectura
menu-recent-group = Abrir reciente
menu-remove-bookmark = Quitar marcador
menu-remove-folder = Quitar de la ventana
menu-rename-group = Renombrar este grupo de carpetas…
menu-reopen-with-encoding = Volver a abrir con codificación
menu-report-issue = Informar de un problema…
menu-reveal-in-tree = Mostrar en el árbol de archivos
menu-save-with-encoding = Guardar con codificación
menu-search-commands = Buscar comandos…
menu-search-dismiss = Quitar de los resultados
menu-set-read-only = Marcar como solo lectura
menu-set-read-only-all = Marcar todos como solo lectura
menu-settings = Configuración…
menu-shortcut-change = Cambiar atajo…
menu-shortcut-remove = Quitar atajo
menu-shortcut-reset = Restablecer valor predeterminado
menu-sidebar = Barra lateral
menu-smart-dashes = Guiones inteligentes
menu-smart-punctuation-group = Puntuación inteligente
menu-smart-quotes = Comillas inteligentes
menu-source-mode = Modo de código fuente
menu-spell-add-dictionary = Añadir al diccionario
menu-spell-check-group = Revisión ortográfica
menu-spell-no-suggestions = Sin sugerencias ortográficas
menu-status-bar = Barra de estado
menu-switch-installed-theme = Cambiar tema instalado
menu-tab-pin = Fijar pestaña
menu-tab-size = Tamaño de tabulación
menu-tab-unpin = Desfijar pestaña
menu-table = Tabla
menu-table-align = Alineación
menu-table-align-center = Centrar
menu-table-align-left = Alinear a la izquierda
menu-table-align-right = Alinear a la derecha
menu-table-copy-column = Copiar columna
menu-table-copy-row = Copiar fila
menu-table-copy-table = Copiar tabla
menu-table-cut-column = Cortar columna
menu-table-cut-row = Cortar fila
menu-table-insert-column-left = Insertar columna a la izquierda
menu-table-insert-column-right = Insertar columna a la derecha
menu-table-insert-row-above = Insertar fila arriba
menu-table-insert-row-below = Insertar fila abajo
menu-table-move-col-left = Mover a la izquierda
menu-table-move-col-right = Mover a la derecha
menu-table-move-row-down = Mover fila abajo
menu-table-move-row-up = Mover fila arriba
menu-table-reset-widths = Restablecer anchos de columna
menu-table-select-table = Seleccionar tabla
menu-table-sort-asc = Ordenar de forma ascendente
menu-table-sort-desc = Ordenar de forma descendente
menu-tabs-and-splits = Pestañas y paneles divididos
menu-task-list = Lista de tareas
menu-terminal-clear = Limpiar terminal
menu-terminal-close = Cerrar terminal
menu-terminal-copy-command = Copiar comando
menu-terminal-copy-output = Copiar salida
menu-terminal-maximize = Maximizar panel
menu-terminal-rerun = Volver a ejecutar
menu-text-replacements = Reemplazos de texto
menu-text-width = Ancho del texto
menu-theme-group = Tema
menu-toc = Índice
menu-toggle-task = Cambiar estado de la tarea
menu-transform-text-group = Transformar texto
menu-tree-collapse-all = Contraer todas las carpetas
menu-tree-copy-as-group = Copiar como
menu-tree-copy-as-html = HTML
menu-tree-copy-as-plain-text = Texto sin formato
menu-tree-copy-as-rich-text = Texto enriquecido
menu-tree-copy-note-link = Copiar enlace de la nota
menu-tree-duplicate-note = Duplicar nota
menu-tree-file-ops-group = Archivo y ruta
menu-tree-locate = Mostrar archivo actual
menu-tree-merge-notes = Combinar notas seleccionadas
menu-tree-open-split-right = Abrir a la derecha
menu-tree-pin-note = Fijar
menu-tree-unpin-note = Desfijar
menu-underline = Subrayado
menu-upload-image = Subir imagen…
menu-view = Ver
menu-width-convert = Conversión de ancho completo / medio ancho
menu-window = Ventana
menu-window-bring-all-to-front = Traer todo al frente
menu-window-minimize = Minimizar
menu-window-zoom = Zoom
menu-yaml-front-matter = Encabezado YAML
print-failed = Error al imprimir: { $error }
print-preparing = Preparando el PDF para imprimir…
print-ready = Se ha abierto el PDF de impresión en el visor del sistema
print-web-unsupported = No se admite la impresión desde la vista previa del navegador
## plugins
catalog-active = Instalada { $version }
catalog-all = Todas
catalog-all-installed = Todas las extensiones coincidentes están instaladas
catalog-community = Comunidad
catalog-current = No hay actualizaciones disponibles
catalog-discover = Descubrir
catalog-empty = Todavía no hay extensiones en esta categoría
catalog-icons = Iconos
catalog-installed = Instaladas
catalog-invalid = El catálogo de extensiones o el archivo no pasaron la verificación. Actualiza y vuelve a intentarlo.
catalog-language-coverage = Paquete de idioma · { $translated } de { $total } mensajes traducidos
catalog-languages = Paquetes de idioma
catalog-more-icons = Obtener más iconos…
catalog-more-languages = Obtener más paquetes de idioma…
catalog-more-themes = Obtener más temas…
catalog-network = No se pudo descargar el catálogo ni el paquete desde GitHub. Comprueba tu conexión y vuelve a intentarlo.
catalog-no-match = No hay extensiones coincidentes
catalog-official = Oficial
catalog-refresh = Actualizar
catalog-requires = Requiere Plinth { $version } o posterior
catalog-reveal = Mostrar en carpeta
catalog-search = Buscar extensiones
catalog-source = Catálogo de DEEIX-AI en GitHub. Las búsquedas se quedan en este dispositivo.
catalog-store = Tienda de extensiones
catalog-themes = Temas
catalog-updates = Actualizaciones
config-json-bad-escape = secuencia de escape no válida en una cadena
config-json-bad-number = número no válido
config-json-expected-colon = se esperaban dos puntos después de la clave
config-json-expected-comma-brace = se esperaba una coma o una llave de cierre
config-json-expected-comma-bracket = se esperaba una coma o un corchete de cierre
config-json-expected-key = se esperaba una clave entre comillas
config-json-expected-value = se esperaba un valor
config-json-too-deep = el anidamiento es demasiado profundo
config-json-trailing = contenido inesperado después del final del documento
config-json-unclosed-comment = el comentario de bloque no está cerrado
config-json-unclosed-string = la cadena no tiene comillas de cierre
config-plugin-bad-id = { $key } es { $value }; se esperaban solo letras minúsculas, dígitos, "-" y "_"
config-plugin-bad-key = { $key } es { $value }; se esperaba una letra seguida de letras, dígitos, ".", "-" o "_"
config-plugin-bad-language = { $key } es { $value }; se esperaba un identificador de idioma con letras minúsculas, dígitos, ".", "-" y "_" que no termine en "."
config-plugin-bad-path = { $key } es { $value }; se esperaba una ruta dentro de la carpeta del complemento, separada por "/", sin segmentos vacíos, "." ni "..", y sin nombres ni caracteres que Windows no permite
config-plugin-bad-plugin-id = { $key } es { $value }; se esperaban letras minúsculas, dígitos, ".", "-" y "_", que no termine en "." y que no sea un nombre reservado por Windows
config-plugin-bad-version = { $key } es { $value }; se esperaba una versión semántica como "1.2.0"
config-plugin-dotted-id = { $key } es { $value }, pero los identificadores de comando y de diálogo no pueden contener ".". Usa "-" o "_" en su lugar
config-plugin-duplicate = { $key } incluye { $value } más de una vez
config-plugin-duplicate-key = { $key } aparece más de una vez; solo se usa el último
config-plugin-empty = { $key } no puede estar vacío
config-plugin-entry = { $field }[{ $index }]: { $reason }
config-plugin-entry-named = { $field }[{ $index }] ({ $name }): { $reason }
config-plugin-expect-array = un array
config-plugin-expect-object = un objeto
config-plugin-expect-string = una cadena
config-plugin-expect-strings = un array de cadenas
config-plugin-expect-text = una cadena no vacía
config-plugin-in-file = { $file }: { $reason }
config-plugin-key = "{ $key }"
config-plugin-key-taken = { $key } es { $value }, que ya usa un ajuste o entrada anterior
config-plugin-list-or = { $head } o { $last }
config-plugin-list-separator = { ", " }
config-plugin-locale-blank = La traducción de { $key } está en blanco, así que se muestra la referencia en su lugar
config-plugin-locale-missing-key = Falta la clave de idioma: { $key }
config-plugin-missing = falta el campo obligatorio { $key }
config-plugin-missing-file = { $key } indica { $value }, que no existe en la carpeta del complemento
config-plugin-not-one-of = { $key } es { $value }; se esperaba { $values }
config-plugin-root-not-object = El nivel superior de plugin.json debe ser un objeto
config-plugin-syntax = plugin.json no es JSONC válido en la línea { $line }, columna { $column }: { $reason }
config-plugin-the-entry = la entrada
config-plugin-type = { $key } debe ser { $expected }
config-plugin-unknown-key = se ignora la clave desconocida { $key }; se esperaba una de: { $values }
config-plugin-unknown-key-suggest = se ignora la clave desconocida { $key }; ¿querías decir "{ $suggestion }"?
format-command-unclosed-double-quote = Comilla doble sin cerrar en el comando
format-command-unclosed-single-quote = Comilla simple sin cerrar en el comando
plugin-already-installed = { $id } ya está instalado. Elige «Actualizar» en su tarjeta para reemplazarlo.
plugin-asset-icons = Iconos de archivo
plugin-asset-themes = Temas de color
plugin-backup-source = Copia de seguridad local
plugin-change-error = No se pudo completar la operación de la extensión
plugin-choose-install = Instalar manualmente…
plugin-choose-update = Actualizar…
plugin-directory-mismatch = La carpeta del complemento debe llamarse { $id }.
plugin-install = Instalar
plugin-installed = Se ha instalado { $id }
plugin-manager = Gestionar extensiones
plugin-no-supported-assets = Este complemento no tiene recursos compatibles con esta versión de Plinth.
plugin-nothing-supported = { $id } no contiene recursos compatibles con esta versión de Plinth.
plugin-off-detail = Activa las extensiones para abrir la carpeta de extensiones, instalarlas o recargarlas.
plugin-processing = Procesando complemento…
plugin-remove = Quitar
plugin-removed = Se ha quitado { $id } y se ha guardado una copia de seguridad local
plugin-removed-note = Quitado · Disponible para reinstalar desde una copia de seguridad local
plugin-resource-mode = Instala temas, iconos de archivos e idiomas de la interfaz. Las extensiones solo proporcionan recursos y no pueden ejecutar programas.
plugin-resources = No requiere programas locales
plugin-restore = Restaurar copia de seguridad…
plugin-review-stale = { $id } cambió durante la revisión. Vuelve a cargar y selecciona el paquete de nuevo.
plugin-source-folder = Carpeta
plugin-source-zip = Archivo ZIP
plugin-state-save-failed = La configuración de la extensión ha cambiado o no se ha podido guardar. Se ha vuelto a cargar la configuración. Revísala e inténtalo de nuevo.
plugin-unsupported-resource = El modo de recursos no admite { $field }.
plugin-update = Actualizar
plugin-update-id-mismatch = Elige un paquete para { $expected }. El paquete seleccionado tiene el ID { $found }.
## preview
base-col-hide = Ocultar columna
base-col-move-left = Mover columna a la izquierda
base-col-move-right = Mover columna a la derecha
base-embed-more =
    { $count ->
        [one] +{ $count } nota más
       *[other] +{ $count } notas más
    }
base-embed-not-found = No se encontró el archivo Base referenciado
base-embed-open = Abrir
base-empty = No hay notas que coincidan
base-filter = Filtrar
base-filter-add = + Añadir filtro
base-filter-all = Todas
base-filter-any = Cualquiera
base-filter-clear = Limpiar
base-filter-empty = No hay filtros en esta vista; añade uno abajo
base-filter-match = Cumplir
base-filter-placeholder = Filtrar filas…
base-filter-value-placeholder = Valor…
base-group-by = Agrupar
base-group-empty = (Vacío)
base-group-none = Sin agrupar
base-item-count =
    { $count ->
        [one] { $count } elemento
       *[other] { $count } elementos
    }
base-new-note = + Nueva
base-op-contains = contiene
base-op-gt = >
base-op-gte = ≥
base-op-in-folder = en la carpeta
base-op-is = es
base-op-is-empty = está vacío
base-op-is-not = no es
base-op-is-not-empty = no está vacío
base-op-lt = <
base-op-lte = ≤
base-op-not-contains = no contiene
base-parse-error = No se puede analizar el archivo Base
base-properties = Propiedades
base-sort-asc = Orden ascendente
base-sort-clear = Restablecer orden
base-sort-desc = Orden descendente
base-summary = Resumen
base-summary-average = Promedio
base-summary-checked = Marcados
base-summary-count = Recuento
base-summary-empty = Vacíos
base-summary-filled = No vacíos
base-summary-max = Máx.
base-summary-median = Mediana
base-summary-min = Mín.
base-summary-none = Ninguno
base-summary-range = Rango
base-summary-sum = Suma
base-summary-unchecked = Sin marcar
base-summary-unique = Únicos
base-untitled = Sin título
base-view-cards = Vista de tarjetas
base-view-delete = Eliminar vista
base-view-duplicate = Duplicar vista
base-view-list = Vista de lista
base-view-table = Vista de tabla
popover-cancel = Cancelar
popover-link-apply = Aplicar
popover-link-copied = Enlace copiado
popover-link-remove = Quitar enlace
popover-link-text = Texto
popover-link-title = Editar enlace
popover-link-url = URL
popover-math-apply = Aplicar
popover-math-latex = LaTeX
popover-math-placeholder = Introduce una expresión LaTeX…
popover-math-title = Editar fórmula
preview-browser-failed = No se pudo abrir el navegador: { $error }
preview-browser-open = Abrir en el navegador
preview-browser-unsaved = Abierto en el navegador. Muestra la última versión guardada; tienes cambios sin guardar.
preview-callout-plain = Cita normal
preview-code-copied = Código copiado
preview-docx-chart = Gráfico
preview-docx-chart-category = Categoría
preview-docx-chart-series =
    { $count ->
        [one] { $count } serie: { $names }
       *[other] { $count } series: { $names }
    }
preview-docx-chart-titled = Gráfico: { $title }
preview-docx-comment = Comentario ({ $author }):
preview-docx-image-unsupported = La imagen «{ $name }» está en formato { $format } y no se puede previsualizar
preview-docx-invalid = No es un archivo docx válido
preview-docx-too-large = El archivo es demasiado grande
preview-docx-unsupported = No se admiten archivos docx cifrados ni en formato zip64
preview-epub-chapter-damaged = No se puede leer «{ $name }»: el archivo está dañado
preview-epub-drm = No se pueden previsualizar los libros protegidos con DRM
preview-epub-invalid = No es un archivo EPUB válido
preview-epub-too-large = El archivo es demasiado grande
preview-epub-unsupported = No se admiten archivos EPUB cifrados ni en formato zip64
preview-html-static = Vista previa de HTML estático
preview-image-bitmap-header-unknown = Encabezado de mapa de bits no reconocido
preview-image-bmp-compressed = No se admiten archivos BMP comprimidos
preview-image-bmp-depth-unsupported = No se admiten archivos BMP de { $bits } bits
preview-image-decode-failed = No se puede descodificar la imagen ({ $error })
preview-image-dimensions-too-large = { $width } × { $height }, dimensiones demasiado grandes
preview-image-empty = La imagen está vacía
preview-image-format-unknown = Formato de imagen no reconocido
preview-image-format-unsupported = Formato de imagen no compatible
preview-image-icon-empty = El icono no contiene imágenes
preview-image-no-frames = La imagen no contiene fotogramas
preview-image-not-regular-file = No es un archivo normal
preview-image-palette-incomplete = La paleta está incompleta
preview-image-palette-unexpanded = La paleta no está expandida
preview-image-preview = Previsualizar imagen
preview-image-size-mismatch = El tamaño descodificado no coincide con el declarado
preview-image-size-unreadable = No se pueden leer las dimensiones de la imagen
preview-image-too-large = La imagen es demasiado grande
preview-image-truncated = El archivo está incompleto
preview-image-width-invalid = Ancho no válido
preview-json-fit = Ajustar a la ventana
preview-json-limit = Este JSON supera los límites de vista previa del grafo. Usa la vista de código fuente.
preview-json-loading = Generando grafo JSON…
preview-json-syntax = Se esperaba JSON válido en la línea { $line }, columna { $column }
preview-markdown-cache-folder-invalid = Carpeta de caché no válida
preview-markdown-code-plain = Texto sin formato
preview-markdown-diagram-collapse = Mostrar menos
preview-markdown-diagram-expand = Mostrar todo
preview-markdown-download-failed = Error al descargar
preview-markdown-embed-choose = Elige una nota coincidente
preview-markdown-embed-loading = Buscando nota
preview-markdown-embed-missing = No se encontró la nota
preview-markdown-embed-root = Raíz del espacio de trabajo
preview-markdown-heading-not-found = Este encabezado no está en el documento
preview-markdown-image-alt = Imagen
preview-markdown-large-source = Se ha cambiado al modo de código fuente porque el documento es demasiado grande o complejo para la vista previa.
preview-markdown-layout-loading = Maquetando Markdown… { $percent } %
preview-markdown-link-ambiguous = Más de una nota tiene este nombre. Incluye la carpeta en el enlace.
preview-markdown-link-file-not-found = No se encontró el archivo enlazado
preview-markdown-link-hint = Mantén { $key } y haz clic en el enlace, o haz clic aquí para abrirlo
preview-markdown-link-open-failed = No se pudo abrir el enlace: { $error }
preview-markdown-section-badge = H{ $level } · { $count ->
        [one] { $count } bloque
       *[other] { $count } bloques
    }
preview-mermaid-error-empty = El código fuente del diagrama está vacío
preview-mermaid-error-limit = El diagrama supera el límite de tamaño de la vista previa
preview-mermaid-error-syntax = Sintaxis incompleta o sin elementos válidos
preview-mermaid-error-unknown = Tipo de diagrama desconocido: { $kind }
preview-mermaid-error-unsupported = Aún no se admiten diagramas de tipo { $kind }
preview-mermaid-stale-notice = Última vista previa válida. Aún no se muestran los cambios actuales.
preview-mermaid-unsupported = No se pudo renderizar este diagrama Mermaid
preview-mode-preview = Vista previa
preview-mode-source = Código
preview-mode-split = Dividida
preview-mode-unsupported = Solo se pueden previsualizar archivos SVG, JSON, Markdown, CSV y TSV
preview-office-damaged = El archivo está dañado ({ $part })
preview-pdf-empty = El PDF no tiene páginas
preview-pdf-encrypted = No se pueden previsualizar los PDF cifrados
preview-pdf-invalid = No es un archivo PDF válido
preview-pdf-page = Página { $page } de { $total }
preview-pdf-render-failed = No se pudo renderizar la página
preview-pdf-render-failed-code = No se pudo renderizar la página (error { $code })
preview-pdf-unsupported = La vista previa de PDF no está disponible en este sistema
preview-pdf-zoom = Zoom del PDF { $zoom }%
preview-picture-zoom = Zoom de la imagen { $zoom }%
preview-slash-bullet = Lista con viñetas
preview-slash-callout = Bloque destacado
preview-slash-code = Bloque de código
preview-slash-date = Fecha
preview-slash-details = Sección plegable
preview-slash-diagram = Diagrama
preview-slash-divider = Separador
preview-slash-file = Adjuntar archivos…
preview-slash-heading-1 = Encabezado 1
preview-slash-heading-2 = Encabezado 2
preview-slash-heading-3 = Encabezado 3
preview-slash-image = Insertar multimedia…
preview-slash-math = Bloque de fórmulas LaTeX
preview-slash-ordered = Lista numerada
preview-slash-quote = Cita
preview-slash-table = Tabla
preview-slash-task = Lista de tareas
preview-slash-template = Plantilla
preview-source-copy = Copiar código fuente
preview-source-hide = Ocultar código fuente
preview-source-show = Código fuente
preview-svg-entities-too-large = Las entidades se expanden a demasiado contenido
preview-svg-missing-animation = animaciones
preview-svg-missing-clip-text = texto en trazados de recorte
preview-svg-missing-filter-effects = algunos efectos de filtro
preview-svg-missing-foreign-object = contenido web incrustado
preview-svg-missing-image-not-found = imágenes no encontradas
preview-svg-missing-image-undecodable = imágenes que no se pueden decodificar
preview-svg-missing-images-too-large = demasiadas imágenes incrustadas
preview-svg-missing-markers = marcadores
preview-svg-missing-nested-svg = imágenes SVG incrustadas
preview-svg-missing-remote-images = imágenes remotas
preview-svg-missing-selectors = algunos selectores CSS
preview-svg-missing-text = texto
preview-svg-missing-text-path = texto en trazados
preview-svg-missing-too-many-effects = demasiados recortes, máscaras, patrones y filtros
preview-svg-nesting-too-deep = Elementos anidados a más de { $max } niveles de profundidad
preview-svg-not-svg = No es un archivo SVG
preview-svg-xml-error = XML mal formado ({ $error })
preview-syntax-hidden-off = Modo de vista previa en vivo: se muestra la sintaxis en el cursor
preview-syntax-hidden-on = Modo de escritura pura: sintaxis Markdown oculta
preview-table-column-copied = Columna copiada
preview-table-column-cut = Columna cortada
preview-table-copied = Tabla copiada
preview-table-delete = Eliminar tabla
preview-table-delete-column = Eliminar columna
preview-table-delete-row = Eliminar fila
preview-table-empty = Esta hoja está vacía
preview-table-insert-column = Insertar columna
preview-table-insert-row = Insertar fila
preview-table-invalid = No es un archivo xlsx válido
preview-table-no-sheets = El libro no tiene hojas para mostrar
preview-table-row-copied = Fila copiada
preview-table-row-cut = Fila cortada
preview-table-sheet = Hoja { $number }
preview-table-too-large = El archivo es demasiado grande
preview-table-truncated = La tabla es demasiado grande; solo se muestra la primera parte
preview-table-unsupported = No se admiten archivos xlsx cifrados ni zip64
preview-tool-bold = Negrita
preview-tool-code = Código en línea
preview-tool-highlight = Resaltado
preview-tool-italic = Cursiva
preview-tool-link = Enlace
preview-tool-strike = Tachado
## settings
export-asset-occupied = Ya existe un elemento en { $path } que impide la exportación. Elige otro nombre de archivo u otra carpeta.
export-copied-html = Código fuente HTML copiado
export-copied-plain = Texto sin formato copiado
export-copied-rich = Texto enriquecido copiado
export-done = Se ha exportado «{ $name }»
export-failed = Error al exportar: { $error }
export-in-progress = Ya hay una exportación en curso
export-incomplete-source = No se dispone del texto completo del documento. Se ha detenido la exportación o impresión sin modificar ningún archivo.
export-no-document = Abre una nota antes de exportar
export-pandoc-failed = Error al exportar con Pandoc: { $error }
export-pandoc-missing = No se encontró el ejecutable de Pandoc «{ $path }». Instala Pandoc o indica la ruta en Configuración → Importar y exportar.
export-pdf-raster-continue = Continuar exportación
export-pdf-raster-notice = La exportación a PDF está rasterizada actualmente; el texto del PDF exportado no se puede seleccionar.
export-pdf-raster-title = Exportar como PDF
export-png-too-tall = La altura del PNG supera los { $limit } píxeles. Reduce la escala de exportación o exporta como PDF.
export-preset-compact = Lectura compacta
export-preset-default = Predeterminado
export-preset-share = Compartir limpio
export-presets-unavailable = No se pudo localizar la carpeta de configuración para los ajustes preestablecidos de exportación
export-started = Exportando «{ $name }»…
export-web-unsupported = La exportación de archivos no está disponible en la vista previa web
host-account = ID de cuenta de Cloudflare
host-add = Añadir alojamiento de imágenes
host-arguments = Argumentos
host-arguments-desc = Introduce una matriz JSON con el marcador del archivo como elemento independiente. Déjala vacía para pasar solo la ruta de la imagen temporal.
host-auto = Subir automáticamente las imágenes insertadas
host-auto-desc = Sube las imágenes locales nuevas sin pedir confirmación. Conserva los originales y omite los enlaces del texto pegado.
host-automatic = Automático
host-bound = Elimina las credenciales de este perfil antes de cambiar el destino.
host-branch = Rama
host-bucket = Bucket
host-changed = El perfil ha cambiado. Vuelve a seleccionar el alojamiento de imágenes.
host-collapse = Contraer
host-command = Comando personalizado
host-command-error = No se puede iniciar el programa de subida. Comprueba la ruta del archivo y el permiso de ejecución.
host-compatible = Otro servicio compatible con S3
host-config-error = Comprueba la dirección, el bucket, la región o los argumentos del alojamiento de imágenes.
host-confirm = Confirmar
host-connection = Configuración del alojamiento de imágenes
host-cos = Tencent Cloud COS
host-credential-error = Comprueba el almacén de credenciales del sistema y la clave guardada. En Linux se necesita secret-tool.
host-default-branch = Rama predeterminada
host-disabled = Desactivado
host-domain = URL base pública
host-domain-desc = Se usa para generar enlaces de imágenes. Asegúrate de que las imágenes sean de acceso público.
host-domain-required = Obligatorio · https://…
host-edit = Editar
host-endpoint = Punto de conexión de subida
host-endpoint-desc = Usa HTTPS y guarda las credenciales por separado.
host-forget = Eliminar credenciales guardadas
host-forget-btn = Eliminar…
host-forget-desc = Se eliminará esta clave del almacén de credenciales del sistema. Asegúrate de tener una copia de seguridad.
host-header = Cabecera de autenticación
host-header-desc = Se usa un token Bearer de forma predeterminada. También puedes indicar una cabecera que empiece por X-, como X-API-Key.
host-insert-busy = Hay otra subida en curso. Las imágenes recién insertadas se mantienen en este equipo.
host-insert-kept = Las imágenes insertadas no cumplen los requisitos de subida y se mantienen en este equipo.
host-manifest = Manifiesto del complemento
host-manifest-desc = Introduce la ruta absoluta de un archivo uploader.json de confianza. Al guardar se importan las reglas HTTP sin ejecutar código del complemento.
host-manual = Manual
host-name = Nombre del perfil
host-oss = Alibaba Cloud OSS
host-part = Campo de archivo
host-paste = Guardar desde el portapapeles…
host-plugin = Complemento de subida
host-pointer = Puntero JSON a la URL de respuesta
host-prefix = Prefijo de objeto
host-profile = Alojamiento de imágenes
host-profile-desc = Selecciona un perfil guardado o elige «Añadir alojamiento de imágenes» para crear uno.
host-program = Archivo ejecutable
host-program-desc = Usa la ruta absoluta de un programa de confianza. Puede acceder a tus archivos y debe escribir una URL HTTPS en la última línea de salida.
host-qiniu = Qiniu Kodo
host-region = Región
host-region-desc = Usa el ID de la región de tu bucket.
host-remove = Eliminar perfil
host-remove-btn = Eliminar perfil…
host-remove-desc = Solo se eliminará este perfil local. Elimina primero las credenciales guardadas. Los archivos subidos no se verán afectados.
host-repo = Repositorio de GitHub
host-saved = Guardado
host-secret = Clave secreta o token
host-secret-desc = Confirma para guardar el valor del portapapeles en el almacén de credenciales del sistema. Después, vacía el portapapeles.
host-transport-error = No se puede acceder al alojamiento de imágenes. Revisa la dirección del servicio y la conexión.
host-updated = Se han actualizado los ajustes del alojamiento de imágenes.
import-done = Se han importado { $docs } notas, { $assets } recursos y { $links } enlaces reescritos
import-done-warnings = Se han importado { $docs } notas y { $assets } recursos ({ $warnings } elementos requieren revisión en import-report.md)
import-failed = Error al importar: { $error }
import-in-progress = Ya hay una importación en curso
import-started = Importando notas…
import-web-unsupported = La importación por lotes no está disponible en la vista previa web
performance-active = Activo
performance-draw = Dibujo
performance-frame = Renderizado P95
performance-gaps = Intervalos largos
performance-idle = Inactivo
performance-input = Entrada P95
performance-interval = Intervalo P95
performance-last-input = Última entrada hasta envío
performance-last-slow = Último fotograma lento
performance-layout = Maquetación
performance-parse = Análisis
performance-present = Envío
performance-reuse = Reutilización
performance-scroll = Desplazamiento
performance-skipped = Omitidos
performance-slow = Lentos
performance-typing = Escritura
settings-app-menu-button = Mostrar botón de menú
settings-app-menu-button-desc = Muestra el botón de menú ☰ en la esquina superior izquierda (Alt lo sigue abriendo si está oculto)
settings-appearance-alias = Apariencia
settings-auto-pair-cjk = Emparejamiento automático de puntuación CJK
settings-auto-pair-cjk-desc = Cierra automáticamente corchetes, marcas de título y comillas CJK
settings-auto-save = Guardado automático
settings-auto-save-desc = Guardar en el archivo original tras 15 segundos de inactividad
settings-auto-space-cjk = Espaciado automático CJK y latino
settings-auto-space-cjk-desc = Añade espacio entre texto CJK y palabras latinas o números
settings-auto-update-links = Actualizar enlaces al renombrar
settings-auto-update-links-always = Siempre
settings-auto-update-links-ask = Preguntar
settings-auto-update-links-desc = Actualiza los enlaces wiki y relativos de Markdown al renombrar notas
settings-auto-update-links-never = Nunca
settings-badge-beta = Beta
settings-body-font = Fuente del cuerpo
settings-body-font-size = Tamaño de fuente del cuerpo del texto: { $size } px
settings-body-font-size-limit = El tamaño de fuente del cuerpo del texto ya es de { $size } px y no se puede ajustar más
settings-body-font-weight = Grosor de la fuente del cuerpo del texto
settings-check-now = Comprobar ahora
settings-check-updates = Buscar actualizaciones automáticamente
settings-cjk-shortcuts = Atajos de ancho completo
settings-cjk-shortcuts-desc = Escribe ＃, ＞ o 1、 al principio de una línea y pulsa Espacio
settings-clear-recent = Borrar historial reciente
settings-clear-recent-btn = Borrar…
settings-clear-recent-desc = Elimina del historial todas las carpetas y archivos abiertos recientemente
settings-cli-installed = Instalado
settings-code-font = Fuente de código
settings-collapse-tall-blocks = Contraer bloques altos y multimedia
settings-collapse-tall-blocks-desc = Limita bloques de código, imágenes y diagramas muy altos a la altura de la ventana con opción de ampliar al hacer clic
settings-compact-folders = Carpetas compactas
settings-compact-folders-desc = Muestra las cadenas de carpetas con un único hijo como una sola fila en el árbol de archivos
settings-config-backed-up = No se pudo analizar el archivo de configuración; se guardó como { $path } y se escribió la nueva configuración
settings-config-comments-backed-up = Los comentarios del archivo de configuración no se pueden conservar al guardar los ajustes; el original se guardó como { $path }
settings-config-write-failed = No se pudo escribir el archivo de configuración: { $error }
settings-confirm-close = Confirmar antes de cerrar
settings-confirm-close-desc = Preguntar antes de cerrar una ventana o salir
settings-confirm-delete = Confirmar antes de eliminar
settings-confirm-delete-desc = Preguntar antes de mover archivos o carpetas a la papelera. La eliminación permanente siempre requiere confirmación.
settings-confirm-drag = Confirmar antes de mover arrastrando
settings-confirm-drag-desc = Pedir confirmación antes de mover archivos o carpetas en la barra lateral
settings-content-width = Ancho del contenido
settings-content-width-2xl = 2XL
settings-content-width-full = Completo
settings-content-width-lg = LG
settings-content-width-md = MD
settings-content-width-sm = SM
settings-content-width-xl = XL
settings-copied = Copiado al portapapeles
settings-copy = Copiar
settings-copy-as-markdown = Copiar como Markdown
settings-copy-as-markdown-desc = Conserva la sintaxis original de Markdown al copiar texto
settings-copy-diagnostics = Copiar diagnóstico
settings-copy-diagnostics-desc = Copia la versión de la aplicación, compilación del sistema, tema y estado de los módulos activos (sin rutas locales)
settings-corner-quotes = Usar comillas de esquina (「」)
settings-corner-quotes-desc = Convierte las comillas chinas en 「」 y 『』
settings-custom-value = Personalizado…
settings-dark-theme = Tema oscuro
settings-default-eol = Salto de línea
settings-default-eol-crlf = CRLF (\r\n)
settings-default-eol-desc = Solo para archivos nuevos. Los archivos existentes mantienen sus saltos de línea
settings-default-eol-lf = LF (\n)
settings-default-ext-markdown = .markdown
settings-default-ext-md = .md
settings-default-ext-txt = .txt
settings-default-file-extension = Extensión predeterminada
settings-default-file-extension-desc = Extensión predeterminada al crear notas nuevas o guardar archivos sin título
settings-default-file-location = Ubicación predeterminada de archivos
settings-default-file-location-choose = Elegir carpeta…
settings-default-file-location-desc = La página de inicio abre esta carpeta en la barra lateral al arrancar. Los cuadros de diálogo de abrir y guardar también usan esta ubicación.
settings-default-file-location-none = Ninguna
settings-default-file-name = Nombre de archivo predeterminado
settings-default-file-name-desc = Nombre de archivo sugerido al guardar por primera vez una nota Markdown sin título
settings-default-file-name-heading = Título del documento
settings-default-file-name-untitled = Sin título
settings-default-markdown-app = Aplicación predeterminada
settings-default-markdown-app-desc = Usar Plinth como aplicación predeterminada para archivos .md
settings-default-markdown-app-done = Plinth ya es la aplicación predeterminada para archivos .md
settings-default-markdown-app-failed = No se pudo establecer la aplicación predeterminada: { $error }
settings-default-markdown-app-missing = Mueve Plinth a Aplicaciones primero para establecerlo como predeterminado
settings-default-markdown-app-toast = Plinth es ahora la aplicación predeterminada para archivos .md
settings-demo-callout =
    > [!NOTE]
    > Lleva un cuaderno de bocetos.
settings-demo-clipboard = Lleva el **carrete**
settings-demo-comment = Nos vemos a mediodía%%confirmar%%.
settings-demo-emoji = Todo listo :tada:
settings-demo-empty-properties =
    ---
    { "{}" }
    ---
    Notas de campo
settings-demo-equation =
    Teorema de Pitágoras
    $$a^2 + b^2 = c^2$$
settings-demo-flow =
    ```mermaid
    flowchart LR
    A[Borrador] --> B[Publicar]
    ```
settings-demo-footnote =
    El faro[^1]

    { "[^1]:" } Construido en 1892.
settings-demo-heading-word = Notas de campo
settings-demo-hide-syntax = Una tarde **tranquila**
settings-demo-highlight = Lleva un ==paraguas==
settings-demo-image-copied = Copiada
settings-demo-image-downloaded = Descargada
settings-demo-image-linked = Ruta original
settings-demo-key-space = Espacio
settings-demo-line-1 = La lluvia había parado.
settings-demo-line-2 = El agua goteaba desde el alero.
settings-demo-line-3 = Abrí la ventana.
settings-demo-line-4 = La brisa pasó la página.
settings-demo-line-5 = Sonó una campana a lo lejos.
settings-demo-line-6 = Pasó un ciclista.
settings-demo-line-7 = El anochecer cayó sobre los tejados.
settings-demo-line-8 = La tienda de la esquina se iluminó.
settings-demo-line-break = Brisa marina.
    El faro brilla.
settings-demo-line-num-1 = ## Notas de diseño
settings-demo-line-num-2 = Jerarquía **clara**
settings-demo-line-num-3 = > Pasa el cursor por el margen
settings-demo-line-num-4 = - Columna de lectura centrada
settings-demo-line-num-5 = - Algunos, todos o ninguno
settings-demo-link = Lista del viaje
settings-demo-long-flow = ```mermaid
    flowchart TD
    A[Borrador] --> B[Revisión]
    B --> C[Formato]
    C --> D[Publicar]
    ```
settings-demo-page = Dejó de llover. El timbre de una bicicleta sonó al fondo del callejón.
    
    Abrí la ventana.
settings-demo-properties = ---
    Ciudad: Kioto
    ---
    Notas de campo
settings-demo-rename = Primavera
settings-demo-rename-to = Viaje de primavera
settings-demo-selection = La **luz de la luna** llenó la habitación.
settings-demo-shore = Notas costeras
settings-demo-shore-line = Salimos al amanecer.
settings-demo-task-first = Ordenar las fotos
settings-demo-task-second = Enviar la postal
settings-demo-tides = Mareas
settings-demo-tides-line = Las rocas aparecieron.
settings-demo-toc = [TOC]
    # Notas costeras
    ## Mareas
    ## Faro
settings-demo-tower = Faro
settings-demo-tower-line = Una luz al anochecer.
settings-demo-train = | Tren | Origen | Destino | Salida | Llegada | Asiento |
    | --- | --- | --- | --- | --- | --- |
    | IC 23 | Berlín | Hamburgo | 08:00 | 09:48 | 06A |
    | IC 42 | Leipzig | Dresde | 09:15 | 10:28 | 12F |
settings-demo-tree-child = Kioto
settings-demo-tree-map = Mapa
settings-demo-tree-note = Itinerario
settings-demo-tree-root = Viajes
settings-demo-update = Actualizar
settings-demo-update-links = ¿Actualizar los enlaces?
settings-demo-wiki = Consulta [[Lista de equipaje]]
settings-developer-mode = Modo de desarrollador
settings-developer-mode-desc = Mostrar un panel de rendimiento en la esquina superior derecha del editor con FPS, tiempo de renderizado y latencia de entrada
settings-diagnostics-copied = Resumen de diagnóstico copiado al portapapeles
settings-diff-inline = Vista de diferencias en línea
settings-diff-inline-desc = Apilar el contenido antiguo y el nuevo; si está desactivado, mostrarlos en paralelo
settings-discarded-drafts-folder = Recuperar borradores
settings-discarded-drafts-folder-btn = Ver borradores…
settings-discarded-drafts-folder-desc = Los borradores no vacíos cerrados con «No guardar» se conservan durante 30 días
settings-documentation = Documentación
settings-documentation-open = Leer la guía
settings-drop-file-action = Al soltar archivos en el texto
settings-drop-file-action-ask = Preguntar siempre
settings-drop-file-action-desc = Mantén pulsado Alt o Shift para insertar un enlace al soltar un archivo que no sea una imagen
settings-drop-file-action-desc-macos = Mantén pulsado ⌥ o ⇧ para insertar un enlace al soltar un archivo que no sea una imagen
settings-drop-file-action-insert-link = Insertar enlace relativo
settings-drop-file-action-open = Abrir archivo
settings-drop-folder = Carpetas arrastradas
settings-drop-folder-add = Añadir a la ventana
settings-drop-folder-ask = Preguntar siempre
settings-drop-folder-desc = Cómo gestionar las carpetas externas arrastradas desde el sistema
settings-drop-folder-open = No añadir
settings-editor-font = Fuente del código
settings-editor-size = Tamaño de fuente del código
settings-editor-surface = Superficie del editor
settings-editor-surface-desc = Rellenar el área del editor o usar una tarjeta con esquinas redondeadas y margen
settings-enable-terminal-module = Activar terminal integrado
settings-experimental-extensions = Activar extensiones
settings-export-after-action = Tras exportar
settings-export-after-action-desc = Acción predeterminada al finalizar la exportación
settings-export-after-none = Notificar
settings-export-after-open = Abrir
settings-export-after-reveal = Mostrar en carpeta
settings-export-front-matter-keep = Conservar
settings-export-front-matter-strip = Eliminar
settings-export-html-inline-assets = Incrustar recursos HTML
settings-export-html-inline-assets-desc = Incluir estilos e imágenes locales en un único archivo HTML independiente
settings-export-image-scale = Escala PNG
settings-export-image-scale-1x = 1x
settings-export-image-scale-2x = 2x
settings-export-image-scale-3x = 3x
settings-export-image-scale-desc = Multiplicador de resolución al exportar imágenes PNG largas (1x / 2x / 3x)
settings-export-markdown-front-matter = Propiedades YAML al exportar
settings-export-markdown-front-matter-desc = Conservar o eliminar las propiedades YAML al exportar Markdown estándar
settings-export-markdown-wikilinks = Convertir [[WikiLinks]] al exportar
settings-export-markdown-wikilinks-desc = Reescribir [[WikiLinks]] como enlaces relativos estándar al exportar
settings-export-pandoc-path = Ruta de Pandoc
settings-export-pandoc-path-desc = Ruta de Pandoc para exportar a DOCX, EPUB y LaTeX (déjalo vacío para detectar automáticamente)
settings-export-pandoc-placeholder = pandoc (PATH)
settings-export-pdf-a4 = A4
settings-export-pdf-a5 = A5
settings-export-pdf-header-footer = Encabezados y números de página en PDF
settings-export-pdf-header-footer-desc = Incluir encabezados y números de página en los PDF exportados
settings-export-pdf-letter = Carta
settings-export-pdf-outline = Marcadores de índice en PDF
settings-export-pdf-outline-desc = Incluir marcadores de título clicables en los PDF exportados
settings-export-pdf-page-size = Tamaño de página PDF
settings-export-pdf-page-size-desc = Tamaño de papel predeterminado para exportar a PDF e imprimir (los PDF exportados están rasterizados; el texto no se puede seleccionar)
settings-export-preset = Preajuste de exportación
settings-export-preset-desc = Cambiar entre perfiles de exportación guardados para PDF, HTML y Markdown
settings-export-presets-file = Archivo de preajustes de exportación
settings-export-presets-file-btn = Editar preajustes…
settings-export-presets-file-desc = Edita export-presets.json para personalizar preajustes y valores predeterminados
settings-export-presets-manager = Gestor de preajustes de exportación
settings-export-presets-manager-btn = Gestionar…
settings-export-presets-manager-desc = Crear, duplicar y editar perfiles de exportación reutilizables
settings-export-subpage-applied = Preajuste de exportación activo cambiado a «{ $name }»
settings-export-subpage-apply = Usar como preajuste activo
settings-export-subpage-apply-btn = Establecer como activo
settings-export-subpage-apply-desc = Cambiar la configuración predeterminada de exportación a este perfil
settings-export-subpage-copy-suffix = Copia
settings-export-subpage-delete = Eliminar preajuste personalizado
settings-export-subpage-delete-btn = Eliminar
settings-export-subpage-deleted = Preajuste personalizado eliminado
settings-export-subpage-duplicate = Duplicar preajuste
settings-export-subpage-duplicate-btn = Duplicar
settings-export-subpage-duplicated = Preajuste duplicado
settings-export-subpage-name = Nombre del preajuste
settings-export-subpage-name-placeholder = Preajuste personalizado
settings-export-subpage-preset = Preajuste que editar
settings-export-subpage-preset-desc = Elige cualquier preajuste integrado o personalizado para editarlo a continuación
settings-extensions-alias = Complementos
settings-extensions-directory = Carpeta de extensiones
settings-extensions-directory-desc = Abrir la carpeta local de extensiones
settings-extensions-empty-title = No hay extensiones instaladas
settings-extensions-enable = Activar extensiones
settings-extensions-open-dir = Abrir carpeta
settings-extensions-reload = Recargar
settings-extensions-reload-desc = Volver a analizar la carpeta de extensiones y actualizar los paquetes cargados
settings-extensions-unsupported-os = No compatible con este sistema operativo
settings-external-file-open = Modo de apertura predeterminado
settings-external-file-open-desc = Las ventanas de archivo único se abren con la barra lateral cerrada. Explora la carpeta contenedora sin añadirla a tus espacios de trabajo.
settings-external-file-open-new-tab = Ventana actual
settings-external-file-open-new-window = Ventana nueva
settings-external-file-open-standalone = Archivo único
settings-file-icons = Iconos de archivo
settings-file-icons-desc = Elige un origen para los iconos de archivo. Los iconos que falten usarán los de Plinth.
settings-file-icons-plinth = Plinth
settings-file-icons-system = Sistema
settings-files-custom-formats = Extensiones de archivo personalizadas
settings-files-custom-formats-desc = Extensiones que se ocultan en el modo de lista de bloqueo o se permiten en el de lista de permitidos (p. ej., excalidraw, csv)
settings-files-custom-formats-placeholder = p. ej., excalidraw, csv, log
settings-files-exclude = Patrones de exclusión
settings-files-exclude-desc = Patrones glob separados por comas ocultos en el árbol y la búsqueda
settings-files-exclude-paused = Los patrones se guardan, pero no se aplican cuando «Todos» está seleccionado
settings-files-exclude-placeholder = p. ej., node_modules, *.tmp
settings-files-filter-mode = Modo de filtrado por formato
settings-files-filter-mode-blacklist = Lista de bloqueo
settings-files-filter-mode-desc = La lista de bloqueo oculta las categorías desactivadas y las extensiones personalizadas. La lista de permitidos solo muestra los elementos activados.
settings-files-filter-mode-whitelist = Lista de permitidos
settings-files-respect-gitignore = Respetar .gitignore
settings-files-respect-gitignore-desc = Oculta archivos y carpetas ignorados según las reglas de .gitignore y .ignore
settings-files-show-attachments = Mostrar adjuntos y documentos
settings-files-show-attachments-desc = Incluye imágenes, audio, vídeo, PDF, archivos de Office, hojas de cálculo y archivos comprimidos
settings-files-show-code = Mostrar código fuente
settings-files-show-code-desc = Incluye los archivos de código fuente reconocidos
settings-files-show-config = Mostrar archivos de configuración
settings-files-show-config-desc = Incluye archivos de configuración como .json, .toml, .yaml, .xml, .ini, .env
settings-files-show-hidden-desc = Mostrar elementos ocultos como .env. Elige «Todos» para mostrar también carpetas del sistema como .git
settings-files-show-notes = Mostrar notas
settings-files-show-notes-desc = Incluye notas en formatos como .md, .markdown, .txt, .org, .rst
settings-files-visibility = Archivos visibles
settings-files-visibility-all = Todos
settings-files-visibility-custom = Personalizado
settings-files-visibility-desc = Tanto «Compatibles» como «Personalizado» aplican los filtros de formato, .gitignore y los patrones de exclusión
settings-files-visibility-supported = Compatibles
settings-finder-service = Servicios de Finder
settings-finder-service-btn = Ajustes del Sistema…
settings-finder-service-desc = Gestionar «Abrir en Plinth» en el menú Servicios de Finder
settings-first-line-indent = Sangría de primera línea
settings-first-line-indent-chars = { $count ->
        [one] 1 carácter
       *[other] { $count } caracteres
    }
settings-first-line-indent-off = Desactivado
settings-first-line-indent-two = 2 caracteres
settings-follow-theme = Automático (seguir tema)
settings-font-browse = Explorar fuentes en línea
settings-font-catalog-empty = No hay fuentes instaladas que coincidan
settings-font-chain-full = Hasta { $max ->
        [one] { $max } fuente
       *[other] { $max } fuentes
    }
settings-font-chain-order = Orden de las fuentes · Arrastra para reordenar. La primera tiene prioridad
settings-font-default = Predeterminada del sistema
settings-font-delete = Eliminar
settings-font-delete-failed = No se pudo eliminar la fuente. Comprueba los permisos del archivo.
settings-font-download = Descargar
settings-font-download-empty = Aún no has añadido fuentes. Importa un archivo TTF, OTF o ZIP.
settings-font-downloaded = Descargada
settings-font-downloaded-summary = Las fuentes descargadas e importadas se quedan en Plinth. Los archivos originales no se modifican.
settings-font-existing = Todas estas fuentes ya están disponibles.
settings-font-failure-archive = Error al extraer. Comprueba si tienes bsdtar, unzip o 7z.
settings-font-failure-disk = Comprueba el espacio de almacenamiento y los permisos.
settings-font-failure-format = Formato de fuente no compatible
settings-font-failure-integrity = Error al verificar el archivo. No se ha instalado nada.
settings-font-failure-network = Error al descargar. Comprueba la conexión o el proxy.
settings-font-file-not-found = No se ha encontrado el archivo de fuente «{ $name }»
settings-font-filter-all = Borrar filtros
settings-font-filter-any = Cualquiera
settings-font-filter-book = Libro
settings-font-filter-code = Código
settings-font-filter-complete = Muestra completa
settings-font-filter-cyrillic = Cirílico
settings-font-filter-geo = Geométrica
settings-font-filter-greek = Griego
settings-font-filter-hand = Manuscrita
settings-font-filter-heading = Títulos
settings-font-filter-ja = Japonés
settings-font-filter-ko = Coreano
settings-font-filter-language = Idioma
settings-font-filter-latin = Latino
settings-font-filter-legible = Legible
settings-font-filter-monospace = Monoespaciada
settings-font-filter-other = No del sistema
settings-font-filter-pixel = Píxel
settings-font-filter-proportional = Proporcional
settings-font-filter-reading = Cuerpo
settings-font-filter-recommended = Destacadas
settings-font-filter-round = Redondeada
settings-font-filter-sans = Sin serifa
settings-font-filter-sc = Chino (simpl.)
settings-font-filter-serif = Con serifa
settings-font-filter-shape = Tipo
settings-font-filter-source = Origen
settings-font-filter-style = Estilo
settings-font-filter-system = Sistema
settings-font-filter-tc = Chino (trad.)
settings-font-filter-terminal = Terminal
settings-font-filter-ui = Interfaz
settings-font-filter-usage = Uso
settings-font-filter-width = Ancho
settings-font-filters = Filtros
settings-font-follow-theme = Automática (seguir el tema)
settings-font-group-other = Otros
settings-font-here = Instalada
settings-font-import = Importar…
settings-font-import-error = Elige un archivo TTF, OTF o ZIP sin cifrar que contenga fuentes válidas.
settings-font-imported = Importada
settings-font-imported-count =
    { $count ->
        [one] Se ha importado { $count } familia nueva. Haz clic en una fuente para usarla.
       *[other] Se han importado { $count } familias nuevas. Haz clic en una fuente para usarla.
    }
settings-font-importing = Importando…
settings-font-library = Biblioteca
settings-font-local = Locales
settings-font-mine = Mis fuentes
settings-font-missing =
    { $count ->
        [one] Falta { $count }
       *[other] Faltan { $count }
    }
settings-font-more = Otras
settings-font-not-installed = La fuente «{ $name }» no está instalada
settings-font-online = En línea
settings-font-online-empty = No hay fuentes en línea que coincidan
settings-font-online-hint = Se muestra el tamaño de descarga. Se conservan los estilos regulares y las licencias.
settings-font-online-search = Buscar fuentes en línea
settings-font-online-summary = Selecciona Añadir tras descargar. Gestiona tus copias en Mis fuentes.
settings-font-picker-less = Mostrar menos
settings-font-picker-more = Mostrar más (+{ $count })
settings-font-preparing = Verificando
settings-font-protected = Quita la fuente de la configuración o del tema antes de eliminarla.
settings-font-refreshed = Se han vuelto a escanear las fuentes instaladas
settings-font-reset = Restablecer
settings-font-reset-filters = Restablecer
settings-font-results =
    { $count ->
        [one] { $count } fuente
       *[other] { $count } fuentes
    }
settings-font-retry = Reintentar
settings-font-sample-default = Plinth. Un lugar para tus ideas.
settings-font-sample-hint = Los caracteres grises usan fuentes alternativas
settings-font-sample-label = Muestra
settings-font-search-placeholder = Busca fuentes o introduce una ruta
settings-font-see-results =
    { $count ->
        [one] Ver { $count } fuente
       *[other] Ver { $count } fuentes
    }
settings-font-size = Tamaño de fuente del código fuente: { $size } px
settings-font-size-2xl = 2XL
settings-font-size-base = Base
settings-font-size-lg = LG
settings-font-size-limit = El tamaño de fuente del código fuente ya es de { $size } px y no se puede ajustar más
settings-font-size-sm = SM
settings-font-size-xl = XL
settings-font-size-xs = XS
settings-font-tag-mono = Monoespaciada
settings-font-tag-serif = Con serifa
settings-font-tags-error = No se han podido guardar las etiquetas de la fuente. Comprueba la carpeta y el archivo de la biblioteca de fuentes.
settings-font-tags-hint = Haz clic derecho en una fuente para editar sus etiquetas
settings-font-tags-reset = Restaurar etiquetas automáticas
settings-font-unsupported = El formato de glifos de la fuente «{ $name }» no es compatible
settings-font-unuse = Quitar
settings-font-use = Añadir
settings-heading-font = Fuente de títulos
settings-heading-shortcuts-typora = Atajos para niveles de título
settings-heading-shortcuts-typora-desc = Usa Ctrl+1–6 para los niveles de título también en el modo código fuente
settings-heading-shortcuts-typora-desc-macos = Usa ⌘1–⌘6 para los niveles de título también en el modo código fuente
settings-hide-markdown-ext = Ocultar extensiones .md
settings-hide-markdown-ext-desc = Oculta las extensiones .md y .markdown en la barra lateral
settings-hot-exit = Conservar cambios al salir
settings-hot-exit-desc = Restaurar borradores al iniciar sin sobrescribir los originales
settings-icon-style = Estilo de iconos
settings-icon-style-desc = Inteligente usa contorno para acciones y relleno para carpetas, estados activos e indicadores de estado
settings-icon-style-filled = Relleno
settings-icon-style-regular = Contorno
settings-icon-style-smart = Inteligente
settings-image-escape-url = Escapar URL de imágenes
settings-image-escape-url-desc = Codifica espacios y paréntesis en los enlaces de archivo.
settings-image-folder = Carpeta
settings-image-folder-desc = Usa { "${filename}" } para el nombre de la nota, como en assets/{ "${filename}" }
settings-image-insert-action = Imágenes locales
settings-image-insert-action-desc = Las imágenes externas proceden de fuera del espacio de trabajo.
settings-image-insert-always = Siempre
settings-image-insert-external = Externas
settings-image-insert-keep = Mantener ruta
settings-image-localize-remote = Descargar imágenes al pegar
settings-image-localize-remote-desc = Guarda las imágenes web localmente e inserta enlaces locales.
settings-image-name = Nombre de imágenes
settings-image-name-desc = Usa { "${filename}" } y { "${date}" } para las imágenes pegadas y descargadas. Omite la extensión.
settings-image-path-absolute = Absoluta
settings-image-path-dot-slash = Prefijo ./
settings-image-path-relative = Relativa
settings-image-path-style = Formato de ruta de imágenes
settings-image-path-style-desc = Se aplica a los enlaces nuevos.
settings-image-upload = Activar la subida de imágenes
settings-image-upload-desc = Solo se pueden autorizar las subidas desde la configuración de usuario. Por defecto, se pide confirmación antes de cada subida.
settings-image-upload-port = Puerto local
settings-image-upload-port-desc = Solo se conecta a 127.0.0.1. Usa el mismo puerto HTTP que en la aplicación de subida.
settings-image-upload-test = Probar la subida
settings-image-upload-test-btn = Probar…
settings-image-upload-test-desc = Envía una imagen de ejemplo para comprobar si el alojamiento devuelve un enlace.
settings-image-uploads = Subida de imágenes
settings-import-localize-images = Descargar imágenes remotas al importar
settings-import-localize-images-desc = Guarda las imágenes web enlazadas en los adjuntos del espacio de trabajo al importar
settings-import-open-after = Abrir carpeta tras importar
settings-import-open-after-desc = Abre automáticamente la carpeta de destino cuando termine la importación
settings-insert-final-newline = Añadir salto de línea final
settings-insert-final-newline-desc = Añadir un salto de línea al final del archivo al guardar si falta
settings-install-cli = Instalar
settings-install-theme = Importar tema…
settings-is-default = Predeterminado
settings-key-search = Buscar atajos
settings-keys-cancel = Cancelar
settings-keys-conflict = { $key } ya está en uso por { $names }. ¿Reemplazar?
settings-keys-no-command = Ningún comando usa este atajo
settings-keys-no-match = No hay comandos que coincidan
settings-keys-press = Pulsa un atajo…
settings-keys-recording = Pulsa un atajo para encontrar su comando
settings-keys-replace = Reemplazar
settings-keys-reset = Restablecer
settings-keys-reset-all = Restablecer todo
settings-keys-save = Guardar
settings-keys-search = Buscar atajos
settings-keys-takes-typing = { $key } sin tecla modificadora sustituye la escritura en el editor y los campos de entrada
settings-keys-unset = Sin asignar
settings-language = Idioma de la interfaz
settings-language-auto = Seguir al sistema
settings-language-menu-desc = Reinicia Plinth para que la barra de menús de macOS use este idioma
settings-layout-preset = Preajuste de diseño
settings-layout-preset-desc = Cambia entre los diseños Minimalista, Documento y Entorno de trabajo
settings-layout-preset-document = Documento
settings-layout-preset-minimal = Minimalista
settings-layout-preset-workbench = Entorno de trabajo
settings-letter-spacing = Espaciado entre letras
settings-letter-spacing-normal = Normal
settings-letter-spacing-tight = Estrecho
settings-letter-spacing-tighter = Más estrecho
settings-letter-spacing-wide = Amplio
settings-letter-spacing-wider = Más amplio
settings-letter-spacing-widest = Muy amplio
settings-light-theme = Tema claro
settings-line-height = Interlineado
settings-line-height-loose = Holgado
settings-line-height-none = Ninguno
settings-line-height-normal = Normal
settings-line-height-relaxed = Amplio
settings-line-height-snug = Ajustado
settings-line-height-tight = Estrecho
settings-line-numbers = Números de línea
settings-line-numbers-all = Todos
settings-line-numbers-desc = En el código fuente Markdown se muestran solo algunos números de línea por defecto. Pasa el puntero por el margen para verlos todos. Las vistas de código y diferencias siempre muestran todos.
settings-line-numbers-off = Desactivados
settings-line-numbers-sparse = Espaciados
settings-link-click = Clic en enlaces
settings-link-click-desc = Haz clic para editar o abrir un enlace. Mantén pulsado Ctrl para invertir la acción
settings-link-click-desc-macos = Haz clic para editar o abrir un enlace. Mantén pulsado ⌘ para invertir la acción
settings-link-click-edit = Editar
settings-link-click-open = Abrir
settings-link-open-failed = No se pudo abrir el enlace: { $error }
settings-logs-dir-unavailable = La carpeta local de registros no está disponible en este entorno
settings-markdown-auto-pair = Cierre automático de sintaxis Markdown
settings-markdown-auto-pair-desc = Cierra automáticamente *, _, `, ~ y $ mientras escribes
settings-markdown-bullet-asterisk = * Asterisco
settings-markdown-bullet-dash = - Guion
settings-markdown-bullet-marker = Marcador de lista no ordenada
settings-markdown-bullet-marker-desc = Prefijo predeterminado al crear listas no ordenadas
settings-markdown-bullet-plus = + Más
settings-markdown-code-line-numbers = Números de línea en código
settings-markdown-code-line-numbers-desc = Muestra números de línea y una línea divisoria en los bloques de código
settings-markdown-code-word-wrap = Ajuste de línea en código
settings-markdown-code-word-wrap-desc = Ajusta automáticamente las líneas largas en bloques de código en lugar de usar desplazamiento horizontal
settings-markdown-collapsible-headings = Encabezados plegables de Markdown
settings-markdown-collapsible-headings-desc = Muestra controles de plegado junto a los encabezados de Markdown (H1–H6). Permite plegar secciones anidadas y recuerda el estado de cada documento.
settings-markdown-diagram-collapse-tall = Contraer diagramas altos
settings-markdown-diagram-collapse-tall-desc = Contrae por defecto los diagramas Mermaid altos; haz clic para desplegarlos
settings-markdown-drag-heading-section = Arrastrar secciones completas por el encabezado
settings-markdown-drag-heading-section-desc = Al arrastrar el tirador de un encabezado de Markdown, se mueven también su contenido y subsecciones. Mantén pulsada Opción / Alt para invertir temporalmente este comportamiento.
settings-markdown-ext-autolink = Enlazar URL y correos automáticamente
settings-markdown-ext-autolink-desc = Convierte direcciones web y de correo en texto sin formato en enlaces clicables
settings-markdown-ext-callouts = Cuadros de aviso (> [!NOTE])
settings-markdown-ext-callouts-desc = Muestra citas con [!NOTE] y [!WARNING] como cuadros de aviso con estilo
settings-markdown-ext-comments = Comentarios ocultos (%%comentario%%)
settings-markdown-ext-comments-desc = Oculta los comentarios de Obsidian %%...%% al mostrar las notas
settings-markdown-ext-emoji = Códigos de emoji (:tada:)
settings-markdown-ext-emoji-desc = Convierte los códigos :emoji: en emojis Unicode
settings-markdown-ext-footnotes = Notas al pie ([^id])
settings-markdown-ext-footnotes-desc = Habilita referencias de notas al pie en línea y sus definiciones al final
settings-markdown-ext-highlight = Resaltado (==texto==)
settings-markdown-ext-highlight-desc = Resalta el texto delimitado por dobles signos de igual
settings-markdown-ext-super-sub = Superíndice y subíndice (^sup^ / ~sub~)
settings-markdown-ext-super-sub-desc = Admite la sintaxis de ^superíndice^ y ~subíndice~
settings-markdown-ext-toc = Índice ([TOC])
settings-markdown-ext-toc-desc = Convierte las marcas [TOC] independientes en un índice clicable de encabezados
settings-markdown-ext-wiki-links = Enlaces wiki ([[Nota]])
settings-markdown-ext-wiki-links-desc = Admite [[enlaces wiki]] y ![[incrustaciones]] en todo el espacio de trabajo
settings-markdown-focus = Modo de enfoque
settings-markdown-focus-desc = Atenúa el texto fuera de la frase o del párrafo activo
settings-markdown-focus-off = Desactivado
settings-markdown-focus-paragraph = Párrafo
settings-markdown-focus-sentence = Frase
settings-markdown-font-size = Tamaño de fuente del texto
settings-markdown-front-matter-hidden = Oculto
settings-markdown-front-matter-properties = Propiedades
settings-markdown-front-matter-source = Código YAML
settings-markdown-front-matter-view = Visualización de metadatos YAML
settings-markdown-front-matter-view-desc = Cómo se muestran los metadatos YAML al inicio de una nota
settings-markdown-hide-empty-front-matter = Ocultar propiedades vacías
settings-markdown-hide-empty-front-matter-desc = Oculta el panel superior cuando los metadatos YAML no tienen campos
settings-markdown-hide-syntax = Ocultar sintaxis Markdown
settings-markdown-hide-syntax-desc = Oculta los caracteres de sintaxis (*, #, URL de enlaces) al escribir en texto enriquecido; edita enlaces y fórmulas mediante paneles flotantes
settings-markdown-line-numbers = Números de línea de Markdown
settings-markdown-math-align = Alineación de fórmulas
settings-markdown-math-align-center = Centrada
settings-markdown-math-align-desc = Alineación horizontal para los bloques de fórmulas independientes
settings-markdown-math-align-left = Izquierda
settings-markdown-math-enabled = Fórmulas matemáticas
settings-markdown-math-enabled-desc = Muestra fórmulas LaTeX en línea y bloques matemáticos $$...$$
settings-markdown-math-latex-delimiters = Delimitadores LaTeX (\(..\) / \[..\])
settings-markdown-math-latex-delimiters-desc = Reconoce también las fórmulas en línea \(...\) y los bloques \[...\]
settings-markdown-math-single-dollar = Fórmulas con un dólar ($x$)
settings-markdown-math-single-dollar-desc = Interpreta los delimitadores $ simples como fórmulas en línea (desactívalo para evitar conflictos con precios)
settings-markdown-mermaid-enabled = Diagramas Mermaid
settings-markdown-mermaid-enabled-desc = Previsualiza los bloques de código Mermaid como diagramas de flujo, de secuencia, de contexto C4 y más
settings-markdown-preserve-line-breaks = Conservar saltos de línea
settings-markdown-preserve-line-breaks-desc = Muestra los saltos de línea simples como tales; al desactivarlo, los agrupa según CommonMark
settings-markdown-shortcuts = Atajos del modo de código fuente
settings-markdown-shortcuts-desc = Habilita atajos para encabezados, listas y enlaces en el modo de código fuente de Markdown
settings-markdown-smart-dashes = Guiones inteligentes
settings-markdown-smart-dashes-desc = Convierte automáticamente -- y --- en semirraya (–) y raya (—)
settings-markdown-smart-quotes = Comillas tipográficas
settings-markdown-smart-quotes-desc = Convierte automáticamente las comillas rectas ASCII en comillas tipográficas al escribir
settings-markdown-strict-mode = CommonMark / GFM estricto
settings-markdown-strict-mode-desc = Sigue las reglas estándar de CommonMark y GFM y desactiva las extensiones siguientes
settings-markdown-tab-escape = Tab sale del formato
settings-markdown-tab-escape-desc = Pulsa Tab para saltar tras las marcas de formato o los pares de cierre
settings-markdown-table-horizontal-scroll = Desplazar tablas anchas
settings-markdown-table-horizontal-scroll-desc = Permite desplazar horizontalmente las tablas anchas en lugar de comprimir las columnas
settings-markdown-task-strikethrough = Tachar tareas completadas
settings-markdown-task-strikethrough-desc = Atenúa y tacha los elementos de tarea marcados con - [x]
settings-markdown-text-replacements = Reemplazos de texto
settings-markdown-text-replacements-desc = Convierte automáticamente secuencias cortas como ..., ->, != y (c) en símbolos
settings-markdown-typewriter = Modo máquina de escribir
settings-motion-caret-glide = Deslizar cursor al hacer clic
settings-motion-caret-glide-desc = Mueve el cursor de texto suavemente al hacer clic en el editor
settings-motion-fold = Expandir y contraer
settings-motion-fold-desc = Anima las carpetas, los resultados de búsqueda y el texto plegado al abrirse o cerrarse
settings-motion-highlight = Resaltado de selección
settings-motion-highlight-desc = Desliza el resaltado entre los elementos de la barra lateral y los menús
settings-motion-reorder = Arrastrar para reordenar
settings-motion-reorder-desc = Desplaza pestañas, archivos, tarjetas de nota y bloques de texto mientras los reordenas
settings-motion-reset = Restablecer valores predeterminados
settings-motion-scroll-bounce = Rebote al desplazarse
settings-motion-scroll-bounce-desc = Permite que el contenido rebote ligeramente al llegar al borde con el trackpad
settings-motion-sidebar = Transiciones de la barra lateral
settings-motion-sidebar-desc = Anima al mostrar, ocultar y cambiar las vistas de la barra lateral
settings-motion-smooth-scroll = Desplazamiento suave
settings-motion-smooth-scroll-desc = Desliza suavemente entre posiciones al usar la rueda del ratón o al saltar dentro de un documento
settings-motion-table-drag = Arrastre de tablas
settings-motion-table-drag-desc = Desplaza suavemente las celdas al arrastrar una fila o columna
settings-network-proxy = Proxy de red
settings-network-proxy-custom = Proxy personalizado…
settings-network-proxy-desc = Se usa para buscar actualizaciones, cargar imágenes remotas y sincronizar
settings-network-proxy-direct = Directo (sin proxy)
settings-network-proxy-invalid = Introduce una dirección de proxy válida (por ejemplo, 127.0.0.1:7890 o socks5h://127.0.0.1:1080)
settings-network-proxy-placeholder = http://127.0.0.1:7890
settings-network-proxy-system = Seguir al sistema
settings-new-doc-default-h1 = Iniciar documentos nuevos con H1
settings-new-doc-default-h1-desc = Inserta automáticamente un encabezado `# ` al crear una nota Markdown en blanco
settings-open-folder = Abrir otra carpeta
settings-open-folder-ask = Preguntar siempre
settings-open-folder-current = Ventana actual
settings-open-folder-desc = Cómo abrir otra carpeta cuando la ventana actual ya tiene una
settings-open-folder-new = Nueva ventana
settings-open-logs-dir = Abrir carpeta de registros
settings-open-logs-dir-btn = Abrir carpeta
settings-open-logs-dir-desc = Muestra la carpeta local que contiene los registros de la aplicación
settings-open-templates-folder = Carpeta de plantillas
settings-open-templates-folder-btn = Abrir carpeta
settings-open-templates-folder-desc = Abre la carpeta de plantillas detectada en el gestor de archivos. Si no existe, se creará templates/.
settings-outline = Esquema
settings-outline-desc = Muestra un esquema de encabezados en el margen izquierdo de los documentos Markdown, que se despliega al pasar el cursor y se puede fijar
settings-page-about = Acerca de
settings-page-appearance = Apariencia
settings-page-editor = Editor y escritura
settings-page-export = Exportación
settings-page-extensions = Extensiones
settings-page-files = Archivos y guardado
settings-page-general = General
settings-page-images = Imágenes y adjuntos
settings-page-import-export = Importar y exportar
settings-page-interface = Diseño
settings-page-keys = Atajos
settings-page-markdown = Markdown
settings-page-terminal = Terminal
settings-page-workspaces = Espacios de trabajo
settings-palette = Paleta
settings-paragraph-spacing = Espaciado entre párrafos
settings-paragraph-spacing-loose = Amplio
settings-paragraph-spacing-none = Ninguno
settings-paragraph-spacing-normal = Normal
settings-paragraph-spacing-relaxed = Holgado
settings-paragraph-spacing-snug = Ajustado
settings-paragraph-spacing-tight = Compacto
settings-paste-html-as-markdown = Pegar HTML como Markdown
settings-paste-html-as-markdown-desc = Convierte páginas web y texto enriquecido pegados a Markdown
settings-quit-on-last-window = Salir al cerrar la última ventana
settings-release-notes = Notas de la versión
settings-release-notes-view = Ver
settings-remember-recent-files = Recordar elementos recientes
settings-remember-recent-files-desc = Mantiene las carpetas y archivos abiertos recientemente en «Abrir recientes»
settings-remote-images = Cargar imágenes remotas al leer
settings-remote-images-desc = Permite que las notas contacten con servidores de imágenes.
settings-reset-warnings = Restablecer avisos
settings-reset-warnings-btn = Restablecer
settings-reset-warnings-desc = Vuelve a mostrar los cuadros de confirmación aunque se haya marcado «No volver a preguntar»
settings-reset-warnings-toast = Se han restaurado todos los cuadros de confirmación
settings-restore-window = Recordar tamaño y posición de la ventana
settings-search-empty = No hay configuraciones coincidentes
settings-search-placeholder = Buscar en configuración
settings-search-results = Resultados de búsqueda
settings-section-advanced = Avanzado y diagnóstico
settings-section-application = Idioma y ventanas
settings-section-cjk-typography = Tipografía CJK
settings-section-clipboard = Portapapeles, arrastrar y soltar
settings-section-export-defaults = Preajustes de exportación
settings-section-export-html-md = HTML y Markdown
settings-section-export-pdf-image = PDF e imagen
settings-section-export-subpage-preset = Preajuste seleccionado
settings-section-external-tools = Herramientas externas
settings-section-focus-flow = Enfoque y máquina de escribir
settings-section-image-insert = Guardar e insertar
settings-section-import-defaults = Valores predeterminados de importación
settings-section-input-assistance = Asistencia de escritura
settings-section-interface = Ventana y barra lateral
settings-section-markdown-code-table = Código y tablas
settings-section-markdown-diagrams = Diagramas y multimedia
settings-section-markdown-extensions = Sintaxis en línea
settings-section-markdown-front-matter = Front Matter YAML
settings-section-markdown-math = Matemáticas
settings-section-markdown-structure = Enlaces y estructura del documento
settings-section-markdown-syntax = Sintaxis y formato
settings-section-motion = Movimiento
settings-section-new-files = Archivos nuevos y formato
settings-section-os = Sistema operativo
settings-section-remote-images = Imágenes remotas
settings-section-save-restore = Guardado y recuperación
settings-section-smart-punctuation = Puntuación inteligente y reemplazos
settings-section-source-diff = Código fuente y diferencias
settings-section-spell-check = Corrector ortográfico
settings-section-status-bar = Barra de estado
settings-section-sync-folders = Mis espacios de trabajo
settings-section-sync-form-channel = Espacio de trabajo y canal
settings-section-sync-form-endpoint = Destino remoto y cifrado
settings-section-sync-policy = Conflictos y estado
settings-section-sync-status = Sincronización remota
settings-section-templates = Plantillas
settings-section-terminal-input = Entrada y cierre
settings-section-terminal-layout = Diseño y fuentes
settings-section-terminal-shell = Shell
settings-section-theme = Tema
settings-section-theme-files = Personalizar temas
settings-section-tree-filters = Árbol de archivos y filtros
settings-section-tree-outline = Barra lateral y esquema
settings-section-typography = Tipografía
settings-section-updates = Actualizaciones
settings-section-workspace-safety = Seguridad de archivos y enlaces
settings-section-workspace-startup = Inicio
settings-section-writing-interaction = Edición
settings-selection-toolbar = Barra de herramientas de selección
settings-selection-toolbar-desc = Muestra controles de formato al seleccionar texto
settings-set-default = Establecer como predeterminado
settings-shell-command = Comando de inicio (plinth)
settings-shell-command-desc = Instala el comando plinth para abrir archivos y carpetas desde el terminal
settings-shell-command-installed = El comando plinth está instalado y listo para usar
settings-shell-command-managed = El comando plinth está gestionado por el instalador del sistema
settings-shell-command-unbundled = Mueve primero Plinth a «Aplicaciones» para instalar el comando
settings-sidebar-density = Densidad de barra lateral y esquema
settings-sidebar-density-comfortable = Cómoda
settings-sidebar-density-compact = Compacta
settings-sidebar-density-desc = Ajusta el espaciado vertical entre las filas del árbol de la barra lateral y del esquema del documento
settings-sidebar-surface = Estilo de la barra lateral
settings-sidebar-surface-desc = Elige el estilo de la barra lateral acoplada. La barra lateral temporal permanece flotante.
settings-sidebar-transparency = Transparencia del cristal
settings-sidebar-vibrancy = Cristal esmerilado
settings-sidebar-vibrancy-desc = Aplica un efecto esmerilado a la barra lateral del espacio de trabajo, al marco de la ventana y a la barra lateral de configuración. Se desactiva en pantalla completa o cuando «Reducir transparencia» está activado.
settings-source-diff-reset = Restablecer
settings-spell-auto-correct = Corregir ortografía automáticamente
settings-spell-auto-correct-desc = Corrige automáticamente errores tipográficos comunes en inglés al escribir (se puede deshacer en un solo paso)
settings-spell-check = Corrector ortográfico en inglés
settings-spell-check-desc = Subraya palabras en inglés mal escritas; omite código, enlaces y caracteres CJK
settings-spell-dict = Diccionario personalizado
settings-spell-dict-desc = Palabras que siempre se consideran válidas, separadas por comas
settings-spell-dict-placeholder = p. ej., Plinth, Typst, TOML
settings-startup-behavior = Comportamiento al iniciar
settings-startup-behavior-desc = Elige qué se abre al iniciar sin un argumento de archivo o carpeta
settings-startup-behavior-restore-files-and-folders = Restaurar últimos archivos y carpetas
settings-startup-behavior-restore-folders = Restaurar últimas carpetas
settings-startup-behavior-start-page = Mostrar página de inicio
settings-status-bar-auto-fade = Atenuar al estar inactiva
settings-status-bar-auto-fade-desc = Pasa el cursor sobre la barra flotante para mostrarla con claridad
settings-status-bar-mode = Estilo de la barra de estado
settings-status-bar-mode-bar = Acoplada
settings-status-bar-mode-floating = Flotante
settings-status-bar-mode-hidden = Oculta
settings-status-bar-read-time = Mostrar tiempo de lectura
settings-status-bar-read-time-desc = Se muestra si supera un minuto. Se oculta mientras hay texto seleccionado.
settings-status-bar-reset = Restablecer valores predeterminados
settings-status-bar-word-count-display = Unidad de recuento
settings-status-bar-word-count-display-desc = Haz clic en el recuento para ver detalles. Las selecciones muestran ambos recuentos.
settings-studio-bullet-twin = Puntos dobles
settings-studio-err-empty = El valor no puede estar vacío
settings-studio-err-gradient-color = Introduce un color de degradado válido
settings-studio-err-id = El ID solo puede contener letras minúsculas, dígitos y guiones
settings-studio-font-body = Fuente del cuerpo
settings-studio-font-body-cjk = Fuente CJK del cuerpo
settings-studio-font-emphasis = Fuente de énfasis
settings-studio-font-heading = Fuente de encabezados
settings-studio-font-heading-cjk = Fuente CJK de encabezados
settings-studio-font-mono = Fuente de código
settings-studio-font-mono-cjk = Fuente CJK de código
settings-studio-font-ui = Fuente de la interfaz
settings-studio-font-ui-cjk = Fuente CJK de la interfaz
settings-studio-heading-all = Todos los niveles
settings-studio-lock = Bloquear
settings-studio-locked = Bloqueado
settings-studio-meta-heading = Metadatos
settings-studio-open-editor = Abrir en el editor
settings-studio-reroll = Regenerar
settings-studio-save = Guardar tema
settings-studio-saved = Tema «{ $name }» guardado
settings-studio-section-alerts = Colores de alertas y avisos
settings-studio-section-ansi = 16 colores ANSI del terminal
settings-studio-section-builtins = Preajustes integrados
settings-studio-section-code = Bloques de código y código en línea
settings-studio-section-fonts = Espacios de fuentes
settings-studio-section-headings = Encabezados (H1 - H6)
settings-studio-section-inline = Enlaces, negrita y cursiva
settings-studio-section-layers = Mezclador armónico multicapa
settings-studio-section-metrics = Métricas tipográficas base
settings-studio-section-palette = Paleta principal
settings-studio-section-quote = Cita en bloque
settings-studio-section-styles = Preajustes de estilo tipográfico
settings-studio-section-syntax = Tokens de resaltado de sintaxis
settings-studio-section-table-list = Tablas, listas y separadores
settings-studio-source-applied = Se ha aplicado theme.toml a la vista previa en directo
settings-studio-source-apply = Aplicar TOML
settings-studio-source-sync = Restablecer desde Studio
settings-studio-tab-colors = Colores
settings-studio-tab-elements = Elementos
settings-studio-tab-interface = Interfaz
settings-studio-tab-recipes = Recetas
settings-studio-tab-source = Código TOML
settings-studio-tab-typography = Tipografía
settings-studio-tinted-tab = Pestaña activa tintada
settings-studio-ui-controls = Tarjetas, botones y ventanas emergentes
settings-studio-ui-editor = Resaltado, selección, margen y editor
settings-studio-ui-fonts = Espacios de fuentes de interfaz y código
settings-studio-ui-frame = Marco de ventana, barras y pestañas
settings-studio-ui-heading = Tokens de la interfaz
settings-surface-card = Tarjeta
settings-surface-flat = Plano
settings-surface-theme = Tema
settings-sync-add-folder = Abrir carpeta local
settings-sync-add-folder-btn = Abrir carpeta…
settings-sync-add-folder-desc = Abre cualquier carpeta del equipo directamente como espacio de trabajo sin copiar archivos ni escribir configuraciones ocultas
settings-sync-add-icloud = iCloud
settings-sync-add-icloud-btn = Añadir carpeta de iCloud
settings-sync-add-icloud-desc = Crea o abre una carpeta de Plinth en iCloud Drive, sincronizada automáticamente por el sistema
settings-sync-channel-git = Git
settings-sync-channel-github = GitHub
settings-sync-channel-s3 = S3 / R2
settings-sync-channel-webdav = WebDAV
settings-sync-conflict-ask = Preguntar siempre
settings-sync-conflict-ask-short = Preguntar siempre
settings-sync-conflict-auto = Combinar automáticamente (recomendado)
settings-sync-conflict-auto-short = Combinación automática
settings-sync-conflict-policy = Gestión de conflictos
settings-sync-conflict-policy-desc = Combinar automáticamente los cambios sin solapamiento del disco o de la sincronización cuando sea posible
settings-sync-demo-no-workspace = Ningún espacio de trabajo abierto
settings-sync-folder-added = Se ha añadido «{ $name }» ({ $provider })
settings-sync-folder-removed = Se ha quitado «{ $name }» de favoritos (los archivos del disco se conservan)
settings-sync-folders-empty = Todavía no hay carpetas favoritas. Añade iCloud Drive o una carpeta local abajo.
settings-sync-form-bucket-or-repo = Bucket o propietario/repo
settings-sync-form-bucket-placeholder = mi-bucket o propietario/repo
settings-sync-form-channel = Canal de sincronización
settings-sync-form-channel-desc = Elige un repositorio Git local, API de GitHub, almacenamiento S3/R2 o WebDAV
settings-sync-form-e2ee = Cifrado de extremo a extremo (E2EE)
settings-sync-form-e2ee-desc = Cifra los objetos localmente antes de subirlos al almacenamiento remoto
settings-sync-form-enabled = Activar sincronización remota
settings-sync-form-enabled-desc = Sincronizar este espacio de trabajo al ejecutar una sincronización manual o programada
settings-sync-form-prefix-or-branch = Prefijo o rama
settings-sync-form-prefix-placeholder = main o notas/
settings-sync-form-region = Región (S3)
settings-sync-form-region-placeholder = auto
settings-sync-form-remote-url = Punto de acceso / URL base
settings-sync-form-remote-url-placeholder = https://s3.example.com o URL de WebDAV
settings-sync-form-remove = Quitar vinculación
settings-sync-form-remove-btn = Quitar
settings-sync-form-removed = Se ha quitado la vinculación del canal de sincronización
settings-sync-form-save = Guardar perfil
settings-sync-form-save-btn = Guardar
settings-sync-form-saved = Perfil del canal de sincronización guardado
settings-sync-form-workspace = Espacio de trabajo activo
settings-sync-form-workspace-cloud = { $name } (gestionado por { $provider })
settings-sync-form-workspace-desc = La vinculación de sincronización se aplica a la carpeta abierta actualmente; haz clic para copiar el estado
settings-sync-icloud-failed = No se ha podido crear la carpeta de iCloud: { $error }
settings-sync-icloud-unavailable = iCloud Drive no está activado en este dispositivo. Actívalo primero en Ajustes del Sistema.
settings-sync-now = Sincronizar espacio de trabajo actual
settings-sync-now-btn = Sincronizar ahora
settings-sync-now-desc = Ejecutar el canal de sincronización Git o E2EE configurado para esta carpeta
settings-sync-pin-label = Fijar
settings-sync-profile-form = Configuración del canal de sincronización
settings-sync-profile-form-btn = Configurar…
settings-sync-profile-form-desc = Configura vinculaciones de sincronización de repositorio, almacenamiento de objetos y WebDAV para la carpeta activa
settings-sync-profiles-file = Archivo de configuración de sincronización
settings-sync-profiles-file-btn = Editar configuración…
settings-sync-profiles-file-desc = Edita sync-profiles.json para los canales Git, S3/R2 o WebDAV
settings-sync-provider-dropbox = Sincronizado por Dropbox
settings-sync-provider-google-drive = Sincronizado por Google Drive
settings-sync-provider-icloud = Sincronizado por iCloud
settings-sync-provider-local = Carpeta local
settings-sync-provider-onedrive = Sincronizado por OneDrive
settings-sync-remove-label = Quitar
settings-sync-status-active = { $provider } · { $count } guardadas
settings-sync-status-copied = Se ha copiado el resumen del estado de sincronización
settings-sync-status-none = Sin espacio de trabajo · { $count } guardadas
settings-sync-status-overview = Estado de sincronización
settings-sync-status-overview-desc = Consulta la detección de la nube y las carpetas favoritas; haz clic para copiar el resumen
settings-sync-unpin-label = Fijada
settings-tab-bar-mode = Barra de pestañas
settings-tab-bar-mode-always = Mostrar siempre
settings-tab-bar-mode-always-short = Siempre
settings-tab-bar-mode-desc = Mostrar la ruta para un solo archivo o mostrar siempre la barra de pestañas
settings-tab-bar-mode-multi-only = Solo con varias pestañas
settings-tab-bar-mode-multi-only-short = Varias pestañas
settings-tab-style = Estilo de pestañas
settings-tab-style-desc = Aspecto de las pestañas cuando hay varios documentos abiertos: unidas a la tarjeta del editor o como cápsulas suaves en la barra superior
settings-tab-style-joined = Unidas
settings-tab-style-pill = Cápsulas
settings-tab-width = Ancho de tabulación
settings-tab-width-desc = Número de espacios por nivel de sangría en el modo de código fuente y en los bloques de código Markdown
settings-template-date-format = Formato de fecha
settings-template-date-format-desc = Formato predeterminado para { "{{" }date{ "}}" }, «Insertar fecha actual» y /date (p. ej., YYYY-MM-DD).
settings-template-time-format = Formato de hora
settings-template-time-format-desc = Formato predeterminado para { "{{" }time{ "}}" } e «Insertar hora actual» (p. ej., HH:mm).
settings-templates-folder = Carpeta de plantillas
settings-templates-folder-absolute = La ruta de la carpeta de plantillas debe ser relativa al espacio de trabajo.
settings-templates-folder-desc = Ruta de las plantillas Markdown relativa al espacio de trabajo. Déjala vacía para detectar .templates/ y templates/.
settings-templates-folder-invalid = La ruta de la carpeta de plantillas contiene un carácter no válido.
settings-templates-folder-placeholder = Automática (.templates / templates)
settings-templates-folder-traversal = La ruta de la carpeta de plantillas no puede contener «..».
settings-terminal-application-priority = Prioridad a la aplicación del terminal
settings-terminal-application-priority-desc = Pasar los atajos a la aplicación del terminal, manteniendo la gestión del terminal, copiar y pegar
settings-terminal-confirm-close = Confirmar antes de cerrar
settings-terminal-confirm-close-desc = Preguntar antes de cerrar una pestaña que aún esté ejecutando un programa
settings-terminal-copy-on-select = Copiar al seleccionar
settings-terminal-copy-on-select-desc = Copiar automáticamente el texto seleccionado al portapapeles
settings-terminal-font = Fuente
settings-terminal-font-default = Igual que el editor
settings-terminal-font-size = Tamaño de fuente del terminal: { $size } px
settings-terminal-font-size-limit = El tamaño de fuente del terminal ya es de { $size } px y no se puede ajustar más
settings-terminal-module = Terminal
settings-terminal-module-desc = Activar el terminal integrado, sus comandos y su página de configuración
settings-terminal-option-as-meta = Tecla Meta
settings-terminal-option-as-meta-both = Ambas ⌥
settings-terminal-option-as-meta-desc = Enviar un prefijo Esc en lugar de escribir caracteres especiales con la tecla ⌥ elegida
settings-terminal-option-as-meta-left = Izquierda ⌥
settings-terminal-option-as-meta-none = Ninguna
settings-terminal-option-as-meta-right = Derecha ⌥
settings-terminal-position = Posición del panel
settings-terminal-position-bottom = Abajo
settings-terminal-position-right = Derecha
settings-terminal-prompt = Símbolo del sistema de Plinth
settings-terminal-prompt-desc = Sustituye el indicador predeterminado por la carpeta, la rama de Git y el estado de salida
settings-terminal-shell = Shell predeterminado
settings-terminal-shell-custom = Comando personalizado…
settings-terminal-shell-default = Predeterminado del sistema
settings-terminal-shell-desc = Shell para los nuevos terminales; pon entre comillas las rutas que contengan espacios
settings-terminal-shell-integration = Integración del shell
settings-terminal-shell-integration-desc =
    { $platform ->
        [windows] Agrupar la salida de WSL por comando y cargar entornos de Python automáticamente
       *[other] Agrupar la salida por comando y cargar entornos de Python automáticamente
    }
settings-terminal-shell-placeholder = Introduce un comando
settings-terminal-size = Tamaño de fuente del terminal
settings-terminal-tab-position = Posición de las pestañas
settings-terminal-tab-position-right = Derecha
settings-terminal-tab-position-top = Arriba
settings-text-direction = Dirección del texto
settings-text-direction-auto = Automático
settings-text-direction-ltr = LTR
settings-text-direction-rtl = RTL
settings-text-width-full = Completo
settings-text-width-narrow = Estrecho
settings-text-width-standard = Estándar
settings-text-width-wide = Ancho
settings-theme = Apariencia
settings-theme-auto = Automático
settings-theme-builder = Tema actual
settings-theme-builder-btn = Personalizar en línea ↗
settings-theme-builder-desc = Edita en línea una copia con tus colores y estilos actuales.
settings-theme-builder-large = El tema es demasiado grande para un enlace. Expórtalo e importa el archivo en el sitio web.
settings-theme-colorway = Paleta
settings-theme-copy-hint = El original permanece intacto.
settings-theme-copy-preview = Vista previa de los cambios
settings-theme-copy-save = Guardar y usar la copia
settings-theme-dark = Oscuro
settings-theme-defaults = Restaurar tema predeterminado
settings-theme-defaults-btn = Restaurar valores predeterminados
settings-theme-defaults-desc = Restablece los temas claro y oscuro y el color de acento. Se conservan los temas personalizados.
settings-theme-defaults-done = Se han restaurado el tema y el color de acento predeterminados
settings-theme-delete-confirm = ¿Eliminar «{ $name }»?
settings-theme-delete-detail = Esto eliminará permanentemente el paquete de tema local { $id }. Cualquier apariencia que lo use volverá al valor predeterminado. Los documentos no se verán afectados.
settings-theme-error-already-exists = El tema { $id } ya está instalado.
settings-theme-error-cannot-remove = No se puede eliminar el tema integrado o no válido { $id }.
settings-theme-error-dir-not-found = No se encontró el directorio del tema.
settings-theme-error-invalid-id = ID de tema personalizado no válido: { $id }.
settings-theme-error-missing-dir = theme.toml no tiene ningún directorio de paquete.
settings-theme-error-not-package-dir = { $id } no es un directorio de paquete de tema.
settings-theme-error-select-package = Selecciona un archivo .toml o la carpeta de un paquete de tema.
settings-theme-export = Crear copia de seguridad o compartir
settings-theme-export-btn = Exportar tema…
settings-theme-export-desc = Guarda un archivo .toml sin fuentes ni imágenes.
settings-theme-export-failed = No se ha podido exportar el tema: { $error }
settings-theme-exported = Se ha exportado el tema actual
settings-theme-import-changed = El ID del tema ha cambiado. Vuelve a seleccionar el archivo.
settings-theme-import-desc = Elige un archivo .toml descargado o un paquete de tema local.
settings-theme-install-failed = No se pudo instalar el tema: { $error }
settings-theme-installed = Tema { $id } instalado
settings-theme-light = Claro
settings-theme-mix-previewing = Vista previa adaptativa
settings-theme-mix-reset = Restablecer
settings-theme-mix-save = Guardar
settings-theme-mix-saved = Tema personalizado { $name } guardado
settings-theme-mix-shuffle = Tema aleatorio
settings-theme-option-default = Predeterminado del tema
settings-theme-package = Aplicar un archivo de tema
settings-theme-palette-copy = { $name } · Personalizado
settings-theme-reload-failed = No se pudo recargar el tema: { $error }
settings-theme-remove = Eliminar tema
settings-theme-remove-failed = No se pudo eliminar el tema: { $error }
settings-theme-removed = Tema { $id } eliminado
settings-theme-replace-button = Reemplazar
settings-theme-replace-confirm = El tema «{ $id }» ya está instalado. ¿Quieres reemplazarlo?
settings-theme-replace-detail = El paquete de tema existente se reemplazará por los archivos recién importados.
settings-theme-replaced = Tema { $id } reemplazado
settings-theme-reveal = Mostrar en carpeta
settings-theme-rhythm = Ritmo de lectura
settings-theme-rhythm-desc = Ajusta el interlineado, el espaciado entre párrafos y la anchura. Tus ajustes manuales tienen prioridad.
settings-theme-shared = Claro y oscuro
settings-theme-studio = Personalizar tema
settings-theme-studio-btn = Personalizar
settings-theme-studio-desc = Personaliza los colores de la interfaz, la tipografía, los estilos de elementos y theme.toml
settings-theme-used-when-dark = Se usará { $name } en apariencia oscura
settings-theme-used-when-light = Se usará { $name } en apariencia clara
settings-themes-directory = Directorio de temas
settings-themes-open = Abrir carpeta
settings-title = Configuración
settings-trash-dest-permanent = Eliminar
settings-trash-dest-system = Papelera
settings-trash-dest-workspace = .trash/
settings-trash-destination = Destino al eliminar
settings-trash-destination-desc = Mueve los archivos eliminados a la Papelera del sistema, a .trash/ o elimínalos permanentemente
settings-tree-menu-style = Estilo del menú contextual
settings-tree-menu-style-desc = «Notas primero» prioriza las acciones de nota; «Explorador de archivos» muestra las acciones de archivo
settings-tree-menu-style-file-explorer = Explorador de archivos
settings-tree-menu-style-note-first = Notas primero
settings-tree-sort-created-desc = Fecha de creación
settings-tree-sort-modified-desc = Fecha de modificación
settings-tree-sort-name-asc = Nombre (A-Z)
settings-tree-sort-name-desc = Nombre (Z-A)
settings-tree-sort-order = Orden de clasificación
settings-tree-sort-order-desc = Cómo se ordenan las carpetas y las notas en la barra lateral
settings-typewriter-sync-focus = Vincular con el modo concentración
settings-typewriter-sync-focus-desc = Activar o desactivar el modo concentración junto con el modo máquina de escribir
settings-typography-reset = Restablecer valores predeterminados
settings-ui-animations = Animaciones de la interfaz
settings-ui-animations-desc = Desactiva las animaciones sin cambiar las preferencias inferiores
settings-ui-font = Fuente de la interfaz
settings-ui-zoom = Zoom de la interfaz
settings-uninstall-cli = Desinstalar
settings-update-channel = Canal de actualizaciones
settings-update-channel-beta = Beta
settings-update-channel-desc = Beta ofrece acceso anticipado a nuevas funciones. La próxima comprobación de actualizaciones usará el canal seleccionado.
settings-update-channel-stable = Estable
settings-update-channel-stable-confirm = ¿Cambiar al canal de actualizaciones Estable?
settings-update-channel-stable-confirm-btn = Cambiar a Estable
settings-update-channel-stable-confirm-detail = Cambiar de canal conserva tus notas locales y tu configuración. Para instalar la versión estable ahora, busca actualizaciones manualmente después de cambiar y sigue las indicaciones.
settings-update-manual-rollback-btn = Abrir lanzamientos
settings-update-manual-rollback-detail = Para volver a una versión estable anterior debes descargar el instalador desde la página oficial de lanzamientos y reemplazar Plinth después de cerrarlo. Tus notas y ajustes locales se mantendrán intactos.
settings-update-manual-rollback-title = La versión estable { $version } está disponible
settings-updates = Buscar actualizaciones
settings-updates-checking = Buscando actualizaciones…
settings-updates-download-because = Error en la descarga. { $reason }
settings-updates-download-failed = No se pudo descargar la actualización. Inténtalo de nuevo.
settings-updates-downloading = Descargando { $version }: { $percent } %
settings-updates-failed = No se pudieron buscar actualizaciones. Inténtalo de nuevo más tarde.
settings-updates-failed-because = No se pudieron buscar actualizaciones: { $reason }
settings-updates-failed-title = No se pudieron buscar actualizaciones
settings-updates-found = La versión { $version } está disponible
settings-updates-found-download = La versión { $version } está disponible. Selecciona «Actualizar» para abrir las descargas.
settings-updates-found-pacman = La versión { $version } está disponible. Ejecuta sudo pacman -Syu para actualizar
settings-updates-found-scoop = La versión { $version } está disponible. Ejecuta scoop update plinth para actualizar
settings-updates-idle = Aún no se ha comprobado
settings-updates-latest = Plinth está actualizado
settings-updates-off = Las actualizaciones dentro de la aplicación no están disponibles en esta compilación
settings-updates-package-installation = Tipo de instalador desconocido. Revisa la carpeta de instalación.
settings-updates-package-signature = Actualización bloqueada. No se pudo verificar la firma del paquete.
settings-updates-package-size = Actualización bloqueada. El tamaño del paquete no coincide con la fuente de actualizaciones.
settings-updates-package-storage = No se puede guardar la actualización. Comprueba el espacio en disco y los permisos.
settings-updates-ready = Se ha descargado { $version }. Reinicia o cierra Plinth para instalarla.
settings-updates-signature = Plinth no pudo verificar la firma de la fuente de actualizaciones y bloqueó la actualización. Inténtalo de nuevo más tarde.
settings-updates-verifying = Verificando la actualización { $version }…
settings-version = Versión
settings-version-copied = Versión { $version } copiada
settings-website = Sitio web
settings-word-count-chars = Caracteres (sin espacios)
settings-word-count-chars-spaces = Caracteres (con espacios)
settings-word-count-words = Palabras
settings-word-wrap = Ajuste de línea
settings-word-wrap-desc = Ajusta las líneas largas al ancho del editor sin modificar el archivo
settings-workspace-active-badge = Activo
settings-workspace-config = Configuración del espacio de trabajo
settings-workspace-config-missing = No hay configuración del espacio de trabajo en { $path }
settings-workspace-config-no-folder = Abre una carpeta para editar la configuración del espacio de trabajo
settings-workspace-config-open = Abrir archivo
settings-workspace-config-path = Abrir .plinth/config.json del espacio de trabajo actual
settings-workspace-create-label = Crear
settings-workspace-image-folder = Confirmar ubicación
settings-workspace-image-folder-desc = Solo se ven afectadas las nuevas imágenes de este espacio de trabajo.
settings-workspace-image-folder-no-workspace = Abre una carpeta para configurar
settings-workspace-kind-managed = Integrado
settings-workspace-new-managed = Nuevo espacio de trabajo
settings-workspace-new-managed-btn = Nuevo espacio de trabajo…
settings-workspace-new-managed-desc = Crea un nuevo espacio de trabajo dentro de Plinth con una nota de bienvenida inicial
settings-workspace-new-placeholder = p. ej., Notas de lectura, Trabajo
settings-workspace-new-title = Nuevo espacio de trabajo
settings-workspace-rename-field = Nombre del espacio de trabajo
settings-workspace-rename-label = Renombrar
settings-workspace-rename-placeholder = Introduce un nuevo nombre para el espacio de trabajo
settings-workspace-rename-title = Renombrar espacio de trabajo
settings-workspace-renamed = Espacio de trabajo renombrado a «{ $name }»
settings-zoom = Zoom { $zoom } %
settings-zoom-limit = El zoom ya está al { $zoom } % y no se puede ajustar más
sync-disabled = La sincronización está en pausa para este perfil de carpeta en sync-profiles.json
sync-done = Sincronización completada ({ $up } subidos, { $down } descargados, { $merged } combinados)
sync-done-warnings = Sincronización completada con advertencias ({ $up } subidos, { $down } descargados, { $merged } combinados, { $conflicts } conflictos, { $collisions } colisiones de mayúsculas y minúsculas)
sync-double-sync-blocked = «{ $provider }» ya gestiona esta carpeta. Para evitar conflictos de doble sincronización, la sincronización integrada no puede vincular carpetas en la nube del sistema.
sync-e2ee-passphrase-missing = Falta la frase de contraseña E2EE para este perfil en sync-credentials.json
sync-failed = Error al sincronizar el espacio de trabajo: { $error }
sync-git-clean = El repositorio Git del espacio de trabajo ya está actualizado
sync-git-committed-local = Cambios del espacio de trabajo confirmados en el repositorio Git local (sin destino de envío remoto)
sync-git-conflict-restored = Se ha producido un conflicto al ejecutar git pull. Se ha cancelado el rebase y se han conservado los commits locales. Resuelve el conflicto antes de volver a sincronizar.
sync-git-history-blocked = Los commits pendientes de envío incluyen archivos privados de .plinth. Revísalos antes de sincronizar.
sync-git-metadata-blocked = Git incluye archivos privados de .plinth. Revisa los archivos bajo seguimiento y las reglas de exclusión antes de sincronizar.
sync-git-operation-active = Hay una operación de Git sin terminar. Revisa el repositorio antes de volver a sincronizar.
sync-git-pushed = Cambios del espacio de trabajo confirmados y enviados al repositorio Git remoto
sync-git-target-unclear = Para sincronizar con Git, la rama de seguimiento de la rama actual debe ser el único destino del push.
sync-in-progress = La sincronización del espacio de trabajo ya está en curso
sync-metadata-root-blocked = Elige la carpeta que contiene tus notas. No puedes sincronizar .plinth ni sus subcarpetas por separado.
sync-no-workspace = Abre una carpeta antes de ejecutar la sincronización del espacio de trabajo
sync-not-configured = No se encontró ningún perfil de sincronización personalizado para esta carpeta. Edita sync-profiles.json o vincula un repositorio Git local.
sync-profiles-unavailable = No se pudo localizar el directorio de configuración para los perfiles de sincronización
sync-project-config-limit = La configuración del espacio de trabajo supera los 4 MiB. Se ha detenido la sincronización de { $path }.
sync-started = Sincronizando espacio de trabajo…
sync-web-unsupported = La sincronización del espacio de trabajo no está disponible en la vista previa web
## terminal
terminal-close-confirm = ¿Finalizar “{ $name }”?
terminal-close-confirm-detail = Al cerrar esta pestaña del terminal se finalizará el programa que se está ejecutando en ella.
terminal-close-folder-confirm-detail = Aún hay programas ejecutándose en el terminal. Al cerrar la carpeta se finalizarán.
terminal-close-folder-confirm-many =
    { $count ->
        [one] ¿Cerrar la carpeta y finalizar { $count } programa en ejecución?
       *[other] ¿Cerrar la carpeta y finalizar { $count } programas en ejecución?
    }
terminal-close-folder-confirm-one = ¿Cerrar la carpeta y finalizar “{ $name }”?
terminal-close-window-confirm-detail = Aún hay programas ejecutándose en el terminal de esta ventana. Al cerrar la ventana se finalizarán.
terminal-close-window-confirm-many =
    { $count ->
        [one] ¿Cerrar la ventana y finalizar { $count } programa en ejecución?
       *[other] ¿Cerrar la ventana y finalizar { $count } programas en ejecución?
    }
terminal-close-window-confirm-one = ¿Cerrar la ventana y finalizar “{ $name }”?
terminal-command-copied = Comando copiado
terminal-command-failed = { $name } falló con el código de salida { $code } ({ $duration })
terminal-command-fallback = Comando
terminal-command-finished = { $name } finalizó ({ $duration })
terminal-disconnected = Se perdió la conexión con el terminal
terminal-dock-bottom = Acoplar abajo
terminal-dock-right = Acoplar a la derecha
terminal-dock-right-narrow = La ventana es demasiado estrecha para acoplarlo a la derecha; se mantiene abajo
terminal-error-position = Error { $index }/{ $total }: { common-key-enter } Abrir
terminal-find-no-results = Sin resultados
terminal-find-placeholder = Buscar en el terminal
terminal-find-searching = Buscando…
terminal-folded-lines-unit =
    { $count ->
        [one] línea
       *[other] líneas
    }
terminal-helper-exited = El asistente del terminal se cerró
terminal-helper-missing = No se encontró el asistente del terminal; reinstala Plinth
terminal-helper-start-failed = No se pudo iniciar el asistente del terminal: { $error }
terminal-helper-version-mismatch = La versión del asistente del terminal no coincide con Plinth; reinstala Plinth
terminal-link-open-failed = No se pudo abrir el enlace: { $error }
terminal-module-disabled = El módulo de terminal no está activado
terminal-needs-conpty = El terminal necesita Windows 10 versión 1809 o posterior
terminal-new = Nuevo terminal
terminal-no-error-location = No se encontraron ubicaciones de archivo en la salida del último comando fallido
terminal-no-failed-commands = No hay comandos fallidos
terminal-notification = { $title }: { $body }
terminal-paste-confirm =
    { $count ->
        [one] ¿Pegar { $count } línea en el terminal?
       *[other] ¿Pegar { $count } líneas en el terminal?
    }
terminal-paste-confirm-detail = El programa del terminal no tiene activado el pegado entre corchetes, por lo que cada línea se ejecutará de inmediato como un comando independiente.
terminal-process-exited = Proceso finalizado (código de salida { $code })
terminal-python-confirm = ¿Cargar el entorno de Python de este proyecto en los terminales?
terminal-python-confirm-action = Cargar
terminal-python-confirm-decline = No cargar
terminal-python-confirm-detail = El entorno está en { $path }. Una vez cargado, sus programas se ejecutarán antes que los comandos del sistema con el mismo nombre. Cárgalo solo si confías en este proyecto.
terminal-quit-confirm-detail = Aún hay programas ejecutándose en el terminal. Al salir de Plinth se finalizarán.
terminal-quit-confirm-many =
    { $count ->
        [one] ¿Salir y finalizar { $count } programa en ejecución?
       *[other] ¿Salir y finalizar { $count } programas en ejecución?
    }
terminal-quit-confirm-one = ¿Salir y finalizar “{ $name }”?
terminal-quoted-command = “{ $command }”
terminal-restart = Reiniciar
terminal-restart-confirm = ¿Reiniciar este terminal?
terminal-restart-confirm-action = Reiniciar
terminal-restart-confirm-detail = Se perdió la conexión con este terminal. Al reiniciar se finalizarán los programas que sigan ejecutándose en él.
terminal-selection-copied = Selección copiada
terminal-shell-select = Seleccionar shell
terminal-switch-folder-confirm-button = Abrir
terminal-switch-folder-confirm-detail = Aún hay programas ejecutándose en el terminal. Al abrir otra carpeta en esta ventana se cerrarán los terminales de la carpeta actual y se finalizarán.
terminal-switch-folder-confirm-many =
    { $count ->
        [one] ¿Abrir otra carpeta y finalizar { $count } programa en ejecución?
       *[other] ¿Abrir otra carpeta y finalizar { $count } programas en ejecución?
    }
terminal-switch-folder-confirm-one = ¿Abrir otra carpeta y finalizar “{ $name }”?
terminal-tab-default-name = Terminal
## workspace
menu-copy-folder-prompt = Copiar el contenido de la carpeta como Markdown
menu-copy-image-failed = No se ha podido copiar la imagen
menu-copy-image-pixels = Copiar imagen
menu-copy-link-address = Copiar dirección del enlace
menu-copy-link-text = Copiar texto del enlace
menu-image-pixels-copied = Imagen copiada
menu-open-default-app = Abrir con la aplicación predeterminada
properties-add = Añadir propiedad
properties-add-item = Añadir elemento
properties-apply = Aplicar
properties-array = Array
properties-boolean = Booleano
properties-calendar-month = { $year }-{ $month }
properties-cannot-edit = Este cambio no se puede aplicar de forma segura al YAML existente.
properties-check = Marcar
properties-checkbox = Casilla de verificación
properties-choice-caption = Selecciona o crea una opción
properties-choice-create = ＋  Crear «{ $name }»
properties-choice-empty = Escribe un nombre para crear la primera opción
properties-choice-placeholder = Buscar o crear una opción…
properties-clear = Borrar
properties-conversion-resets = Requiere restablecer el valor
properties-convert-to = Convertir a
properties-copy-yaml = Copiar como bloque de código YAML
properties-date = Fecha
properties-date-display = { $year }-{ $month }-{ $day }
properties-delete-field = Eliminar propiedad
properties-edit = Editar propiedad
properties-empty-value = Vacío
properties-inline-flow = Flujo en línea
properties-insert-above = Insertar arriba
properties-insert-below = Insertar abajo
properties-invalid-value = Este valor no coincide con el tipo de propiedad
properties-invalid-yaml = Introduce propiedades YAML válidas antes de salir del editor.
properties-item-placeholder = Añadir un elemento
properties-link = Enlace
properties-list = Lista de texto
properties-list-to-block = Cambiar a lista de bloque
properties-list-to-inline = Cambiar a lista en línea
properties-move-down = Mover abajo
properties-move-up = Mover arriba
properties-multi-select = Selección múltiple
properties-name = Nombre
properties-name-placeholder = p. ej., Autor
properties-null = Nulo
properties-number = Número
properties-object = Objeto
properties-options = Opciones
properties-paste-yaml = Pegar bloque de código YAML
properties-remove-item = Quitar elemento
properties-reset-to = Restablecer a
properties-reset-warning = El valor actual no se puede convertir sin pérdida y se restablecerá al aplicar.
properties-select = Selección única
properties-source-cancel = Cancelar
properties-source-done = Hecho
properties-tab-fields = Campos
properties-tab-yaml = YAML
properties-text = Texto
properties-title = Propiedades
properties-today = Hoy
properties-toggle-list-style = Cambiar estilo de lista (en línea / bloque)
properties-type = Tipo
properties-uncheck = Desmarcar
properties-unsupported-value = YAML complejo (conservado)
properties-url = URL
properties-value = Valor
properties-view-source = Código fuente YAML
properties-weekdays = Do|Lu|Ma|Mi|Ju|Vi|Sá
workspace-add-folder-failed = No se ha podido añadir «{ $name }»: { $error }
workspace-add-folder-none = Abre primero una carpeta
workspace-add-folder-overlaps = Esa carpeta ya está en la ventana o contiene una carpeta que ya lo está
workspace-add-folder-remote = Todavía no se admite añadir carpetas para carpetas remotas
workspace-add-folder-skipped = Estas carpetas ya no están disponibles y no se han restaurado: { $names }
workspace-add-notebook = Abrir carpeta…
workspace-backlinks-incomplete = Análisis de retroenlaces incompleto. El recuento de referencias no está disponible.
workspace-backup-failed = No se han podido guardar en la copia de seguridad los cambios sin guardar: { $error }
workspace-backup-interrupted = La tarea de copia de seguridad se detuvo antes de confirmar la escritura.
workspace-backup-locked = Esta carpeta está abierta en otra ventana de Plinth; los cambios sin guardar de esta ventana no se respaldarán automáticamente
workspace-backup-unreadable = Algunos borradores no se han podido restaurar. Comprueba los archivos de copia de seguridad en { $paths }.
workspace-base-incomplete = La tabla solo muestra las notas que se pudieron leer.
workspace-breadcrumb-empty = Carpeta vacía
workspace-breadcrumb-more = { $count ->
        [one] { $count } elemento más sin mostrar
       *[other] { $count } elementos más sin mostrar
    }
workspace-breadcrumb-read-failed = No se ha podido leer: { $error }
workspace-close-dont-save = No guardar
workspace-close-more-files = { $count ->
        [one] …y { $count } archivo más
       *[other] …y { $count } archivos más
    }
workspace-close-save = Guardar
workspace-close-save-all = Guardar todo
workspace-close-save-detail = Si no guardas los cambios, se perderán.
workspace-close-save-many = { $count ->
        [one] ¿Quieres guardar los cambios del siguiente archivo ({ $count })?
       *[other] ¿Quieres guardar los cambios de los siguientes { $count } archivos?
    }
workspace-close-save-one = ¿Quieres guardar los cambios realizados en «{ $name }»?
workspace-close-save-recoverable = «No guardar» deja intactos los archivos originales. Los borradores de texto con contenido se conservan durante 30 días en «Configuración → Recuperar borradores».
workspace-compare-binary = «{ $name }» es un archivo binario y no se puede comparar
workspace-compare-identical = «{ $left }» y «{ $right }» son idénticos
workspace-compare-read-failed = No se ha podido leer «{ $name }»: { $error }
workspace-compare-too-large = «{ $name }» es demasiado grande para compararlo
workspace-conflict-modified = Otra aplicación ha modificado «{ $name }»
workspace-deleted-banner = «{ $name }» se ha eliminado del disco
workspace-deleted-close = Cerrar pestaña
workspace-deleted-on-disk = «{ $name }» se ha eliminado del disco y no se ha guardado automáticamente; guárdalo para volver a crearlo
workspace-deleted-on-disk-key = «{ $name }» se ha eliminado del disco y no se ha guardado automáticamente; pulsa { $key } para volver a crearlo
workspace-deleted-recreate = Volver a crear
workspace-deleted-recreate-confirm = Volver a crear archivo
workspace-deleted-recreate-detail = Este archivo y las carpetas principales eliminadas ya no existen en el disco. ¿Volver a crearlos con el contenido de esta pestaña?
workspace-deleted-recreate-title = ¿Volver a crear «{ $name }»?
workspace-deleted-tabs = { $names } se han eliminado del disco
workspace-disk-conflicts = { $names } han cambiado en el disco y entran en conflicto con cambios sin guardar; cambia a cada pestaña para elegir qué versión conservar
workspace-doc-outline-pin = Fijar esquema
workspace-doc-outline-unpin = Desfijar esquema
workspace-drop-action-embed-image = Insertar imagen
workspace-drop-action-folder = Añadir o abrir carpeta
workspace-drop-action-insert-link = Insertar enlace
workspace-drop-action-insert-text = Insertar texto
workspace-drop-action-new-tab = Abrir en una pestaña nueva
workspace-drop-action-open = Abrir
workspace-drop-action-remote-tab-copy = Copiar pestaña aquí
workspace-drop-action-remote-tab-move = Mover pestaña aquí
workspace-drop-action-split = Abrir en vista dividida
workspace-drop-file-insert-link = Insertar enlace relativo
workspace-drop-file-open = Abrir archivo
workspace-drop-files-ask = ¿Abrir los archivos que has soltado o insertar enlaces relativos?
workspace-drop-folder-add = Añadir
workspace-drop-folder-ask = ¿Añadir «{ $name }» como carpeta o abrirla?
workspace-drop-folder-ask-copy = ¿Añadir «{ $name }» como carpeta o copiarla en «{ $folder }»?
workspace-drop-folder-ask-detail = Una carpeta añadida se muestra junto a la actual; al abrirla se sustituye la carpeta actual.
workspace-drop-folder-copy = Copiar
workspace-drop-folder-copy-detail = Una carpeta añadida se muestra junto a la actual y no cambia nada en el disco.
workspace-drop-folder-open = Abrir
workspace-drop-to-open = Arrastra un archivo o una carpeta a la ventana para abrirlo
workspace-export-private-asset = Se ha detenido la exportación. No se ha podido incluir de forma segura un archivo enlazado de .plinth. Mueve el adjunto a una carpeta normal y actualiza el enlace.
workspace-find-close = Cerrar
workspace-find-count = { $count ->
        [one] { $count }{ $more } coincidencia
       *[other] { $count }{ $more } coincidencias
    }
workspace-find-filter-lines = Mostrar solo las líneas coincidentes
workspace-find-match-case = Distinguir mayúsculas y minúsculas
workspace-find-next = Siguiente coincidencia
workspace-find-no-results = Sin resultados
workspace-find-placeholder = Buscar
workspace-find-previous = Coincidencia anterior
workspace-find-regex-invalid = Expresión regular no válida
workspace-find-replace = Reemplazar
workspace-find-replace-all = Reemplazar todo
workspace-find-replace-placeholder = Reemplazar
workspace-find-searching = Buscando…
workspace-find-use-regex = Usar expresión regular
workspace-find-whole-word = Solo palabras completas
workspace-folder-missing = No se ha encontrado «{ $path }»
workspace-font-missing = No se han podido usar las fuentes configuradas { $fonts }; se usa la fuente predeterminada
workspace-font-missing-item = { $key } «{ $name }»
workspace-font-missing-key = No se han podido usar las fuentes configuradas { $fonts }; se usa la fuente predeterminada (pulsa { $key } para abrir Configuración)
workspace-font-unusable = No se puede usar esta fuente; elige otra
workspace-goto-placeholder = línea:columna
workspace-goto-title = Ir a la línea
workspace-goto-total = { $count ->
        [one] { $count } línea
       *[other] { $count } líneas
    }
workspace-group-count = { $name } +{ $count }
workspace-group-rename-button = Renombrar
workspace-group-rename-label = Nombre
workspace-group-rename-placeholder = Déjalo vacío para usar el nombre de la carpeta
workspace-group-rename-title = Renombrar este grupo de carpetas
workspace-hidden-toast = Se ha quitado «{ $name }» de la lista del espacio de trabajo (los archivos locales no se han modificado)
workspace-hide-from-list = Quitar de la lista
workspace-history-author-external = Externo
workspace-history-author-human = Tú
workspace-history-required = No se pudo guardar ni verificar la versión anterior. El archivo no se ha modificado. { $error }
workspace-history-unavailable = El historial local no está disponible. El archivo no se ha modificado.
workspace-icloud-downloading = Descargando de iCloud
workspace-icloud-online-only = Solo en iCloud. Se descargará al abrirlo.
workspace-indent-detected = Sangría detectada en el contenido: { $indent }
workspace-jump-list-recent = Carpetas recientes
workspace-jump-list-recent-files = Archivos recientes
workspace-key-path-copied = Se ha copiado { $path }
workspace-key-path-none = El cursor no está en una clave de JSON, YAML o TOML
workspace-legacy-history-incomplete = No se han podido mostrar algunas versiones anteriores del espacio de trabajo. Puede que el historial esté incompleto, no esté disponible o sea demasiado grande.
workspace-library-create-failed = No se ha podido crear la nota: { $error }
workspace-links-incomplete = Análisis de enlaces incompleto. Es posible que algunas referencias sigan sin actualizarse.
workspace-links-skipped = Se han omitido { $files } notas que han cambiado o no se han podido escribir de forma segura. Comprueba sus enlaces.
workspace-links-updated = Se han actualizado { $links } enlaces en { $files } notas
workspace-list-separator = { ", " }
workspace-local-history-count = { $count ->
        [1] 1 versión
       *[other] { $count } versiones
    }
workspace-local-history-empty = Aún no hay instantáneas locales para este archivo (se crean al guardar)
workspace-local-history-move-failed = El elemento se ha movido, pero parte del historial de versiones no se ha podido mover. Comprueba el archivo antes de restaurar una versión. { $error }
workspace-local-history-no-file = Guarda el documento antes de ver el historial de versiones local
workspace-local-history-placeholder = Filtrar instantáneas locales por hora o fragmento…
workspace-local-history-read-failed = No se ha podido leer esta versión. El documento permanece intacto.
workspace-local-history-restored = Se ha restaurado la instantánea local de { $time }
workspace-manage-workspaces = Gestionar espacios de trabajo…
workspace-merged-note-stem = Notas combinadas
workspace-new-managed = Nuevo espacio de trabajo…
workspace-new-tab = Nueva pestaña
workspace-no-open-file = No hay ningún archivo abierto
workspace-note-link-choose = Elige una nota para este enlace…
workspace-note-links-loading = Cargando enlaces de notas…
workspace-notebook-flat-empty = Todavía no hay notas en esta carpeta
workspace-notebook-more-folders = Más carpetas…
workspace-notebook-new-tab = Nueva pestaña
workspace-notebook-open-folder = Abrir carpeta…
workspace-notebook-open-tabs = Documentos abiertos
workspace-notebook-recent-workspaces = Espacios de trabajo recientes
workspace-notebook-search-empty = No hay notas coincidentes
workspace-notebook-time-days = Hace { $count } días
workspace-notebook-time-hours = Hace { $count } h
workspace-notebook-time-just-now = Ahora mismo
workspace-notebook-time-minutes = Hace { $count } min
workspace-notebook-time-yesterday = Ayer
workspace-notes-merged = { $count ->
        [one] Se ha combinado { $count } nota en «{ $name }»
       *[other] Se han combinado { $count } notas en «{ $name }»
    }
workspace-notice-cancel = Cancelar
workspace-notice-release-notes = Ver notas de la versión
workspace-notice-save-as = Guardar como…
workspace-open-app-failed = No se pudo abrir «{ $app }»: { $error }
workspace-open-default-app-failed = No se pudo abrir con la aplicación predeterminada: { $error }
workspace-open-folder-failed = No se pudo abrir la carpeta «{ $name }»: { $error }
workspace-open-folder-first = Abre primero una carpeta
workspace-open-folder-new-window = Ventana nueva
workspace-open-folder-this-window = Esta ventana
workspace-open-folder-where = ¿Dónde quieres abrir «{ $name }»?
workspace-open-folder-where-detail = Al abrirla en esta ventana se cerrará «{ $current }», junto con sus pestañas y terminales.
workspace-open-overlaps-window = { $name } se solapa con { $other }, que ya está abierta en esta ventana; no se ha vuelto a abrir
workspace-outline-off = El esquema está desactivado en Configuración
workspace-outline-title = Esquema
workspace-personal-name = Personal
workspace-picker-commands = { $count ->
        [one] { $count } comando
       *[other] { $count } comandos
    }
workspace-picker-confirm-enter = Pulsa ↩ de nuevo para confirmar
workspace-picker-failed = No se pudo abrir el selector de archivos: { $error }
workspace-picker-files = { $count ->
        [one] { $count } archivo
       *[other] { $count } archivos
    }
workspace-picker-files-matched = { $total ->
        [one] { $matched } / { $total } archivo
       *[other] { $matched } / { $total } archivos
    }
workspace-picker-folder-count = { $count ->
        [one] { $count } carpeta
       *[other] { $count } carpetas
    }
workspace-picker-folder-empty = No hay archivos en esta carpeta
workspace-picker-folders-new-window = { $platform ->
        [macos] ⌥↩
       *[other] Alt+Intro
    } Abrir en ventana nueva
workspace-picker-folders-placeholder = Buscar por nombre o ruta…
workspace-picker-goto-line = Ir a la línea { $line }
workspace-picker-goto-line-column = Ir a la línea { $line }, columna { $column }
workspace-picker-group-files = Documento
workspace-picker-headings = { $count ->
        [one] { $count } encabezado
       *[other] { $count } encabezados
    }
workspace-picker-indexing = Indexando archivos…
workspace-picker-languages = { $count ->
        [one] { $count } idioma
       *[other] { $count } idiomas
    }
workspace-picker-languages-placeholder = Selecciona un idioma…
workspace-picker-no-matching-commands = No hay comandos coincidentes
workspace-picker-no-matching-files = No hay archivos coincidentes. Los archivos ignorados no se buscan.
workspace-picker-no-matching-folders = No hay carpetas ni archivos coincidentes
workspace-picker-no-matching-languages = No hay idiomas coincidentes
workspace-picker-no-matching-symbols = No hay símbolos coincidentes
workspace-picker-no-matching-templates = No hay plantillas que coincidan
workspace-picker-no-matching-themes = No hay temas coincidentes
workspace-picker-no-recent-folders = No hay carpetas ni archivos abiertos recientemente
workspace-picker-no-results = No hay resultados coincidentes
workspace-picker-no-symbols = No se encontraron símbolos en este archivo
workspace-picker-path-not-found = No existe ningún archivo en esa ruta
workspace-picker-placeholder = Buscar archivos, espacios de trabajo, configuración o comandos…
workspace-picker-recently-opened = Abiertos recientemente
workspace-picker-recently-used = Usados recientemente
workspace-picker-symbols = { $count ->
        [one] { $count } símbolo
       *[other] { $count } símbolos
    }
workspace-picker-symbols-too-large = El archivo es demasiado grande para mostrar símbolos
workspace-picker-templates = { $count ->
        [one] { $count } plantilla
       *[other] { $count } plantillas
    }
workspace-picker-templates-empty = No hay plantillas en { $folder }. Pulsa { common-key-enter } para abrir la carpeta de plantillas
workspace-picker-templates-insert-placeholder = Elige una plantilla para insertarla…
workspace-picker-templates-new-placeholder = Elige una plantilla para una nota nueva…
workspace-picker-theme-builtin = Integrado
workspace-picker-theme-custom = Personalizado
workspace-picker-themes = { $count ->
        [one] { $count } tema
       *[other] { $count } temas
    }
workspace-picker-themes-placeholder = Escribe el nombre de un tema…
workspace-picker-unavailable = No hay ningún selector de archivos disponible. Instala xdg-desktop-portal o arrastra archivos y carpetas a la ventana para abrirlos
workspace-picker-unified-results = { $count ->
        [one] { $count } resultado
       *[other] { $count } resultados
    }
workspace-pin = Fijar espacio de trabajo
workspace-prompt-copied = { $count ->
        [one] Se ha copiado { $count } archivo de texto
       *[other] Se han copiado { $count } archivos de texto
    }
workspace-prompt-copied-limited = { $count ->
        [one] Se ha copiado { $count } archivo de texto y se ha alcanzado el límite de exportación al portapapeles
       *[other] Se han copiado { $count } archivos de texto y se ha alcanzado el límite de exportación al portapapeles
    }
workspace-prompt-no-files = Esta carpeta no contiene archivos de texto válidos
workspace-quoted-name = «{ $name }»
workspace-recent-cleared = Se han borrado los archivos y carpetas recientes
workspace-recent-missing = No se encontró «{ $path }»; se ha eliminado de la lista de recientes
workspace-release-notes-missing = Todavía no hay notas de la versión para { $version }. A continuación se muestran las versiones anteriores.
workspace-release-notes-title = Notas de la versión
workspace-release-notes-updated = Plinth se ha actualizado a la versión { $version }
workspace-reload-all-detail = { $count ->
        [one] { $count } archivo abierto tiene cambios sin guardar. Volver a cargar descartará esos cambios.
       *[other] { $count } archivos abiertos tienen cambios sin guardar. Volver a cargar descartará esos cambios.
    }
workspace-reload-all-discard = Descartar cambios y volver a cargar
workspace-reloaded = Se ha vuelto a cargar { $names }
workspace-reopen-confirm = ¿Descartar los cambios y volver a abrir con otra codificación?
workspace-reopen-confirm-detail = Se perderán todos los cambios sin guardar.
workspace-reopen-changed = El documento ha cambiado. Se ha cancelado la reapertura.
workspace-reopen-dirty = Hay cambios sin guardar; guárdalos o deshazlos antes de volver a abrir
workspace-reopen-discard = Descartar cambios y volver a abrir
workspace-reopen-failed = No se pudo volver a abrir: { $error }
workspace-reopen-lossy = Parte del contenido no se pudo decodificar como { $encoding }; se ha abierto en modo de solo lectura
workspace-reopen-tab-none = No hay pestañas cerradas para volver a abrir
workspace-replace-all-busy = El reemplazo anterior aún no ha terminado; inténtalo de nuevo más tarde
workspace-replace-all-button = Reemplazar
workspace-replace-all-changed = Los resultados de búsqueda han cambiado; vuelve a ejecutar Reemplazar todo
workspace-replace-all-confirm = ¿Reemplazar { $total ->
        [one] { $total } coincidencia
       *[other] { $total } coincidencias
    } en { $files ->
        [one] { $files } archivo
       *[other] { $files } archivos
    } por «{ $replacement }»?
workspace-replace-all-confirm-delete = ¿Eliminar { $total ->
        [one] { $total } coincidencia
       *[other] { $total } coincidencias
    } en { $files ->
        [one] { $files } archivo
       *[other] { $files } archivos
    }?
workspace-replace-all-done = Se { $count ->
        [one] ha reemplazado { $count } coincidencia
       *[other] han reemplazado { $count } coincidencias
    } en { $files ->
        [one] { $files } archivo
       *[other] { $files } archivos
    }
workspace-replace-all-failed = { $count ->
        [one] ; { $count } archivo no se reemplazó ({ $error })
       *[other] ; { $count } archivos no se reemplazaron ({ $error })
    }
workspace-replace-all-nothing = No hay resultados para reemplazar
workspace-replace-all-searching = La búsqueda aún no ha terminado; vuelve a intentar Reemplazar todo más tarde
workspace-replace-all-stale = { $stale ->
        [one] ; { $stale } cambió tras la búsqueda y no se reemplazó
       *[other] ; { $stale } cambiaron tras la búsqueda y no se reemplazaron
    }
workspace-replace-all-too-many = Hay más de { $max } resultados; acota la búsqueda antes de reemplazar todo
workspace-replace-all-unsaved = { $opened ->
        [one] , { $opened } de ellos abierto y aún sin guardar
       *[other] , { $opened } de ellos abiertos y aún sin guardar
    }
workspace-replace-all-warning = Los archivos que no están abiertos se modificarán directamente. Esta acción no se puede deshacer.
workspace-replace-failed = No se pudo reemplazar: { $error }
workspace-replace-failed-file = { $name }: { $error }
workspace-replace-stale = El archivo cambió tras la búsqueda y esto ya no coincide; busca de nuevo
workspace-reveal-failed = Error en { $action }: { $error }
workspace-save-all-conflicts = Se omitieron { $count } archivos porque cambiaron o faltan en el disco. Revísalos antes de guardar.
workspace-save-as-dirty-elsewhere = No se pudo guardar como «{ $name }»: ese archivo tiene cambios sin guardar en otra pestaña
workspace-save-conflict = No se pudo guardar «{ $name }»: el archivo fue modificado por otra aplicación; elige primero qué versión conservar
workspace-save-failed = No se pudo guardar «{ $name }»: { $error }
workspace-save-locked = Hay otro guardado en curso en este espacio de trabajo. Vuelve a intentarlo en unos instantes.
workspace-saved = Se ha guardado { $name }
workspace-scan-cloud =
    { $count ->
        [one] { $count } nota debe descargarse, incluida { $path }.
       *[other] { $count } notas deben descargarse, incluida { $path }.
    }
workspace-scan-decode =
    { $count ->
        [one] No se pudo descodificar { $count } nota sin pérdida, incluida { $path }.
       *[other] No se pudieron descodificar { $count } notas sin pérdida, incluida { $path }.
    }
workspace-scan-large =
    { $count ->
        [one] { $count } nota superó el límite de tamaño, incluida { $path }.
       *[other] { $count } notas superaron el límite de tamaño, incluida { $path }.
    }
workspace-scan-limit = Solo se analizaron las primeras { $limit } notas.
workspace-scan-permission =
    { $count ->
        [one] Acceso denegado a { $count } elemento, incluido { $path }.
       *[other] Acceso denegado a { $count } elementos, incluido { $path }.
    }
workspace-scan-read =
    { $count ->
        [one] No se pudo leer { $count } elemento, incluido { $path }.
       *[other] No se pudieron leer { $count } elementos, incluido { $path }.
    }
workspace-search-command = Comando
workspace-search-dialog-add-filter = Filtrar
workspace-search-dialog-copied-path = Ruta copiada: { $path }
workspace-search-dialog-current-doc = Actual
workspace-search-dialog-filter-modified = Fecha de modificación
workspace-search-dialog-filter-type = Tipo de archivo
workspace-search-dialog-footer-new-tab = Nueva pestaña
workspace-search-dialog-footer-open = Abrir
workspace-search-dialog-footer-select = Seleccionar
workspace-search-dialog-goto-hint = Pulsa { common-key-enter } para ir a esta posición en el archivo actual
workspace-search-dialog-kind-archive = Archivo comprimido
workspace-search-dialog-kind-audio = Archivo de audio
workspace-search-dialog-kind-document = Documento
workspace-search-dialog-kind-image = Archivo de imagen
workspace-search-dialog-kind-pdf = Documento PDF
workspace-search-dialog-kind-spreadsheet = Hoja de cálculo
workspace-search-dialog-kind-video = Archivo de vídeo
workspace-search-dialog-modified-30d = Últimos 30 días
workspace-search-dialog-modified-7d = Últimos 7 días
workspace-search-dialog-no-results-hint = Prueba con una búsqueda más corta o amplía los filtros y las carpetas de búsqueda.
workspace-search-dialog-placeholder = Buscar archivos en { $workspace }, espacios de trabajo, configuración o comandos…
workspace-search-dialog-placeholder-commands = Buscar comandos…
workspace-search-dialog-placeholder-empty = Buscar archivos…
workspace-search-dialog-placeholder-home = Buscar archivos, espacios de trabajo, configuración o comandos…
workspace-search-dialog-preview-blank-hint = Esta nota aún no tiene contenido. Ábrela para empezar a escribir.
workspace-search-dialog-preview-blank-title = Nota vacía
workspace-search-dialog-preview-open-hint = Pulsa { common-key-enter } para abrir este elemento
workspace-search-dialog-preview-open-tab = Abrir en una pestaña
workspace-search-dialog-preview-run-hint = Pulsa { common-key-enter } para ejecutar este comando
workspace-search-dialog-preview-setting-hint = Pulsa { common-key-enter } para ir a este ajuste
workspace-search-dialog-preview-start-writing = Empezar a escribir
workspace-search-dialog-recent = Recientes
workspace-search-dialog-scope-all = Todo el espacio de trabajo
workspace-search-dialog-scope-all-workspaces = Todos los espacios de trabajo
workspace-search-dialog-scope-no-folders = No hay carpetas coincidentes
workspace-search-dialog-scope-search-placeholder = Buscar carpetas…
workspace-search-dialog-scope-workspace = En { $workspace }
workspace-search-dialog-title-only = Solo títulos
workspace-search-dialog-workspaces = Espacios de trabajo
workspace-search-exclude = Excluir
workspace-search-exclude-error = Patrón de exclusión no válido: { $error }
workspace-search-exclude-example = p. ej., *.min.js, docs
workspace-search-filter-files = Filtrar archivos
workspace-search-hide-filters = Ocultar filtros
workspace-search-include = Incluir
workspace-search-include-error = Patrón de inclusión no válido: { $error }
workspace-search-include-example = p. ej., src, *.rs
workspace-search-include-ignored = Buscar en archivos ignorados (excluidos por .gitignore y reglas similares)
workspace-search-incomplete = No se pudo buscar en algunas carpetas o archivos. Comprueba los permisos, el tamaño de los archivos y los archivos sin conexión, y vuelve a buscar.
workspace-search-line-copied = Línea copiada
workspace-search-name-results = { $files ->
        [one] { $files }{ $more } archivo coincidente
       *[other] { $files }{ $more } archivos coincidentes
    }
workspace-search-no-results = No se encontraron resultados
workspace-search-no-results-hint = Prueba con otras palabras clave o ajusta las opciones de coincidencia y los filtros
workspace-search-no-results-hint-ignored = Prueba con otras palabras clave u opciones de coincidencia. Los archivos ignorados no se buscan; actívalos junto a Excluir.
workspace-search-not-utf8 = No está codificado en UTF-8; no se puede reemplazar
workspace-search-open-document = Documento abierto
workspace-search-placeholder = Buscar
workspace-search-regex-error = Expresión regular no válida: { $error }
workspace-search-replace-placeholder = Reemplazar
workspace-search-row-dismiss = Quitar de los resultados
workspace-search-row-replace = Reemplazar
workspace-search-row-replace-all = Reemplazar todo
workspace-search-run = Ejecutar
workspace-search-scope = Ámbito
workspace-search-scope-content = Texto completo
workspace-search-scope-name = Nombre de archivo
workspace-search-searching = Buscando…
workspace-search-show-more = Mostrar { $count } más
workspace-search-start-content = Buscar contenido de notas
workspace-search-start-name = Buscar nombres de archivo de notas
workspace-search-summary = { $total ->
        [one] { $total }{ $more } resultado
       *[other] { $total }{ $more } resultados
    } en { $files ->
        [one] { $files } archivo
       *[other] { $files } archivos
    }
workspace-search-summary-searching = { $total ->
        [one] { $total }{ $more } resultado
       *[other] { $total }{ $more } resultados
    } en { $files ->
        [one] { $files } archivo
       *[other] { $files } archivos
    }, buscando…
workspace-search-tool-clear = Borrar resultados de búsqueda
workspace-search-tool-refresh = Buscar de nuevo
workspace-search-workspace = Espacio de trabajo
workspace-show-in-finder = Mostrar en el Finder
workspace-sidebar-documents = Documentos
workspace-sidebar-files = Archivos
workspace-sidebar-no-folder = Ninguna carpeta abierta
workspace-sidebar-pinned = Fijados
workspace-sidebar-search = Buscar
workspace-start-empty = No hay elementos recientes
workspace-start-new-file = Nuevo documento
workspace-start-open-folder = Abrir…
workspace-start-quick-open = Apertura rápida
workspace-start-recent-less = Mostrar menos
workspace-start-recent-more = Mostrar más
workspace-start-section-recent = Recientes
workspace-start-settings = Configuración
workspace-start-version = Versión { $version }
workspace-status-backlinks = { $count ->
        [one] 1 enlace entrante
       *[other] { $count } enlaces entrantes
    }
workspace-status-backlinks-tip = Mostrar enlaces entrantes en la barra lateral
workspace-status-chars = { $count ->
        [one] { $count } carácter
       *[other] { $count } caracteres
    }
workspace-status-chars-selected = { $selected } / { $count } caracteres
workspace-status-created = Creado
workspace-status-date-just-now = Ahora mismo
workspace-status-date-minutes-ago = Hace { $minutes } min
workspace-status-date-today = Hoy { $time }
workspace-status-date-yesterday = Ayer { $time }
workspace-status-direction-auto = Automática
workspace-status-direction-ltr = LTR
workspace-status-direction-rtl = RTL
workspace-status-editing = Editando
workspace-status-encoding-header = Codificación: { $encoding }
workspace-status-encoding-tip = Codificación y saltos de línea
workspace-status-eol-crlf = Salto de línea de Windows (CRLF)
workspace-status-eol-lf = Salto de línea de Unix (LF)
workspace-status-focus-tip = Cambiar modo de enfoque
workspace-status-large-file = Archivo grande
workspace-status-lines = { $count ->
        [one] { $count } línea
       *[other] { $count } líneas
    }
workspace-status-modified = Última modificación
workspace-status-no-document = Ningún documento abierto
workspace-status-not-shown = No mostrado: { $features }
workspace-status-open-history = Explorar historial de versiones…
workspace-status-outline-empty = No hay encabezados en el documento
workspace-status-outline-tip = Ir a un encabezado del documento actual
workspace-status-position-selected = { $position } ({ $count ->
        [one] { $count } seleccionado
       *[other] { $count } seleccionados
    })
workspace-status-position-tip = Ir a la línea
workspace-status-read-time = ~{ $minutes } min de lectura
workspace-status-readonly = Solo lectura
workspace-status-recovery = Recuperar documentos
workspace-status-reopen-encoding = Volver a abrir con codificación
workspace-status-save-backed-up = Se ha creado una copia de seguridad del borrador. Los cambios aún no se han guardado en el archivo.
workspace-status-save-backed-up-local = Se ha creado una copia de seguridad del borrador. Aún no se ha creado ningún archivo.
workspace-status-save-conflict = Hay cambios externos pendientes de revisión
workspace-status-save-encoding = Guardar con codificación
workspace-status-save-saved-title = Guardado en disco
workspace-status-save-state-tip = Estado del archivo, historial de versiones y ubicación
workspace-status-save-unsaved-local = Documento sin guardar (aún no guardado en disco)
workspace-status-save-unsaved-title = Cambios sin guardar
workspace-status-saved = Guardado
workspace-status-saving = Guardando…
workspace-status-selections = { $count ->
        [one] { $count } selección
       *[other] { $count } selecciones
    }
workspace-status-selections-chars = { $count ->
        [one] { $count } selección ({ $chars } seleccionados)
       *[other] { $count } selecciones ({ $chars } seleccionados)
    }
workspace-status-spaces = Espacios: { $size }
workspace-status-spell-as-you-type = Revisar ortografía mientras escribes
workspace-status-spell-check-now = Volver a comprobar el documento
workspace-status-spell-clean = Sin errores ortográficos
workspace-status-spell-issues = { $count ->
        [one] 1 problema
       *[other] { $count } problemas
    }
workspace-status-spell-jump-first = Ir al primer problema
workspace-status-spell-tip = Acciones de revisión ortográfica
workspace-status-stats-chars = Caracteres (sin espacios): { $value }
workspace-status-stats-chars-spaces = Caracteres (con espacios): { $value }
workspace-status-stats-lines = Líneas: { $value }
workspace-status-stats-read-time = Tiempo de lectura: ~{ $minutes } min
workspace-status-stats-words = Palabras: { $value }
workspace-status-text-direction-tip = Elegir dirección del texto
workspace-status-toggle-readonly = Solo lectura
workspace-status-typewriter-tip = Activar o desactivar el modo máquina de escribir
workspace-status-unsaved = Sin guardar
workspace-status-update = Actualizar
workspace-status-update-pacman = Ejecuta sudo pacman -Syu para actualizar Plinth
workspace-status-update-restart = Reiniciar
workspace-status-update-retry = Reintentar
workspace-status-update-scoop = Ejecuta scoop update plinth para actualizar Plinth
workspace-status-update-verifying = Verificando
workspace-status-words = { $count ->
        [one] { $count } palabra
       *[other] { $count } palabras
    }
workspace-status-words-selected = { $selected } / { $count } palabras
workspace-status-words-tip = Ver estadísticas del documento y cambiar unidad de recuento
workspace-status-zoom-tip = Ajustar nivel de zoom
workspace-stdin-read-failed = No se pudo leer la entrada estándar: { $error }
workspace-stdin-title = Entrada estándar
workspace-stdin-truncated = Solo se han leído los primeros { $size } MB de la entrada estándar
workspace-template-create-failed = No se ha podido crear la nota a partir de la plantilla: { $error }
workspace-template-folder-create-failed = No se ha podido crear la carpeta de plantillas: { $error }
workspace-template-folder-created = Se ha creado la carpeta de plantillas: { $path }
workspace-template-folder-not-dir = La ruta de las plantillas no corresponde a una carpeta: { $path }
workspace-template-folder-outside = La ruta de la carpeta de plantillas apunta fuera del espacio de trabajo.
workspace-template-folder-ready = La carpeta de plantillas está lista: { $path }
workspace-template-merge-failed = No se han podido combinar las propiedades YAML. Revisa las de la nota y la plantilla. No se ha insertado nada.
workspace-template-no-active-doc = Abre una nota editable antes de insertar una plantilla.
workspace-template-no-workspace = Abre una carpeta del espacio de trabajo para usar plantillas.
workspace-template-read-failed = No se ha podido leer la plantilla: { $error }
workspace-template-read-invalid = La plantilla debe ser un archivo normal. Se omiten los enlaces simbólicos.
workspace-template-readonly-doc = El documento activo es de solo lectura.
workspace-template-save-failed = No se ha podido guardar la plantilla: { $error }
workspace-template-saved = Plantilla guardada en { $path }
workspace-template-scan-failed = No se ha podido leer la carpeta de plantillas: { $error }
workspace-template-scan-incomplete = Búsqueda de plantillas interrumpida (elementos omitidos: { $skipped })
workspace-template-scan-skipped = Plantillas omitidas por ser ilegibles o incompatibles: { $skipped }
workspace-template-scan-truncated = La búsqueda de plantillas ha alcanzado el límite. Se han omitido algunos archivos.
workspace-template-too-large = La plantilla supera el límite de 1 MiB.
workspace-terminal-app-fallback = Terminal
workspace-tip-all-tabs = Todas las pestañas
workspace-tip-collapse = Contraer
workspace-tip-collapse-all = Contraer todo
workspace-tip-collapse-unchanged = Contraer
workspace-tip-diff-inline = En línea
workspace-tip-diff-side-by-side = En paralelo
workspace-tip-expand = Expandir
workspace-tip-expand-all = Expandir todo
workspace-tip-expand-unchanged = Expandir
workspace-tip-files = Archivos
workspace-tip-flat = Lista plana
workspace-tip-hide-replace = Ocultar reemplazar
workspace-tip-maximize = Maximizar
workspace-tip-menu = Menú
workspace-tip-more = Más
workspace-tip-new-folder = Nueva carpeta
workspace-tip-new-note = Nueva nota
workspace-tip-next-change = Siguiente
workspace-tip-previous-change = Anterior
workspace-tip-readonly = Solo lectura
workspace-tip-replace = Reemplazar
workspace-tip-restore = Restaurar
workspace-tip-search = Buscar
workspace-tip-settings = Configuración
workspace-tip-sort = Ordenar y mostrar
workspace-tip-terminal-hide = Ocultar terminal
workspace-tip-terminal-show = Terminal
workspace-tip-tree = Árbol
workspace-tree-cannot-copy = Este elemento no se puede copiar
workspace-tree-cannot-move = Este elemento no se puede mover
workspace-tree-cannot-rename = Este elemento no se puede renombrar
workspace-tree-copy-canceled = Copia cancelada
workspace-tree-copy-failed = No se pudo copiar «{ $name }»: { $error }
workspace-tree-copy-into-itself = No se puede copiar un elemento dentro de sí mismo
workspace-tree-copy-retained = Copia guardada en { $path }. No se pudo terminar de mover el original a la papelera. Comprueba ambas ubicaciones. { $error }
workspace-tree-copying-file = Copiando «{ $name }»… { $done } de { $total }
workspace-tree-copying-folder = Copiando «{ $name }»… { $done } copiados
workspace-tree-create-placeholder = Nombre (usa / para crear subcarpetas)
workspace-tree-created-order = Ordenar por fecha de creación
workspace-tree-dont-ask = No volver a preguntar
workspace-tree-drag-copy = Copiar { $name }
workspace-tree-drag-items = { $count ->
        [one] { $count } elemento
       *[other] { $count } elementos
    }
workspace-tree-empty = Esta carpeta está vacía
workspace-tree-empty-hint = Haz doble clic aquí para crear un archivo
workspace-tree-expand-limit = Demasiadas carpetas. Solo se han expandido las primeras { $count }.
workspace-tree-hide-code-config = Ocultar archivos de código y configuración
workspace-tree-invalid-name = Nombre no válido
workspace-tree-modified-order = Fecha de modificación (más recientes primero)
workspace-tree-move = Mover
workspace-tree-move-confirm-many = { $count ->
        [one] ¿Mover { $count } elemento a «{ $folder }»?
       *[other] ¿Mover { $count } elementos a «{ $folder }»?
    }
workspace-tree-move-confirm-one = ¿Mover «{ $name }» a «{ $folder }»?
workspace-tree-move-failed = No se pudo mover «{ $name }»: { $error }
workspace-tree-move-into-itself = No se puede mover un elemento dentro de sí mismo
workspace-tree-name-ascending = Nombre · A a Z
workspace-tree-name-descending = Nombre · Z a A
workspace-tree-name-taken = Ya existe un elemento con este nombre
workspace-tree-name-taken-in = «{ $folder }» ya contiene un elemento con este nombre
workspace-tree-open-folder-hint = Abrir una carpeta
workspace-tree-open-folder-hint-key = { $key } para abrir una carpeta
workspace-tree-open-hint = Abrir un archivo o una carpeta
workspace-tree-open-hint-key = { $key } para abrir un archivo o una carpeta
workspace-tree-rename-button = Renombrar
workspace-tree-rename-file-title = Renombrar archivo
workspace-tree-rename-folder-title = Renombrar carpeta
workspace-tree-rename-label = Nombre
workspace-tree-rename-placeholder = Nuevo nombre
workspace-tree-respect-gitignore = Respetar .gitignore
workspace-tree-show-hidden = Mostrar archivos ocultos
workspace-tree-target-outside = El destino no está en la carpeta actual
workspace-tree-tool-collapse-all = Contraer todo
workspace-tree-tool-locate = Localizar
workspace-tree-tool-new-file = Nuevo archivo
workspace-tree-tool-new-folder = Nueva carpeta
workspace-tree-tool-refresh = Actualizar
workspace-unpin = Desfijar espacio de trabajo
workspace-watch-limit = «{ $name }» tiene demasiadas carpetas para supervisar en tiempo real y se actualizará al volver a la ventana; aumenta fs.inotify.max_user_watches en la distribución
catalog-backups = Copias de seguridad eliminadas
catalog-disable-extensions = Desactivar extensiones
catalog-discover-tab = Descubrir
catalog-installed-empty = Aún no hay extensiones instaladas. Explora Descubrir o instala un paquete local.
common-trash-unsaved = Guarda los documentos sin guardar en esta ubicación antes de eliminarla.
editor-disk-copy-invalid = No se pudo verificar la copia en «{ $path }». Tu borrador sigue abierto. { $error }
editor-disk-copy-pending = Se guardó una copia en «{ $path }». El borrador o la versión del disco cambiaron, por lo que no se recargó el archivo.
editor-disk-copy-reload-failed = Se escribió una copia en «{ $path }». No se pudo recargar el archivo. { $error }
editor-disk-lossy = La decodificación perdería datos. El editor ha conservado el texto anterior.
editor-disk-not-file = La ruta ahora apunta a una carpeta, un enlace u otro archivo especial
editor-disk-offline = Descarga el archivo desde el almacenamiento en la nube y vuelve a intentarlo
editor-disk-open-copy = Abrir copia
editor-disk-recovered-draft = Se cargó el archivo desde el disco. Deshacer no está disponible. Tu borrador se guardó en «{ $path }»
editor-disk-recovered-original = Se guardaron tus cambios. El archivo anterior está disponible en «{ $path }»
editor-disk-review-backup-hint = Respaldar borrador y abrir en solo lectura
editor-disk-review-both-hint = Conservar el original y guardar el borrador por separado
editor-disk-review-busy = Procesando…
editor-disk-review-close = Cerrar comparación
editor-disk-review-deleted = Archivo eliminado del disco. Tu borrador sigue en la pestaña original.
editor-disk-review-disk-short = En disco
editor-disk-review-draft-changed = Borrador modificado
editor-disk-review-draft-short = Mi borrador
editor-disk-review-finished = Archivo cerrado o conflicto resuelto
editor-disk-review-later = Decidir más tarde
editor-disk-review-mine = Conservar mis cambios
editor-disk-review-mine-hint = Sobrescribir la versión del disco en el próximo guardado
editor-disk-review-refresh = Comparar de nuevo
editor-disk-review-stale = Archivo modificado en el disco
editor-disk-review-use-hint = Reemplazar el borrador. Puedes deshacer esta acción.
editor-image-folder-unsafe = No se pueden guardar imágenes aquí. Comprueba la ubicación y los límites del espacio de trabajo.
editor-image-prompt-hint = ↵ Guardar · Esc Cancelar
editor-image-prompt-invalid = Introduce un nombre de archivo válido sin ruta
editor-image-prompt-stale = La nota o el destino han cambiado. Vuelve a pegar la imagen.
editor-image-prompt-title = Nombre de la imagen
editor-remote-save-unconfirmed = El guardado remoto no está confirmado. Revisa el archivo en el servidor antes de reintentar o guarda una copia.
editor-remote-save-unsupported = El servidor no puede verificar versiones de archivo. Vuelve a conectarte a un servidor actualizado o guarda una copia.
markdown-guide-baseline = Línea base desde arriba
markdown-guide-blank = Párrafo en blanco
markdown-guide-body = Línea de cuerpo
markdown-guide-cell = Espacio de celda ↑ ↓
markdown-guide-detail = Detalles
markdown-guide-gap = Separaciones reales ↑ ↓
markdown-guide-indent = Sangría
markdown-guide-inner = Espacio interior ↑ ↓
markdown-guide-line = Interlineado
markdown-guide-list-gap = Separación de lista
markdown-guide-margin = Márgenes ↑ ↓
markdown-guide-row = Fila de tabla
markdown-guide-space = Separación de bloque
plugin-active-badge = Activo
plugin-asset-style-overlays = Superposiciones de estilo
plugin-edit-manifest = Editar plugin.json
plugin-edit-resource = Editar archivo de estilo
plugin-icons-applied = Iconos de archivo cambiados a { $name }
plugin-theme-applied = Tema cambiado a { $name }
plugin-use-icons = Usar iconos
plugin-use-theme = Usar tema
preview-code-copy = Copiar código
preview-mermaid-preview = Previsualizar diagrama
preview-remote-image-failed = Imagen no disponible
preview-remote-image-loading = Cargando imagen…
preview-remote-image-off = Imágenes remotas desactivadas
preview-remote-image-retry = Reintentar
preview-remote-image-settings = Configuración
preview-source-split-side = Lado a lado
preview-source-split-stack = Arriba y abajo
settings-about-contact = Contacto
settings-about-contact-copied = Correo de contacto { $email } copiado
settings-about-copyright = © 2026 Plinth · GPL-3.0-or-later
settings-about-diagnostics = Diagnósticos
settings-about-docs-short = Docs
settings-about-feedback = Comentarios
settings-about-friends = Sitios amigos
settings-about-github = GitHub
settings-about-links = Enlaces
settings-about-privacy-short = Privacidad
settings-about-winc-desc = Editor de código nativo
settings-advanced-entry = Avanzado y diagnósticos
settings-advanced-entry-desc = Módulo de terminal, herramientas de desarrollo, avisos y registros
settings-check-updates-desc = Cuando sea compatible, Plinth descarga y verifica las actualizaciones en segundo plano y las instala al salir. No se reiniciará automáticamente.
settings-clean-recovery = Limpiar copias de recuperación
settings-clean-recovery-desc = Revisar las copias de más de 30 días y conservar la versión más reciente de cada origen
settings-demo-image-confirm = Intro para guardar
settings-demo-image-inserted = Insertada
settings-demo-image-paste = Pegar imagen
settings-file-recovery-folder = Copias de recuperación de archivos
settings-file-recovery-folder-desc = Ver los originales guardados antes de sobrescribir y los borradores que Deshacer no puede restaurar
settings-font-cjk = Chino, japonés y coreano
settings-font-filter-french = Francés
settings-font-hk = Chino tradicional (Hong Kong)
settings-font-inherited = Fuente personalizada
settings-font-manage-library = Configuración avanzada…
settings-font-picker-search-placeholder = Buscar fuente…
settings-font-transfer-failed = Error al descargar · Reintentar
settings-font-western = Inglés (latino)
settings-image-alt = Texto alternativo
settings-image-alt-empty = Vacío
settings-image-alt-name = Nombre de archivo
settings-image-apply-scope = Aplicar
settings-image-ask-name = Preguntar el nombre al pegar una imagen
settings-image-cancel-scope = Cancelar cambio
settings-image-custom = Carpeta personalizada
settings-image-custom-desc = Introduce una ruta absoluta o empieza por ../
settings-image-custom-invalid = Usa una ruta absoluta o empieza por ../
settings-image-custom-project-desc = Elige una ruta dentro de este espacio de trabajo. Usa ../ para subir una carpeta.
settings-image-details = Nombre y enlaces
settings-image-document = Carpeta del documento
settings-image-document-folder = Subcarpeta del documento
settings-image-folder-invalid = Introduce un nombre de subcarpeta
settings-image-global-desc = Personalizar para este espacio de trabajo…
settings-image-insertion = Inserción
settings-image-link-preview = Ejemplo de pegado
settings-image-links = Formato de enlace
settings-image-location = Guardar imágenes en
settings-image-pick-document = Selecciona una subcarpeta de la carpeta de la nota actual.
settings-image-pick-invalid = Esta carpeta no se puede representar con una ruta de imagen.
settings-image-pick-manual = Introduce una ruta manualmente o abre una nota local o un espacio de trabajo para explorar.
settings-image-pick-workspace = Selecciona una carpeta dentro del espacio de trabajo actual.
settings-image-preview-incomplete = Introduce una carpeta válida
settings-image-restore-scope = Restablecer valor global…
settings-image-save-preview = Ubicación del archivo
settings-image-scope = Ámbito
settings-image-scope-changed = El espacio de trabajo cambió. Vuelve a intentarlo.
settings-image-syntax = Insertar como
settings-image-workspace = Raíz del espacio de trabajo
settings-image-workspace-controlled = Gestionado por este espacio de trabajo.
settings-image-workspace-folder = Subcarpeta del espacio de trabajo
settings-image-workspace-name = Editando la plantilla de nombre del espacio de trabajo. Bórrala para usar tu configuración global.
settings-markdown-layout-guides = Guías de diseño Markdown
settings-markdown-layout-guides-desc =
    Reemplaza el panel de rendimiento. Pasa el cursor o escribe para ver alturas de bloque y línea. Mantén { $platform ->
        [macos] Opción
       *[other] Alt
    } para inspeccionar espaciados, rellenos y líneas base.
settings-motion-entry = Movimiento y animaciones
settings-motion-entry-desc = Interruptor principal y animaciones individuales de la interfaz
settings-motion-summary-custom = Personalizado
settings-motion-summary-off = Desactivado
settings-motion-summary-on = Activado
settings-open-recovery = Abrir carpeta…
settings-quick-look = Vista rápida del Finder
settings-quick-look-desc = Pulsa Espacio en el Finder para previsualizar Markdown sin abrir el editor
settings-quick-look-disabled = Vista rápida de Plinth está desactivada. Actívala en Ajustes del Sistema.
settings-quick-look-guide = En Ajustes del Sistema, busca Vista rápida en Extensiones por categoría y activa Plinth. Selecciona la muestra y pulsa Espacio. Busca «Plinth» sobre el título. «Abrir con Plinth» solo indica el editor predeterminado.
settings-quick-look-manage = Gestionar…
settings-quick-look-missing = Vista rápida de Plinth no está disponible. Abre la aplicación completa desde Aplicaciones y vuelve a intentarlo.
settings-quick-look-open = Ajustes del Sistema
settings-quick-look-peers = Otras vistas previas de Markdown registradas incluyen { $names }. Para cambiar, prueba a desactivar una extensión conflictiva cada vez y vuelve a probar. Esto puede afectar a otros tipos de archivo.
settings-quick-look-registered = Vista rápida de Plinth está registrada. El Finder elige la extensión de vista previa de forma independiente al editor predeterminado.
settings-quick-look-test = Mostrar muestra en el Finder
settings-quick-look-unknown = No se pudieron comprobar las extensiones registradas. Revisa Vista rápida en Ajustes del Sistema.
settings-recovery-busy = Vuelve a intentarlo cuando termine la sincronización o la comprobación de recuperación
settings-recovery-changed = La carpeta de recuperación ha cambiado. Comprueba de nuevo.
settings-recovery-confirm = ¿Mover { $count } copias de recuperación antiguas a la papelera del sistema?
settings-recovery-detail = Solo califican las copias de más de 30 días con una versión más reciente. Se conservan las copias en formatos anteriores, las copias de sincronización cifradas y los archivos con contenido modificado.
settings-recovery-error = No se pudo acceder a las copias de recuperación. { $error }
settings-recovery-none = Ninguna copia antigua reúne los requisitos para limpiarse
settings-recovery-summary = Se movieron { $moved } a la papelera. Se omitieron { $skipped } copias abiertas, modificadas o no verificables. Error al mover { $failed }.
settings-recovery-trash = Mover a la papelera
settings-review-recovery = Revisar copias…
settings-save-on-switch = Guardar al cambiar
settings-save-on-switch-desc = Guardar el archivo actual antes de cambiar a otro
settings-section-icons = Iconos
settings-section-tabs = Pestañas y componentes
settings-status-bar-entry = Barra de estado
settings-status-bar-entry-desc = Visibilidad, unidad de conteo, tiempo de lectura y desvanecimiento automático
settings-studio-bullet-diamond = Rombo
settings-studio-bullet-none = Ninguno
settings-studio-bullet-ring = Anillo
settings-sync-recovery-folder = Copias de recuperación de sincronización
settings-sync-recovery-folder-desc = Ver copias locales guardadas antes de que la sincronización reemplazara o eliminara archivos
settings-theme-edit-file-btn = Editar código fuente del tema
settings-theme-option = Opción de tema
settings-theme-search-placeholder = Buscar tema…
settings-trim-trailing = Eliminar espacios al final de línea
settings-trim-trailing-desc = Conservar los dos espacios usados para los saltos de línea en Markdown
settings-update-channel-busy = Hay una actualización en curso. Espera a que termine para cambiar de canal.
settings-update-channel-ready = Hay una actualización lista. Reinicia Plinth para terminar de actualizar antes de cambiar de canal.
sync-deleted = Se eliminaron { $local } en local y { $remote } en remoto.
sync-expired = El espacio de trabajo o la configuración de sincronización cambiaron. Vuelve a comprobar el estado de sincronización.
sync-git-root-required = La sincronización con Git afecta a todo el repositorio. Abre la raíz del árbol de trabajo de Git como tu espacio de trabajo.
sync-pending = Sincronización incompleta. Se subieron { $up }, descargaron { $down }, combinaron { $merged }. Pendientes: { $pending }, marcadores omitidos: { $placeholders }, conflictos de nombre: { $collisions }, copias de conflicto: { $conflicts }.
sync-private-state-blocked = Esta carpeta se superpone con datos privados de recuperación o registros de sincronización de Plinth. Elige otro espacio de trabajo.
sync-recovery = Copia de recuperación local en { $path }
sync-unsaved = Resuelve los cambios sin guardar o espera a que termine el guardado antes de sincronizar. { $name }
workspace-backup-unavailable = La copia de seguridad del borrador no está disponible. Mantén la pestaña abierta e intenta guardar una copia.
workspace-icloud-upload-issue = iCloud no pudo subir «{ $name }». Comprueba su estado en el Finder.
workspace-search-dialog-attachments = Adjuntos
workspace-search-dialog-documents = Documentos
workspace-search-dialog-indexing = Indexando contenido…
workspace-search-dialog-only-attachments = Adjuntos
workspace-search-dialog-only-documents = Documentos
workspace-search-dialog-other = Otros
workspace-search-dialog-partial = Índice de contenido parcial
workspace-search-dialog-placeholder-body = Buscar en el contenido del documento…
workspace-search-dialog-preview-empty = No hay vista previa de texto disponible para este archivo
workspace-search-dialog-show-all = Mostrar todo
workspace-switch-folder-changed = La carpeta de destino cambió. La ventana actual se mantuvo abierta.
workspace-update-downloading = Descargando
workspace-update-restart-failed = No se pudo reiniciar. Inténtalo más tarde o sal de Plinth para terminar de actualizar.
workspace-update-restart-tip = Reiniciar para terminar de actualizar · v{ $version }
workspace-update-restarting = Preparando el reinicio…
workspace-update-save-first = Resuelve los cambios sin guardar o los conflictos de archivos en «{ $name }» antes de reiniciar.
