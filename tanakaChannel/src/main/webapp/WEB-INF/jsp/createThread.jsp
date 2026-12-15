<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<% User loginUser = (User) session.getAttribute("loginUser");
String errorMsg = (String) request.getAttribute("errorMsg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="ここにサイト説明を入れます">
<link rel="stylesheet" href="css/style.css">
<title>スレ立て</title>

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
<header>

<h2>たなかちゃんねる</h2>
<!--開閉ブロック-->
<div id="menubar">
<nav>
<ul>
<li><a href="Main">HOME</a></li>
<li><a href="QuestionAsk">スレ立て</a></li>
<li><a href="Logout">ログアウト</a></li>
</ul></nav></div>
</header>


<center>
<h3><%= loginUser.getName() %>さん、ログイン中</h3>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" width="48" height="48" fill="#2589d0">
    <path d="M14 0 H18 V8 H14 z" transform="rotate(0 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(45 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.125s" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(90 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.25s" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(135 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.375s" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(180 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.5s" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(225 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.625s" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(270 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.75s" dur="1s" repeatCount="indefinite"/>
    </path>
    <path d="M14 0 H18 V8 H14 z" transform="rotate(315 16 16)" opacity=".1">
        <animate attributeName="opacity" from="1" to=".1" begin="0.875s" dur="1s" repeatCount="indefinite"/>
    </path>
</svg>
<h2 class="c"><span class="fade-in-text">新規スレッド作成</span></h2>
<div class="notice-title">【スレッド作成時の注意事項】</div>
<ul class="list-3">
    <li>重複スレッドがないか事前に確認をお願いします。</li>
    <li>分かりやすいスレッド名（タイトル）を設定してください。</li>
    <li>誹謗中傷や荒らし目的のスレッド作成は即削除対象となります。</li>
</ul>
<% if(errorMsg != null){ %>
    <p style="color: red; font-weight: bold;"><%= errorMsg %></p>
    <% } %>
    
    <form action="CreateThreadServlet" method="post">
    <input type="hidden" name="userName" value="<%= loginUser.getName() %>">
        
        <table border="0">
            <tr>
                <td><strong>スレッドタイトル：</strong></td>
                <td><input type="text" name="title" size="50" placeholder="例：Javaの勉強方法について語るスレ" required></td>
            </tr>
            <tr>
                <td valign="top"><strong>最初の本文(>>1)：</strong></td>
                <td><textarea name="body" rows="10" cols="52" placeholder="ここにスレの最初の内容を書いてください" required></textarea></td>
            </tr>
        </table>
        
        <br>
        <input type="submit" value="新規スレッドを立てる">
    </form>
</center>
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