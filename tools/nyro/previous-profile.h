// SPDX-License-Identifier: MPL-2.0
#pragma once
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>
#include <shlobj.h>
#include <strsafe.h>

// Adopt a profile after a known move only if all NYRO install entries agree.
static BOOL previousProfile(const wchar_t *dir, const wchar_t *data,
                            wchar_t *profile, size_t capacity) {
  wchar_t ini[MAX_PATH], path[MAX_PATH] = {0}, host[MAX_PATH];
  wchar_t sections[8192], oldDir[MAX_PATH], candidate[MAX_PATH];
  if (FAILED(StringCchPrintfW(ini, MAX_PATH, L"%ls\\Foxxz\\profiles.ini", data))) return FALSE;
  DWORD size = GetPrivateProfileSectionNamesW(sections, ARRAYSIZE(sections), ini);
  if (!size || size >= ARRAYSIZE(sections) - 2 ||
      !GetPrivateProfileIntW(L"General", L"StartWithLastProfile", 1, ini)) return FALSE;
  for (wchar_t *s = sections; *s; s += wcslen(s) + 1) {
    if (wcsncmp(s, L"Install", 7)) continue;
    DWORD len = GetPrivateProfileStringW(s, L"Default", L"", candidate, MAX_PATH, ini);
    if (!len || len >= MAX_PATH - 1 || (*path && _wcsicmp(candidate, path))) return FALSE;
    if (FAILED(StringCchCopyW(path, MAX_PATH, candidate))) return FALSE;
  }
  if (wcsncmp(path, L"Profiles/", 9) || !path[9] || path[9] == L'.' ||
      wcspbrk(path + 9, L"\\/:*?\"<>|\r\n") ||
      FAILED(StringCchPrintfW(profile, capacity, L"%ls\\Foxxz\\Profiles\\%ls", data, path + 9))) return FALSE;
  DWORD attr = GetFileAttributesW(profile);
  if (attr == INVALID_FILE_ATTRIBUTES || !(attr & FILE_ATTRIBUTE_DIRECTORY) ||
      (attr & FILE_ATTRIBUTE_REPARSE_POINT) ||
      FAILED(StringCchPrintfW(ini, MAX_PATH, L"%ls\\compatibility.ini", profile))) return FALSE;
  if (!GetPrivateProfileStringW(L"Compatibility", L"LastPlatformDir", L"", oldDir, MAX_PATH, ini))
    return FALSE;
  if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_LOCAL_APPDATA, NULL, 0, host)) &&
      SUCCEEDED(StringCchCatW(host, MAX_PATH, L"\\Programs\\NYRO")) && !_wcsicmp(dir, host) &&
      oldDir[0] && oldDir[1] == L':' && (!_wcsicmp(oldDir + 2, L"\\FoxxzBrowser\\dist\\NYRO\\engine") ||
      !_wcsicmp(oldDir + 2, L"\\NYRO\\dist\\NYRO\\engine"))) return TRUE;
  if (dir[0] && dir[1] == L':' && !_wcsicmp(dir + 2, L"\\NYRO\\dist\\NYRO") &&
      oldDir[0] && oldDir[1] == L':' && !_wcsnicmp(dir, oldDir, 2) &&
      !_wcsicmp(oldDir + 2, L"\\FoxxzBrowser\\dist\\NYRO\\engine")) return TRUE;
  return SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_PROGRAM_FILES, NULL, 0, host)) &&
         SUCCEEDED(StringCchCatW(host, MAX_PATH, L"\\Zen Browser")) && !_wcsicmp(oldDir, host);
}
