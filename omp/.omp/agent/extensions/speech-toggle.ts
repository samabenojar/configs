import type { ExtensionAPI } from "@oh-my-pi/pi-coding-agent";
import { lookup } from "@oh-my-pi/pi-coding-agent/config/registry";

export default function speechToggle(pi: ExtensionAPI) {
	pi.registerCommand("speech", {
		description: "Toggle spoken replies for this session: /speech [on|off|status]",
		handler: async (args, ctx) => {
			const setting = lookup("speech.enabled");
			if (!setting) {
				ctx.ui.notify("speech.enabled setting not found", "error");
				return;
			}
			const scope = pi.pi.settings;
			const arg = args.trim().toLowerCase();
			const current = setting.get(scope) === true;
			if (arg === "status") {
				ctx.ui.notify(`Spoken replies are ${current ? "on" : "off"}`, "info");
				return;
			}
			if (arg !== "" && arg !== "on" && arg !== "off") {
				ctx.ui.notify("Usage: /speech [on|off|status]", "warning");
				return;
			}
			const next = arg === "" ? !current : arg === "on";
			setting.override(scope, next);
			ctx.ui.notify(`Spoken replies ${next ? "on" : "off"} (this session only)`, "info");
		},
	});
}
