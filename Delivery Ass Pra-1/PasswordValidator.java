import java.util.*;

public class PasswordValidator {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter password: ");
        String password = sc.nextLine();

        boolean hasUpper = false, hasLower = false, hasDigit = false, hasSpecial = false;

        for (char ch : password.toCharArray()) {
            if (Character.isUpperCase(ch)) hasUpper = true;
            else if (Character.isLowerCase(ch)) hasLower = true;
            else if (Character.isDigit(ch)) hasDigit = true;
            else if ("!@#$%^&*()".contains(Character.toString(ch))) hasSpecial = true;
        }

        if (password.length() >= 8 && hasUpper && hasLower && hasDigit && hasSpecial)
            System.out.println("Strong password ✅");
        else
            System.out.println("Weak password ❌");

        sc.close();
    }
}
