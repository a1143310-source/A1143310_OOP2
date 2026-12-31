// Ch18_10, 骰子遊戲伺服器 + 延伸挑戰：豹子規則
import java.io.*;
import java.net.*;
import java.util.Random;

public class Ch18_10 {
    static final Rule RULE = Rule.LEOPARD;            // 換規則只要改這裡

    public static void main(String[] args) throws IOException {
        ServerSocket svs = new ServerSocket(2525);
        System.out.println("骰子伺服器啟動（規則：" + RULE.label + "），等候玩家連線...");
        while (true) {
            Socket s = svs.accept();                  // 等候玩家連線
            System.out.println("玩家加入: " + s.getInetAddress());
            new Thread(() -> serve(s)).start();   // 一位玩家一條執行緒
        }
    }

    static void serve(Socket s) {
        Random rnd = new Random();
        try (BufferedReader in = new BufferedReader(
                 new InputStreamReader(s.getInputStream(), "UTF-8"));
             PrintWriter out = new PrintWriter(new OutputStreamWriter(
                 s.getOutputStream(), "UTF-8"), true)) {
            String cmd;
            while ((cmd = in.readLine()) != null) {   // 讀取玩家指令
                if (cmd.equals("ROLL")) {
                    int p1 = roll(rnd), p2 = roll(rnd);   // 玩家兩顆
                    int d1 = roll(rnd), d2 = roll(rnd);   // 莊家兩顆
                    String r = RULE.rule.judge(p1, p2, d1, d2);   // 判定交給規則
                    out.println(p1 + "," + p2 + "," + d1 + "," + d2
                                + "," + r);       // 例: 3,5,2,4,WIN
                } else if (cmd.equals("BYE")) {
                    break;
                }
            }
        } catch (IOException e) {
            System.out.println("連線中斷: " + e.getMessage());
        }
        System.out.println("玩家離開");
    }

    static int roll(Random rnd) { return rnd.nextInt(6) + 1; }   // 1~6 點
}

// 勝負規則（Strategy）：四個點數進去，一個結果出來，跟網路完全無關
interface WinRule {
    String judge(int p1, int p2, int d1, int d2);
}

enum Rule {
    SIMPLE("比總和", (p1, p2, d1, d2) -> compare(p1 + p2, d1 + d2)),

    LEOPARD("豹子優先", (p1, p2, d1, d2) -> {
        boolean pL = (p1 == p2), dL = (d1 == d2);     // 兩顆點數相同就是豹子
        if (pL && !dL) return "WIN";                  // 只有玩家是豹子
        if (!pL && dL) return "LOSE";                 // 只有莊家是豹子
        return compare(p1 + p2, d1 + d2);             // 都是或都不是：比點數
    });

    final String label;
    final WinRule rule;

    Rule(String label, WinRule rule) {
        this.label = label;
        this.rule = rule;
    }

    static String compare(int p, int d) {
        return (p > d) ? "WIN" : (p < d) ? "LOSE" : "TIE";
    }
}
