package triptop.ese;

import java.util.Arrays;

public class Recursive {

    // Complexiteit = O(n)
    public static int factorial(int n) {
        if (n <= 1) return 1;
        return n * factorial(n - 1);
    }

    // Complexiteit = O(2^n)
    public static int fibonacci(int n) {
        if (n == 0) return 0;
        if (n == 1) return 1;
        return fibonacci(n - 1) + fibonacci(n - 2);
    }

    // Complexiteit = O(log(min(a,b))) Y???????
    public static int gcd_1(int a, int b) {
        if (b == 0) return a;
        return gcd_1(b, a % b);
    }

    // Een robuster implementatie door de controle op juiste invoer.
    public static int gcd_2(int a, int b) {
        int big, small;

        if (a > b) {
            big = a;
            small = b;
        } else {
            big = b;
            small = a;
        }

        if (small == 0) return big;

        int r = big % small;
        if (r == 0) {
            return small;
        }
        return gcd_2(small, r);
    }


//    public static boolean palindrome(String s) {
//        int back = s.length();
//        for (int front = 0; front < s.length(); front++) {
//            if (s.charAt(front) != s.charAt(back - 1)) {
//                return back - front == 1;
//            }
//            back--;
//        }
//        return true;
//    }

    // De problemen hierbij waren de b & f ints. Dat moet dynamisch opgehaald worden.
//    public static boolean palindrome(String s) {
//        int b = s.length() - 1;
//        int f = 0;
//        if (s.charAt(f) == s.charAt(b)) {
//            if (b - f <= 1) return true;
//            palindrome(s.substring(f, b + 1));
//        }
//        return false;
//    }

    // Complexiteit = O(n/2) = O(n)
    public static boolean palindrome(String s) {
        if (s.length() <= 1) return true;
        if (s.charAt(0) != s.charAt(s.length() - 1)) return false;

        return palindrome(s.substring(1, s.length() - 1));
    }

    // Complexiteit = O(log(n))
    public static int sumOfDigits(int n) {
        if (n <= 10) { return n; }
        return (n % 10) + sumOfDigits(n / 10);
    }

    // Complexiteit = O(n/2) = O(n)
    public static int[] turnAround(int[] arr, int start, int end) {
        if (end - start <= 0) return arr;
        int a = arr[start];
        int b = arr[end];
        arr[start] = b;
        arr[end] = a;
        return turnAround(arr, start + 1, end - 1);
    }

    // Complexiteit = O(log(n)) Y??
    public static void printBinary(int n) {
        if (n <= 1) {
            System.out.print(n);
            return;
        }
        printBinary(n / 2);
        System.out.print(n % 2);
    }

    public static int[] insertSort(int[] arr) {
        if (arr.length <= 1) return arr;
        int n = arr.length;

        for (int i = 1; i < n; i++) {
            int curr = arr[i];
            int j = i - 1;
            while (j >= 0 && arr[j] > curr) {
                arr[j + 1] = arr[j];
                j--;
            }
            arr[j + 1] = curr;

        }

        return arr;
    }

//    public static int calculateMedian(int[] arr) {
//        int a = arr[0];
//        int b = arr[arr.length / 2 ];
//        int c = arr[arr.length - 1];
//
//        if (a < b) {
//            if (b < c) return b;      // a < b < c
//            else if (a < c) return c; // a < c <= b
//            else return a;            // c <= a < b
//        } else {
//            if (a < c) return a;      // b <= a < c
//            else if (b < c) return c; // b < c <= a
//            else return b;            // c <= b <= a
//        }
//    }
//
//    public static int[] quickSort(int[] arr) {
//        if (arr.length <= 1) return arr;
//        int pivot = calculateMedian(arr);
//
//
//
//
//    }

//    public static int[] insertSort(int[] arr) {
//        if (arr.length <= 1) return arr;
//    }



//    public static int TowersOfHanoi(int n) {
//        Stack<Integer> a = new Stack<>();
//        Stack<Integer> b = new Stack<>();
//        Stack<Integer> c = new Stack<>();
//
//        int steps = 0;
//
//        for (int i = 1; i <= n; i++) {
//            a.push(i);
//        }
//
//
//    }
}
