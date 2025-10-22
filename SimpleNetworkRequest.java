import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.time.Duration;
import java.util.UUID;

public class SimpleNetworkRequest {
    public static void main(String[] args) {
        try {
            // 创建HttpClient
            HttpClient client = HttpClient.newBuilder()
                    .connectTimeout(Duration.ofSeconds(10))
                    .build();

            // 创建HTTP请求 (使用一个公开的API进行演示)
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://jsonplaceholder.typicode.com/todos/1"))
                    .timeout(Duration.ofSeconds(10))
                    .header("Accept", "application/json")
                    .GET()
                    .build();

            // 发送请求并获取响应
            HttpResponse<String> response = client.send(request, 
                    HttpResponse.BodyHandlers.ofString());

            // 生成随机文件名
            String randomFileName = "Response_" + System.currentTimeMillis() + "_" + 
                    UUID.randomUUID().toString().substring(0, 8) + ".kt";
            
            // 创建Kotlin文件内容
            String fileContent = "// 网络请求响应数据\n" +
                                "val responseData = \"\"\"" + response.body() + "\"\"\"\n" +
                                "println(\"响应数据: $responseData\")";
            
            // 写入文件
            File file = new File(randomFileName);
            Files.write(file.toPath(), fileContent.getBytes());
            
            System.out.println("网络请求完成，响应已保存到文件: " + randomFileName);
            System.out.println("状态码: " + response.statusCode());
            System.out.println("响应内容:\n" + response.body());
            
        } catch (IOException | InterruptedException e) {
            System.err.println("发生错误: " + e.getMessage());
            e.printStackTrace();
        }
    }
}