// SPDX-License-Identifier: MPL-2.0
#include <windows.h>
#include <shellapi.h>
#include <wctype.h>
#include <assert.h>
#include "open-target.h"

int wmain(int argc, wchar_t **argv) {
  wchar_t command[32767] = {0};
  assert(argc == 3 && !wcscmp(argv[1], L"--open"));
  assert(appendTarget(command, ARRAYSIZE(command)));
  assert(wcsstr(command, argv[2]));
  assert(allowedTarget(L"http://127.0.0.1:8080/hello"));
  assert(allowedTarget(L"https://example.org/a%20b?x=3&y=4#test"));
  assert(!allowedTarget(L"file:///C:/Windows/win.ini"));
  assert(!allowedTarget(L"javascript:alert(1)"));
  assert(!allowedTarget(L"about:config"));
  assert(!allowedTarget(L"https://host/\" -profile test"));
  assert(!allowedTarget(L"https://host/path\\"));
  assert(!allowedTarget(L"--no-remote"));
  assert(!allowedTarget(L"\\\\server\\share\\file.html"));
  assert(!allowedTarget(L"data:text/html,test"));
  return 0;
}
