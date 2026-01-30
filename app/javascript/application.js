// Debugging - capture logs to window
window.APP_LOGS = [];
const pushLog = (msg) => {
    console.log(msg);
    window.APP_LOGS.push(msg);
    // Also append to visual element if possible
    const debugEl = document.getElementById('debug-log');
    if (debugEl) debugEl.innerHTML += `<div>${msg}</div>`;
}

pushLog("🚀 Application.js initializing...");

import "@hotwired/turbo-rails"
import "controllers"
import { Consumer } from "@rails/actioncable"

document.addEventListener("turbo:load", () => {
    pushLog("✅ Turbo Loaded (turbo:load event)");
    pushLog(`ActionCable Consumer type: ${typeof Consumer}`);

    // Check if subscription tag exists
    const streamTag = document.querySelector('turbo-cable-stream-source');
    if (streamTag) {
        pushLog(`📡 Found stream tag: channel="${streamTag.getAttribute('channel')}"`);
    } else {
        pushLog("⚠️ NO stream tag found!");
    }
})

document.addEventListener("turbo:before-stream-render", (event) => {
    pushLog("⚡ Stream Received!");
})
