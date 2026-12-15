package model;

import dao.ThreadDAO;

public class PostThreadLogic {
	//新しいスレッドを登録し、生成されたスレッドのIDを返す
	public int execute(Thread thread) {
		ThreadDAO dao = new ThreadDAO();
		//引数のスレッドデータベースに保存し、その結果を呼び出し元に返す
		return dao.create(thread);
	}
}
