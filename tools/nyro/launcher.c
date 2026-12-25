// SPDX-License-Identifier: MPL-2.0
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <strsafe.h>
#include <shellapi.h>
#include <shobjidl.h>
#include <wctype.h>
#include "open-target.h"
#if !defined(NYRO_TEST) && !defined(NYRO_LOCAL)
#include "previous-profile.h"
#endif

static wchar_t browserId[] = L"NYRO.Browser";

// Do not forward arbitrary Gecko flags or resolve the engine through PATH.
static int fail(const wchar_t *message) {
#ifdef NYRO_TEST
  (void)message;
#else
  MessageBoxW(NULL, message, L"NYRO Browser", MB_ICONERROR | MB_OK);
#endif
  return 1;
}

int WINAPI wWinMain(HINSTANCE instance, HINSTANCE previous, PWSTR args, int show) {
  (void)instance; (void)previous; (void)show;
  SetCurrentProcessExplicitAppUserModelID(browserId);
  wchar_t dir[MAX_PATH], host[MAX_PATH], exe[MAX_PATH], ini[MAX_PATH];
  wchar_t build[64], command[32767];
  DWORD n = GetModuleFileNameW(NULL, dir, MAX_PATH);
  if (!n || n >= MAX_PATH || !wcsrchr(dir, L'\\')) {
    return fail(L"Programmpfad nicht verfügbar.");
  }
  *wcsrchr(dir, L'\\') = 0;
  if (!wcscmp(args, L"--default-apps")) {
    return (INT_PTR)ShellExecuteW(NULL, L"open",
      L"ms-settings:defaultapps?registeredAppUser=NYRO", NULL, NULL, SW_SHOWNORMAL) > 32 ? 0 : 1;
  }
  wchar_t installed[MAX_PATH] = {0};
  DWORD bytes = sizeof(installed);
  BOOL registered = RegGetValueW(HKEY_CURRENT_USER, L"Software\\Clients\\StartMenuInternet\\NYRO",
    L"InstallPath", RRF_RT_REG_SZ, NULL, installed, &bytes) == ERROR_SUCCESS && !_wcsicmp(dir, installed);
  SetEnvironmentVariableW(L"NYRO_REGISTERED", registered ? L"1" : NULL);
  if (!SetEnvironmentVariableW(L"MOZ_CRASHREPORTER_DISABLE", L"1")) {
    return fail(L"Der Absturzmelder konnte nicht deaktiviert werden.");
  }
  SetEnvironmentVariableW(L"NYRO_OPEN_PROFILES",
    wcscmp(args, L"--profiles") == 0 ? L"1" : NULL);
  if (FAILED(StringCchPrintfW(host, MAX_PATH, L"%ls\\engine", dir)) ||
      FAILED(StringCchPrintfW(exe, MAX_PATH, L"%ls\\NYRO.exe", host)) ||
      FAILED(StringCchPrintfW(ini, MAX_PATH, L"%ls\\platform.ini", host)) ||
      !GetPrivateProfileStringW(L"Build", L"BuildID", L"", build, 64, ini) ||
      wcscmp(build, NYRO_RUNTIME_BUILD) != 0) {
    return fail(L"Die passende NYRO-Laufzeit fehlt. "
                L"Bitte aktualisiere den NYRO-Build. Dein Profil bleibt erhalten.");
  }
  if (FAILED(StringCchPrintfW(command, ARRAYSIZE(command),
      L"\"%ls\" -app \"%ls\\browser-" NYRO_BUILD L"\\application.ini\""
#if defined(NYRO_TEST) && !defined(NYRO_WINDOW_CHECK)
      L" -headless -offline"
#endif
#if defined(NYRO_TEST) || defined(NYRO_LOCAL)
      L" -no-remote -profile \"%ls\\profile\""
#endif
      , exe, dir, dir))) {
    return fail(L"Programmpfad zu lang.");
  }
#if !defined(NYRO_TEST) && !defined(NYRO_LOCAL)
  wchar_t profile[MAX_PATH], data[MAX_PATH];
  BOOL adopt = SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_APPDATA, NULL, 0, data)) &&
               previousProfile(dir, data, profile, ARRAYSIZE(profile));
  SetEnvironmentVariableW(L"NYRO_ADOPT_PROFILE", adopt ? L"1" : NULL);
  if (adopt && (FAILED(StringCchCatW(command, ARRAYSIZE(command), L" -profile \"")) ||
                FAILED(StringCchCatW(command, ARRAYSIZE(command), profile)) ||
                FAILED(StringCchCatW(command, ARRAYSIZE(command), L"\"")))) {
    return fail(L"Profilpfad zu lang.");
  }
#else
  SetEnvironmentVariableW(L"NYRO_ADOPT_PROFILE", NULL);
#endif
  if (!appendTarget(command, ARRAYSIZE(command))) return 2;
  STARTUPINFOW startup = {0};
  startup.cb = sizeof(startup);
  startup.dwFlags = STARTF_TITLEISAPPID;
  startup.lpTitle = browserId;
  PROCESS_INFORMATION process;
  if (!CreateProcessW(exe, command, NULL, NULL, FALSE, 0, NULL, host, &startup, &process)) {
    return fail(L"Gecko konnte nicht gestartet werden.");
  }
  CloseHandle(process.hThread);
  DWORD result = 0;
#ifdef NYRO_TEST
#ifdef NYRO_WINDOW_CHECK
  const DWORD timeout = 132000; // Occluded Windows UI timers can be throttled.
#else
  const DWORD timeout = 88000;
#endif
  if (WaitForSingleObject(process.hProcess, timeout) == WAIT_TIMEOUT) {
    TerminateProcess(process.hProcess, 2);
    result = 2;
  } else {
    GetExitCodeProcess(process.hProcess, &result);
  }
#endif
  CloseHandle(process.hProcess);
  return (int)result;
}
