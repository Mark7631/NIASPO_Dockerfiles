import java.io.FileWriter;
import java.io.IOException;
import java.time.LocalDateTime;

public class App {
    public static void main(String[] args) throws IOException {
        String html = """
            <h1> Hello, world!</h1>
            """.formatted(LocalDateTime.now());

        try (FileWriter writer = new FileWriter("index.html")) {
            writer.write(html);
        }
        System.out.println("Завершение работы");
    }
}
