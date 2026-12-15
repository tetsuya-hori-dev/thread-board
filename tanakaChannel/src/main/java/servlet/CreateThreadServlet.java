package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.PostThreadLogic;
import model.Thread;

/**
 * Servlet implementation class CreateThreadServlet
 */
@WebServlet("/CreateThreadServlet")
public class CreateThreadServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	//フォームなどからpostメソッドでデータが送信されてきたときに動く処理です
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String title = request.getParameter("title");
		String body = request.getParameter("body");
		//String userName = request.getParameter("userName");

		Thread thread = new Thread(title, body);
		//PostThreadLogicを使い、スレッドをデータベースに保存
		PostThreadLogic postthreadlogic = new PostThreadLogic();
		postthreadlogic.execute(thread);
		
		//if (generatedThreadId != -1) {
		    // 最初の本文をResオブジェクトにして保存
		//	Res firstRes = new Res(generatedThreadId, userName, body);
		//	PostResLogic postResLogic = new PostResLogic();
		//	postResLogic.execute(firstRes);
		//\}
		
		//処理が終わったら、メイン画面へ自動的に画面遷移(リダイレクト)させています
		response.sendRedirect(request.getContextPath() + "/Main");
	}

}
