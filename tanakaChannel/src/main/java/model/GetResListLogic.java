package model;

import java.util.List;

import dao.ResDAO;
//スレッドに紐づくレス一覧を取得するクラス
public class GetResListLogic {
	public List<Res> execute(int threadId){
		//インスタンスを生成
		ResDAO dao = new ResDAO();
		//引数のthreadIdに一致するレス一覧をデーベースから取得する
		List<Res> resList = dao.findByThreadId(threadId);
		//取得したレスのリストをサーブレットに返す
		return resList;
	}
	public List<Res> getResByThreadId(int threadId){
		//インスタンスを生成
		ResDAO dao = new ResDAO();
		//デーベースからレス一覧を取得
		List<Res> resList = dao.findByThreadId(threadId);
		//取得したレスのリストをサーブレットに返す
		return resList;
	}
}
