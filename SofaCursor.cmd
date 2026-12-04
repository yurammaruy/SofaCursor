@echo off
rem SofaCursor 1.1.0 - (c) 2026 yurammaruy - https://github.com/yurammaruy/SofaCursor
rem Arquivo protegido: qualquer alteracao no programa impede a execucao.
setlocal EnableExtensions DisableDelayedExpansion
title SofaCursor
set "SELO=3916F04174F8D236913B85C522C3743480F542B7687AA862E77581012262D10E"

set "PASTA=%LOCALAPPDATA%\SofaCursor"
set "SCRIPT=%PASTA%\controle_mouse.py"
set "PADRAO=%PASTA%\padrao.json"
set "PYVER=3.13.17"
set "PYURL=https://www.python.org/ftp/python/%PYVER%/python-%PYVER%-amd64.exe"
set "PYSETUP=%TEMP%\python-%PYVER%-amd64.exe"
set "PY="

if not exist "%PASTA%" mkdir "%PASTA%"

echo Procurando o Python...
call :procurar
if defined PY goto extrair

echo Python nao encontrado. Baixando a versao %PYVER% de python.org...
powershell -NoProfile -Command "$ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -UseBasicParsing -Uri $env:PYURL -OutFile $env:PYSETUP -ErrorAction Stop } catch { Write-Host $_; exit 1 }"
if errorlevel 1 goto erro_download

echo Verificando a assinatura do instalador...
powershell -NoProfile -Command "$s=Get-AuthenticodeSignature $env:PYSETUP; if ($s.Status -ne 'Valid' -or $s.SignerCertificate.Subject -notmatch 'Python Software Foundation') { exit 1 }"
if errorlevel 1 goto erro_assinatura

echo Instalando o Python (apenas para o seu usuario). Aguarde alguns minutos...
start /wait "" "%PYSETUP%" /passive InstallAllUsers=0 PrependPath=0 Include_test=0 Include_tcltk=1 Include_launcher=0
del "%PYSETUP%" >nul 2>&1
call :procurar
if not defined PY goto erro_instalacao

:extrair
echo Preparando o programa...
set "SELF=%~f0"
powershell -NoProfile -Command "$u0=New-Object Text.UTF8Encoding $false; $c='#CON'+'FIG#'; $p='#PY'+'THON#'; $t=[IO.File]::ReadAllText($env:SELF,[Text.Encoding]::UTF8); $i=$t.IndexOf($c); $j=$t.IndexOf($p); if ($i -lt 0 -or $j -lt $i) { exit 2 }; $d=$t.Substring($i).Replace([string][char]13,''); $h=[BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($u0.GetBytes($d))).Replace('-',''); if ($h -ne $env:SELO) { exit 2 }; $u=New-Object Text.UTF8Encoding $false; try { [IO.File]::WriteAllText($env:PADRAO,$t.Substring($i+$c.Length,$j-$i-$c.Length),$u); [IO.File]::WriteAllText($env:SCRIPT,$t.Substring($j),$u) } catch { exit 1 }"
if errorlevel 2 goto erro_selo
if errorlevel 1 goto erro_extrair

set "PYW=%PY:python.exe=pythonw.exe%"
if not exist "%PYW%" set "PYW=%PY%"
start "" "%PYW%" "%SCRIPT%"
exit /b 0

:procurar
for /f "delims=" %%P in ('py -3 -c "import sys;print(sys.executable)" 2^>nul') do call :testar "%%P"
for /f "delims=" %%P in ('where python 2^>nul') do call :testar "%%P"
call :testar "%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
exit /b 0

:testar
if defined PY exit /b 0
if not exist "%~1" exit /b 0
"%~1" -c "import sys,tkinter;sys.exit(0 if sys.version_info>=(3,8) else 1)" >nul 2>&1
if not errorlevel 1 set "PY=%~1"
exit /b 0

:erro_download
echo ERRO: nao foi possivel baixar o Python. Verifique a internet.
goto fim_erro
:erro_assinatura
echo ERRO: a assinatura do instalador nao e valida. Instalacao cancelada.
del "%PYSETUP%" >nul 2>&1
goto fim_erro
:erro_instalacao
echo ERRO: o Python nao foi instalado corretamente.
goto fim_erro
:erro_selo
echo ERRO: este arquivo foi alterado ou esta incompleto e nao sera executado.
echo Baixe a versao oficial em https://github.com/yurammaruy/SofaCursor/releases
goto fim_erro
:erro_extrair
echo ERRO: nao foi possivel preparar o programa.
:fim_erro
pause
exit /b 1

