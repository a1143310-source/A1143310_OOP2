// Ch18_10, 骰子遊戲伺服器 + 延伸挑戰：下注籌碼
// 協定：Client 送 ROLL 20，Server 回 3,5,2,4,WIN,120（最後一欄是剩餘籌碼）
import java.io.*;
import java.net.*;
import java.util.Random;

public class Ch18_10 {
    public static void main(String[] args) throws IOException {
        GameConfig cfg = GameConfig.getInstance();    // 只在 main 取得，再用參數傳下去
        ServerSocket svs = new ServerSocket(cfg.port);
        System.out.println("骰子伺服器啟動，等候玩家連線...");
        while (true) {
            Socket s = svs.accept();                  // 等候玩家連線
            System.out.println("玩家加入: " + s.getInetAddress());
            new Thread(() -> serve(s, cfg)).start();   // 一位玩家一條執行緒
        }
    }

    static void serve(Socket s, GameConfig cfg) {
        Random rnd = new Random();
        int chips = cfg.startChips;      // 區域變數：每位玩家各有一份，互不影響
        try (BufferedReader in = new BufferedReader(
                 new InputStreamReader(s.getInputStream(), "UTF-8"));
             PrintWriter out = new PrintWriter(new OutputStreamWriter(
                 s.getOutputStream(), "UTF-8"), true)) {
            String cmd;
            while ((cmd = in.readLine()) != null) {   // 讀取玩家指令
                if (cmd.startsWith("ROLL")) {
                    int bet = parseBet(cmd);              // 取出下注金額
                    if (bet < 1 || bet > chips) {         // 伺服器自己檢查，防止作弊
                        out.println("ERROR 下注金額必須是 1~" + chips);
                        continue;
                    }
                    int p1 = roll(rnd), p2 = roll(rnd);   // 玩家兩顆
                    int d1 = roll(rnd), d2 = roll(rnd);   // 莊家兩顆
                    int p = p1 + p2, d = d1 + d2;
                    String r = (p > d) ? "WIN" : (p < d) ? "LOSE" : "TIE";
                    if (r.equals("WIN"))  chips += bet;   // 贏：加上下注金額
                    if (r.equals("LOSE")) chips -= bet;   // 輸：扣掉下注金額，平手不變
                    out.println(p1 + "," + p2 + "," + d1 + "," + d2
                                + "," + r + "," + chips);   // 例: 3,5,2,4,WIN,120
                    if (chips == 0) break;                // 輸光就結束
                } else if (cmd.equals("BYE")) {
                    break;
                }
            }
        } catch (IOException e) {
            System.out.println("連線中斷: " + e.getMessage());
        }
        System.out.println("玩家離開");
    }

    // 從 "ROLL 20" 取出 20；格式不對就傳回 0，視為無效的下注
    static int parseBet(String cmd) {
        try {
            return Integer.parseInt(cmd.substring(4).trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    static int roll(Random rnd) { return rnd.nextInt(6) + 1; }   // 1~6 點
}
