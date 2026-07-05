namespace Utils {
    async string fetch_async(string Url) throws GLib.Error {
        var message = new Soup.Message ("GET", Url);
        GLib.Bytes bytes = yield (new Soup.Session()).send_and_read_async (message, Priority.DEFAULT, null);
        switch (message.status_code) {
            case Soup.Status.OK: return (string) bytes.get_data ();
            default: GLib.error(message.reason_phrase);
        }
    }
}
