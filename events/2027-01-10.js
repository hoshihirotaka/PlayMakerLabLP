// 2026-12-02 本人：1/10（日）路地裏。時間割は基本いつもの日曜（12/6）と同じ。大人向けは当分路地裏だけ。
// お題は「初夢の迷路」（E0-10・2026-12-02 確定）。だるまさんがころんだで迷路を抜ける。説明文に「ベッドで眠る」は書かない（世界観は教材で決める）。
// ①の子ども向けAIは 1/10 から新しい中身（E1-00「AIでゲームを作る体験」・50分・保護者の方の相談つき・2,000円のまま）。題名・説明に「DreamCore」を出さない。
// Doorkeeperは2026-12-03に作成・同日公開（④大人向けは2026-12-06に公開）。
//   Roblox:   https://gameschool.doorkeeper.jp/events/200816（イベント側の doorkeeperUrl）
//   AI体験:   https://gameschool.doorkeeper.jp/events/200815（①の枠）
//   大人向け: https://gameschool.doorkeeper.jp/events/200817（④の枠の doorkeeperUrl＝adults.html の申込先）
// ④はスマホだけでも受けられる（2026-12-06 本人）→ bringLabel で「スマホ・PC持参」と出す。
// 開催ページは開催の4〜5週間前に出す（MONTHLY-ANNOUNCE.md・2026-12-03 本人）。
//
// ⚠️ trialPrice を付けないこと（10月からの正規価格）。定員は各回4名（2026-12-03 本人）。
(window.EVENTS = window.EVENTS || []).push({
  id: "2027-01-10",
  date: "2027年1月10日（日）",
  datetime: "2027年1月10日(日) 11:00-17:00",
  location: "路地裏GarageMarket",
  area: "埼玉・南与野",
  address: "〒338-0013 埼玉県さいたま市中央区鈴谷7丁目7-3",
  access: "最寄駅: 南与野駅（徒歩16分）／与野本町駅から徒歩14分（ほぼ2駅の中間）",
  target: "①: 小学生（保護者の方とご一緒に） / ②③: 小学1年生〜高校生（保護者参加OK、小学生は同伴推奨） / ④: 大人の方向け（保護者参加OK）",
  capacity: "①②③各回4名 / ④大人向けAI講座 8名（予約優先）",
  equipment: "パソコン持参大歓迎（会場でも用意あり）",
  doorkeeperUrl: "https://gameschool.doorkeeper.jp/events/200816",
  note: "④大人向けAI講座は保護者様ご自身向けの<strong>別イベント</strong>です（<a href=\"https://gameschool.doorkeeper.jp/events/200817\" target=\"_blank\" rel=\"noreferrer\">お申し込みはこちら</a>）。お子様の回が終わったあとの時間帯なので、そのままご受講いただけます。<br />①AIでゲームを作る体験は、キーボードや声でAIにお願いしてゲームを作る回です。後半は保護者の方と、お子さんとAIの付き合い方をご相談いただけます。<strong>こちらも別のお申し込みになります。</strong><br />②③は同じ内容です。ご都合のよいほうをお選びください。",
  timetable: [
    // ①は別のDoorkeeperイベント。枠に doorkeeperUrl があるので、枠の中に「この体験に申し込む」リンクが出る
    { time: "11:00-11:50", label: "①AIコース", course: "ai-game", level: "beginner", title: "AIでゲームを作る体験", description: "キーボードや声でAIにお願いして、ゲームを作ります。後半は保護者の方と、お子さんとAIの付き合い方をご相談いただけます。", separateBooking: true, doorkeeperUrl: "https://gameschool.doorkeeper.jp/events/200815", price: "2,000円" },
    { time: "11:50-12:00", label: "設営・入れ替え" },
    { time: "12:00-13:00", label: "②Robloxコース", course: "roblox", level: "beginner", title: "はじめてのRobloxゲーム制作", description: "だるまのおばけに見つからないように迷路を抜ける、お正月のゲームを作ります。ルールはだるまさんがころんだ。", price: "3,000円" },
    { time: "13:00-13:20", label: "延長タイム・親御様個別相談" },
    { time: "13:20-14:20", label: "休憩" },
    { time: "14:20-15:20", label: "③Robloxコース", course: "roblox", level: "beginner", title: "はじめてのRobloxゲーム制作", description: "だるまのおばけに見つからないように迷路を抜ける、お正月のゲームを作ります。ルールはだるまさんがころんだ。", price: "3,000円" },
    { time: "15:20-15:40", label: "延長タイム・親御様個別相談" },
    { time: "15:40-16:00", label: "設営・入れ替え" },
    // 大人向けは price を使わず label 内に金額を書く（バッジを付けないため）。audience:"adult" は adults.html が拾うための印。
    // 大人向けは「講座」（コースと書かない・2026-09-09）。
    {
      time: "16:00-17:00",
      label: "④大人向けAI講座　スマホ・PC持参 2,900円 / PCレンタル付き 3,500円",
      audience: "adult",
      title: "Muse入門：AIエージェントを使いこなそう",
      description: "GmailやGoogleカレンダーとつないで、メールや予定のチェックをAIに任せます。決まった時間にAIが自分から要約を届けてくれる設定まで。スマホだけでも受けられます。",
      adultPrice: "2,900円 ／ PCレンタル付き 3,500円",
      bringLabel: "スマホ・PC持参",
      doorkeeperUrl: "https://gameschool.doorkeeper.jp/events/200817"
    }
  ]
});
