import type { ExtensionAPI, ExtensionContext } from "@oh-my-pi/pi-coding-agent";
import { homedir } from "node:os";

const SCRIPT = `${homedir()}/.local/share/upstream-digest/upstream_digest.py`;
const POLL_MS = 15_000;

function show(pi: ExtensionAPI, ctx: ExtensionContext, text: string) {
	ctx.ui.notify(text.split("\n")[0], "info");
	pi.sendMessage({ customType: "upstream-digest", content: text, display: true });
}

export default function upstreamDigest(pi: ExtensionAPI) {
	pi.on("session_start", async (_event, ctx) => {
		if (!ctx.hasUI) return;
		try {
			const r = await pi.exec("python3", [SCRIPT, "session-start", "--host", "omp"], { cwd: ctx.cwd });
			const text = r.stdout.trim();
			if (r.code === 0 && text !== "") show(pi, ctx, text);
		} catch (e) {
			ctx.ui.notify(`upstream-digest: ${e instanceof Error ? e.message : String(e)}`, "warning");
		}

		// A background refresh spawned at session start finishes later: poll until it posts or ends.
		let held = "";
		let busy = false;
		const timer = ctx.setInterval(async () => {
			if (busy) return;
			busy = true;
			try {
				if (held === "") {
					const r = await pi.exec("python3", [SCRIPT, "pending"], { cwd: ctx.cwd });
					const text = r.stdout.trim();
					if (r.code !== 0 || text === "") return void ctx.clearTimer(timer);
					if (text === "waiting") return;
					held = text;
				}
				if (!ctx.isIdle()) return;
				ctx.clearTimer(timer);
				show(pi, ctx, held);
			} finally {
				busy = false;
			}
		}, POLL_MS);
	});
}
