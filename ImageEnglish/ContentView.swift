//
//  ImageEnglish — リファクタリング版
//
//  Before: ContentView.swift 2,380行 / 30個のコピペView
//  After : この1ファイル（約150行）
//
//  対応する本書の章:
//   - 第11章 名前設計（連番命名・目的駆動命名）
//   - 第3章  カプセル化 / 値オブジェクト（Wordモデル）
//   - 第6,7章 関心の分離 / 神クラスの分割
//   - 第1章  データクラスの弊害（生焼けオブジェクト）
//

import SwiftUI
import AVFoundation

// MARK: - Model（第3章 値オブジェクト / 第14章 モデリング）
// 「英単語」という業務上の概念を、データとして1つの型にまとめる。
// imageName / meaning をバラバラの文字列で持ち回らない。
struct Word: Identifiable, Hashable {
    let id = UUID()
    let english: String   // 例: "logistics"
    let japanese: String  // 例: "物流"

    // 画像アセット名は英単語名と一致する規約なので、englishから導出する。
    // → 「アクセス連鎖」や手書きの取り違えを防ぐ（第5章 / 第10章マジックナンバー回避）。
    var imageName: String { english }
}

// MARK: - 単語データ（1か所に集約。仕様変更時の修正漏れを防ぐ＝第1章）
enum WordBank {
    static let all: [Word] = [
        Word(english: "logistics",     japanese: "物流"),
        Word(english: "surge",         japanese: "急上昇"),
        Word(english: "applause",      japanese: "拍手"),
        Word(english: "drowsiness",    japanese: "眠気"),
        Word(english: "assortment",    japanese: "詰め合わせ"),
        Word(english: "precipitation", japanese: "降水"),
        Word(english: "beneficiary",   japanese: "受益者"),
        Word(english: "drought",       japanese: "干ばつ"),
        Word(english: "suspension",    japanese: "一時停止"),
        Word(english: "outlay",        japanese: "支出"),
        Word(english: "clutter",       japanese: "散らかり"),
        Word(english: "descent",       japanese: "下降"),
        Word(english: "gateway",       japanese: "玄関口"),
        Word(english: "heredity",      japanese: "遺伝"),
        Word(english: "myriad",        japanese: "無数"),
        Word(english: "rubble",        japanese: "瓦礫"),
        Word(english: "tag",           japanese: "札"),
        Word(english: "testimony",     japanese: "証言"),
        Word(english: "closure",       japanese: "閉鎖"),
        Word(english: "breadth",       japanese: "幅"),
        Word(english: "lighthouse",    japanese: "灯台"),
        Word(english: "timepiece",     japanese: "時計"),
        Word(english: "awning",        japanese: "日よけ"),
        Word(english: "disorder",      japanese: "混乱"),
        Word(english: "gathering",     japanese: "集まり"),
        Word(english: "drapery",       japanese: "カーテン"),
        Word(english: "vaccination",   japanese: "予防接種"),
        Word(english: "allergy",       japanese: "アレルギー"),
        Word(english: "cultivation",   japanese: "栽培"),
        Word(english: "photocopier",   japanese: "コピー機"),
    ]
}

// MARK: - 読み上げ（第5,7章 横断的関心事を1か所に。30回コピペしない）
// 「尋ねるな、命じろ」(第13章)：呼び出し側は speak(_:) と命じるだけ。
final class SpeechService {
    private let synthesizer = AVSpeechSynthesizer()

    func speak(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synthesizer.speak(utterance)
    }
}

// MARK: - 学習の状態（第3,4章 状態を正しく変更するメソッドに閉じ込める）
// @State を30個のView間で Binding で引き回す代わりに、1つの状態オブジェクトへ。
@MainActor
final class QuizSession: ObservableObject {
    @Published private(set) var missedWords: [Word] = []
    @Published private(set) var correctCount: Int = 0

    let words: [Word] = WordBank.all
    var total: Int { words.count }

    // 状態変更は専用メソッド経由のみ（外部から配列を直接いじらせない＝カプセル化）
    func markCorrect() { correctCount += 1 }
    func markMissed(_ word: Word) { missedWords.append(word) }
    func reset() { missedWords = []; correctCount = 0 }
}

// MARK: - 1単語を表示する“汎用”View（30個のViewを1個に統合＝第7章 DRY）
struct WordCardView: View {
    let word: Word
    let onCorrect: () -> Void   // ○ボタン：覚えていた
    let onMissed: () -> Void    // ×ボタン：覚えていない
    let speak: (String) -> Void

    @State private var isJapaneseShown = false

    var body: some View {
        VStack(spacing: 24) {
            Image(word.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 400)

            Button {
                speak(word.english)
                isJapaneseShown = true
            } label: {
                Text(word.english)
                    .font(.system(size: 55, weight: .black))
            }

            if isJapaneseShown {
                Text(word.japanese)
                    .font(.system(size: 50, weight: .black))
            }

            HStack(spacing: 70) {
                Button { onMissed() } label: {
                    Image(systemName: "xmark.circle").foregroundColor(.blue)
                }
                Button { onCorrect() } label: {
                    Image(systemName: "circle").foregroundColor(.red)
                }
            }
        }
        .padding()
        .onChange(of: word) { _ in isJapaneseShown = false } // 次の単語で日本語を隠す
    }
}

// MARK: - 出題フロー（数珠つなぎNavigationLinkを撤廃。indexで進める）
struct QuizFlowView: View {
    @StateObject private var session = QuizSession()
    private let speech = SpeechService()
    @State private var index = 0

    var body: some View {
        NavigationStack {
            Group {
                if index < session.total {
                    let word = session.words[index]
                    WordCardView(
                        word: word,
                        onCorrect: { session.markCorrect(); advance() },
                        onMissed:  { session.markMissed(word); advance() },
                        speak: speech.speak
                    )
                } else {
                    ResultView(session: session) { restart() }
                }
            }
            .navigationTitle("ImageEnglish")
        }
    }

    private func advance() { index += 1 }
    private func restart() { session.reset(); index = 0 }
}

// MARK: - 結果画面（旧 RecordedWordsView。マジックナンバー30を排除）
struct ResultView: View {
    @ObservedObject var session: QuizSession
    let onRestart: () -> Void

    var body: some View {
        VStack {
            HStack {
                Image(systemName: "laurel.leading")
                    .font(.system(size: 40, weight: .black)).foregroundColor(.green)
                Text("Score: \(session.correctCount)/\(session.total)")
                    .font(.system(size: 30, weight: .black))
                Image(systemName: "laurel.trailing")
                    .font(.system(size: 40, weight: .black)).foregroundColor(.green)
            }
            .padding()

            Text("Missed Words")
                .font(.system(size: 20, weight: .heavy))
                .foregroundColor(.red)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading)

            List(session.missedWords) { word in
                HStack {
                    Text(word.english)
                    Spacer()
                    Text(word.japanese).foregroundColor(.secondary)
                }
            }

            Button("もう一度", action: onRestart)
                .font(.headline)
                .padding()
        }
    }
}

#Preview {
    QuizFlowView()
}
