// SPDX-License-Identifier: MPL-2.0
// Run only in the staging directory.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <imagehlp.h>

static BOOL copyResource(HANDLE update, LPCWSTR type, WORD id) {
  HRSRC res = FindResourceW(NULL, MAKEINTRESOURCEW(id), type);
  if (!res) return FALSE;
  HGLOBAL data = LoadResource(NULL, res);
  return data && UpdateResourceW(update, type, MAKEINTRESOURCEW(id), 0x409,
                                  LockResource(data), SizeofResource(NULL, res));
}

int wmain(int argc, wchar_t **argv) {
  const wchar_t *target = L"NYRO.exe";
  if (argc != 2 || !CopyFileW(argv[1], target, TRUE)) return 1;
  // Branding changes invalidate the upstream signature.
  HANDLE file = CreateFileW(target, GENERIC_READ | GENERIC_WRITE, 0, NULL,
                            OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, NULL);
  if (file == INVALID_HANDLE_VALUE) return 2;
  DWORD count = 0;
  BOOL ok = ImageEnumerateCertificates(file, CERT_SECTION_TYPE_ANY, &count, NULL, 0);
  while (ok && count) ok = ImageRemoveCertificate(file, --count);
  CloseHandle(file);
  if (!ok) return 3;
  HANDLE update = BeginUpdateResourceW(target, FALSE);
  if (!update) return 4;
  ok = copyResource(update, RT_VERSION, 1) && copyResource(update, RT_GROUP_ICON, 1);
  HRSRC icons = FindResourceW(NULL, MAKEINTRESOURCEW(1), RT_GROUP_ICON);
  const BYTE *group = icons ? LockResource(LoadResource(NULL, icons)) : NULL;
  if (!group || SizeofResource(NULL, icons) < 6) ok = FALSE;
  if (ok) {
    WORD frames = MAKEWORD(group[4], group[5]);
    ok = frames && SizeofResource(NULL, icons) >= 6u + frames * 14u;
    for (WORD i = 0; ok && i < frames; ++i) {
      const BYTE *entry = group + 6 + i * 14;
      ok = copyResource(update, RT_ICON, MAKEWORD(entry[12], entry[13]));
    }
  }
  if (!EndUpdateResourceW(update, !ok) || !ok) return 5;
  return 0;
}
