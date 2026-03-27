//
//  MoodView.swift
//  Moody
//
//  Created by Jazlaan Jamsheer on 26/03/2026.
//

import SwiftUI

struct MoodView: View {
    @State private var appear = false
    var body: some View {
        NavigationStack{
        ZStack{
            
            Color.bacground
                .ignoresSafeArea(edges: .all)
            
            VStack{
                

                Circle()
                    .fill(Color.FONT.opacity(0.15))
                    .frame(width: 120, height: 120)
                    .scaleEffect(appear ? 1.0 : 0.6)
                    .opacity(appear ? 1 : 0)
                    .overlay {
                        Text("🙂")
                            .font(.system(size: 60))
                            .scaleEffect(appear ? 1.0 : 0.6)
                    }
                    .onAppear {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.2)) {
                            appear = true
                        }
                    
                    }
                Text("HOW ARE YOU FEELING TODAY ?").font(.largeTitle)
                
                VStack(spacing:20){
                    NavigationLink(destination: HappyView()) {
                        Text("HAPPY")
                            .padding(16)
                            .frame(maxWidth: .infinity)
                            .background(Color.FONT)
                            .foregroundStyle(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .contentShape(Rectangle())
                            .padding(.top, 10)
                    }
                    NavigationLink(destination: SadView()) {
                        Text("SAD")
                            .padding(16)
                            .frame(maxWidth: .infinity)
                            .background(Color.FONT)
                            .foregroundStyle(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .contentShape(Rectangle())
                            .padding(.top, 10)
                    }
                    NavigationLink(destination: StressView()) {
                        Text("STRESSED")
                            .padding(16)
                            .frame(maxWidth: .infinity)
                            .background(Color.FONT)
                            .foregroundStyle(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .contentShape(Rectangle())
                            .padding(.top, 10)
                    }
                    NavigationLink(destination: AngryView()) {
                        Text("ANGRY")
                            .padding(16)
                            .frame(maxWidth: .infinity)
                            .background(Color.FONT)
                            .foregroundStyle(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .contentShape(Rectangle())
                            .padding(.top, 10)
                    }
                    NavigationLink(destination: TiredView()) {
                        Text("TIRED")
                            .padding(16)
                            .frame(maxWidth: .infinity)
                            .background(Color.FONT)
                            .foregroundStyle(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .contentShape(Rectangle())
                            .padding(.top, 10)
                    }
                    
                }
               
                    
                }.foregroundStyle(Color.FONT).padding(30).bold()
            }
        }
    }
   
}

#Preview {
    MoodView()
}
