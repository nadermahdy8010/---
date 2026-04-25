; ===================================================================
; Inno Setup Script
; العقرب المحاسب - إصدار احترافي جدًا (واجهة عربية كاملة)
; تصميم فاخر + تجربة تثبيت قوية + تفاصيل احترافية
; ===================================================================

#define MyAppName "العقرب المحاسب"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "العقرب للأنظمة المحاسبية"
#define MyAppURL "https://www.aqrab-accounting.com"
#define MyAppExeName "PrintShopPOS.UI.exe"
#define MyAppFolder "AqrabMuhasib"
#define MyAppAssocName "العقرب المحاسب"
#define MyAppAssocExt ".aqr"
#define MyAppAssocKey StringChange(MyAppAssocName, " ", "") + MyAppAssocExt

[Setup]
; ----------------------------
; معلومات البرنامج الأساسية
; ----------------------------
AppId={{9D6A54A7-92E4-47A2-BF44-ACB998745621}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} الإصدار {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}

; ----------------------------
; إعدادات التثبيت
; ----------------------------
DefaultDirName={autopf}\{#MyAppFolder}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
AllowNoIcons=yes
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64compatible
WizardStyle=modern
UsePreviousAppDir=yes
UsePreviousGroup=yes
UsePreviousTasks=yes
ChangesAssociations=yes
DisableReadyMemo=no
DisableWelcomePage=no
DisableDirPage=no
DisableFinishedPage=no

; ----------------------------
; ضغط وإخراج
; ----------------------------
Compression=lzma2
SolidCompression=yes
OutputDir=.\Output
OutputBaseFilename=Setup_AqrabAccounting_Professional_v1
SetupIconFile=app_icon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}

; ----------------------------
; مظهر احترافي
; ----------------------------
SetupLogging=yes

