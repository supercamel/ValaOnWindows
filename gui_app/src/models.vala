namespace Models {
    class Converter: GLib.Object {
        double _cel = 0;
        double _far = 0;
        public double cel {
            get { return this._cel; }
            set { this._far = (value * 9.0 / 5.0) + 32.0; }
        }
        public double far {
            get { return this._far; }
            set { this._cel = (value - 32.0) * 5.0 / 9.0; }
        }
    }
    class Curl: GLib.Object {
        public string url {get; set;}
        public string res {get; set;}
    }
}
