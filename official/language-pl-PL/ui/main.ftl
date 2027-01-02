## commands
cmd-add-cursor-above = Dodaj kursor powyżej
cmd-add-cursor-below = Dodaj kursor poniżej
cmd-add-cursors-to-line-ends = Dodaj kursory na końcach wierszy
cmd-add-folder = Dodaj folder do okna…
cmd-add-next-occurrence = Dodaj zaznaczenie do następnego wystąpienia
cmd-always-on-top = Przełącz zawsze na wierzchu
cmd-change-end-of-line = Zmień sekwencję końca wiersza
cmd-change-language-mode = Zmień język pliku…
cmd-chord-pending = Naciśnięto { $key }. Naciśnij drugi klawisz…
cmd-chord-unassigned = Kombinacja { $keys } nie jest przypisana do żadnego polecenia
cmd-clear-bookmarks = Wyczyść wszystkie zakładki
cmd-clear-recent = Wyczyść ostatnie
cmd-clear-terminal = Terminal: wyczyść
cmd-clear-word-highlights = Wyczyść podświetlenia słów
cmd-cli-bad-link = Nie można otworzyć linku „{ $link }”: oczekiwano plinth://file/ oraz ścieżki bezwzględnej
cmd-cli-event-loop-failed = Nie udało się utworzyć pętli zdarzeń: { $error }
cmd-cli-inspect-incomplete = Wyniki są niepełne. Niektóre elementy były niedostępne, były łączami lub symbolami zastępczymi plików w chmurze albo przekraczały limity skanowania.
cmd-cli-inspect-review = Przed udostępnieniem lub usunięciem sprawdź pliki spoza kategorii ustawień.
cmd-cli-invalid-path = Oczekiwano ścieżki lokalnej wewnątrz folderu roboczego bez dowiązań symbolicznych: { $path }
cmd-cli-missing-path = Plik lub folder jest niedostępny: { $path }
cmd-cli-moved-partial = Plik przeniesiono. Niektórych linków nie udało się zaktualizować.
cmd-cli-no-config = Nie można określić folderu konfiguracji użytkownika
cmd-cli-open-failed = Nie udało się otworzyć „{ $path }”: { $error }
cmd-cli-unknown-option = Nierozpoznana opcja „{ $flag }”
cmd-cli-usage =
    Użycie: plinth [opcje] [pliki lub foldery ...]
    
      plinth                  Przywróć ostatnio otwarty folder
      plinth .                Otwórz bieżący folder
      plinth plik:wiersz[:kol]  Otwórz plik i przejdź do tego wiersza
      plinth open PATH[:LINE[:COL]]           Otwórz plik w określonym wierszu lub otwórz folder
      plinth mv [--dry-run] SRC DST           Przenieś plik i zaktualizuj linki w bieżącym folderze
      plinth workspaces [ID|NAME]             Wyświetl listę obszarów roboczych lub otwórz jeden po ID lub unikalnej nazwie
      plinth config path                      Wyświetl ścieżkę konfiguracji użytkownika
      plinth config inspect-workspace         Wyświetl liczbę plików i bajtów w .plinth w bieżącym folderze
      plinth -- PATH                          Traktuj nazwę polecenia jako ścieżkę
      plinth ssh://host/folder [ssh://host/plik:wiersz[:kol]]
                            Otwórz folder na zdalnym hoście i pliki w nim (wymaga modułu zdalnego)
      plinth -                Czytaj ze standardowego wejścia (np. cargo build 2>&1 | plinth -)
      -w, --wait            Zakończ po zamknięciu wszystkich kart plików (np. git config core.editor "plinth -w")
      -n, --new-instance    Uruchom osobny proces zamiast przekazywać do działającego Plinth
      -h, --help            Pokaż tę pomoc
      -v, --version         Pokaż wersję
cmd-cli-wait-folder = „{ $path }” to folder; opcja --wait obsługuje tylko pliki
cmd-cli-wait-needs-file = Opcja --wait wymaga podania pliku
cmd-cli-wait-needs-openable-file = Opcja --wait wymaga co najmniej jednego pliku, który można otworzyć
cmd-cli-workspace-unknown = Żaden obszar roboczy nie pasuje jednoznacznie do „{ $key }”. Użyj identyfikatora z polecenia plinth workspaces.
cmd-close-all-tabs = Zamknij wszystkie karty
cmd-close-folder = Zamknij folder
cmd-close-other-tabs = Zamknij inne karty
cmd-close-tab = Zamknij kartę
cmd-close-terminal = Terminal: zamknij kartę
cmd-close-window = Zamknij okno
cmd-column-select-down = Zaznaczanie kolumnowe: w dół
cmd-column-select-left = Zaznaczanie kolumnowe: w lewo
cmd-column-select-right = Zaznaczanie kolumnowe: w prawo
cmd-column-select-up = Zaznaczanie kolumnowe: w górę
cmd-convert-indentation-to-spaces = Konwertuj wcięcia na spacje
cmd-convert-indentation-to-tabs = Konwertuj wcięcia na tabulatory
cmd-copy = Kopiuj
cmd-copy-absolute-reference = Kopiuj odniesienie do kodu (ścieżka bezwzględna)
cmd-copy-active-path = Kopiuj ścieżkę bieżącego pliku
cmd-copy-key-path = Kopiuj ścieżkę klucza
cmd-copy-lines-down = Kopiuj wiersz poniżej
cmd-copy-lines-up = Kopiuj wiersz powyżej
cmd-copy-path = Kopiuj ścieżkę
cmd-copy-reference = Kopiuj odniesienie do kodu
cmd-copy-relative-path = Kopiuj ścieżkę względną
cmd-cursor-redo = Ponów zmianę kursora
cmd-cursor-undo = Cofnij zmianę kursora
cmd-cut = Wytnij
cmd-decrease-font-size = Zmniejsz rozmiar czcionki
cmd-delete-all-left = Usuń do początku wiersza
cmd-delete-file = Usuń
cmd-delete-file-permanently = Usuń trwale
cmd-delete-line = Usuń wiersz
cmd-detect-indentation = Wykryj wcięcia na podstawie zawartości
cmd-enable-terminal = Terminal: włącz wbudowany terminal
cmd-expand-selection = Rozszerz zaznaczenie
cmd-export-docx = Eksportuj jako DOCX (Pandoc)…
cmd-export-epub = Eksportuj jako EPUB (Pandoc)…
cmd-export-html = Eksportuj jako HTML…
cmd-export-image = Eksportuj jako obraz PNG…
cmd-export-latex = Eksportuj jako LaTeX (Pandoc)…
cmd-export-markdown = Eksportuj jako standardowy Markdown…
cmd-export-pdf = Eksportuj jako PDF…
cmd-export-rtf = Eksportuj jako RTF (Pandoc)…
cmd-filter-lines = Pokaż tylko pasujące wiersze
cmd-find = Znajdź
cmd-find-in-files = Znajdź w plikach
cmd-find-in-folder = Znajdź w folderze…
cmd-find-in-terminal = Terminal: znajdź
cmd-find-next = Znajdź następne
cmd-find-previous = Znajdź poprzednie
cmd-focus-sidebar = Przenieś fokus na pasek boczny
cmd-fold = Zwiń
cmd-fold-all = Zwiń wszystko
cmd-fold-level-1 = Zwiń poziom 1
cmd-fold-level-2 = Zwiń poziom 2
cmd-fold-level-3 = Zwiń poziom 3
cmd-fold-level-4 = Zwiń poziom 4
cmd-fold-level-5 = Zwiń poziom 5
cmd-fold-level-6 = Zwiń poziom 6
cmd-fold-level-7 = Zwiń poziom 7
cmd-fold-output = Terminal: zwiń wyjście polecenia
cmd-fold-recursively = Zwiń rekurencyjnie
cmd-format-cjk-spacing = Formatuj odstępy CJK i łacińskie
cmd-go-back = Wstecz
cmd-go-forward = Dalej
cmd-go-to-line = Przejdź do wiersza…
cmd-go-to-symbol = Przejdź do nagłówka…
cmd-group-edit = Edycja
cmd-group-file = Pliki i obszar roboczy
cmd-group-search = Wyszukiwanie i nawigacja
cmd-group-terminal = Terminal
cmd-group-view = Widok i okno
cmd-group-writing = Pisanie i formatowanie
cmd-highlight-word = Przełącz podświetlanie słowa
cmd-import-auto = Importuj z pliku lub archiwum…
cmd-import-docx = Importuj dokument Word (.docx)…
cmd-import-feishu = Importuj pakiet Feishu…
cmd-import-markdown-folder = Importuj folder Markdown…
cmd-import-notion = Importuj eksport z Notion…
cmd-increase-font-size = Zwiększ rozmiar czcionki
cmd-indent-lines = Zwiększ wcięcie wiersza
cmd-indent-using-spaces = Używaj spacji do wcięć
cmd-indent-using-tabs = Używaj tabulatorów do wcięć
cmd-insert-current-date = Wstaw bieżącą datę
cmd-insert-current-time = Wstaw bieżącą godzinę
cmd-insert-template = Wstaw szablon…
cmd-install-shell-command = Polecenie powłoki: zainstaluj polecenie plinth
cmd-join-lines = Połącz wiersze
cmd-jump-to-bracket = Przejdź do nawiasu
cmd-keyboard-shortcuts = Skróty klawiaturowe
cmd-last-image-upload-result = Pokaż wynik ostatniego przesyłania obrazów…
cmd-list-bookmarks = Lista zakładek
cmd-local-history = Lokalna historia wersji…
cmd-markdown-bold = Pogrubienie
cmd-markdown-bullet-list = Lista punktowana
cmd-markdown-code = Kod w tekście
cmd-markdown-code-block = Blok kodu
cmd-markdown-copy = Kopiuj jako Markdown
cmd-markdown-copy-html = Kopiuj jako HTML
cmd-markdown-copy-plain = Kopiuj jako zwykły tekst
cmd-markdown-copy-rich = Kopiuj jako tekst sformatowany
cmd-markdown-focus-mode = Tryb skupienia
cmd-markdown-heading-1 = Nagłówek 1
cmd-markdown-heading-2 = Nagłówek 2
cmd-markdown-heading-3 = Nagłówek 3
cmd-markdown-heading-4 = Nagłówek 4
cmd-markdown-heading-5 = Nagłówek 5
cmd-markdown-heading-6 = Nagłówek 6
cmd-markdown-highlight = Podświetlenie
cmd-markdown-image = Wstaw obraz
cmd-markdown-italic = Kursywa
cmd-markdown-link = Wstaw link
cmd-markdown-math-block = Blok wzoru
cmd-markdown-ordered-list = Lista numerowana
cmd-markdown-paragraph = Akapit
cmd-markdown-paste-plain = Wklej jako zwykły tekst
cmd-markdown-preserve-line-breaks = Przełącz widoczne podziały wierszy
cmd-markdown-quote = Cytat
cmd-markdown-source-mode = Przełącz tryb źródłowy
cmd-markdown-strikethrough = Przekreślenie
cmd-markdown-table = Wstaw tabelę
cmd-markdown-table-format = Sformatuj i wyrównaj tabelę
cmd-markdown-typewriter-mode = Tryb maszyny do pisania
cmd-maximize-terminal = Terminal: zmaksymalizuj panel
cmd-move-lines-down = Przenieś wiersz w dół
cmd-move-lines-up = Przenieś wiersz w górę
cmd-move-tab-to-window = Przenieś kartę do nowego okna
cmd-move-to-split-down = Przenieś do nowego podziału poniżej
cmd-move-to-split-right = Przenieś do nowego podziału po prawej
cmd-new-file = Nowa notatka
cmd-new-from-template = Nowa notatka z szablonu…
cmd-new-terminal = Nowy terminal
cmd-new-window = Nowe okno
cmd-next-bookmark = Następna zakładka
cmd-next-command = Terminal: następne polecenie
cmd-next-difference = Następna zmiana
cmd-next-error = Terminal: następny błąd
cmd-next-pane = Następny podział
cmd-next-result = Następny wynik wyszukiwania
cmd-next-tab = Następna karta
cmd-next-terminal = Terminal: następna karta
cmd-next-terminal-pane = Następny panel terminala
cmd-no-file-for-tab = Bieżąca karta nie ma przypisanego pliku
cmd-no-selected-file = Nie wybrano pliku
cmd-one-off-no-new-window = Nie można otworzyć nowego okna z okna tymczasowego
cmd-open-file = Otwórz…
cmd-open-folder = Otwórz folder…
cmd-open-in-new-tab = Otwórz w nowej karcie
cmd-open-in-terminal = Otwórz w zewnętrznym terminalu
cmd-open-recent = Otwórz ostatnie…
cmd-open-selected = Otwórz
cmd-open-templates-folder = Otwórz folder szablonów
cmd-outdent-lines = Zmniejsz wcięcie wiersza
cmd-paste = Wklej
cmd-preview-selected = Otwórz (zachowaj fokus w drzewie plików)
cmd-previous-bookmark = Poprzednia zakładka
cmd-previous-command = Terminal: poprzednie polecenie
cmd-previous-difference = Poprzednia zmiana
cmd-previous-error = Terminal: poprzedni błąd
cmd-previous-pane = Poprzedni podział
cmd-previous-result = Poprzedni wynik wyszukiwania
cmd-previous-tab = Poprzednia karta
cmd-previous-terminal = Terminal: poprzednia karta
cmd-previous-terminal-pane = Poprzedni panel terminala
cmd-quick-open = Przejdź do pliku…
cmd-quit = Zakończ
cmd-recent-files = Ostatnie pliki w obszarze roboczym
cmd-record-keys = Nagrywaj klawisze
cmd-redo = Ponów
cmd-release-notes = Informacje o wydaniu
cmd-reload-all = Wczytaj ponownie wszystkie pliki z dysku
cmd-remove-secondary-cursors = Zachowaj tylko główny kursor
cmd-rename-file = Zmień nazwę…
cmd-rename-terminal = Terminal: zmień nazwę
cmd-reopen-closed = Otwórz ponownie zamkniętą kartę
cmd-reopen-with-encoding = Otwórz ponownie z kodowaniem
cmd-replace = Zamień
cmd-replace-all = Zamień wszystko
cmd-replace-all-in-files = Zamień wszystko w plikach
cmd-replace-in-files = Zamień w plikach
cmd-replace-one = Zamień to dopasowanie
cmd-reset-font-size = Przywróć rozmiar czcionki
cmd-reset-zoom = Przywróć powiększenie
cmd-reveal-active-file-in-finder = Pokaż bieżący plik w Finderze
cmd-reveal-active-file-in-folder = Pokaż bieżący plik w folderze
cmd-save = Zapisz
cmd-save-all = Zapisz wszystko
cmd-save-as = Zapisz jako…
cmd-save-as-template = Zapisz jako szablon
cmd-save-with-encoding = Zapisz z kodowaniem
cmd-scroll-terminal-bottom = Terminal: przewiń na dół
cmd-scroll-terminal-top = Terminal: przewiń na górę
cmd-select-all = Zaznacz wszystko
cmd-select-all-matches = Zaznacz wszystkie wyniki wyszukiwania
cmd-select-all-occurrences = Zaznacz wszystkie wystąpienia
cmd-send-to-terminal = Terminal: uruchom zaznaczony kod
cmd-settings = Ustawienia
cmd-show-commands = Pokaż wszystkie polecenia
cmd-show-files = Pokaż pliki
cmd-show-outline = Pokaż konspekt
cmd-shrink-selection = Zmniejsz zaznaczenie
cmd-skip-to-next-occurrence = Przenieś ostatnie zaznaczenie do następnego wystąpienia
cmd-sort-lines-ascending = Sortuj wiersze rosnąco
cmd-sort-lines-descending = Sortuj wiersze malejąco
cmd-split-down = Podziel w dół
cmd-split-right = Podziel w prawo
cmd-split-terminal = Podziel terminal
cmd-sync-workspace = Synchronizuj bieżący obszar roboczy
cmd-terminal-1 = Terminal: przenieś fokus na kartę 1
cmd-terminal-2 = Terminal: przenieś fokus na kartę 2
cmd-terminal-3 = Terminal: przenieś fokus na kartę 3
cmd-terminal-4 = Terminal: przenieś fokus na kartę 4
cmd-terminal-5 = Terminal: przenieś fokus na kartę 5
cmd-terminal-6 = Terminal: przenieś fokus na kartę 6
cmd-terminal-7 = Terminal: przenieś fokus na kartę 7
cmd-terminal-8 = Terminal: przenieś fokus na kartę 8
cmd-terminal-9 = Terminal: przenieś fokus na kartę 9
cmd-terminal-copy = Terminal: kopiuj
cmd-terminal-paste = Terminal: wklej
cmd-theme-auto = Motyw: zgodny z systemem
cmd-theme-dark = Motyw: ciemny
cmd-theme-light = Motyw: jasny
cmd-toggle-auto-correct-spelling = Sprawdzanie pisowni: automatycznie poprawiaj pisownię
cmd-toggle-bookmark = Przełącz zakładkę
cmd-toggle-case = Uwzględniaj wielkość liter
cmd-toggle-comment = Przełącz komentarz wiersza
cmd-toggle-diff-layout = Przełącz widok różnic w jednej kolumnie
cmd-toggle-fold = Przełącz zwinięcie
cmd-toggle-hide-markdown-syntax = Przełącz ukrywanie składni Markdown
cmd-toggle-line-numbers = Pokaż lub ukryj numery wierszy
cmd-toggle-minimap = Przełącz minimapę
cmd-toggle-preview = Przełącz podgląd
cmd-toggle-read-only = Przełącz tryb tylko do odczytu dla tego pliku
cmd-toggle-read-only-all = Przełącz tryb tylko do odczytu
cmd-toggle-regex = Użyj wyrażenia regularnego
cmd-toggle-right-sidebar = Pokaż lub ukryj prawy panel
cmd-toggle-sidebar = Pokaż lub ukryj pasek boczny
cmd-toggle-smart-dashes = Inteligentna interpunkcja: inteligentne myślniki
cmd-toggle-smart-quotes = Inteligentna interpunkcja: inteligentne cudzysłowy
cmd-toggle-status-bar = Pokaż lub ukryj pasek stanu
cmd-toggle-sticky-scroll = Przełącz przyklejone przewijanie
cmd-toggle-terminal = Przenieś fokus na terminal lub go ukryj
cmd-toggle-terminal-panel = Terminal: pokaż lub ukryj panel
cmd-toggle-terminal-position = Terminal: przełącz pozycję panelu
cmd-toggle-text-replacements = Inteligentna interpunkcja: zamiany tekstu
cmd-toggle-whitespace = Przełącz wyświetlanie białych znaków
cmd-toggle-word = Dopasuj całe słowa
cmd-toggle-word-wrap = Przełącz zawijanie wierszy
cmd-transform-to-lowercase = Zmień na małe litery
cmd-transform-to-titlecase = Zmień pierwsze litery słów na wielkie
cmd-transform-to-uppercase = Zmień na wielkie litery
cmd-trim-trailing-whitespace = Usuń końcowe białe znaki
cmd-undo = Cofnij
cmd-unfold = Rozwiń
cmd-unfold-all = Rozwiń wszystko
cmd-unfold-output = Terminal: rozwiń wyjście polecenia
cmd-unfold-recursively = Rozwiń rekurencyjnie
cmd-uninstall-shell-command = Polecenie powłoki: odinstaluj polecenie plinth
cmd-unsplit = Połącz wszystkie podziały
cmd-upload-local-images = Prześlij lokalne obrazy z dokumentu…
cmd-when-editor = Edytor
cmd-when-editor-or-find = Edytor, pasek wyszukiwania
cmd-when-global = Globalnie
cmd-when-keys-page = Wyszukiwanie skrótów
cmd-when-markdown = Widok pisania
cmd-when-panel = Widok wyszukiwania
cmd-when-replace-input = Pole zamiany
cmd-when-terminal = Terminal
cmd-when-tree = Drzewo plików
cmd-zoom-in = Powiększ
cmd-zoom-out = Pomniejsz
shell-command-failed = Nie można zmienić { $path }: { $error }
shell-command-installed = Zainstalowano polecenie plinth: { $path }
shell-command-installed-hint = Zainstalowano polecenie plinth: { $path }. Jeśli terminal nie może go znaleźć, dodaj { $dir } do PATH.
shell-command-not-installed = Polecenie plinth nie jest zainstalowane
shell-command-occupied = Ścieżka { $path } należy do innego programu i nie została zmieniona
shell-command-uninstalled = Odinstalowano polecenie plinth
## common
app-move-button = Przenieś do folderu Aplikacje
app-move-copy-failed = Kopiowanie nie powiodło się ({ $status })
app-move-detail = Plinth jest uruchamiany bezpośrednio z lokalizacji „{ $folder }” i nie może się sam aktualizować. Po przeniesieniu do folderu Aplikacje oryginał zostanie przeniesiony do Kosza, a na komputerze Mac pozostanie tylko ta kopia aplikacji Plinth.
app-move-detail-image = Plinth jest uruchamiany z obrazu dysku i nie może się sam aktualizować. Po przeniesieniu do folderu Aplikacje obraz dysku zostanie wysunięty, a na komputerze Mac pozostanie tylko ta kopia aplikacji Plinth.
app-move-failed = Nie udało się przenieść do folderu Aplikacje: { $error }
app-move-relaunch-failed = Nie udało się ponownie uruchomić aplikacji Plinth: { $error }
app-move-stay = Nie przenoś
app-move-target-running = Kopia aplikacji Plinth w folderze Aplikacje jest uruchomiona. Najpierw ją zamknij
app-move-title = Przenieść Plinth do folderu Aplikacje?
app-move-trash-failed = Nie udało się przenieść elementu „{ $path }” do Kosza
app-move-unknown-location = Nie udało się ustalić lokalizacji aplikacji Plinth
close-confirm-quit = Wyjść z aplikacji?
close-confirm-window = Zamknąć to okno?
common-cancel = Anuluj
common-close = Zamknij
common-close-dialog-first = Najpierw zamknij otwarte okno dialogowe
common-delete-button = Usuń trwale
common-deleted-item = Usunięto: { $name }
common-deleted-items =
    { $count ->
        [one] Usunięto { $count } element
        [few] Usunięto { $count } elementy
        [many] Usunięto { $count } elementów
       *[other] Usunięto { $count } elementu
    }
common-dont-ask = Nie pytaj ponownie
common-key-enter =
    { $platform ->
        [macos] ↩
       *[other] Enter
    }
common-link-scheme-not-allowed = Obsługiwane są tylko linki http, https i mailto
common-list-separator = { ", " }
common-open = Otwórz
common-reveal-in-finder = Pokaż w Finderze
common-reveal-in-folder =
    { $platform ->
        [windows] Pokaż w Eksploratorze plików
       *[other] Pokaż w folderze
    }
common-save = Zapisz
common-save-as-label = Zapisz jako:
common-trash =
    { $platform ->
        [macos] Kosz
        [windows] Kosz
       *[other] Kosz
    }
common-trash-cancelled = Anulowano; nic nie przeniesiono do folderu { common-trash }
common-trash-delete-failed = Nie udało się usunąć elementu „{ $name }” ({ common-trash }): { $error }
common-trash-failed = Nie udało się przenieść do folderu { common-trash }
common-trash-failed-code = Nie udało się przenieść do folderu { common-trash } (błąd { $code })
common-trash-in-progress = Przenoszenie do folderu { common-trash } jest już w toku
common-trash-invalid-path = Nieprawidłowa ścieżka ({ common-trash })
common-trash-item-changed = Element się zmienił. Potwierdź usunięcie ponownie.
common-trash-mixed = Wybierz osobno elementy wewnątrz i na zewnątrz folderu .trash/. Trwałe usunięcie wymaga potwierdzenia.
common-trash-move = Przenieś do folderu { common-trash }
common-trash-moved-item = Przeniesiono do folderu { common-trash }: { $name }
common-trash-moved-items =
    { $count ->
        [one] Przeniesiono { $count } element do folderu { common-trash }
        [few] Przeniesiono { $count } elementy do folderu { common-trash }
        [many] Przeniesiono { $count } elementów do folderu { common-trash }
       *[other] Przeniesiono { $count } elementu do folderu { common-trash }
    }
common-trash-no-file-manager = Systemowa usługa plików ({ common-trash }) jest niedostępna
common-trash-unsupported = Przenoszenie do folderu { common-trash } nie jest obsługiwane na tej platformie
common-trash-workspace-changed = Obszar roboczy się zmienił. Wybierz ponownie elementy do usunięcia.
common-trash-workspace-moved =
    { $count ->
        [one] Przeniesiono { $count } element do folderu .trash/ obszaru roboczego
        [few] Przeniesiono { $count } elementy do folderu .trash/ obszaru roboczego
        [many] Przeniesiono { $count } elementów do folderu .trash/ obszaru roboczego
       *[other] Przeniesiono { $count } elementu do folderu .trash/ obszaru roboczego
    }
net-certificate = Nie udało się zweryfikować certyfikatu serwera
net-invalid = Otrzymano nieprawidłową odpowiedź
net-network = Nie udało się połączyć z serwerem
net-proxy = Nie udało się połączyć z serwerem proxy
net-proxy-auth = Serwer proxy wymaga uwierzytelnienia
net-server = Serwer zwrócił błąd
net-timeout = Przekroczono limit czasu połączenia
net-tls = Nie udało się nawiązać połączenia TLS (curl 35)
net-tool-exit = Żądanie narzędzia { $tool } nie powiodło się (kod { $code })
net-tool-start = Nie można uruchomić narzędzia do pobierania (błąd { $code })
workspace-links-confirm-button = Aktualizuj linki
workspace-links-confirm-detail = Znaleziono odwołania do poprzedniej ścieżki — linki: { $links }, notatki: { $files }.
workspace-links-confirm-title = Zaktualizować linki do „{ $name }”?
workspace-links-skip-button = Aktualizuj później
## config
config-accent-color-invalid = { $name } musi być kolorem szesnastkowym #RRGGBB; zignorowano
config-auto-save-invalid = { $name } musi mieć wartość off, onFocusChange lub afterDelay; zignorowano
config-bullet-marker-invalid = { $name } musi mieć wartość "-", "*" lub "+"; zignorowano
config-default-extension-invalid = { $name } musi mieć wartość "md", "markdown" lub "txt"; zignorowano
config-default-file-name-invalid = { $name } musi mieć wartość "untitled" lub "heading"; zignorowano
config-drop-file-action-invalid = { $name } musi mieć wartość "open", "insertLink" lub "ask"
config-drop-folder-invalid = { $name } musi mieć wartość ask, add lub open; zignorowano
config-duplicate-language = „{ $language }” w { $name } wskazuje na ten sam język co inny wpis; użyto „{ $language }”
config-empty = { $name } jest puste; zignorowano
config-eol-invalid = { $name } musi mieć wartość "lf" lub "crlf"; zignorowano
config-export-after-action-invalid = { $name } musi mieć wartość "none", "reveal" lub "open"; zignorowano
config-export-image-scale-invalid = { $name } musi mieć wartość "1x", "2x", "3x" lub liczbę od 1 do 3; zignorowano
config-external-file-open-invalid = { $name } musi mieć wartość "standalone", "new-tab" lub "new-window"; zignorowano
config-file-icons-invalid = Pominięto { $name }. Dozwolone wartości: "theme", "plinth", "system", "none"
config-files-filter-mode-invalid = { $name } musi mieć wartość „blacklist” lub „whitelist”. Wartość pominięto.
config-files-visibility-invalid = { $name } musi mieć wartość "all", "supported" lub "custom"; zignorowano
config-focus-mode-invalid = { $name } musi mieć wartość "off", "sentence", "paragraph" lub wartość logiczną; zignorowano
config-front-matter-export-invalid = { $name } musi mieć wartość "keep" lub "strip"; zignorowano
config-front-matter-view-invalid = { $name } musi mieć wartość "properties", "source" lub "hidden"; zignorowano
config-icon-style-invalid = { $name } musi mieć wartość "smart", "regular" lub "filled"; zignorowano
config-image-insert-action-invalid = { $name } musi mieć wartość "copy-external", "copy-always" lub "keep-path"; zignorowano
config-image-path-style-invalid = { $name } musi mieć wartość "relative", "dot-slash" lub "absolute"; zignorowano
config-image-upload-port-invalid = { $name } musi być liczbą całkowitą od 1 do 65535.
config-invalid-json = Plik konfiguracji nie jest prawidłowym plikiem JSON; użyto ustawień domyślnych
config-item-not-string = Elementy w { $name } powinny być ciągami znaków; zignorowano
config-label-content-width = szerokość treści
config-label-contrast = kontrast
config-label-first-line-indent = wcięcie pierwszego wiersza
config-label-font-size = rozmiar czcionki
config-label-font-weight = grubość czcionki tekstu głównego
config-label-letter-spacing = odstępy między literami
config-label-line-height = wysokość wiersza
config-label-lines = liczba wierszy
config-label-paragraph-spacing = odstępy między akapitami
config-label-sidebar-transparency = przezroczystość szkła
config-label-tab-width = szerokość tabulatora
config-label-zoom = powiększenie
config-language-invalid = { $name } musi mieć wartość auto, zh-CN lub en-US; zignorowano
config-layout-preset-invalid = { $name } musi mieć wartość "minimal", "document" lub "workbench"; zignorowano
config-line-numbers-invalid = { $name } musi mieć wartość sparse, all, off lub wartość logiczną. Wartość pominięto.
config-link-click-invalid = { $name } musi mieć wartość "edit" lub "open"; zignorowano
config-link-update-policy-invalid = { $name } musi mieć wartość "always", "ask" lub "never"; zignorowano
config-markdown-default-view-invalid = Pominięto { $name }. Dozwolone wartości: "rich", "source"
config-markdown-indent-size-invalid = Pominięto { $name }. Dozwolone wartości: 2, 4
config-math-align-invalid = { $name } musi mieć wartość "center" lub "left"; zignorowano
config-not-array = { $name } powinno być tablicą; zignorowano
config-not-bool = { $name } powinno mieć wartość true lub false; zignorowano
config-not-integer = { $name } powinno być liczbą całkowitą (obecnie { $value }); zignorowano
config-not-number = { $name } powinno być liczbą; zignorowano
config-not-object = { $name } powinno być obiektem; zignorowano
config-not-string = { $name } powinno być ciągiem znaków; zignorowano
config-option-as-meta-invalid = { $name } powinno mieć wartość "left", "right", "both" lub "none"; zignorowano
config-out-of-range = { $setting } wykracza poza zakres ({ $label }: { $range }); zignorowano
config-outline-side-invalid = { $name } musi mieć wartość "left" lub "right"; zignorowano
config-pdf-page-size-invalid = { $name } musi mieć wartość "a4", "letter" lub "a5"; zignorowano
config-project-ignore-failed = Zapisano ustawienia obszaru roboczego, ale nie udało się zaktualizować pliku .plinth/.gitignore. { $error }
config-project-invalid-json = Nieprawidłowy obiekt JSON; zignorowano
config-project-read-failed = Nie udało się odczytać ({ $error }); zignorowano
config-project-unsupported-key = Zignorowano { $key }. Ustawienia projektu obsługują tylko klucz format oraz wybrane opcje załączników markdown.
config-read-failed = Nie udało się odczytać pliku konfiguracji ({ $error }); użyto ustawień domyślnych
config-render-whitespace-invalid = { $name } musi mieć wartość none, selection, trailing lub all; zignorowano
config-root-not-object = Najwyższy poziom pliku konfiguracji powinien być obiektem; użyto ustawień domyślnych
config-shortcut-invalid-key = „{ $key }” w keyboard.shortcuts.{ $name } nie jest prawidłowym klawiszem; zignorowano
config-shortcut-unknown-command = Nieznane polecenie „{ $name }” w keyboard.shortcuts; zignorowano
config-shortcuts-invalid = { $name } powinno być obiektem, którego wartościami są tablice klawiszy; zignorowano
config-sort-order-invalid = { $name } musi mieć wartość "name-asc", "name-desc", "modified-desc" lub "created-desc"; zignorowano
config-startup-behavior-invalid = { $name } musi mieć wartość "new-file", "restore-folders" lub "restore-files-and-folders"; zignorowano
config-status-bar-date-format-invalid = { $name } musi mieć wartość "relative", "short", "full" lub "date"; zignorowano
config-status-bar-mode-invalid = { $name } musi mieć wartość "hidden", "bar" lub "floating"; zignorowano
config-surface-invalid = Oczekiwano wartości "theme", "flat" lub "card" dla { $name }; zignorowano.
config-sync-conflict-policy-invalid = { $name } musi mieć wartość "auto-merge" lub "always-ask"; zignorowano
config-tab-bar-mode-invalid = { $name } musi mieć wartość "multi-only" lub "always"; zignorowano
config-tab-style-invalid = { $name } musi mieć wartość "joined" lub "pill"; zignorowano
config-terminal-position-invalid = { $name } powinno mieć wartość "bottom" lub "right"; zignorowano
config-text-direction-invalid = { $name } musi mieć wartość "auto", "ltr" lub "rtl"; zignorowano
config-text-width-invalid = { $name } musi mieć wartość standard, wide lub full; zignorowano
config-theme-invalid = { $name } musi mieć wartość auto, dark lub light; zignorowano
config-title-bar-style-invalid = { $name } powinno mieć wartość "custom" lub "native"; zignorowano
config-trash-destination-invalid = { $name } musi mieć wartość "system-trash", "workspace-trash" lub "permanent"; zignorowano
config-tree-double-click-invalid = Pominięto { $name }. Dozwolone wartości: "standalone-window", "current-window"
config-tree-menu-style-invalid = { $name } musi mieć wartość "note-first" lub "file-explorer"; zignorowano
config-ui-density-invalid = { $name } musi mieć wartość "compact" lub "comfortable"; zignorowano
config-unknown-key = Nieznane ustawienie { $key }; zignorowano
config-unknown-language = Nieznany język „{ $language }” w { $name }; zignorowano
config-update-channel-invalid = { $name } musi mieć wartość "stable" lub "beta"; zignorowano
config-word-count-unit-invalid = { $name } musi mieć wartość "words", "characters" lub "characters-with-spaces"; zignorowano
## editor
editor-bookmark-added = Dodano zakładkę
editor-bookmark-cleared = Usunięto { $count ->
        [one] { $count } zakładkę
        [few] { $count } zakładki
        [many] { $count } zakładek
       *[other] { $count } zakładki
    }
