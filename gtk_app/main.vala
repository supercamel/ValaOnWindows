using Gtk;

public class DemoApp : Gtk.Application {
    public DemoApp () {
        Object (application_id: "org.example.ValaGtk4Demo");
    }

    protected override void activate () {
        var window = new Gtk.ApplicationWindow (this);
        window.title = "Vala GTK 4";
        window.default_width = 480;
        window.default_height = 320;

        var button = new Gtk.Button.with_label ("Click me");
        button.clicked.connect (() => {
            button.label = "Hello from Vala";
        });

        window.set_child (button);
        window.present ();
    }
}

public static int main (string[] args) {
    var app = new DemoApp ();
    return app.run (args);
}
