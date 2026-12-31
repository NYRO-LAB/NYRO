// SPDX-License-Identifier: MPL-2.0
using System;
using System.IO;

internal static class UpdateTests {
    private static void Check(bool ok) {
        if (!ok) throw new InvalidDataException("Release verification test failed");
    }

    private static string Release(string version, bool draft) {
        var name = Updater.Name(new Version(version));
        return "{\"tag_name\":\"v" + version + "a\",\"draft\":" + (draft ? "true" : "false") +
               ",\"prerelease\":true,\"assets\":[{\"state\":\"uploaded\",\"name\":\"" + name +
               "\"},{\"state\":\"uploaded\",\"name\":\"" + name + ".sig\"}]}";
    }

    public static void Main(string[] args) {
        var next = new Version(Updater.Current.Major, Updater.Current.Minor, Updater.Current.Build + 1);
        Check(Updater.Target(next.ToString()) == next);
        foreach (var target in new[] { "0.0.0", "1.02.3", "1.2.3.4", "../setup", "1.2.3a", Updater.Current.ToString() }) {
            bool invalid = false;
            try { Updater.Target(target); }
            catch (InvalidDataException) { invalid = true; }
            Check(invalid);
        }
        Check(Updater.StagedFile(next, new string('a', 32)).EndsWith(Updater.Name(next)));
        bool rejected = false;
        try { Updater.StagedFile(next, "../"); }
        catch (InvalidDataException) { rejected = true; }
        Check(rejected);
        foreach (var option in new[] { "/VERYSILENT", "/NORESTART", "/NOCLOSEAPPLICATIONS", "/CURRENTUSER" })
            Check(Updater.SilentOptions.Contains(option));
        var list = "[" + Release("0.1.10", false) + "," + Release("0.1.2", false) + "," +
                   Release("0.1.11", true) + "," + Release("0.1.12", false).Replace(".sig", ".tmp") + "]";
        Check(Updater.Latest("[]") == null);
        Check(Updater.Latest(list) == new Version("0.1.10"));
        var releases = new[] {
            Release("0.1.11", false), Release("0.2.0", false), Release("0.1.12", false),
            Release("0.1.10", false), Release("0.3.0", true), Release("1.0.0", false).Replace(".sig", ".tmp"),
            Release("0.2.1", false).Replace("uploaded", "starter"), "null"
        };
        Check(Updater.Latest("[" + String.Join(",", releases) + "]") == new Version("0.2.0"));
        Array.Reverse(releases);
        Check(Updater.Latest("[" + String.Join(",", releases) + "]") == new Version("0.2.0"));
        var future = "[" + Release("0.2.9", false) + "," + Release("0.10.0", false) + "," +
                     Release("0.2.10", false) + "," + Release("0.9.9", false) + "]";
        Check(Updater.Latest(future) == new Version("0.10.0"));
        var jump = new Version(Updater.Current.Major + 1, 0, 0);
        Check(Updater.Target(jump.ToString()) == jump);
        var name = Path.GetFileName(args[0]);
        Check(name == Updater.Name(Updater.Current));
        var sig = File.ReadAllBytes(args[0] + ".sig");
        using (var file = File.OpenRead(args[0])) {
            Check(Updater.Verify(file, name, sig));
            file.Position = 1;
            Check(!Updater.Verify(file, name, sig));
            file.Position = 0;
            Check(!Updater.Verify(file, name + ".invalid", sig));
            file.Position = 0;
            sig[0] ^= 1;
            Check(!Updater.Verify(file, name, sig));
        }
        Console.WriteLine("Release selection, installer and negative signature checks passed.");
    }
}