editor-bookmark-none = Brak zakładek w tym pliku
editor-bookmark-removed = Usunięto zakładkę
editor-cjk-spacing-clean = Odstępy są już poprawne
editor-cjk-spacing-formatted = Sformatowano odstępy między znakami CJK a łacińskimi
editor-diff-empty-file = Pusty plik
editor-diff-identical = Brak różnic
editor-diff-identical-sides = Obie strony są identyczne
editor-diff-no-next = Jesteś już przy ostatniej zmianie
editor-diff-no-previous = Jesteś już przy pierwszej zmianie
editor-diff-unchanged-lines = { $count ->
        [one] { $count } niezmieniony wiersz
        [few] { $count } niezmienione wiersze
        [many] { $count } niezmienionych wierszy
       *[other] { $count } niezmienionego wiersza
    }
editor-disk-conflict-auto-merged = Scalono zmiany zewnętrzne w { $names }
editor-disk-conflict-choose-first = Plik „{ $name }” został zmodyfikowany przez inną aplikację. Najpierw wybierz, którą wersję zachować, w powiadomieniu o konflikcie w prawym górnym rogu
editor-disk-conflict-compare = Porównaj
editor-disk-conflict-compare-title = Porównaj: { $name }
editor-disk-conflict-identical = Plik „{ $name }” jest zgodny z wersją na dysku; konflikt został rozwiązany
editor-disk-conflict-keep-both = Zachowaj obie
editor-disk-conflict-keep-both-failed = Nie udało się zapisać kopii konfliktu: { $error }
editor-disk-conflict-keep-mine = Zachowaj moje zmiany
editor-disk-conflict-kept-both = Zapisano Twoje zmiany w „{ $name }” i ponownie wczytano wersję z dysku
editor-disk-conflict-kept-mine = Zachowano Twoje zmiany; następny zapis nadpisze wersję na dysku
editor-disk-conflict-modified = Plik „{ $name }” został zmodyfikowany przez inną aplikację
editor-disk-conflict-modified-detail = Zapis spowoduje nadpisanie wersji na dysku zawartością tego okna. Zaleca się najpierw porównanie obu wersji.
editor-disk-conflict-overwrite = Nadpisz
editor-disk-conflict-reloaded = Ponownie wczytano „{ $name }”; niezapisane zmiany zostały odrzucone
editor-disk-conflict-review-again = Zapisywanie wstrzymane. Plik mógł się ponownie zmienić. Porównaj wersje przed zapisaniem.
editor-disk-conflict-side-disk = Wersja na dysku
editor-disk-conflict-side-unsaved = Niezapisane zmiany
editor-disk-conflict-take-disk = Użyj wersji na dysku
editor-disk-conflict-took-disk = „{ $name }” używa teraz wersji z dysku. Cofnij, aby przywrócić niezapisane zmiany
editor-disk-conflict-took-disk-key = „{ $name }” używa teraz wersji z dysku. Naciśnij { $key }, aby przywrócić niezapisane zmiany
editor-encoding-big5 = Chiński tradycyjny (Big5)
editor-encoding-binary = Binarny
editor-encoding-euc-jp = Japoński (EUC-JP)
editor-encoding-euc-kr = Koreański (EUC-KR)
editor-encoding-gb18030 = Chiński uproszczony (GB18030)
editor-encoding-gbk = Chiński uproszczony (GBK)
editor-encoding-koi8-r = Cyrylica (KOI8-R)
editor-encoding-lossy = Inny niż UTF-8
editor-encoding-mac-roman = Zachodnioeuropejski (Mac Roman)
editor-encoding-shift-jis = Japoński (Shift JIS)
editor-encoding-unencodable = Znaku „{ $char }” nie można zapisać w kodowaniu { $encoding }; użyj opcji „Zapisz z kodowaniem”, aby zapisać jako UTF-8
editor-encoding-windows-1250 = Środkowoeuropejski (Windows 1250)
editor-encoding-windows-1251 = Cyrylica (Windows 1251)
editor-encoding-windows-1252 = Zachodnioeuropejski (Windows 1252)
editor-encoding-windows-1253 = Grecki (Windows 1253)
editor-encoding-windows-1254 = Turecki (Windows 1254)
editor-encoding-windows-1255 = Hebrajski (Windows 1255)
editor-encoding-windows-1256 = Arabski (Windows 1256)
editor-encoding-windows-1257 = Bałtycki (Windows 1257)
editor-encoding-windows-1258 = Wietnamski (Windows 1258)
editor-encoding-windows-874 = Tajski (Windows 874)
editor-file-no-path = Plik nie ma jeszcze ścieżki
editor-file-read-only = Plik jest tylko do odczytu
editor-find-large-filter = Plik jest zbyt duży, aby wyświetlić tylko pasujące wiersze
editor-find-large-multiline = Wyszukiwanie wielowierszowe nie jest obsługiwane w dużych plikach
editor-fold-large = Plik jest zbyt duży, aby go zwijać
editor-in-place-recovery = { $error }. Nie udało się przywrócić oryginalnego pliku. Kopia jest dostępna w { $path }.
editor-large-cannot-compare = Plik jest zbyt duży, aby go porównać
editor-large-handed-save = Dużych plików nie można zapisywać jako administrator
editor-large-identity = Plik ma wiele dowiązań twardych lub należy do innego użytkownika, a zapis dużego pliku zastępuje go, co zerwałoby dowiązania lub zmieniło właściciela
editor-large-no-multi-cursor = Plik jest zbyt duży na wyszukiwanie z wieloma kursorami
editor-large-original-truncated = Nie udało się odczytać oryginalnego pliku lub został on obcięty; zawartość jest niekompletna
editor-large-utf8-only = Plik jest zbyt duży; można go otworzyć tylko jako UTF-8
editor-large-whole-file = Plik jest zbyt duży dla tej operacji na całym pliku
editor-line-show-whole = Pokaż cały wiersz
editor-line-truncated = … Wiersz jest zbyt długi; wyświetlono pierwszych znaków: { $count }
editor-merge-after = Szkic po scaleniu
editor-merge-before = Szkic przed scaleniem
editor-merge-review = Przejrzyj zmiany
editor-merge-stale = Dokument lub porównanie uległo zmianie. Anulowano operację.
editor-merge-title = { $name } · Zmiany zewnętrzne
editor-merge-undo = Cofnij scalenie
editor-merge-undo-detail = Cofnięcie przywróci szkic bez zmiany pliku na dysku.
editor-moved-while-saving = Plik został przeniesiony podczas zapisywania
editor-no-comment = Język { $language } nie ma składni komentarzy
editor-no-match = Brak dopasowań
editor-no-open-file = Brak otwartego pliku
editor-no-other-match = Brak innych dopasowań
editor-open-anyway = Otwórz jako tekst
editor-open-binary = Ten plik jest binarny i nie można go otworzyć
editor-open-in-browser = Wyświetl w przeglądarce
editor-open-too-large = Plik jest zbyt duży ({ $size } MB); limit wynosi { $limit } GB
editor-open-with-default-app = Otwórz w domyślnej aplikacji
editor-original-changed = Plik na dysku został zmieniony przez inny program po jego otwarciu
editor-paste-cannot-copy = Nie można skopiować tego elementu
editor-paste-clipboard-empty = Schowek jest pusty
editor-paste-clipboard-unavailable = Nie udało się zapisać do schowka systemowego
editor-paste-copied-item = Skopiowano „{ $name }”
editor-paste-copied-items = { $count ->
        [one] Skopiowano { $count } element
        [few] Skopiowano { $count } elementy
        [many] Skopiowano { $count } elementów
       *[other] Skopiowano { $count } elementu
    }
editor-paste-copy-failed = Nie udało się skopiować „{ $name }”: { $error }
editor-paste-copy-name = { $stem } kopia{ $ext }
editor-paste-copy-name-numbered = { $stem } kopia { $number }{ $ext }
editor-paste-cut-item = Wycięto „{ $name }”
editor-paste-cut-items = { $count ->
        [one] Wycięto { $count } element
        [few] Wycięto { $count } elementy
        [many] Wycięto { $count } elementów
       *[other] Wycięto { $count } elementu
    }
editor-paste-failed = Nie udało się wkleić „{ $name }”: { $error }
editor-paste-image-markdown-only = Obrazy można wklejać tylko do plików Markdown lub drzewa plików
editor-paste-image-save-failed = Nie udało się zapisać obrazu: { $error }
editor-paste-image-save-first = Zapisz dokument przed wklejeniem obrazu
editor-paste-into-itself = Nie można skopiować elementu do samego siebie
editor-places-bookmarks = Zakładki
editor-places-bookmarks-count = { $count ->
        [one] { $count } zakładka
        [few] { $count } zakładki
        [many] { $count } zakładek
       *[other] { $count } zakładki
    }
editor-places-no-match = Brak pasujących lokalizacji
editor-preview-failed = Nie udało się wyświetlić podglądu: { $reason }
editor-process-cancelled = Anulowano
editor-process-timeout = Przekroczono limit czasu
editor-process-too-large = Zbyt dużo danych wyjściowych
editor-read-file-failed = Nie udało się odczytać „{ $name }”: { $error }
editor-reading = Wczytywanie „{ $name }”…
editor-reading-failed = Nie udało się wczytać „{ $name }”
editor-reading-progress = Wczytywanie „{ $name }”… { $percent }%
editor-readonly-all = Wszystkie pliki są ustawione jako tylko do odczytu
editor-readonly-binary = Plik binarny; otwarto tylko do odczytu
editor-readonly-locked = Plik jest ustawiony jako tylko do odczytu
editor-readonly-long-lines = Plik zawiera wiersze dłuższe niż 16 MB; otwarto tylko do odczytu
editor-readonly-not-utf8 = Plik nie ma kodowania UTF-8; otwarto tylko do odczytu
editor-readonly-pending = Plik nie został jeszcze odczytany
editor-readonly-previewing = Podgląd; przełącz na kod źródłowy, aby edytować
editor-readonly-tab = Ta karta jest tylko do odczytu
editor-readonly-unsupported = Nie można wyświetlić podglądu ani edytować pliku
editor-replace-all-gave-up = Wyrażenie regularne wykonało zbyt wiele powrotów w niektórych wierszach, więc wyniki są niepełne; nie można zastąpić wszystkich
editor-replace-all-pending = Wyszukiwanie nie zostało jeszcze zakończone; spróbuj ponownie użyć opcji „Zastąp wszystko” za chwilę
editor-replace-all-too-many = Ponad 10 000 dopasowań; nie można zastąpić wszystkich
editor-replace-none = Brak dopasowań do zastąpienia
editor-replace-too-long = Dopasowany tekst jest zbyt długi, aby go zastąpić
editor-replaced = Zastąpiono { $count ->
        [one] { $count } wystąpienie
        [few] { $count } wystąpienia
        [many] { $count } wystąpień
       *[other] { $count } wystąpienia
    }
editor-retry = Ponów
editor-selection-copied = Skopiowano zaznaczenie
editor-selection-too-large-to-copy = Zaznaczenie jest większe niż { $size } MB i nie można go skopiować
editor-selection-too-large-to-edit = Zaznaczenie jest większe niż 16 MB i nie można go edytować
editor-show-source = Pokaż kod źródłowy
editor-size-bytes = { $count ->
        [one] { $count } bajt
        [few] { $count } bajty
        [many] { $count } bajtów
       *[other] { $count } bajta
    }
editor-symbol-function = Funkcja
editor-symbol-heading = Nagłówek
editor-symbol-method = Metoda
editor-symbol-module = Moduł
editor-symbol-section = Sekcja
editor-symbol-type = Typ
editor-symbol-variable = Zmienna
editor-table-formatted = Wyrównano tabelę
editor-temp-file-failed = Nie udało się utworzyć pliku tymczasowego
editor-too-many-cursors = Zbyt wiele kursorów; zachowano tylko { $count }
editor-too-many-matches = Zbyt wiele dopasowań; zaznaczono tylko pierwsze: { $count }
editor-unreadable-failed = Nie udało się odczytać ({ $error })
editor-unreadable-not-found = Plik nie istnieje
editor-unreadable-permission = Brak uprawnień do odczytu pliku
editor-unsupported-binary = Plik binarny lub nieobsługiwane kodowanie tekstu ({ $size }); nie można wyświetlić podglądu
editor-unsupported-docx = Dokument Word
editor-unsupported-docxml = Dokument DocxXML
editor-unsupported-epub = Książka EPUB
editor-unsupported-image = Obraz
editor-unsupported-pdf = Dokument PDF
editor-unsupported-too-large = Plik jest zbyt duży ({ $size } GB, limit: { $limit } GB), aby wyświetlić podgląd
editor-unsupported-unreadable = { $reason }; nie można wyświetlić podglądu
editor-unsupported-workbook = Skoroszyt
editor-welcome-find-in-files = Znajdź w plikach
editor-welcome-go-to-file = Przejdź do pliku
editor-welcome-new-file = Nowa notatka
editor-welcome-open = Otwórz plik lub folder
editor-welcome-open-file = Otwórz plik
editor-welcome-open-folder = Otwórz folder
editor-welcome-settings = Ustawienia
editor-welcome-toggle-sidebar = Pokaż lub ukryj pasek boczny
editor-word-wrap-off = Zawijanie wierszy wyłączone
editor-word-wrap-on = Zawijanie wierszy włączone
editor-word-wrap-on-large = Plik jest zbyt duży do zawijania wierszy
editor-word-wrap-on-pending = Zawijanie wierszy włączone (tryb dużego pliku)
editor-word-wrap-on-table = Tabel wyrównanych kolumnowo nie można zawijać
source-fence-preview = Wyświetl podgląd diagramu Mermaid
source-fold-tip-fence = Blok kodu · { $lines ->
        [one] { $lines } wiersz
        [few] { $lines } wiersze
        [many] { $lines } wierszy
       *[other] { $lines } wiersza
    }
source-fold-tip-fence-lang = Blok kodu ({ $lang }) · { $lines ->
        [one] { $lines } wiersz
        [few] { $lines } wiersze
        [many] { $lines } wierszy
       *[other] { $lines } wiersza
    }
source-fold-tip-frontmatter = Właściwości dokumentu · { $lines ->
        [one] { $lines } wiersz
        [few] { $lines } wiersze
        [many] { $lines } wierszy
       *[other] { $lines } wiersza
    }
source-fold-tip-heading = Sekcja: { $lines ->
        [one] { $lines } wiersz
        [few] { $lines } wiersze
        [many] { $lines } wierszy
       *[other] { $lines } wiersza
    } · { $words ->
        [one] { $words } słowo
        [few] { $words } słowa
        [many] { $words } słów
       *[other] { $words } słowa
    }
source-folded-lines = { $count ->
        [one] { $count } wiersz
        [few] { $count } wiersze
        [many] { $count } wierszy
       *[other] { $count } wiersza
    }
source-preview-esc-hint = Esc zamyka podgląd
source-preview-image = Podgląd obrazu
source-preview-link = Podgląd linka
source-preview-math = Podgląd wzoru
source-preview-mermaid = Podgląd Mermaid
source-table-align-tip = Sformatuj i wyrównaj tabelę
source-table-col = Kol. { $col }
source-table-col-named = Kol. { $col } · { $name }
spell-check-clean = Nie znaleziono błędów pisowni
spell-check-failed = Nie wczytano słownika. Sprawdź dokument ponownie.
spell-check-found = Znaleziono { $count ->
        [one] { $count } błąd pisowni
        [few] { $count } błędy pisowni
        [many] { $count } błędów pisowni
       *[other] { $count } błędu pisowni
    }
spell-check-pending = Sprawdzanie pisowni…
spell-check-truncated = Pokazano pierwsze 8192 błędy pisowni.
upload-image-busy = Trwa przesyłanie obrazu…
upload-image-cancel-all = Anuluj przesyłanie
upload-image-cancelled = Zatrzymano przesyłanie obrazów z kolejki. Wysłane już żądania mogą zostać zrealizowane.
upload-image-cleanup-failed = Przesłano, ale nie usunięto kopii lokalnej: { $error }
upload-image-cleanup-kept = Kopię zachowano z powodu możliwych odwołań, zmiany historii lub niezweryfikowanego pliku.
upload-image-confirm = Przesłać { $files ->
        [one] { $files } obraz
        [few] { $files } obrazy
        [many] { $files } obrazów
       *[other] { $files } obrazu
    } ({ $size }) i zaktualizować { $refs ->
        [one] { $refs } odwołanie
        [few] { $refs } odwołania
        [many] { $refs } odwołań
       *[other] { $refs } odwołania
    }?
