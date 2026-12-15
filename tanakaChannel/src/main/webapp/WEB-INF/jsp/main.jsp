<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%
User loginUser = (User) session.getAttribute("loginUser");
String errorMsg = (String) request.getAttribute("errorMsg");
List<model.Thread> threadList = (List<model.Thread>) request.getAttribute("threadList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="ここにサイト説明を入れます">
<link rel="stylesheet" href="css/style.css">
<title>たなかちゃんねるメイン</title>

<style>
.list-3 {
    list-style-type: none;
    padding: 1em 1.5em;
    border: 2px solid #2589d0;
    max-width: 600px;         /* 幅を絞る */
    margin: 0 auto 20px auto; /* 中央寄せ */
    text-align: left;         /* 枠内の文章を左揃えにする */
}

.list-3 li {
    position: relative;       /* チェックマークの位置指定の基準にする */
    display: block;          /* flexからblockに変更（文字の分離を防ぐ） */
    padding: .4em 0 .4em 1.5em; /* 左側にチェックマーク用の余白を作る */
    line-height: 1.6;         /* 行間を広げて読みやすくする */
}

.list-3 li::before {
    content: '';
    position: absolute;       /* 絶対配置にして文章の流れから切り離す */
    left: 0.2em;              /* 左からの位置 */
    top: 0.9em;               /* 上からの位置 */
    width: 8px;
    height: 4px;
    border-bottom: 2px solid #2589d0;
    border-left: 2px solid #2589d0;
    transform: rotate(-45deg);
}

</style>



</head>
<body>

<div id="container">

<header>
<h2>たなかちゃんねる</h2>
<div id="menubar">
<nav>
<ul>
<li><a href="QuestionAsk">スレ立て</a></li>
<li><a href="Logout">ログアウト</a></li>
</ul></nav></div>
</header>

<center>
<h3><%= loginUser.getName() %>さん、ログイン中</h3>
<div class="notice-title">【このスレッドを読む・書く際の注意事項】</div>
<ul class="list-3">
    <li>他者への誹謗中傷、煽り、荒らし行為は<strong>徹底スルー</strong>でお願いします（スルー検定推奨）。</li>
    <li>次スレは <strong>&gt;&gt;950</strong> を取った人が宣言して立ててください。立てられない場合は安価（アンカー）で代理を指定してください。</li>
    <li>実況行為や実況スレ化は禁止です。</li>
</ul>
    
<h2 class="c"><span class="fade-in-text">スレッド一覧</span></h2>
<table border="1" style="border-collapse: collapse; width: 80%;">
    <thead>
        <tr style="background-color: #f2f2f2;">
            <th style="padding: 8px; text-align: left;">スレッド名（タイトル）</th>
        </tr>
    </thead>
 <tbody>
        <% 
            if(threadList != null && !threadList.isEmpty()) {
                // ★ ここで変数名を「thread」に宣言しています
                for (model.Thread thread : threadList) { 
        %>
                    <tr>
                        <td style="padding: 8px;">
                            <a href="ThreadDetailServlet?threadId=<%= thread.getThreadId() %>">
                               <%= thread.getTitle() %> 
                            </a>
                        </td>
                    </tr>
        <% 
                } 
            } else {
        %>
                <tr>
                    <td style="padding: 8px; text-align: center;">現在スレッドはありません。</td>
                </tr>
        <% 
            } 
        %>
    </tbody>
</table>
</center>
<div id="menubar_hdr">
<span></span><span></span><span></span>
</div>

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