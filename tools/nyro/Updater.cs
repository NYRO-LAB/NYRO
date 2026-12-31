// SPDX-License-Identifier: MPL-2.0
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Net;
using System.Reflection;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.Script.Serialization;
using System.Windows.Forms;
using Microsoft.Win32;

[assembly: AssemblyTitle("NYRO Update")]
[assembly: AssemblyProduct("NYRO")]
[assembly: AssemblyVersion("0.2.2.0")]
[assembly: AssemblyInformationalVersion("0.2.2a Preview")]

internal static class Updater {
    const string Repo = "NYRO-LAB/NYRO";
    const string Endpoint = "https://api.github.com/repos/" + Repo + "/releases?per_page=30";
    const string Title = "NYRO Update";
    internal static readonly Version Current = new Version("0.2.2");
    static readonly bool German = CultureInfo.CurrentUICulture.TwoLetterISOLanguageName == "de";
    static string Local(string en, string de) { return German ? de : en; }
    internal static string Name(Version version) { return "NYRO-Setup-" + version + "a-win64.exe"; }

    public sealed class Release {
        public string tag_name { get; set; }
        public bool draft { get; set; }
        public Asset[] assets { get; set; }
    }
    public sealed class Asset {
        public string name { get; set; }
        public string state { get; set; }
    }

    internal static Version Latest(string json) {
        Version best = null;
        var list = new JavaScriptSerializer().Deserialize<Release[]>(json);
        foreach (var release in list) {
            if (release == null || release.draft || release.tag_name == null || release.assets == null) continue;
            var tag = Regex.Match(release.tag_name, @"\Av(\d{1,5}\.\d{1,5}\.\d{1,5})a\z");
            Version version;
            if (!tag.Success || !Version.TryParse(tag.Groups[1].Value, out version)
                || version.ToString() != tag.Groups[1].Value) continue;
            var files = new HashSet<string>();
            foreach (var asset in release.assets)
                if (asset != null && (asset.state == null || asset.state == "uploaded")) files.Add(asset.name);
            if (files.Contains(Name(version)) && files.Contains(Name(version) + ".sig")
                && (best == null || version > best)) best = version;
        }
        return best;
    }

    static void Download(string address, Stream output, int limit, bool progress = false) {
        var url = new Uri(address);
        for (int i = 0; i < 4; i++) {
            if (url.Scheme != "https" || !url.IsDefaultPort || url.UserInfo.Length != 0 ||
                !(url.Host == "github.com" || url.Host == "api.github.com" ||
                  url.Host.EndsWith(".githubusercontent.com", StringComparison.OrdinalIgnoreCase)))
                throw new InvalidDataException("Unexpected release host");
            var request = (HttpWebRequest)WebRequest.Create(url);
            request.UserAgent = "NYRO-Update";
            request.AllowAutoRedirect = false;
            request.Timeout = 30000;
            request.ReadWriteTimeout = 30000;
            using (var response = (HttpWebResponse)request.GetResponse()) {
                if ((int)response.StatusCode >= 300 && (int)response.StatusCode < 400) {
                    url = new Uri(url, response.Headers["Location"]);
                    continue;
                }
                if (response.StatusCode != HttpStatusCode.OK || response.ContentLength > limit)
                    throw new InvalidDataException();
                var elapsed = Stopwatch.StartNew();
                long total = response.ContentLength;
                if (progress) Console.WriteLine("progress 0 " + total);
                var buffer = new byte[65536];
                using (var stream = response.GetResponseStream()) {
                    int count;
                    while ((count = stream.Read(buffer, 0, buffer.Length)) > 0) {
                        if (output.Length + count > limit) throw new InvalidDataException();
                        output.Write(buffer, 0, count);
                        if (progress && elapsed.ElapsedMilliseconds >= 125) {
                            Console.WriteLine("progress " + output.Length + " " + total);
                            elapsed.Restart();
                        }
                    }
                }
                if (total >= 0 && output.Length != total) throw new EndOfStreamException();
                if (progress) Console.WriteLine("progress " + output.Length + " " + output.Length);
                return;
            }
        }
        throw new InvalidDataException("Too many redirects");
    }

    static byte[] Read(string url, int limit) {
        using (var stream = new MemoryStream()) {
            Download(url, stream, limit);
            return stream.ToArray();
        }
    }

    internal static bool Verify(Stream file, string name, byte[] signature) {
        using (var sha = SHA256.Create())
        using (var rsa = new RSACng())
        using (var key = new StreamReader(typeof(Updater).Assembly.GetManifestResourceStream("release-public.xml"))) {
            rsa.FromXmlString(key.ReadToEnd());
            string hash = BitConverter.ToString(sha.ComputeHash(file)).Replace("-", "");
            byte[] data = Encoding.ASCII.GetBytes(Repo + " win64 " + name + " " + hash);
            return rsa.VerifyData(data, signature, HashAlgorithmName.SHA256, RSASignaturePadding.Pkcs1);
        }
    }