upload-image-copy = Kopiuj linki
upload-image-copy-failed = Nie udało się skopiować linków do obrazów.
upload-image-details = Pokaż wyniki
upload-image-document = Otwórz zapisany lokalnie dokument Markdown, który można edytować i który ma najwyżej 8 MiB.
upload-image-finalization = Przekazano obraz. Sprawdź końcowy etap przetwarzania w PicList.
upload-image-include = Uwzględnić „{ $name }”?
upload-image-invalid = Usługa przesyłania nie zwróciła prawidłowego linka HTTPS do obrazu.
upload-image-keep = Uwzględnij
upload-image-limit = Sprawdź folder dokumentu. Jednorazowo można przesłać do 100 obrazów o łącznym rozmiarze do 128 MiB i sprawdzić do 1 000 odwołań lokalnych.
upload-image-none = Brak odpowiednich obrazów lokalnych. Obsługiwane są tylko obrazy osadzone bezpośrednio w Markdown oraz obrazy HTML z jednym źródłem. { $skipped }
upload-image-not-verified = Serwer zwrócił link. Plinth nie otworzył go ani nie sprawdził, czy jest publicznie dostępny.
upload-image-policy = { $names }. Kopie obrazów zostaną wysłane do { $destination }. Oryginały pozostaną na tym urządzeniu. Cofnięcie zmian przywróci tylko dokument. { $skipped }
upload-image-preview-off = Podgląd obrazów zdalnych jest wyłączony.
upload-image-rejected = Odrzucono przesyłanie. Sprawdź ustawienia hostingu obrazów.
upload-image-retry = Ponów nieudane przesyłanie
upload-image-scan = Sprawdzanie obrazów w tym dokumencie…
upload-image-select = Wybierz pojedynczo…
upload-image-send = Prześlij
upload-image-sending = Przesyłanie { $name } ({ $index }/{ $total })…
upload-image-skip = Pomiń
upload-image-skipped = Pominięte odwołania do obrazów według przyczyny – poza zakresem ({ $outside }), wykluczone ({ $ignored }), niedostępne ({ $unavailable }), nieobsługiwany format ({ $unsupported }) lub ponad 20 MiB ({ $oversized }).
upload-image-source = Sprawdź, czy plik się zmienił, a także format obrazu i uprawnienia do odczytu.
upload-image-stale = Plik lub odwołanie uległo zmianie. Odnośnik pozostał bez zmian.
upload-image-stopped = Przesyłanie zatrzymano. Nie zmieniono żadnych linków.
upload-image-summary = Przesłane obrazy: { $sent }/{ $total }. Zaktualizowane odwołania: { $count }/{ $refs }.
upload-image-test-confirm = Przykładowy obraz zostanie wysłany do { $destination }. Serwer może go przechowywać bezterminowo.
upload-image-test-title = Przesłać przykładowy obraz?
upload-image-tested = Otrzymano link do obrazu z { $host }
upload-image-testing = Testowanie przesyłania…
upload-image-unavailable = Nie można połączyć się z lokalną usługą przesyłania. Sprawdź aplikację i port.
upload-image-unknown = Wynik przesyłania jest nieznany. Przed ponowną próbą sprawdź hosting obrazów.
## git
editor-process-no-stdout = Nie udało się uzyskać standardowego wyjścia
git-branch-no-upstream = Gałąź „{ $name }” nie ma gałęzi nadrzędnej
git-compare-no-fork = Nie znaleziono punktu rozgałęzienia między tymi dwiema gałęziami
git-conflict-accept-both = Zaakceptuj obie
git-conflict-accept-current = Zaakceptuj bieżącą
git-conflict-accept-incoming = Zaakceptuj przychodzącą
git-file-outside-repository = Plik nie znajduje się w repozytorium Git
git-go-to-unresolved = Brak pasującego commita, gałęzi lub tagu
git-list-separator = { ", " }
git-no-remote = Nie skonfigurowano zdalnego repozytorium
git-not-a-repository = Bieżący folder nie jest repozytorium Git
git-operation-cherry-pick = Cherry-pick
git-operation-merge = Scalanie
git-operation-rebase = Zmiana bazy
git-operation-revert = Cofnięcie
git-output-exit-code = Kod zakończenia: { $code }
git-output-no-exit-code = Brak kodu zakończenia
git-patch-merge = Git nie tworzy łatek dla commitów scalających
git-push-no-remote = To repozytorium nie ma skonfigurowanego zdalnego repozytorium
git-rebase-has-merges = Po tym commicie występują commity scalające, więc nie można przepisać jego historii
git-rebase-moved = Bieżąca gałąź zmieniła się w międzyczasie. Spróbuj ponownie
git-rebase-not-on-branch = Ten commit nie należy do bieżącej gałęzi
git-run-failed = Operacja Git nie powiodła się
git-run-spawn-failed = Nie udało się uruchomić programu Git ({ $error })
git-stash-gone = Ten wpis w schowku już nie istnieje
git-stash-too-many = Zaznaczono zbyt wiele plików, aby zapisać je jednocześnie w schowku w systemie Windows. Zaznacz całe foldery lub zapisz zmiany w kilku częściach.
git-status-unreadable = Nie udało się odczytać wyniku polecenia git status
git-trust-config-unreadable = Nie udało się odczytać konfiguracji repozytorium
git-trust-required = To repozytorium automatycznie uruchamia programy podczas operacji Git ({ $commands }). Najpierw zaufaj temu repozytorium
git-unavailable-no-developer-tools = Nie zainstalowano narzędzi wiersza poleceń dla deweloperów
git-unavailable-not-found = Nie znaleziono skonfigurowanego programu Git „{ $program }”. Sprawdź ścieżkę do pliku wykonywalnego
git-unavailable-not-installed = Nie znaleziono programu Git. Zainstaluj go lub podaj ścieżkę do pliku wykonywalnego
git-worktree-copy-failed = Nie udało się skopiować „{ $path }”: { $error }
git-worktree-copy-invalid-glob = Nieprawidłowy wzorzec „{ $glob }” w git.worktreeCopy: { $error }
## menu
menu-add-bookmark = Dodaj zakładkę
menu-always-on-top = Zawsze na wierzchu
menu-app-about = O aplikacji
menu-app-hide = Ukryj { $app }
menu-app-hide-others = Ukryj pozostałe
menu-app-quit = Zakończ { $app }
menu-app-quit-keep-windows = Zakończ i zachowaj okna
menu-app-services = Usługi
menu-app-show-all = Pokaż wszystkie
menu-auto-correct-spelling = Automatycznie poprawiaj pisownię
menu-auto-pair-brackets = Automatycznie paruj nawiasy i cudzysłowy
menu-auto-pair-cjk-quotes = Automatycznie paruj nawiasy i cudzysłowy CJK
menu-auto-space-cjk = Dodaj spacje między znakami CJK i łacińskimi
menu-auto-space-cjk-typing = Automatyczne spacje między znakami CJK i łacińskimi podczas pisania
menu-callout-caution = Ostrożnie
menu-callout-group = Blok uwagi
menu-callout-important = Ważne
menu-callout-note = Uwaga
menu-callout-tip = Wskazówka
menu-callout-warning = Ostrzeżenie
menu-check-spelling-now = Sprawdź dokument teraz
menu-check-spelling-while-typing = Sprawdzaj pisownię podczas pisania
menu-check-updates = Sprawdź aktualizacje…
menu-cjk-markdown-shortcuts = Skróty Markdown dla CJK
menu-clear-formatting = Wyczyść formatowanie
menu-clear-read-only = Wyłącz tryb tylko do odczytu dla tego pliku
menu-clear-read-only-all = Wyjdź z trybu tylko do odczytu
menu-close-saved-tabs = Zamknij zapisane karty
menu-close-tabs-left = Zamknij karty po lewej
menu-close-tabs-right = Zamknij karty po prawej
menu-code-and-math-group = Kod i wzory
menu-command-palette = Paleta poleceń…
menu-compare-selected = Porównaj wybrane pliki
menu-copied-path = Skopiowano ścieżkę
menu-copied-reference = Skopiowano { $reference }
menu-copied-relative-path = Skopiowano ścieżkę względną
menu-copy-as-group = Kopiuj jako
menu-copy-file-path = Kopiuj ścieżkę pliku
menu-copy-reference-unsaved = Plik nie został zapisany i nie ma ścieżki
menu-current-date = Bieżąca data i godzina
menu-demote-heading = Zmniejsz poziom nagłówka
menu-detect-language = Wykryj na podstawie nazwy pliku
menu-duplicate = Duplikuj
menu-edit = Edycja
menu-editor-options-group = Opcje edytora i źródła
menu-encoding-group = Kodowanie
menu-ensure-final-newline = Zapewnij pusty wiersz na końcu przy zapisie
menu-export-group = Eksport
menu-export-last = Eksportuj z ostatnimi ustawieniami
menu-export-settings = Ustawienia eksportu…
menu-file = Plik
menu-file-location-group = Lokalizacja i ścieżka pliku
menu-files-panel = Pliki
menu-filter-no-match = Brak dopasowań
menu-find-and-jump-group = Znajdź i przejdź
menu-focus-mode-group = Tryb skupienia
menu-focus-paragraph = Skupienie na akapicie
menu-focus-sentence = Skupienie na zdaniu
menu-fold-group = Zwijanie
menu-footnote = Przypis dolny
menu-format = Format
menu-fullscreen = Włącz lub wyłącz pełny ekran
menu-heading-group = Nagłówek
menu-help = Pomoc
menu-hide-markdown-syntax = Ukryj składnię Markdown
menu-horizontal-rule = Linia pozioma
menu-image-global-settings = Ustawienia obrazów…
menu-image-group = Obraz
menu-image-original-size = Rozmiar oryginalny
menu-image-size = Rozmiar obrazu
menu-import-group = Import
menu-indent-size = Rozmiar wcięcia
menu-inline-math = Wzór w tekście
menu-insert-group = Wstaw
menu-insert-paragraph-above = Wstaw akapit powyżej
menu-insert-paragraph-below = Wstaw akapit poniżej
menu-insert-template-date-group = Wstaw szablon i czas
menu-layout-preset-document = Dokument
menu-layout-preset-group = Preset układu
menu-layout-preset-minimal = Minimalny
menu-layout-preset-workbench = Obszar roboczy
menu-line-ops-group = Wiersz i blok
menu-link-group = Link
menu-list-and-task-group = Listy i zadania
menu-markdown-code-line-numbers = Pokaż numery wierszy w blokach kodu
menu-markdown-line-numbers = Pokaż numery wierszy
menu-markdown-reference = Dokumentacja Markdown
menu-move-to = Przenieś do…
menu-move-to-trash = Przenieś do Kosza
menu-new-base = Nowa baza
menu-new-file = Nowy plik…
menu-new-folder = Nowy folder…
menu-new-note-from-selection = Nowa notatka z zaznaczenia
menu-open-file = Otwórz plik…
menu-open-group = Otwórz tę grupę folderów
menu-open-image = Otwórz obraz w nowej karcie
menu-open-in-new-window = Otwórz w nowym oknie
menu-open-in-standalone-window = Otwórz w osobnym oknie
menu-open-in-terminal = Otwórz w terminalu
menu-open-link = Otwórz link
menu-open-recent-in-new-window = Otwórz „{ $name }” w nowym oknie
menu-outline = Konspekt
menu-page-setup = Ustawienia strony…
menu-paste-plain = Wklej jako zwykły tekst
menu-print = Drukuj…
menu-privacy = Prywatność
menu-promote-heading = Zwiększ poziom nagłówka
menu-quick-start = Szybki start
menu-quit = Zakończ
menu-read-only = Tryb tylko do odczytu
menu-recent-group = Otwórz ostatnie
menu-remove-bookmark = Usuń zakładkę
menu-remove-folder = Usuń z okna
menu-rename-group = Zmień nazwę tej grupy folderów…
menu-reopen-with-encoding = Otwórz ponownie z kodowaniem
menu-reopen-with-encoding-ellipsis = Otwórz ponownie z kodowaniem…
menu-report-issue = Zgłoś problem…
menu-reveal-in-tree = Pokaż w drzewie plików
menu-right-sidebar = Prawy panel
menu-save-with-encoding = Zapisz z kodowaniem
menu-save-with-encoding-ellipsis = Zapisz z kodowaniem…
menu-search-commands = Szukaj poleceń…
menu-search-dismiss = Usuń z wyników
menu-set-read-only = Ustaw ten plik jako tylko do odczytu
menu-set-read-only-all = Włącz tryb tylko do odczytu
menu-settings = Ustawienia…
menu-shortcut-change = Zmień skrót…
menu-shortcut-remove = Usuń skrót
menu-shortcut-reset = Przywróć domyślny
menu-sidebar = Panel boczny
menu-smart-dashes = Inteligentne myślniki
menu-smart-quotes = Inteligentne cudzysłowy
menu-source-mode = Tryb źródłowy
menu-spell-add-dictionary = Dodaj do słownika
menu-spell-check-group = Sprawdzanie pisowni
menu-spell-no-suggestions = Brak propozycji pisowni
menu-status-bar = Pasek stanu
menu-switch-installed-theme = Przełącz zainstalowany motyw
menu-tab-pin = Przypnij kartę
menu-tab-size = Rozmiar tabulatora
menu-tab-unpin = Odepnij kartę
menu-table = Tabela
menu-table-align = Wyrównanie
menu-table-align-center = Wyrównaj do środka
menu-table-align-left = Wyrównaj do lewej
menu-table-align-right = Wyrównaj do prawej
menu-table-copy-column = Kopiuj kolumnę
menu-table-copy-row = Kopiuj wiersz
menu-table-copy-table = Kopiuj tabelę
menu-table-cut-column = Wytnij kolumnę
menu-table-cut-row = Wytnij wiersz
menu-table-insert-column-left = Wstaw kolumnę przed
menu-table-insert-column-right = Wstaw kolumnę po
menu-table-insert-row-above = Wstaw wiersz powyżej
menu-table-insert-row-below = Wstaw wiersz poniżej
menu-table-move-col-left = Przenieś w lewo
menu-table-move-col-right = Przenieś w prawo
menu-table-move-row-down = Przenieś wiersz w dół
menu-table-move-row-up = Przenieś wiersz w górę
menu-table-reset-widths = Resetuj szerokości kolumn
menu-table-select-table = Zaznacz tabelę
menu-table-sort-asc = Sortuj rosnąco
menu-table-sort-desc = Sortuj malejąco
menu-tabs-and-splits = Karty i podziały
menu-task-list = Lista zadań
menu-terminal-clear = Wyczyść terminal
menu-terminal-close = Zamknij terminal
menu-terminal-copy-command = Kopiuj polecenie
menu-terminal-copy-output = Kopiuj wyjście
menu-terminal-maximize = Maksymalizuj panel
menu-terminal-rerun = Uruchom ponownie
menu-text-replacements = Zastępowanie tekstu
menu-text-width = Szerokość tekstu
menu-theme-group = Motyw
menu-toc = Spis treści
menu-toggle-task = Przełącz stan zadania
menu-transform-text-group = Przekształć tekst
menu-tree-collapse-all = Zwiń wszystkie foldery
menu-tree-copy-as-group = Kopiuj jako
menu-tree-copy-as-html = HTML
menu-tree-copy-as-plain-text = Zwykły tekst
menu-tree-copy-as-rich-text = Tekst sformatowany
menu-tree-copy-note-link = Kopiuj link do notatki
menu-tree-duplicate-note = Duplikuj notatkę
menu-tree-file-ops-group = Plik i ścieżka
menu-tree-locate = Pokaż aktywny plik
menu-tree-merge-notes = Połącz zaznaczone notatki
menu-tree-open-split-down = Otwórz w dolnym panelu
menu-tree-open-split-right = Otwórz po prawej
menu-tree-pin-note = Przypnij
menu-tree-unpin-note = Odepnij
menu-typing-preferences-group = Wpisywanie i interpunkcja
menu-underline = Podkreślenie
menu-upload-image = Prześlij obraz…
menu-view = Widok
menu-width-convert = Konwersja pełnej / połówkowej szerokości
menu-window = Okno
menu-window-bring-all-to-front = Przenieś wszystkie na wierzch
menu-window-minimize = Minimalizuj
menu-window-zoom = Powiększ
menu-yaml-front-matter = Nagłówek YAML
print-failed = Drukowanie nie powiodło się: { $error }
print-preparing = Przygotowywanie pliku PDF do druku…
print-ready = Otwarto plik PDF do druku w przeglądarce systemowej
print-web-unsupported = Drukowanie z podglądu w przeglądarce nie jest obsługiwane
## plugins
catalog-active = Zainstalowano { $version }
catalog-all = Wszystkie
catalog-all-installed = Wszystkie pasujące rozszerzenia są już zainstalowane
catalog-community = Społeczność
catalog-current = Brak dostępnych aktualizacji
catalog-discover = Odkrywaj
catalog-empty = W tej kategorii nie ma jeszcze rozszerzeń
catalog-icons = Ikony
catalog-installed = Zainstalowane
catalog-invalid = Katalog rozszerzeń lub archiwum nie przeszło weryfikacji. Odśwież i spróbuj ponownie.
catalog-language-coverage = Pakiet językowy · przetłumaczono { $translated } z { $total } komunikatów
catalog-languages = Pakiety językowe
catalog-more-icons = Pobierz więcej ikon…
catalog-more-languages = Pobierz więcej pakietów językowych…
catalog-more-themes = Pobierz więcej motywów…
catalog-network = Nie udało się pobrać katalogu ani pakietu z GitHub. Sprawdź połączenie i spróbuj ponownie.
catalog-no-match = Brak pasujących rozszerzeń
catalog-official = Oficjalne
catalog-platform-unavailable = To rozszerzenie nie obsługuje tego systemu.
catalog-refresh = Odśwież
catalog-requires = Wymaga Plinth { $version } lub nowszego
catalog-search = Szukaj rozszerzeń
catalog-source = Katalog od DEEIX-AI w serwisie GitHub. Wyszukiwanie odbywa się lokalnie na tym urządzeniu.
catalog-templates = Szablony pisania
catalog-themes = Motywy
catalog-updates = Aktualizacje
config-json-bad-escape = nieprawidłowa sekwencja ucieczki w ciągu znaków
config-json-bad-number = nieprawidłowa liczba
config-json-expected-colon = oczekiwano dwukropka po kluczu
config-json-expected-comma-brace = oczekiwano przecinka lub zamykającego nawiasu klamrowego
config-json-expected-comma-bracket = oczekiwano przecinka lub zamykającego nawiasu kwadratowego
config-json-expected-key = oczekiwano klucza w cudzysłowie
config-json-expected-value = oczekiwano wartości
config-json-too-deep = zbyt głębokie zagnieżdżenie
config-json-trailing = nieoczekiwana zawartość po końcu dokumentu
config-json-unclosed-comment = komentarz blokowy nie został zamknięty
config-json-unclosed-string = ciąg znaków nie ma zamykającego cudzysłowu
config-plugin-bad-id = { $key } ma wartość { $value }; oczekiwano wyłącznie małych liter, cyfr, "-" oraz "_"
config-plugin-bad-key = { $key } ma wartość { $value }; oczekiwano litery, po której występują litery, cyfry, ".", "-" lub "_"
config-plugin-bad-language = { $key } ma wartość { $value }; oczekiwano identyfikatora języka złożonego z małych liter, cyfr, ".", "-" i "_", który nie kończy się na "."
config-plugin-bad-path = { $key } ma wartość { $value }; oczekiwano ścieżki wewnątrz folderu wtyczki, rozdzielonej znakiem "/", bez pustych segmentów oraz segmentów "." i "..", a także bez nazw i znaków niedozwolonych w systemie Windows
config-plugin-bad-plugin-id = { $key } ma wartość { $value }; oczekiwano małych liter, cyfr, ".", "-" i "_", bez końcowej kropki oraz nazw zarezerwowanych przez system Windows
config-plugin-bad-version = { $key } ma wartość { $value }; oczekiwano wersji semantycznej, np. "1.2.0"
config-plugin-dotted-id = { $key } ma wartość { $value }, ale identyfikatory poleceń i okien dialogowych nie mogą zawierać ".". Zamiast tego użyj "-" lub "_"
config-plugin-duplicate = { $key } zawiera { $value } więcej niż raz
config-plugin-duplicate-key = { $key } występuje więcej niż raz; używany jest tylko ostatni wpis
config-plugin-empty = { $key } nie może być puste
config-plugin-entry = { $field }[{ $index }]: { $reason }
config-plugin-entry-named = { $field }[{ $index }] ({ $name }): { $reason }
config-plugin-expect-array = tablica
config-plugin-expect-object = obiekt
config-plugin-expect-string = ciąg znaków
config-plugin-expect-strings = tablica ciągów znaków
config-plugin-expect-text = niepusty ciąg znaków
config-plugin-in-file = { $file }: { $reason }
config-plugin-key = "{ $key }"
config-plugin-key-taken = { $key } ma wartość { $value }, która jest już używana przez wcześniejsze ustawienie lub pole wejściowe
config-plugin-list-or = { $head } lub { $last }
config-plugin-list-separator = { ", " }
config-plugin-locale-blank = Tłumaczenie klucza { $key } jest puste, więc zamiast niego wyświetlane jest odwołanie
config-plugin-locale-missing-key = Brakujący klucz lokalizacji: { $key }
config-plugin-missing = brak wymaganego pola { $key }
config-plugin-missing-file = { $key } wskazuje na plik { $value }, który nie istnieje w folderze wtyczki
config-plugin-not-one-of = { $key } ma wartość { $value }; oczekiwano jednej z wartości: { $values }
config-plugin-panel-actions = Podaj od 1 do { $limit } identyfikatorów szablonów rozszerzenia
config-plugin-panel-count = Zadeklaruj jeden panel boczny lub pomiń panels
config-plugin-panel-description = Opis panelu w jednym wierszu zwykłego tekstu, do { $limit } znaków
config-plugin-panel-group-count = Grupy panelu · 1–{ $limit }
config-plugin-panel-group-title = Tytuł grupy · Jeden wiersz, 1–{ $limit } znaków
config-plugin-panel-template = { $key } wskazuje niezadeklarowany szablon { $value }
config-plugin-panel-title = Tytuł panelu · Jeden wiersz, 1–{ $limit } znaków
config-plugin-root-not-object = Najwyższy poziom pliku plugin.json musi być obiektem
config-plugin-syntax = Plik plugin.json nie jest prawidłowym dokumentem JSONC w wierszu { $line }, kolumna { $column }: { $reason }
config-plugin-template-count = Szablony · 1–{ $limit }
config-plugin-template-path = Podaj względną ścieżkę do pliku .md lub .markdown w pakiecie
config-plugin-template-title = Tytuł szablonu · Jeden wiersz, 1–{ $limit } znaków
config-plugin-the-entry = wpis
config-plugin-type = { $key } musi mieć typ: { $expected }
config-plugin-unknown-key = nieznany klucz { $key } został zignorowany; oczekiwano jednego z: { $values }
config-plugin-unknown-key-suggest = nieznany klucz { $key } został zignorowany; czy chodziło o "{ $suggestion }"?
format-command-unclosed-double-quote = Niezamknięty podwójny cudzysłów w poleceniu
format-command-unclosed-single-quote = Niezamknięty pojedynczy cudzysłów w poleceniu
plugin-already-installed = Wtyczka { $id } jest już zainstalowana. Wybierz „Aktualizuj” na jej karcie, aby ją zastąpić.
plugin-asset-icons = Motyw ikon
plugin-asset-themes = Motywy kolorystyczne
plugin-backup-source = Kopia lokalna
plugin-change-error = Nie udało się ukończyć operacji na rozszerzeniu
plugin-choose-install = Dodaj rozszerzenie…
plugin-choose-update = Aktualizuj…
plugin-directory-mismatch = Folder wtyczki musi mieć nazwę { $id }.
plugin-install = Zainstaluj
plugin-install-enable-failed = Zainstalowano { $id }, ale nie zapisano aktywacji. Włącz w ustawieniach.
plugin-installed = Zainstalowano { $id }
plugin-installed-disabled = Zainstalowano { $id } i zachowano wyłączenie
plugin-manager = Zarządzaj rozszerzeniami
plugin-no-supported-assets = Ta wtyczka nie zawiera zasobów obsługiwanych przez tę wersję Plinth.
plugin-nothing-supported = { $id } nie zawiera zasobów obsługiwanych przez tę wersję Plinth.
plugin-off-detail = Włącz rozszerzenia, aby otworzyć folder rozszerzeń, instalować lub przeładowywać rozszerzenia.
plugin-panel-asset = Prawy panel boczny
plugin-panel-open = Otwórz { $title }
plugin-processing = Przetwarzanie wtyczki…
plugin-remove = Usuń
plugin-removed = Usunięto { $id } i zachowano lokalną kopię zapasową
plugin-removed-note = Usunięto · Można zainstalować ponownie z lokalnej kopii zapasowej
plugin-resource-mode = Instaluj szablony pisania, motywy, ikony i języki interfejsu. Rozszerzenia dostarczają wyłącznie zasoby i nie mogą uruchamiać programów.
plugin-resources = Nie wymaga lokalnych programów
plugin-restore = Przywróć kopię zapasową…
plugin-review-stale = Rozszerzenie { $id } uległo zmianie podczas przeglądania. Załaduj ponownie i jeszcze raz wybierz pakiet.
plugin-source-folder = Folder
plugin-source-zip = Plik ZIP
plugin-state-read-failed = Nie można odczytać ustawień. Wstrzymano rozszerzenia, plik bez zmian.
plugin-state-save-failed = Ustawienia rozszerzeń uległy zmianie lub nie udało się ich zapisać. Zostały przeładowane. Sprawdź je i spróbuj ponownie.
plugin-template-count = Szablony pisania: { $count }
plugin-template-empty = Pusty szablon { $file }. Dodaj tekst lub właściwości.
plugin-template-stale = Szablon zmieniony lub niedostępny. Wczytaj rozszerzenia i wybierz ponownie.
plugin-template-target-changed = Zmieniono notatkę lub zaznaczenie. Wybierz szablon ponownie w palecie.
plugin-template-unavailable = Użyj jednego zaznaczenia w lokalnej edytowalnej notatce Markdown i zakończ wpisywanie.
plugin-unsupported-resource = Tryb zasobów nie obsługuje pola { $field }.
plugin-update = Aktualizuj
plugin-update-id-mismatch = Wybierz pakiet dla { $expected }. Wybrany pakiet ma identyfikator { $found }.
plugin-updated = Zaktualizowano { $id }
## preview
base-col-hide = Ukryj kolumnę
base-col-move-left = Przesuń kolumnę w lewo
base-col-move-right = Przesuń kolumnę w prawo
base-embed-more = { $count ->
    [one] +{ $count } kolejna notatka
    [few] +{ $count } kolejne notatki
    [many] +{ $count } kolejnych notatek
   *[other] +{ $count } kolejnych notatek
}
base-embed-no-workspace = Brak otwartego obszaru roboczego
base-embed-not-found = Nie znaleziono wskazanego pliku bazy danych
base-embed-open = Otwórz
base-embed-open-workspace = Otwórz obszar roboczy
base-embed-view-missing = Nie znaleziono widoku „{ $view }”
base-empty = Brak pasujących notatek
base-filter = Filtr
base-filter-add = + Dodaj filtr
base-filter-all = Wszystkie
base-filter-any = Dowolne
base-filter-clear = Wyczyść
base-filter-empty = Brak filtrów widoku — dodaj poniżej
base-filter-match = Dopasuj
base-filter-placeholder = Filtruj wiersze…
base-filter-value-placeholder = Wartość…
base-group-by = Grupuj
base-group-empty = (Puste)
base-group-none = Bez grupowania
base-item-count = { $count ->
    [one] { $count } element
    [few] { $count } elementy
    [many] { $count } elementów
   *[other] { $count } elementów
}
base-new-note = + Nowa
base-op-contains = zawiera
base-op-gt = >
base-op-gte = ≥
base-op-in-folder = w folderze
base-op-is = jest
base-op-is-empty = jest puste
base-op-is-not = nie jest
base-op-is-not-empty = nie jest puste
base-op-lt = <
base-op-lte = ≤
base-op-not-contains = nie zawiera
base-parse-error = Nie można przeanalizować pliku bazy danych
base-properties = Właściwości
base-sort-asc = Sortuj rosnąco
base-sort-clear = Resetuj sortowanie
base-sort-desc = Sortuj malejąco
base-summary = Podsumowanie
base-summary-average = Średnia
base-summary-checked = Zaznaczone
base-summary-count = Liczba
base-summary-empty = Puste
base-summary-filled = Wypełnione
base-summary-max = Maks.
base-summary-median = Mediana
base-summary-min = Min.
base-summary-none = Brak
base-summary-range = Rozstęp
base-summary-sum = Suma
base-summary-unchecked = Niezaznaczone
base-summary-unique = Unikatowe
base-untitled = Bez tytułu
base-view-cards = Widok kart
base-view-delete = Usuń widok
base-view-duplicate = Duplikuj widok
base-view-list = Widok listy
base-view-table = Widok tabeli
popover-cancel = Anuluj
popover-link-apply = Zastosuj
popover-link-copied = Skopiowano link
popover-link-remove = Usuń link
popover-link-text = Tekst
popover-link-title = Edytuj link
popover-link-url = URL
popover-math-apply = Zastosuj
popover-math-latex = LaTeX
popover-math-placeholder = Wpisz wyrażenie LaTeX…
popover-math-title = Edytuj wzór
preview-browser-failed = Nie udało się otworzyć przeglądarki: { $error }
preview-browser-open = Otwórz w przeglądarkce
preview-browser-unsaved = Otwarto w przeglądarce. Wyświetlana jest ostatnio zapisana wersja; masz niezapisane zmiany.
preview-callout-plain = Zwykły cytat
preview-code-copied = Skopiowano kod
preview-docx-chart = Wykres
preview-docx-chart-category = Kategoria
preview-docx-chart-series = { $count ->
    [one] { $count } seria: { $names }
    [few] { $count } serie: { $names }
    [many] { $count } serii: { $names }
   *[other] { $count } serii: { $names }
}
preview-docx-chart-titled = Wykres: { $title }
preview-docx-comment = Komentarz ({ $author }):
preview-docx-image-unsupported = Obraz „{ $name }” jest w formacie { $format } i nie można go wyświetlić w podglądzie
preview-docx-invalid = Nieprawidłowy plik docx
preview-docx-too-large = Plik jest za duży
preview-docx-unsupported = Szyfrowane pliki docx i pliki zip64 nie są obsługiwane
preview-epub-chapter-damaged = Nie można odczytać „{ $name }”: plik jest uszkodzony
preview-epub-drm = Nie można wyświetlić podglądu książek chronionych systemem DRM
preview-epub-invalid = Nieprawidłowy plik EPUB
preview-epub-too-large = Plik jest za duży
preview-epub-unsupported = Szyfrowane pliki EPUB i pliki zip64 nie są obsługiwane
preview-html-static = Statyczny podgląd HTML
preview-image-bitmap-header-unknown = Nierozpoznany nagłówek bitmapy
preview-image-bmp-compressed = Skompresowane pliki BMP nie są obsługiwane
preview-image-bmp-depth-unsupported = { $bits }-bitowe pliki BMP nie są obsługiwane
preview-image-decode-failed = Nie można zdekodować obrazu ({ $error })
preview-image-dimensions-too-large = { $width } × { $height }, wymiary są za duże
preview-image-empty = Obraz jest pusty
preview-image-format-unknown = Nierozpoznany format obrazu
preview-image-format-unsupported = Nieobsługiwany format obrazu
preview-image-icon-empty = Ikona nie zawiera żadnych obrazów
preview-image-no-frames = Obraz nie zawiera żadnych klatek
preview-image-not-regular-file = To nie jest zwykły plik
preview-image-palette-incomplete = Paleta jest niekompletna
preview-image-palette-unexpanded = Paleta nie została rozwinięta
preview-image-preview = Podgląd obrazu
preview-image-size-mismatch = Zdekodowany rozmiar nie zgadza się z zadeklarowanym
preview-image-size-unreadable = Nie można odczytać wymiarów obrazu
preview-image-too-large = Obraz jest za duży
preview-image-truncated = Plik jest niekompletny
preview-image-width-invalid = Nieprawidłowa szerokość
preview-json-fit = Dopasuj do okna
preview-json-limit = Ten plik JSON przekracza limity podglądu grafu. Użyj widoku kodu źródłowego.
preview-json-loading = Tworzenie grafu JSON…
preview-json-syntax = Oczekiwano prawidłowego formatu JSON w wierszu { $line }, kolumna { $column }
preview-markdown-cache-folder-invalid = Nieprawidłowy folder pamięci podręcznej
preview-markdown-code-plain = Zwykły tekst
preview-markdown-diagram-collapse = Pokaż mniej
preview-markdown-diagram-expand = Pokaż wszystko
preview-markdown-download-failed = Pobieranie nie powiodło się
preview-markdown-embed-choose = Wybierz pasującą notatkę
preview-markdown-embed-loading = Wyszukiwanie notatki
preview-markdown-embed-missing = Nie znaleziono notatki
preview-markdown-embed-root = Folder główny obszaru roboczego
preview-markdown-heading-not-found = Tego nagłówka nie ma w dokumencie
preview-markdown-image-alt = Obraz
preview-markdown-large-source = Dokument jest zbyt duży lub zbyt złożony, aby wyświetlić podgląd. Włączono tryb źródłowy.
preview-markdown-layout-loading = Obliczanie układu Markdown… { $percent }%
preview-markdown-link-ambiguous = Więcej niż jedna notatka ma taką nazwę. Uwzględnij folder w linku.
preview-markdown-link-file-not-found = Nie znaleziono pliku wskazanego przez link
preview-markdown-link-hint = Kliknij link z klawiszem { $key } lub kliknij tutaj, aby otworzyć
preview-markdown-link-open-failed = Nie udało się otworzyć linku: { $error }
preview-markdown-toc-pin = Przypnij konspekt
preview-markdown-toc-unpin = Odepnij konspekt
preview-markdown-section-badge = H{ $level } · { $count ->
        [one] { $count } blok
        [few] { $count } bloki
        [many] { $count } bloków
       *[other] { $count } bloku
    }
preview-mermaid-error-empty = Kod źródłowy diagramu jest pusty
preview-mermaid-error-limit = Diagram przekracza maksymalny rozmiar podglądu
preview-mermaid-error-syntax = Niepełna składnia lub brak prawidłowych elementów
preview-mermaid-error-unknown = Nierozpoznany typ diagramu: { $kind }
preview-mermaid-error-unsupported = Diagramy typu { $kind } nie są jeszcze obsługiwane
preview-mermaid-stale-notice = Ostatni prawidłowy podgląd. Bieżące zmiany nie są jeszcze widoczne.
preview-mermaid-unsupported = Nie można wyrenderować tego diagramu Mermaid
preview-mode-preview = Podgląd
preview-mode-source = Źródło
preview-mode-split = Podzielony
preview-mode-unsupported = Można wyświetlać podgląd tylko plików SVG, JSON, Markdown, CSV i TSV
preview-office-damaged = Plik jest uszkodzony ({ $part })
preview-pdf-empty = Plik PDF nie zawiera żadnych stron
preview-pdf-encrypted = Nie można wyświetlać podglądu zaszyfrowanych plików PDF
preview-pdf-invalid = Nieprawidłowy plik PDF
preview-pdf-page = Strona { $page } z { $total }
preview-pdf-render-failed = Nie udało się wyrenderować strony
preview-pdf-render-failed-code = Nie udało się wyrenderować strony (błąd { $code })
preview-pdf-unsupported = Podgląd plików PDF nie jest obsługiwany w tym systemie
preview-pdf-zoom = Powiększenie PDF: { $zoom }%
preview-picture-zoom = Powiększenie obrazu: { $zoom }%
preview-slash-bullet = Lista punktowana
preview-slash-callout = Blok uwagi
preview-slash-code = Blok kodu
preview-slash-date = Data
preview-slash-details = Sekcja zwijana
preview-slash-diagram = Diagram
preview-slash-divider = Separator
preview-slash-file = Załącz pliki…
preview-slash-heading-1 = Nagłówek 1
preview-slash-heading-2 = Nagłówek 2
preview-slash-heading-3 = Nagłówek 3
preview-slash-image = Wstaw multimedia…
preview-slash-math = Blok wzoru LaTeX
preview-slash-ordered = Lista numerowana
preview-slash-quote = Cytat blokowy
preview-slash-table = Tabela
preview-slash-task = Lista zadań
preview-slash-template = Szablon
preview-source-copy = Kopiuj źródło
preview-source-hide = Ukryj źródło
preview-source-show = Źródło
preview-svg-entities-too-large = Encje rozwijają się do zbyt dużej ilości treści
preview-svg-missing-animation = animacje
preview-svg-missing-clip-text = tekst w ścieżkach przycinania
preview-svg-missing-filter-effects = niektóre efekty filtrów
preview-svg-missing-foreign-object = osadzone treści internetowe
preview-svg-missing-image-not-found = brakujące obrazy
preview-svg-missing-image-undecodable = obrazy, których nie można zdekodować
preview-svg-missing-images-too-large = zbyt wiele osadzonych obrazów
preview-svg-missing-markers = znaczniki
preview-svg-missing-nested-svg = osadzone obrazy SVG
preview-svg-missing-remote-images = zdalne obrazy
preview-svg-missing-selectors = niektóre selektory CSS
preview-svg-missing-text = tekst
preview-svg-missing-text-path = tekst na ścieżkach
preview-svg-missing-too-many-effects = zbyt wiele przycięć, masek, wzorców i filtrów
preview-svg-nesting-too-deep = Zagnieżdżenie elementów przekracza limit poziomów ({ $max })
preview-svg-not-svg = To nie jest plik SVG
preview-svg-xml-error = Nieprawidłowy format XML ({ $error })
preview-syntax-hidden-off = Tryb podglądu na żywo: pokazywanie składni przy kursorze
preview-syntax-hidden-on = Tryb czystego pisania: składnia Markdown ukryta
preview-table-column-copied = Skopiowano kolumnę
preview-table-column-cut = Wycięto kolumnę
preview-table-copied = Skopiowano tabelę
preview-table-delete = Usuń tabelę
preview-table-delete-column = Usuń kolumnę
preview-table-delete-row = Usuń wiersz tabeli
preview-table-empty = Ten arkusz jest pusty
preview-table-insert-column = Wstaw kolumnę
preview-table-insert-row = Wstaw wiersz
preview-table-invalid = Nieprawidłowy plik xlsx
preview-table-no-sheets = Skoroszyt nie zawiera arkuszy do wyświetlenia
preview-table-row-copied = Skopiowano wiersz
preview-table-row-cut = Wycięto wiersz
preview-table-sheet = Arkusz { $number }
preview-table-too-large = Plik jest za duży
preview-table-truncated = Tabela jest za duża; wyświetlana jest tylko pierwsza część
preview-table-unsupported = Szyfrowane pliki xlsx i pliki zip64 nie są obsługiwane
preview-tool-bold = Pogrubienie
preview-tool-code = Kod w tekście
preview-tool-highlight = Podświetlenie
preview-tool-italic = Kursywa
preview-tool-link = Link
preview-tool-strike = Przekreślenie
## settings
export-asset-occupied = Istniejący element w lokalizacji { $path } uniemożliwia eksport. Wybierz inną nazwę pliku lub inny folder.
export-copied-html = Skopiowano kod źródłowy HTML
export-copied-plain = Skopiowano zwykły tekst
export-copied-rich = Skopiowano sformatowany tekst
export-done = Wyeksportowano „{ $name }”
export-failed = Eksport nie powiódł się: { $error }
export-in-progress = Eksport jest już w toku
export-incomplete-source = Pełny tekst dokumentu jest niedostępny. Zatrzymano eksport lub drukowanie. Żaden plik nie został zmieniony.
export-no-document = Otwórz notatkę przed eksportem
export-pandoc-failed = Eksport przez Pandoc nie powiódł się: { $error }
export-pandoc-missing = Nie znaleziono pliku wykonywalnego Pandoc „{ $path }”. Zainstaluj Pandoc lub ustaw ścieżkę w Ustawienia → Import i eksport.
export-pdf-raster-continue = Kontynuuj eksport
export-pdf-raster-notice = Eksport do PDF jest obecnie rastrowany; tekstu w wyeksportowanym pliku PDF nie można zaznaczyć.
export-pdf-raster-title = Eksportuj jako PDF
export-png-too-tall = Wysokość obrazu PNG przekracza { $limit } pikseli. Zmniejsz skalę eksportu lub wyeksportuj jako PDF.
export-preset-compact = Kompaktowe czytanie
export-preset-default = Domyślny
export-preset-share = Czyste udostępnianie
export-presets-unavailable = Nie udało się zlokalizować katalogu konfiguracji dla ustawień wstępnych eksportu
export-started = Eksportowanie „{ $name }”…
export-web-unsupported = Eksport plików nie jest dostępny w podglądzie internetowym
host-account = Identyfikator konta Cloudflare
host-add = Dodaj hosting obrazów
host-arguments = Argumenty
host-arguments-desc = Wpisz tablicę JSON z symbolem zastępczym pliku jako osobnym elementem. Pozostaw pole puste, aby przekazać tylko ścieżkę do tymczasowej kopii obrazu.
host-auto = Automatycznie przesyłaj wstawione obrazy
host-auto-desc = Przesyłaj nowe obrazy lokalne bez pytania. Oryginały zostaną zachowane, a linki we wklejonym tekście pominięte.
host-automatic = Automatyczny
host-bound = Przed zmianą miejsca docelowego usuń dane uwierzytelniające tego profilu.
host-branch = Gałąź
host-bucket = Zasobnik
host-changed = Profil uległ zmianie. Wybierz ponownie hosting obrazów.
host-collapse = Zwiń
host-command = Polecenie niestandardowe
host-command-error = Nie można uruchomić programu do przesyłania. Sprawdź ścieżkę do pliku i uprawnienia do wykonania.
host-compatible = Inna usługa zgodna z S3
host-config-error = Sprawdź adres, zasobnik, region lub argumenty hostingu obrazów.
host-connection = Konfiguracja hostingu obrazów
host-cos = Tencent Cloud COS
host-credential-error = Sprawdź systemowy magazyn poświadczeń i zapisany tajny klucz. W systemie Linux wymagane jest narzędzie secret-tool.
host-default-branch = Gałąź domyślna
host-disabled = Wył.
host-domain = Publiczny bazowy adres URL
host-domain-desc = Służy do tworzenia linków do obrazów. Upewnij się, że obrazy są publicznie dostępne.
host-domain-required = Wymagane · https://…
host-edit = Edytuj
host-endpoint = Punkt końcowy przesyłania
host-endpoint-desc = Użyj HTTPS i zapisz dane uwierzytelniające oddzielnie.
host-forget = Usuń zapisane dane uwierzytelniające
host-forget-btn = Usuń…
host-forget-confirm = Usuń dane logowania
host-forget-desc = Ten tajny klucz zostanie usunięty z systemowego magazynu poświadczeń. Upewnij się, że masz kopię zapasową.
host-header = Nagłówek uwierzytelniania
host-header-desc = Domyślnie używany jest token Bearer. Możesz też wpisać nazwę nagłówka zaczynającą się od X-, np. X-API-Key.
host-insert-busy = Trwa inne przesyłanie. Nowo wstawione obrazy pozostają na tym urządzeniu.
host-insert-kept = Brak łącza do obrazu, który można przesłać.
host-manifest = Manifest wtyczki
host-manifest-desc = Podaj bezwzględną ścieżkę do zaufanego pliku uploader.json. Podczas zapisywania reguły HTTP zostaną zaimportowane bez uruchamiania kodu wtyczki.
host-manual = Ręczny
host-name = Nazwa profilu
host-oss = Alibaba Cloud OSS
host-part = Pole pliku
host-paste = Zapisz ze schowka…
host-plugin = Wtyczka do przesyłania
host-pointer = Wskaźnik JSON do adresu URL w odpowiedzi
host-prefix = Prefiks obiektu
host-profile = Hosting obrazów
host-profile-desc = Wybierz zapisany profil lub kliknij „Dodaj hosting obrazów”, aby utworzyć nowy.
host-program = Plik wykonywalny
host-program-desc = Podaj bezwzględną ścieżkę do zaufanego programu. Może on uzyskać dostęp do Twoich plików i musi wypisać adres URL HTTPS w ostatnim wierszu.
host-qiniu = Qiniu Kodo
host-region = Region
host-region-desc = Użyj identyfikatora regionu zasobnika.
host-remove = Usuń profil
host-remove-btn = Usuń profil…
host-remove-confirm = Usuń konfigurację
host-remove-desc = Usunięty zostanie tylko ten profil lokalny. Najpierw usuń zapisane dane uwierzytelniające. Przesłane pliki pozostaną bez zmian.
host-repo = Repozytorium GitHub
host-saved = Zapisano
host-secret = Tajny klucz lub token
host-secret-confirm = Zapisz klucz
host-secret-desc = Potwierdź, aby zapisać wartość ze schowka w systemowym magazynie poświadczeń. Następnie wyczyść schowek.
host-transport-error = Nie można połączyć się z hostingiem obrazów. Sprawdź punkt końcowy i połączenie sieciowe.
host-updated = Zaktualizowano ustawienia hostingu obrazów.
import-all = Wszystkie źródła
import-back = Wstecz
import-cancelled = Anulowano import
import-confirm = Rozpocznij import
import-continue = Dalej
import-degraded = Częściowe
import-details = Sprawdź po kolei
import-direct = Otwórz folder źródłowy
import-done = Zaimportowano notatki: { $docs }, zasoby: { $assets }, przepisane linki: { $links }
import-done-warnings = Zaimportowano notatki: { $docs }, zasoby: { $assets } (elementy do sprawdzenia w import-report.md: { $warnings })
import-failed = Import nie powiódł się: { $error }
import-failed-items = Błędy
import-filter = Filtr
import-format = Zmień format
import-in-progress = Import jest już w toku
import-linked-folder = Import zatrzymany. Imported jest dowiązaniem symbolicznym.
import-more = Następna strona
import-offline = Linki internetowe zostaną zachowane. Wybierz folder, aby dołączyć załączniki.
import-open = Otwórz pierwszą notatkę po imporcie
import-options = Szczegóły i opcje
import-prev = Poprzednia strona
import-report = Otwórz raport
import-report-normal = Standardowe
import-reveal = Pokaż w folderze
import-review = Sprawdź import offline
import-scanning = Sprawdzanie offline. Wybierz ponownie Importuj, aby anulować…
import-sibling = Cel już istnieje. Zostanie użyty nowy folder powyżej.
import-skipped = Pominięte
import-stale = Obszar roboczy zmienił się. Powtórz import.
import-started = Importowanie notatek…
import-stop = Zatrzymaj import
import-stop-detail = Przygotowane pliki pozostaną. Bieżący krok może chwilę potrwać.
import-summary = { $kind } · Notatki { $docs } · Załączniki { $assets } · { $bytes } B · Pominięte { $skipped } · Błędy { $failed } · Częściowe { $degraded } · Ostrzeżenie { $warnings } · Nowy folder
import-target = Zmień miejsce
import-unavailable = Nie można zaimportować. Sprawdź format i lokalizację.
import-warnings = Ostrzeżenie
import-web-unsupported = Import zbiorczy nie jest dostępny w podglądzie internetowym
markdown-trace-caret = Kursor
markdown-trace-changed = Zmiana tekstu
markdown-trace-clear = Wyczyszczono składanie
markdown-trace-click = Kliknięcie
markdown-trace-command = Skróty klawiaturowe
markdown-trace-commit = Zatwierdzono wpis
markdown-trace-compose = Składanie
markdown-trace-double = Podwójne kliknięcie
markdown-trace-heading = Szkic nagłówka
markdown-trace-line = Wiele wierszy
markdown-trace-no-change = Tekst i zaznaczenie bez zmian
markdown-trace-parser = Parsowanie
markdown-trace-position = Zmiana zaznaczenia
markdown-trace-recent = Ostatnie działania
markdown-trace-rule = Zaznaczono całą linię
markdown-trace-source = Tekst źródłowy
markdown-trace-span = Zaznaczony tekst
markdown-trace-tail = Pusty wiersz końcowy
markdown-trace-task = Zadanie do potwierdzenia
markdown-trace-triple = Potrójne kliknięcie
markdown-trace-type = Pisanie
markdown-trace-writing = Możliwy separator
performance-active = Aktywny
performance-draw = Rysowanie
performance-frame = Renderowanie P95
performance-gaps = Długie przerwy
performance-idle = Bezczynny
performance-input = Wejście P95
performance-interval = Przerwa P95
performance-last-input = Ostatnie opóźnienie wejścia
performance-last-slow = Ostatnia wolna klatka
performance-layout = Układ
performance-parse = Parsowanie
performance-present = Zatwierdzenie
performance-reuse = Ponowne użycie
performance-scroll = Przewijanie
performance-skipped = Pominięte
performance-slow = Wolne
performance-typing = Pisanie
settings-app-menu-button = Pokaż przycisk menu
settings-app-menu-button-desc = Pokaż przycisk menu ☰ w lewym górnym rogu (po ukryciu nadal otwiera się klawiszem Alt)
settings-appearance-alias = Wygląd
settings-auto-pair-cjk = Automatyczne parowanie znaków CJK
settings-auto-pair-cjk-desc = Automatycznie zamykaj nawiasy, cudzysłowy i znaki tytułów CJK
settings-auto-save = Automatyczne zapisywanie
settings-auto-save-desc = Zapisz do oryginalnego pliku po 15 sekundach bezczynności
settings-auto-space-cjk = Automatyczne odstępy CJK i łacińskie
settings-auto-space-cjk-desc = Dodawaj odstępy między tekstem CJK a słowami łacińskimi lub liczbami
settings-auto-update-links = Aktualizuj linki przy zmianie nazwy
settings-auto-update-links-always = Zawsze
settings-auto-update-links-ask = Pytaj
settings-auto-update-links-desc = Aktualizuj linki wiki i względne linki Markdown podczas zmiany nazwy notatek
settings-auto-update-links-never = Nigdy
settings-badge-beta = Beta
settings-body-font = Czcionka tekstu
settings-body-font-size = Rozmiar czcionki tekstu głównego: { $size } px
settings-body-font-size-limit = Rozmiar czcionki tekstu głównego wynosi już { $size } px i nie można go dalej zmieniać
settings-body-font-weight = Grubość czcionki tekstu głównego
settings-check-now = Sprawdź teraz
settings-check-updates = Automatycznie sprawdzaj aktualizacje
settings-cjk-shortcuts = Skróty znaków pełnej szerokości
settings-cjk-shortcuts-desc = Wpisz ＃, ＞ lub 1、 na początku wiersza, a następnie naciśnij Spację
settings-clear-recent = Wyczyść ostatnią historię
settings-clear-recent-btn = Wyczyść…
settings-clear-recent-desc = Usuń wszystkie ostatnio otwierane foldery i pliki z historii
settings-cli-installed = Zainstalowano
settings-code-font = Czcionka kodu
settings-collapse-tall-blocks = Zwijaj wysokie bloki i multimedia
settings-collapse-tall-blocks-desc = Ograniczaj wysokość bardzo wysokich bloków kodu, obrazów i diagramów do wysokości okna z możliwością rozwinięcia kliknięciem
settings-compact-folders = Kompaktowe foldery
settings-compact-folders-desc = Wyświetlaj łańcuchy pojedynczych podfolderów jako jeden wiersz w drzewie plików
settings-config-backed-up = Nie udało się sparsować pliku konfiguracji; zapisano go jako { $path } i zapisano nowe ustawienia
settings-config-comments-backed-up = Komentarze w pliku konfiguracji nie mogą zostać zachowane podczas zapisywania ustawień; oryginał zapisano jako { $path }
settings-config-write-failed = Nie udało się zapisać pliku konfiguracji: { $error }
settings-confirm-close = Potwierdzaj przed zamknięciem
settings-confirm-close-desc = Pytaj przed zamknięciem okna lub zakończeniem programu
settings-confirm-delete = Potwierdzaj przed usunięciem
settings-confirm-delete-desc = Pytaj przed przeniesieniem plików lub folderów do Kosza. Trwałe usunięcie zawsze wymaga potwierdzenia.
settings-confirm-drag = Potwierdzaj przed przeniesieniem przeciągnięciem
settings-confirm-drag-desc = Pytaj o potwierdzenie przed przeniesieniem plików lub folderów w panelu bocznym
settings-content-width = Szerokość treści
settings-copied = Skopiowano do schowka
settings-copy = Kopiuj
settings-copy-as-markdown = Kopiuj jako Markdown
settings-copy-as-markdown-desc = Zachowaj surową składnię Markdown podczas kopiowania tekstu
settings-copy-diagnostics = Kopiuj diagnostykę
settings-copy-diagnostics-desc = Skopiuj wersję aplikacji, kompilację systemu, motyw i stan aktywnych modułów (bez lokalnych ścieżek)
settings-corner-quotes = Używaj cudzysłowów narożnych (「」)
settings-corner-quotes-desc = Konwertuj chińskie cudzysłowy na 「」 i 『』
settings-dark-theme = Ciemny motyw
settings-default-eol = Koniec wiersza
settings-default-eol-crlf = CRLF (\r\n)
settings-default-eol-desc = Tylko dla nowych plików. Istniejące pliki zachowują swoje znaki końca wiersza
settings-default-eol-lf = LF (\n)
settings-default-ext-markdown = .markdown
settings-default-ext-md = .md
settings-default-ext-txt = .txt
settings-default-file-extension = Domyślne rozszerzenie
settings-default-file-extension-desc = Domyślne rozszerzenie podczas tworzenia nowych notatek lub zapisywania nienazwanych plików
settings-default-file-location = Domyślna lokalizacja plików
settings-default-file-location-choose = Wybierz folder…
settings-default-file-location-desc = Strona startowa otwiera ten folder w panelu bocznym przy uruchomieniu. Okna otwierania i zapisywania również używają tej lokalizacji.
settings-default-file-location-none = Brak
settings-default-file-name = Domyślna nazwa pliku
settings-default-file-name-desc = Sugerowana nazwa pliku przy pierwszym zapisywaniu nienazwanej notatki Markdown
settings-default-file-name-heading = Tytuł dokumentu
settings-default-file-name-untitled = Bez tytułu
settings-default-markdown-app = Domyślna aplikacja
settings-default-markdown-app-desc = Używaj Plinth jako domyślnej aplikacji dla plików .md
settings-default-markdown-app-done = Plinth jest już domyślną aplikacją dla plików .md
settings-default-markdown-app-failed = Nie udało się ustawić domyślnej aplikacji: { $error }
settings-default-markdown-app-missing = Najpierw przenieś Plinth do folderu Aplikacje, aby ustawić go jako domyślny
settings-default-markdown-app-toast = Plinth jest teraz domyślną aplikacją dla plików .md
settings-demo-callout =
    > [!NOTE]
    > Zabierz szkicownik.
