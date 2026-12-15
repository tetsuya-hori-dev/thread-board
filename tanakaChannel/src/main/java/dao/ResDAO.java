package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Res;

public class ResDAO implements MySQL{
	//データベース接続に使用する情報
	//スレッドIDのレス情報を取得
		public List<Res> findByThreadId(int targetThreadId){
			List<Res> resList = new ArrayList<>();
			//JDBCドライバを読み込む
			try {
				Class.forName(DRIVER_CLASS);
			} catch (ClassNotFoundException e) {
				throw new IllegalStateException("ドライバを読み込めませんでした");
			}
			//データベース接続
			try (Connection conn
				= DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)){
				//SELECT文を準備		
				String sql = "SELECT threadid, username, text FROM res WHERE threadid = ? ORDER BY id ASC";
				PreparedStatement pStmt = conn.prepareStatement(sql);
				pStmt.setInt(1, targetThreadId);
				//SELECT文を実行
				ResultSet rs = pStmt.executeQuery(); 
				
				//取得した結果をResに変換しリストに追加
				while (rs.next()) {
					int threadId = rs.getInt("threadid");
					String userName = rs.getString("username");
					String text = rs.getString("text");
					Res res = new Res(threadId, userName, text);
					resList.add(res);
				}
			} catch (SQLException e) {
				e.printStackTrace();
				return null;
			}
		return resList;
		}
		//レスを作成しデータベースに登録
		public boolean create(Res res) {
			//JDBCドライバを読み込む
			try {
				Class.forName(DRIVER_CLASS);
			} catch (ClassNotFoundException e) {
				throw new IllegalStateException("ドライバを読み込めませんでした");
			}
			//データベース接続
			try (Connection conn
				= DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)){
				//INSERT文の準備（idは自動連番なので指定しなくて良い）			
				String sql = "INSERT INTO res(threadid,username, text) VALUES(?, ?, ?)";
				PreparedStatement pStmt = conn.prepareStatement(sql);
				//INSERT文の「?」に使用する値を設定してSQL文を完成
				pStmt.setInt(1, res.getThreadId());
				pStmt.setString(2, res.getUserName());
				pStmt.setString(3, res.getText());
				//INSERT文を実行（resultには追加された行数が代入される）		
				int result = pStmt.executeUpdate();
				//1行追加されたかチェック（1行以外はエラーとみなす）
				if(result != 1) {
				return false;
				}
			} catch (SQLException e) {
				e.printStackTrace();
				return false;
			}
		return true;
		}
}