; ----------------------------
; إزالة التثبيت
; ----------------------------
UninstallDisplayName={#MyAppName}
CloseApplications=yes
RestartApplications=yes

; ----------------------------
; اللغة
; ----------------------------
LanguageDetectionMethod=uilanguage

[Languages]
Name: "arabic"; MessagesFile: "compiler:Languages\Arabic.isl"

[CustomMessages]
; ----------------------------
; رسائل عربية مخصصة
; ----------------------------
arabic.CreateDesktopIcon=إنشاء اختصار على سطح المكتب
arabic.CreateQuickLaunchIcon=إنشاء اختصار في شريط التشغيل السريع
arabic.AdditionalIcons=خيارات إضافية:
arabic.LaunchProgram=تشغيل برنامج العقرب المحاسب الآن
arabic.WelcomeText=مرحبًا بك في معالج تثبيت العقرب المحاسب
arabic.ReadyText=البرنامج جاهز للتثبيت على جهازك
arabic.FinishText=تم تثبيت البرنامج بنجاح
arabic.BackupText=إنشاء مجلد احتياطي للبيانات
arabic.DatabaseText=تهيئة قاعدة البيانات تلقائيًا

[Tasks]
; ----------------------------
; المهام الإضافية
; ----------------------------
Name: "desktopicon"; \
Description: "{cm:CreateDesktopIcon}"; \
GroupDescription: "{cm:AdditionalIcons}"; \
Flags: unchecked

Name: "quicklaunchicon"; \
Description: "{cm:CreateQuickLaunchIcon}"; \
GroupDescription: "{cm:AdditionalIcons}"; \
Flags: unchecked

Name: "backupfolder"; \
Description: "{cm:BackupText}"; \
GroupDescription: "{cm:AdditionalIcons}"

Name: "initdb"; \
Description: "{cm:DatabaseText}"; \
GroupDescription: "{cm:AdditionalIcons}"

[Dirs]
; ----------------------------
; إنشاء مجلدات احترافية للنظام
; ----------------------------
Name: "{app}\Database"
Name: "{app}\Reports"
Name: "{app}\Backup"; Tasks: backupfolder
Name: "{app}\Logs"
Name: "{app}\Temp"
Name: "{app}\Attachments"

[Files]
; ===================================================================
; ملفات البرنامج
; ===================================================================

; جميع ملفات المشروع
Source: "installer-source\*"; \
DestDir: "{app}"; \
Flags: ignoreversion recursesubdirs createallsubdirs

; أيقونة البرنامج
Source: "app_icon.ico"; \
DestDir: "{app}"; \
Flags: ignoreversion

; ملفات التقارير (اختياري)
; Source: "Reports\*"; DestDir: "{app}\Reports"; Flags: ignoreversion recursesubdirs createallsubdirs

; قاعدة البيانات (اختياري)
; Source: "Database\*"; DestDir: "{app}\Database"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
; ===================================================================
; الاختصارات
; ===================================================================

Name: "{group}\{#MyAppName}"; \
Filename: "{app}\{#MyAppExeName}"

Name: "{group}\دليل المستخدم"; \
Filename: "{app}\UserGuide.pdf"

Name: "{group}\النسخ الاحتياطي"; \
Filename: "{app}\Backup"

Name: "{group}\إلغاء تثبيت {#MyAppName}"; \
Filename: "{uninstallexe}"

Name: "{autodesktop}\{#MyAppName}"; \
Filename: "{app}\{#MyAppExeName}"; \
Tasks: desktopicon

Name: "{userappdata}\Microsoft\Internet Explorer\Quick Launch\{#MyAppName}"; \
Filename: "{app}\{#MyAppExeName}"; \
Tasks: quicklaunchicon

[Registry]
; ===================================================================
; ربط ملفات النظام (اختياري)
; ===================================================================

Root: HKCR; Subkey: "{#MyAppAssocExt}\OpenWithProgids"; \
ValueType: string; ValueName: "{#MyAppAssocKey}"; \
ValueData: ""; Flags: uninsdeletevalue

Root: HKCR; Subkey: "{#MyAppAssocKey}"; \
ValueType: string; ValueName: ""; \
ValueData: "{#MyAppAssocName} File"; Flags: uninsdeletekey

Root: HKCR; Subkey: "{#MyAppAssocKey}\DefaultIcon"; \
ValueType: string; ValueName: ""; \
ValueData: "{app}\{#MyAppExeName},0"

Root: HKCR; Subkey: "{#MyAppAssocKey}\shell\open\command"; \
ValueType: string; ValueName: ""; \
ValueData: """{app}\{#MyAppExeName}"" ""%1"""

[Run]
; ===================================================================
; التشغيل بعد التثبيت
; ===================================================================

Filename: "{app}\{#MyAppExeName}"; \
Description: "{cm:LaunchProgram}"; \
Flags: nowait postinstall skipifsilent

; تشغيل سكربت تهيئة قاعدة البيانات (اختياري)
; Filename: "{app}\InitDatabase.exe"; Flags: runhidden; Tasks: initdb

[UninstallDelete]
; ===================================================================
; تنظيف كامل عند الحذف
; ===================================================================

Type: filesandordirs; Name: "{app}\Temp"
Type: filesandordirs; Name: "{app}\Logs"
Type: filesandordirs; Name: "{app}\Backup"

[Code]

procedure InitializeWizard;
begin
  WizardForm.WelcomeLabel1.Caption :=
    ExpandConstant('{cm:WelcomeText}');

  WizardForm.WelcomeLabel2.Caption :=
    'سيقوم هذا المعالج بتثبيت برنامج العقرب المحاسب على جهازك.' + #13#10 +
    'نوصي بإغلاق جميع البرامج الأخرى قبل المتابعة لضمان تثبيت ناجح وآمن.' + #13#10 + #13#10 +
    'هذا الإصدار الاحترافي يدعم إدارة العملاء، الموردين، الفواتير، المخزون،' + #13#10 +
    'الطلبات، التقارير المالية، والنسخ الاحتياطي الكامل للبيانات.';
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssInstall then
  begin
    Log('بدء تثبيت برنامج العقرب المحاسب...');
  end;

  if CurStep = ssPostInstall then
  begin
    Log('تم تثبيت البرنامج بنجاح.');
  end;
end;