settings-demo-clipboard = Spakuj **kliszę**
settings-demo-comment = Spotkanie w południe%%potwierdzić%%.
settings-demo-emoji = Wszystko gotowe :tada:
settings-demo-empty-properties =
    ---
    { "{}" }
    ---
    Notatki terenowe
settings-demo-equation =
    Twierdzenie Pitagorasa
    $$a^2 + b^2 = c^2$$
settings-demo-flow =
    ```mermaid
    flowchart LR
    A[Szkic] --> B[Publikuj]
    ```
settings-demo-footnote =
    Latarnia morska[^1]

    { "[^1]:" } Zbudowana w 1892 roku.
settings-demo-heading-word = Notatki terenowe
settings-demo-hide-syntax = **Spokojny** wieczór
settings-demo-highlight = Zabierz ==parasol==
settings-demo-image-copied = Skopiowano
settings-demo-image-downloaded = Pobrano
settings-demo-image-linked = Oryginalna ścieżka
settings-demo-key-space = Spacja
settings-demo-line-1 = Deszcz przestał padać.
settings-demo-line-2 = Woda kapała z okapu.
settings-demo-line-3 = Otworzyłem okno.
settings-demo-line-4 = Powiew przewrócił stronę.
settings-demo-line-5 = W oddali zadzwonił dzwonek.
settings-demo-line-6 = Przejechał rowerzysta.
settings-demo-line-7 = Zmierzch zapadł nad dachami.
settings-demo-line-8 = W sklepie na rogu zapaliło się światło.
settings-demo-line-break =
    Morska bryza.
    Latarnia morska świeci.
settings-demo-line-num-1 = ## Notatki projektowe
settings-demo-line-num-2 = **Czytelna** hierarchia
settings-demo-line-num-3 = > Najedź na margines
settings-demo-line-num-4 = - Wyśrodkowana kolumna tekstu
settings-demo-line-num-5 = - Wybrane, wszystkie lub brak
settings-demo-link = Lista wyjazdowa
settings-demo-long-flow =
    ```mermaid
    flowchart TD
    A[Szkic] --> B[Przegląd]
    B --> C[Formatowanie]
    C --> D[Publikuj]
    ```
settings-demo-page =
    Deszcz przestał padać. W uliczce zadzwonił dzwonek rowerowy.

    Otworzyłem okno.
settings-demo-properties =
    ---
    Miasto: Kioto
    ---
    Notatki terenowe
settings-demo-rename = Wiosna
settings-demo-rename-to = Wiosenna wycieczka
settings-demo-selection = Pokój wypełniło **światło księżyca**.
settings-demo-shore = Notatki znad morza
settings-demo-shore-line = Wyruszyliśmy o świcie.
settings-demo-task-first = Posegreguj zdjęcia
settings-demo-task-second = Wyślij pocztówkę
settings-demo-tides = Pływy
settings-demo-tides-line = Wyłoniły się skały.
settings-demo-toc =
    { "[TOC]" }
    # Notatki znad morza
    ## Pływy
    ## Latarnia morska
settings-demo-tower = Latarnia morska
settings-demo-tower-line = Światło o zmierzchu.
settings-demo-train =
    | Pociąg | Z | Do | Odjazd | Przyjazd | Miejsce |
    | --- | --- | --- | --- | --- | --- |
    | IC 23 | Berlin | Hamburg | 08:00 | 09:48 | 06A |
    | IC 42 | Lipsk | Drezno | 09:15 | 10:28 | 12F |
settings-demo-tree-child = Kioto
settings-demo-tree-map = Mapa
settings-demo-tree-note = Plan podróży
settings-demo-tree-root = Podróże
settings-demo-update = Aktualizuj
settings-demo-update-links = Zaktualizować linki?
settings-demo-wiki = Zobacz [[Lista do spakowania]]
settings-developer-mode = Tryb deweloperski
settings-developer-mode-desc = Pokaż panel wydajności w prawym górnym rogu edytora z FPS, czasem renderowania i opóźnieniem wejścia
settings-diagnostics-copied = Skopiowano podsumowanie diagnostyczne do schowka
settings-diff-inline = Jednokolumnowy widok różnic
settings-diff-inline-desc = Układaj starą i nową treść jedna pod drugą; gdy wyłączone, pokazuj je obok siebie
settings-discarded-drafts-folder = Odzyskaj szkice
settings-discarded-drafts-folder-btn = Zobacz szkice…
settings-discarded-drafts-folder-desc = Niepuste szkice zamknięte opcją „Nie zapisuj” są przechowywane przez 30 dni
settings-documentation = Dokumentacja
settings-documentation-open = Przeczytaj przewodnik
settings-drop-file-action = Upuszczanie plików w treści
settings-drop-file-action-ask = Zawsze pytaj
settings-drop-file-action-desc = Przytrzymaj Alt lub Shift, aby wstawić link podczas upuszczania pliku niebędącego obrazem
settings-drop-file-action-desc-macos = Przytrzymaj ⌥ lub ⇧, aby wstawić link podczas upuszczania pliku niebędącego obrazem
settings-drop-file-action-insert-link = Wstaw link względny
settings-drop-file-action-open = Otwórz plik
settings-drop-folder = Upuszczone foldery
settings-drop-folder-add = Dodaj do okna
settings-drop-folder-ask = Zawsze pytaj
settings-drop-folder-desc = Sposób obsługi zewnętrznych folderów upuszczonych z systemu
settings-drop-folder-open = Nie dodawaj
settings-editor-font = Czcionka źródła
settings-editor-size = Rozmiar czcionki źródła
settings-editor-surface = Obszar główny
settings-enable-terminal-module = Włącz wbudowany terminal
settings-experimental-extensions = Włącz rozszerzenia
settings-export-after-action = Po eksporcie
settings-export-after-action-desc = Domyślna akcja po zakończeniu eksportu
settings-export-after-none = Powiadom
settings-export-after-open = Otwórz
settings-export-after-reveal = Pokaż w folderze
settings-export-front-matter-keep = Zachowaj
settings-export-front-matter-strip = Usuń
settings-export-html-inline-assets = Osadź zasoby w HTML
settings-export-html-inline-assets-desc = Dołącz style i lokalne obrazy do samodzielnego pliku HTML
settings-export-html-outline = Spis treści HTML
settings-export-html-outline-desc = Dodaj panel boczny z odnośnikami do nagłówków w wyeksportowanym pliku HTML
settings-export-image-scale = Skala PNG
settings-export-image-scale-1x = 1x
settings-export-image-scale-2x = 2x
settings-export-image-scale-3x = 3x
settings-export-image-scale-desc = Mnożnik rozdzielczości przy eksporcie długich obrazów PNG (1x / 2x / 3x)
settings-export-markdown-front-matter = Metadane YAML przy eksporcie
settings-export-markdown-front-matter-desc = Zachowaj lub usuń właściwości YAML podczas eksportu standardowego Markdown
settings-export-markdown-wikilinks = Konwertuj [[WikiLinki]] przy eksporcie
settings-export-markdown-wikilinks-desc = Przekształć [[WikiLinki]] w standardowe linki względne podczas eksportu
settings-export-pandoc-path = Ścieżka do Pandoc
settings-export-pandoc-path-desc = Ścieżka do Pandoc dla eksportu DOCX, EPUB i LaTeX (puste = automatyczne wykrywanie)
settings-export-pandoc-placeholder = pandoc (PATH)
settings-export-pdf-a4 = A4
settings-export-pdf-a5 = A5
settings-export-pdf-header-footer = Nagłówki i numery stron PDF
settings-export-pdf-header-footer-desc = Dodawaj nagłówki i numery stron w eksportowanych plikach PDF
settings-export-pdf-letter = Letter
settings-export-pdf-outline = Zakładki konspektu PDF
settings-export-pdf-outline-desc = Dołącz klikalne zakładki nagłówków w eksportowanych plikach PDF
settings-export-pdf-page-size = Rozmiar strony PDF
settings-export-pdf-page-size-desc = Domyślny rozmiar papieru dla eksportu PDF i drukowania (eksportowane pliki PDF są rastrowane; tekstu nie można zaznaczyć)
settings-export-preset = Preset eksportu
settings-export-preset-desc = Przełączaj między zapisanymi profilami eksportu PDF, HTML i Markdown
settings-export-presets-file = Plik presetów eksportu
settings-export-presets-file-btn = Edytuj presety…
settings-export-presets-file-desc = Edytuj export-presets.json, aby dostosować presety i wartości domyślne
settings-export-presets-manager = Menedżer presetów eksportu
settings-export-presets-manager-btn = Zarządzaj…
settings-export-presets-manager-desc = Twórz, duplikuj i edytuj profile presetów eksportu wielokrotnego użytku
settings-export-subpage-applied = Aktywny preset eksportu zmieniono na „{ $name }”
settings-export-subpage-apply = Użyj jako aktywnego presetu
settings-export-subpage-apply-btn = Ustaw jako aktywny
settings-export-subpage-apply-desc = Zmień domyślne ustawienia eksportu na ten profil presetu
settings-export-subpage-copy-suffix = Kopia
settings-export-subpage-delete = Usuń własny preset
settings-export-subpage-delete-btn = Usuń
settings-export-subpage-deleted = Usunięto własny preset
settings-export-subpage-duplicate = Duplikuj preset
settings-export-subpage-duplicate-btn = Duplikuj
settings-export-subpage-duplicated = Zduplikowano preset
settings-export-subpage-name = Nazwa presetu
settings-export-subpage-name-placeholder = Własny preset
settings-export-subpage-preset = Preset do edycji
settings-extensions-alias = Wtyczki
settings-extensions-directory = Folder rozszerzeń
settings-extensions-directory-desc = Otwórz lokalny folder rozszerzeń
settings-extensions-empty-title = Brak zainstalowanych rozszerzeń
settings-extensions-enable = Włącz rozszerzenia
settings-extensions-open-dir = Otwórz folder
settings-extensions-reload = Przeładuj
settings-extensions-reload-desc = Przeskanuj ponownie folder rozszerzeń i odśwież załadowane pakiety
settings-extensions-unsupported-os = Nieobsługiwane w tym systemie operacyjnym
settings-external-file-open = Domyślny tryb otwierania
settings-external-file-open-desc = Okna pojedynczych plików otwierają się z zamkniętym paskiem bocznym. Przeglądaj folder nadrzędny bez dodawania go do obszarów roboczych.
settings-external-file-open-new-tab = Bieżące okno
settings-external-file-open-new-window = Nowe okno
settings-external-file-open-standalone = Pojedynczy plik
settings-file-icons = Motyw ikon
settings-file-icons-plinth = Plinth
settings-file-icons-system = Systemowe
settings-files-custom-formats = Własne rozszerzenia plików
settings-files-custom-formats-desc = Rozszerzenia ukrywane w trybie listy blokowanych lub dopuszczane w trybie listy dozwolonych (np. excalidraw, csv)
settings-files-custom-formats-placeholder = np. excalidraw, csv, log
settings-files-exclude = Wzorce wykluczeń
settings-files-exclude-desc = Rozdzielone przecinkami wzorce glob ukrywane w drzewie plików i wyszukiwaniu
settings-files-exclude-paused = Wzorce są zapisane, ale nieaktywne, gdy wybrano „Wszystkie”
settings-files-exclude-placeholder = np. node_modules, *.tmp
settings-files-filter-mode = Tryb filtrowania formatów
settings-files-filter-mode-blacklist = Lista blokowanych
settings-files-filter-mode-desc = Lista blokowanych ukrywa wyłączone kategorie i własne rozszerzenia. Lista dozwolonych pokazuje tylko włączone elementy.
settings-files-filter-mode-whitelist = Lista dozwolonych
settings-files-respect-gitignore = Uwzględniaj .gitignore
settings-files-respect-gitignore-desc = Ukryj pliki i foldery pomijane przez reguły .gitignore i .ignore
settings-files-show-attachments = Pokaż załączniki i dokumenty
settings-files-show-attachments-desc = Uwzględnij obrazy, dźwięk, filmy, pliki PDF, dokumenty Office, arkusze kalkulacyjne i archiwa
settings-files-show-code = Pokaż kod źródłowy
settings-files-show-code-desc = Uwzględnij rozpoznane pliki kodu źródłowego
settings-files-show-config = Pokaż pliki konfiguracyjne
settings-files-show-config-desc = Uwzględnij pliki konfiguracyjne, takie jak .json, .toml, .yaml, .xml, .ini, .env
settings-files-show-hidden-desc = Pokaż ukryte elementy, takie jak .env. Wybierz „Wszystkie”, aby wyświetlać również foldery systemowe, np. .git
settings-files-show-notes = Pokaż notatki
settings-files-show-notes-desc = Uwzględnij notatki w formatach takich jak .md, .markdown, .txt, .org, .rst
settings-files-visibility = Widoczne pliki
settings-files-visibility-all = Wszystkie
settings-files-visibility-custom = Własne
settings-files-visibility-desc = Zarówno „Obsługiwane”, jak i „Własne” stosują filtry formatów, reguły .gitignore i wzorce wykluczeń
settings-files-visibility-supported = Obsługiwane
settings-finder-service = Usługi Finder
settings-finder-service-btn = Ustawienia systemowe…
settings-finder-service-desc = Zarządzaj pozycją „Otwórz w Plinth” w menu Usługi w Finderze
settings-first-line-indent = Wcięcie pierwszego wiersza akapitu
settings-first-line-indent-four = 4 znaki
settings-first-line-indent-off = Wyłączone
settings-first-line-indent-two = 2 znaki
settings-follow-theme = Automatycznie (zgodnie z motywem)
settings-font-browse = Przeglądaj czcionki online
settings-font-catalog-empty = Brak pasujących zainstalowanych czcionek
settings-font-chain-full = Maksymalnie { $max ->
        [one] { $max } czcionka
        [few] { $max } czcionki
        [many] { $max } czcionek
       *[other] { $max } czcionki
    }
