// GoodLogin, 修正 AI 產生的登入視窗 BadLogin
import javax.swing.*;
import java.awt.*;

public class GoodLogin extends JFrame {
    JLabel labUser = new JLabel("帳號:");
    JTextField txfUser = new JTextField();
    JLabel labPwd = new JLabel("密碼:");
    JPasswordField txfPwd = new JPasswordField();       // 修正4：密碼改用 JPasswordField
    JButton btn = new JButton("登入");
    JLabel labMsg = new JLabel("", JLabel.CENTER);      // 修正6：在視窗上顯示登入結果

    public GoodLogin() {
        setTitle("登入");
        setSize(300, 200);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE); // 修正5：關閉視窗時結束程式
        setLocationRelativeTo(null);                    // 視窗置中
        setLayout(null);                                // 手動座標模式

        // 修正2：null layout 下，每個元件都要用 setBounds 設定位置與大小
        labUser.setBounds(40, 20, 50, 25);              // x, y, width, height
        txfUser.setBounds(95, 20, 140, 25);
        labPwd.setBounds(40, 55, 50, 25);
        txfPwd.setBounds(95, 55, 140, 25);
        btn.setBounds(95, 90, 100, 28);
        labMsg.setBounds(40, 125, 200, 25);

        txfPwd.setEchoChar('*');                        // 設定密碼的回應字元為 '*'

        add(labUser);
        add(txfUser);
        add(labPwd);
        add(txfPwd);
        add(btn);
        add(labMsg);

        btn.addActionListener(e -> login());            // 向按鈕註冊傾聽者

        setVisible(true);                               // 修正1：元件都加入後，最後才顯示視窗
    }

    // 按下「登入」按鈕時的處理動作
    void login() {
        String user = txfUser.getText();
        String pwd = new String(txfPwd.getPassword());  // getPassword() 傳回 char[]，先轉成字串

        // 修正3：比較字串的內容要用 equals()，不能用 ==
        if (user.equals("admin") && pwd.equals("1234")) {
            labMsg.setForeground(Color.BLUE);
            labMsg.setText("登入成功");
        } else {
            labMsg.setForeground(Color.RED);
            labMsg.setText("帳號或密碼錯誤");
        }
    }

    public static void main(String[] args) {
        new GoodLogin();
    }
}