#CONFIG#
{
 "versao": 1,
 "opcoes": {
  "velocidade": 1000,
  "zona_morta": 18,
  "curva": 2.0,
  "fator_setas": 35,
  "escala": 100,
  "som": true,
  "travar_clique": false,
  "limiar_gatilho": 12,
  "rolagem": 8,
  "aparencia": "claro",
  "pausar_em_jogos": true,
  "idioma": "pt"
 },
 "limites": {
  "velocidade": [
   200,
   2500
  ],
  "zona_morta": [
   5,
   50
  ],
  "curva": [
   1.0,
   3.0
  ],
  "fator_setas": [
   10,
   100
  ],
  "escala": [
   75,
   200
  ],
  "limiar_gatilho": [
   5,
   90
  ],
  "rolagem": [
   1,
   30
  ]
 },
 "perfis": {
  "xinput": {
   "esquerdo": [
    5
   ],
   "direito": [
    6
   ],
   "alternar": [
    7,
    8
   ]
  },
  "generico": {
   "esquerdo": [
    5
   ],
   "direito": [
    6
   ],
   "alternar": [
    9,
    10
   ]
  }
 },
 "nomes": {
  "xinput": {
   "1": "A",
   "2": "B",
   "3": "X",
   "4": "Y",
   "5": "LB (L1)",
   "6": "RB (R1)",
   "7": "SELECT (BACK)",
   "8": "START",
   "9": "L3",
   "10": "R3",
   "11": "LT (L2)",
   "12": "RT (R2)"
  },
  "generico": {}
 },
 "temas": {
  "claro": {
   "fundo": "#fbfbfd",
   "cartao": "#ffffff",
   "texto": "#27313d",
   "suave": "#55606e",
   "borda": "#7f8591",
   "destaque": "#2a62b8",
   "ligado": "#2a62b8",
   "desligado": "#5f6875",
   "sobre": "#ffffff",
   "linha": "#dcdfe6",
   "ok": "#00a651"
  },
  "escuro": {
   "fundo": "#1c1f26",
   "cartao": "#272b35",
   "texto": "#eef0f5",
   "suave": "#bcc3d1",
   "borda": "#858da0",
   "destaque": "#a5c4ff",
   "ligado": "#9cc3ff",
   "desligado": "#c3c9d6",
   "sobre": "#171a21",
   "linha": "#3d4352",
   "ok": "#4cd98a"
  },
  "alto_contraste": {
   "fundo": "#000000",
   "cartao": "#000000",
   "texto": "#ffffff",
   "suave": "#ffffff",
   "borda": "#ffffff",
   "destaque": "#ffff00",
   "ligado": "#00ff66",
   "desligado": "#ffff00",
   "sobre": "#000000",
   "linha": "#ffffff",
   "ok": "#00ff66"
  }
 },
 "jogos": {
  "pastas": [
   "\\steamapps\\common\\",
   "\\epic games\\",
   "\\xboxgames\\",
   "\\riot games\\",
   "\\gog galaxy\\games\\",
   "\\ea games\\",
   "\\ubisoft game launcher\\games\\",
   "\\rockstar games\\",
   "\\roblox\\versions\\"
  ],
  "lojas": [
   "\\epic games\\launcher\\",
   "\\riot client\\",
   "\\rockstar games\\launcher\\",
   "\\steamapps\\common\\wallpaper_engine\\"
  ],
  "ignorar": [
   "explorer.exe",
   "chrome.exe",
   "msedge.exe",
   "firefox.exe",
   "opera.exe",
   "brave.exe",
   "vivaldi.exe",
   "vlc.exe",
   "mpc-hc64.exe",
   "potplayermini64.exe",
   "wmplayer.exe",
   "powerpnt.exe",
   "applicationframehost.exe",
   "searchhost.exe",
   "shellexperiencehost.exe",
   "startmenuexperiencehost.exe",
   "lockapp.exe",
   "mstsc.exe"
  ],
  "classes_ignoradas": [
   "Progman",
   "WorkerW",
   "Shell_TrayWnd"
  ]
 },
 "ordem_idiomas": [
  "pt",
  "en",
  "es",
  "fr",
  "it",
  "de",
  "ru",
  "zh",
  "ja"
 ],
 "idiomas": [
  [
   "pt",
   "Português"
  ],
  [
   "en",
   "English"
  ],
  [
   "es",
   "Español"
  ],
  [
   "fr",
   "Français"
  ],
  [
   "it",
   "Italiano"
  ],
  [
   "de",
   "Deutsch"
  ],
  [
   "ru",
   "Русский"
  ],
  [
   "zh",
   "中文（普通话）"
  ],
  [
   "ja",
   "日本語"
  ]
 ],
 "textos": {
  "Início": [
   "Home",
   "Inicio",
   "Accueil",
   "Home",
   "Start",
   "Главная",
   "主页",
   "ホーム"
  ],
  "Botões": [
   "Buttons",
   "Botones",
   "Boutons",
   "Pulsanti",
   "Tasten",
   "Кнопки",
   "按键",
   "ボタン"
  ],
  "Ajustes": [
   "Settings",
   "Ajustes",
   "Réglages",
   "Opzioni",
   "Optionen",
   "Настройки",
   "设置",
   "設定"
  ],
  "Ajuda": [
   "Help",
   "Ayuda",
   "Aide",
   "Guida",
   "Hilfe",
   "Помощь",
   "帮助",
   "ヘルプ"
  ],
  "‹ Voltar": [
   "‹ Back",
   "‹ Volver",
   "‹ Retour",
   "‹ Indietro",
   "‹ Zurück",
   "‹ Назад",
   "‹ 返回",
   "‹ 戻る"
  ],
  "Ligar": [
   "Turn on",
   "Activar",
   "Activer",
   "Attiva",
   "Starten",
   "Включить",
   "开启",
   "オンにする"
  ],
  "Desligar": [
   "Turn off",
   "Desactivar",
   "Désactiver",
   "Disattiva",
   "Stoppen",
   "Выключить",
   "关闭",
   "オフにする"
  ],
  "Mouse pelo controle ligado": [
   "Controller mouse is on",
   "Ratón con mando activado",
   "Souris manette activée",
   "Mouse da controller attivo",
   "Controller-Maus ist an",
   "Мышь с геймпада включена",
   "手柄鼠标已开启",
   "コントローラーマウス：オン"
  ],
  "Mouse pelo controle desligado": [
   "Controller mouse is off",
   "Ratón con mando desactivado",
   "Souris manette désactivée",
   "Mouse da controller spento",
   "Controller-Maus ist aus",
   "Мышь с геймпада выключена",
   "手柄鼠标已关闭",
   "コントローラーマウス：オフ"
  ],
  "Atalho: {} ou START + SELECT": [
   "Shortcut: {} or START + SELECT",
   "Atajo: {} o START + SELECT",
   "Raccourci : {} ou START + SELECT",
   "Scorciatoia: {} o START + SELECT",
   "Kürzel: {} oder START + SELECT",
   "Клавиши: {} или START + SELECT",
   "快捷键：{} 或 START + SELECT",
   "ショートカット：{} または START + SELECT"
  ],
  "Desligar ao entrar em jogos": [
   "Turn off when a game starts",
   "Desactivar al entrar en juegos",
   "Désactiver en entrant dans un jeu",
   "Disattiva quando entri in un gioco",
   "Bei Spielen ausschalten",
   "Выключать при запуске игр",
   "进入游戏时自动关闭",
   "ゲーム開始時にオフ"
  ],
  "{} conectado": [
   "{} connected",
   "{} conectado",
   "{} connecté",
   "{} collegato",
   "{} verbunden",
   "{}: подключён",
   "{} 已连接",
   "{} 接続中"
  ],
  "Nenhum controle conectado": [
   "No controller connected",
   "Ningún mando conectado",
   "Aucune manette connectée",
   "Nessun controller collegato",
   "Kein Controller verbunden",
   "Геймпад не подключён",
   "未连接手柄",
   "コントローラー未接続"
  ],
  "PlayStation / genérico": [
   "PlayStation / generic",
   "PlayStation / genérico",
   "PlayStation / générique",
   "PlayStation / generico",
   "PlayStation / generisch",
   "PlayStation / другой",
   "PlayStation / 通用",
   "PlayStation / 汎用"
  ],
  "Apertando: {}": [
   "Pressing: {}",
   "Pulsando: {}",
   "Appui : {}",
   "Premuto: {}",
   "Gedrückt: {}",
   "Нажато: {}",
   "正在按下：{}",
   "押下中：{}"
  ],
  "Botão {}": [
   "Button {}",
   "Botón {}",
   "Bouton {}",
   "Pulsante {}",
   "Taste {}",
   "Кнопка {}",
   "按键 {}",
   "ボタン {}"
  ],
  "Clique esquerdo": [
   "Left click",
   "Clic izquierdo",
   "Clic gauche",
   "Clic sinistro",
   "Linksklick",
   "Левый клик",
   "左键单击",
   "左クリック"
  ],
  "Clique direito": [
   "Right click",
   "Clic derecho",
   "Clic droit",
   "Clic destro",
   "Rechtsklick",
   "Правый клик",
   "右键单击",
   "右クリック"
  ],
  "Alterar": [
   "Change",
   "Cambiar",
   "Modifier",
   "Cambia",
   "Ändern",
   "Изменить",
   "更改",
   "変更"
  ],
  "Cancelar": [
   "Cancel",
   "Cancelar",
   "Annuler",
   "Annulla",
   "Abbrechen",
   "Отмена",
   "取消",
   "キャンセル"
  ],
  "Solte tudo, aperte o botão e solte.": [
   "Release all, press the button, release.",
   "Suelta todo, pulsa el botón y suelta.",
   "Relâchez tout, appuyez puis relâchez.",
   "Rilascia tutto, premi e rilascia.",
   "Alles loslassen, Taste kurz drücken.",
   "Отпустите всё, нажмите и отпустите кнопку.",
   "松开所有键，按下目标键后松开。",
   "全部離してから、ボタンを押して離します。"
  ],
  "Travar o clique para arrastar": [
   "Lock click for dragging",
   "Fijar clic para arrastrar",
   "Verrouiller le clic pour glisser",
   "Blocca il clic per trascinare",
   "Klick zum Ziehen einrasten",
   "Фиксировать клик для перетаскивания",
   "锁定点击以便拖动",
   "ドラッグ用にクリックを固定"
  ],
  "Conecte um controle para ver e trocar os botões.": [
   "Connect a controller to view and change buttons.",
   "Conecta un mando para ver y cambiar botones.",
   "Connectez une manette pour changer les boutons.",
   "Collega un controller per cambiare i pulsanti.",
   "Controller verbinden, um Tasten zu ändern.",
   "Подключите геймпад, чтобы менять кнопки.",
   "连接手柄后即可查看和更改按键。",
   "ボタンを変更するにはコントローラーを接続してください。"
  ],
  "Movimento": [
   "Movement",
   "Movimiento",
   "Mouvement",
   "Movimento",
   "Bewegung",
   "Движение",
   "移动",
   "移動"
  ],
  "Velocidade do cursor": [
   "Cursor speed",
   "Velocidad del cursor",
   "Vitesse du curseur",
   "Velocità del cursore",
   "Zeigergeschwindigkeit",
   "Скорость курсора",
   "光标速度",
   "カーソル速度"
  ],
  "Zona morta do analógico (%)": [
   "Stick dead zone (%)",
   "Zona muerta del stick (%)",
   "Zone morte du stick (%)",
   "Zona morta della levetta (%)",
   "Totzone des Sticks (%)",
   "Мёртвая зона стика (%)",
   "摇杆死区 (%)",
   "スティックのデッドゾーン (%)"
  ],
  "Precisão no centro": [
   "Center precision",
   "Precisión en el centro",
   "Précision au centre",
   "Precisione al centro",
   "Präzision in der Mitte",
   "Точность в центре",
   "中心精度",
   "中心の精密さ"
  ],
  "Velocidade das setas (%)": [
   "D-pad speed (%)",
   "Velocidad de la cruceta (%)",
   "Vitesse de la croix (%)",
   "Velocità della croce (%)",
   "Steuerkreuz-Tempo (%)",
   "Скорость крестовины (%)",
   "方向键速度 (%)",
   "十字キー速度 (%)"
  ],
  "Velocidade da rolagem": [
   "Scroll speed",
   "Velocidad de desplazamiento",
   "Vitesse de défilement",
   "Velocità di scorrimento",
   "Scroll-Tempo",
   "Скорость прокрутки",
   "滚动速度",
   "スクロール速度"
  ],
  "Analógico direito: rolar a página": [
   "Right stick: scroll the page",
   "Stick derecho: desplazar la página",
   "Stick droit : faire défiler la page",
   "Levetta destra: scorri la pagina",
   "Rechter Stick: Seite scrollen",
   "Правый стик: прокрутка страницы",
   "右摇杆：滚动页面",
   "右スティック：ページをスクロール"
  ],
  "Sensibilidade de L2 / R2 (%)": [
   "L2 / R2 threshold (%)",
   "Sensibilidad de L2 / R2 (%)",
   "Sensibilité de L2 / R2 (%)",
   "Sensibilità di L2 / R2 (%)",
   "L2 / R2-Schwelle (%)",
   "Порог L2 / R2 (%)",
   "L2 / R2 触发阈值 (%)",
   "L2 / R2 のしきい値 (%)"
  ],
  "Idioma": [
   "Language",
   "Idioma",
   "Langue",
   "Lingua",
   "Sprache",
   "Язык",
   "语言",
   "言語"
  ],
  "Aparência": [
   "Appearance",
   "Apariencia",
   "Apparence",
   "Aspetto",
   "Darstellung",
   "Оформление",
   "外观",
   "外観"
  ],
  "Claro": [
   "Light",
   "Claro",
   "Clair",
   "Chiaro",
   "Hell",
   "Светлая",
   "浅色",
   "ライト"
  ],
  "Escuro": [
   "Dark",
   "Oscuro",
   "Sombre",
   "Scuro",
   "Dunkel",
   "Тёмная",
   "深色",
   "ダーク"
  ],
  "Contraste": [
   "Contrast",
   "Contraste",
   "Contraste",
   "Contrasto",
   "Kontrast",
   "Контраст",
   "高对比",
   "高コントラスト"
  ],
  "Tamanho: {}%": [
   "Size: {}%",
   "Tamaño: {}%",
   "Taille : {}%",
   "Dimensione: {}%",
   "Größe: {}%",
   "Размер: {}%",
   "大小：{}%",
   "サイズ：{}%"
  ],
  "− Menor": [
   "− Smaller",
   "− Menor",
   "− Plus petit",
   "− Più piccolo",
   "− Kleiner",
   "− Меньше",
   "− 缩小",
   "− 小さく"
  ],
  "+ Maior": [
   "+ Larger",
   "+ Mayor",
   "+ Plus grand",
   "+ Più grande",
   "+ Größer",
   "+ Больше",
   "+ 放大",
   "+ 大きく"
  ],
  "Som ao ligar e desligar": [
   "Sound when turning on and off",
   "Sonido al activar y desactivar",
   "Son à l'activation",
   "Suono all'attivazione",
   "Ton beim Ein- und Ausschalten",
   "Звук при включении и выключении",
   "开关时播放提示音",
   "オン・オフ時に音を鳴らす"
  ],
  "Restaurar padrão": [
   "Restore defaults",
   "Restaurar valores",
   "Réinitialiser",
   "Ripristina predefiniti",
   "Zurücksetzen",
   "Сбросить настройки",
   "恢复默认设置",
   "初期設定に戻す"
  ],
  "No controle": [
   "On the controller",
   "En el mando",
   "Sur la manette",
   "Sul controller",
   "Am Controller",
   "На геймпаде",
   "手柄操作",
   "コントローラー"
  ],
  "No teclado": [
   "On the keyboard",
   "En el teclado",
   "Au clavier",
   "Sulla tastiera",
   "Auf der Tastatur",
   "На клавиатуре",
   "键盘操作",
   "キーボード"
  ],
  "Jogos": [
   "Games",
   "Juegos",
   "Jeux",
   "Giochi",
   "Spiele",
   "Игры",
   "游戏",
   "ゲーム"
  ],
  "Analógico esquerdo ou setas: mover": [
   "Left stick or D-pad: move",
   "Stick izquierdo o cruceta: mover",
   "Stick gauche ou croix : déplacer",
   "Levetta sinistra o croce: muovi",
   "Linker Stick oder Steuerkreuz: bewegen",
   "Левый стик или крестовина: движение",
   "左摇杆或方向键：移动",
   "左スティック・十字キー：移動"
  ],
  "L1: clique esquerdo   R1: clique direito": [
   "L1: left click   R1: right click",
   "L1: clic izquierdo   R1: clic derecho",
   "L1 : clic gauche   R1 : clic droit",
   "L1: clic sinistro   R1: clic destro",
   "L1: Linksklick   R1: Rechtsklick",
   "L1: левый клик   R1: правый клик",
   "L1：左键   R1：右键",
   "L1：左クリック   R1：右クリック"
  ],
  "START + SELECT juntos: ligar e desligar": [
   "START + SELECT together: on / off",
   "START + SELECT a la vez: activar / desactivar",
   "START + SELECT ensemble : activer / désactiver",
   "START + SELECT insieme: attiva / disattiva",
   "START + SELECT zusammen: an / aus",
   "START + SELECT вместе: вкл / выкл",
   "同时按 START + SELECT：开 / 关",
   "START + SELECT 同時押し：オン / オフ"
  ],
  "{}: ligar e desligar (ou START + SELECT no controle)": [
   "{}: on / off (or START + SELECT on the controller)",
   "{}: activar / desactivar (o START + SELECT en el mando)",
   "{} : activer / désactiver (ou START + SELECT)",
   "{}: attiva / disattiva (o START + SELECT)",
   "{}: an / aus (oder START + SELECT)",
   "{}: вкл / выкл (или START + SELECT)",
   "{}：开 / 关（或手柄 START + SELECT）",
   "{}：オン / オフ（または START + SELECT）"
  ],
  "Esc: voltar   Ctrl+0: tamanho 100%": [
   "Esc: back   Ctrl+0: size 100%",
   "Esc: volver   Ctrl+0: tamaño 100%",
   "Échap : retour   Ctrl+0 : taille 100%",
   "Esc: indietro   Ctrl+0: dimensione 100%",
   "Esc: zurück   Strg+0: Größe 100%",
   "Esc: назад   Ctrl+0: размер 100%",
   "Esc：返回   Ctrl+0：大小 100%",
   "Esc：戻る   Ctrl+0：サイズ 100%"
  ],
  "O mouse desliga quando um jogo é detectado. Ao sair, ligue de novo.": [
   "The mouse turns off when a game is detected. Turn it back on after playing.",
   "El ratón se desactiva al detectar un juego. Actívalo de nuevo al salir.",
   "La souris se désactive quand un jeu est détecté. Réactivez-la ensuite.",
   "Il mouse si disattiva quando viene rilevato un gioco. Riattivalo dopo.",
   "Die Maus schaltet sich bei erkannten Spielen aus. Danach wieder starten.",
   "Мышь отключается при запуске игры. После выхода включите снова.",
   "检测到游戏时鼠标功能会关闭，退出后请重新开启。",
   "ゲームを検出するとオフになります。終了後に再びオンにしてください。"
  ],
  "Modo mouse ATIVADO.": [
   "Mouse mode ON.",
   "Modo ratón ACTIVADO.",
   "Mode souris ACTIVÉ.",
   "Modalità mouse ATTIVA.",
   "Mausmodus AN.",
   "Режим мыши ВКЛЮЧЁН.",
   "鼠标模式已开启。",
   "マウスモード：オン"
  ],
  "Modo mouse DESATIVADO.": [
   "Mouse mode OFF.",
   "Modo ratón DESACTIVADO.",
   "Mode souris DÉSACTIVÉ.",
   "Modalità mouse DISATTIVA.",
   "Mausmodus AUS.",
   "Режим мыши ВЫКЛЮЧЕН.",
   "鼠标模式已关闭。",
   "マウスモード：オフ"
  ],
  "Jogo detectado: mouse pelo controle desligado.": [
   "Game detected: controller mouse turned off.",
   "Juego detectado: ratón con mando desactivado.",
   "Jeu détecté : souris manette désactivée.",
   "Gioco rilevato: mouse da controller spento.",
   "Spiel erkannt: Controller-Maus ausgeschaltet.",
   "Обнаружена игра: мышь с геймпада выключена.",
   "检测到游戏：手柄鼠标已关闭。",
   "ゲームを検出：コントローラーマウスをオフにしました。"
  ],
  "Remapeamento cancelado.": [
   "Remapping cancelled.",
   "Cambio cancelado.",
   "Modification annulée.",
   "Modifica annullata.",
   "Änderung abgebrochen.",
   "Назначение отменено.",
   "已取消更改。",
   "変更を取り消しました。"
  ],
  "Botão salvo.": [
   "Button saved.",
   "Botón guardado.",
   "Bouton enregistré.",
   "Pulsante salvato.",
   "Taste gespeichert.",
   "Кнопка сохранена.",
   "按键已保存。",
   "ボタンを保存しました。"
  ],
  "Botão alterado, mas não foi possível salvar.": [
   "Button changed, but it could not be saved.",
   "Botón cambiado, pero no se pudo guardar.",
   "Bouton modifié, mais non enregistré.",
   "Pulsante cambiato, ma non salvato.",
   "Taste geändert, aber nicht gespeichert.",
   "Кнопка изменена, но не сохранена.",
   "按键已更改，但无法保存。",
   "変更しましたが保存できませんでした。"
  ],
  "Ajuste salvo.": [
   "Setting saved.",
   "Ajuste guardado.",
   "Réglage enregistré.",
   "Impostazione salvata.",
   "Einstellung gespeichert.",
   "Настройка сохранена.",
   "设置已保存。",
   "設定を保存しました。"
  ],
  "Não foi possível salvar.": [
   "Could not save.",
   "No se pudo guardar.",
   "Enregistrement impossible.",
   "Impossibile salvare.",
   "Speichern nicht möglich.",
   "Не удалось сохранить.",
   "无法保存。",
   "保存できませんでした。"
  ],
  "Padrão restaurado.": [
   "Defaults restored.",
   "Valores restaurados.",
   "Réglages réinitialisés.",
   "Predefiniti ripristinati.",
   "Standard wiederhergestellt.",
   "Настройки сброшены.",
   "已恢复默认设置。",
   "初期設定に戻しました。"
  ],
  "Controle conectado.": [
   "Controller connected.",
   "Mando conectado.",
   "Manette connectée.",
   "Controller collegato.",
   "Controller verbunden.",
   "Геймпад подключён.",
   "手柄已连接。",
   "コントローラーを接続しました。"
  ],
  "Controle desconectado.": [
   "Controller disconnected.",
   "Mando desconectado.",
   "Manette déconnectée.",
   "Controller scollegato.",
   "Controller getrennt.",
   "Геймпад отключён.",
   "手柄已断开。",
   "コントローラーが切断されました。"
  ],
  "Erro ao ler o controle. Detalhes em controle.log.": [
   "Error reading the controller. See controle.log.",
   "Error al leer el mando. Ver controle.log.",
   "Erreur de lecture de la manette. Voir controle.log.",
   "Errore di lettura del controller. Vedi controle.log.",
   "Fehler beim Lesen des Controllers. Siehe controle.log.",
   "Ошибка чтения геймпада. См. controle.log.",
   "读取手柄出错，详见 controle.log。",
   "読み取りエラー。controle.log を確認してください。"
  ],
  "O atalho do teclado está em uso por outro programa.": [
   "The keyboard shortcut is used by another program.",
   "Otro programa usa el atajo de teclado.",
   "Le raccourci est utilisé par un autre programme.",
   "La scorciatoia è usata da un altro programma.",
   "Das Tastenkürzel wird bereits verwendet.",
   "Сочетание клавиш занято другой программой.",
   "快捷键已被其他程序占用。",
   "ショートカットは他のアプリで使用中です。"
  ],
  "Configurações salvas estavam danificadas. Usando o padrão.": [
   "Saved settings were damaged. Using defaults.",
   "Los ajustes estaban dañados. Se usan los valores por defecto.",
   "Réglages endommagés. Valeurs par défaut utilisées.",
   "Impostazioni danneggiate. Uso i valori predefiniti.",
   "Einstellungen beschädigt. Standard wird verwendet.",
   "Настройки повреждены. Используются стандартные.",
   "设置文件已损坏，使用默认设置。",
   "設定が破損していたため初期値を使います。"
  ],
  "O programa já está aberto.": [
   "The program is already open.",
   "El programa ya está abierto.",
   "Le programme est déjà ouvert.",
   "Il programma è già aperto.",
   "Das Programm läuft bereits.",
   "Программа уже запущена.",
   "程序已在运行。",
   "プログラムはすでに起動しています。"
  ]
 }
}
#PYTHON#
# -*- coding: utf-8 -*-
"""SofaCursor 1.1.0 - (c) 2026 yurammaruy - https://github.com/yurammaruy
Uso livre sem alteracoes; veja o arquivo LICENSE.

Camadas: nucleo (regras) <- sistema (Windows) <- interface (Tk)."""
import collections
import copy
import ctypes
import ctypes.wintypes
import hashlib
import json
import logging
import logging.handlers
import math
import os
import queue
import sys
import threading
import time
import tkinter as tk

