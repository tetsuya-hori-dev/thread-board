<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% String errorMsg = (String) request.getAttribute("errorMsg");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>たなかちゃんねる</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="ここにサイト説明を入れます">
<link rel="stylesheet" href="css/style.css">
<style>
    /* ▼ 開いたときに画面ぴったり（全画面）にする設定 */
    .tanaka-fixed-wrapper {
        position: relative !important;
        display: flex !important;
        flex-direction: column !important;
        justify-content: center !important;
        align-items: center !important;
        
        /* 画面の横幅も縦幅も100%いっぱいに広げる */
        width: 100vw !important;
        height: 100vh !important;
        min-height: 100vh !important;
        max-height: 100vh !important;
        
        margin: 0 !important;
        padding: 0 !important;
        overflow: hidden !important;
        box-sizing: border-box !important;
    }

    /* ▼ 背景画像エリアも画面いっぱいに広げてド真ん中寄せ */
    .tanaka-bg-slide {
        position: absolute !important;
        top: 0 !important;
        left: 0 !important;
        width: 100% !important;
        height: 100% !important;
        background-size: cover !important;
        background-position: center !important;
        
        display: none !important; 
        flex-direction: column !important;
        justify-content: center !important;
        align-items: center !important;
        text-align: center !important;
        padding: 40px 20px !important;
        box-sizing: border-box !important;
    }

    /* ランダムで選ばれた画像を表示 */
    .tanaka-bg-slide.active {
        display: flex !important;
    }

    /* ▼ 文字をさらに大きくダイナミックに調整！ */
    .tanaka-bg-slide h1 {
        font-size: 4rem !important;
        font-weight: 900 !important;
        margin: 0 0 15px 0 !important;
        line-height: 1.2 !important;
        letter-spacing: 0.05em !important;
    }
    .tanaka-bg-slide p {
        font-size: 1.3rem !important;
        margin: 0 0 30px 0 !important;
        line-height: 1.6 !important;
    }

    /* ログインフォーム部分 */
    .tanaka-login-form-area {
        margin-top: 20px !important;
        margin-bottom: 60px !important; /* フッターと被らないように下部に余白を確保 */
    }
    .tanaka-login-form-area p {
        font-size: 1.1rem !important;
        margin-bottom: 15px !important;
    }
    
    /* 入力欄（テキストボックス） */
    .tanaka-login-form-area input[type="text"] {
        font-size: 1.1rem !important;
        padding: 6px 12px !important;
        border: 1px solid #cccccc !important;
        border-radius: 6px !important;
        background-color: #ffffff !important;
    }
    
    /* ボタン */
    .tanaka-login-form-area input[type="submit"] {
        font-size: 1.1rem !important;
        padding: 6px 20px !important;
    }
    .tanaka-btn {
        display: inline-block !important;
        font-size: 1.1rem !important;
        padding: 6px 24px !important;
        color: currentColor !important;
        background-color: transparent !important;
        border: 2px solid currentColor !important;
        border-radius: 6px !important;
        cursor: pointer !important;
        transition: all 0.3s ease !important;
    }
    .tanaka-btn:hover {
        background-color: rgba(255, 255, 255, 0.2) !important;
    }

    /* ▼ フッターの見た目（強制的に最前面へ固定） */
    .tanaka-bg-slide footer {
        position: absolute !important;
        bottom: 20px !important;         /* 下からの位置 */
        left: 0 !important;
        width: 100% !important;
        text-align: center !important;
        background: transparent !important; /* 余計な背景色をクリア */
        margin: 0 !important;
        padding: 0 !important;
        font-size: 0.85rem !important;
        line-height: 1.5 !important;
        z-index: 9999 !important;         /* 確実に一番手前に出す */
    }
    /* 白っぽい背景画像でも文字が読めるように、黒い影を薄くつけます */
    .tanaka-bg-slide footer, 
    .tanaka-bg-slide footer a {
        color: #ffffff !important;
        text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.8) !important;
        text-decoration: none !important;
    }
    .tanaka-bg-slide footer a:hover {
        text-decoration: underline !important;
    }
</style>
</head>
<body>

<div class="tanaka-fixed-wrapper">

    <div id="tanaka-slide1" class="tanaka-bg-slide slide1">
        <h1>たなか<br>ちゃんねる</h1>
        <p>深淵をのぞくとき<br>深淵もまた、こちらをのぞいている。</p>
        
        <div class="tanaka-login-form-area">
            <% if(errorMsg != null){ %>
                <p class="err-text"><%= errorMsg %></p>
            <%} %>
            <p>あなたの固定ハンドルネームを決めてね！</p>
            <form action="Login" method="post">
                <label>コテハン：<input type="text" name="name" required placeholder="名前を入力してね"></label><br><br>
                <input type="submit" value="ログイン" class="tanaka-btn">
            </form>
        </div>
        
        <footer>
            <small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small><br>
            <span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
        </footer>
    </div>
    
    <div id="tanaka-slide2" class="tanaka-bg-slide slide2">
        <h1>たなか<br>ちゃんねる</h1>
        <p>諦めたら<br>そこで試合終了ですよ。</p>
        
        <div class="tanaka-login-form-area">
            <% if(errorMsg != null){ %>
                <p class="err-text"><%= errorMsg %></p>
            <%} %>
            <p>あなたの固定ハンドルネームを決めてね！</p>
            <form action="Login" method="post">
                <label>コテハン：<input type="text" name="name" required placeholder="名前を入力してね"></label><br><br>
                <input type="submit" value="ログイン" class="tanaka-btn">
            </form>
        </div>
        
        <footer>
            <small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small><br>
            <span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
        </footer>
    </div>
    
    <div id="tanaka-slide3" class="tanaka-bg-slide slide3">
        <h1>たなか<br>ちゃんねる</h1>
        <p>認めたくないものだな。<br>自分自身の、若さゆえの過ちというものを。</p>
        
        <div class="tanaka-login-form-area">
            <% if(errorMsg != null){ %>
                <p class="err-text"><%= errorMsg %></p>
            <%} %>
            <p>あなたの固定ハンドルネームを決めてね！</p>
            <form action="Login" method="post">
                <label>コテハン：<input type="text" name="name" required placeholder="名前を入力してね"></label><br><br>
                <input type="submit" value="ログイン" class="tanaka-btn">
            </form>
        </div>
        
        <footer>
            <small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small><br>
            <span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
        </footer>
    </div>

</div>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

<script>
$(document).ready(function() {
    var randomNumber = Math.floor(Math.random() * 3) + 1;
    $('#tanaka-slide' + randomNumber).addClass('active');
});
</script>

<script src="js/main.js"></script>
</body>
</html>