settings-font-chain-order = Kolejność czcionek · Przeciągnij, aby zmienić kolejność. Pierwsza czcionka ma priorytet
settings-font-default = Domyślna systemowa
settings-font-delete = Usuń
settings-font-delete-failed = Nie udało się usunąć czcionki. Sprawdź uprawnienia do pliku.
settings-font-download = Pobierz
settings-font-download-empty = Nie dodano jeszcze żadnych czcionek. Zaimportuj plik TTF, OTF lub ZIP.
settings-font-downloaded = Pobrano
settings-font-downloaded-summary = Pobrane i zaimportowane czcionki pozostają w Plinth. Oryginały nie są zmieniane.
settings-font-existing = Wszystkie te czcionki są już dostępne.
settings-font-failure-archive = Rozpakowanie nie powiodło się. Sprawdź, czy dostępne jest narzędzie bsdtar, unzip lub 7z.
settings-font-failure-disk = Sprawdź wolne miejsce na dysku i uprawnienia.
settings-font-failure-format = Nieobsługiwany format czcionki
settings-font-failure-integrity = Weryfikacja pliku nie powiodła się. Nic nie zostało zainstalowane.
settings-font-failure-network = Pobieranie nie powiodło się. Sprawdź połączenie lub serwer proxy.
settings-font-file-not-found = Nie znaleziono pliku czcionki „{ $name }”
settings-font-filter-all = Wyczyść filtry
settings-font-filter-any = Dowolne
settings-font-filter-book = Książkowe
settings-font-filter-code = Kod
settings-font-filter-complete = Pełna próbka
settings-font-filter-cyrillic = Cyrylica
settings-font-filter-geo = Geometryczne
settings-font-filter-greek = Greka
settings-font-filter-hand = Odręczne
settings-font-filter-heading = Nagłówki
settings-font-filter-ja = Japoński
settings-font-filter-ko = Koreański
settings-font-filter-language = Język
settings-font-filter-latin = Łaciński
settings-font-filter-legible = Czytelne
settings-font-filter-monospace = Monospace
settings-font-filter-other = Niesystemowe
settings-font-filter-pixel = Pikselowe
settings-font-filter-proportional = Proporcjonalne
settings-font-filter-reading = Treść
settings-font-filter-recommended = Polecane
settings-font-filter-round = Zaokrąglone
settings-font-filter-sans = Bezszeryfowe
settings-font-filter-sc = Chiński (uproszcz.)
settings-font-filter-serif = Szeryfowe
settings-font-filter-shape = Krój
settings-font-filter-source = Źródło
settings-font-filter-style = Styl
settings-font-filter-system = Systemowe
settings-font-filter-tc = Chiński (trad.)
settings-font-filter-terminal = Terminal
settings-font-filter-ui = Interfejs
settings-font-filter-usage = Zastosowanie
settings-font-filter-width = Szerokość
settings-font-filters = Filtry
settings-font-follow-theme = Automatycznie (zgodnie z motywem)
settings-font-group-other = Inne
settings-font-here = Zainstalowane
settings-font-import = Importuj…
settings-font-import-error = Wybierz prawidłowy plik TTF, OTF lub niezaszyfrowane archiwum ZIP zawierające czcionki.
settings-font-imported = Zaimportowano
settings-font-imported-count = { $count ->
    [one] Zaimportowano { $count } nową rodzinę. Kliknij czcionkę, aby jej użyć.
    [few] Zaimportowano { $count } nowe rodziny. Kliknij czcionkę, aby jej użyć.
    [many] Zaimportowano { $count } nowych rodzin. Kliknij czcionkę, aby jej użyć.
   *[other] Zaimportowano { $count } nowej rodziny. Kliknij czcionkę, aby jej użyć.
}
settings-font-importing = Importowanie…
settings-font-library = Biblioteka
settings-font-local = Lokalne
settings-font-mine = Moje czcionki
settings-font-missing = { $count ->
    [one] Brakuje { $count } znaku
    [few] Brakuje { $count } znaków
    [many] Brakuje { $count } znaków
   *[other] Brakuje { $count } znaku
}
settings-font-more = Więcej
settings-font-not-installed = Czcionka „{ $name }” nie jest zainstalowana
settings-font-online = Online
settings-font-online-empty = Brak pasujących czcionek online
settings-font-online-hint = Podano rozmiar pobierania. Zachowywane są kroje zwykłe i licencje.
settings-font-online-search = Szukaj czcionek online
settings-font-online-summary = Po pobraniu wybierz „Dodaj”. Swoimi kopiami zarządzasz w sekcji „Moje czcionki”.
settings-font-picker-less = Pokaż mniej
settings-font-picker-more = Pokaż więcej (+{ $count })
settings-font-preparing = Weryfikowanie
settings-font-protected = Zanim usuniesz czcionkę, usuń ją z ustawień lub motywu.
settings-font-refreshed = Ponownie przeskanowano zainstalowane czcionki
settings-font-reset = Przywróć domyślne
settings-font-reset-filters = Resetuj
settings-font-results = { $count ->
    [one] { $count } czcionka
    [few] { $count } czcionki
    [many] { $count } czcionek
   *[other] { $count } czcionki
}
settings-font-retry = Ponów
settings-font-sample-default = Plinth. Miejsce na Twoje myśli.
settings-font-sample-hint = Szare znaki są wyświetlane przy użyciu czcionek zastępczych
settings-font-sample-label = Próbka
settings-font-search-placeholder = Szukaj czcionek lub wpisz ścieżkę
settings-font-see-results = { $count ->
    [one] Pokaż { $count } czcionkę
    [few] Pokaż { $count } czcionki
    [many] Pokaż { $count } czcionek
   *[other] Pokaż { $count } czcionki
}
settings-font-size = Rozmiar czcionki kodu źródłowego: { $size } px
settings-font-size-limit = Rozmiar czcionki kodu źródłowego wynosi już { $size } px i nie można go dalej zmieniać
settings-font-tag-mono = Monospace
settings-font-tag-serif = Szeryfowa
settings-font-tags-error = Nie udało się zapisać tagów czcionki. Sprawdź folder i plik biblioteki czcionek.
settings-font-tags-hint = Kliknij czcionkę prawym przyciskiem myszy, aby edytować jej tagi
settings-font-tags-reset = Przywróć automatyczne tagi
settings-font-unsupported = Format glifów czcionki „{ $name }” nie jest obsługiwany
settings-font-unuse = Usuń
settings-font-use = Dodaj
settings-heading-font = Czcionka nagłówków
settings-heading-shortcuts-typora = Skróty do zmiany poziomu nagłówka
settings-heading-shortcuts-typora-desc = Używaj Ctrl+1–6 do ustawiania poziomów nagłówków również w trybie źródłowym
settings-heading-shortcuts-typora-desc-macos = Używaj ⌘1–⌘6 do ustawiania poziomów nagłówków również w trybie źródłowym
settings-hide-markdown-ext = Ukryj rozszerzenia .md
settings-hide-markdown-ext-desc = Ukryj rozszerzenia .md i .markdown na pasku bocznym
settings-hot-exit = Zachowaj zmiany przy zamykaniu
settings-hot-exit-desc = Przywróć szkice przy uruchomieniu bez nadpisywania oryginałów
settings-image-escape-url = Koduj adresy URL obrazów
settings-image-escape-url-desc = Koduj spacje i nawiasy w linkach do plików.
settings-image-folder = Folder
settings-image-folder-desc = Użyj { "${filename}" } dla nazwy notatki, np. assets/{ "${filename}" }
settings-image-insert-action = Obrazy lokalne
settings-image-insert-action-desc = Obrazy zewnętrzne pochodzą spoza obszaru roboczego.
settings-image-insert-always = Zawsze
settings-image-insert-external = Zewnętrzne
settings-image-insert-keep = Zachowaj ścieżkę
settings-image-localize-remote = Pobieraj obrazy przy wklejaniu
settings-image-localize-remote-desc = Zapisuj obrazy z sieci lokalnie i wstawiaj lokalne linki.
settings-image-name = Nazewnictwo obrazów
settings-image-name-desc = Użyj { "${filename}" } i { "${date}" } dla wklejonych i pobranych obrazów. Pomiń rozszerzenie.
settings-image-path-absolute = Bezwzględna
settings-image-path-dot-slash = Prefiks ./
settings-image-path-relative = Względna
settings-image-path-style = Format ścieżki obrazu
settings-image-path-style-desc = Dotyczy nowych linków.
settings-image-upload = Włącz przesyłanie obrazów
settings-image-upload-desc = Przesyłanie można autoryzować tylko w ustawieniach użytkownika. Domyślnie każde przesyłanie wymaga potwierdzenia.
settings-image-upload-keep-local = Zachowaj kopię lokalną
settings-image-upload-keep-local-desc = Zachowaj nowe kopie po automatycznym przesłaniu. Oryginały, obrazy, których nie udało się przesłać, i kopie poza obszarem roboczym są zawsze zachowywane.
settings-image-upload-port = Port lokalny
settings-image-upload-port-desc = Połączenie jest nawiązywane tylko z adresem 127.0.0.1. Ustaw taki sam port HTTP jak w aplikacji do przesyłania.
settings-image-upload-test = Przetestuj przesyłanie
settings-image-upload-test-btn = Przetestuj…
settings-image-upload-test-desc = Wyślij przykładowy obraz, aby sprawdzić, czy serwer zwraca link.
settings-image-uploads = Przesyłanie obrazów
settings-import-localize-images = Pobieraj obrazy zdalne podczas importu
settings-import-localize-images-desc = Zapisuj podlinkowane obrazy z sieci w załącznikach obszaru roboczego podczas importu
settings-import-open-after = Otwórz folder po imporcie
settings-import-open-after-desc = Automatycznie otwórz folder docelowy po zakończeniu importu
settings-insert-final-newline = Dodaj końcowy znak nowego wiersza
settings-insert-final-newline-desc = Dodaj brakujący znak nowej linii na końcu pliku podczas zapisu
settings-install-cli = Zainstaluj
settings-install-theme = Importuj motyw…
settings-is-default = Domyślny
settings-key-search = Szukaj skrótów
settings-keys-cancel = Anuluj
settings-keys-conflict = Skrót { $key } jest już używany przez: { $names }. Czy chcesz go zastąpić?
settings-keys-no-command = Żadne polecenie nie używa tego skrótu
settings-keys-no-match = Brak pasujących poleceń
settings-keys-press = Naciśnij skrót…
settings-keys-recording = Naciśnij skrót, aby znaleźć przypisane polecenie
settings-keys-replace = Zastąp
settings-keys-reset = Przywróć domyślne
settings-keys-reset-all = Przywróć wszystkie domyślne
settings-keys-save = Zapisz
settings-keys-search = Szukaj skrótów
settings-keys-takes-typing = Klawisz { $key } bez modyfikatora zastąpi wpisywanie tekstu w edytorze i polach tekstowych
settings-keys-unset = Nie ustawiono
settings-language = Język wyświetlania
settings-language-auto = Zgodnie z systemem
settings-layout-preset = Gotowy układ
settings-layout-preset-desc = Przełączaj między układami Minimalny, Dokument i Obszar roboczy
settings-layout-preset-document = Dokument
settings-layout-preset-minimal = Minimalny
settings-layout-preset-workbench = Obszar roboczy
settings-letter-spacing = Odstępy między literami
settings-light-theme = Jasny motyw
settings-line-height = Interlinia
settings-line-numbers = Numery wierszy
settings-line-numbers-all = Wszystkie
settings-line-numbers-desc = W źródle Markdown domyślnie widać tylko niektóre numery wierszy. Najedź na margines, aby zobaczyć wszystkie. W widokach kodu i różnic zawsze widać wszystkie numery.
settings-line-numbers-off = Wyłączone
settings-line-numbers-sparse = Co kilka wierszy
settings-link-click = Klikanie linków
settings-link-click-desc = Kliknij, aby edytować lub otworzyć link. Przytrzymaj Ctrl, aby odwrócić działanie
settings-link-click-desc-macos = Kliknij, aby edytować lub otworzyć link. Przytrzymaj ⌘, aby odwrócić działanie
settings-link-click-edit = Edytuj
settings-link-click-open = Otwórz
settings-link-open-failed = Nie udało się otworzyć linku: { $error }
settings-logs-dir-unavailable = Lokalny folder dzienników jest niedostępny w tym środowisku
settings-markdown-auto-pair = Automatyczne parowanie składni Markdown
settings-markdown-auto-pair-desc = Automatycznie zamykaj *, _, `, ~ i $ podczas pisania
settings-markdown-bullet-asterisk = * Gwiazdka
settings-markdown-bullet-dash = - Myślnik
settings-markdown-bullet-marker = Znak listy nieuporządkowanej
settings-markdown-bullet-marker-desc = Domyślny prefiks używany przy tworzeniu list nieuporządkowanych
settings-markdown-bullet-plus = + Plus
settings-markdown-code-line-numbers = Numery wierszy w kodzie
settings-markdown-code-line-numbers-desc = Pokazuj numery wierszy i linię podziału w blokach kodu
settings-markdown-code-word-wrap = Zawijanie wierszy w kodzie
settings-markdown-code-word-wrap-desc = Zawijaj długie wiersze w blokach kodu zamiast przewijać je w poziomie
settings-markdown-collapsible-headings = Zwijane nagłówki Markdown
settings-markdown-collapsible-headings-desc = Pokaż przyciski zwijania obok nagłówków Markdown (H1–H6). Można zwijać zagnieżdżone sekcje, a ich stan jest zapamiętywany osobno dla każdego dokumentu.
settings-markdown-default-view = Domyślny widok pisania
settings-markdown-default-view-desc = { $platform ->
        [macos] Początkowy widok notatek Markdown. Zmień bieżący widok skrótem ⌘/.
       *[other] Początkowy widok notatek Markdown. Zmień bieżący widok skrótem Ctrl+/.
    }
settings-markdown-default-view-rich = Podgląd na żywo
settings-markdown-default-view-source = Źródło
settings-markdown-diagram-collapse-tall = Zwijaj wysokie diagramy
settings-markdown-diagram-collapse-tall-desc = Domyślnie zwijaj wysokie diagramy Mermaid; kliknij, aby rozwinąć
settings-markdown-drag-heading-section = Przeciągaj całe sekcje za nagłówek
settings-markdown-drag-heading-section-desc = Przeciągnięcie uchwytu nagłówka Markdown przenosi też treść i podsekcje. Przytrzymaj Option / Alt, aby tymczasowo odwrócić to działanie.
settings-markdown-ext-autolink = Automatyczne linkowanie adresów URL i e-mail
settings-markdown-ext-autolink-desc = Zamieniaj zwykłe adresy internetowe i e-mail w klikalne linki
settings-markdown-ext-callouts = Bloki uwag (> [!NOTE])
settings-markdown-ext-callouts-desc = Renderuj cytaty [!NOTE] i [!WARNING] jako wyróżnione bloki uwag
settings-markdown-ext-comments = Ukryte komentarze (%%komentarz%%)
settings-markdown-ext-comments-desc = Ukrywaj komentarze Obsidian %%...%% podczas renderowania notatek
settings-markdown-ext-emoji = Kody emoji (:tada:)
settings-markdown-ext-emoji-desc = Zamieniaj kody :emoji: na emoji Unicode
settings-markdown-ext-footnotes = Przypisy dolne ([^id])
settings-markdown-ext-footnotes-desc = Włącz odnośniki przypisów w tekście i ich definicje na dole dokumentu
settings-markdown-ext-highlight = Wyróżnienie (==tekst==)
settings-markdown-ext-highlight-desc = Wyróżniaj tekst otoczony podwójnym znakiem równości
settings-markdown-ext-super-sub = Indeks górny i dolny (^górny^ / ~dolny~)
settings-markdown-ext-super-sub-desc = Obsługuj składnię ^indeks górny^ i ~indeks dolny~
settings-markdown-ext-toc = Spis treści ([TOC])
settings-markdown-ext-toc-desc = Rozwijaj samodzielne znaczniki [TOC] do klikalnego konspektu nagłówków
settings-markdown-ext-wiki-links = Linki wiki ([[Notatka]])
settings-markdown-ext-wiki-links-desc = Obsługuj [[linki wiki]] i ![[osadzenia]] w całym obszarze roboczym
settings-markdown-focus = Tryb skupienia
settings-markdown-focus-desc = Przyciemniaj tekst poza aktywnym zdaniem lub akapitem
settings-markdown-focus-off = Wyłączony
settings-markdown-focus-paragraph = Akapit
settings-markdown-focus-sentence = Zdanie
settings-markdown-font-size = Rozmiar czcionki tekstu
settings-markdown-front-matter-hidden = Ukryte
settings-markdown-front-matter-properties = Właściwości
settings-markdown-front-matter-source = Źródło YAML
settings-markdown-front-matter-view = Wyświetlanie nagłówka YAML
settings-markdown-front-matter-view-desc = Sposób renderowania metadanych YAML na górze notatki
settings-markdown-hide-empty-front-matter = Ukrywaj puste właściwości
settings-markdown-hide-empty-front-matter-desc = Ukrywaj górny panel, gdy nagłówek YAML nie zawiera żadnych pól
settings-markdown-hide-syntax = Ukrywaj składnię Markdown
settings-markdown-hide-syntax-desc = Ukrywaj surowe znaki składni (*, #, adresy URL linków) podczas pisania w trybie sformatowanym; edytuj linki i wzory w oknach podręcznych
settings-markdown-indent-four = 4 spacje
settings-markdown-indent-size = Spacje na wcięcie
settings-markdown-indent-size-desc = Wcięcia w listach Markdown, blokach kodu i źródle
settings-markdown-indent-two = 2 spacje
settings-markdown-input-trace = Dziennik działań Markdown
settings-markdown-input-trace-desc = Pokazuje w prawym dolnym rogu cztery ostatnie działania i wyniki bez tekstu i schowka. Czyści się po zmianie dokumentu.
settings-markdown-line-numbers = Numery wierszy Markdown
settings-markdown-math-align = Wyrównanie wzorów
settings-markdown-math-align-center = Do środka
settings-markdown-math-align-desc = Poziome wyrównanie samodzielnych bloków wzorów matematycznych
settings-markdown-math-align-left = Do lewej
settings-markdown-math-enabled = Wzory matematyczne
settings-markdown-math-enabled-desc = Renderuj wzory LaTeX w tekście oraz bloki matematyczne $$...$$
settings-markdown-math-latex-delimiters = Ograniczniki LaTeX (\(..\) / \[..\])
settings-markdown-math-latex-delimiters-desc = Rozpoznawaj również wzory w tekście \(...\) oraz bloki \[...\]
settings-markdown-math-single-dollar = Wzory z pojedynczym $ ($x$)
settings-markdown-math-single-dollar-desc = Interpretuj pojedyncze znaki $ jako wzory w tekście (wyłącz, aby uniknąć kolizji z cenami)
settings-markdown-mermaid-enabled = Diagramy Mermaid
settings-markdown-mermaid-enabled-desc = Wyświetlaj podgląd bloków kodu Mermaid jako schematy blokowe, diagramy sekwencji, diagramy kontekstu C4 i inne
settings-markdown-outline = Konspekt strony
settings-markdown-outline-desc = Pokaż znaczniki nagłówków na lewym marginesie. Najedź na nie, aby rozwinąć konspekt, kliknij, aby przejść do nagłówka, lub przypnij konspekt obok strony.
settings-markdown-preserve-line-breaks = Zachowuj podziały wierszy
settings-markdown-preserve-line-breaks-desc = Wyświetlaj pojedyncze znaki nowego wiersza jako podziały wiersza; po wyłączeniu łącz je zgodnie z CommonMark
settings-markdown-shortcuts = Skróty w trybie źródłowym
settings-markdown-shortcuts-desc = Włącz skróty dla nagłówków, list i linków w trybie źródłowym Markdown
settings-markdown-smart-dashes = Inteligentne myślniki
settings-markdown-smart-dashes-desc = Automatycznie zamieniaj -- i --- na półpauzę (–) i pauzę (—)
settings-markdown-smart-quotes = Inteligentne cudzysłowy
settings-markdown-smart-quotes-desc = Automatycznie zamieniaj proste cudzysłowy ASCII na typograficzne podczas pisania
settings-markdown-strict-mode = Ścisły tryb CommonMark / GFM
settings-markdown-strict-mode-desc = Przestrzegaj standardowych zasad CommonMark + GFM i wyłącz poniższe rozszerzenia
settings-markdown-tab-escape = Tab wychodzi z formatowania
settings-markdown-tab-escape-desc = Naciśnij Tab, aby przeskoczyć za zamykające znaki formatowania lub pary znaków
settings-markdown-table-horizontal-scroll = Przewijanie szerokich tabel
settings-markdown-table-horizontal-scroll-desc = Przewijaj szerokie tabele w poziomie zamiast zwężać kolumny
settings-markdown-task-strikethrough = Przekreślaj ukończone zadania
settings-markdown-task-strikethrough-desc = Przyciemniaj i przekreślaj zaznaczone zadania - [x]
settings-markdown-text-replacements = Zamiany tekstu
settings-markdown-text-replacements-desc = Automatycznie rozwijaj krótkie sekwencje, takie jak ..., ->, != i (c), w symbole
settings-markdown-typewriter = Tryb maszyny do pisania
settings-motion-caret-glide = Płynny ruch kursora po kliknięciu
settings-motion-caret-glide-desc = Płynnie przesuwaj kursor tekstowy po kliknięciu w edytorze
settings-motion-fold = Rozwijanie i zwijanie
settings-motion-fold-desc = Animuj otwieranie i zamykanie folderów, wyników wyszukiwania i zwiniętego tekstu
settings-motion-highlight = Wyróżnienie zaznaczenia
settings-motion-highlight-desc = Płynnie przesuwaj podświetlenie między elementami w panelu bocznym i menu
settings-motion-reorder = Zmiana kolejności przeciąganiem
settings-motion-reorder-desc = Przesuwaj na bok karty, pliki, fiszki notatek i bloki tekstu podczas zmiany ich kolejności
settings-motion-reset = Przywróć domyślne
settings-motion-scroll-bounce = Sprężyste przewijanie
settings-motion-scroll-bounce-desc = Pozwól treści lekko odbić się na krawędzi podczas przewijania gładzikiem
settings-motion-sidebar = Przejścia panelu bocznego
settings-motion-sidebar-desc = Animuj pokazywanie, ukrywanie i przełączanie widoków panelu bocznego
settings-motion-smooth-scroll = Płynne przewijanie
settings-motion-smooth-scroll-desc = Płynnie przechodź między pozycjami podczas przewijania kółkiem lub skakania po dokumencie
settings-motion-table-drag = Przeciąganie w tabelach
settings-motion-table-drag-desc = Odsuwaj komórki podczas przeciągania wiersza lub kolumny
settings-native-menus = Menu systemowe
settings-native-menus-desc = Używaj menu macOS dla menu kontekstowych i rozwijanych. Po wyłączeniu obowiązuje motyw.
settings-native-title-bar = Użyj systemowego paska tytułu
settings-native-title-bar-desc = Pokaż systemowy pasek tytułu i przyciski okna nad kartami
settings-network-proxy = Proxy sieciowe
settings-network-proxy-custom = Własne proxy…
settings-network-proxy-desc = Używane do sprawdzania aktualizacji, ładowania zdalnych obrazów i synchronizacji
settings-network-proxy-direct = Bezpośrednie (bez proxy)
settings-network-proxy-invalid = Wprowadź prawidłowy adres proxy (np. 127.0.0.1:7890 lub socks5h://127.0.0.1:1080)
settings-network-proxy-placeholder = http://127.0.0.1:7890
settings-network-proxy-system = Zgodnie z systemem
settings-new-doc-default-h1 = Rozpoczynaj nowe dokumenty od H1
settings-new-doc-default-h1-desc = Automatycznie wstawiaj początkowy nagłówek `# ` podczas tworzenia pustej notatki Markdown
settings-open-folder = Otwórz inny folder
settings-open-folder-ask = Zawsze pytaj
settings-open-folder-current = Bieżące okno
settings-open-folder-desc = Sposób otwierania kolejnego folderu, gdy w bieżącym oknie jest już otwarty inny
settings-open-folder-new = Nowe okno
settings-open-logs-dir = Otwórz folder dzienników
settings-open-logs-dir-btn = Otwórz folder
settings-open-logs-dir-desc = Pokaż lokalny folder zawierający dzienniki aplikacji
settings-open-templates-folder = Folder szablonów
settings-open-templates-folder-btn = Otwórz folder
settings-open-templates-folder-desc = Otwórz ustalony folder szablonów w menedżerze plików. Jeśli go nie ma, powstanie folder templates/.
settings-page-about = O aplikacji
settings-page-appearance = Wygląd
settings-page-editor = Edytor i pisanie
settings-page-export = Eksport
settings-page-extensions = Rozszerzenia
settings-page-files = Pliki i zapisywanie
settings-page-general = Ogólne
settings-page-images = Obrazy i załączniki
settings-page-import-export = Import i eksport
settings-page-interface = Układ
settings-page-keys = Skróty klawiszowe
settings-page-markdown = Markdown
settings-page-terminal = Terminal
settings-page-workspaces = Obszary robocze
settings-palette = Paleta kolorów
settings-paragraph-spacing = Odstępy między akapitami
settings-paste-html-as-markdown = Wklejaj HTML jako Markdown
settings-paste-html-as-markdown-desc = Konwertuj wklejane strony WWW i tekst sformatowany na Markdown
settings-quit-on-last-window = Zakończ po zamknięciu ostatniego okna
settings-recovery-copies = Zarządzaj kopiami odzyskiwania
settings-recovery-copies-desc = Sprawdź oryginały sprzed nadpisania i kopie synchronizacji lub usuń kopie starsze niż 30 dni
settings-release-notes = Informacje o wydaniu
settings-release-notes-view = Wyświetl
settings-remember-recent-files = Zapamiętuj ostatnie elementy
settings-remember-recent-files-desc = Zachowuj ostatnio otwierane foldery i pliki na liście „Otwórz ostatnie”
settings-remote-images = Ładuj zdalne obrazy podczas czytania
settings-remote-images-desc = Zezwalaj notatkom na łączenie się z serwerami obrazów.
settings-reset-warnings = Resetuj ostrzeżenia
settings-reset-warnings-btn = Resetuj
settings-reset-warnings-desc = Ponownie pokazuj okna potwierdzenia, nawet jeśli zaznaczono „Nie pytaj ponownie”
settings-reset-warnings-toast = Przywrócono wszystkie okna potwierdzenia
settings-restore-window = Zapamiętuj rozmiar i położenie okna
settings-search-empty = Brak pasujących ustawień
settings-search-placeholder = Szukaj w ustawieniach
settings-search-results = Wyniki wyszukiwania
settings-section-advanced = Zaawansowane i diagnostyka
settings-section-application = Język i okna
settings-section-clipboard = Schowek i przeciąganie
settings-section-export-defaults = Profile eksportu
settings-section-export-html-md = HTML i Markdown
settings-section-export-pdf-image = PDF i obraz
settings-section-export-subpage-preset = Wybrany profil
settings-section-external-tools = Narzędzia zewnętrzne
settings-section-focus-and-proofing = Skupienie i pisownia
settings-section-image-insert = Zapis i wstawianie
settings-section-import-defaults = Domyślne ustawienia importu
settings-section-interface = Okno i panel boczny
settings-section-markdown-code-table = Kod i tabele
settings-section-markdown-diagrams = Diagramy i multimedia
settings-section-markdown-extensions = Składnia śródwierszowa
settings-section-markdown-front-matter = Nagłówek YAML
settings-section-markdown-math = Wzory matematyczne
settings-section-markdown-structure = Linki i struktura dokumentu
settings-section-markdown-syntax = Składnia i formatowanie
settings-section-motion = Animacje
settings-section-new-files = Nowe pliki i formatowanie
settings-section-os = System operacyjny
settings-section-pairing-shortcuts = Automatyczne pary i szybkie wpisywanie
settings-section-privacy = Prywatność
settings-section-punctuation-spacing = Interpunkcja i odstępy
settings-section-remote-images = Zdalne obrazy
settings-section-save-restore = Zapisywanie i odzyskiwanie
settings-section-source-diff = Źródło i różnice
settings-section-status-bar = Pasek stanu
settings-section-surfaces = Wygląd obszaru roboczego
settings-section-sync-folders = Moje obszary robocze
settings-section-sync-form-channel = Obszar roboczy i kanał
settings-section-sync-form-endpoint = Cel zdalny i szyfrowanie
settings-section-sync-policy = Konflikty i stan
settings-section-sync-status = Synchronizacja zdalna
settings-section-templates = Szablony
settings-section-terminal-input = Wprowadzanie i zamykanie
settings-section-terminal-layout = Układ i czcionki
settings-section-terminal-shell = Powłoka
settings-section-theme = Motyw
settings-section-theme-files = Dostosuj motywy
settings-section-tree = Panel boczny
settings-section-tree-filters = Drzewo plików i filtry
settings-section-typography = Typografia
settings-section-updates = Aktualizacje
settings-section-workspace-safety = Bezpieczeństwo plików i linki
settings-section-workspace-startup = Uruchamianie
settings-section-writing-interaction = Edycja
settings-selection-toolbar = Pasek zaznaczenia
settings-selection-toolbar-desc = Pokazuj narzędzia formatowania po zaznaczeniu tekstu
settings-set-default = Ustaw jako domyślne
settings-shell-command = Polecenie uruchamiania (plinth)
settings-shell-command-desc = Zainstaluj polecenie plinth, aby otwierać pliki i foldery z terminala
settings-shell-command-installed = Polecenie plinth jest zainstalowane i gotowe do użycia
settings-shell-command-managed = Polecenie plinth jest zarządzane przez instalator systemowy
settings-shell-command-unbundled = Najpierw przenieś aplikację Plinth do folderu Aplikacje, aby zainstalować polecenie
settings-show-file-icons = Pokaż ikony plików
settings-sidebar-density = Gęstość panelu bocznego i konspektu
settings-sidebar-density-comfortable = Wygodna
settings-sidebar-density-compact = Zwarta
settings-sidebar-density-desc = Dostosuj odstępy pionowe w drzewie panelu bocznego i konspekcie dokumentu
settings-sidebar-surface = Lewy panel
settings-sidebar-transparency = Przezroczystość szkła
settings-sidebar-vibrancy = Matowe szkło
settings-sidebar-vibrancy-desc = Zmatowienie panelu bocznego obszaru roboczego, ramki okna i panelu ustawień. Wyłącza się na pełnym ekranie lub przy włączonej opcji „Zmniejsz przezroczystość”.
settings-source-diff-entry = Źródło i różnice
settings-source-diff-entry-desc = Czcionka, wcięcia, numery wierszy, zawijanie i porównanie
settings-source-diff-reset = Przywróć domyślne
settings-spell-auto-correct = Automatyczna korekta pisowni
settings-spell-auto-correct-desc = Automatycznie poprawiaj typowe angielskie literówki podczas pisania (cofane jednym krokiem)
settings-spell-check = Sprawdzanie pisowni angielskiej
settings-spell-check-desc = Podkreślaj błędnie napisane angielskie słowa; pomija kod, linki i znaki CJK
settings-spell-dict = Własny słownik
settings-spell-dict-desc = Słowa zawsze uznawane za poprawne, oddzielone przecinkami
settings-spell-dict-placeholder = np. Plinth, Typst, TOML
settings-startup-behavior = Zachowanie przy uruchamianiu
settings-startup-behavior-desc = Wybierz, co ma się otworzyć przy uruchomieniu bez argumentu pliku lub folderu
settings-startup-behavior-restore-files-and-folders = Przywróć ostatnie pliki i foldery
settings-startup-behavior-restore-folders = Przywróć ostatnie foldery
settings-startup-behavior-start-page = Pokaż stronę startową
settings-status-bar-auto-fade = Przyciemniaj przy bezczynności
settings-status-bar-auto-fade-desc = Najedź kursorem na pływający pasek, aby przywrócić pełną widoczność
settings-status-bar-mode = Styl paska stanu
settings-status-bar-mode-bar = Zadokowany
settings-status-bar-mode-floating = Pływający
settings-status-bar-mode-hidden = Ukryty
settings-status-bar-read-time = Pokaż czas czytania
settings-status-bar-read-time-desc = Pokazywany powyżej jednej minuty. Ukrywany podczas zaznaczania tekstu.
settings-status-bar-reset = Przywróć domyślne
settings-status-bar-word-count-display = Jednostka zliczania
settings-status-bar-word-count-display-desc = Kliknij licznik, aby zobaczyć szczegóły. Przy zaznaczeniu widoczne są obie wartości.
settings-studio-bullet-twin = Podwójne kropki
settings-studio-err-empty = Wartość nie może być pusta
settings-studio-err-gradient-color = Podaj prawidłowy kolor gradientu
settings-studio-err-id = Identyfikator może zawierać tylko małe litery, cyfry i łączniki
settings-studio-font-body = Czcionka tekstu głównego
settings-studio-font-body-cjk = Czcionka tekstu głównego CJK
settings-studio-font-emphasis = Czcionka wyróżnień
settings-studio-font-heading = Czcionka nagłówków
settings-studio-font-heading-cjk = Czcionka nagłówków CJK
settings-studio-font-mono = Czcionka kodu
settings-studio-font-mono-cjk = Czcionka kodu CJK
settings-studio-font-ui = Czcionka interfejsu
settings-studio-font-ui-cjk = Czcionka interfejsu CJK
settings-studio-heading-all = Wszystkie poziomy
settings-studio-lock = Zablokuj
settings-studio-locked = Zablokowano
settings-studio-meta-heading = Metadane
settings-studio-open-editor = Otwórz w edytorze
settings-studio-reroll = Losuj ponownie
settings-studio-save = Zapisz motyw
settings-studio-saved = Zapisano motyw „{ $name }”
settings-studio-section-alerts = Kolory alertów i wyróżnień
settings-studio-section-ansi = 16 kolorów ANSI terminala
settings-studio-section-builtins = Wbudowane presety
settings-studio-section-code = Bloki kodu i kod w wierszu
settings-studio-section-fonts = Sloty czcionek
settings-studio-section-headings = Nagłówki (H1 - H6)
settings-studio-section-inline = Linki w tekście, pogrubienie i kursywa
settings-studio-section-layers = Wielowarstwowy mikser harmonii
settings-studio-section-metrics = Podstawowe metryki typografii
settings-studio-section-palette = Podstawowa paleta
settings-studio-section-quote = Cytat blokowy
settings-studio-section-styles = Presety stylów typografii
settings-studio-section-syntax = Tokeny podświetlania składni
settings-studio-section-table-list = Tabele, listy i linie poziome
settings-studio-source-applied = Zastosowano theme.toml w podglądzie na żywo
settings-studio-source-apply = Zastosuj TOML
settings-studio-source-sync = Resetuj ze Studio
settings-studio-tab-colors = Kolory
settings-studio-tab-elements = Elementy
settings-studio-tab-interface = Interfejs
settings-studio-tab-recipes = Receptury
settings-studio-tab-source = Źródło TOML
settings-studio-tab-typography = Typografia
settings-studio-tinted-tab = Aktywna karta z odcieniem akcentu
settings-studio-ui-controls = Karty, przyciski i okna podręczne
settings-studio-ui-editor = Najechanie, zaznaczenie, margines i edytor
settings-studio-ui-fonts = Sloty czcionek interfejsu i kodu
settings-studio-ui-frame = Ramka okna, paski i karty
settings-studio-ui-heading = Tokeny interfejsu UI
settings-surface-card = Z marginesem
settings-surface-flat = Płaski
settings-surface-theme = Według motywu
settings-sync-add-folder = Otwórz folder lokalny
settings-sync-add-folder-btn = Otwórz folder…
settings-sync-add-folder-desc = Otwórz dowolny folder na komputerze bezpośrednio jako obszar roboczy, bez kopiowania plików i zapisywania ukrytych konfiguracji
settings-sync-add-icloud = iCloud
settings-sync-add-icloud-btn = Dodaj folder iCloud
settings-sync-add-icloud-desc = Utwórz lub otwórz folder Plinth w iCloud Drive, synchronizowany automatycznie przez system
settings-sync-channel-git = Git
settings-sync-channel-github = GitHub
settings-sync-channel-s3 = S3 / R2
settings-sync-channel-webdav = WebDAV
settings-sync-conflict-ask = Zawsze pytaj
settings-sync-conflict-ask-short = Zawsze pytaj
settings-sync-conflict-auto = Automatyczne scalanie (zalecane)
settings-sync-conflict-auto-short = Autoscalanie
settings-sync-conflict-policy = Obsługa konfliktów
settings-sync-conflict-policy-desc = Automatycznie scalaj nienakładające się zmiany z dysku lub synchronizacji, gdy to możliwe
settings-sync-demo-no-workspace = Brak otwartego obszaru roboczego
settings-sync-folder-added = Dodano „{ $name }” ({ $provider })
settings-sync-folder-removed = Usunięto „{ $name }” z ulubionych (pliki na dysku zostały zachowane)
settings-sync-folders-empty = Brak ulubionych folderów. Dodaj iCloud Drive lub folder lokalny poniżej.
settings-sync-form-bucket-or-repo = Zasobnik lub owner/repo
settings-sync-form-bucket-placeholder = my-bucket lub owner/repo
settings-sync-form-channel = Backend synchronizacji
settings-sync-form-channel-desc = Wybierz lokalne repozytorium Git, GitHub API, magazyn S3/R2 lub WebDAV
settings-sync-form-e2ee = Szyfrowanie E2EE po stronie klienta
settings-sync-form-e2ee-desc = Szyfruj obiekty lokalnie przed przesłaniem do zdalnego magazynu
settings-sync-form-enabled = Włącz zdalną synchronizację
settings-sync-form-enabled-desc = Synchronizuj ten obszar roboczy podczas ręcznej lub zaplanowanej synchronizacji
settings-sync-form-prefix-or-branch = Prefiks lub gałąź
settings-sync-form-prefix-placeholder = main lub notes/
settings-sync-form-region = Region (S3)
settings-sync-form-region-placeholder = auto
settings-sync-form-remote-url = Punkt końcowy / Base URL
settings-sync-form-remote-url-placeholder = https://s3.example.com lub URL WebDAV
settings-sync-form-remove = Usuń powiązanie
settings-sync-form-remove-btn = Usuń
settings-sync-form-removed = Usunięto powiązanie kanału synchronizacji
settings-sync-form-save = Zapisz profil
settings-sync-form-save-btn = Zapisz
settings-sync-form-saved = Zapisano profil kanału synchronizacji
settings-sync-form-workspace = Aktywny obszar roboczy
settings-sync-form-workspace-cloud = { $name } (zarządzany przez { $provider })
settings-sync-form-workspace-desc = Powiązanie synchronizacji dotyczy aktualnie otwartego folderu; kliknij, aby skopiować stan
settings-sync-icloud-failed = Nie udało się utworzyć folderu iCloud: { $error }
settings-sync-icloud-unavailable = iCloud Drive nie jest włączony na tym urządzeniu. Najpierw włącz go w Ustawieniach systemowych.
settings-sync-now = Synchronizuj bieżący obszar roboczy
settings-sync-now-btn = Synchronizuj teraz
settings-sync-now-desc = Uruchom skonfigurowany kanał synchronizacji Git lub E2EE dla tego folderu
settings-sync-pin-label = Przypnij
settings-sync-profile-form = Konfiguracja kanału synchronizacji
settings-sync-profile-form-btn = Konfiguruj…
settings-sync-profile-form-desc = Skonfiguruj powiązania synchronizacji repozytorium, magazynu obiektów i WebDAV dla aktywnego folderu
settings-sync-profiles-file = Plik konfiguracji synchronizacji
settings-sync-profiles-file-btn = Edytuj konfigurację…
settings-sync-profiles-file-desc = Edytuj sync-profiles.json dla kanałów Git, S3/R2 lub WebDAV
settings-sync-provider-dropbox = Synchronizowane przez Dropbox
settings-sync-provider-google-drive = Synchronizowane przez Google Drive
settings-sync-provider-icloud = Synchronizowane przez iCloud
settings-sync-provider-local = Folder lokalny
settings-sync-provider-onedrive = Synchronizowane przez OneDrive
settings-sync-remove-label = Usuń
settings-sync-status-active = { $count ->
        [one] { $provider } · { $count } zapisany
        [few] { $provider } · { $count } zapisane
        [many] { $provider } · { $count } zapisanych
       *[other] { $provider } · { $count } zapisanych
    }
settings-sync-status-copied = Skopiowano podsumowanie stanu synchronizacji obszaru roboczego
settings-sync-status-none = { $count ->
        [one] Brak obszaru roboczego · { $count } zapisany
        [few] Brak obszaru roboczego · { $count } zapisane
        [many] Brak obszaru roboczego · { $count } zapisanych
       *[other] Brak obszaru roboczego · { $count } zapisanych
    }
