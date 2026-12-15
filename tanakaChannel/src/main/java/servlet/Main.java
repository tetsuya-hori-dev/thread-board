package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.ThreadDAO;
import model.Thread;

/**
 * Servlet implementation class Main
 */
@WebServlet("/Main")
public class Main extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		ThreadDAO dao = new ThreadDAO();
		//findAllメソッドを呼び出し、デーベース内にある全てのスレッドをリスト形式で取得
		List<Thread> threadList = dao.findAll();
		//取得したスレッドのリストを、リクエストスコープに保存
		request.setAttribute("threadList", threadList);
		//main.jspへ画面を切り替える準備
		RequestDispatcher dispatcher =
		        request.getRequestDispatcher("/WEB-INF/jsp/main.jsp");
		//スレッド一覧のデータを保持したまま。main.jspへフォワード
		dispatcher.forward(request, response);
	}
}
