public class AppTest {
    public static void main(String[] args) {
        if (App.add(2, 3) != 5) {
            System.out.println("❌ Test failed");
            System.exit(1);
        }
        System.out.println("✅ Test passed");
    }
}