# ---------------------------------------------------------------- NUCLEO

Leitura = collections.namedtuple("Leitura", "tipo nome x y dx dy botoes rx ry", defaults=(0.0, 0.0))
ROLAGEM_VERTICAL, ROLAGEM_HORIZONTAL = 0x0800, 0x1000  # roda do mouse (1 "clique" = 120)
PASSO_ROLAGEM = 120
ACOES = (("esquerdo", "Clique esquerdo", 1), ("direito", "Clique direito", 1))
log = logging.getLogger("controle")
VERSAO, NOME = "1.1.0", "SofaCursor"


def traduzir(padrao, idioma, texto):
    """Texto no idioma pedido; as chaves da tabela sao os textos em portugues."""
    if idioma == "pt" or texto not in padrao["textos"]:
        return texto
    return padrao["textos"][texto][padrao["ordem_idiomas"].index(idioma) - 1]


def assinatura(dados):
    """Soma de verificacao das configuracoes salvas."""
    texto = json.dumps(dados, sort_keys=True)
    return hashlib.sha256(texto.encode("utf-8")).hexdigest()


def _numero_valido(valor, faixa, padrao):
    if isinstance(valor, bool) or not isinstance(valor, (int, float)):
        return padrao
    if not faixa[0] <= valor <= faixa[1]:
        return padrao
    return type(padrao)(valor)


def _botoes_validos(valor, quantos, padrao):
    if (isinstance(valor, list) and len(set(map(str, valor))) == quantos == len(valor)
            and all(type(b) is int and 1 <= b <= 32 for b in valor)):
        return valor
    return padrao


def validar(salvo, padrao):
    """Mescla o que foi salvo sobre o padrao, descartando valores invalidos."""
    final = {"opcoes": copy.deepcopy(padrao["opcoes"]), "perfis": copy.deepcopy(padrao["perfis"])}
    opcoes = salvo.get("opcoes", {})
    for chave, base in final["opcoes"].items():
        valor = opcoes.get(chave, base)
        if chave in padrao["limites"]:
            final["opcoes"][chave] = _numero_valido(valor, padrao["limites"][chave], base)
        elif chave == "idioma":
            final["opcoes"][chave] = valor if valor in padrao["ordem_idiomas"] else base
        elif chave == "aparencia":
            final["opcoes"][chave] = valor if valor in list(padrao["temas"]) else base
        elif isinstance(valor, bool):
            final["opcoes"][chave] = valor
    for tipo, perfil in final["perfis"].items():
        novo = salvo.get("perfis", {}).get(tipo, {})
        for acao, _, quantos in ACOES:
            perfil[acao] = _botoes_validos(novo.get(acao), quantos, perfil[acao])
    return final


