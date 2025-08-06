import java.nio.file.Files;
import java.nio.file.Paths;
import org.json.JSONObject;

public class JsonResponseValidator {
    public static void main(String[] args) throws Exception {
        if (args.length < 3) {
            throw new IllegalArgumentException("Uso: JsonResponseValidator <jsonFile> <nameEsperado> <jobEsperado>");
        }
        String responseBody = new String(Files.readAllBytes(Paths.get(args[0])));
        String expectedName = args[1];
        String expectedJob = args[2];

        JSONObject json = new JSONObject(responseBody);

        if (!expectedName.equals(json.getString("name"))) {
            throw new AssertionError("Nome incorreto! Esperado: " + expectedName + ", Recebido: " + json.getString("name"));
        }
        if (!expectedJob.equals(json.getString("job"))) {
            throw new AssertionError("Job incorreto! Esperado: " + expectedJob + ", Recebido: " + json.getString("job"));
        }

        System.out.println("Campos 'name' e 'job' validados!");
    }
}