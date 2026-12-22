// SPDX-License-Identifier: MPL-2.0
#pragma once
#include <windows.h>
#include <strsafe.h>

static BOOL allowedTarget(const wchar_t *target) {
  size_t len = wcslen(target);
  if (!len || len > 24576 || target[len - 1] == L'\\' || wcschr(target, L'"')) return FALSE;
  for (const wchar_t *p = target; *p; ++p) if (*p < 32) return FALSE;
  int prefix = !_wcsnicmp(target, L"https://", 8) ? 8 :
               !_wcsnicmp(target, L"http://", 7) ? 7 : 0;
  if (prefix) {
    return target[prefix] && !wcspbrk(target, L" \\") &&
           !wcschr(L"/?#", target[prefix]);
  }
  if (len < 7 || !iswalpha(target[0]) || target[1] != L':' || target[2] != L'\\' ||
      wcschr(target + 2, L':')) return FALSE;
  const wchar_t *ext = wcsrchr(target, L'.');
  if (!ext || (_wcsicmp(ext, L".htm") && _wcsicmp(ext, L".html"))) return FALSE;
  DWORD attr = GetFileAttributesW(target);
  return attr != INVALID_FILE_ATTRIBUTES && !(attr & FILE_ATTRIBUTE_DIRECTORY);
}

static BOOL appendTarget(wchar_t *command, size_t capacity) {
  int count = 0;
  wchar_t **argv = CommandLineToArgvW(GetCommandLineW(), &count);
  if (!argv) return FALSE;
  BOOL ok = count == 1 || (count == 2 && !wcscmp(argv[1], L"--profiles"));
  if (count == 3 && !wcscmp(argv[1], L"--open") && allowedTarget(argv[2])) {
    ok = SUCCEEDED(StringCchCatW(command, capacity, L" -url \"")) &&
         SUCCEEDED(StringCchCatW(command, capacity, argv[2])) &&
         SUCCEEDED(StringCchCatW(command, capacity, L"\""));
  }
  LocalFree(argv);
  return ok;
}
