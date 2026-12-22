const root = Services.dirsvc.get("ProfD", Ci.nsIFile);
const entries = ["Default (release)", "Default Profile", "Zen-Import"].map((name, i) => {
  const rootDir = root.clone(), localDir = root.clone();
  if (i !== 2) rootDir.append("Synthetic-local-example-long-directory-" + i);
  localDir.append("Local-" + i);
  return { name, rootDir, localDir, lock: () => ({ unlock() {} }) };
});
return { defaultProfile: entries[2], currentProfile: entries[2], profiles: entries, asyncFlush: async () => {} };
