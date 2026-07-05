namespace Views {
    interface Component<G>: GLib.Object {
        public abstract Gtk.Widget mount(G model);
    }
    class Converter: Component<Models.Converter>, GLib.Object {
        Gtk.Entry cel;
        Gtk.Entry far;
        public Gtk.Widget mount(Models.Converter model){
            model.notify.connect ((sender, property) => {
                if (this.cel.has_visible_focus() != true) {
                    this.cel.set_text(model.cel.to_string());
                }
                if (this.far.has_visible_focus() != true) {
                    this.far.set_text(model.far.to_string());
                }
            });
            this.cel = new Gtk.Entry() {
                placeholder_text = "°C",
                tooltip_text = "Celsius",
            };
            this.cel.changed.connect(() => {
                if (this.cel.has_visible_focus()) {
                    model.cel = double.parse(this.cel.get_text());
                }
            });
            this.far = new Gtk.Entry() {
                placeholder_text = "°F",
                tooltip_text = "Celsius",
            };
            this.far.changed.connect(() => {
                if (this.far.has_visible_focus()) {
                    model.far = double.parse(this.far.get_text());
                }
            });
            var hbox = new Gtk.Box(Gtk.Orientation.HORIZONTAL, 10);
            hbox.append(this.cel);
            hbox.append(this.far);
            return hbox;
        }
    }
    class Curl: Component<Models.Curl>, GLib.Object {
        Gtk.TextBuffer buffer;
        public Gtk.Widget mount(Models.Curl model){
            model.notify.connect ((sender, property) => {
                this.buffer.set_text(model.res);
            });
            const string[] items = {
                "https://jsonplaceholder.typicode.com/users",
                "https://jsonplaceholder.typicode.com/posts",
                "https://jsonplaceholder.typicode.com/albums",
                "https://jsonplaceholder.typicode.com/todos",
                "https://jsonplaceholder.typicode.com/comments",
                "https://jsonplaceholder.typicode.com/posts",
            };
            var list_store = new Gtk.ListStore (1, typeof (string));
            Gtk.TreeIter iter;
            foreach (string each in items) {
                list_store.append (out iter);
                list_store.set (iter, 0, each);
            }
            var entry = new Gtk.Entry() {
                placeholder_text = "URL",
                tooltip_text = "URI",
                text = "https://jsonplaceholder.typicode.com/users",
            };
            entry.changed.connect(() => {
                if (entry.has_visible_focus()) {
                    model.url = entry.get_text();
                }
            });
            entry.changed();
            entry.set_completion (new Gtk.EntryCompletion () {
                model = list_store,
                text_column = 0
            });
            var method = new Gtk.ComboBoxText();
            method.append_text("GET");
            method.append_text("POST");
            method.set_active(0);
            var button = new Gtk.Button.with_mnemonic("Fetch") {
                tooltip_text = "Fetching",
            };
            button.clicked.connect(() => {
                Utils.fetch_async.begin(entry.buffer.text, (obj, res) => {
                    try {
                        model.res = Utils.fetch_async.end(res);
                    } catch (GLib.Error e) {
                        model.res = @"Request Failed: $(e.message)";
                    };
                });
            });
            var hbox = new Gtk.Box(Gtk.Orientation.HORIZONTAL, 10);
            hbox.append(method);
            hbox.append(entry);
            hbox.append(button);
            this.buffer = new Gtk.TextBuffer(null);
            var wgt = new Gtk.Notebook();
            wgt.append_page(new Gtk.ScrolledWindow() {
                child = new Gtk.TextView.with_buffer(this.buffer) {
                    editable = false,
                    monospace = true,
                }
            }, new Gtk.Label.with_mnemonic("Request"));
            var vbox = new Gtk.Box(Gtk.Orientation.VERTICAL, 10);
            vbox.append(hbox);
            vbox.append(wgt);
            return vbox;
        }
    }
}
