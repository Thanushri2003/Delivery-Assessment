import java.util.*;

public class SecLargEle
{
    public static void main(String args[])
    {
       Scanner sc=new Scanner(System.in);
       System.out.print("enter the n for the array:");
       int n=sc.nextInt();
       
       System.out.println("enter the elements:");
       int arr[]=new int[n];

       for(int i=0;i<n;i++)
       {
        arr[i]=sc.nextInt();
       }
int f=Integer.MIN_VALUE;
int s=Integer.MIN_VALUE;
       for(int i=0;i<n;i++)
       {
        if(arr[i]>f)
        {
            s=f;
            f=arr[i];
        }
        else if(arr[i]>s && arr[i]!=f)
        {
            s=arr[i];
        }
       }

       if(s==Integer.MIN_VALUE)
       {
        System.out.println("There is no second largest ele");

       }
       else
       {
        System.out.println("Second lagest:"+s);
       }
    }
}