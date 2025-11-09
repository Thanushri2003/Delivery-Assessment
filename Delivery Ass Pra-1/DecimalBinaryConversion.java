import java.util.*;

public class DecimalBinaryConversion {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter 1 for Decimal→Binary or 2 for Binary→Decimal: ");
        int choice = sc.nextInt();

        if (choice == 1) {
            System.out.print("Enter decimal number: ");
            int decimal = sc.nextInt();
            String binary = "";
            int temp = decimal;

            while (temp > 0) {
                binary = (temp % 2) + binary;
                temp /= 2;
            }
            System.out.println("Binary: " + binary);
        } 
        else if (choice == 2) {
            System.out.print("Enter binary number: ");
            String binary = sc.next();
            int decimal = 0;
            int power = 0;

            for (int i = binary.length() - 1; i >= 0; i--) {
                if (binary.charAt(i) == '1') {
                    decimal += Math.pow(2, power);
                }
                power++;
            }
            System.out.println("Decimal: " + decimal);
        } 
        else {
            System.out.println("Invalid choice!");
        }
        sc.close();
    }
}
