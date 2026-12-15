<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>さ よ な ら</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="ここにサイト説明を入れます">
<link rel="stylesheet" href="css/style.css">
<style>
    /* 1. ページ全体をスクロールしないように完全ロック */
    html, body {
        margin: 0 !important;
        padding: 0 !important;
        width: 100% !important;
        height: 100% !important;
        overflow: hidden !important;
    }

    /* 2. テンプレート本来のスライド枠（#mainimg）を、はみ出さない全画面に強制固定 */
    #mainimg {
        position: fixed !important; /* 画面に固定 */
        top: 0 !important;
        left: 0 !important;
        width: 100vw !important;
        height: 100vh !important;
        max-height: 100vh !important;
        margin: 0 !important;
        padding: 0 !important;
        overflow: hidden !important;
        box-sizing: border-box !important;
    }

    /* 3. テンプレート本来の各スライド（.slide）を綺麗に画面内に収め、少し上詰めにする */
    #mainimg .slide {
        position: absolute !important;
        top: 0 !important;
        left: 0 !important;
        width: 100% !important;
        height: 100% !important;
        
        display: flex !important;
        flex-direction: column !important;
        justify-content: flex-start !important; /* 文字を上詰めに並べる */
        align-items: center !important;
        text-align: center !important;
        
        /* 上に詰めるための隙間（8vh）と内側の余白。下部はフッター用に少し多めに確保 */
        padding: 8vh 20px 80px 20px !important; 
        box-sizing: border-box !important;
    }

    /* .slide の中にある、さらに文字を囲うdivも中央・上寄せにする */
    #mainimg .slide > div {
        display: flex !important;
        flex-direction: column !important;
        align-items: center !important;
        justify-content: flex-start !important;
    }

    /* 4. 文字サイズをおしゃれに画面内に収める微調整 */
    #mainimg .slide h1 {
        font-size: 3.2rem !important;
        font-weight: 900 !important;
        margin: 0 0 10px 0 !important;
        line-height: 1.2 !important;
        letter-spacing: 0.05em !important;
    }
    #mainimg .slide p {
        font-size: 1.2rem !important;
        margin: 0 0 25px 0 !important;
        line-height: 1.5 !important;
    }

    /* 5. 「トップへ」リンクボタンのデザイン */
    .tanaka-btn {
        display: inline-block !important;
        font-size: 1rem !important;
        padding: 8px 24px !important;
        text-decoration: none !important;
        border: 2px solid currentColor !important;
        border-radius: 6px !important;
        transition: all 0.3s ease !important;
    }
    .tanaka-btn:hover {
        background-color: rgba(255, 255, 255, 0.2) !important;
    }

    /* ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
       ▼ 追加：フッターを各スライドの最下部に固定するCSS
       ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ */
    #mainimg .slide footer {
        position: absolute !important;
        bottom: 20px !important;         /* 画面下からの余白 */
        left: 0 !important;
        width: 100% !important;
        text-align: center !important;
        background: transparent !important;
        margin: 0 !important;
        padding: 0 !important;
        font-size: 0.85rem !important;
        line-height: 1.5 !important;
        z-index: 9999 !important;         /* 確実に手前に表示 */
    }
    /* 背景画像に文字が埋もれないように白文字＋影を設定 */
    #mainimg .slide footer, 
    #mainimg .slide footer a {
        color: #ffffff !important;
        text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.8) !important;
        text-decoration: none !important;
    }
    #mainimg .slide footer a:hover {
        text-decoration: underline !important;
    }
</style>
</head>
<body>

<aside id="mainimg">

    <div class="slide slide1">
        <div>
            <h1>たなか<br>ちゃんねる</h1>
            <p>ログアウトしました。<br>またきてね。</p>
            <a href="index.jsp" class="tanaka-btn">トップへ</a>
        </div>
        <footer>
            <small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small><br>
            <span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
        </footer>
    </div>

    <div class="slide slide2">
        <div>
            <h1>たなか<br>ちゃんねる</h1>
            <p>ログアウトしました。<br>またのお越しをお待ちしております。</p>
            <a href="index.jsp" class="tanaka-btn">トップへ</a>
        </div>
        <footer>
            <small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small><br>
            <span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
        </footer>
    </div>

    <div class="slide slide3">
        <div>
            <h1>たなか<br>ちゃんねる</h1>
            <p>ログアウトしました。<br>月夜ばかりと思うなよ。</p>
            <a href="index.jsp" class="tanaka-btn">トップへ</a>
        </div>
        <footer>
            <small>Copyright&copy; <a href="index.jsp">たなかちゃんねる</a> All Rights Reserved.</small><br>
            <span class="pr"><a href="https://template-party.com/" target="_blank">《Web Design:Template-Party》</a></span>
        </footer>
    </div>

</aside>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/protonet-jquery.inview/1.1.2/jquery.inview.min.js"></script>
<script src="js/jquery.inview_set.js"></script>
<script src="js/main.js"></script> 
</body>
</html>