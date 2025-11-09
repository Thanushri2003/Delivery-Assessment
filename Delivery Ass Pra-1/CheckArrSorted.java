import java.util.*;

public class CheckArrSorted
{
    public static void main(String args[])
    {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter size of array: ");
        int n = sc.nextInt();

        int[] arr = new int[n];
        System.out.println("Enter " + n + " elements:");
        for (int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
        }

        boolean asc = true;
        boolean desc = true;

        for (int i = 0; i < n - 1; i++) {
            if (arr[i] < arr[i + 1]) desc = false;   // not descending
            if (arr[i] > arr[i + 1]) asc = false;    // not ascending
        }

        if (asc)
            System.out.println("Array is sorted in ascending order.");
        else if (desc)
            System.out.println("Array is sorted in descending order.");
        else
            System.out.println("Array is not sorted.");

        sc.close();
    }
}