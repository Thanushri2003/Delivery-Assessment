import java.util.*;

public class RemoveDup{
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter the size of the array: ");
        int n = sc.nextInt();

        int[] arr = new int[n];
        System.out.println("Enter " + n + " elements:");
        for (int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
        }

        int[] temp = new int[n]; // temporary array to store unique elements
        int newLength = 0;

        for (int i = 0; i < n; i++) {
            boolean duplicate = false;
            for (int j = 0; j < newLength; j++) {
                if (arr[i] == temp[j]) {
                    duplicate = true;
                    break;
                }
            }
            if (!duplicate) {
                temp[newLength] = arr[i];
                newLength++;
            }
        }

        System.out.println("Array after removing duplicates:");
        for (int i = 0; i < newLength; i++) {
            System.out.print(temp[i] + " ");
        }

        sc.close();
    }
}
