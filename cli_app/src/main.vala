public class Main {
    public static int main (string[] args) {
        try {
            stdout.printf (Utils.exec("uname --all"));
            const string[] urls = {
                "https://ipinfo.io/json"
            };
            stderr.printf (Utils.parallel(urls));
            return 0;
        } catch (GLib.Error e) {
            stderr.printf ("Request Failed: %s", e.message);
            return 1;
        };
    }
}
