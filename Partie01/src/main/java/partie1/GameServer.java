package partie1;

/**
 * Partie 1-A : Singleton avec Double-Checked Locking.
 */
public class GameServer {
    private final int port;
    private int connectedPlayers = 0;
    private static volatile GameServer instance;

    private GameServer() {
        this.port = 8080;
    }

    public static GameServer getInstance() {
        // TODO : Double-Checked Locking
        // if (instance == null) {
        //     synchronized (GameServer.class) {
        //         if (instance == null) {
        //             instance = new GameServer();
        //         }
        //     }
        // }
        // return instance;
        return null;
    }

    public void connect() {
        // TODO : connectedPlayers++;
    }

    public int getConnectedPlayers() {
        // TODO : return connectedPlayers;
        return 0;
    }

    public int getPort() { return port; }
}