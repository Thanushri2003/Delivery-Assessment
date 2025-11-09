import java.util.*;

public class SudokuRowCheck {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int[] row = new int[9];
        System.out.println("Enter 9 digits (1-9):");
        for (int i = 0; i < 9; i++) row[i] = sc.nextInt();

        boolean[] seen = new boolean[10];
        boolean valid = true;

        for (int num : row) {
            if (num < 1 || num > 9 || seen[num]) {
                valid = false;
                break;
            }
            seen[num] = true;
        }

        if (valid)
            System.out.println("Valid Sudoku row!");
        else
            System.out.println("Invalid Sudoku row!");

        sc.close();
    }
}
