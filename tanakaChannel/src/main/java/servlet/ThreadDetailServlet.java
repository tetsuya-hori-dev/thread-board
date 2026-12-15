package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.GetResListLogic;
import model.GetThreadListLogic;
import model.Res;
import model.Thread;
import model.User;

/**
 * Servlet implementation class ThreadDetailServlet
 */
@WebServlet("/ThreadDetailServlet")
public class ThreadDetailServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//URL末尾から、表示したいスレッドのIDを文字列として取得
		String threadIdStr = request.getParameter("threadId");
		Thread currentThread = null;
		List<Res> resList = null;
		//スレッドIDが空でなければ処理を実行
		if(threadIdStr != null && !threadIdStr.isEmpty()) {
			try {
				//文字列のIDを数値にparseIntで変換
				int threadId = Integer.parseInt(threadIdStr);
				//スレッドの情報を一件取得するロジックを呼び出す
				GetThreadListLogic getthreadlistlogic = new GetThreadListLogic();
				currentThread = getthreadlistlogic.getThreadById(threadId);
				//そのスレッドに紐づくレスの一覧を取得するロジックを呼び出す
				GetResListLogic getResListLogic = new GetResListLogic();
				resList = getResListLogic.getResByThreadId(threadId);
			
			}catch(NumberFormatException e) {
				//IDが数値に変換できないだった場合のバグを防ぐ処理
				e.printStackTrace();
			}
		}
		
		//取得したスレッド情報と書き込み一覧をリクエストスコープに保存
		request.setAttribute("currentThread", currentThread);
		request.setAttribute("resList", resList);
		//thread.jspへ画面を切り替える準備
		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/thread.jsp");
		//thread.jspへフォワード
		dispatcher.forward(request, response);
		
	}

protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		//どのスレッドへの書き込みかと入力された本文を取得
		String threadIdStr = request.getParameter("threadId");
		String commentText = request.getParameter("commentText");
		//セッションから、現在ログイン中のユーザー情報を取得
		jakarta.servlet.http.HttpSession session = request.getSession();
		User loginUser = (User) session.getAttribute("loginUser");
		//スレッドIDが空でなく、かつコメントが空欄で無ければ処理を行う
		if(threadIdStr != null && !threadIdStr.isEmpty() && commentText != null && !commentText.trim().isEmpty()) {
		try {
			int threadId = Integer.parseInt(threadIdStr);
			//ログインしていればそのユーザー名を、していなければ名無しさんを投稿者名にします
			String userName = (loginUser != null) ? loginUser.getName() : "名無しさん";
		
		Res res = new Res(threadId, userName, commentText);
		//デーベースに直接保存
		dao.ResDAO dao = new dao.ResDAO();
		boolean isSuccess = dao.create(res);
		//保存に失敗したらエラーメッセージ
		if(!isSuccess) {
			request.setAttribute("errorMsg", "コメントの書き込みに失敗しました");
		}
		}catch(NumberFormatException e){
			e.printStackTrace();
		}
	}
	//投稿処理が終わったら、二重投稿を防ぐために、再度同じスレッドの詳細画面にリダイレクト
	response.sendRedirect("ThreadDetailServlet?threadId=" + threadIdStr );
}
}