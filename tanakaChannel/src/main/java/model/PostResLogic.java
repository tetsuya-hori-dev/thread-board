package model;

import dao.ResDAO;

public class PostResLogic {
	//新しい書き込みをデータベースに登録するメソッド
	public void execute(Res res) {
		ResDAO dao = new ResDAO();
		//引数で受け取った書き込みをDAO経由でデータベースに保存
		dao.create(res);
	}
}
