import SwiftUI
import AVFoundation

struct ContentView: View {
    @State private var recordedWords: [String] = []  // 録音した単語の配列
    @State private var navigationTag: Int? = nil     // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @State private var circleButtonCount: Int = 0 // 追加：circleボタンが押された回数を記録

    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        NavigationView {
            VStack  {  //縦に積む
                // 画像表示
                Image("logistics")
                    .resizable()
                    .frame(width: 400, height: 400)
                
                // 英語単語表示
                Button(action: {
                    speak(word: "logistics")
                    showJapaneseWord = true // 日本語の表示を有効化
                    //                  showImage = true // 画像の表示を有効化
                    
                }) {
                    Text("logistics").font(.system(size: 55, weight: .black, design: .default))
                }
                
                VStack(spacing : 48.0){
                    // 日本語単語表示
                    if showJapaneseWord {
                        Text("物流").font(.system(size: 50, weight: .black, design: .default))
                    }
                    
                    HStack (spacing : 70){
                        // crossボタン
                        Button (action: {
                            self.recordedWords.append("logistics")
                            navigationTag = 1
                        }, label: {
                            Image("cross")
                                .foregroundColor(Color.blue)
                        })
                        
                        // circleボタン
                        Button(action: {
                            navigationTag = 2
                            circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす

                        }, label:  {
                            Image("circle")
                                .foregroundColor(Color.red)
                        })
                    }
                }
                
                // SurgeViewへのナビゲーションリンク
                NavigationLink(destination: SurgeView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                    EmptyView()
                }
                
                NavigationLink(destination: SurgeView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) { // 修正：circleボタンの押された回数を渡す
                    EmptyView()
                }
            }
            .padding()
        }
    }
}

struct SurgeView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録


    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("surge")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "surge")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("surge").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("急上昇").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("surge")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす

                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            
            // applauseViewへのナビゲーションリンク
            NavigationLink(destination: applauseView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: applauseView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct applauseView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録

    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("applause")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "applause")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("applause").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("拍手").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("applause")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす

                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // drowsinessViewへのナビゲーションリンク
            NavigationLink(destination: drowsinessView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: drowsinessView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct drowsinessView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録

    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("drowsiness")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "drowsiness")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("drowsiness").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("眠気").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("drowsiness")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす

                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // assortmentViewへのナビゲーションリンク
            NavigationLink(destination: assortmentView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: assortmentView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct assortmentView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録

    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("assortment")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "assortment")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("assortment").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("詰め合わせ").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("assortment")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす

                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            

            // precipitationViewへのナビゲーションリンク
            NavigationLink(destination: precipitationView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: precipitationView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
            
        }
        .padding()
    }
}

struct precipitationView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("precipitation")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "precipitation")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("precipitation").font(.system(size: 50, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("降水量").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("precipitation")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // droughtViewへのナビゲーションリンク
            NavigationLink(destination: beneficiaryView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: beneficiaryView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct beneficiaryView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("beneficiary")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "beneficiary")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("beneficiary").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("受取人").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("beneficiary")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // assortmentViewへのナビゲーションリンク
            NavigationLink(destination: droughtView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: droughtView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct droughtView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("drought")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "drought")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("drought").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("干ばつ").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("drought")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // suspensionViewへのナビゲーションリンク
            NavigationLink(destination: suspensionView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: suspensionView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct suspensionView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("suspension")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "suspension")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("suspension").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("一時停止").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("suspension")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // outlayへのナビゲーションリンク
            NavigationLink(destination: outlayView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: outlayView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}


struct outlayView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("outlay")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "outlay")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("outlay").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("支出").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("outlay")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // clutterViewへのナビゲーションリンク
            NavigationLink(destination: clutterView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: clutterView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct clutterView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("clutter")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "clutter")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("clutter").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("散らかり").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("clutter")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // descentViewへのナビゲーションリンク
            NavigationLink(destination: descentView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: descentView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct descentView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("descent")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "descent")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("descent").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("降下").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("descent")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // getewayViewへのナビゲーションリンク
            NavigationLink(destination: gatewayView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: gatewayView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct gatewayView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("gateway")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "gateway")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("gateway").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("入り口").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("gateway")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // heredityViewへのナビゲーションリンク
            NavigationLink(destination: heredityView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: heredityView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct heredityView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("heredity")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "heredity")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("heredity").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("遺伝").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("heredity")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // assortmentViewへのナビゲーションリンク
            NavigationLink(destination: myriadView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: myriadView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct myriadView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("myriad")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "myriad")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("myriad").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("無数").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("myriad")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // rubbleViewへのナビゲーションリンク
            NavigationLink(destination: rubbleView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: rubbleView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct rubbleView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("rubble")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "rubble")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("rubble").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("残骸").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("rubble")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // tagViewへのナビゲーションリンク
            NavigationLink(destination: tagView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: tagView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}



struct tagView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("tag")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "tag")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("tag").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("札").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("tag")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // testimonyViewへのナビゲーションリンク
            NavigationLink(destination: testimonyView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: testimonyView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct testimonyView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("testimony")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "testimony")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("testimony").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("証言").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("testimony")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // closureViewへのナビゲーションリンク
            NavigationLink(destination: closureView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: closureView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct closureView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("closure")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "closure")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("closure").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("閉鎖").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("closure")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // breadthViewへのナビゲーションリンク
            NavigationLink(destination: breadthView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: breadthView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct breadthView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("breadth")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "breadth")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("breadth").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("幅").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("breadth")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // lighthouseViewへのナビゲーションリンク
            NavigationLink(destination: lighthouseView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: lighthouseView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct lighthouseView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("lighthouse")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "lighthouse")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("lighthouse").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("灯台").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("lighthouse")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // timepieceViewへのナビゲーションリンク
            NavigationLink(destination: timepieceView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: timepieceView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}



