// SPDX-License-Identifier: MPL-2.0
// A loopback-only session test. No remote page, account or real cookie is used.
import {execFile} from "node:child_process";
import {once} from "node:events";
import {createServer} from "node:http";
import path from "node:path";
import {promisify} from "node:util";

const profile = process.env.NYRO_SESSION_TEST_PROFILE;
const build = process.argv[2];
if (!/\\dist\\check-[0-9a-f]{32}\\profile$/i.test(profile) || !/^\d{14}$/.test(build)) {
  throw new Error("Expected an isolated NYRO test profile");
}
const site = createServer((request, response) => {
  const send = (code, body) => {
    response.writeHead(code, {"Content-Type": "text/html", "Cache-Control": "no-store"});
    response.end(body);
  };
  if (request.headers.host !== "127.0.0.1:" + site.address().port || request.method !== "GET") {
    return send(400, "");
  }
  if (request.url === "/capture" && process.env.NYRO_TEST_FAKE_CAMERA === profile) {
    return send(200, `<!doctype html><title>starting</title><video muted playsinline></video>
      <script type="module">
        let stream;
        const stop = () => stream?.getTracks().forEach(track => track.stop());
        try {
          const video = document.querySelector("video");
          const devices = navigator.mediaDevices;
          // Gecko hides device IDs with the nonstandard fake flag.
          stream = await devices.getUserMedia({video: true, audio: true});
          document.title = "listing";
          const listed = await devices.enumerateDevices();
          const camera = listed.find(device => device.kind === "videoinput" && device.deviceId);
          if (!camera || stream.getAudioTracks().length !== 1) throw Error("missing devices");
          stop();
          document.title = "selecting";
          stream = await devices.getUserMedia({
            video: {deviceId: {exact: camera.deviceId}, width: {ideal: 640}}
          });
          video.srcObject = stream;
          document.title = "playback";
          await video.play();
          document.title = "frame";
          await new Promise(resolve => video.requestVideoFrameCallback(resolve));
          document.title = video.videoWidth > 0 && stream.active ? "capture-ok" : "no-frame";
        } catch (e) {
          document.title = "capture-error-" + e.name;
        } finally { stop(); }
      </script>`);
  }
  if (request.url === "/watch?v=1") {
    response.setHeader("Set-Cookie", "nyro-test=local; HttpOnly; SameSite=Lax; Path=/");
    return send(200, '<!doctype html><title>starting</title><script type="module">' +
      'history.pushState(null, "", "/watch?v=2");' +
      'const result = await fetch("/player");' +
      'if (result.ok) location.reload(); else document.title = "lost";</script>');
  }
  if (!request.headers.cookie?.split("; ").includes("nyro-test=local")) {
    return send(401, "<title>lost</title>");
  }
  if (request.url === "/player") return send(200, "ok");
  if (request.url === "/watch?v=2") return send(200, "<title>retained</title>");
  send(404, "");
});
site.listen(0, "127.0.0.1");
await once(site, "listening");
try {
  const exe = process.argv[3];
  if (![path.join(process.env.ProgramFiles, "Zen Browser", "zen.exe"),
        path.resolve(profile, "../../NYRO/engine/NYRO.exe")].includes(exe)) {
    throw new Error("Unexpected session engine");
  }
  const app = path.join(path.dirname(profile), "browser-" + build, "application.ini");
  await promisify(execFile)(exe, ["-app", app, "-headless", "-no-remote", "-profile", profile], {
    windowsHide: true, timeout: 45000,
    env: {...process.env, NYRO_SESSION_TEST_PORT: String(site.address().port), MOZ_CRASHREPORTER_DISABLE: "1"},
  });
} finally {
  site.close();
  site.closeAllConnections();
}
