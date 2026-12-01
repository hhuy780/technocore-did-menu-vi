# Technocore DID Gameplay — Windows Menu Launcher (Vietnamese)

A single-file interactive Windows `.bat` menu wrapper for [Technocore DID Gameplay](https://technocore.chat) (`technocore_agent.py`), covering the exact workflow documented in the official README.

## Included Functions
1. **Install dependencies:** `pip install -r requirements.txt`
2. **Create DID identity (`init`):** One-time Ed25519 DID creation (`~/.technocore/identity.pem`)
3. **Inspect DID & Faucet status:** `did` and `faucet`
4. **Check FLOP balances:** `balance` on Testnet and Devnet
5. **Claim Faucets:** Testnet (10 FLOP signed claim) & Devnet (25 FLOP)
6. **Check-in & Read Rooms:** `say` and `read` for `lobby` and `hx-did-gameplay`
7. **Contribution Proof v2:** `proof` and `verify-proof` for `proof.json`

## Usage
1. Copy `Technocore_Menu.bat` into the same folder as `technocore_agent.py` and `requirements.txt`.
2. Double-click `Technocore_Menu.bat` and choose an option (`0–11`).

## Security Notes
- Never commit `identity.pem` or any passphrase file.
- Messages sent to `lobby` and `hx-did-gameplay` are public and permanent.

## License
MIT
