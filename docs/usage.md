# Anubis AI usage guide

[English](usage.md) · [Español](usage.es.md) · [Back to README](../README.md)

## 1. Create your account

Go to [anubisai.co](https://anubisai.co) → **Create account** with an email and a strong password. Then top up your balance from your account panel. Requests you cannot pay for are stopped before they run, so you never get a surprise bill.

## 2. Install Anubis AI

Follow the [install section](../README.md#install). Windows and Linux are supported.

## 3. Connect your account

1. Open Anubis AI and go to **Settings → Providers**.
2. Under **Anubis AI**, choose **Connect**.
3. Pick a sign-in method:

   | Method | When to use it |
   |---|---|
   | **Email and password** | The easy way. Type them by hand; nothing to copy. The app exchanges them for an API key tied to this device. |
   | **API key** | If you already created an `sk-anubis-…` key in your account. |

Your password is used once and never stored. If you sign in again on the same device, the previous device key is replaced.

## 4. Choose a model

Open the model selector in the prompt box. The list comes live from the service, with context size and prices. **Anubis DeepSeek** is selected by default and is the recommended choice for coding.

## 5. Work on a project

1. Open a project folder from the home screen.
2. Describe the task in the prompt box. Anubis AI reads files, edits them and runs commands in your project.
3. Review the changes it proposes and keep the ones you like.

You can run several sessions per project, and use **Workspaces** to work on separate git worktrees at the same time.

## 6. Extend it

In **Settings → Extensions** you can add MCP servers, skills and plugins.

## 7. Keep an eye on your balance

Each response shows its token usage and cost. Your current balance is always in your account panel at [anubisai.co](https://anubisai.co).

## Troubleshooting

| Problem | What to do |
|---|---|
| *Wrong email or password* | Use the credentials of your Anubis AI account. After several failures the sign-in is blocked for a few minutes. |
| *402 / insufficient balance* | Top up your balance in your account panel. |
| *Model not listed* | Check your connection; the list refreshes every few minutes. Reconnect in Settings → Providers. |
| *Windows protected your PC* | The installer is not code-signed yet. **More info → Run anyway**, after checking the [checksum](../README.md#verify-your-download). |
| *Start fresh* | Disconnect the provider in Settings → Providers, or delete the data folder (see [Uninstall](../README.md#uninstall)). |

Need help? Write to the support bot [@AnubisAiapp](https://t.me/AnubisAiapp) on Telegram.