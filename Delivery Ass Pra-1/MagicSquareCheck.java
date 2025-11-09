import java.util.*;

public class MagicSquareCheck {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter size n of matrix: ");
        int n = sc.nextInt();
        int[][] mat = new int[n][n];

        System.out.println("Enter matrix elements:");
        for (int i = 0; i < n; i++)
            for (int j = 0; j < n; j++)
                mat[i][j] = sc.nextInt();

        int sum = 0;
        for (int j = 0; j < n; j++) sum += mat[0][j];

        boolean isMagic = true;

        // Check rows
        for (int i = 1; i < n && isMagic; i++) {
            int rowSum = 0;
            for (int j = 0; j < n; j++) rowSum += mat[i][j];
            if (rowSum != sum) isMagic = false;
        }

        // Check columns
        for (int j = 0; j < n && isMagic; j++) {
            int colSum = 0;
            for (int i = 0; i < n; i++) colSum += mat[i][j];
            if (colSum != sum) isMagic = false;
        }

        // Check diagonals
        int diag1 = 0, diag2 = 0;
        for (int i = 0; i < n; i++) {
            diag1 += mat[i][i];
            diag2 += mat[i][n - 1 - i];
        }
        if (diag1 != sum || diag2 != sum) isMagic = false;

        if (isMagic)
            System.out.println("It is a Magic Square! 🎯");
        else
            System.out.println("Not a Magic Square. ❌");

        sc.close();
    }
}