settings-sync-status-overview = Stan synchronizacji
settings-sync-status-overview-desc = Wyświetl wykryty dysk w chmurze i ulubione foldery; kliknij, aby skopiować podsumowanie
settings-sync-unpin-label = Przypięty
settings-tab-bar-mode = Pasek kart
settings-tab-bar-mode-always = Zawsze pokazuj
settings-tab-bar-mode-always-short = Zawsze
settings-tab-bar-mode-desc = Pokazuj ścieżkę dla jednego pliku lub zawsze pokazuj pasek kart
settings-tab-bar-mode-multi-only = Tylko przy wielu kartach
settings-tab-bar-mode-multi-only-short = Wiele kart
settings-tab-style = Karty
settings-tab-style-joined = Połączone
settings-tab-style-pill = Kapsułki
settings-tab-width = Szerokość tabulatora
settings-tab-width-desc = Liczba spacji na poziom wcięcia w trybie źródłowym i blokach kodu Markdown
settings-telemetry = Pomóż ulepszyć Plinth
settings-telemetry-blocked = W tym środowisku dane nie są wysyłane nawet po włączeniu tej opcji.
settings-telemetry-desc = Wysyłaj statystyki użycia, aby pomóc ulepszyć Plinth.
settings-template-date-format = Format daty
settings-template-date-format-desc = Domyślny format dla { "{{" }date{ "}}" }, polecenia „Wstaw bieżącą datę” i /date (np. YYYY-MM-DD).
settings-template-time-format = Format godziny
settings-template-time-format-desc = Domyślny format dla { "{{" }time{ "}}" } i polecenia „Wstaw bieżącą godzinę” (np. HH:mm).
settings-templates-entry = Szablony notatek
settings-templates-entry-desc = Folder szablonów oraz formaty daty i czasu
settings-templates-folder = Folder szablonów
settings-templates-folder-absolute = Ścieżka do folderu szablonów musi być względna wobec obszaru roboczego.
settings-templates-folder-desc = Ścieżka do folderu szablonów Markdown względem obszaru roboczego. Pozostaw pole puste, aby automatycznie wykrywać .templates/ i templates/.
settings-templates-folder-invalid = Ścieżka do folderu szablonów zawiera niedozwolony znak.
settings-templates-folder-placeholder = Automatycznie (.templates / templates)
settings-templates-folder-traversal = Ścieżka do folderu szablonów nie może zawierać „..”.
settings-terminal-application-priority = Priorytet aplikacji terminalowej
settings-terminal-application-priority-desc = Przekazuj skróty do aplikacji terminalowej, zachowując zarządzanie terminalem, kopiowanie i wklejanie
settings-terminal-confirm-close = Potwierdzaj przed zamknięciem
settings-terminal-confirm-close-desc = Pytaj przed zamknięciem karty, w której nadal działa program
settings-terminal-copy-on-select = Kopiuj przy zaznaczeniu
settings-terminal-copy-on-select-desc = Automatycznie kopiuj zaznaczony tekst do schowka
settings-terminal-font = Czcionka
settings-terminal-font-default = Zgodnie z edytorem
settings-terminal-font-size = Rozmiar czcionki terminala: { $size } px
settings-terminal-font-size-limit = Rozmiar czcionki terminala wynosi już { $size } px i nie można go dalej zmieniać
settings-terminal-module = Terminal
settings-terminal-module-desc = Włącz wbudowany terminal, jego polecenia i stronę ustawień
settings-terminal-option-as-meta = Klawisz Meta
settings-terminal-option-as-meta-both = Oba ⌥
settings-terminal-option-as-meta-desc = Wysyłaj prefiks Esc zamiast wpisywania znaków specjalnych wybranym klawiszem ⌥
settings-terminal-option-as-meta-left = Lewy ⌥
settings-terminal-option-as-meta-none = Brak
settings-terminal-option-as-meta-right = Prawy ⌥
settings-terminal-position = Położenie panelu
settings-terminal-position-bottom = Dół
settings-terminal-position-right = Prawo
settings-terminal-prompt = Znak zachęty Plinth
settings-terminal-prompt-desc = Zastąp domyślny znak zachęty folderem, gałęzią Git i kodem wyjścia
settings-terminal-shell = Domyślna powłoka
settings-terminal-shell-custom = Własne polecenie…
settings-terminal-shell-default = Domyślna systemowa
settings-terminal-shell-desc = Powłoka dla nowych terminali; ujmuj w cudzysłów ścieżki zawierające spacje
settings-terminal-shell-integration = Integracja z powłoką
settings-terminal-shell-integration-desc = { $platform ->
        [windows] Grupuj wyjście WSL według poleceń i automatycznie ładuj środowiska Python
       *[other] Grupuj wyjście według poleceń i automatycznie ładuj środowiska Python
    }
settings-terminal-shell-placeholder = Wpisz polecenie
settings-terminal-size = Rozmiar czcionki terminala
settings-terminal-tab-position = Położenie kart
settings-terminal-tab-position-right = Prawo
settings-terminal-tab-position-top = Góra
settings-text-direction = Kierunek tekstu
settings-text-direction-auto = Automatyczny
settings-text-direction-ltr = LTR
settings-text-direction-rtl = RTL
settings-text-width-full = Pełna
settings-text-width-narrow = Wąska
settings-text-width-standard = Standardowa
settings-text-width-wide = Szeroka
settings-theme = Wygląd
settings-theme-auto = Automatyczny
settings-theme-builder = Bieżący motyw
settings-theme-builder-btn = Dostosuj online ↗
settings-theme-builder-desc = Edytuj online kopię z bieżącymi kolorami i stylami.
settings-theme-builder-large = Motyw jest zbyt duży, aby umieścić go w linku. Wyeksportuj go i zaimportuj plik na stronie internetowej.
settings-theme-colorway = Schemat kolorów
settings-theme-copy-hint = Oryginał pozostanie bez zmian.
settings-theme-copy-preview = Podgląd zmian
settings-theme-copy-save = Zapisz i użyj kopii
settings-theme-dark = Ciemny
settings-theme-defaults = Przywróć domyślny motyw
settings-theme-defaults-btn = Przywróć wartości domyślne
settings-theme-defaults-desc = Przywróć domyślne motywy jasny i ciemny oraz kolor akcentu. Własne motywy zostaną zachowane.
settings-theme-defaults-done = Przywrócono domyślny motyw i kolor akcentu
settings-theme-delete-confirm = Usunąć „{ $name }”?
settings-theme-delete-detail = Spowoduje to trwałe usunięcie lokalnego pakietu motywu { $id }. Każdy wygląd, który go używa, wróci do ustawień domyślnych. Dokumenty pozostaną nietknięte.
settings-theme-error-already-exists = Motyw { $id } jest już zainstalowany.
settings-theme-error-cannot-remove = Nie można usunąć wbudowanego lub nieprawidłowego motywu { $id }.
settings-theme-error-dir-not-found = Nie znaleziono katalogu motywu.
settings-theme-error-invalid-id = Nieprawidłowy identyfikator niestandardowego motywu: { $id }.
settings-theme-error-missing-dir = Plik theme.toml nie ma katalogu pakietu.
settings-theme-error-not-package-dir = { $id } nie jest katalogiem pakietu motywu.
settings-theme-error-select-package = Wybierz plik .toml lub folder pakietu motywu.
settings-theme-export = Utwórz kopię zapasową lub udostępnij
settings-theme-export-btn = Eksportuj motyw…
settings-theme-export-desc = Zapisz plik .toml bez czcionek i obrazów.
settings-theme-export-failed = Nie udało się wyeksportować motywu: { $error }
settings-theme-exported = Wyeksportowano bieżący motyw
settings-theme-files-entry = Zarządzaj lokalnymi motywami
settings-theme-files-entry-desc = Dostosuj online, importuj, eksportuj lub przywróć motywy lokalne
settings-theme-import-changed = Identyfikator motywu uległ zmianie. Wybierz plik ponownie.
settings-theme-import-desc = Wybierz pobrany plik .toml lub lokalny pakiet motywu.
settings-theme-install-failed = Nie udało się zainstalować motywu: { $error }
settings-theme-installed = Zainstalowano motyw { $id }
settings-theme-light = Jasny
settings-theme-mix-previewing = Podgląd adaptacyjny
settings-theme-mix-reset = Resetuj
settings-theme-mix-save = Zapisz
settings-theme-mix-saved = Zapisano niestandardowy motyw „{ $name }”
settings-theme-mix-shuffle = Losowy motyw
settings-theme-option-default = Domyślny motywu
settings-theme-package = Zastosuj plik motywu
settings-theme-palette-copy = { $name } · Niestandardowy
settings-theme-reload-failed = Nie udało się przeładować motywu: { $error }
settings-theme-remove = Usuń motyw
settings-theme-remove-failed = Nie udało się usunąć motywu: { $error }
settings-theme-removed = Usunięto motyw { $id }
settings-theme-replace-button = Zastąp
settings-theme-replace-confirm = Motyw „{ $id }” jest już zainstalowany. Czy go zastąpić?
settings-theme-replace-detail = Istniejący pakiet motywu zostanie zastąpiony nowo zaimportowanymi plikami.
settings-theme-replaced = Zastąpiono motyw { $id }
settings-theme-reveal = Pokaż w folderze
settings-theme-rhythm = Rytm czytania
settings-theme-rhythm-desc = Dostosowuje interlinię, odstępy między akapitami i szerokość tekstu. Twoje ręczne ustawienia mają pierwszeństwo.
settings-theme-shared = Jasny i ciemny
settings-theme-studio = Dostosuj motyw
settings-theme-studio-btn = Dostosuj
settings-theme-studio-desc = Dostosuj kolory interfejsu, typografię, style elementów i plik theme.toml
settings-theme-used-when-dark = Motyw „{ $name }” będzie używany w ciemnym wyglądzie
settings-theme-used-when-light = Motyw „{ $name }” będzie używany w jasnym wyglądzie
settings-themes-directory = Katalog motywów
settings-themes-open = Otwórz folder
settings-title = Ustawienia
settings-title-menu-bar = Pokaż pasek menu na pasku tytułu
settings-title-menu-bar-desc = Pokaż menu Plik, Edycja i pozostałe menu obok przycisków okna na niestandardowym pasku tytułu
settings-trash-dest-permanent = Trwale
settings-trash-dest-system = Kosz
settings-trash-dest-workspace = .trash/
settings-trash-destination = Miejsce docelowe usuwania
settings-trash-destination-desc = Przenoś usuwane pliki do systemowego Kosza, folderu .trash/ lub usuwaj je trwale
settings-tree-double-click = Dwukrotne kliknięcie pliku
settings-tree-double-click-current-window = Bieżące okno
settings-tree-double-click-desc = Gdzie otwierać notatkę po dwukrotnym kliknięciu w panelu
settings-tree-double-click-new-window = Pojedynczy plik
settings-tree-menu-style = Styl menu kontekstowego
settings-tree-menu-style-desc = „Najpierw notatki” eksponuje akcje notatek; „Eksplorator plików” pokazuje akcje plikowe
settings-tree-menu-style-file-explorer = Eksplorator plików
settings-tree-menu-style-note-first = Najpierw notatki
settings-tree-sort-created-desc = Data utworzenia
settings-tree-sort-modified-desc = Data modyfikacji
settings-tree-sort-name-asc = Nazwa (A-Z)
settings-tree-sort-name-desc = Nazwa (Z-A)
settings-tree-sort-order = Kolejność sortowania
settings-typewriter-sync-focus = Powiąż z trybem skupienia
settings-typewriter-sync-focus-desc = Przełączaj tryb skupienia razem z trybem maszyny do pisania
settings-typography-reset = Przywróć domyślne
settings-ui-animations = Animacje interfejsu
settings-ui-animations-desc = Wyłącz animacje bez zmiany poniższych preferencji
settings-ui-font = Czcionka interfejsu
settings-ui-zoom = Powiększenie interfejsu
settings-uninstall-cli = Odinstaluj
settings-update-channel = Kanał aktualizacji
settings-update-channel-beta = Beta
settings-update-channel-desc = Beta oferuje wcześniejszy dostęp do nowych funkcji. Następne sprawdzenie aktualizacji użyje wybranego kanału.
settings-update-channel-stable = Stabilny
settings-update-channel-stable-confirm = Przełączyć na stabilny kanał aktualizacji?
settings-update-channel-stable-confirm-btn = Przełącz na stabilny
settings-update-channel-stable-confirm-detail = Zmiana kanału zachowuje lokalne notatki i ustawienia. Aby od razu zainstalować wersję stabilną, sprawdź aktualizacje ręcznie po zmianie i postępuj zgodnie z instrukcjami.
settings-update-manual-rollback-btn = Otwórz wydania
settings-update-manual-rollback-detail = Powrót do wcześniejszej stabilnej wersji wymaga pobrania instalatora z oficjalnej strony wydań (Releases) i zastąpienia aplikacji Plinth po jej zamknięciu. Twoje lokalne notatki i ustawienia pozostaną nienaruszone.
settings-update-manual-rollback-title = Dostępna jest stabilna wersja { $version }
settings-updates = Sprawdź aktualizacje
settings-updates-checking = Sprawdzanie aktualizacji…
settings-updates-download-because = Nie udało się pobrać aktualizacji. { $reason }
settings-updates-download-failed = Nie udało się pobrać aktualizacji. Spróbuj ponownie.
settings-updates-downloading = Pobieranie { $version }: { $percent }%
settings-updates-failed = Nie udało się sprawdzić aktualizacji. Spróbuj ponownie później.
settings-updates-failed-because = Nie udało się sprawdzić aktualizacji: { $reason }
settings-updates-failed-title = Nie udało się sprawdzić aktualizacji
settings-updates-found = Dostępna jest wersja { $version }
settings-updates-found-download = Dostępna jest wersja { $version }. Wybierz „Aktualizuj”, aby otworzyć stronę pobierania.
settings-updates-found-pacman = Dostępna jest wersja { $version }. Uruchom sudo pacman -Syu, aby zaktualizować
settings-updates-found-scoop = Dostępna jest wersja { $version }. Uruchom scoop update plinth, aby zaktualizować
settings-updates-idle = Jeszcze nie sprawdzano
settings-updates-install-exit = Instalacja nie powiodła się (kod { $code }).
settings-updates-install-failed = Instalacja nie powiodła się. Spróbuj ponownie.
settings-updates-install-locked = Pliki są w użyciu. Zamknij Plinth i spróbuj ponownie.
settings-updates-install-package = Nie udało się zweryfikować instalatora. Pobierz go ponownie.
settings-updates-install-reboot = Uruchom ponownie system Windows, aby dokończyć aktualizację.
settings-updates-install-relaunch = Nie udało się ponownie uruchomić Plinth.
settings-updates-install-start = Nie można uruchomić programu aktualizującego. Spróbuj ponownie.
settings-updates-install-version = Aktualizacja nie została zastosowana. Spróbuj ponownie.
settings-updates-latest = Plinth jest aktualny
settings-updates-off = Aktualizacje w aplikacji nie są dostępne w tej kompilacji
settings-updates-package-installation = Nieznany typ instalatora. Sprawdź folder instalacji.
settings-updates-package-signature = Aktualizacja zablokowana. Nie udało się zweryfikować podpisu pakietu.
settings-updates-package-size = Aktualizacja zablokowana. Rozmiar pakietu nie zgadza się ze źródłem aktualizacji.
settings-updates-package-storage = Nie można zapisać aktualizacji. Sprawdź miejsce na dysku i uprawnienia.
settings-updates-ready = Pobrano wersję { $version }. Uruchom ponownie lub zamknij Plinth, aby zainstalować.
settings-updates-signature = Plinth nie mógł zweryfikować podpisu źródła aktualizacji i zablokował aktualizację. Spróbuj ponownie później.
settings-updates-verifying = Weryfikowanie aktualizacji { $version }…
settings-version = Wersja
settings-version-copied = Skopiowano wersję { $version }
settings-website = Strona WWW
settings-word-count-chars = Znaki (bez spacji)
settings-word-count-chars-spaces = Znaki (ze spacjami)
settings-word-count-words = Słowa
settings-word-wrap = Zawijanie wierszy
settings-word-wrap-desc = Zawijaj długie wiersze na szerokości edytora bez zmiany pliku
settings-workspace-active-badge = Aktywny
settings-workspace-config = Konfiguracja obszaru roboczego
settings-workspace-config-missing = Brak konfiguracji obszaru roboczego w { $path }
settings-workspace-config-no-folder = Otwórz folder, aby edytować konfigurację obszaru roboczego
settings-workspace-config-open = Otwórz plik
settings-workspace-config-path = Otwórz plik .plinth/config.json z bieżącego obszaru roboczego
settings-workspace-create-label = Utwórz
settings-workspace-image-folder = Potwierdź lokalizację
settings-workspace-image-folder-desc = Dotyczy tylko nowych obrazów w tym obszarze roboczym.
settings-workspace-image-folder-no-workspace = Otwórz folder, aby skonfigurować
settings-workspace-kind-managed = Wbudowany
settings-workspace-new-managed = Nowy obszar roboczy
settings-workspace-new-managed-btn = Nowy obszar roboczy…
settings-workspace-new-managed-desc = Utwórz nowy obszar roboczy w Plinth ze startową notatką powitalną
settings-workspace-new-placeholder = np. Notatki z książek, Praca
settings-workspace-new-title = Nowy obszar roboczy
settings-workspace-rename-field = Nazwa obszaru roboczego
settings-workspace-rename-label = Zmień nazwę
settings-workspace-rename-placeholder = Wprowadź nową nazwę obszaru roboczego
settings-workspace-rename-title = Zmień nazwę obszaru roboczego
settings-workspace-renamed = Zmieniono nazwę obszaru roboczego na „{ $name }”
settings-zoom = Powiększenie { $zoom }%
settings-zoom-limit = Powiększenie wynosi już { $zoom }% i nie można go dalej zmienić
sync-disabled = Synchronizacja jest wstrzymana dla tego profilu folderu w pliku sync-profiles.json
sync-done = Zakończono synchronizację (wysłano: { $up }, pobrano: { $down }, scalono: { $merged })
sync-done-warnings = Zakończono synchronizację z ostrzeżeniami (wysłano: { $up }, pobrano: { $down }, scalono: { $merged }, konflikty: { $conflicts }, kolizje wielkości liter: { $collisions })
sync-double-sync-blocked = „{ $provider }” zarządza już tym folderem. Aby zapobiec konfliktom podwójnej synchronizacji, wbudowana synchronizacja nie może powiązać systemowych folderów w chmurze.
sync-e2ee-passphrase-missing = Brak hasła szyfrowania E2EE dla tego profilu w pliku sync-credentials.json
sync-failed = Nie udało się zsynchronizować obszaru roboczego: { $error }
sync-git-clean = Repozytorium Git obszaru roboczego jest już aktualne
sync-git-committed-local = Zatwierdzono zmiany obszaru roboczego w lokalnym repozytorium Git (brak zdalnego celu wypchnięcia)
sync-git-conflict-restored = Podczas wykonywania git pull wystąpił konflikt. Przerwano rebase i zachowano lokalne commity. Rozwiąż konflikt przed ponowną synchronizacją.
sync-git-history-blocked = Commity oczekujące na wysłanie zawierają prywatne pliki z .plinth. Przejrzyj te commity przed synchronizacją.
sync-git-metadata-blocked = Git uwzględnia prywatne pliki z .plinth. Przed synchronizacją sprawdź śledzone pliki i reguły ignorowania.
sync-git-operation-active = Operacja Git nie została ukończona. Sprawdź repozytorium przed ponowną synchronizacją.
sync-git-pushed = Zatwierdzono i wypchnięto zmiany obszaru roboczego do zdalnego repozytorium Git
sync-git-target-unclear = Synchronizacja Git wymaga, aby jedynym celem operacji push była gałąź nadrzędna bieżącej gałęzi (upstream).
sync-in-progress = Synchronizacja obszaru roboczego jest już w toku
sync-metadata-root-blocked = Wybierz folder zawierający notatki. Nie można synchronizować samego folderu .plinth ani jego podfolderów.
sync-no-workspace = Otwórz folder przed uruchomieniem synchronizacji obszaru roboczego
sync-not-configured = Nie znaleziono niestandardowego profilu synchronizacji dla tego folderu. Edytuj plik sync-profiles.json lub powiąż lokalne repozytorium Git.
sync-profiles-unavailable = Nie udało się znaleźć katalogu konfiguracji dla profili synchronizacji
sync-project-config-limit = Ustawienia obszaru roboczego przekraczają 4 MiB. Zatrzymano synchronizację dla { $path }.
sync-started = Synchronizowanie obszaru roboczego…
sync-web-unsupported = Synchronizacja obszaru roboczego nie jest dostępna w podglądzie internetowym
## terminal
terminal-close-confirm = Zakończyć „{ $name }”?
terminal-close-confirm-detail = Zamknięcie tej karty terminala zakończy uruchomiony w niej program.
terminal-close-folder-confirm-detail = W terminalu nadal działają programy. Zamknięcie folderu spowoduje ich zakończenie.
terminal-close-folder-confirm-many =
    { $count ->
        [one] Zamknąć folder i zakończyć { $count } uruchomiony program?
        [few] Zamknąć folder i zakończyć { $count } uruchomione programy?
        [many] Zamknąć folder i zakończyć { $count } uruchomionych programów?
       *[other] Zamknąć folder i zakończyć { $count } uruchomionego programu?
    }
terminal-close-folder-confirm-one = Zamknąć folder i zakończyć „{ $name }”?
terminal-close-window-confirm-detail = W terminalu tego okna nadal działają programy. Zamknięcie okna spowoduje ich zakończenie.
terminal-close-window-confirm-many =
    { $count ->
        [one] Zamknąć okno i zakończyć { $count } uruchomiony program?
        [few] Zamknąć okno i zakończyć { $count } uruchomione programy?
        [many] Zamknąć okno i zakończyć { $count } uruchomionych programów?
       *[other] Zamknąć okno i zakończyć { $count } uruchomionego programu?
    }
terminal-close-window-confirm-one = Zamknąć okno i zakończyć „{ $name }”?
terminal-command-copied = Skopiowano polecenie
terminal-command-failed = { $name }: niepowodzenie, kod wyjścia { $code } ({ $duration })
terminal-command-fallback = Polecenie
terminal-command-finished = { $name }: zakończono ({ $duration })
terminal-disconnected = Utracono połączenie z terminalem
terminal-dock-bottom = Zadokuj na dole
terminal-dock-right = Zadokuj po prawej
terminal-dock-right-narrow = Okno jest za wąskie, aby zadokować po prawej; terminal pozostanie na dole
terminal-error-position = Błąd { $index }/{ $total }: { common-key-enter } Otwórz
terminal-find-no-results = Brak wyników
terminal-find-placeholder = Znajdź w terminalu
terminal-find-searching = Wyszukiwanie…
terminal-folded-lines-unit =
    { $count ->
        [one] wiersz
        [few] wiersze
        [many] wierszy
       *[other] wiersza
    }
terminal-helper-exited = Proces pomocniczy terminala został zakończony
terminal-helper-missing = Nie znaleziono procesu pomocniczego terminala; zainstaluj Plinth ponownie
terminal-helper-start-failed = Nie udało się uruchomić procesu pomocniczego terminala: { $error }
terminal-helper-version-mismatch = Wersja procesu pomocniczego terminala nie pasuje do wersji Plinth; zainstaluj Plinth ponownie
terminal-link-open-failed = Nie udało się otworzyć linku: { $error }
terminal-module-disabled = Moduł terminala nie jest włączony
terminal-needs-conpty = Terminal wymaga systemu Windows 10 w wersji 1809 lub nowszej
terminal-new = Nowy terminal
terminal-no-error-location = Nie znaleziono lokalizacji plików w danych wyjściowych ostatniego nieudanego polecenia
terminal-no-failed-commands = Brak nieudanych poleceń
terminal-notification = { $title }: { $body }
terminal-paste-confirm =
    { $count ->
        [one] Wkleić { $count } wiersz do terminala?
        [few] Wkleić { $count } wiersze do terminala?
        [many] Wkleić { $count } wierszy do terminala?
       *[other] Wkleić { $count } wiersza do terminala?
    }
terminal-paste-confirm-detail = Program w terminalu nie włączył wklejania w nawiasach (bracketed paste), więc każdy wiersz zostanie od razu uruchomiony jako osobne polecenie.
terminal-process-exited = Proces został zakończony (kod wyjścia { $code })
terminal-python-confirm = Załadować środowisko Python tego projektu w terminalach?
terminal-python-confirm-action = Załaduj
terminal-python-confirm-decline = Nie ładuj
terminal-python-confirm-detail = Środowisko znajduje się w { $path }. Po załadowaniu jego programy będą uruchamiane przed poleceniami systemowymi o tej samej nazwie. Załaduj je tylko wtedy, gdy ufasz temu projektowi.
terminal-quit-confirm-detail = W terminalu nadal działają programy. Zamknięcie Plinth spowoduje ich zakończenie.
terminal-quit-confirm-many =
    { $count ->
        [one] Wyjść i zakończyć { $count } uruchomiony program?
        [few] Wyjść i zakończyć { $count } uruchomione programy?
        [many] Wyjść i zakończyć { $count } uruchomionych programów?
       *[other] Wyjść i zakończyć { $count } uruchomionego programu?
    }
terminal-quit-confirm-one = Wyjść i zakończyć „{ $name }”?
terminal-quoted-command = „{ $command }”
terminal-restart = Uruchom ponownie
terminal-restart-confirm = Uruchomić ten terminal ponownie?
terminal-restart-confirm-action = Uruchom ponownie
terminal-restart-confirm-detail = Utracono połączenie z tym terminalem. Ponowne uruchomienie zakończy wszystkie działające w nim programy.
terminal-selection-copied = Skopiowano zaznaczenie
terminal-shell-select = Wybierz powłokę
terminal-switch-folder-confirm-button = Otwórz
terminal-switch-folder-confirm-detail = W terminalu nadal działają programy. Otwarcie innego folderu w tym oknie zamknie terminale bieżącego folderu i zakończy te programy.
terminal-switch-folder-confirm-many =
    { $count ->
        [one] Otworzyć inny folder i zakończyć { $count } uruchomiony program?
        [few] Otworzyć inny folder i zakończyć { $count } uruchomione programy?
        [many] Otworzyć inny folder i zakończyć { $count } uruchomionych programów?
       *[other] Otworzyć inny folder i zakończyć { $count } uruchomionego programu?
    }
terminal-switch-folder-confirm-one = Otworzyć inny folder i zakończyć „{ $name }”?
terminal-tab-default-name = Terminal
## workspace
menu-copy-heading = Kopiuj tekst nagłówka
menu-copy-folder-prompt = Kopiuj zawartość folderu jako Markdown
menu-copy-image-failed = Nie udało się skopiować obrazu
menu-copy-image-pixels = Kopiuj obraz
menu-copy-link-address = Kopiuj adres linku
menu-copy-link-text = Kopiuj tekst linku
menu-image-pixels-copied = Skopiowano obraz
menu-open-default-app = Otwórz w domyślnej aplikacji
properties-add = Dodaj właściwość
properties-add-item = Dodaj element
properties-apply = Zastosuj
properties-array = Tablica
properties-boolean = Wartość logiczna
properties-calendar-month = { $year }-{ $month }
properties-cannot-edit = Tej zmiany nie można bezpiecznie zastosować do istniejącego YAML.
properties-check = Zaznacz
properties-checkbox = Pole wyboru
properties-choice-caption = Wybierz lub utwórz opcję
properties-choice-create = ＋  Utwórz „{ $name }”
properties-choice-empty = Wpisz nazwę, aby utworzyć pierwszą opcję
properties-choice-placeholder = Znajdź lub utwórz opcję…
properties-clear = Wyczyść
properties-conversion-resets = Wymaga zresetowania wartości
properties-convert-to = Konwertuj na
properties-copy-yaml = Kopiuj jako blok kodu YAML
properties-date = Data
properties-date-display = { $year }-{ $month }-{ $day }
properties-delete-field = Usuń właściwość
properties-edit = Edytuj właściwość
properties-empty-value = Puste
properties-inline-flow = Zapis w jednym wierszu
properties-insert-above = Wstaw powyżej
properties-insert-below = Wstaw poniżej
properties-invalid-value = Ta wartość nie odpowiada typowi właściwości
properties-invalid-yaml = Przed wyjściem z edytora wprowadź poprawne właściwości YAML.
properties-item-placeholder = Dodaj element
properties-link = Link
properties-list = Lista tekstowa
properties-list-to-block = Przełącz na listę blokową
properties-list-to-inline = Przełącz na listę w wierszu
properties-move-down = Przenieś w dół
properties-move-up = Przenieś w górę
properties-multi-select = Wybór wielokrotny
properties-name = Nazwa
properties-name-placeholder = np. Autor
properties-null = Null
properties-number = Liczba
properties-object = Obiekt
properties-options = Opcje
properties-paste-yaml = Wklej blok kodu YAML
properties-remove-item = Usuń element
properties-reset-to = Resetuj do
properties-reset-warning = Bieżącej wartości nie można bezstratnie przekonwertować; po zastosowaniu zostanie zresetowana.
properties-select = Wybór pojedynczy
properties-source-cancel = Anuluj
properties-source-done = Gotowe
properties-tab-fields = Pola
properties-tab-yaml = YAML
properties-text = Tekst
properties-title = Właściwości
properties-today = Dzisiaj
properties-toggle-list-style = Zmień styl listy (w wierszu / blokowa)
properties-type = Typ
properties-uncheck = Odznacz
properties-unsupported-value = Złożony YAML (zachowano)
properties-url = URL
properties-value = Wartość
properties-view-source = Źródło YAML
properties-weekdays = Nd|Pn|Wt|Śr|Cz|Pt|So
sidebar-drill-back = Wstecz
sidebar-links-all = Wszystkie
sidebar-links-in = Do
sidebar-links-out = Z
sidebar-new-short = Nowa
sidebar-tools-add = Dodaj właściwość
sidebar-tools-empty = Brak treści
sidebar-tools-folder = Najpierw otwórz folder
sidebar-tools-history = Historia lokalna
sidebar-tools-incoming = Linki przychodzące
sidebar-tools-links = Linki
sidebar-tools-loading = Wczytywanie notatek…
sidebar-tools-move-left = Przesuń w lewo
sidebar-tools-move-right = Przesuń w prawo
sidebar-tools-outgoing = Linki w tej notatce
sidebar-tools-plugins = Wtyczki
sidebar-tools-properties = Właściwości
sidebar-tools-reset = Przywróć domyślny pasek
sidebar-tools-tags = Tagi
sidebar-tools-tooltip = { $name } · Przeciągnij, aby zmienić kolejność, lub kliknij prawym przyciskiem, aby dostosować
sidebar-tools-unsupported = Sprawdź właściwości w źródle
sidebar-tools-visible = Widoczne narzędzia
workspace-add-folder-failed = Nie udało się dodać „{ $name }”: { $error }
workspace-add-folder-none = Najpierw otwórz folder
workspace-add-folder-overlaps = Ten folder jest już w oknie lub zawiera folder, który się w nim znajduje
workspace-add-folder-remote = Dodawanie folderów nie jest jeszcze obsługiwane dla folderów zdalnych
workspace-add-folder-skipped = Te foldery nie są już dostępne i nie zostały przywrócone: { $names }
workspace-add-notebook = Otwórz folder…
workspace-backlinks-incomplete = Skanowanie linków zwrotnych jest niepełne. Liczba odwołań jest niedostępna.
workspace-backup-failed = Nie udało się utworzyć kopii zapasowej niezapisanych zmian: { $error }
workspace-backup-interrupted = Zadanie tworzenia kopii zapasowej zostało zatrzymane przed potwierdzeniem zapisu.
workspace-backup-locked = Ten folder jest otwarty w innym oknie Plinth; niezapisane zmiany w tym oknie nie będą automatycznie zapisywane w kopii zapasowej
workspace-backup-unreadable = Nie udało się przywrócić niektórych wersji roboczych. Sprawdź pliki kopii zapasowej w { $paths }.
workspace-base-incomplete = Tabela pokazuje tylko notatki, które udało się odczytać.
workspace-breadcrumb-empty = Pusty folder
workspace-breadcrumb-more =
    { $count ->
        [one] Nie pokazano jeszcze { $count } elementu
        [few] Nie pokazano jeszcze { $count } elementów
        [many] Nie pokazano jeszcze { $count } elementów
       *[other] Nie pokazano jeszcze { $count } elementu
    }
