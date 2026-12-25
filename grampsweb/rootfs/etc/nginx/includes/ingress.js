// Loaded by the ingress pages only (see servers/ingress.conf). Gramps Web builds
// its page addresses from "/": this keeps them below the ingress entry.
(() => {
    const entry = new URL(document.baseURI).pathname.replace(/\/$/, "");
    const add = (url) =>
        typeof url === "string" && /^\/(?!\/)/.test(url) && !url.startsWith(`${entry}/`) ? entry + url : url;

    // Used by the router instead of decodeURIComponent
    window.ingressPath = (path) => decodeURIComponent(path.startsWith(`${entry}/`) ? path.slice(entry.length) : path);

    for (const name of ["pushState", "replaceState"]) {
        const original = history[name];
        history[name] = function (state, title, url) {
            return original.call(this, state, title, add(url));
        };
    }

    // Links, also when opened in a new tab
    for (const type of ["click", "auxclick", "contextmenu"]) {
        window.addEventListener(type, (event) => {
            const link = event.composedPath().find((node) => node.tagName === "A");
            const href = link?.getAttribute("href");
            if (href && add(href) !== href) link.setAttribute("href", add(href));
        }, true);
    }
})();
