// MyHouse, 回家作業：我的小房子
import javax.swing.*;
import java.awt.*;

public class MyHouse extends JPanel {
    @Override
    protected void paintComponent(Graphics g) {
        super.paintComponent(g);

        // 1. 天空與草地：畫布高 400，上下各佔一半
        g.setColor(new Color(135, 206, 235));           // 天藍色
        g.fillRect(0, 0, 500, 200);
        g.setColor(new Color(90, 175, 80));             // 綠色
        g.fillRect(0, 200, 500, 200);

        // 2. 太陽：圓心 (80, 75)、半徑 30，周圍 12 條光芒
        int cx = 80, cy = 75, r = 30;
        g.setColor(Color.ORANGE);
        for (int i = 0; i < 12; i++) {
            double angle = 2 * Math.PI * i / 12;        // 一圈 2π 分成 12 等分
            int x1 = (int) Math.round(cx + (r + 8) * Math.cos(angle));    // 光芒起點
            int y1 = (int) Math.round(cy + (r + 8) * Math.sin(angle));
            int x2 = (int) Math.round(cx + (r + 25) * Math.cos(angle));   // 光芒終點
            int y2 = (int) Math.round(cy + (r + 25) * Math.sin(angle));
            g.drawLine(x1, y1, x2, y2);
        }
        g.setColor(Color.YELLOW);
        g.fillOval(cx - r, cy - r, 2 * r, 2 * r);       // 左上角 = 圓心 - 半徑

        // 3. 雲朵：兩朵，每朵由 3 個重疊的橢圓組成
        drawCloud(g, 180, 25);
        drawCloud(g, 365, 50);

        // 4. 房屋主體：先填滿，再畫黑框
        g.setColor(new Color(255, 228, 181));           // 米色
        g.fillRect(160, 180, 200, 150);
        g.setColor(Color.BLACK);
        g.drawRect(160, 180, 200, 150);

        // 5. 屋頂：三條線段組成三角形
        g.setColor(Color.RED);
        g.drawLine(140, 180, 260, 100);                 // 左邊斜線
        g.drawLine(260, 100, 380, 180);                 // 右邊斜線
        g.drawLine(140, 180, 380, 180);                 // 底邊

        // 6. 門與門把
        g.setColor(new Color(139, 69, 19));             // 咖啡色
        g.fillRoundRect(235, 250, 50, 80, 15, 15);
        g.setColor(Color.YELLOW);
        g.fillOval(270, 288, 8, 8);

        // 7. 窗戶：左右各一扇
        drawWindow(g, 180, 205);
        drawWindow(g, 300, 205);

        // 8. 右下角簽名
        g.setColor(Color.BLACK);
        g.setFont(new Font("Dialog", Font.PLAIN, 14));
        g.drawString("A1143310 賀世宇", 360, 385);
    }

    // 畫一朵雲，(x, y) 是整朵雲的左上角
    void drawCloud(Graphics g, int x, int y) {
        g.setColor(Color.WHITE);
        g.fillOval(x, y + 15, 50, 30);                  // 左
        g.fillOval(x + 25, y, 50, 42);                  // 中
        g.fillOval(x + 50, y + 15, 50, 30);             // 右
    }

    // 畫一扇 40×40 的窗戶，(x, y) 是窗戶的左上角
    void drawWindow(Graphics g, int x, int y) {
        g.setColor(Color.WHITE);
        g.fillRect(x, y, 40, 40);
        g.setColor(Color.BLACK);
        g.drawRect(x, y, 40, 40);
        g.drawLine(x + 20, y, x + 20, y + 40);          // 十字窗框：直線
        g.drawLine(x, y + 20, x + 40, y + 20);          // 十字窗框：橫線
    }

    public static void main(String[] args) {
        JFrame frame = new JFrame("我的小房子");
        MyHouse panel = new MyHouse();
        panel.setPreferredSize(new Dimension(500, 400));
        frame.add(panel);
        frame.pack();                                   // 依畫布大小調整視窗
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        frame.setLocationRelativeTo(null);
        frame.setVisible(true);
    }
}
