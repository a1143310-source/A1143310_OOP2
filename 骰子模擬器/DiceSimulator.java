// DiceSimulator, 骰子模擬器
import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.util.Random;

public class DiceSimulator extends JFrame implements ActionListener {
    JLabel labInfo = new JLabel("已擲 0 次，總和 0，平均 0.00", JLabel.CENTER);
    JLabel labDice = new JLabel("-", JLabel.CENTER);    // 還沒擲之前先顯示 "-"
    JButton btn = new JButton("擲骰子");

    Random rnd = new Random();
    int count = 0;                                      // 已擲的次數
    int sum = 0;                                        // 點數總和

    public DiceSimulator() {
        setTitle("骰子模擬器");
        setSize(400, 320);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE); // 關閉視窗時結束程式
        setLocationRelativeTo(null);                    // 開啟時置中
        setLayout(new BorderLayout());

        labInfo.setFont(new Font("Dialog", Font.PLAIN, 16));
        labDice.setFont(new Font("Dialog", Font.BOLD, 60));

        JPanel pne = new JPanel();                      // 按鈕先放進 JPanel，才不會被拉成整排寬
        pne.add(btn);

        add(labInfo, BorderLayout.NORTH);               // 上方：統計資料
        add(labDice, BorderLayout.CENTER);              // 中央：目前點數
        add(pne, BorderLayout.SOUTH);                   // 下方：按鈕

        btn.addActionListener(this);                    // 把視窗向 btn 註冊為傾聽者

        setVisible(true);                               // 一定放最後
    }

    // 按下「擲骰子」時的處理動作
    public void actionPerformed(ActionEvent e) {
        int dice = rnd.nextInt(6) + 1;                  // nextInt(6) 為 0~5，加 1 變成 1~6
        count++;
        sum += dice;
        double avg = (double) sum / count;              // 先轉成 double，避免整數除法

        labDice.setText("" + dice);
        if (dice == 6)
            labDice.setForeground(new Color(0, 150, 0)); // 6 點：綠色
        else if (dice == 1)
            labDice.setForeground(Color.RED);            // 1 點：紅色
        else
            labDice.setForeground(Color.BLACK);          // 其餘：黑色

        labInfo.setText(String.format("已擲 %d 次，總和 %d，平均 %.2f", count, sum, avg));
    }

    public static void main(String[] args) {
        new DiceSimulator();
    }
}