class Ajustes:
    """Configuracoes do usuario. Ex.: Ajustes(padrao, "config.json").carregar()."""

    def __init__(self, padrao, caminho):
        self.padrao, self.caminho = padrao, caminho
        self.dados = validar({}, padrao)
        self.aviso = ""

    def carregar(self):
        """Le o arquivo salvo; se estiver corrompido, usa o padrao e avisa."""
        if not os.path.exists(self.caminho):
            return self
        try:
            with open(self.caminho, encoding="utf-8") as arq:
                pacote = json.load(arq)
            if pacote["soma"] != assinatura(pacote["dados"]) or pacote["versao"] != 1:
                raise ValueError("soma ou versao invalida")
            self.dados = validar(pacote["dados"], self.padrao)
        except (OSError, ValueError, KeyError, TypeError, AttributeError):
            self.aviso = "Configurações salvas estavam danificadas. Usando o padrão."
            log.warning("configuracao rejeitada")
        return self

    def salvar(self):
        """Grava de forma atomica, guardando a versao anterior em .bak."""
        pacote = {"versao": 1, "dados": self.dados, "soma": assinatura(self.dados)}
        try:
            with open(self.caminho + ".tmp", "w", encoding="utf-8") as arq:
                json.dump(pacote, arq, indent=2)
            if os.path.exists(self.caminho):
                os.replace(self.caminho, self.caminho + ".bak")
            os.replace(self.caminho + ".tmp", self.caminho)
            return True
        except OSError:
            log.warning("nao foi possivel salvar")
            return False

    def restaurar(self):
        """Volta tudo ao padrao."""
        self.dados = validar({}, self.padrao)


class Captura:
    """Aprende um botao (ou par). So comeca depois que tudo for solto."""

    def __init__(self, tipo, acao, quantos):
        self.tipo, self.acao, self.quantos = tipo, acao, quantos
        self.pronta = False
        self.vistos = set()

    def ler(self, botoes):
        """Devolve a lista de botoes quando concluir, senao None."""
        if not self.pronta:
            self.pronta = not botoes
            return None
        self.vistos |= botoes
        if botoes:
            return None
        if len(self.vistos) == self.quantos:
            return sorted(self.vistos)
        self.vistos = set()
        return None


class Motor:
    """Regras do programa. Nao conhece a janela. Uso em uma unica thread.

    Estados: DESATIVADO <-> ATIVADO (botao da tela ou atalho do controle).
    Ex.: motor = Motor(mouse, ajustes); motor.tick(leitura, 0.01)
    """

    def __init__(self, mouse, ajustes, avisar=lambda texto: None):
        self.mouse, self.ajustes, self.avisar = mouse, ajustes, avisar
        self.ativo = False
        self.captura = None
        self.pressionado = {"esquerdo": False, "direito": False}
        self.antes = frozenset()
        self.esperar_soltar = False
        self.resto = [0.0, 0.0]
        self.resto_rolagem = [0.0, 0.0]

    def alternar(self):
        """Liga ou desliga o modo mouse."""
        self.ativo = not self.ativo
        self.soltar_tudo()
        self.esperar_soltar = True
        log.info("estado -> %s", "ATIVADO" if self.ativo else "DESATIVADO")
        self.avisar("Modo mouse ATIVADO." if self.ativo else "Modo mouse DESATIVADO.")

    def soltar_tudo(self):
        """Solta qualquer botao do mouse que o programa esteja segurando."""
        for lado in self.pressionado:
            self._botao(lado, False)
        self.resto_rolagem = [0.0, 0.0]

    def capturar(self, tipo, acao):
        """Inicia o remapeamento de uma acao."""
        self.soltar_tudo()
        quantos = next(q for a, _, q in ACOES if a == acao)
        self.captura = Captura(tipo, acao, quantos)

    def cancelar_captura(self):
        """Abandona o remapeamento."""
        if self.captura:
            self.captura = None
            self.esperar_soltar = True
            self.avisar("Remapeamento cancelado.")

    def tick(self, leitura, dt):
        """Processa uma leitura do controle (ou None se desconectado)."""
        if leitura is None:
            self.soltar_tudo()
            self.antes = frozenset()
            return
        novos, self.antes = leitura.botoes - self.antes, leitura.botoes
        if self.captura:
            self._tick_captura(leitura)
            return
        perfil = self.ajustes.dados["perfis"][leitura.tipo]
        combo = set(perfil["alternar"])
        if combo <= leitura.botoes and combo & novos:
            self.alternar()
            return
        if not self.ativo:
            return
        self._mover(leitura, dt)
        self._rolar(leitura, dt)
        self._clicar(perfil, leitura.botoes, novos)

    def _tick_captura(self, leitura):
        if leitura.tipo != self.captura.tipo:
            return
        resultado = self.captura.ler(leitura.botoes)
        if resultado is None:
            return
        self._atribuir(self.captura.tipo, self.captura.acao, resultado)
        self.captura = None
        self.esperar_soltar = True

    def _atribuir(self, tipo, acao, botoes):
        perfil = self.ajustes.dados["perfis"][tipo]
        outro = {"esquerdo": "direito", "direito": "esquerdo"}.get(acao)
        if outro and perfil[outro] == botoes:
            perfil[outro] = perfil[acao]
        perfil[acao] = botoes
        salvo = self.ajustes.salvar()
        self.avisar("Botão salvo." if salvo else "Botão alterado, mas não foi possível salvar.")

    def _clicar(self, perfil, botoes, novos):
        mapeados = set(perfil["esquerdo"] + perfil["direito"])
        if self.esperar_soltar:
            self.esperar_soltar = bool(mapeados & botoes)
            return
        travar = self.ajustes.dados["opcoes"]["travar_clique"]
        for lado in ("esquerdo", "direito"):
            botao = perfil[lado][0]
            if not travar:
                self._botao(lado, botao in botoes)
            elif botao in novos:
                self._botao(lado, not self.pressionado[lado])

    def _botao(self, lado, abaixo):
        if self.pressionado[lado] != abaixo:
            self.pressionado[lado] = abaixo
            self.mouse.botao(lado, abaixo)

    def _analogico(self, x, y):
        """Aplica zona morta e curva a um analogico; devolve (x, y) de -1 a 1."""
        op = self.ajustes.dados["opcoes"]
        forca = (x * x + y * y) ** 0.5
        zona = op["zona_morta"] / 100
        if forca <= zona:
            return 0.0, 0.0
        fator = min(1.0, (forca - zona) / (1 - zona)) ** op["curva"] / forca
        return x * fator, y * fator

    def velocidade(self, leitura):
        """Vetor de movimento em pixels por segundo."""
        op = self.ajustes.dados["opcoes"]
        x, y = self._analogico(leitura.x, leitura.y)
        if leitura.dx or leitura.dy:
            x, y = leitura.dx * op["fator_setas"] / 100, leitura.dy * op["fator_setas"] / 100
        return x * op["velocidade"], y * op["velocidade"]

    def _mover(self, leitura, dt):
        vx, vy = self.velocidade(leitura)
        if not vx and not vy:
            self.resto = [0.0, 0.0]
            return
        self.resto[0] += vx * dt
        self.resto[1] += vy * dt
        px, py = int(self.resto[0]), int(self.resto[1])
        self.resto[0] -= px
        self.resto[1] -= py
        if px or py:
            self.mouse.mover(px, py)

    def velocidade_rolagem(self, leitura):
        """Vetor de rolagem em unidades da roda por segundo: (horizontal, vertical).

        Analogico direito: cima rola para cima, direita rola para a direita."""
        x, y = self._analogico(leitura.rx, leitura.ry)
        por_segundo = self.ajustes.dados["opcoes"]["rolagem"] * PASSO_ROLAGEM
        return x * por_segundo, -y * por_segundo

    def _rolar(self, leitura, dt):
        vh, vv = self.velocidade_rolagem(leitura)
        if not vh and not vv:
            self.resto_rolagem = [0.0, 0.0]
            return
        self.resto_rolagem[0] += vh * dt
        self.resto_rolagem[1] += vv * dt
        for i, eixo in enumerate((ROLAGEM_HORIZONTAL, ROLAGEM_VERTICAL)):
            passos = int(self.resto_rolagem[i])
            if passos:
                self.resto_rolagem[i] -= passos
                self.mouse.rolar(eixo, passos)


# ---------------------------------------------------------------- SISTEMA (Windows)

class _Gamepad(ctypes.Structure):
    _fields_ = [("botoes", ctypes.c_ushort), ("lt", ctypes.c_ubyte), ("rt", ctypes.c_ubyte),
                ("lx", ctypes.c_short), ("ly", ctypes.c_short),
                ("rx", ctypes.c_short), ("ry", ctypes.c_short)]


class _XState(ctypes.Structure):
    _fields_ = [("pacote", ctypes.c_uint32), ("pad", _Gamepad)]


class _JoyInfo(ctypes.Structure):
    _fields_ = [(n, ctypes.c_uint32) for n in (
        "dwSize", "dwFlags", "x", "y", "z", "r", "u", "v",
        "botoes", "numero", "pov", "res1", "res2")]


# mascara XInput -> numero do botao (mesma ordem que o Windows usa)
_MAPA_X = ((0x1000, 1), (0x2000, 2), (0x4000, 3), (0x8000, 4), (0x0100, 5),
           (0x0200, 6), (0x0020, 7), (0x0010, 8), (0x0040, 9), (0x0080, 10))


def gatilhos(lt, rt, limiar):
    """Transforma os gatilhos analogicos (0-255) nos botoes 11 (L2) e 12 (R2)."""
    minimo = 255 * limiar / 100
    return frozenset(n for n, valor in ((11, lt), (12, rt)) if valor >= minimo)


def direcao_pov(pov):
    """Converte o angulo do direcional (centesimos de grau) em (dx, dy)."""
    if pov >= 36000:
        return 0, 0
    ang = pov / 100
    dx = 1 if 20 < ang < 160 else -1 if 200 < ang < 340 else 0
    dy = -1 if ang < 70 or ang > 290 else 1 if 110 < ang < 250 else 0
    return dx, dy


