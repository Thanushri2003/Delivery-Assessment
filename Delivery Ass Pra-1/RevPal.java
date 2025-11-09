import java.util.*;
public class RevPal
{
    public static void main(String args[])
    {
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();

        int num=n;
        int revnum=0;

        while(n!=0)
        {
            int d=n%10;
            revnum=revnum*10+d;
            n/=10;
        }
        if(num==revnum)
        {
            System.out.println("The number is Pal");

        }
        else
        {
            System.out.println("The number is not pal"+num+"and"+revnum);
        }
        sc.close();
    }
}