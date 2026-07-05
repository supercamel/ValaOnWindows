public class HelloWorldApp : Gtk.Application {
    public HelloWorldApp() {
        Object(application_id: "com.example.HelloWorldApp",
            flags: ApplicationFlags.DEFAULT_FLAGS);
    }

    protected override void activate() {
        var stack = new Gtk.Stack();
        stack.add_titled((new Views.Converter()).mount(new Models.Converter()), "Conv", "Converter");
        stack.add_titled((new Views.Curl()).mount(new Models.Curl()), "Curl", "Soup");
        var box = new Gtk.Box(Gtk.Orientation.HORIZONTAL, 10);
        box.append(new Gtk.StackSidebar() {
            stack = stack,
        });
        box.append(stack);
        new Gtk.ApplicationWindow (this) {
            title = "Hello, world!",
            width_request = 640,
            height_request = 400,
            child = box
        }.present();
    }

    public static int main(string[] args) {
        return new HelloWorldApp().run(args);
    }
}
