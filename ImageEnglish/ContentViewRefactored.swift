//
//  ContentView — リファクタリング版
//
//  Before: ContentView.swift 2,380行 / 30個のコピペView
//  After : この1ファイル（約150行）
//
//  主な改善点:
//   - 30個の重複Viewを1個の汎用Viewに統合
//   - Word型で単語データをモデル化（カプセル化）
//   - 数珠つなぎNavigationLinkを撤廃しindex制御に変更
//   - マジックナンバー30を排除
//   - 状態管理をQuizSessionに集約
//

import SwiftUI
import AVFoundation

// MARK: - Model（単語を表現する値オブジェクト）
struct Word: Identifiable, Hashable {
    let id = UUID()
    let english: String
    let japanese: String
    
    // 画像名は英単語と同じ規約
    var imageName: String { english }
}

// MARK: - 単語データベース（1か所に集約）
enum WordBank {
    static let all: [Word] = [
        Word(english: "logistics",     japanese: "物流"),
        Word(english: "surge",         japanese: "急上昇"),
        Word(english: "applause",      japanese: "拍手"),
        Word(english: "drowsiness",    japanese: "眠気"),
        Word(english: "assortment",    japanese: "詰め合わせ"),
        Word(english: "precipitation", japanese: "降水量"),
        Word(english: "beneficiary",   japanese: "受取人"),
        Word(english: "drought",       japanese: "干ばつ"),
        Word(english: "suspension",    japanese: "一時停止"),
        Word(english: "outlay",        japanese: "支出"),
        Word(english: "clutter",       japanese: "散らかり"),
        Word(english: "descent",       japanese: "降下"),
        Word(english: "gateway",       japanese: "入り口"),
        Word(english: "heredity",      japanese: "遺伝"),
        Word(english: "myriad",        japanese: "無数"),
        Word(english: "rubble",        japanese: "残骸"),
        Word(english: "tag",           japanese: "札"),
        Word(english: "testimony",     japanese: "証言"),
        Word(english: "closure",       japanese: "閉鎖"),
        Word(english: "breadth",       japanese: "幅"),
        Word(english: "lighthouse",    japanese: "灯台"),
        Word(english: "timepiece",     japanese: "時計"),
        Word(english: "awning",        japanese: "日よけ"),
        Word(english: "disorder",      japanese: "病気"),
        Word(english: "gathering",     japanese: "集会"),
        Word(english: "drapery",       japanese: "カーテン"),
        Word(english: "vaccination",   japanese: "予防接種"),
        Word(english: "allergy",       japanese: "アレルギー"),
        Word(english: "cultivation",   japanese: "栽培"),
        Word(english: "photocopier",   japanese: "コピー機"),
    ]
}

// MARK: - 音声読み上げサービス（横断的関心事を1か所に）
final class SpeechService {
    private let synthesizer = AVSpeechSynthesizer()
    
    func speak(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synthesizer.speak(utterance)
    }
}

// MARK: - クイズセッション（学習状態の管理）
@MainActor
final class QuizSession: ObservableObject {
    @Published private(set) var missedWords: [Word] = []
    @Published private(set) var correctCount: Int = 0
    
    let words: [Word] = WordBank.all
    var total: Int { words.count }
    
    // 正解を記録
    func markCorrect() {
        correctCount += 1
    }
    
    // 不正解を記録
    func markMissed(_ word: Word) {
        missedWords.append(word)
    }
    
    // リセット
    func reset() {
        missedWords = []
        correctCount = 0
    }
}

// MARK: - 単語カードView（汎用的な1枚のカード）
struct WordCardView: View {
    let word: Word
    let onCorrect: () -> Void   // ○ボタン（正解）
    let onMissed: () -> Void    // ×ボタン（不正解）
    let speak: (String) -> Void
    
    @State private var showJapanese = false
    
    var body: some View {
        VStack(spacing: 48) {
            // 画像表示
            Image(word.imageName)
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語ボタン（タップで読み上げ＆日本語表示）
            Button(action: {
                speak(word.english)
                showJapanese = true
            }) {
                Text(word.english)
                    .font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing: 48) {
                // 日本語単語表示
                if showJapanese {
                    Text(word.japanese)
                        .font(.system(size: 50, weight: .black, design: .default))
                }
                
                // ×と○ボタン
                HStack(spacing: 70) {
                    // ×ボタン（覚えていない）
                    Button(action: onMissed) {
                        Image("cross")
                            .foregroundColor(.blue)
                    }
                    
                    // ○ボタン（覚えていた）
                    Button(action: onCorrect) {
                        Image("circle")
                            .foregroundColor(.red)
                    }
                }
            }
        }
        .padding()
        // 単語が変わったら日本語を隠す
        .onChange(of: word) { _ in
            showJapanese = false
        }
    }
}

// MARK: - クイズフローView（メイン画面）
struct ContentView: View {
    @StateObject private var session = QuizSession()
    private let speech = SpeechService()
    
    @State private var currentIndex = 0
    
    var body: some View {
        NavigationView {
            Group {
                if currentIndex < session.total {
                    // 単語カードを表示
                    let word = session.words[currentIndex]
                    WordCardView(
                        word: word,
                        onCorrect: {
                            session.markCorrect()
                            advance()
                        },
                        onMissed: {
                            session.markMissed(word)
                            advance()
                        },
                        speak: speech.speak
                    )
                } else {
                    // 結果画面を表示
                    ResultView(session: session, onRestart: restart)
                }
            }
            .navigationTitle("単語学習")
        }
    }
    
    private func advance() {
        currentIndex += 1
    }
    
    private func restart() {
        session.reset()
        currentIndex = 0
    }
}

// MARK: - 結果画面（旧 RecordedWordsView）
struct ResultView: View {
    @ObservedObject var session: QuizSession
    let onRestart: () -> Void
    
    var body: some View {
        VStack {
            // スコア表示
            HStack {
                Image(systemName: "laurel.leading")
                    .font(.system(size: 40, weight: .black))
                    .foregroundColor(.green)
                
                Text("Score: \(session.correctCount)/\(session.total)")
                    .font(.system(size: 30, weight: .black))
                
                Image(systemName: "laurel.trailing")
                    .font(.system(size: 40, weight: .black))
                    .foregroundColor(.green)
            }
            .padding()
            
            // 間違えた単語タイトル
            Text("Missed Words")
                .font(.system(size: 20, weight: .heavy))
                .foregroundColor(.red)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading)
            
            // 間違えた単語リスト
            List(session.missedWords) { word in
                HStack {
                    Text(word.english)
                        .font(.system(size: 16, weight: .medium))
                    Spacer()
                    Text(word.japanese)
                        .foregroundColor(.secondary)
                }
            }
            
            // もう一度ボタン
            Button(action: onRestart) {
                Text("もう一度")
                    .font(.headline)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
        }
        .navigationTitle("Recorded Words")
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
