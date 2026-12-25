// SPDX-License-Identifier: MPL-2.0
#define NOMINMAX
#include <windows.h>
#include <d3d11.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.Graphics.Capture.h>
#include <winrt/Windows.Graphics.DirectX.Direct3D11.h>
#include <windows.graphics.capture.interop.h>
#include <windows.graphics.directx.direct3d11.interop.h>
#include <algorithm>
#include <cstdio>
#include <filesystem>

using namespace winrt;
using namespace winrt::Windows::Graphics::Capture;
using namespace winrt::Windows::Graphics::DirectX;
using namespace winrt::Windows::Graphics::DirectX::Direct3D11;
namespace fs = std::filesystem;

bool IsTestWindow(HWND window, DWORD pid, const fs::path& exe) {
  DWORD owner = 0;
  GetWindowThreadProcessId(window, &owner);
  if (!pid || owner != pid || !fs::exists("tiles.ready")) return false;
  const auto profile = fs::current_path();
  auto dist = exe.parent_path().parent_path().parent_path().parent_path();
  if (profile.filename() != "profile" || profile.parent_path().parent_path() != dist ||
      !profile.parent_path().filename().wstring().starts_with(L"check-") ||
      exe.filename() != "NYRO.exe" || exe.parent_path().filename() != "engine" ||
      exe.parent_path().parent_path().parent_path().filename() != "local") return false;
  handle process(OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE, pid));
  wchar_t file[MAX_PATH];
  DWORD size = MAX_PATH;
  return process && QueryFullProcessImageNameW(process.get(), 0, file, &size) &&
         fs::equivalent(file, exe);
}

