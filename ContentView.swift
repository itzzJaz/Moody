//
//  ContentView.swift
//  Moody
//
//  Created by Jazlaan Jamsheer on 26/03/2026.
//

import SwiftUI

struct ContentView: View {
    @AppStorage(UserData.usernameKey) var username: String = "" 
    @State var Debug_mode = false

    var body: some View {
        VStack {
            if Debug_mode && username != "" {
                Button("Clear") {
                    if let appDomain = Bundle.main.bundleIdentifier {
                        UserDefaults.standard.removePersistentDomain(forName: appDomain)
                    }
                    print(username == "" ? "Empty" : username)
                }
            }

            if username == "" {
                Onboarding(username: $username)
            } else {
                MoodView()
            }
        }
    }
}

#Preview {
    ContentView()
}
struct Onboarding: View {
    @Binding var username: String
    @State var name: String = ""

    var body: some View {
        ZStack{
            Color.bacground.ignoresSafeArea()

            VStack{
                Text("First Let Us Know ").font(Font.largeTitle.bold())
                Text("Your Name").font(Font.largeTitle.bold())
                
                Circle()
                    .fill(Color.FONT.opacity(0.15))
                    .frame(width: 120, height: 120)
                    .overlay {
                        Image(systemName: "figure.wave")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                            .foregroundStyle(Color.FONT)
                        
                        
                    }


                Spacer()

                TextField("What is your name", text: $name)
                    .padding(10)
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.FONT, lineWidth: 3.5))

                Button(action: {
                    sync1()
                }) {
                    Image(systemName: "arrow.right")
                        .padding(16)
                        .frame(maxWidth: .infinity)
                }
                .background(Color.FONT)
                .foregroundStyle(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.top, 10)

                Spacer()
                Spacer()
            }.padding()
        }.foregroundStyle(Color.FONT)
    }

    func sync1() {
        print("TAP")
        print(name)
        username = name 
    }
}