class MouseWindows:
    """Envia movimento e cliques ao Windows."""
    CODIGOS = {("esquerdo", True): 0x02, ("esquerdo", False): 0x04,
               ("direito", True): 0x08, ("direito", False): 0x10}

    def mover(self, x, y):
        """Move o cursor de forma relativa."""
        ctypes.windll.user32.mouse_event(0x01, x, y, 0, 0)

    def botao(self, lado, abaixo):
        """Pressiona ou solta um botao do mouse."""
        ctypes.windll.user32.mouse_event(self.CODIGOS[lado, abaixo], 0, 0, 0, 0)

    def rolar(self, eixo, passos):
        """Gira a roda do mouse: positivo = para cima (vertical) ou direita (horizontal)."""
        ctypes.windll.user32.mouse_event(eixo, 0, 0, passos, 0)


class ControleWindows:
    """Le o primeiro controle: XInput e, se nao houver, winmm. Uma unica thread."""

    def __init__(self, limiar):
        """limiar: funcao que devolve o quanto apertar L2/R2, em %."""
        self.limiar = limiar
        self.xinput = None
        for nome in ("xinput1_4", "xinput1_3", "xinput9_1_0"):
            try:
                self.xinput = ctypes.WinDLL(nome)
                break
            except OSError:
                pass
        self.estado, self.joy = _XState(), _JoyInfo()
        self.atual, self.proxima_busca = None, 0.0
        self.direito_ok = True

    def ler(self):
        """Devolve uma Leitura ou None. Procura controles no maximo 1x por segundo."""
        if self.atual:
            leitura = self.atual[0](self.atual[1])
            if leitura:
                return leitura if self.direito_ok else leitura._replace(rx=0.0, ry=0.0)
            self.atual = None
        if time.monotonic() < self.proxima_busca:
            return None
        self.proxima_busca = time.monotonic() + 1.0
        return self._procurar()

    def _procurar(self):
        opcoes = [(self._ler_x, i) for i in range(4 if self.xinput else 0)]
        opcoes += [(self._ler_joy, i) for i in range(16)]
        for funcao, indice in opcoes:
            leitura = funcao(indice)
            if leitura:
                self.atual = (funcao, indice)
                # controle generico: se o "analogico direito" ja chega fora do centro, o eixo e
                # outra coisa (um gatilho, por exemplo); nesse caso a rolagem fica desligada
                self.direito_ok = abs(leitura.rx) < 0.5 and abs(leitura.ry) < 0.5
                return leitura if self.direito_ok else leitura._replace(rx=0.0, ry=0.0)
        return None

    def _ler_x(self, i):
        if self.xinput.XInputGetState(i, ctypes.byref(self.estado)) != 0:
            return None
        p, b = self.estado.pad, self.estado.pad.botoes
        return Leitura("xinput", "Xbox / XInput", max(-1.0, p.lx / 32767), max(-1.0, -p.ly / 32767),
                       bool(b & 8) - bool(b & 4), bool(b & 2) - bool(b & 1),
                       frozenset(n for mascara, n in _MAPA_X if b & mascara)
                       | gatilhos(p.lt, p.rt, self.limiar()),
                       max(-1.0, p.rx / 32767), max(-1.0, -p.ry / 32767))

    def _ler_joy(self, i):
        j = self.joy
        j.dwSize, j.dwFlags = ctypes.sizeof(j), 0xFF
        if ctypes.windll.winmm.joyGetPosEx(i, ctypes.byref(j)) != 0:
            return None
        dx, dy = direcao_pov(j.pov)
        return Leitura("generico", "PlayStation / genérico", (j.x - 32767) / 32768,
                       (j.y - 32767) / 32768, dx, dy,
                       frozenset(n + 1 for n in range(32) if j.botoes >> n & 1),
                       (j.z - 32767) / 32768, (j.r - 32767) / 32768)


class AtalhoTeclado:
    """Atalho global (vale com a janela minimizada), ouvido em uma thread propria.

    Ex.: atalho.definir(3, 120) registra Ctrl+Alt+F9; atalho.acionado() consulta.
    """

    def __init__(self, user32, kernel32):
        self.user32, self.kernel32 = user32, kernel32
        self.fila = queue.Queue()
        self.thread, self.ident, self.registrado = None, 0, False

    def definir(self, modificadores, tecla):
        """Troca o atalho. Devolve False se o Windows recusar (ja em uso)."""
        self.parar()
        pronto = threading.Event()
        self.thread = threading.Thread(target=self._ouvir, args=(modificadores, tecla, pronto), daemon=True)
        self.thread.start()
        pronto.wait(2)
        return self.registrado

    def _ouvir(self, modificadores, tecla, pronto):
        msg = ctypes.wintypes.MSG()
        self.user32.PeekMessageW(ctypes.byref(msg), None, 0, 0, 0)  # cria a fila da thread
        self.ident = self.kernel32.GetCurrentThreadId()
        # 0x4000 = nao repetir enquanto a tecla fica pressionada
        self.registrado = bool(self.user32.RegisterHotKey(None, 1, modificadores | 0x4000, tecla))
        pronto.set()
        if not self.registrado:
            return
        try:
            while self.user32.GetMessageW(ctypes.byref(msg), None, 0, 0) > 0:
                if msg.message == 0x0312:  # WM_HOTKEY
                    self.fila.put(True)
        finally:
            self.user32.UnregisterHotKey(None, 1)

    def acionado(self):
        """True uma vez para cada toque no atalho."""
        try:
            return self.fila.get_nowait()
        except queue.Empty:
            return False

    def parar(self):
        """Libera o atalho e encerra a thread."""
        if self.thread and self.thread.is_alive():
            self.user32.PostThreadMessageW(self.ident, 0x0012, 0, 0)  # WM_QUIT
            self.thread.join(2)
        self.thread, self.registrado = None, False


# ---------------------------------------------------------------- JOGOS

Primeiro = collections.namedtuple("Primeiro", "caminho classe exclusivo tela_cheia titulo")


def eh_jogo(janela, regras):
    """Decide se a janela em primeiro plano parece ser um jogo."""
    if janela is None or janela.classe in regras["classes_ignoradas"]:
        return False
    caminho = janela.caminho.lower()
    if caminho.rsplit("\\", 1)[-1] in regras["ignorar"]:
        return False
    if any(trecho in caminho for trecho in regras["lojas"]):
        return False
    if janela.exclusivo or any(pasta in caminho for pasta in regras["pastas"]):
        return True
    return janela.tela_cheia and not janela.titulo


class GuardaJogo:
    """Desativa o modo mouse no momento em que um jogo aparece.

    Age so na entrada: se a pessoa reativar dentro do jogo, respeita.
    Ex.: guarda.observar(True)
    """

    def __init__(self, motor):
        self.motor = motor
        self.em_jogo, self.fora = False, 0

    def observar(self, jogo):
        """Chamar cerca de uma vez por segundo."""
        if not jogo:
            self.fora += 1
            self.em_jogo = self.em_jogo and self.fora < 3
            return
        entrou, self.em_jogo, self.fora = not self.em_jogo, True, 0
        if entrou and self.motor.ativo and self.motor.ajustes.dados["opcoes"]["pausar_em_jogos"]:
            self.motor.alternar()
            self.motor.avisar("Jogo detectado: mouse pelo controle desligado.")


class _Monitor(ctypes.Structure):
    _fields_ = [("tamanho", ctypes.wintypes.DWORD), ("tela", ctypes.wintypes.RECT),
                ("util", ctypes.wintypes.RECT), ("flags", ctypes.wintypes.DWORD)]


class SensorWindows:
    """Informa o que esta em primeiro plano no Windows."""

    def __init__(self):
        w = ctypes.wintypes
        self.user = ctypes.WinDLL("user32")
        self.kernel = ctypes.WinDLL("kernel32")
        self.shell = ctypes.WinDLL("shell32")
        self.user.GetForegroundWindow.restype = w.HWND
        self.user.GetWindowThreadProcessId.argtypes = [w.HWND, ctypes.POINTER(w.DWORD)]
        self.user.GetClassNameW.argtypes = [w.HWND, w.LPWSTR, ctypes.c_int]
        self.user.GetWindowRect.argtypes = [w.HWND, ctypes.POINTER(w.RECT)]
        self.user.GetWindowLongW.argtypes = [w.HWND, ctypes.c_int]
        self.user.MonitorFromWindow.argtypes = [w.HWND, w.DWORD]
        self.user.MonitorFromWindow.restype = w.HANDLE
        self.user.GetMonitorInfoW.argtypes = [w.HANDLE, ctypes.POINTER(_Monitor)]
        self.kernel.OpenProcess.restype = w.HANDLE
        self.kernel.QueryFullProcessImageNameW.argtypes = [
            w.HANDLE, w.DWORD, w.LPWSTR, ctypes.POINTER(w.DWORD)]
        self.kernel.CloseHandle.argtypes = [w.HANDLE]

    def primeiro_plano(self):
        """Devolve um Primeiro, ou None se nao houver janela de outro programa."""
        janela = self.user.GetForegroundWindow()
        if not janela:
            return None
        pid = ctypes.wintypes.DWORD()
        self.user.GetWindowThreadProcessId(janela, ctypes.byref(pid))
        if pid.value == os.getpid():
            return None
        classe = ctypes.create_unicode_buffer(256)
        self.user.GetClassNameW(janela, classe, 256)
        titulo = (self.user.GetWindowLongW(janela, -16) & 0x00C00000) == 0x00C00000
        return Primeiro(self._caminho(pid.value), classe.value, self._exclusivo(),
                        self._tela_cheia(janela), titulo)

    def _caminho(self, pid):
        processo = self.kernel.OpenProcess(0x1000, False, pid)
        if not processo:
            return ""
        try:
            texto = ctypes.create_unicode_buffer(1024)
            tamanho = ctypes.wintypes.DWORD(1024)
            ok = self.kernel.QueryFullProcessImageNameW(processo, 0, texto, ctypes.byref(tamanho))
            return texto.value if ok else ""
        finally:
            self.kernel.CloseHandle(processo)

    def _exclusivo(self):
        estado = ctypes.c_int()
        ok = self.shell.SHQueryUserNotificationState(ctypes.byref(estado)) == 0
        return ok and estado.value == 3  # Direct3D em tela cheia

    def _tela_cheia(self, janela):
        area, monitor = ctypes.wintypes.RECT(), _Monitor()
        monitor.tamanho = ctypes.sizeof(monitor)
        if not self.user.GetWindowRect(janela, ctypes.byref(area)):
            return False
        if not self.user.GetMonitorInfoW(self.user.MonitorFromWindow(janela, 2), ctypes.byref(monitor)):
            return False
        t = monitor.tela
        return (area.left <= t.left and area.top <= t.top
                and area.right >= t.right and area.bottom >= t.bottom)


# ---------------------------------------------------------------- DESENHO
# Formas com bordas suaves. Cada forma e uma funcao distancia(x, y): negativa dentro.

