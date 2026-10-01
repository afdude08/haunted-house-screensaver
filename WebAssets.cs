using System.Reflection;
using Microsoft.Web.WebView2.Core;

namespace HauntedHouse;

/// <summary>
/// Serves the embedded HTML/JS scene to WebView2 from a virtual https origin, so the
/// screensaver needs no loose files next to the .scr.
/// </summary>
internal static class WebAssets
{
    public const string Origin = "https://haunted.local/";

    private static readonly Dictionary<string, string> Names = BuildIndex();

    private static Dictionary<string, string> BuildIndex()
    {
        // Resource names look like "web/js\util.js" (MSBuild keeps the OS separator); normalise them.
        var map = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        foreach (var n in Assembly.GetExecutingAssembly().GetManifestResourceNames())
            if (n.StartsWith("web/", StringComparison.OrdinalIgnoreCase))
                map[n.Substring(4).Replace('\\', '/')] = n;
        return map;
    }

    public static void OnRequest(CoreWebView2 wv, CoreWebView2WebResourceRequestedEventArgs e)
    {
        var path = new Uri(e.Request.Uri).AbsolutePath.TrimStart('/');
        if (path.Length == 0) path = "index.html";

        Stream? s = null;
        if (Names.TryGetValue(path, out var resName))
            s = Assembly.GetExecutingAssembly().GetManifestResourceStream(resName);

        if (s == null)
        {
            e.Response = wv.Environment.CreateWebResourceResponse(null, 404, "Not Found", "");
            return;
        }
        var mime = Path.GetExtension(path).ToLowerInvariant() switch
        {
            ".html" => "text/html; charset=utf-8",
            ".js" => "text/javascript; charset=utf-8",
            ".css" => "text/css; charset=utf-8",
            ".json" => "application/json",
            ".png" => "image/png",
            ".webp" => "image/webp",
            ".wav" => "audio/wav",
            _ => "application/octet-stream",
        };
        e.Response = wv.Environment.CreateWebResourceResponse(s, 200, "OK", $"Content-Type: {mime}\r\nCache-Control: no-store");
    }
}
