import java.util.*;

public class SpiralMatrix {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter n: ");
        int n = sc.nextInt();
        int[][] matrix = new int[n][n];

        int num = 1, top = 0, bottom = n - 1, left = 0, right = n - 1;

        while (top <= bottom && left <= right) {
            for (int i = left; i <= right; i++) matrix[top][i] = num++;
            top++;
            for (int i = top; i <= bottom; i++) matrix[i][right] = num++;
            right--;
            if (top <= bottom)
                for (int i = right; i >= left; i--) matrix[bottom][i] = num++;
            bottom--;
            if (left <= right)
                for (int i = bottom; i >= top; i--) matrix[i][left] = num++;
            left++;
        }

        System.out.println("Spiral Matrix:");
        for (int[] row : matrix) {
            for (int val : row) System.out.print(val + "\t");
            System.out.println();
        }
        sc.close();
    }
}
