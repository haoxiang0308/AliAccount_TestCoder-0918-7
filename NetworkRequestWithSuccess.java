import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Random;

public class NetworkRequestWithSuccess {
    
    public static String generateRandomFileName() {
        String chars = "abcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder name = new StringBuilder();
        Random random = new Random();
        for (int i = 0; i < 10; i++) {
            name.append(chars.charAt(random.nextInt(chars.length())));
        }
        return name.toString() + ".kt";
    }
    
    public static String makeNetworkRequest() {
        try {
            URL url = new URL("https://httpbin.org/json");  // 使用这个API获取JSON响应
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(5000);
            connection.setReadTimeout(5000);
            
            int responseCode = connection.getResponseCode();
            System.out.println("Response Code: " + responseCode);
            
            StringBuilder response = new StringBuilder();
            BufferedReader reader = new BufferedReader(new InputStreamReader(connection.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                response.append(line).append("\n");
            }
            reader.close();
            
            connection.disconnect();
            return response.toString();
        } catch (Exception e) {
            return "Error: " + e.getMessage();
        }
    }
    
    public static void saveToFile(String content, String fileName) {
        try {
            java.nio.file.Files.write(java.nio.file.Paths.get("/workspace/" + fileName), content.getBytes());
            System.out.println("Content saved to: /workspace/" + fileName);
        } catch (Exception e) {
            System.out.println("Error saving file: " + e.getMessage());
        }
    }
    
    public static void main(String[] args) {
        System.out.println("Making network request...");
        
        // 模拟异步/协程行为，使用线程
        new Thread(() -> {
            // 发起网络请求
            String response = makeNetworkRequest();
            
            // 生成随机文件名
            String randomFileName = generateRandomFileName();
            System.out.println("Generated random file name: " + randomFileName);
            
            // 保存响应到随机命名的.kt文件
            saveToFile(response, randomFileName);
            
            System.out.println("Network request completed and saved to " + randomFileName);
        }).start();
        
        // 等待一段时间让请求完成
        try {
            Thread.sleep(5000); // 等待5秒
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}