import type { ExtensionAPI } from "@oh-my-pi/pi-coding-agent";
import { mkdirSync } from "node:fs";
import { homedir } from "node:os";

const SCRIPT = `${homedir()}/.agents/skills/learning-tutor/scripts/mining.py`;
const STAMP_DIR = `${homedir()}/projects/learning-log/.mining`;
const STAMP = `${STAMP_DIR}/capture-requested`;

export default function learningCapture(pi: ExtensionAPI) {
	pi.on("session_start", async (_event, ctx) => {
		if (!ctx.hasUI) return;
		try {
			const today = new Date().toLocaleDateString("en-CA");
			const stamp = Bun.file(STAMP);
			if ((await stamp.exists()) && (await stamp.text()).trim() === today) return;
			const r = await pi.exec("python3", [SCRIPT, "probe"], { cwd: ctx.cwd });
			if (r.code !== 0) throw new Error(r.stderr.trim() || "mining probe failed");
			if (JSON.parse(r.stdout).needed !== true) return;
			pi.sendMessage(
				{
					customType: "learning.mine-lessons-due",
					content: "Learning capture pending. Read skill://mine-lessons and follow it across the configured projects now.",
					display: true,
				},
				{ deliverAs: "nextTurn", triggerTurn: true },
			);
			mkdirSync(STAMP_DIR, { recursive: true });
			await Bun.write(STAMP, today);
		} catch (e) {
			ctx.ui.notify(`learning-capture: ${e instanceof Error ? e.message : String(e)}`, "warning");
		}
	});
}
