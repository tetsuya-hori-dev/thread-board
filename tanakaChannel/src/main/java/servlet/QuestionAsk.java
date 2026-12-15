package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Main
 */
@WebServlet("/QuestionAsk")
public class QuestionAsk extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//createThread.jspへ画面を切り替える準備
		RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/createThread.jsp");
		//createThread.jspへフォワード
		dispatcher.forward(request, response);
	}

}
