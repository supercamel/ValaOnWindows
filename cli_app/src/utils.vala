namespace Utils {
    string fetch_block(string Url) throws GLib.Error {
        var message = new Soup.Message("GET", Url);
        GLib.Bytes bytes = (new Soup.Session()).send_and_read(message, null);
        switch (message.status_code) {
            case Soup.Status.OK: return (string) bytes.get_data();
            default: GLib.error( "%u\t%s\n", message.status_code, message.reason_phrase);
        }
    }
    string exec(string cmd) throws GLib.Error {
        string stdout;
        string stderr;
        int status;
        Process.spawn_command_line_sync (cmd, out stdout, out stderr, out status);
        switch (status) {
            case 0: return stdout;
            default: GLib.error(stderr);
        }
    }
    string parallel(string[] items) {
        Thread[] threads = {};
        string result = "";
        foreach (string each in items) {
            threads += new Thread<string>(each, () => {
                try {
                    return fetch_block(each);
                } catch (GLib.Error e) {
                    return @"Request Failed: $(e.message)";
                };
            });
        }
        foreach (Thread<string> each in threads) {
            result += @"$(each.join())\n";
        }
        return result;
    }
}
