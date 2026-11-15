module io.github.chris1005 {
    requires javafx.controls;
    requires javafx.fxml;

    opens io.github.chris1005 to javafx.fxml;
    exports io.github.chris1005;
}
