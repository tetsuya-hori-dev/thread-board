<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%@ page import="model.Res" %>
<%@ page import="model.Thread" %>
<%
User loginUser = (User) session.getAttribute("loginUser");
String errorMsg = (String) request.getAttribute("errorMsg");
Thread currentThread = (Thread) request.getAttribute("currentThread");
List<Res> resList = (List<Res>) request.getAttribute("resList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="ここにサイト説明を入れます">
<link rel="stylesheet" href="css/style.css">
<title>スレ本文</title>
<style>
    /* 全体の幅と中央寄せ */
    .thread-container {
        width: 100%;
        max-width: 600px; 
        margin: 0 auto;    
        text-align: left;  
    }
    /* テーブルの縦のすき間だけを狭く */
    .custom-table {
        width: 100%;
        border-collapse: collapse;
        border: 1px solid #e0e0e0; 
        background-color: #fff;
        margin-bottom: 10px; 
        font-size: 1rem; 
    }
    /* ヘッダーの縦幅を薄く */
    .custom-table th {
        background-color: #f7f9fa; 
        padding: 6px 12px; 
        border-bottom: 1px solid #e0e0e0;
        font-weight: bold;
    }
    /* セルの縦幅を狭くキープ */
    .custom-table td {
        padding: 8px 12px; 
        line-height: 1.4;  
    }
    /* pタグ自体の上下マージンをリセット */
    .custom-table td p {
        margin: 2px 0 !important; 
    }
    /* レス主名や番号 */
    .user-info {
        color: #555; 
        font-size: 0.85rem; 
    }
    /* レス境界線 */
    .res-item {
        border-bottom: 1px dashed #eee; 
    }
    .res-item:last-child {
        border-bottom: none; 
    }
    /* 入力フォームエリア */
    .form-area {
        margin-top: 15px; 
        padding: 12px; 
        background-color: #fcfcfc;
        border: 1px solid #eee;
        border-radius: 4px;
    }
    .form-area textarea {
        width: 100%;
        max-width: 100%;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 3px;
        padding: 8px;
        font-size: 1rem; 
    }
</style>
</head>
<body>
<header>
<h2>たなかちゃんねる</h2>
<div id="menubar">
<nav>
<ul>
<li><a href="Main">HOME</a></li>
<li><a href="QuestionAsk">スレ立て</a></li>
<li><a href="Logout">ログアウト</a></li>
</ul></nav></div>
</header>

<div class="thread-container">

    <h3 style="text-align: center; margin: 10px 0 15px 0; font-size: 1.2rem;"><%= loginUser.getName() %>さん、ログイン中</h3>

    <table class="custom-table">
        <thead>
            <tr>
                <th style="text-align: left;">【スレ題】<%= currentThread.getTitle() %></th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>
                    <p class="user-info"><strong>1:スレ主</strong></p>
                    <p><%= currentThread.getText() %></p>
                </td>
            </tr>
        </tbody>
    </table>

    <table class="custom-table">
        <thead>
            <tr>
                <th style="text-align: left;">レス一覧</th>
            </tr>
        </thead>
        <tbody>
        <% 
            if(resList != null && !resList.isEmpty()) {
                int count = 2; 
                for(Res res : resList) { %>
                    <tr class="res-item">
                        <td>
                            <p class="user-info"><strong><%= count %>: <%= res.getUserName() %></strong></p>
                            <p><%= res.getText() %></p>
                        </td>
                    </tr>
                <% 
                    count++;
                }
            } else {
        %>
            <tr>
                <td style="color: #999; text-align: center; padding: 15px; font-size: 0.95rem;">
                    まだコメントはありません。
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>

    <div class="form-area">
        <form action="ThreadDetailServlet" method="post">
            <input type="hidden" name="threadId" value="<%= currentThread.getThreadId() %>">
            
            <p style="margin: 0 0 5px 0; font-weight: bold; font-size: 0.95rem;">コメントを書き込む：</p>
            <textarea name="commentText" rows="3" required placeholder="ここにコメントを入力..."></textarea>
            <div style="text-align: center; margin-top: 8px;">
                <input type="submit" value="書き込む" class="tanaka-btn" style="padding: 6px 20px; font-size: 0.9rem;">
            </div>
        </form>
    </div>

    <% if(request.getAttribute("errorMsg") != null){ %>
        <p style="color:red; text-align: center; margin-top: 5px; font-size: 0.9rem;"><%= request.getAttribute("errorMsg") %></p>
    <% } %>

<div id="menubar_hdr">
<span></span><span></span><span></span>
</div>
</div>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/protonet-jquery.inview/1.1.2/jquery.inview.min.js"></script>
<script src="js/jquery.inview_set.js"></script>
<script src="js/main.js"></script>
<footer>
<small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small>
<span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
</footer>
</body>
</html>