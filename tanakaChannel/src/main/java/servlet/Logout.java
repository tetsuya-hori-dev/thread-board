package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class Logout
 */
@WebServlet("/Logout")
public class Logout extends HttpServlet {
	private static final long serialVersionUID = 1L;
	//ログアウトは基本的にリンクのクリックで行われるため、getメソッドに対応するdoGetで処理
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//現在のセッションオブジェクトを取得
		HttpSession session = request.getSession();
		//セッションスコープの破棄
		session.invalidate();
		//ログアウト完了画面(logout.jsp)へ画面を切り替える準備をする
		RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/logout.jsp");
		//logout.jspへフォワードして、ログアウト完了画面を表示
		dispatcher.forward(request, response);
		
	}

}
