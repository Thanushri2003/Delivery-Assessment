import java.util.*;
public class GdcandLcm
{
    public static void main(String args[])
    {
        Scanner sc=new Scanner(System.in);

        System.out.println("Enter the num1:");
        int num1=sc.nextInt();

        System.out.println("Enter the num2:");
        int num2=sc.nextInt();

        int gcd=1;
        for(int i=1;i<=num1 && i<=num2;i++)
        {
            if(num1%i==0 && num2%i==0)
            {
                gcd=i;
            }
        }

        int lcm=(num1*num2)/gcd;
        System.out.println("gcd:"+gcd);
        System.out.println("lcm:"+lcm);




    }
}