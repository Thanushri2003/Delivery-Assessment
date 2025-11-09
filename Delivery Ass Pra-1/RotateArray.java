import java.util.*; 
public class RotateArray {
    public static void main(String args[])
    {
       Scanner sc = new Scanner(System.in);
        System.out.print("Enter the size of the array: ");
        int n = sc.nextInt();

        int[] arr = new int[n];
        System.out.println("Enter " + n + " elements:");
        for (int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
        }

        System.out.print("Enter number of positions to rotate (k): ");
        int k = sc.nextInt();
        
        k=k%n;

        int[] rotated=new int[n];
        int index=0;

        for(int i=n-k;i<n;i++)
        {
            rotated[index++]=arr[i];
        }
        for(int i =0;i<n-k;i++)
        {
            rotated[index++]=arr[i];
        }

        System.out.println("After rotation");
        for (int i = 0; i < n; i++) {
            System.out.print(rotated[i] + " ");
        }

    sc.close();
    }
}
