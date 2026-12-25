# polyglota correct horse

Start the app and open it from the sidebar. Passphrases are made in your browser. They are never sent to Home Assistant, logged or stored.

## Options

Both are optional.

- **random.org API key**: a free key from <https://api.random.org>. It is shared by everyone who opens the app and is never sent to the browser. Without it, the page asks for a key when you turn on random.org.
- **Password manager address**: the default address of the "Open password manager" button, for example your Vaultwarden. It must start with `http://` or `https://`.

## Good to know

- Settings and imported word lists are kept in each browser, not in Home Assistant.
- If the Home Assistant mobile app does not download the `.txt` file, use **Copy all**.

## Paranoid mode

Extra precautions for the passphrases that matter most, such as the one that opens your password manager:

- Your browser runs the page that Home Assistant sends it. Anyone who controls Home Assistant or the machine it runs on could change that page.
- Every Home Assistant user can open the app and use the random.org key set in the options. They can't see your passphrases.
- Open Home Assistant over HTTPS or a VPN. Over plain HTTP, someone on the network could change the page.
- Use a desktop browser profile without extensions.
- Use at least seven words from a large list.
- Type the passphrase instead of copying it, because clipboard history and sync can keep a copy. Don't download the `.txt` file, which is not encrypted.

The [full guide](https://toledoem.github.io/polyglota-correct-horse/paranoid/) covers the connection, the signature checks and what to do with the passphrase afterwards.
