スレッド型掲示板アプリ（チーム開発）

職業訓練校のチーム演習（Java / MySQL）で制作した、2ちゃんねる風のスレッド型掲示板Webアプリケーションです。
スレッドの作成・一覧表示と、各スレッドへのレス投稿・表示機能を備えています。

 画面イメージ
<img width="1192" height="566" alt="画像1" src="https://github.com/user-attachments/assets/466c7b9f-4904-4f26-b432-9b8f1f737abc" />
<img width="1130" height="506" alt="画像4" src="https://github.com/user-attachments/assets/6fccc746-9f7c-40c0-bcd5-b921bf2e0109" />
<img width="1139" height="515" alt="画像5" src="https://github.com/user-attachments/assets/9a7be6e7-8f3e-44ad-9628-67ddb2f76a7f" />
<img width="1130" height="534" alt="画像6" src="https://github.com/user-attachments/assets/4ceeb0c8-600b-4f05-ab14-0e56f09cc057" />
<img width="1120" height="509" alt="画像7" src="https://github.com/user-attachments/assets/3d371171-ce6e-47bb-b792-8e4a81e14b6e" />

 開発体制・担当範囲
- 開発体制：チーム開発（3名 / 制作期間：約3日）
- 私の担当範囲：
  - modelクラスの作成
  - DAOクラスの作成（MySQLとのデータベース連携処理）
  - 発表用パワーポイント資料の作成
  - 全体のコード・記述ミスの確認（全体チェック）

 使用技術
- **バックエンド**：Java 21（Servlet / JSP / MVCモデル / DAOパターン）
- **データベース**：MySQL 8.4（JDBC）
- **フロントエンド**：HTML5 / CSS3 / JavaScript
- **開発環境・ツール**：Eclipse / Apache Tomcat / Git・GitHub

 主な機能
- スレッドの新規作成・一覧表示機能
- 各スレッドへのレス（ユーザー名・本文など）の投稿・一覧表示機能

 データベース構成（テーブル設計）
- `thread` テーブル
  - `threadid`：スレッドID(主キー・自動採番)
  - `title`：スレッドタイトル
- `res` テーブル
  - `id`：レスID(主キー・自動採番)
  - `threadid`：`thread` テーブルと紐づくスレッドID(thread・threadidを参照する外部キー)
  - `username`：投稿者名
  - `text`：レス本文

 工夫した点・苦労した点
- スレッドとレスの紐づけ・DB連携： `threadid` を軸にスレッドとレスを関連づけるデータ構造と、DAOによるSQL実行処理を実装しました。
- 品質確認と発表資料の作成： チーム全体の記述ミス・不具合の洗い出しを行うとともに、アプリの仕組みや特徴が伝わるよう発表用スライドにまとめました。
