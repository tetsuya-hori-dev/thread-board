package model;

import java.util.List;

import dao.ThreadDAO;

public class GetThreadListLogic {
	//スレッドのリストを全件取得するメソッド
	public List<Thread> execute(){
		//インスタンスを生成
		ThreadDAO dao = new ThreadDAO();
		//findAllで全スレッド取得
		List<Thread> threadList = dao.findAll();
		//取得したリストを呼び出し元に返す
		return threadList;
	}
	
	//指定されたIDのスレッドを取得するメソッド
	public Thread getThreadById(int threadId) {
		ThreadDAO dao = new ThreadDAO();
		//findByThreadIdメソッドでスレッドを取得
		Thread thread = dao.findByThreadId(threadId);
		//取得したスレッドのデータを呼び出し元に返す
		return thread;
	}
}
