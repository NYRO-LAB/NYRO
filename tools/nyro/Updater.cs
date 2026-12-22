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

[assembly: AssemblyTitle("NYRO Update")]
[assembly: AssemblyProduct("NYRO")]
[assembly: AssemblyVersion("0.1.1.0")]

internal static class Updater {
    const string Repo = "NYRO-LAB/NYRO";
    const string Endpoint = "https://api.github.com/repos/" + Repo + "/releases?per_page=30";
    const string Title = "NYRO Update";
    internal static readonly Version Current = new Version("0.1.1");
    static readonly bool German = CultureInfo.CurrentUICulture.TwoLetterISOLanguageName == "de";
    static string Local(string en, string de) { return German ? de : en; }
    internal static string Name(Version version) { return "NYRO-Setup-" + version + "a-win64.exe"; }

    public sealed class Release {
        public string tag_name { get; set; }
        public bool draft { get; set; }
        public Asset[] assets { get; set; }
    }
    public sealed class Asset { public string name { get; set; } }

    internal static Version Latest(string json) {
        Version best = null;
        var list = new JavaScriptSerializer().Deserialize<Release[]>(json);
        foreach (var release in list) {
            if (release.draft || release.tag_name == null || release.assets == null) continue;
            var tag = Regex.Match(release.tag_name, @"\Av(\d{1,5}\.\d{1,5}\.\d{1,5})a\z");
            Version version;
            if (!tag.Success || !Version.TryParse(tag.Groups[1].Value, out version)
                || version.ToString() != tag.Groups[1].Value) continue;
            var files = new HashSet<string>();
            foreach (var asset in release.assets) files.Add(asset.name);
            if (files.Contains(Name(version)) && files.Contains(Name(version) + ".sig")
                && (best == null || version > best)) best = version;
        }
        return best;
    }

    static void Download(string address, Stream output, int limit) {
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
                var buffer = new byte[65536];
                using (var stream = response.GetResponseStream()) {
                    int count;
                    while ((count = stream.Read(buffer, 0, buffer.Length)) > 0) {
                        if (output.Length + count > limit) throw new InvalidDataException();
                        output.Write(buffer, 0, count);
                    }
                }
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

    static void Fetch(Version version, bool verifyOnly) {
        string name = Name(version);
        string url = "https://github.com/" + Repo + "/releases/download/v" + version + "a/" + name;
        var sig = Read(url + ".sig", 384);
        string folder = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                                     "NYRO", "Updates", Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(folder);
        string path = Path.Combine(folder, name);
        try {
            using (var file = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                Download(url, file, 512 * 1024 * 1024);
            using (var file = File.OpenRead(path)) {
                if (!Verify(file, name, sig)) throw new CryptographicException("Invalid NYRO release signature");
                if (verifyOnly) return;
                if (version <= Current) throw new InvalidDataException();
                if (MessageBox.Show(Local("Signature verified. Close NYRO, then click OK to start setup.",
                    "Signatur geprüft. Schließe NYRO und klicke dann auf OK, um das Setup zu starten."),
                    Title, MessageBoxButtons.OKCancel, MessageBoxIcon.Information) != DialogResult.OK) return;
                using (var setup = Process.Start(new ProcessStartInfo(path) {
                    UseShellExecute = false, WorkingDirectory = folder
                })) setup.WaitForExit();
            }
        } finally {
            File.Delete(path);
            Directory.Delete(folder);
        }
    }

    [STAThread]
    static int Main(string[] args) {
        bool probe = args.Length == 1 && (args[0] == "--check" || args[0] == "--verify-release");
        if (args.Length != 0 && !probe) return 2;
        try {
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
            Version latest = Latest(Encoding.UTF8.GetString(Read(Endpoint, 2 * 1024 * 1024)));
            if (probe) {
                Console.WriteLine(latest == null ? "No published builds" : latest + "a");
                if (args[0] == "--verify-release") {
                    if (latest == null || latest != Current) return 3;
                    Fetch(latest, true);
                    Console.WriteLine("Verified " + Name(latest));
                }
            } else if (latest == null || latest <= Current) {
                MessageBox.Show(Local("No newer NYRO release is available.", "Keine neuere NYRO-Version verfügbar."),
                    Title, MessageBoxButtons.OK, MessageBoxIcon.Information);
            } else if (MessageBox.Show("NYRO " + latest + "a\n\n" + Local("Download the installer from GitHub?",
                "Installer von GitHub herunterladen?"), Title, MessageBoxButtons.YesNo,
                MessageBoxIcon.Question) == DialogResult.Yes) {
                Fetch(latest, false);
            }
            return 0;
        } catch (Exception ex) {
            if (probe) Console.Error.WriteLine(ex.GetType().Name + ": " + ex.Message);
            else MessageBox.Show(Local("Could not check or verify the update. Please try again later.",
                "Das Update konnte nicht abgerufen oder überprüft werden. Versuche es später erneut."),
                Title, MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }
}