    internal static string StagedFile(Version version, string token) {
        if (!Regex.IsMatch(token, @"\A[a-f0-9]{32}\z")) throw new InvalidDataException();
        return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                            "NYRO", "Updates", token, Name(version));
    }

    static void RemoveStage(string path) {
        File.Delete(path);
        File.Delete(path + ".sig");
        Directory.Delete(Path.GetDirectoryName(path));
    }

    static void Fetch(Version version, string token, bool verifyOnly) {
        string name = Name(version);
        string url = "https://github.com/" + Repo + "/releases/download/v" + version + "a/" + name;
        string path = StagedFile(version, token);
        var sig = Read(url + ".sig", 384);
        if (sig.Length != 384) throw new InvalidDataException();
        string folder = Path.GetDirectoryName(path);
        if (Directory.Exists(folder)) throw new IOException();
        Directory.CreateDirectory(folder);
        bool keep = false;
        try {
            using (var file = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                Download(url, file, 512 * 1024 * 1024, true);
            Console.WriteLine("verifying");
            using (var file = File.OpenRead(path))
                if (!Verify(file, name, sig)) throw new CryptographicException("Invalid NYRO release signature");
            if (!verifyOnly) {
                using (var proof = new FileStream(path + ".sig", FileMode.CreateNew, FileAccess.Write))
                    proof.Write(sig, 0, sig.Length);
                keep = true;
                Console.WriteLine("ready");
            }
        } finally {
            if (!keep) RemoveStage(path);
        }
    }

    internal static Version Target(string value) {
        Version version;
        if (!Regex.IsMatch(value, @"\A\d{1,5}\.\d{1,5}\.\d{1,5}\z") ||
            !Version.TryParse(value, out version) || version.ToString() != value || version <= Current)
            throw new InvalidDataException();
        return version;
    }

    internal const string SilentOptions = "/CURRENTUSER /SP- /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /NOCLOSEAPPLICATIONS /NORESTARTAPPLICATIONS";

    static void Apply(Version version, string token, int parent) {
        string path = StagedFile(version, token);
        string root = Directory.GetParent(Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location)).FullName;
        string launcher = Path.Combine(root, "NYRO.exe");
        string engine = Path.Combine(root, "engine", "NYRO.exe");
        var installed = Registry.GetValue(@"HKEY_CURRENT_USER\Software\Clients\StartMenuInternet\NYRO",
                                          "InstallPath", null) as string;
        if (!String.Equals(root, installed, StringComparison.OrdinalIgnoreCase) || parent <= 0)
            throw new InvalidOperationException();
        Process browser = null;
        try { browser = Process.GetProcessById(parent); }
        catch (ArgumentException) { } // Shutdown may already have completed.
        using (browser) {
            if (browser != null && !browser.HasExited && !browser.WaitForExit(90000))
                throw new TimeoutException();
        }
        foreach (var other in Process.GetProcessesByName("NYRO")) {
            using (other) {
                if (!other.HasExited && String.Equals(other.MainModule.FileName, engine, StringComparison.OrdinalIgnoreCase)
                    && !other.WaitForExit(3000)) throw new InvalidOperationException();
            }
        }
        if (FileVersionInfo.GetVersionInfo(launcher).ProductVersion != Current + "a Preview")
            throw new InvalidOperationException();
        using (var file = File.OpenRead(path)) {
            if (new FileInfo(path + ".sig").Length != 384 ||
                !Verify(file, Name(version), File.ReadAllBytes(path + ".sig")))
                throw new CryptographicException();
            using (var setup = Process.Start(new ProcessStartInfo(path, SilentOptions) {
                UseShellExecute = false, WorkingDirectory = Path.GetDirectoryName(path)
            })) {
                setup.WaitForExit();
                if (setup.ExitCode != 0 || FileVersionInfo.GetVersionInfo(launcher).ProductVersion != version + "a Preview")
                    throw new InvalidOperationException();
            }
        }
        Process.Start(new ProcessStartInfo(launcher) { UseShellExecute = false, WorkingDirectory = root }).Dispose();
        try { RemoveStage(path); }
        catch (IOException) { }
        catch (UnauthorizedAccessException) { }
    }

    [STAThread]
    static int Main(string[] args) {
        bool apply = args.Length == 4 && args[0] == "--apply";
        try {
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
            if (apply) {
                bool first;
                using (var guard = new System.Threading.Mutex(true, @"Local\NYRO.Browser.Update", out first)) {
                    if (!first) return 4;
                    Apply(Target(args[1]), args[2], Int32.Parse(args[3], CultureInfo.InvariantCulture));
                }
                return 0;
            }
            if (args.Length == 3 && args[0] == "--stage") {
                Fetch(Target(args[1]), args[2], false);
                return 0;
            }
            if (args.Length != 1 || (args[0] != "--check" && args[0] != "--verify-release")) return 2;
#if NYRO_TEST
            Version latest = Current;
#else
            Version latest = Latest(Encoding.UTF8.GetString(Read(Endpoint, 2 * 1024 * 1024)));
#endif
            Console.WriteLine(latest == null ? "No published builds" : latest + "a");
            if (args[0] == "--verify-release") {
                if (latest == null || latest != Current) return 3;
                Fetch(latest, Guid.NewGuid().ToString("N"), true);
                Console.WriteLine("Verified " + Name(latest));
            }
            return 0;
        } catch (Exception ex) {
            if (!apply) Console.Error.WriteLine(ex.GetType().Name + ": " + ex.Message);
            else MessageBox.Show(Local("Update failed. Close all NYRO windows and try again.",
                "Update fehlgeschlagen. Schließe alle NYRO-Fenster und versuche es erneut."),
                Title, MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }
}
