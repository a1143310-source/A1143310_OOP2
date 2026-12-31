// UnitConverter, 單位換算器
import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.text.DecimalFormat;

public class UnitConverter extends JFrame implements ActionListener {
    // 三種換算類型，以及各類型的單位（兩個陣列的順序要對應）
    String types[] = {"長度", "重量", "溫度"};
    String units[][] = {
        {"公尺", "公分", "英吋", "英尺"},
        {"公斤", "公克", "磅", "盎司"},
        {"攝氏", "華氏", "克氏"}
    };
    // 每個單位等於多少「基準單位」：長度以公尺、重量以公斤為基準
    // 溫度不是單純的倍數關係，所以不放在這裡，另外用公式計算
    double rates[][] = {
        {1, 0.01, 0.0254, 0.3048},
        {1, 0.001, 0.45359237, 0.028349523125}
    };

    JComboBox<String> cboType = new JComboBox<>(types); // 換算類型
    JTextField txfFrom = new JTextField(15);            // 輸入的數值
    JTextField txfTo = new JTextField(15);              // 換算結果
    JComboBox<String> cboFrom = new JComboBox<>();      // 來源單位
    JComboBox<String> cboTo = new JComboBox<>();        // 目標單位
    JButton btn = new JButton("換算");

    public UnitConverter() {
        setTitle("單位換算器");
        setSize(480, 280);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setLayout(new BorderLayout());

        // NORTH：選擇換算類型
        JPanel pneNorth = new JPanel();
        pneNorth.add(new JLabel("換算類型:"));
        pneNorth.add(cboType);

        // CENTER：兩列，每列一個 JTextField 加一個 JComboBox
        JPanel pneRow1 = new JPanel(new FlowLayout(FlowLayout.CENTER, 10, 20));
        pneRow1.add(txfFrom);
        pneRow1.add(cboFrom);
        JPanel pneRow2 = new JPanel(new FlowLayout(FlowLayout.CENTER, 10, 20));
        pneRow2.add(txfTo);
        pneRow2.add(cboTo);
        JPanel pneCenter = new JPanel(new GridLayout(2, 1));
        pneCenter.add(pneRow1);
        pneCenter.add(pneRow2);

        // SOUTH：換算按鈕
        JPanel pneSouth = new JPanel();
        pneSouth.add(btn);

        add(pneNorth, BorderLayout.NORTH);
        add(pneCenter, BorderLayout.CENTER);
        add(pneSouth, BorderLayout.SOUTH);

        txfTo.setEditable(false);                       // 結果欄位只顯示，不能編輯
        changeUnits();                                  // 先放入「長度」的單位

        cboType.addActionListener(this);                // 向兩個事件來源者註冊
        btn.addActionListener(this);

        setVisible(true);                               // 一定放最後
    }

    // 事件處理：用 getSource() 判斷是誰觸發的
    public void actionPerformed(ActionEvent e) {
        if (e.getSource() == cboType)
            changeUnits();
        else
            showResult();
    }

    // 切換換算類型時，更換兩個單位選單的選項
    void changeUnits() {
        int type = cboType.getSelectedIndex();
        cboFrom.removeAllItems();                       // 先清掉舊的選項
        cboTo.removeAllItems();
        for (int i = 0; i < units[type].length; i++) {
            cboFrom.addItem(units[type][i]);
            cboTo.addItem(units[type][i]);
        }
        cboTo.setSelectedIndex(1);                      // 目標單位預設選第二個，避免跟來源相同
        txfTo.setText("");                              // 清掉上一次的結果
    }

    // 按下「換算」時，讀取輸入並顯示結果
    void showResult() {
        try {
            double value = Double.parseDouble(txfFrom.getText().trim());
            double result = convert(cboType.getSelectedIndex(), value,
                                    cboFrom.getSelectedIndex(), cboTo.getSelectedIndex());
            DecimalFormat df = new DecimalFormat("0.######");   // 最多顯示 6 位小數
            txfTo.setText(df.format(result));
        } catch (NumberFormatException ex) {            // 空白或不是數字
            txfTo.setText("請輸入數字");
        }
    }

    // 換算：來源單位 → 基準單位 → 目標單位
    double convert(int type, double value, int from, int to) {
        if (from == to)
            return value;
        if (type == 2)
            return fromCelsius(toCelsius(value, from), to);
        return value * rates[type][from] / rates[type][to];
    }

    // 把溫度轉成攝氏（0:攝氏 1:華氏 2:克氏）
    double toCelsius(double value, int unit) {
        if (unit == 1)
            return (value - 32) * 5 / 9;
        if (unit == 2)
            return value - 273.15;
        return value;
    }

    // 把攝氏轉成指定的溫度單位
    double fromCelsius(double c, int unit) {
        if (unit == 1)
            return c * 9 / 5 + 32;
        if (unit == 2)
            return c + 273.15;
        return c;
    }

    public static void main(String[] args) {
        new UnitConverter();
    }
}
