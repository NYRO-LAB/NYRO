// SPDX-License-Identifier: MPL-2.0
// Built only in the verification package. Use synthetic INIs exclusively.
#include "previous-profile.h"
#include <assert.h>

int wmain(int argc, wchar_t **argv) {
  assert(argc == 2);
  const wchar_t *dir = L"D:\\NYRO\\dist\\NYRO";
  wchar_t ini[MAX_PATH], compat[MAX_PATH], expected[MAX_PATH], result[MAX_PATH];
  assert(SUCCEEDED(StringCchPrintfW(ini, MAX_PATH, L"%ls\\Foxxz\\profiles.ini", argv[1])));
  assert(SUCCEEDED(StringCchPrintfW(expected, MAX_PATH, L"%ls\\Foxxz\\Profiles\\Test", argv[1])));
  assert(SUCCEEDED(StringCchPrintfW(compat, MAX_PATH, L"%ls\\compatibility.ini", expected)));
  if (GetFileAttributesW(ini) != INVALID_FILE_ATTRIBUTES ||
      GetFileAttributesW(compat) != INVALID_FILE_ATTRIBUTES) return 1;
  assert(WritePrivateProfileStringW(L"InstallA", L"Default", L"Profiles/Test", ini));
  assert(WritePrivateProfileStringW(L"InstallB", L"Default", L"Profiles/Test", ini));
  assert(WritePrivateProfileStringW(L"Compatibility", L"LastPlatformDir",
                                    L"D:\\FoxxzBrowser\\dist\\NYRO\\engine", compat));
  assert(previousProfile(dir, argv[1], result, MAX_PATH) && !wcscmp(expected, result));
  assert(!previousProfile(L"E:\\NYRO\\dist\\NYRO", argv[1], result, MAX_PATH));
  assert(WritePrivateProfileStringW(L"General", L"StartWithLastProfile", L"0", ini));
  assert(!previousProfile(dir, argv[1], result, MAX_PATH));
  assert(WritePrivateProfileStringW(L"General", L"StartWithLastProfile", L"1", ini));
  assert(WritePrivateProfileStringW(L"InstallB", L"Default", L"Profiles/Other", ini));
  assert(!previousProfile(dir, argv[1], result, MAX_PATH));
  assert(WritePrivateProfileStringW(L"InstallB", L"Default", L"Profiles/Test", ini));
  assert(WritePrivateProfileStringW(L"Compatibility", L"LastPlatformDir",
                                    L"D:\\NYRO\\dist\\NYRO\\engine", compat));
  assert(!previousProfile(dir, argv[1], result, MAX_PATH));
  return 0;
}
