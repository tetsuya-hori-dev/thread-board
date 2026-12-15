package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.Thread;

public class ThreadDAO implements MySQL {
	//データベース接続に使用する情報
	//全てのスレッドを新着順で取得
	//スレッドの情報リスト
	public List<Thread> findAll() {
		List<Thread> threadList = new ArrayList<>();
		//JDBCドライバを読み込む
		try {
			Class.forName(DRIVER_CLASS);
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("ドライバを読み込めませんでした");
		}
		//データベース接続
		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
			//SELECT文を準備		
			String sql = "SELECT threadid, title, text FROM thread ORDER BY threadid DESC";

			PreparedStatement pStmt = conn.prepareStatement(sql);
			ResultSet rs = pStmt.executeQuery();
			
		    //取得した情報を一件ずつThreadオブジェクトに変換したリストに追加
			while (rs.next()) {
				int threadId = rs.getInt("threadid");
				String title = rs.getString("title");
				String text = rs.getString("text");
				Thread thread = new Thread(threadId, title, text);
				threadList.add(thread);
			}
			System.out.println("取得件数：" + threadList.size());

		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}
		return threadList;
	}
	//スレッドを作成してデータベースに登録
	public int create(Thread thread) {
		//JDBCドライバを読み込む
		try {
			Class.forName(DRIVER_CLASS);
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("ドライバを読み込めませんでした");
		}
		
		String sql = "INSERT INTO thread(title, text) VALUES(?, ?)";
		//データベース接続
		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
		//INSERT文の準備（idは自動連番なので指定しなくて良い）
		//自動生成されたキーを後で取得できる様に設定してPreparedStatementを生成	
		try (PreparedStatement pStmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
				//値をセット
				pStmt.setString(1, thread.getTitle());
				pStmt.setString(2, thread.getText());
				//insert文を実行（正常に実行されたらresultは1)
				int result = pStmt.executeUpdate();
				//正常に追加された場合IDの取り出しを行う
				if (result == 1) {
					try (ResultSet rs = pStmt.getGeneratedKeys()){
						if (rs.next()) {
							//threadidを呼び出し元に戻す
							return rs.getInt(1);
						}
					}
				}
			}
		}catch (SQLException e) {
				e.printStackTrace();
		}
		//登録に失敗した場合-1を返す
		return -1;
	}
	
	//指定したスレッドIDの情報を取得する
	public Thread findByThreadId(int threadId){
	Thread thread = null;
	
	try {
		Class.forName(DRIVER_CLASS);
	} catch (ClassNotFoundException e) {
		throw new IllegalStateException("ドライバを読み込めませんでした");
	}
	try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
		// 主キー（threadid）を指定して1件だけ抽出するSELECT文を準備		
		String sql = "SELECT threadid, title, text FROM thread WHERE threadid = ?";

		PreparedStatement pStmt = conn.prepareStatement(sql);
		pStmt.setInt(1, threadId);
        //SELECT文を実行
		ResultSet rs = pStmt.executeQuery();
		// 該当データが存在する場合のみ、Threadオブジェクトを生成（主キー検索なので最大1件）
		if(rs.next()) {
			int id = rs.getInt("threadid");
			String title = rs.getString("title");
			String text = rs.getString("text");
			thread = new Thread(id, title, text);

		}
		}catch(SQLException e) {
			e.printStackTrace();
			return null;//エラーが出たらnullを返す
		}
	return thread;//該当するthreadオブジェクトを返す(無ければnullを返す)
	}
}