workspace-breadcrumb-read-failed = Nie udało się odczytać: { $error }
workspace-close-dont-save = Nie zapisuj
workspace-close-more-files =
    { $count ->
        [one] …i jeszcze { $count } plik
        [few] …i jeszcze { $count } pliki
        [many] …i jeszcze { $count } plików
       *[other] …i jeszcze { $count } pliku
    }
workspace-close-save = Zapisz
workspace-close-save-all = Zapisz wszystko
workspace-close-save-detail = Jeśli nie zapiszesz zmian, zostaną one utracone.
workspace-close-save-many =
    { $count ->
        [one] Czy chcesz zapisać zmiany w następującym { $count } pliku?
        [few] Czy chcesz zapisać zmiany w następujących { $count } plikach?
        [many] Czy chcesz zapisać zmiany w następujących { $count } plikach?
       *[other] Czy chcesz zapisać zmiany w następującym { $count } pliku?
    }
workspace-close-save-one = Czy chcesz zapisać zmiany wprowadzone w „{ $name }”?
workspace-close-save-recoverable = Opcja „Nie zapisuj” pozostawia oryginalne pliki bez zmian. Niepuste szkice tekstowe są dostępne przez 30 dni w sekcji „Ustawienia → Odzyskaj szkice”.
workspace-compare-binary = „{ $name }” jest plikiem binarnym i nie można go porównać
workspace-compare-identical = „{ $left }” i „{ $right }” są identyczne
workspace-compare-read-failed = Nie udało się odczytać „{ $name }”: { $error }
workspace-compare-too-large = „{ $name }” jest zbyt duży, aby go porównać
workspace-conflict-modified = „{ $name }” został zmieniony przez inną aplikację
workspace-deleted-banner = „{ $name }” został usunięty z dysku
workspace-deleted-close = Zamknij kartę
workspace-deleted-on-disk = „{ $name }” został usunięty z dysku i nie został automatycznie zapisany; zapisz go, aby go odtworzyć
workspace-deleted-on-disk-key = „{ $name }” został usunięty z dysku i nie został automatycznie zapisany; naciśnij { $key }, aby go odtworzyć
workspace-deleted-recreate = Odtwórz
workspace-deleted-recreate-confirm = Odtwórz plik
workspace-deleted-recreate-detail = Ten plik oraz usunięte foldery nadrzędne nie istnieją już na dysku. Czy odtworzyć je z zawartością tej karty?
workspace-deleted-recreate-title = Odtworzyć „{ $name }”?
workspace-deleted-tabs = Usunięto z dysku: { $names }
workspace-disk-conflicts = { $names } — zmieniono na dysku i wykryto konflikt z niezapisanymi zmianami; przełącz się na każdą kartę, aby wybrać wersję do zachowania
workspace-drop-action-embed-image = Wstaw obraz
workspace-drop-action-folder = Dodaj lub otwórz folder
workspace-drop-action-insert-link = Wstaw link
workspace-drop-action-insert-text = Wstaw tekst
workspace-drop-action-new-tab = Otwórz w nowej karcie
workspace-drop-action-open = Otwórz
workspace-drop-action-remote-tab-copy = Skopiuj kartę tutaj
workspace-drop-action-remote-tab-move = Przenieś kartę tutaj
workspace-drop-action-split = Otwórz w widoku podzielonym
workspace-drop-file-insert-link = Wstaw link względny
workspace-drop-file-open = Otwórz plik
workspace-drop-files-ask = Otworzyć upuszczone pliki czy wstawić linki względne?
workspace-drop-folder-add = Dodaj
workspace-drop-folder-ask = Dodać „{ $name }” jako folder czy go otworzyć?
workspace-drop-folder-ask-copy = Dodać „{ $name }” jako folder czy skopiować do „{ $folder }”?
workspace-drop-folder-ask-detail = Dodany folder jest wyświetlany obok bieżącego; otwarcie zastępuje bieżący folder.
workspace-drop-folder-copy = Kopiuj
workspace-drop-folder-copy-detail = Dodany folder jest wyświetlany obok bieżącego, a na dysku nic się nie zmienia.
workspace-drop-folder-open = Otwórz
workspace-drop-to-open = Przeciągnij plik lub folder do okna, aby go otworzyć
workspace-export-private-asset = Zatrzymano eksport. Nie udało się bezpiecznie dołączyć pliku z .plinth wskazanego przez link. Przenieś załącznik do zwykłego folderu i zaktualizuj link.
workspace-find-close = Zamknij
workspace-find-count =
    { $count ->
        [one] { $count }{ $more } dopasowanie
        [few] { $count }{ $more } dopasowania
        [many] { $count }{ $more } dopasowań
       *[other] { $count }{ $more } dopasowania
    }
workspace-find-filter-lines = Pokaż tylko pasujące wiersze
workspace-find-match-case = Uwzględniaj wielkość liter
workspace-find-next = Następne dopasowanie
workspace-find-no-results = Brak wyników
workspace-find-placeholder = Znajdź
workspace-find-previous = Poprzednie dopasowanie
workspace-find-regex-invalid = Nieprawidłowe wyrażenie regularne
workspace-find-replace = Zamień
workspace-find-replace-all = Zamień wszystko
workspace-find-replace-placeholder = Zamień
workspace-find-searching = Wyszukiwanie…
workspace-find-use-regex = Użyj wyrażenia regularnego
workspace-find-whole-word = Dopasuj całe wyrazy
workspace-flat-empty-body = Brak tekstu
workspace-flat-truncated = Wyświetlono pierwsze { $count } notatek
workspace-folder-missing = Nie znaleziono „{ $path }”
workspace-font-missing = Nie można użyć skonfigurowanych czcionek { $fonts }; użyto czcionki domyślnej
workspace-font-missing-item = { $key } „{ $name }”
workspace-font-missing-key = Nie można użyć skonfigurowanych czcionek { $fonts }; użyto czcionki domyślnej (naciśnij { $key }, aby otworzyć Ustawienia)
workspace-font-unusable = Nie można użyć tej czcionki; wybierz inną czcionkę
workspace-goto-placeholder = wiersz:kolumna
workspace-goto-title = Przejdź do wiersza
workspace-goto-total =
    { $count ->
        [one] { $count } wiersz
        [few] { $count } wiersze
        [many] { $count } wierszy
       *[other] { $count } wiersza
    }
workspace-group-count = { $name } +{ $count }
workspace-group-rename-button = Zmień nazwę
workspace-group-rename-label = Nazwa
workspace-group-rename-placeholder = Pozostaw puste, aby użyć nazwy folderu
workspace-group-rename-title = Zmień nazwę tej grupy folderów
workspace-hidden-toast = Usunięto „{ $name }” z listy obszaru roboczego (pliki lokalne pozostały bez zmian)
workspace-hide-from-list = Usuń z listy
workspace-history-author-external = Zewnętrzna aplikacja
workspace-history-author-human = Ty
workspace-history-required = Nie udało się zapisać ani zweryfikować poprzedniej wersji. Plik pozostał bez zmian. { $error }
workspace-history-unavailable = Lokalna historia jest niedostępna. Plik pozostał bez zmian.
workspace-icloud-downloading = Pobieranie z iCloud
workspace-icloud-online-only = Tylko w iCloud. Pobierze się po otwarciu.
workspace-indent-detected = Wykryto wcięcie na podstawie zawartości: { $indent }
workspace-jump-list-recent = Ostatnie foldery
workspace-jump-list-recent-files = Ostatnie pliki
workspace-key-path-copied = Skopiowano { $path }
workspace-key-path-none = Kursor nie znajduje się w kluczu JSON, YAML ani TOML
workspace-legacy-history-incomplete = Nie udało się wyświetlić niektórych starszych wersji obszaru roboczego. Historia może być niepełna, niedostępna lub zbyt duża.
workspace-library-create-failed = Nie udało się utworzyć notatki: { $error }
workspace-links-incomplete = Skanowanie linków jest niepełne. Niektóre odwołania mogą wymagać aktualizacji.
workspace-links-skipped = Pominięto notatki ({ $files }), które się zmieniły lub których nie można było bezpiecznie zapisać. Sprawdź w nich linki.
workspace-links-updated = Zaktualizowano linki ({ $links }) w notatkach ({ $files })
workspace-list-separator = { ", " }
workspace-local-history-count =
    { $count ->
        [one] { $count } wersja
        [few] { $count } wersje
        [many] { $count } wersji
       *[other] { $count } wersji
    }
workspace-local-history-empty = Brak lokalnych migawek dla tego pliku (tworzone przy zapisie)
workspace-local-history-move-failed = Element został przeniesiony, ale nie udało się przenieść części historii wersji. Sprawdź plik przed przywróceniem wersji. { $error }
workspace-local-history-no-file = Zapisz dokument przed wyświetleniem lokalnej historii wersji
workspace-local-history-placeholder = Filtruj lokalne migawki według czasu lub fragmentu…
workspace-local-history-read-failed = Nie udało się odczytać tej wersji. Dokument pozostał bez zmian.
workspace-local-history-restored = Przywrócono lokalną migawkę z { $time }
workspace-manage-workspaces = Zarządzaj obszarami roboczymi…
workspace-merged-note-stem = Połączone notatki
workspace-new-managed = Nowy obszar roboczy…
workspace-new-tab = Nowa karta
workspace-no-open-file = Nie otwarto żadnego pliku
workspace-note-link-choose = Wybierz notatkę dla tego linku…
workspace-note-links-loading = Wczytywanie linków do notatek…
workspace-notebook-flat-empty = W tym folderze nie ma jeszcze żadnych notatek
workspace-notebook-more-folders = Więcej folderów…
workspace-notebook-new-tab = Nowa karta
workspace-notebook-open-folder = Otwórz folder…
workspace-notebook-open-tabs = Otwarte dokumenty
workspace-notebook-recent-workspaces = Ostatnie obszary robocze
workspace-notebook-search-empty = Brak pasujących notatek
workspace-notebook-time-days =
    { $count ->
        [one] { $count } dzień temu
        [few] { $count } dni temu
        [many] { $count } dni temu
       *[other] { $count } dnia temu
    }
workspace-notebook-time-hours = { $count } godz. temu
workspace-notebook-time-just-now = Przed chwilą
workspace-notebook-time-minutes = { $count } min temu
workspace-notebook-time-yesterday = Wczoraj
workspace-notes-merged =
    { $count ->
        [one] Połączono { $count } notatkę w „{ $name }”
        [few] Połączono { $count } notatki w „{ $name }”
        [many] Połączono { $count } notatek w „{ $name }”
       *[other] Połączono { $count } notatki w „{ $name }”
    }
workspace-notice-cancel = Anuluj
workspace-notice-release-notes = Zobacz listę zmian
workspace-notice-save-as = Zapisz jako…
workspace-open-app-failed = Nie udało się otworzyć „{ $app }”: { $error }
workspace-open-default-app-failed = Nie udało się otworzyć w domyślnej aplikacji: { $error }
workspace-open-folder-failed = Nie udało się otworzyć folderu „{ $name }”: { $error }
workspace-open-folder-first = Najpierw otwórz folder
workspace-open-folder-new-window = Nowe okno
workspace-open-folder-this-window = To okno
workspace-open-folder-where = Gdzie chcesz otworzyć „{ $name }”?
workspace-open-folder-where-detail = Otwarcie w tym oknie zamknie „{ $current }” wraz z jego kartami i terminalami.
workspace-open-overlaps-window = { $name } pokrywa się z { $other }, który jest otwarty w tym oknie; nie otwarto go ponownie
workspace-outline-title = Konspekt
workspace-paste-table-boundary = Wklejenie zmieniłoby strukturę tabeli. Wybierz inne miejsce w komórce.
workspace-paste-table-pending = Tabela jest aktualizowana. Spróbuj wkleić później.
workspace-personal-name = Osobisty
workspace-picker-commands =
    { $count ->
        [one] { $count } polecenie
        [few] { $count } polecenia
        [many] { $count } poleceń
       *[other] { $count } polecenia
    }
workspace-picker-confirm-enter = Naciśnij ponownie ↩, aby potwierdzić
workspace-picker-failed = Nie udało się otworzyć okna wyboru pliku: { $error }
workspace-picker-files =
    { $count ->
        [one] { $count } plik
        [few] { $count } pliki
        [many] { $count } plików
       *[other] { $count } pliku
    }
workspace-picker-files-matched =
    { $total ->
        [one] { $matched } / { $total } plik
        [few] { $matched } / { $total } pliki
        [many] { $matched } / { $total } plików
       *[other] { $matched } / { $total } pliku
    }
workspace-picker-folder-count =
    { $count ->
        [one] { $count } folder
        [few] { $count } foldery
        [many] { $count } folderów
       *[other] { $count } folderu
    }
workspace-picker-folder-empty = Brak plików w tym folderze
workspace-picker-folders-new-window =
    { $platform ->
        [macos] ⌥↩
       *[other] Alt+Enter
    } Otwórz w nowym oknie
workspace-picker-folders-placeholder = Szukaj według nazwy lub ścieżki…
workspace-picker-goto-line = Przejdź do wiersza { $line }
workspace-picker-goto-line-column = Przejdź do wiersza { $line }, kolumny { $column }
workspace-picker-group-files = Dokument
workspace-picker-headings =
    { $count ->
        [one] { $count } nagłówek
        [few] { $count } nagłówki
        [many] { $count } nagłówków
       *[other] { $count } nagłówka
    }
workspace-picker-indexing = Indeksowanie plików…
workspace-picker-languages =
    { $count ->
        [one] { $count } język
        [few] { $count } języki
        [many] { $count } języków
       *[other] { $count } języka
    }
workspace-picker-languages-placeholder = Wybierz język…
workspace-picker-no-matching-commands = Brak pasujących poleceń
workspace-picker-no-matching-files = Brak pasujących plików. Ignorowane pliki nie są przeszukiwane.
workspace-picker-no-matching-folders = Brak pasujących folderów ani plików
workspace-picker-no-matching-languages = Brak pasujących języków
workspace-picker-no-matching-symbols = Brak pasujących symboli
workspace-picker-no-matching-templates = Brak pasujących szablonów
workspace-picker-no-matching-themes = Brak pasujących motywów
workspace-picker-no-recent-folders = Brak ostatnio otwieranych folderów ani plików
workspace-picker-no-results = Brak pasujących wyników
workspace-picker-no-symbols = Nie znaleziono symboli w tym pliku
workspace-picker-path-not-found = Plik nie istnieje pod tą ścieżką
workspace-picker-placeholder = Szukaj plików, obszarów roboczych, ustawień lub poleceń…
workspace-picker-recently-opened = Ostatnio otwierane
workspace-picker-recently-used = Ostatnio używane
workspace-picker-symbols =
    { $count ->
        [one] { $count } symbol
        [few] { $count } symbole
        [many] { $count } symboli
       *[other] { $count } symbolu
    }
workspace-picker-symbols-too-large = Plik jest zbyt duży, aby wyświetlić listę symboli
workspace-picker-templates = { $count ->
        [one] { $count } szablon
        [few] { $count } szablony
        [many] { $count } szablonów
       *[other] { $count } szablonu
    }
workspace-picker-templates-empty = Brak szablonów w folderze { $folder }. Naciśnij { common-key-enter }, aby otworzyć folder szablonów
workspace-picker-templates-insert-placeholder = Wybierz szablon do wstawienia…
workspace-picker-templates-new-placeholder = Wybierz szablon nowej notatki…
workspace-picker-theme-builtin = Wbudowany
workspace-picker-theme-custom = Niestandardowy
workspace-picker-themes =
    { $count ->
        [one] { $count } motyw
        [few] { $count } motywy
        [many] { $count } motywów
       *[other] { $count } motywu
    }
workspace-picker-themes-placeholder = Wpisz nazwę motywu…
workspace-picker-unavailable = Brak dostępnego okna wyboru pliku. Zainstaluj xdg-desktop-portal albo przeciągnij pliki i foldery do okna, aby je otworzyć
workspace-picker-unified-results =
    { $count ->
        [one] { $count } wynik
        [few] { $count } wyniki
        [many] { $count } wyników
       *[other] { $count } wyniku
    }
workspace-pin = Przypnij obszar roboczy
workspace-prompt-copied =
    { $count ->
        [one] Skopiowano { $count } plik tekstowy
        [few] Skopiowano { $count } pliki tekstowe
        [many] Skopiowano { $count } plików tekstowych
       *[other] Skopiowano { $count } pliku tekstowego
    }
workspace-prompt-copied-limited =
    { $count ->
        [one] Skopiowano { $count } plik tekstowy i osiągnięto limit eksportu do schowka
        [few] Skopiowano { $count } pliki tekstowe i osiągnięto limit eksportu do schowka
        [many] Skopiowano { $count } plików tekstowych i osiągnięto limit eksportu do schowka
       *[other] Skopiowano { $count } pliku tekstowego i osiągnięto limit eksportu do schowka
    }
workspace-prompt-no-files = Ten folder nie zawiera żadnych kwalifikujących się plików tekstowych
workspace-quoted-name = „{ $name }”
workspace-recent-cleared = Wyczyszczono ostatnie pliki i foldery
workspace-recent-missing = Nie znaleziono „{ $path }”; usunięto z listy ostatnich
workspace-release-notes-missing = Nie ma jeszcze listy zmian dla wersji { $version }. Poniżej pokazano wcześniejsze wydania.
workspace-release-notes-title = Lista zmian
workspace-release-notes-updated = Plinth został zaktualizowany do wersji { $version }
workspace-reload-all-detail =
    { $count ->
        [one] { $count } otwarty plik ma niezapisane zmiany. Ponowne wczytanie spowoduje ich odrzucenie.
        [few] { $count } otwarte pliki mają niezapisane zmiany. Ponowne wczytanie spowoduje ich odrzucenie.
        [many] { $count } otwartych plików ma niezapisane zmiany. Ponowne wczytanie spowoduje ich odrzucenie.
       *[other] { $count } otwartego pliku ma niezapisane zmiany. Ponowne wczytanie spowoduje ich odrzucenie.
    }
workspace-reload-all-discard = Odrzuć zmiany i wczytaj ponownie
workspace-reloaded = Wczytano ponownie: { $names }
workspace-reopen-confirm = Odrzucić zmiany i otworzyć ponownie z innym kodowaniem?
workspace-reopen-confirm-detail = Wszystkie niezapisane zmiany zostaną utracone.
workspace-reopen-changed = Dokument został zmieniony. Anulowano ponowne otwieranie.
workspace-reopen-dirty = Występują niezapisane zmiany; zapisz je lub cofnij przed ponownym otwarciem
workspace-reopen-discard = Odrzuć zmiany i otwórz ponownie
workspace-reopen-failed = Nie udało się otworzyć ponownie: { $error }
workspace-reopen-lossy = Nie udało się zdekodować części treści jako { $encoding }; otwarto tylko do odczytu
workspace-reopen-tab-none = Brak zamkniętych kart do ponownego otwarcia
workspace-replace-all-busy = Poprzednia operacja Zamień wszystko jeszcze się nie zakończyła; spróbuj ponownie później
workspace-replace-all-button = Zamień
workspace-replace-all-changed = Wyniki wyszukiwania zmieniły się; uruchom Zamień wszystko ponownie
workspace-replace-all-confirm =
    Zamienić { $total ->
        [one] { $total } dopasowanie
        [few] { $total } dopasowania
        [many] { $total } dopasowań
       *[other] { $total } dopasowania
    } w { $files ->
        [one] { $files } pliku
        [few] { $files } plikach
        [many] { $files } plikach
       *[other] { $files } pliku
    } na „{ $replacement }”?
workspace-replace-all-confirm-delete =
    Usunąć { $total ->
        [one] { $total } dopasowanie
        [few] { $total } dopasowania
        [many] { $total } dopasowań
       *[other] { $total } dopasowania
    } w { $files ->
        [one] { $files } pliku
        [few] { $files } plikach
        [many] { $files } plikach
       *[other] { $files } pliku
    }?
workspace-replace-all-delete-button = Usuń dopasowania
workspace-replace-all-done =
    Zamieniono { $count ->
        [one] { $count } wystąpienie
        [few] { $count } wystąpienia
        [many] { $count } wystąpień
       *[other] { $count } wystąpienia
    } w { $files ->
        [one] { $files } pliku
        [few] { $files } plikach
        [many] { $files } plikach
       *[other] { $files } pliku
    }
workspace-replace-all-failed =
    { $count ->
        [one] ; nie zamieniono { $count } pliku ({ $error })
        [few] ; nie zamieniono { $count } plików ({ $error })
        [many] ; nie zamieniono { $count } plików ({ $error })
       *[other] ; nie zamieniono { $count } pliku ({ $error })
    }
workspace-replace-all-nothing = Brak wyników do zamiany
workspace-replace-all-searching = Wyszukiwanie jeszcze się nie zakończyło; spróbuj ponownie użyć Zamień wszystko później
workspace-replace-all-stale =
    { $stale ->
        [one] ; { $stale } wystąpienie zmieniło się po wyszukiwaniu i nie zostało zamienione
        [few] ; { $stale } wystąpienia zmieniły się po wyszukiwaniu i nie zostały zamienione
        [many] ; { $stale } wystąpień zmieniło się po wyszukiwaniu i nie zostało zamienione
       *[other] ; { $stale } wystąpienia zmieniło się po wyszukiwaniu i nie zostało zamienione
    }
workspace-replace-all-too-many = Więcej niż { $max } wyników; zawęź wyszukiwanie przed zamianą wszystkich
workspace-replace-all-unsaved = , w tym otwartych i niezapisanych: { $opened }
workspace-replace-all-warning = Zmiany w otwartych plikach ({ $opened }) pozostaną niezapisane. Można je cofnąć osobno w każdym pliku. Zamknięte pliki ({ $closed }) zostaną zapisane na dysku. Można je przywrócić z lokalnej historii wersji.
workspace-replace-all-warning-open = Zmiany pozostaną niezapisane. Użyj polecenia Cofnij osobno w każdym otwartym pliku.
workspace-replace-failed = Nie udało się zamienić: { $error }
workspace-replace-failed-file = { $name }: { $error }
workspace-replace-stale = Plik zmienił się po wyszukiwaniu i to dopasowanie nie jest już aktualne; wyszukaj ponownie
workspace-reveal-failed = { $action } — niepowodzenie: { $error }
workspace-save-all-conflicts = Pominięto { $count } plików z powodu zmian lub braku na dysku. Przejrzyj je przed zapisaniem.
workspace-save-as-dirty-elsewhere = Nie udało się zapisać jako „{ $name }”: ten plik ma niezapisane zmiany w innej karcie
workspace-save-conflict = Nie udało się zapisać „{ $name }”: plik został zmieniony przez inną aplikację; najpierw wybierz wersję do zachowania
workspace-save-failed = Nie udało się zapisać „{ $name }”: { $error }
workspace-save-locked = W tym obszarze roboczym trwa inny zapis. Spróbuj zapisać ponownie za chwilę.
workspace-saved = Zapisano { $name }
workspace-scan-cloud =
    { $count ->
        [one] { $count } notatka wymaga pobrania, w tym { $path }.
        [few] { $count } notatki wymagają pobrania, w tym { $path }.
        [many] { $count } notatek wymaga pobrania, w tym { $path }.
       *[other] { $count } notatki wymaga pobrania, w tym { $path }.
    }
workspace-scan-decode =
    { $count ->
        [one] { $count } notatka nie mogła zostać zdekodowana bezstratnie, w tym { $path }.
        [few] { $count } notatki nie mogły zostać zdekodowane bezstratnie, w tym { $path }.
        [many] { $count } notatek nie mogło zostać zdekodowanych bezstratnie, w tym { $path }.
       *[other] { $count } notatki nie mogło zostać zdekodowanych bezstratnie, w tym { $path }.
    }
workspace-scan-large =
    { $count ->
        [one] { $count } notatka przekroczyła limit rozmiaru, w tym { $path }.
        [few] { $count } notatki przekroczyły limit rozmiaru, w tym { $path }.
        [many] { $count } notatek przekroczyło limit rozmiaru, w tym { $path }.
       *[other] { $count } notatki przekroczyło limit rozmiaru, w tym { $path }.
    }
workspace-scan-limit =
    { $limit ->
        [one] Przeskanowano tylko pierwszą { $limit } notatkę.
        [few] Przeskanowano tylko pierwsze { $limit } notatki.
        [many] Przeskanowano tylko pierwszych { $limit } notatek.
       *[other] Przeskanowano tylko pierwszych { $limit } notatek.
    }
workspace-scan-permission =
    { $count ->
        [one] Brak dostępu do { $count } elementu, w tym { $path }.
        [few] Brak dostępu do { $count } elementów, w tym { $path }.
        [many] Brak dostępu do { $count } elementów, w tym { $path }.
       *[other] Brak dostępu do { $count } elementu, w tym { $path }.
    }
workspace-scan-read =
    { $count ->
        [one] Nie udało się odczytać { $count } elementu, w tym { $path }.
        [few] Nie udało się odczytać { $count } elementów, w tym { $path }.
        [many] Nie udało się odczytać { $count } elementów, w tym { $path }.
       *[other] Nie udało się odczytać { $count } elementu, w tym { $path }.
    }
workspace-search-command = Polecenie
workspace-search-copy-stale = Nie skopiowano wiersza. Wyszukaj ponownie.
workspace-search-dialog-add-filter = Filtr
workspace-search-dialog-copied-path = Skopiowano ścieżkę: { $path }
workspace-search-dialog-current-doc = Bieżący
workspace-search-dialog-filter-modified = Data modyfikacji
workspace-search-dialog-filter-type = Typ pliku
workspace-search-dialog-footer-new-tab = Nowa karta
workspace-search-dialog-footer-open = Otwórz
workspace-search-dialog-footer-select = Wybierz
workspace-search-dialog-goto-hint = Naciśnij { common-key-enter }, aby przejść do tego miejsca w bieżącym pliku
workspace-search-dialog-kind-archive = Archiwum
workspace-search-dialog-kind-audio = Plik audio
workspace-search-dialog-kind-document = Dokument
workspace-search-dialog-kind-image = Plik obrazu
workspace-search-dialog-kind-pdf = Dokument PDF
workspace-search-dialog-kind-spreadsheet = Arkusz kalkulacyjny
workspace-search-dialog-kind-video = Plik wideo
workspace-search-dialog-modified-30d = Ostatnie 30 dni
workspace-search-dialog-modified-7d = Ostatnie 7 dni
workspace-search-dialog-no-results-hint = Spróbuj krótszego zapytania lub rozszerz kryteria filtrowania i zakres przeszukiwanych folderów.
workspace-search-dialog-placeholder = Szukaj plików w { $workspace }, a także obszarów roboczych, ustawień lub poleceń…
workspace-search-dialog-placeholder-commands = Szukaj poleceń…
workspace-search-dialog-placeholder-empty = Szukaj plików…
workspace-search-dialog-placeholder-home = Szukaj plików, obszarów roboczych, ustawień lub poleceń…
workspace-search-dialog-preview-blank-hint = Ta notatka jest jeszcze pusta. Otwórz ją, aby zacząć pisać.
workspace-search-dialog-preview-blank-title = Pusta notatka
workspace-search-dialog-preview-open-hint = Naciśnij { common-key-enter }, aby otworzyć ten element
workspace-search-dialog-preview-open-tab = Otwórz w karcie
workspace-search-dialog-preview-run-hint = Naciśnij { common-key-enter }, aby wykonać to polecenie
workspace-search-dialog-preview-setting-hint = Naciśnij { common-key-enter }, aby przejść do tego ustawienia
workspace-search-dialog-preview-start-writing = Zacznij pisać
workspace-search-dialog-recent = Ostatnie
workspace-search-dialog-scope-all = Cały obszar roboczy
workspace-search-dialog-scope-all-workspaces = Wszystkie obszary robocze
workspace-search-dialog-scope-no-folders = Brak pasujących folderów
workspace-search-dialog-scope-search-placeholder = Szukaj folderów…
workspace-search-dialog-scope-workspace = W { $workspace }
workspace-search-dialog-title-only = Tylko tytuły
workspace-search-dialog-workspaces = Obszary robocze
workspace-search-exclude = Wyklucz
workspace-search-exclude-error = Nieprawidłowy wzorzec wykluczania: { $error }
workspace-search-exclude-example = np. *.min.js, docs
workspace-search-filter-files = Filtruj pliki
workspace-search-hide-filters = Ukryj filtry
workspace-search-include = Uwzględnij
workspace-search-include-error = Nieprawidłowy wzorzec uwzględniania: { $error }
workspace-search-include-example = np. src, *.rs
workspace-search-include-ignored = Przeszukuj ignorowane pliki (wykluczone przez .gitignore i podobne reguły)
workspace-search-incomplete = Nie udało się przeszukać niektórych folderów lub plików. Sprawdź uprawnienia, rozmiary plików oraz pliki offline, a następnie wyszukaj ponownie.
workspace-search-line-copied = Skopiowano wiersz
workspace-search-name-results =
    { $files ->
        [one] { $files }{ $more } pasujący plik
        [few] { $files }{ $more } pasujące pliki
        [many] { $files }{ $more } pasujących plików
       *[other] { $files }{ $more } pasującego pliku
    }
workspace-search-no-results = Nie znaleziono wyników
workspace-search-no-results-hint = Spróbuj użyć innych słów kluczowych albo dostosuj opcje dopasowania i filtry
workspace-search-no-results-hint-ignored = Spróbuj użyć innych słów kluczowych lub opcji dopasowania. Ignorowane pliki nie są przeszukiwane; włącz je obok opcji Wyklucz.
workspace-search-not-utf8 = Plik nie ma kodowania UTF-8; nie można zamienić
workspace-search-open-document = Otwarty dokument
workspace-search-placeholder = Szukaj
workspace-search-regex-error = Nieprawidłowe wyrażenie regularne: { $error }
workspace-search-replace-placeholder = Zamień
workspace-search-row-dismiss = Usuń z wyników
workspace-search-row-replace = Zamień
workspace-search-row-replace-all = Zamień wszystko
workspace-search-run = Uruchom
workspace-search-scope = Zakres
workspace-search-scope-content = Pełny tekst
workspace-search-scope-name = Nazwa pliku
workspace-search-searching = Wyszukiwanie…
workspace-search-show-more = Pokaż jeszcze { $count }
workspace-search-start-content = Szukaj w treści notatek
workspace-search-start-name = Szukaj w nazwach plików notatek
workspace-search-summary =
    { $total ->
        [one] { $total }{ $more } wynik
        [few] { $total }{ $more } wyniki
        [many] { $total }{ $more } wyników
       *[other] { $total }{ $more } wyniku
    } w { $files ->
        [one] { $files } pliku
        [few] { $files } plikach
        [many] { $files } plikach
       *[other] { $files } pliku
    }
workspace-search-summary-searching =
    { $total ->
        [one] { $total }{ $more } wynik
        [few] { $total }{ $more } wyniki
        [many] { $total }{ $more } wyników
       *[other] { $total }{ $more } wyniku
    } w { $files ->
        [one] { $files } pliku
        [few] { $files } plikach
        [many] { $files } plikach
       *[other] { $files } pliku
    }, wyszukiwanie…
