// SPDX-License-Identifier: MPL-2.0
export class NYROTabMemoryChild extends JSProcessActorChild {
  receiveMessage({ name }) {
    if (name !== "NYROTabMemory:Read") return null;
    return new Promise(resolve => {
      ChromeUtils.idleDispatch(() => {
        try {
          const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
          resolve(manager.residentUnique);
        } catch {
          resolve(null);
        }
      }, { timeout: 200 });
    });
  }
}
