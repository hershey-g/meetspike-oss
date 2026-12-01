import Foundation

/// What the apps say before a Meetspike server is connected: that the app needs the person's own server, and a
/// prompt they can hand to their AI coding agent (Claude Code, Codex, Grok and the like) to set it up for them.
/// The single source for this text. README.md ("Have your AI set it up") carries the same prompt: keep them in step.
/// No em dashes.
public enum ServerSetupGuide {
    /// The public repository the prompt points the agent at.
    public static let repoURL = "https://github.com/hershey-g/meetspike-oss"

    public static let title = "Meetspike runs on your own server"

    public static let message = "This app shows what's on your Meetspike server, and your data stays there. "
        + "You set that server up once, in your own Cloudflare account. All you need is a Cloudflare account."

    /// Shown next to the copy button.
    public static let aiLine = "Have your AI set it up for you. Copy this prompt into Claude Code, Codex or Grok "
        + "on your computer. It takes about 15 to 20 minutes."

    public static let haveServerLine = "Already have a server? Scan the setup code from its setup page."

    /// The text the copy and share buttons hand over. Written for an agent with a terminal on the person's computer.
    public static let prompt = """
        Set up Meetspike for me. It's an open-source app that runs in my own Cloudflare account and shows how my \
        meetings affect my heart rate and recovery (WHOOP or Oura). The Meetspike iPhone app needs this server to work.

        Repo: \(repoURL)

        1. Clone the repo and read README.md, then follow its "The guided way" section.
        2. Make sure Node.js 20 or newer is installed. Install it if it isn't.
        3. Run: npm install, then npx wrangler login (I'll sign in to Cloudflare in the browser), then npm run setup, \
        then npm run deploy:production. Ask me first whether I wear WHOOP or Oura. For Oura, run \
        npm run setup -- --wearable oura instead.
        4. Tell me the address it deployed to, and open that address with /setup on the end in my browser.
        5. Walk me through the setup page one step at a time: the WHOOP or Oura developer app, the Google Calendar \
        sign-in key, connecting, the first import, and locking the dashboard with Cloudflare Access. When a secret is \
        needed, tell me its exact name and run npx wrangler secret put NAME -c wrangler.production.jsonc so I can paste \
        the value into the terminal myself.
        6. Last, connect my iPhone: follow docs/IPHONE-ONBOARDING.md, set the Worker settings it lists, then tell me \
        to press Show setup code on step 8 and scan it in the Meetspike app (Menu, Phone settings, Scan setup code).

        Rules: never print, log or commit my secrets. Never delete anything in my Cloudflare account. Meetspike needs \
        the Cloudflare Workers Paid plan (about $5 a month): check my plan and ask me before anything that costs money.
        """
}