int wmain(int argc, wchar_t** argv) try {
  const bool title = argc == 5 && wcscmp(argv[4], L"--title") == 0;
  if (argc != 4 && !title) return 1;
  HWND window = reinterpret_cast<HWND>(_wcstoui64(argv[1], nullptr, 10));
  DWORD pid = _wtoi(argv[2]);
  if (!IsTestWindow(window, pid, argv[3])) return 2;

  init_apartment(apartment_type::multi_threaded);
  auto interop = get_activation_factory<GraphicsCaptureItem, IGraphicsCaptureItemInterop>();
  GraphicsCaptureItem item{nullptr};
  check_hresult(interop->CreateForWindow(window, guid_of<GraphicsCaptureItem>(), put_abi(item)));
  com_ptr<ID3D11Device> device;
  com_ptr<ID3D11DeviceContext> context;
  check_hresult(D3D11CreateDevice(nullptr, D3D_DRIVER_TYPE_HARDWARE, nullptr,
      D3D11_CREATE_DEVICE_BGRA_SUPPORT, nullptr, 0, D3D11_SDK_VERSION,
      device.put(), nullptr, context.put()));
  com_ptr<::IInspectable> inspect;
  check_hresult(CreateDirect3D11DeviceFromDXGIDevice(device.as<IDXGIDevice>().get(), inspect.put()));
  auto pool = Direct3D11CaptureFramePool::CreateFreeThreaded(inspect.as<IDirect3DDevice>(),
      DirectXPixelFormat::B8G8R8A8UIntNormalized, 3, item.Size());
  auto session = pool.CreateCaptureSession(item);
  session.IsCursorCaptureEnabled(false);
  try {
    session.MinUpdateInterval(winrt::Windows::Foundation::TimeSpan{10000});
  } catch (const hresult_no_interface&) {}
  handle signal(CreateEventW(nullptr, false, false, nullptr));
  auto arrived = pool.FrameArrived(
      [&](auto const&, auto const&) { SetEvent(signal.get()); });
  com_ptr<ID3D11Texture2D> column;
  const int height = item.Size().Height;
  const UINT x = item.Size().Width / 2;
  D3D11_TEXTURE2D_DESC desc{};
  desc.Width = desc.MipLevels = desc.ArraySize = desc.SampleDesc.Count = 1;
  desc.Height = height;
  desc.Format = DXGI_FORMAT_B8G8R8A8_UNORM;
  desc.Usage = D3D11_USAGE_STAGING;
  desc.CPUAccessFlags = D3D11_CPU_ACCESS_READ;
  check_hresult(device->CreateTexture2D(&desc, nullptr, column.put()));
  com_ptr<ID3D11Texture2D> row;
  if (title) {
    auto line = desc;
    line.Width = item.Size().Width;
    line.Height = 1;
    check_hresult(device->CreateTexture2D(&line, nullptr, row.put()));
  }

  FILETIME time;
  LARGE_INTEGER freq, ticks;
  QueryPerformanceFrequency(&freq);
  GetSystemTimePreciseAsFileTime(&time);
  QueryPerformanceCounter(&ticks);
  const auto origin = ((static_cast<long long>(time.dwHighDateTime) << 32) | time.dwLowDateTime)
      - 116444736000000000LL - static_cast<long long>(1e7 * ticks.QuadPart / freq.QuadPart);
  session.StartCapture();
  puts("ms,top,bottom,lines,width");
  handle ready(CreateFileW(L"tiles.go", GENERIC_WRITE, FILE_SHARE_READ, nullptr,
                           CREATE_NEW, FILE_ATTRIBUTE_NORMAL, nullptr));
  if (!ready) return 5;
  auto until = GetTickCount64() + 90000;
  while (IsWindow(window) && GetTickCount64() < until && !fs::exists("tiles.done")) {
    if (WaitForSingleObject(signal.get(), 150) != WAIT_OBJECT_0) continue;
    auto frame = pool.TryGetNextFrame();
    if (!frame) continue;
    if (frame.ContentSize().Height != height || frame.ContentSize().Width / 2 != x) return 3;
    auto surface = frame.Surface().as<
        ::Windows::Graphics::DirectX::Direct3D11::IDirect3DDxgiInterfaceAccess>();
    com_ptr<ID3D11Texture2D> texture;
    check_hresult(surface->GetInterface(guid_of<ID3D11Texture2D>(), texture.put_void()));
    const D3D11_BOX src{x, 0, 0, x + 1, desc.Height, 1};
    context->CopySubresourceRegion(column.get(), 0, 0, 0, 0, texture.get(), 0, &src);
    const UINT width = frame.ContentSize().Width;
    if (title) {
      const UINT y = height / 3;
      const D3D11_BOX band{0, y, 0, width, y + 1, 1};
      context->CopySubresourceRegion(row.get(), 0, 0, 0, 0, texture.get(), 0, &band);
    }
    D3D11_MAPPED_SUBRESOURCE bits;
    check_hresult(context->Map(column.get(), 0, D3D11_MAP_READ, 0, &bits));
    int first = height, last = -1, lines = 0;
    for (int y = 0; y < height; ++y) {
      auto color = static_cast<const BYTE*>(bits.pData) + y * bits.RowPitch;
      if (color[2] > 225 && color[1] > 183 && color[1] < 228 && color[0] < 55) {
        if (last == -1 || y != last + 1) ++lines;
        first = std::min(first, y);
        last = y;
      }
    }
    context->Unmap(column.get(), 0);
    int pageWidth = 0;
    if (title) {
      check_hresult(context->Map(row.get(), 0, D3D11_MAP_READ, 0, &bits));
      int left = -1, right = -1;
      for (int i = 0; i < static_cast<int>(width); ++i) {
        const auto color = static_cast<const BYTE*>(bits.pData) + i * 4;
        if (left < 0 && color[2] > 220 && color[1] < 80 && color[0] < 60) left = i;
        if (color[2] < 60 && color[1] > 210 && color[0] < 130) right = i;
      }
      context->Unmap(row.get(), 0);
      if (left >= 0 && right > left) pageWidth = right - left + 1;
    }
    printf("%lld,%d,%d,%d,%d\n", (origin + frame.SystemRelativeTime().count()) / 10000,
           first, last, lines, pageWidth);
    frame.Close();
  }
  pool.FrameArrived(arrived);
  session.Close();
  pool.Close();
  return 0;
} catch (const hresult_error& e) {
  fwprintf(stderr, L"%ls\n", e.message().c_str());
  return 4;
}
