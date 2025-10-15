import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAddMethod {

    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals(8, result, "5 + 3 should equal 8");
    }

    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0), "5 + 0 should equal 5");
        assertEquals(5, calculator.add(0, 5), "0 + 5 should equal 5");
    }

    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-8, calculator.add(-5, -3), "-5 + (-3) should equal -8");
        assertEquals(-2, calculator.add(-5, 3), "-5 + 3 should equal -2");
        assertEquals(2, calculator.add(5, -3), "5 + (-3) should equal 2");
    }

    @Test
    public void testAddLargeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(2000000000, calculator.add(1000000000, 1000000000), 
                     "1000000000 + 1000000000 should equal 2000000000");
    }
}