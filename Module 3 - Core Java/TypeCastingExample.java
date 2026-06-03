public class TypeCastingExample {
    public static void main(String[] args) {

        
        double decimalNumber = 45.89;
        int intValue = (int) decimalNumber;

        
        int number = 25;
        double doubleValue = (double) number;

        System.out.println("Original Double Value: " + decimalNumber);
        System.out.println("After Casting to Int: " + intValue);

        System.out.println("Original Int Value: " + number);
        System.out.println("After Casting to Double: " + doubleValue);
    }
}