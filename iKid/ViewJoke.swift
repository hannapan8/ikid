//
//  ViewJoke.swift
//  iKid
//
//  Created by Hanna Pan on 2/5/26.
//

import SwiftUI

struct ViewJoke: View {
    let title : String
    let jokes : [(question: String, punchline: String)]
    
    @State private var index = 0
    @State private var showPunchline = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    if (jokes.isEmpty) {
                        Text("No jokes yet! Come back soon for some good laughter :)")
                            .font(.title2)
                            .multilineTextAlignment(.center)

                    } else {
                        let currJoke = jokes[index]
                        Text(showPunchline ? currJoke.punchline : currJoke.question)
                            .font(showPunchline ? .headline : .title2)
                            .fontWeight(showPunchline ? .regular : .semibold)
                            .foregroundStyle(showPunchline ? .secondary : .primary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button("Next") {
//                            withAnimation() {
//                                if (jokes.isEmpty) {
//                                    return
//                                }
//                                if (showPunchline) {
//                                    index = (index + 1) % jokes.count
//                                    showPunchline = false
//                                } else {
//                                    showPunchline = true
//                                }
//                            }
                            if (jokes.isEmpty) {
                                return
                            }
                            if (showPunchline) {
                                index = (index + 1) % jokes.count
                                showPunchline = false
                            } else {
                                showPunchline = true
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .padding(.trailing, 28)
                        .padding(.bottom, 24)

                    }
                }
            }
        }
    }
}
