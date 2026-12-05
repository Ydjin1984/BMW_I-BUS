import java.io.*;
import java.util.*;
public class Main {
  public static void main(String[] args) throws Exception {
    BufferedReader r = new BufferedReader(new InputStreamReader(System.in, "UTF-8"));
    PrintStream out = new PrintStream(new FileOutputStream(FileDescriptor.out), true, "UTF-8");
    String line;
    while ((line = r.readLine()) != null) {
      line = line.trim();
      if (line.isEmpty()) continue;
      String key = line;
      if (key.endsWith("L")) key = key.substring(0, key.length()-1);
      try {
        long k = Long.parseLong(key);
        String s = a.a(k);
        out.println(k + "\t" + Base64.getEncoder().encodeToString(s.getBytes("UTF-8")));
      } catch (Throwable t) {
        out.println(key + "\t!ERR");
      }
    }
  }
}
