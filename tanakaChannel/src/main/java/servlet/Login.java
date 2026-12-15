package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.ThreadDAO;
import model.Thread;
import model.User;

/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
	//ログインフォームからPOSTメソッドでデータが送信されてきた時に動く処理
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		//フォームの入力項目からユーザーネームを取得
		String name = request.getParameter("name");
		
		User user = new User(name);
		//コンソールに受け取ったユーザーネームを出力して確認
		System.out.println(name);
		//スレッド一覧を表示するため、DAOを使ってデーベースから全スレッドを取得
		ThreadDAO dao = new ThreadDAO();
		List<Thread> threadList = dao.findAll();
		//取得したスレッド一覧を、移動先で使える様にリクエストスコープに保存
		request.setAttribute("threadList", threadList);
		
		//ログイン処理
		if(name != null && !name.isEmpty()) {
			//ログイン状態をブラウザを閉じるまで維持するため、セッションオブジェクトを取得
			HttpSession session = request.getSession();
			//セッションにloginUserとしてユーザー情報を保存
			session.setAttribute("loginUser", user);
			//メイン画面へ画面を切り替える準備をします
			RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/main.jsp");
			//スレッド一覧のデータを保持したままmain.jspへフォワード
			dispatcher.forward(request, response);
		}else {
			//もし名前が空欄だったらログイン失敗としてindex.jspへリダイレクト
			response.sendRedirect("index.jsp");
			//処理をここで終了します
			return;
			
		}
	}

}