ICONE_32 = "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"
ICONE_64 = ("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")


def caixa(cx, cy, meia_l, meia_a, raio):
    """Retangulo de cantos arredondados."""
    def distancia(x, y):
        dx, dy = abs(x - cx) - meia_l + raio, abs(y - cy) - meia_a + raio
        return (max(dx, 0) ** 2 + max(dy, 0) ** 2) ** 0.5 + min(max(dx, dy), 0) - raio
    return distancia


def circulo(cx, cy, raio):
    """Disco."""
    return lambda x, y: ((x - cx) ** 2 + (y - cy) ** 2) ** 0.5 - raio


def traco(x1, y1, x2, y2, meia):
    """Linha grossa de pontas redondas."""
    vx, vy = x2 - x1, y2 - y1
    tamanho = vx * vx + vy * vy or 1

    def distancia(x, y):
        t = max(0.0, min(1.0, ((x - x1) * vx + (y - y1) * vy) / tamanho))
        return ((x - x1 - t * vx) ** 2 + (y - y1 - t * vy) ** 2) ** 0.5 - meia
    return distancia


def triangulo(a, b, c):
    """Triangulo com vertices no sentido horario da tela."""
    lados = []
    for (x1, y1), (x2, y2) in ((a, b), (b, c), (c, a)):
        n = ((x2 - x1) ** 2 + (y2 - y1) ** 2) ** 0.5
        lados.append((x1, y1, (y2 - y1) / n, (x1 - x2) / n))
    return lambda x, y: max((x - px) * nx + (y - py) * ny for px, py, nx, ny in lados)


def uniao(*formas):
    """Soma de formas."""
    return lambda x, y: min(f(x, y) for f in formas)


def menos(forma, furo):
    """Forma com um recorte."""
    return lambda x, y: max(forma(x, y), -furo(x, y))


def engrenagem(cx, cy, raio):
    """Engrenagem de 8 dentes."""
    def distancia(x, y):
        r = ((x - cx) ** 2 + (y - cy) ** 2) ** 0.5
        dente = max(-1.0, min(1.0, 3 * math.cos(8 * math.atan2(y - cy, x - cx))))
        return max(r - raio * (0.84 + 0.16 * dente), raio * 0.36 - r)
    return distancia


def glifo(nome, cx, cy, t):
    """Icones simples; t e o tamanho em pixels."""
    if nome == "play":
        return triangulo((cx - .34 * t, cy - .46 * t), (cx + .46 * t, cy), (cx - .34 * t, cy + .46 * t))
    if nome == "certo":
        return uniao(traco(cx - .42 * t, cy + .02 * t, cx - .12 * t, cy + .30 * t, .09 * t),
                     traco(cx - .12 * t, cy + .30 * t, cx + .42 * t, cy - .28 * t, .09 * t))
    if nome == "engrenagem":
        return engrenagem(cx, cy, .5 * t)
    if nome == "ajuda":
        return menos(circulo(cx, cy, .48 * t), circulo(cx, cy, .36 * t))
    corpo = uniao(caixa(cx, cy - .06 * t, .46 * t, .25 * t, .22 * t),
                  circulo(cx - .32 * t, cy + .13 * t, .19 * t), circulo(cx + .32 * t, cy + .13 * t, .19 * t))
    furos = uniao(caixa(cx - .22 * t, cy - .07 * t, .12 * t, .035 * t, .01 * t),
                  caixa(cx - .22 * t, cy - .07 * t, .035 * t, .12 * t, .01 * t),
                  circulo(cx + .17 * t, cy - .02 * t, .055 * t), circulo(cx + .29 * t, cy - .13 * t, .055 * t))
    return menos(corpo, furos)


def pixels(largura, altura, fundo, camadas):
    """Pinta as camadas [(cor, forma)] sobre o fundo. Devolve linhas de cores."""
    def rgb(cor):
        return tuple(int(cor[i:i + 2], 16) for i in (1, 3, 5))
    base, tintas = rgb(fundo), [(rgb(cor), forma) for cor, forma in camadas]
    linhas = []
    for y in range(altura):
        linha = []
        for x in range(largura):
            ponto = base
            for cor, forma in tintas:
                a = 0.5 - forma(x + 0.5, y + 0.5)
                if a > 0:
                    a = min(a, 1.0)
                    ponto = tuple(p + (c - p) * a for p, c in zip(ponto, cor))
            linha.append("#%02x%02x%02x" % tuple(int(v + 0.5) for v in ponto))
        linhas.append(linha)
    return linhas


# ---------------------------------------------------------------- INTERFACE

ATALHO_NOME, ATALHO_CODIGOS = "Ctrl+Alt+F9", (3, 120)  # fixo: Ctrl + Alt + F9
PAGINAS = ("Início", "Botões", "Ajustes", "Ajuda")
DESLIZANTES = (("velocidade", "Velocidade do cursor", 50),
               ("zona_morta", "Zona morta do analógico (%)", 1),
               ("curva", "Precisão no centro", 0.1),
               ("fator_setas", "Velocidade das setas (%)", 5),
               ("rolagem", "Velocidade da rolagem", 1),
               ("limiar_gatilho", "Sensibilidade de L2 / R2 (%)", 1))
TEMAS = (("claro", "Claro"), ("escuro", "Escuro"), ("alto_contraste", "Contraste"))


FONTES = {"zh": "Microsoft YaHei UI", "ja": "Yu Gothic UI"}


def nome_botoes(padrao, tipo, botoes, idioma="pt"):
    """Texto legivel para uma lista de botoes."""
    nomes = padrao["nomes"].get(tipo, {})
    generico = traduzir(padrao, idioma, "Botão {}")
    return " + ".join(nomes.get(str(b), generico.format(b)) for b in botoes)


