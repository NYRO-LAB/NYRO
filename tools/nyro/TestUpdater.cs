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
               ",\"prerelease\":true,\"assets\":[{\"name\":\"" + name + "\"},{\"name\":\"" + name + ".sig\"}]}";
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
