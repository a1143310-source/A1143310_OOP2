// GameConfig, 伺服器與客戶端共用的設定（Singleton，holder idiom）
final class GameConfig {
    final int port = 2525;          // 埠號只寫在這裡，改一個地方兩邊同時生效
    final int startChips = 100;     // 每位玩家的起始籌碼

    private GameConfig() { }        // 不能在外面用 new 建立

    private static class Holder {
        static final GameConfig INSTANCE = new GameConfig();
    }

    static GameConfig getInstance() { return Holder.INSTANCE; }
}
