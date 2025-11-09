import java.util.*;

public class WordFrequency {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter a sentence:");
        String sentence = sc.nextLine().toLowerCase();

        String[] words = sentence.split("\\s+");
        Map<String, Integer> freq = new HashMap<>();

        for (String word : words) {
            freq.put(word, freq.getOrDefault(word, 0) + 1);
        }

        System.out.println("Word frequencies:");
        for (String w : freq.keySet()) {
            System.out.println(w + ": " + freq.get(w));
        }

        sc.close();
    }
}
