import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorAddTest_qwerty {
    
    // Simple Calculator class for demonstration
    static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calc = new Calculator();
        int result = calc.add(2, 3);
        assertEquals(5, result, "2 + 3 should equal 5");
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calc = new Calculator();
        int result = calc.add(-2, -3);
        assertEquals(-5, result, "-2 + (-3) should equal -5");
    }
    
    @Test
    public void testAddPositiveAndNegativeNumber() {
        Calculator calc = new Calculator();
        int result = calc.add(5, -3);
        assertEquals(2, result, "5 + (-3) should equal 2");
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calc = new Calculator();
        int result = calc.add(7, 0);
        assertEquals(7, result, "7 + 0 should equal 7");
    }
    
    @Test
    public void testAddZeroAndZero() {
        Calculator calc = new Calculator();
        int result = calc.add(0, 0);
        assertEquals(0, result, "0 + 0 should equal 0");
    }
}