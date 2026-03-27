//
//  HappyView.swift
//  Moody
//
//  Created by Jazlaan Jamsheer on 26/03/2026.
//

import SwiftUI
import AVFoundation

struct HappyView: View {
    @State private var quoteText: String = ""
    @State private var quoteAuthor: String = ""
    @State private var errorMessage: String = ""
    @State private var player: AVAudioPlayer?
    @State private var playing: Bool = true
    @State private var breathe = false
    var body: some View {
        ZStack{
            Color.happy
            .ignoresSafeArea()
            
            VStack{
                Text("YAY!  \(Data.name)").font(.largeTitle)
                Circle()
                    .fill(Color.FONT.opacity(0.15))
                    .frame(width: 120, height: 120)
                    .scaleEffect(breathe ? 1.05 : 0.95)
                    .opacity(breathe ? 1.0 : 0.9)
                    .animation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true), value: breathe)
                    .overlay {
                        Text("🙂")
                            .font(.system(size: 60))
                            .minimumScaleFactor(0.5)
                    }
                
                Spacer()
                GroupBox("A Qoute for \(Data.name)  "){
                    Text("\(quoteText)")
                }
                Spacer()
                GroupBox{
                    
                    Label("Now Playing",systemImage: "music.note").foregroundStyle(.pink).bold()
                    GroupBox{
                        HStack{
                            Image(systemName: "music.note")
                            
                            
                            Text("Happy Vibes").font(.title2).bold().padding(5)
                            Image(systemName: "music.note")
                        }.padding(1)
                        Button{
                            if !playing{playSound()}
                            else{stopSound()}
                        } label:{
                            if !playing{
                                Image(systemName: "play.circle.fill").padding(5).font(.title)}
                            else{
                                Image(systemName: "pause.circle.fill").padding(5).font(.title)
                            }
                        }
                    }
                }
                
            }.foregroundStyle(Color.FONT).padding(30).bold().padding()
        }.onAppear {
            Task {
                do {
                    let fetchedQuote = try await getQuote()
                    quoteText = fetchedQuote.author == nil ? "Error fetching quote " : "\(fetchedQuote.body) - \(fetchedQuote.author!)"
                    quoteAuthor = fetchedQuote.author ?? ""
                } catch {
                    print("Error fetching quote: \(error)")
                    quoteText = "Could not fetch quote "
                }
            }
                playSound()}
    }
    func playSound() {
           guard let url = Bundle.main.url(forResource: "Happy", withExtension: "mp3") else {
               print("File not found")
               return
           }

           do {
               player = try AVAudioPlayer(contentsOf: url)
               player?.numberOfLoops = -1
               player?.play()
               playing = true
           } catch {
               print("Error: \(error.localizedDescription)")
           }
       }
    func stopSound() {
        player?.stop()
        player = nil
        playing = false
    }
}

#Preview {
    HappyView()
}