workspace-search-tool-clear = Wyczyść wyniki wyszukiwania
workspace-search-tool-refresh = Szukaj ponownie
workspace-search-workspace = Obszar roboczy
workspace-setup-appearance-step = 1 / 2   Wygląd i typografia
workspace-setup-back = Wstecz
workspace-setup-body = Przy brzegu w płytkiej wodzie stoi nieruchomo biała czapla.
workspace-setup-create-error = Nie można utworzyć obszaru roboczego. Wybierz inny folder.
workspace-setup-folder = Otwórz istniejący folder
workspace-setup-next = Dalej
workspace-setup-personal = Utwórz osobisty obszar roboczy
workspace-setup-sample = Poranny spacer
workspace-setup-skip = Pomiń konfigurację
workspace-setup-where = Od czego chcesz zacząć?
workspace-setup-workspace-step = 2 / 2   Obszar roboczy
workspace-setup-write = Zacznij od pustego dokumentu
workspace-show-in-finder = Pokaż w Finderze
workspace-sidebar-files = Pliki
workspace-sidebar-no-folder = Nie otwarto folderu
workspace-sidebar-pinned = Przypięte
workspace-sidebar-search = Szukaj
workspace-start-empty = Brak ostatnich elementów
workspace-start-new-file = Nowy dokument
workspace-start-open-folder = Otwórz…
workspace-start-quick-open = Szybkie otwieranie
workspace-start-recent-less = Pokaż mniej
workspace-start-recent-more = Pokaż więcej
workspace-start-section-recent = Ostatnie
workspace-start-settings = Ustawienia
workspace-start-version = Wersja { $version }
workspace-status-backlinks =
    { $count ->
        [one] 1 link zwrotny
        [few] { $count } linki zwrotne
        [many] { $count } linków zwrotnych
       *[other] { $count } linku zwrotnego
    }
workspace-status-backlinks-tip = Pokaż linki zwrotne w panelu bocznym
workspace-status-chars =
    { $count ->
        [one] { $count } znak
        [few] { $count } znaki
        [many] { $count } znaków
       *[other] { $count } znaku
    }
workspace-status-chars-selected = { $selected } / { $count } znaków
workspace-status-created = Utworzono
workspace-status-date-just-now = Przed chwilą
workspace-status-date-minutes-ago = { $minutes } min temu
workspace-status-date-today = Dzisiaj { $time }
workspace-status-date-yesterday = Wczoraj { $time }
workspace-status-direction-auto = Automatycznie
workspace-status-direction-ltr = LTR
workspace-status-direction-rtl = RTL
workspace-status-editing = Edycja
workspace-status-encoding-header = Kodowanie: { $encoding }
workspace-status-encoding-tip = Kodowanie i końce wierszy
workspace-status-eol-crlf = Koniec wiersza Windows (CRLF)
workspace-status-eol-lf = Koniec wiersza Unix (LF)
workspace-status-focus-tip = Przełącz tryb skupienia
workspace-status-large-file = Duży plik
workspace-status-lines =
    { $count ->
        [one] { $count } wiersz
        [few] { $count } wiersze
        [many] { $count } wierszy
       *[other] { $count } wiersza
    }
workspace-status-modified = Ostatnia modyfikacja
workspace-status-no-document = Nie otwarto dokumentu
workspace-status-not-shown = Nie pokazano: { $features }
workspace-status-open-history = Przeglądaj historię wersji…
workspace-status-outline-empty = Brak nagłówków w dokumencie
workspace-status-outline-tip = Przejdź do nagłówka w bieżącym dokumencie
workspace-status-position-selected = { $position } (zaznaczono: { $count })
workspace-status-position-tip = Przejdź do wiersza
workspace-status-read-time = ~{ $minutes } min czytania
workspace-status-readonly = Tylko do odczytu
workspace-status-recovery = Odzyskaj dokumenty
workspace-status-reopen-encoding = Otwórz ponownie z kodowaniem
workspace-status-save-backed-up = Utworzono kopię zapasową szkicu. Zmiany nie zostały jeszcze zapisane w pliku.
workspace-status-save-backed-up-local = Utworzono kopię zapasową szkicu. Nie utworzono jeszcze pliku.
workspace-status-save-conflict = Zmiany zewnętrzne wymagają sprawdzenia
workspace-status-save-encoding = Zapisz z kodowaniem
workspace-status-save-saved-title = Zapisano na dysku
workspace-status-save-state-tip = Stan pliku, historia wersji i lokalizacja na dysku
workspace-status-save-unsaved-local = Niezapisany dokument (nie został jeszcze zapisany na dysku)
workspace-status-save-unsaved-title = Niezapisane zmiany
workspace-status-saved = Zapisano
workspace-status-saving = Zapisywanie…
workspace-status-selections =
    { $count ->
        [one] { $count } zaznaczenie
        [few] { $count } zaznaczenia
        [many] { $count } zaznaczeń
       *[other] { $count } zaznaczenia
    }
workspace-status-selections-chars =
    { $count ->
        [one] { $count } zaznaczenie (zaznaczono: { $chars })
        [few] { $count } zaznaczenia (zaznaczono: { $chars })
        [many] { $count } zaznaczeń (zaznaczono: { $chars })
       *[other] { $count } zaznaczenia (zaznaczono: { $chars })
    }
workspace-status-spaces = Spacje: { $size }
workspace-status-spell-as-you-type = Sprawdzaj pisownię podczas pisania
workspace-status-spell-check-now = Sprawdź dokument ponownie
workspace-status-spell-clean = Brak błędów pisowni
workspace-status-spell-issues =
    { $count ->
        [one] 1 problem
        [few] { $count } problemy
        [many] { $count } problemów
       *[other] { $count } problemu
    }
workspace-status-spell-jump-first = Przejdź do pierwszego problemu
workspace-status-spell-tip = Akcje sprawdzania pisowni
workspace-status-stats-chars = Znaki (bez spacji): { $value }
workspace-status-stats-chars-spaces = Znaki (ze spacjami): { $value }
workspace-status-stats-lines = Wiersze: { $value }
workspace-status-stats-read-time = Czas czytania: ~{ $minutes } min
workspace-status-stats-words = Słowa: { $value }
workspace-status-text-direction-tip = Wybierz kierunek tekstu
workspace-status-toggle-readonly = Tryb tylko do odczytu
workspace-status-typewriter-tip = Włącz/wyłącz tryb maszyny do pisania
workspace-status-unsaved = Nie zapisano
workspace-status-update = Aktualizuj
workspace-status-update-pacman = Uruchom sudo pacman -Syu, aby zaktualizować Plinth
workspace-status-update-restart = Uruchom ponownie
workspace-status-update-retry = Ponów próbę
workspace-status-update-scoop = Uruchom scoop update plinth, aby zaktualizować Plinth
workspace-status-update-verifying = Weryfikowanie
workspace-status-words =
    { $count ->
        [one] { $count } słowo
        [few] { $count } słowa
        [many] { $count } słów
       *[other] { $count } słowa
    }
workspace-status-words-selected = { $selected } / { $count } słów
workspace-status-words-tip = Wyświetl statystyki dokumentu i zmień jednostkę zliczania
workspace-status-zoom-tip = Dostosuj powiększenie
workspace-stdin-read-failed = Nie udało się odczytać standardowego wejścia: { $error }
workspace-stdin-title = Standardowe wejście
workspace-stdin-truncated = Odczytano tylko pierwsze { $size } MB ze standardowego wejścia
workspace-template-create-failed = Nie udało się utworzyć notatki z szablonu: { $error }
workspace-template-folder-create-failed = Nie udało się utworzyć folderu szablonów: { $error }
workspace-template-folder-created = Utworzono folder szablonów: { $path }
workspace-template-folder-not-dir = Ścieżka szablonów nie wskazuje folderu: { $path }
workspace-template-folder-outside = Ścieżka do folderu szablonów prowadzi poza obszar roboczy.
workspace-template-folder-ready = Folder szablonów jest gotowy: { $path }
workspace-template-invalid-position = Przed wstawieniem szablonu umieść kursor w tekście lub jednej komórce.
workspace-template-merge-failed = Nie udało się scalić właściwości YAML. Sprawdź właściwości notatki i szablonu. Niczego nie wstawiono.
workspace-template-no-active-doc = Przed wstawieniem szablonu otwórz notatkę, którą można edytować.
workspace-template-no-change = Szablon nie zawiera tekstu ani nowych właściwości. Notatka bez zmian.
workspace-template-no-workspace = Otwórz folder obszaru roboczego, aby używać szablonów.
workspace-template-read-failed = Nie udało się odczytać szablonu: { $error }
workspace-template-read-invalid = Szablon musi być zwykłym plikiem. Dowiązania symboliczne są pomijane.
workspace-template-readonly-doc = Bieżący dokument jest tylko do odczytu.
workspace-template-save-failed = Nie udało się zapisać szablonu: { $error }
workspace-template-saved = Zapisano szablon w { $path }
workspace-template-scan-failed = Nie udało się odczytać folderu szablonów: { $error }
workspace-template-scan-incomplete = Przerwano skanowanie szablonów (pominięto: { $skipped })
workspace-template-scan-skipped = Pominięte nieczytelne lub nieobsługiwane wpisy szablonów: { $skipped }
workspace-template-scan-truncated = Osiągnięto limit skanowania szablonów. Niektóre pliki zostały pominięte.
workspace-template-too-large = Szablon przekracza limit rozmiaru 1 MiB.
workspace-terminal-app-fallback = Terminal
workspace-tip-add-view = Nowy widok
workspace-tip-all-tabs = Wszystkie karty
workspace-tip-clear = Wyczyść
workspace-tip-close-tab = Zamknij kartę
workspace-tip-collapse = Zwiń
workspace-tip-collapse-unchanged = Zwiń
workspace-tip-copy-path = Kopiuj ścieżkę
workspace-tip-diff-inline = W jednej kolumnie
workspace-tip-diff-side-by-side = Obok siebie
workspace-tip-expand = Rozwiń
workspace-tip-expand-unchanged = Rozwiń
workspace-tip-filter-toggle = Przełącz pasek filtrów
workspace-tip-flat = Płaski
workspace-tip-forget-recent = Usuń z ostatnich
workspace-tip-hide-replace = Ukryj zamianę
workspace-tip-link-copy = Kopiuj linki
workspace-tip-link-edit = Edytuj link
workspace-tip-link-unlink = Usuń link
workspace-tip-maximize = Maksymalizuj
workspace-tip-menu = Menu
workspace-tip-more = Więcej
workspace-tip-new-menu = Nowy…
workspace-tip-new-note = Nowa notatka
workspace-tip-next-change = Następna zmiana
workspace-tip-open-file = Otwórz plik
workspace-tip-pdf-thumbnails = Miniatury
workspace-tip-previous-change = Poprzednia zmiana
workspace-tip-quick-preview = Przełącz podgląd
workspace-tip-readonly = Tylko do odczytu
workspace-tip-replace = Zamień
workspace-tip-restore = Przywróć
workspace-tip-right-sidebar-hide = Ukryj prawy panel
workspace-tip-right-sidebar-show = Pokaż prawy panel
workspace-tip-search = Szukaj
workspace-tip-settings = Ustawienia
workspace-tip-sort = Sortowanie i wyświetlanie
workspace-tip-terminal-hide = Ukryj terminal
workspace-tip-terminal-show = Terminal
workspace-tip-tree = Drzewo
workspace-tip-viewer-fit = Dopasuj do okna
workspace-tip-viewer-next = Następny obraz
workspace-tip-viewer-prev = Poprzedni obraz
workspace-tip-zoom-reset = Przywróć powiększenie
workspace-tree-cannot-copy = Tego elementu nie można skopiować
workspace-tree-cannot-move = Tego elementu nie można przenieść
workspace-tree-cannot-rename = Nie można zmienić nazwy tego elementu
workspace-tree-copy-canceled = Kopiowanie anulowane
workspace-tree-copy-failed = Nie udało się skopiować „{ $name }”: { $error }
workspace-tree-copy-into-itself = Nie można skopiować elementu do niego samego
workspace-tree-copy-retained = Kopia została zapisana w { $path }. Nie udało się dokończyć przenoszenia oryginału do Kosza. Sprawdź obie lokalizacje. { $error }
workspace-tree-copying-file = Kopiowanie „{ $name }”… { $done } z { $total }
workspace-tree-copying-folder = Kopiowanie „{ $name }”… skopiowano: { $done }
workspace-tree-create-placeholder = Nazwa (użyj /, aby utworzyć podfoldery)
workspace-tree-created-order = Sortuj według daty utworzenia
workspace-tree-dont-ask = Nie pytaj ponownie
workspace-tree-drag-copy = Kopiuj { $name }
workspace-tree-drag-items =
    { $count ->
        [one] { $count } element
        [few] { $count } elementy
        [many] { $count } elementów
       *[other] { $count } elementu
    }
workspace-tree-empty = Ten folder jest pusty
workspace-tree-empty-hint = Kliknij dwukrotnie tutaj, aby utworzyć plik
workspace-tree-expand-limit = Zbyt wiele folderów. Rozwinięto tylko pierwsze { $count }.
workspace-tree-hide-code-config = Ukryj pliki kodu i konfiguracji
workspace-tree-invalid-name = Nieprawidłowa nazwa
workspace-tree-modified-order = Data modyfikacji (najnowsze na górze)
workspace-tree-move = Przenieś
workspace-tree-move-confirm-many =
    { $count ->
        [one] Przenieść { $count } element do „{ $folder }”?
        [few] Przenieść { $count } elementy do „{ $folder }”?
        [many] Przenieść { $count } elementów do „{ $folder }”?
       *[other] Przenieść { $count } elementu do „{ $folder }”?
    }
workspace-tree-move-confirm-one = Przenieść „{ $name }” do „{ $folder }”?
workspace-tree-move-failed = Nie udało się przenieść „{ $name }”: { $error }
workspace-tree-move-into-itself = Nie można przenieść elementu do niego samego
workspace-tree-name-ascending = Nazwa · od A do Z
workspace-tree-name-descending = Nazwa · od Z do A
workspace-tree-name-taken = Element o tej nazwie już istnieje
workspace-tree-name-taken-in = „{ $folder }” zawiera już element o tej nazwie
workspace-tree-open-folder-hint = Otwórz folder
workspace-tree-open-folder-hint-key = { $key }, aby otworzyć folder
workspace-tree-open-hint = Otwórz plik lub folder
workspace-tree-open-hint-key = { $key }, aby otworzyć plik lub folder
workspace-tree-rename-button = Zmień nazwę
workspace-tree-rename-file-title = Zmień nazwę pliku
workspace-tree-rename-folder-title = Zmień nazwę folderu
workspace-tree-rename-label = Nazwa
workspace-tree-rename-placeholder = Nowa nazwa
workspace-tree-respect-gitignore = Uwzględniaj .gitignore
workspace-tree-show-hidden = Pokaż ukryte pliki
workspace-tree-target-outside = Miejsce docelowe nie znajduje się w bieżącym folderze
workspace-tree-tool-collapse-all = Zwiń wszystko
workspace-tree-tool-locate = Zlokalizuj
workspace-tree-tool-new-file = Nowy plik
workspace-tree-tool-new-folder = Nowy folder
workspace-tree-tool-refresh = Odśwież
workspace-unpin = Odepnij obszar roboczy
workspace-watch-limit = „{ $name }” zawiera zbyt wiele folderów do śledzenia na żywo i aktualizuje się po powrocie do okna; zwiększ wartość fs.inotify.max_user_watches w dystrybucji
catalog-discover-tab = Przeglądaj
catalog-installed-empty = Nie zainstalowano jeszcze żadnych rozszerzeń. Przejrzyj kartę Odkrywaj lub zainstaluj pakiet lokalny.
common-trash-unsaved = Zapisz niezapisane dokumenty w tej lokalizacji przed jej usunięciem.
editor-disk-copy-invalid = Nie udało się zweryfikować kopii w „{ $path }”. Twój szkic jest nadal otwarty. { $error }
editor-disk-copy-pending = Zapisano kopię w „{ $path }”. Szkic lub wersja na dysku uległy zmianie, więc plik nie został przeładowany.
editor-disk-copy-reload-failed = Zapisano kopię w „{ $path }”. Nie udało się przeładować pliku. { $error }
editor-disk-lossy = Dekodowanie spowodowałoby utratę danych. Edytor zachował poprzedni tekst.
editor-disk-not-file = Ścieżka wskazuje teraz na katalog, dowiązanie lub inny plik specjalny
editor-disk-offline = Pobierz plik z chmury i spróbuj ponownie
editor-disk-open-copy = Otwórz kopię
editor-disk-recovered-draft = Załadowano plik z dysku. Cofnięcie nie jest dostępne. Twój szkic zapisano w „{ $path }”
editor-disk-recovered-original = Zapisano zmiany. Poprzedni plik jest dostępny w „{ $path }”
editor-disk-review-backup-hint = Utwórz kopię szkicu, otwórz tylko do odczytu
editor-disk-review-both-hint = Zachowaj oryginał i zapisz szkic osobno
editor-disk-review-busy = Przetwarzanie…
editor-disk-review-close = Zamknij porównanie
editor-disk-review-deleted = Plik usunięto z dysku. Twój szkic nadal znajduje się w oryginalnej karcie.
editor-disk-review-disk-short = Na dysku
editor-disk-review-draft-changed = Szkic zmieniony
editor-disk-review-draft-short = Mój szkic
editor-disk-review-finished = Plik zamknięty lub konflikt rozwiązany
editor-disk-review-later = Zdecyduj później
editor-disk-review-mine = Zachowaj moje zmiany
editor-disk-review-mine-hint = Nadpisz wersję na dysku przy następnym zapisie
editor-disk-review-refresh = Porównaj ponownie
editor-disk-review-stale = Plik zmieniony na dysku
editor-disk-review-use-hint = Zastąp szkic. Możesz to cofnąć.
editor-image-folder-unsafe = Nie można tu zapisać obrazów. Sprawdź lokalizację i granice obszaru roboczego.
editor-image-prompt-hint = ↵ Zapisz · Esc Anuluj
editor-image-prompt-invalid = Wpisz poprawną nazwę pliku bez ścieżki
editor-image-prompt-stale = Notatka lub miejsce docelowe uległy zmianie. Wklej obraz ponownie.
editor-image-prompt-title = Nazwa obrazu
editor-remote-save-unconfirmed = Zdalny zapis nie został potwierdzony. Sprawdź plik na serwerze przed ponowną próbą lub zapisz kopię.
editor-remote-save-unsupported = Serwer nie może zweryfikować wersji plików. Połącz się ponownie ze zaktualizowanym serwerem lub zapisz kopię.
markdown-guide-baseline = Linia bazowa od góry
markdown-guide-blank = Pusty akapit
markdown-guide-body = Wiersz tekstu
markdown-guide-cell = Odstęp komórki ↑ ↓
markdown-guide-detail = Szczegóły
markdown-guide-gap = Rzeczywiste odstępy ↑ ↓
markdown-guide-indent = Wcięcie
markdown-guide-inner = Wewnętrzny odstęp ↑ ↓
markdown-guide-line = Wysokość wiersza
markdown-guide-list-gap = Odstęp listy
markdown-guide-margin = Marginesy ↑ ↓
markdown-guide-row = Wiersz tabeli
markdown-guide-space = Odstęp bloku
plugin-active-badge = Aktywny
plugin-asset-style-overlays = Nakładki stylów
plugin-edit-manifest = Edytuj plugin.json
plugin-edit-resource = Edytuj plik stylu
plugin-icons-applied = Motyw ikon · { $name }
plugin-theme-applied = Zmieniono motyw na { $name }
plugin-use-icons = Użyj ikon
plugin-use-theme = Użyj motywu
preview-code-copy = Kopiuj kod
preview-mermaid-preview = Podgląd diagramu
preview-remote-image-failed = Obraz niedostępny
preview-remote-image-loading = Ładowanie obrazu…
preview-remote-image-off = Zdalne obrazy wyłączone
preview-remote-image-retry = Ponów
preview-remote-image-settings = Ustawienia
preview-source-split-side = Obok siebie
preview-source-split-stack = Góra i dół
settings-about-contact = Kontakt
settings-about-contact-copied = Skopiowano kontaktowy adres e-mail { $email }
settings-about-copyright = © 2026 Plinth · GPL-3.0-or-later
settings-about-diagnostics = Diagnostyka
settings-about-docs-short = Dokumentacja
settings-about-feedback = Opinie
settings-about-friends = Polecane
settings-about-github = GitHub
settings-about-links = Linki
settings-about-privacy-short = Prywatność
settings-about-winc-desc = Natywny edytor kodu
settings-advanced-entry = Zaawansowane i diagnostyka
settings-advanced-entry-desc = Moduł terminala, narzędzia deweloperskie, ostrzeżenia i dzienniki
settings-check-updates-desc = Gdy jest to obsługiwane, Plinth pobiera i weryfikuje aktualizacje w tle oraz instaluje je przy zamykaniu. Nie uruchamia się ponownie automatycznie.
settings-clean-recovery = Wyczyść kopie odzyskiwania
settings-clean-recovery-desc = Przejrzyj kopie starsze niż 30 dni i zachowaj najnowszą wersję dla każdego źródła
settings-demo-image-confirm = Enter, aby zapisać
settings-demo-image-inserted = Wstawiono
settings-demo-image-paste = Wklej obraz
settings-file-recovery-folder = Kopie odzyskiwania plików
settings-file-recovery-folder-desc = Zobacz oryginały zapisane przed nadpisaniem oraz szkice, których nie można przywrócić przez Cofnij
settings-font-cjk = Chiński, japoński i koreański
settings-font-filter-french = Francuski
settings-font-hk = Chiński tradycyjny (Hongkong)
settings-font-inherited = Własna czcionka
settings-font-manage-library = Ustawienia zaawansowane…
settings-font-picker-search-placeholder = Szukaj czcionki…
settings-font-transfer-failed = Pobieranie nie powiodło się · Ponów
settings-font-western = Angielski (łaciński)
settings-image-alt = Tekst alternatywny
settings-image-alt-empty = Pusty
settings-image-alt-name = Nazwa pliku
settings-image-apply-scope = Zastosuj
settings-image-ask-name = Pytaj o nazwę przy wklejaniu obrazu
settings-image-cancel-scope = Anuluj zmianę
settings-image-custom = Folder niestandardowy
settings-image-custom-desc = Wpisz ścieżkę bezwzględną lub zacznij od ../
settings-image-custom-invalid = Użyj ścieżki bezwzględnej lub zacznij od ../
settings-image-custom-project-desc = Wybierz ścieżkę w tym obszarze roboczym. Użyj ../, aby przejść folder wyżej.
settings-image-details = Nazewnictwo i linki
settings-image-document = Folder dokumentu
settings-image-document-folder = Podfolder dokumentu
settings-image-folder-invalid = Wpisz nazwę podfolderu
settings-image-global-desc = Dostosuj dla tego obszaru roboczego…
settings-image-insertion = Wstawianie
settings-image-link-preview = Przykład wklejania
settings-image-links = Format linków
settings-image-location = Zapisuj obrazy w
settings-image-pick-document = Wybierz podfolder w folderze bieżącej notatki.
settings-image-pick-invalid = Tego folderu nie można przedstawić jako ścieżki obrazu.
settings-image-pick-manual = Wpisz ścieżkę ręcznie albo otwórz lokalną notatkę lub obszar roboczy, aby przeglądać.
settings-image-pick-workspace = Wybierz folder w bieżącym obszarze roboczym.
settings-image-preview-incomplete = Wpisz poprawny folder
settings-image-restore-scope = Przywróć domyślne globalne…
settings-image-save-preview = Lokalizacja pliku
settings-image-scope = Zakres
settings-image-scope-changed = Obszar roboczy uległ zmianie. Spróbuj ponownie.
settings-image-syntax = Wstaw jako
settings-image-workspace = Katalog główny obszaru roboczego
settings-image-workspace-controlled = Zarządzane przez ten obszar roboczy.
settings-image-workspace-folder = Podfolder obszaru roboczego
settings-image-workspace-name = Edytujesz szablon nazwy dla obszaru roboczego. Wyczyść go, aby użyć ustawienia globalnego.
settings-markdown-layout-guides = Linijki układu Markdown
settings-markdown-layout-guides-desc =
    Zastępuje panel wydajności. Najedź lub pisz, aby zobaczyć wysokości bloków i wierszy. Przytrzymaj { $platform ->
        [macos] Option
       *[other] Alt
    }, aby sprawdzić odstępy, marginesy wewnętrzne i linie bazowe.
settings-motion-entry = Ruch i animacje
settings-motion-entry-desc = Główny przełącznik i poszczególne animacje interfejsu
settings-motion-summary-custom = Niestandardowe
settings-motion-summary-off = Wył.
settings-motion-summary-on = Włączone
settings-open-recovery = Otwórz folder…
settings-quick-look = Szybki przegląd w Finderze
settings-quick-look-desc = Naciśnij Spację w Finderze, aby podejrzeć Markdown bez otwierania edytora
settings-quick-look-disabled = Szybki przegląd Plinth jest wyłączony. Włącz go w Ustawieniach systemowych.
settings-quick-look-guide = W Ustawieniach systemowych znajdź Szybki przegląd w sekcji Rozszerzenia według kategorii i włącz Plinth. Zaznacz przykład i naciśnij Spację. Szukaj napisu „Plinth” nad nagłówkiem. „Otwórz w Plinth” oznacza tylko domyślny edytor.
settings-quick-look-manage = Zarządzaj…
settings-quick-look-missing = Szybki przegląd Plinth jest niedostępny. Otwórz pełną aplikację z folderu Aplikacje i spróbuj ponownie.
settings-quick-look-open = Ustawienia systemowe
settings-quick-look-peers = Inne zarejestrowane podglądy Markdown obejmują: { $names }. Aby przełączyć, spróbuj wyłączać po jednym kolidującym rozszerzeniu i testuj ponownie. Może to wpłynąć na inne typy plików.
settings-quick-look-registered = Szybki przegląd Plinth jest zarejestrowany. Finder wybiera rozszerzenie podglądu niezależnie od domyślnego edytora.
settings-quick-look-test = Pokaż przykład w Finderze
settings-quick-look-unknown = Nie udało się sprawdzić zarejestrowanych rozszerzeń. Sprawdź Szybki przegląd w Ustawieniach systemowych.
settings-recovery-busy = Spróbuj ponownie po zakończeniu synchronizacji lub sprawdzania kopii odzyskiwania
settings-recovery-changed = Folder odzyskiwania uległ zmianie. Sprawdź ponownie.
settings-recovery-confirm = Przenieść { $count } starych kopii odzyskiwania do Kosza?
settings-recovery-detail = Kwalifikują się tylko kopie starsze niż 30 dni, które mają nowszą wersję. Kopie w starszych formatach, zaszyfrowane kopie synchronizacji oraz pliki o zmienionej zawartości są zachowywane.
settings-recovery-error = Nie można uzyskać dostępu do kopii odzyskiwania. { $error }
settings-recovery-none = Żadne stare kopie nie kwalifikują się do wyczyszczenia
settings-recovery-summary = Przeniesiono do Kosza: { $moved }. Pominięto otwarte, zmienione lub niemożliwe do zweryfikowania kopie: { $skipped }. Nie udało się przenieść: { $failed }.
settings-recovery-trash = Przenieś do Kosza
settings-review-recovery = Przejrzyj kopie…
settings-save-on-switch = Zapisz przy przełączaniu
settings-save-on-switch-desc = Zapisz bieżący plik przed przełączeniem na inny
settings-section-icons = Ikony
settings-section-tabs = Karty i komponenty
settings-status-bar-entry = Pasek stanu
settings-status-bar-entry-desc = Widoczność, jednostka liczby słów, czas czytania i automatyczne przyciemnianie
settings-studio-bullet-diamond = Romb
settings-studio-bullet-none = Brak
settings-studio-bullet-ring = Pierścień
settings-sync-recovery-folder = Kopie odzyskiwania synchronizacji
settings-sync-recovery-folder-desc = Zobacz lokalne kopie zapisane przed zastąpieniem lub usunięciem plików przez synchronizację
settings-theme-edit-file-btn = Edytuj kod źródłowy motywu
settings-theme-option = Opcja motywu
settings-trim-trailing = Usuwaj spacje na końcu wiersza
settings-trim-trailing-desc = Zachowaj dwie spacje używane do łamania wierszy w Markdown
settings-update-channel-busy = Trwa aktualizacja. Poczekaj na jej zakończenie, aby zmienić kanał.
settings-update-channel-ready = Aktualizacja jest gotowa. Uruchom ponownie Plinth, aby ją dokończyć przed zmianą kanału.
sync-deleted = Usunięto lokalnie: { $local } i zdalnie: { $remote }.
sync-expired = Obszar roboczy lub ustawienia synchronizacji uległy zmianie. Sprawdź ponownie stan synchronizacji.
sync-git-root-required = Synchronizacja Git obejmuje całe repozytorium. Otwórz katalog główny drzewa roboczego Git jako obszar roboczy.
sync-pending = Synchronizacja niepełna. Przesłano: { $up }, pobrano: { $down }, scalono: { $merged }. Oczekujące: { $pending }, pominięte symbole zastępcze: { $placeholders }, konflikty nazw: { $collisions }, kopie konfliktu: { $conflicts }.
sync-private-state-blocked = Ten folder pokrywa się z prywatnymi danymi odzyskiwania lub rejestrami synchronizacji Plinth. Wybierz inny obszar roboczy.
sync-recovery = Lokalna kopia odzyskiwania w { $path }
sync-unsaved = Rozwiąż niezapisane zmiany lub poczekaj na zakończenie zapisu przed synchronizacją. { $name }
workspace-backup-unavailable = Kopia zapasowa szkicu jest niedostępna. Pozostaw kartę otwartą i spróbuj zapisać kopię.
workspace-icloud-upload-issue = iCloud nie mógł przesłać pliku „{ $name }”. Sprawdź jego stan w Finderze.
workspace-search-dialog-attachments = Załączniki
workspace-search-dialog-documents = Dokumenty
workspace-search-dialog-indexing = Indeksowanie treści…
workspace-search-dialog-only-attachments = Załączniki
workspace-search-dialog-only-documents = Dokumenty
workspace-search-dialog-other = Inne
workspace-search-dialog-partial = Częściowy indeks treści
workspace-search-dialog-placeholder-body = Szukaj w treści dokumentów…
workspace-search-dialog-preview-empty = Brak podglądu tekstu dla tego pliku
workspace-search-dialog-show-all = Pokaż wszystko
workspace-switch-folder-changed = Folder docelowy uległ zmianie. Bieżące okno pozostało otwarte.
workspace-update-downloading = Pobieranie
workspace-update-restart-failed = Nie udało się uruchomić ponownie. Spróbuj ponownie później lub zamknij Plinth, aby dokończyć aktualizację.
workspace-update-restart-tip = Uruchom ponownie, aby dokończyć aktualizację · v{ $version }
workspace-update-restarting = Przygotowywanie do ponownego uruchomienia…
workspace-update-save-first = Rozwiąż niezapisane zmiany lub konflikty plików w „{ $name }” przed ponownym uruchomieniem.

catalog-address-blocked = Plinth zatrzymał pobieranie, ponieważ domena GitHub wskazuje na niepubliczny adres. Sprawdź ustawienia Fake IP lub DNS serwera proxy. Możesz też zaimportować plik ZIP w sekcji Rozszerzenia → Dodaj rozszerzenie.
catalog-categories = Wszystkie kategorie
catalog-details = Szczegóły
catalog-preview = Podgląd
catalog-readme = README
catalog-readme-error = Nie można wczytać pliku README repozytorium. Sprawdź połączenie lub spróbuj ponownie później.
catalog-readme-loading = Wczytywanie pliku README…
host-insert-format = Nieobsługiwany format. Użyj PNG lub JPEG.
host-insert-ignored = Obraz wykluczony. Sprawdź reguły wykluczania.
host-insert-outside = Obraz poza zakresem. Skopiuj go do folderu notatki.
host-insert-size = Obraz przekracza 20 MiB. Zmniejsz rozmiar pliku.
host-insert-unavailable = Nie można odczytać obrazu. Sprawdź plik lokalny.
plugin-add = Dodaj rozszerzenie
preview-remote-image-address = Adres zablokowany
preview-remote-image-denied = Odmowa dostępu
preview-remote-image-missing = Nie znaleziono obrazu
preview-remote-image-proxy = Sprawdź proxy
preview-remote-image-size = Ponad 20 MB
settings-typography-entry = Typografia i inne czcionki
upload-image-insert-credential = Dane logowania niedostępne
upload-image-insert-rejected = Odrzucono przesyłanie
upload-image-insert-transport = Sprawdź połączenie
upload-image-insert-unavailable = Usługa przesyłania niedostępna
upload-image-progress = Przesyłanie…
workspace-replace-all-warning-closed = Przed zapisem na dysku zostanie utworzona migawka w lokalnej historii wersji. Tych zmian nie można cofnąć w edytorze.
