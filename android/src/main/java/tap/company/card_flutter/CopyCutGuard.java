package tap.company.card_flutter;

import android.webkit.WebView;

import androidx.annotation.Nullable;

/**
 * Stops the payer from copying or cutting text out of the card form's fields.
 *
 * <p>The fields live in an iframe of the card page, served from the same site, so a script in
 * the page can reach them. The script cancels the {@code copy} and {@code cut} events in every
 * document of the page, which is what the text selection menu's Copy and Cut and the keyboard
 * shortcuts fire. It checks four times a second and covers a document again when the iframe
 * reloads, for example on a theme change. Pasting is left alone. Running it again is harmless.
 */
final class CopyCutGuard {
    private static final String SCRIPT =
            "(function () {"
            + "  if (window.__tapCopyCutGuard) return;"
            + "  window.__tapCopyCutGuard = true;"
            + "  function block(e) { e.preventDefault(); e.stopImmediatePropagation(); }"
            + "  function guard(doc, depth) {"
            + "    if (!doc || depth > 3) return;"
            + "    if (!doc.__tapCopyCutGuard) {"
            + "      doc.__tapCopyCutGuard = true;"
            + "      doc.addEventListener('copy', block, true);"
            + "      doc.addEventListener('cut', block, true);"
            + "    }"
            + "    var frames = doc.getElementsByTagName('iframe');"
            + "    for (var i = 0; i < frames.length; i++) {"
            + "      try { guard(frames[i].contentDocument, depth + 1); } catch (e) { /* another site's frame */ }"
            + "    }"
            + "  }"
            + "  function sync() { guard(document, 0); }"
            + "  sync();"
            + "  setInterval(sync, 250);"
            + "})();";

    private CopyCutGuard() {}

    static void apply(@Nullable WebView webView) {
        if (webView != null) webView.evaluateJavascript(SCRIPT, null);
    }
}