struct timepieceView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("timepiece")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "timepiece")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("timepiece").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("時計").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("timepiece")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // awningViewへのナビゲーションリンク
            NavigationLink(destination: awningView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: awningView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct awningView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("awning")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "awning")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("awning").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("日よけ").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("awningView")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // assortmentViewへのナビゲーションリンク
            NavigationLink(destination: disorderView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: disorderView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct disorderView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("disorder")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "disorder")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("disorder").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("病気").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("disorder")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // gatheringViewへのナビゲーションリンク
            NavigationLink(destination: gatheringView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: gatheringView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct gatheringView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("gathering")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "gathering")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("gathering").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("集会").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("gathering")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // draperyViewへのナビゲーションリンク
            NavigationLink(destination: draperyView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: draperyView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct draperyView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("drapery")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "drapery")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("drapery").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("カーテン").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("drapery")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // vaccinationViewへのナビゲーションリンク
            NavigationLink(destination: vaccinationView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: vaccinationView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct vaccinationView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("vaccination")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "vaccination")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("vaccination").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("予防接種").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("vaccination")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // cultivationViewへのナビゲーションリンク
            NavigationLink(destination: allergyView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: allergyView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct allergyView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("allergy")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "allergy")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("allergy").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("アレルギー").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("allergy")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // assortmentViewへのナビゲーションリンク
            NavigationLink(destination: cultivationView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: cultivationView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct cultivationView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("cultivation")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "cultivation")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("cultivation").font(.system(size: 55, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("栽培").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("cultivation")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
            // photocopierViewへのナビゲーションリンク
            NavigationLink(destination: photocopierView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: photocopierView(recordedWords: $recordedWords, circleButtonCount: $circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct photocopierView: View {
    @Binding var recordedWords: [String]  // 録音した単語の配列
    @State private var navigationTag: Int? = nil  // ナビゲーションのタグ
    @State private var showJapaneseWord: Bool = false // 日本語の表示を制御する変数を追加
    //  @State private var showImage: Bool = false // 画像の表示を制御する変数
    @Binding var circleButtonCount: Int // 追加：circleボタンが押された回数を記録
    
    
    
    let synth = AVSpeechSynthesizer() //ここに追加
    
    
    // テキストを読み上げる関数
    func speak(word: String) {
        let utterance = AVSpeechUtterance(string: word)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }
    
    var body: some View {
        VStack  {
            // 画像表示
            Image("photocopier")
                .resizable()
                .frame(width: 400, height: 400)
            
            // 英語単語表示
            Button(action: {
                speak(word: "photocopier")
                showJapaneseWord = true // 日本語の表示を有効化
                //              showImage = true // 画像の表示を有効化
                
            }) {
                Text("photocopier").font(.system(size: 50, weight: .black, design: .default))
            }
            
            VStack(spacing : 48.0){
                // 日本語単語表示
                if showJapaneseWord {
                    Text("コピー機").font(.system(size: 50, weight: .black, design: .default))
                }
                
                HStack (spacing : 70){
                    // crossボタン
                    Button (action: {
                        self.recordedWords.append("photocopier")
                        navigationTag = 1
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    // circleボタン
                    Button(action: {
                        navigationTag = 2
                        circleButtonCount += 1 // 追加：circleボタンが押されたらカウントを増やす
                        
                    }, label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
            
//             RecordedWordsViewへのナビゲーションリンク
            NavigationLink(destination: RecordedWordsView(words: recordedWords, circleButtonCount: circleButtonCount), tag: 1, selection: $navigationTag) {
                EmptyView()
            }
            
            NavigationLink(destination: RecordedWordsView(words: recordedWords, circleButtonCount: circleButtonCount), tag: 2, selection: $navigationTag) {
                EmptyView()
            }
        }
        .padding()
    }
}

struct RecordedWordsView: View {
    var words: [String]  // 表示する単語の配列
    var circleButtonCount: Int // 追加：circleボタンが押された回数を表示するための変数

    
    var body: some View {
        VStack{
            HStack{
                Image(systemName: "laurel.leading")
                    .font(.system(size: 40, weight: .black, design: .default))
                    .foregroundColor(.green)

                    
                
                Text("Score: \(circleButtonCount)/30") // 追加：circleボタンが押された回数を表示するテキスト
                    .font(.system(size: 30, weight: .black, design: .default)) // フォントスタイルを設定
                
                Image(systemName: "laurel.trailing")
                    .font(.system(size: 40, weight: .black, design: .default))
                    .foregroundColor(.green)

            }
            
            
                .padding() // パディングを追加
                .padding() // パディングを追加

            
            Text("  Missed Words")
                .font(.system(size: 20, weight: .heavy, design: .default)) // フォントスタイルを設定
                .foregroundColor(Color.red)
                .frame(maxWidth: .infinity, alignment: .leading)

            // 単語をリスト表示する
            List {
                
                // 追加：circleボタンが押された回数を表示するテキスト
                ForEach(words, id: \.self) { word in
                    Text(word)
                }
            }
        }
        .navigationTitle("Recorded Words")

    }
}



//右側に結果を表示
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