class Janela:
    """Mostra o estado do Motor e envia comandos a ele."""

    def __init__(self, raiz, motor, controle, bipe=lambda ligado: None, atalho=None, sensor=None):
        self.raiz, self.motor, self.controle, self.bipe = raiz, motor, controle, bipe
        self.atalho, self.sensor, self.guarda = atalho, sensor, GuardaJogo(motor)
        self.ajustes = motor.ajustes
        self.aba, self.leitura, self.assinado = 0, None, None
        self.mensagem = self.ajustes.aviso
        self.antes, self.desenho, self.olhada, self.salvar_depois = time.perf_counter(), 0.0, 0.0, None
        motor.avisar = self.informar
        self.ativo_antes = motor.ativo
        raiz.title(NOME)
        self.imagens = {}
        self.icones = [tk.PhotoImage(data=ICONE_64), tk.PhotoImage(data=ICONE_32)]
        raiz.iconphoto(True, *self.icones)
        raiz.protocol("WM_DELETE_WINDOW", self.fechar)
        raiz.bind("<Escape>", lambda e: self.voltar())
        for i in range(len(PAGINAS)):
            raiz.bind("<Control-Key-%d>" % (i + 1), lambda e, n=i: self.trocar_aba(n))
        raiz.bind("<Control-Key-0>", lambda e: self.definir("escala", 100))
        raiz.bind_all("<MouseWheel>", self._rolar)
        self._aplicar_atalho()
        self.montar()

    def _aplicar_atalho(self):
        if self.atalho and not self.atalho.definir(*ATALHO_CODIGOS):
            self.informar("O atalho do teclado está em uso por outro programa.")

    # --- construcao
    @property
    def idioma(self):
        """Codigo do idioma escolhido."""
        return self.ajustes.dados["opcoes"]["idioma"]

    def t(self, texto):
        """Traduz um texto da interface."""
        return traduzir(self.ajustes.padrao, self.idioma, texto)

    def px(self, valor):
        """Converte pixels de referencia (1080p, 100%) para a escala atual."""
        base = max(1.0, self.raiz.winfo_screenheight() / 1080)
        return int(round(valor * base * self.ajustes.dados["opcoes"]["escala"] / 100))

    def fonte(self, tamanho=15, negrito=False):
        """Fonte medida em pixels."""
        return (FONTES.get(self.idioma, "Segoe UI"), -self.px(tamanho), "bold" if negrito else "normal")

    def texto(self, pai, conteudo, tamanho=15, cor="texto", **extra):
        """Rotulo no tema atual."""
        opcoes = {"anchor": "w", "justify": "left", "wraplength": self.px(310)}
        negrito = extra.pop("negrito", False)
        opcoes.update(extra)
        rotulo = tk.Label(pai, text=conteudo, font=self.fonte(tamanho, negrito),
                          bg=pai["bg"], fg=self.cor[cor], **opcoes)
        rotulo.pack(fill="x", pady=self.px(2))
        return rotulo

    def imagem(self, largura, altura, fundo, camadas, chave):
        """Cria (uma vez) uma imagem desenhada."""
        chave += (largura, altura, fundo)
        if chave not in self.imagens:
            foto = tk.PhotoImage(width=largura, height=altura)
            linhas = pixels(largura, altura, fundo, camadas)
            foto.put(" ".join("{%s}" % " ".join(linha) for linha in linhas))
            self.imagens[chave] = foto
        return self.imagens[chave]

    def quadro_clicavel(self, pai, largura, altura, acao):
        """Area desenhada que aceita clique, Enter, espaco e foco do teclado."""
        c = tk.Canvas(pai, width=largura, height=altura, bg=pai["bg"], cursor="hand2", takefocus=1, bd=0,
                      highlightthickness=self.px(2), highlightbackground=pai["bg"],
                      highlightcolor=self.cor["destaque"])
        for evento in ("<ButtonRelease-1>", "<Return>", "<space>"):
            c.bind(evento, lambda e: acao())
        c.bind("<FocusIn>", lambda e: self._mostrar_foco(c))
        return c

    def botao(self, pai, conteudo, acao, **extra):
        """Botao suave, acessivel por mouse, controle e teclado."""
        b = tk.Button(pai, text=conteudo, font=self.fonte(14), command=acao,
                      bg=self.cor["cartao"], fg=self.cor["texto"], activebackground=self.cor["destaque"],
                      activeforeground=self.cor["sobre"], relief="flat", bd=0, cursor="hand2",
                      highlightthickness=self.px(2), highlightbackground=pai["bg"],
                      highlightcolor=self.cor["destaque"], padx=self.px(10), pady=self.px(6))
        b.config(**extra)
        b.bind("<Return>", lambda e: b.invoke())
        b.bind("<FocusIn>", lambda e: self._mostrar_foco(b))
        return b

    def cartao(self, titulo=""):
        """Bloco claro com espaco interno."""
        quadro = tk.Frame(self.corpo, bg=self.cor["cartao"], padx=self.px(14), pady=self.px(10))
        quadro.pack(fill="x", pady=self.px(5))
        if titulo:
            self.texto(quadro, titulo, 15, negrito=True)
        return quadro

    def montar(self):
        """(Re)constroi a pagina atual, mantendo a rolagem."""
        mesma = getattr(self, "aba_montada", None) == self.aba
        rolagem = self.tela.yview()[0] if mesma else 0
        self.aba_montada = self.aba
        for filho in self.raiz.winfo_children():
            filho.destroy()
        self.cor = self.ajustes.padrao["temas"][self.ajustes.dados["opcoes"]["aparencia"]]
        self.raiz.configure(bg=self.cor["fundo"])
        if self.aba:
            self._montar_topo()
        self.rodape = tk.Label(self.raiz, font=self.fonte(13), bg=self.cor["fundo"], fg=self.cor["suave"],
                               wraplength=self.px(340), pady=self.px(6))
        self.rodape.pack(side="bottom", fill="x")
        self._montar_rolagem()
        (self._pagina_inicio, self._pagina_botoes, self._pagina_ajustes, self._pagina_ajuda)[self.aba]()
        self._dimensionar()
        if mesma:
            self.raiz.update_idletasks()
            self.tela.yview_moveto(rolagem)
        self.assinado = None
        self.atualizar()

    def _montar_topo(self):
        topo = tk.Frame(self.raiz, bg=self.cor["fundo"], padx=self.px(12), pady=self.px(8))
        topo.pack(fill="x")
        self.botao(topo, self.t("‹ Voltar"), self.voltar).pack(side="left")
        tk.Label(topo, text=self.t(PAGINAS[self.aba]), font=self.fonte(18, True), bg=self.cor["fundo"],
                 fg=self.cor["texto"]).pack(side="left", padx=self.px(10))

    def _montar_rolagem(self):
        area = tk.Frame(self.raiz, bg=self.cor["fundo"])
        area.pack(fill="both", expand=True)
        barra = tk.Scrollbar(area, orient="vertical")
        if self.aba:
            barra.pack(side="right", fill="y")
        self.tela = tk.Canvas(area, bg=self.cor["fundo"], highlightthickness=0, yscrollcommand=barra.set)
        self.tela.pack(side="left", fill="both", expand=True)
        barra.config(command=self.tela.yview)
        self.corpo = tk.Frame(self.tela, bg=self.cor["fundo"], padx=self.px(16), pady=self.px(4))
        item = self.tela.create_window(0, 0, window=self.corpo, anchor="nw")
        self.tela.bind("<Configure>", lambda e: self.tela.itemconfig(item, width=e.width))
        self.corpo.bind("<Configure>", lambda e: self.tela.config(scrollregion=self.tela.bbox("all")))

    def _dimensionar(self):
        largura = min(self.px(370), self.raiz.winfo_screenwidth() - 40)
        altura = min(self.px(460), self.raiz.winfo_screenheight() - 90)
        self.raiz.geometry("%dx%d" % (largura, altura))
        self.raiz.minsize(min(largura, 320), min(altura, 380))

    def _rolar(self, evento):
        if self.corpo.winfo_height() > self.tela.winfo_height():
            self.tela.yview_scroll(-1 if evento.delta > 0 else 1, "units")

    def _mostrar_foco(self, item):
        if not str(item).startswith(str(self.corpo)):
            return
        total = max(1, self.corpo.winfo_height())
        topo = item.winfo_rooty() - self.corpo.winfo_rooty()
        visivel = self.tela.winfo_rooty() <= item.winfo_rooty() <= (
            self.tela.winfo_rooty() + self.tela.winfo_height() - item.winfo_height())
        if not visivel:
            self.tela.yview_moveto(max(0, topo - self.px(40)) / total)

    # --- paginas
    def _pagina_inicio(self):
        fundo = self.cor["fundo"]
        linha = tk.Frame(self.corpo, bg=fundo)
        linha.pack(pady=self.px(8))
        self.ponto = tk.Label(linha, font=self.fonte(20), bg=fundo)
        self.ponto.pack(side="left", padx=self.px(4))
        self.conexao = tk.Label(linha, font=self.fonte(17), bg=fundo, fg=self.cor["texto"])
        self.conexao.pack(side="left")
        self.principal = self.quadro_clicavel(self.corpo, self.px(284), self.px(82),
                                              lambda: self.comando(self.motor.alternar))
        self.principal.pack(pady=self.px(6))
        centro = {"anchor": "center", "justify": "center"}
        self.estado = self.texto(self.corpo, "", 19, negrito=True, **centro)
        self.texto(self.corpo, self.t("Atalho: {} ou START + SELECT").format(ATALHO_NOME), 14, "suave", **centro)
        self.apertados = self.texto(self.corpo, "", 13, "suave", **centro)
        tk.Frame(self.corpo, bg=self.cor["linha"], height=1).pack(fill="x", pady=self.px(6))
        self._opcao(self.corpo, "pausar_em_jogos", "Desligar ao entrar em jogos", 330)
        self._navegacao()

    def _navegacao(self):
        linha = tk.Frame(self.corpo, bg=self.cor["fundo"])
        linha.pack(fill="x", pady=self.px(8))
        empilhar = any(len(self.t(PAGINAS[n])) > 8 for n in (1, 2, 3))
        larguras = (108, 108, 108) if empilhar else (116, 110, 94)
        for coluna, (icone, largura) in enumerate(zip(("controle", "engrenagem", "ajuda"), larguras)):
            item = self._botao_navegacao(linha, coluna + 1, icone, self.px(largura), empilhar)
            item.grid(row=0, column=coluna, padx=(0 if not coluna else self.px(3), 0))

    def _botao_navegacao(self, pai, numero, icone, largura, empilhar):
        altura = self.px(58 if empilhar else 46)
        c = self.quadro_clicavel(pai, largura, altura, lambda: self.trocar_aba(numero))
        x, y = (largura / 2, self.px(19)) if empilhar else (self.px(21), altura / 2)
        meio_l, meio_a = largura / 2, altura / 2
        fora = caixa(meio_l, meio_a, meio_l - 0.5, meio_a - 0.5, self.px(9))
        dentro = caixa(meio_l, meio_a, meio_l - 1.8, meio_a - 1.8, self.px(8))
        camadas = [(self.cor["linha"], fora), (self.cor["cartao"], dentro),
                   (self.cor["texto"], glifo(icone, x, y, self.px(24 if icone == "controle" else 20)))]
        foto = self.imagem(largura, altura, pai["bg"], camadas, ("nav", icone, empilhar, self.cor["texto"]))
        borda = self.px(2)
        c.create_image(borda, borda, image=foto, anchor="nw")
        if icone == "ajuda":
            c.create_text(borda + x, borda + y, text="?", font=self.fonte(13, True), fill=self.cor["texto"])
        posicao = (meio_l, self.px(43), "center") if empilhar else (self.px(37), meio_a, "w")
        c.create_text(borda + posicao[0], borda + posicao[1], text=self.t(PAGINAS[numero]), anchor=posicao[2],
                      font=self.fonte(13 if empilhar else 15), fill=self.cor["texto"])
        return c

    def _pagina_botoes(self):
        tipo = self.leitura.tipo if self.leitura else None
        if not tipo:
            self.texto(self.cartao(), self.t("Conecte um controle para ver e trocar os botões."))
            return
        perfil = self.ajustes.dados["perfis"][tipo]
        for acao, rotulo, quantos in ACOES:
            quadro = self.cartao(self.t(rotulo))
            self.texto(quadro, nome_botoes(self.ajustes.padrao, tipo, perfil[acao], self.idioma), 14, "suave")
            if self.motor.captura and self.motor.captura.acao == acao:
                self.texto(quadro, self.t("Solte tudo, aperte o botão e solte."), 14, "destaque")
                self.botao(quadro, self.t("Cancelar"), lambda: self.comando(self.motor.cancelar_captura),
                           bg=self.cor["fundo"]).pack(anchor="w")
            else:
                self.botao(quadro, self.t("Alterar"), lambda a=acao: self.comando(lambda: self.motor.capturar(tipo, a)),
                           bg=self.cor["fundo"]).pack(anchor="w")
        self._opcao(self.cartao(), "travar_clique", "Travar o clique para arrastar")

    def _pagina_ajustes(self):
        self._idiomas()
        quadro = self.cartao(self.t("Movimento"))
        for chave, rotulo, passo in DESLIZANTES:
            self._deslizante(quadro, chave, rotulo, passo)
        quadro = self.cartao(self.t("Aparência"))
        linha = tk.Frame(quadro, bg=quadro["bg"])
        linha.pack(fill="x")
        for chave, rotulo in TEMAS:
            marca = "● " if self.ajustes.dados["opcoes"]["aparencia"] == chave else "○ "
            self.botao(linha, marca + self.t(rotulo), lambda c=chave: self.definir("aparencia", c),
                       padx=self.px(4)).pack(side="left", expand=True, fill="x")
        self._passos(quadro)
        self._opcao(quadro, "som", "Som ao ligar e desligar")
        self.botao(self.corpo, self.t("Restaurar padrão"), self.restaurar).pack(pady=self.px(8))

    def _idiomas(self):
        titulo = self.t("Idioma")
        quadro = self.cartao(titulo if self.idioma == "en" else titulo + " / Language")
        grade = tk.Frame(quadro, bg=quadro["bg"])
        grade.pack(fill="x")
        for n, (codigo, nome) in enumerate(self.ajustes.padrao["idiomas"]):
            atual = codigo == self.idioma
            b = self.botao(grade, nome, lambda c=codigo: self.definir("idioma", c), padx=self.px(2),
                           font=self.fonte(13, atual), bg=self.cor["destaque" if atual else "fundo"],
                           fg=self.cor["sobre" if atual else "texto"])
            b.grid(row=n // 3, column=n % 3, sticky="ew", padx=self.px(1), pady=self.px(1))
        for coluna in range(3):
            grade.columnconfigure(coluna, weight=1, uniform="idioma")

    def _pagina_ajuda(self):
        blocos = (
            ("No controle", ("Analógico esquerdo ou setas: mover", "Analógico direito: rolar a página",
                             "L1: clique esquerdo   R1: clique direito",
                             "START + SELECT juntos: ligar e desligar")),
            ("No teclado", ("{}: ligar e desligar (ou START + SELECT no controle)",
                            "Esc: voltar   Ctrl+0: tamanho 100%")),
            ("Jogos", ("O mouse desliga quando um jogo é detectado. Ao sair, ligue de novo.",)))
        for titulo, linhas in blocos:
            quadro = self.cartao(self.t(titulo))
            for linha in linhas:
                self.texto(quadro, self.t(linha).format(ATALHO_NOME), 14, "suave")
        self.texto(self.corpo, "%s %s\ngithub.com/yurammaruy/SofaCursor" % (NOME, VERSAO), 12, "suave",
                   anchor="center", justify="center")

    def _deslizante(self, pai, chave, rotulo, passo):
        self.texto(pai, self.t(rotulo), 14, "suave")
        faixa = self.ajustes.padrao["limites"][chave]
        escala = tk.Scale(pai, from_=faixa[0], to=faixa[1], resolution=passo, orient="horizontal",
                          font=self.fonte(13), bg=pai["bg"], fg=self.cor["texto"], troughcolor=self.cor["fundo"],
                          activebackground=self.cor["destaque"], highlightcolor=self.cor["destaque"],
                          highlightbackground=pai["bg"], highlightthickness=self.px(2), bd=0,
                          sliderrelief="flat", width=self.px(12), sliderlength=self.px(26), takefocus=True)
        escala.set(self.ajustes.dados["opcoes"][chave])
        escala.config(command=lambda v, c=chave: self._mudou(c, v))
        escala.pack(fill="x")

    def _passos(self, pai):
        valor = self.ajustes.dados["opcoes"]["escala"]
        self.texto(pai, self.t("Tamanho: {}%").format(valor), 14, "suave")
        linha = tk.Frame(pai, bg=pai["bg"])
        linha.pack(fill="x")
        for rotulo, delta in (("− Menor", -25), ("+ Maior", 25)):
            self.botao(linha, self.t(rotulo), lambda d=delta: self.definir("escala", min(200, max(75, valor + d))),
                       bg=self.cor["fundo"]).pack(side="left", expand=True, fill="x", padx=self.px(3))

    def _opcao(self, pai, chave, rotulo, largura=300):
        ligado = self.ajustes.dados["opcoes"][chave]
        w, h, lado = self.px(largura), self.px(36), self.px(26)
        c = self.quadro_clicavel(pai, w, h, lambda: self.definir(chave, not ligado))
        meio = lado / 2
        camadas = [(self.cor["destaque" if ligado else "borda"], caixa(meio, meio, meio, meio, self.px(6)))]
        if ligado:
            camadas.append((self.cor["sobre"], glifo("certo", meio, meio, lado * 0.8)))
        else:
            camadas.append((pai["bg"], caixa(meio, meio, meio - 2, meio - 2, self.px(5))))
        foto = self.imagem(lado, lado, pai["bg"], camadas, ("marca", ligado, self.cor["destaque"]))
        c.create_image(self.px(3), (h - lado) // 2 + self.px(2), image=foto, anchor="nw")
        c.create_text(self.px(40), h // 2 + self.px(2), text=self.t(rotulo), anchor="w",
                      width=w - self.px(42),
                      font=self.fonte(15), fill=self.cor["texto"])
        c.pack(anchor="w")

    # --- comandos
    def voltar(self):
        """Cancela uma captura pendente ou volta ao inicio."""
        if self.motor.captura:
            self.comando(self.motor.cancelar_captura)
        elif self.aba:
            self.trocar_aba(0)

    def informar(self, texto):
        """Mensagem no rodape; fica ate a proxima."""
        self.mensagem = texto

    def comando(self, acao):
        """Executa um comando no motor e redesenha."""
        acao()
        self.assinado = None
        if self.aba == 1:
            self.montar()
        else:
            self.atualizar()

    def trocar_aba(self, numero):
        """Muda de pagina, cancelando capturas pendentes."""
        self.motor.cancelar_captura()
        self.aba = numero
        self.montar()

    def definir(self, chave, valor):
        """Altera uma opcao, salva e redesenha."""
        self.motor.soltar_tudo()
        self.ajustes.dados["opcoes"][chave] = valor
        self.informar("Ajuste salvo." if self.ajustes.salvar() else "Não foi possível salvar.")
        self.montar()

    def restaurar(self):
        """Volta opcoes e botoes ao padrao."""
        self.motor.soltar_tudo()
        self.ajustes.restaurar()
        self.informar("Padrão restaurado." if self.ajustes.salvar() else "Não foi possível salvar.")
        self.montar()

    def _mudou(self, chave, texto):
        base = self.ajustes.padrao["opcoes"][chave]
        valor = type(base)(float(texto))
        if valor == self.ajustes.dados["opcoes"][chave]:
            return
        self.ajustes.dados["opcoes"][chave] = valor
        if self.salvar_depois:
            self.raiz.after_cancel(self.salvar_depois)
        self.salvar_depois = self.raiz.after(500, self._salvar_agora)

    def _salvar_agora(self):
        self.salvar_depois = None
        self.informar("Ajuste salvo." if self.ajustes.salvar() else "Não foi possível salvar.")

    # --- ciclo e desenho
    def ciclo(self):
        """Le o controle, aplica as regras e agenda a proxima volta."""
        try:
            self._passo()
        except Exception:
            log.exception("falha no ciclo")
            self.motor.soltar_tudo()
            self.informar("Erro ao ler o controle. Detalhes em controle.log.")
            self.atualizar()
        self.raiz.after(8, self.ciclo)

    def _passo(self):
        agora = time.perf_counter()
        dt, self.antes = min(agora - self.antes, 0.05), agora
        tipo = self.leitura.tipo if self.leitura else None
        capturando = self.motor.captura
        self._ler_atalho()
        self.leitura = self.controle.ler()
        self.motor.tick(self.leitura, dt)
        novo_tipo = self.leitura.tipo if self.leitura else None
        if novo_tipo != tipo:
            self.motor.cancelar_captura()
            self.informar("Controle conectado." if novo_tipo else "Controle desconectado.")
        if self.aba == 1 and (novo_tipo != tipo or capturando is not self.motor.captura):
            self.montar()
        self._ler_jogo(agora)
        if agora - self.desenho >= 0.033:
            self.desenho = agora
            self.atualizar()

    def _ler_atalho(self):
        if self.atalho and self.atalho.acionado():
            self.motor.alternar()

    def _ler_jogo(self, agora):
        if not self.sensor or agora - self.olhada < 1.0:
            return
        self.olhada = agora
        self.guarda.observar(eh_jogo(self.sensor.primeiro_plano(), self.ajustes.padrao["jogos"]))

    def atualizar(self):
        """Redesenha somente o que muda."""
        if self.motor.ativo != self.ativo_antes:
            self.ativo_antes = self.motor.ativo
            self.bipe(self.motor.ativo)
        estado = (self.motor.ativo, self.mensagem)
        if estado != self.assinado:
            self.assinado = estado
            self.rodape.config(text=self.t(self.mensagem))
            if self.aba == 0:
                self._pintar_botao()
        if self.aba == 0:
            self._pintar_controle()

    def _pintar_botao(self):
        ligado = self.motor.ativo
        cor = self.cor["ligado" if ligado else "desligado"]
        w, h, borda = self.px(284), self.px(82), self.px(2)
        rotulo = self.t("Desligar" if ligado else "Ligar")
        longo = len(rotulo) > 8
        icone, x = ("certo", 0.18 if longo else 0.25) if ligado else ("play", 0.22 if longo else 0.33)
        camadas = [(cor, caixa(w / 2, h / 2, w / 2, h / 2, h / 2)),
                   (self.cor["sobre"], glifo(icone, w * x, h / 2, self.px(40)))]
        foto = self.imagem(w, h, self.cor["fundo"], camadas, ("pilula", ligado, longo, cor))
        self.principal.delete("all")
        self.principal.create_image(borda, borda, image=foto, anchor="nw")
        self.principal.create_text(borda + w * (x + 0.11), borda + h / 2, text=rotulo, anchor="w",
                                   fill=self.cor["sobre"], font=self.fonte(21 if longo else 28, True))
        self.estado.config(text=self.t("Mouse pelo controle ligado" if ligado else "Mouse pelo controle desligado"))

    def _pintar_controle(self):
        c = self.leitura
        self.ponto.config(text="●" if c else "○", fg=self.cor["ok" if c else "suave"])
        conectado = self.t("{} conectado").format(self.t(c.nome)) if c else self.t("Nenhum controle conectado")
        self.conexao.config(text=conectado, wraplength=self.px(290))
        dica = ""
        if c and c.botoes:
            nomes = nome_botoes(self.ajustes.padrao, c.tipo, sorted(c.botoes), self.idioma)
            dica = self.t("Apertando: {}").format(nomes)
        self.apertados.config(text=dica)

    def fechar(self):
        """Solta o mouse, salva e encerra."""
        self.motor.soltar_tudo()
        self.ajustes.salvar()
        if self.atalho:
            self.atalho.parar()
        self.raiz.destroy()


# ---------------------------------------------------------------- PARTIDA

def bipe_windows(ajustes):
    """Cria a funcao de aviso sonoro."""
    def tocar(ligado):
        if ajustes.dados["opcoes"]["som"]:
            import winsound
            winsound.MessageBeep(winsound.MB_ICONASTERISK if ligado else winsound.MB_ICONHAND)
    return tocar


def carregar(pasta):
    """Le o padrao e as configuracoes salvas."""
    with open(os.path.join(pasta, "padrao.json"), encoding="utf-8") as arq:
        padrao = json.load(arq)
    return Ajustes(padrao, os.path.join(pasta, "config.json")).carregar()


def principal():
    """Monta as dependencias e abre a janela."""
    pasta = os.path.dirname(os.path.abspath(__file__))
    registro = logging.handlers.RotatingFileHandler(
        os.path.join(pasta, "controle.log"), maxBytes=100000, backupCount=1, encoding="utf-8")
    logging.basicConfig(handlers=[registro], level=logging.INFO, format="%(asctime)s %(message)s")
    ajustes = carregar(pasta)
    kernel = ctypes.WinDLL("kernel32", use_last_error=True)
    kernel.CreateMutexW(None, False, NOME)
    if ctypes.get_last_error() == 183:
        aviso = traduzir(ajustes.padrao, ajustes.dados["opcoes"]["idioma"], "O programa já está aberto.")
        ctypes.windll.user32.MessageBoxW(0, aviso, NOME, 0x40)
        return
    ctypes.windll.user32.SetProcessDPIAware()
    # faz a barra de tarefas usar o icone do programa, e nao o do Python
    ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID(NOME)
    abrir(ajustes, kernel)


def abrir(ajustes, kernel):
    """Cria a janela e roda ate fechar."""
    motor = Motor(MouseWindows(), ajustes)
    raiz = tk.Tk()
    controle = ControleWindows(lambda: ajustes.dados["opcoes"]["limiar_gatilho"])
    atalho = AtalhoTeclado(ctypes.WinDLL("user32"), kernel)
    janela = Janela(raiz, motor, controle, bipe_windows(ajustes), atalho, SensorWindows())
    try:
        janela.ciclo()
        raiz.mainloop()
    finally:
        motor.soltar_tudo()


if __name__ == "__main__":
    try:
        principal()
    except Exception as erro:
        log.exception("falha fatal")
        ctypes.windll.user32.MessageBoxW(0, str(erro), NOME + " - erro", 0x10)
