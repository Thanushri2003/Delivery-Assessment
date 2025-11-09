import java.util.*;

public class FindMissNum
{
    public static void main(String args[])
    {
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int arr[]=new int[n-1];

        System.out.println("Enter the array elements with one number missing:");
        for(int i=0;i<n-1;i++)
        {
            arr[i]=sc.nextInt();

        }

        int sum=n*(n-1)/2;//tottal sum
        int arrsum=0;

        for(int i=0;i<n-1;i++)
        {
            arrsum+=arr[i];

        }

        int miss=sum-arrsum;
        System.out.println("missing:"+miss);
        
    }
}