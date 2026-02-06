//
//  ContentView.swift
//  iKid
//
//  Created by Hanna Pan on 2/5/26.
//

import SwiftUI

struct ContentView: View {
    let goodJokes = [
        (question: "Why was the computer cold?", punchline: "Because it left its Windows open!"),
        (question: "What do toilets do when they're embarrassed?", punchline: "They get a bit flush."),
        (question: "Do you want to hear a construction joke?", punchline: "Sorry, I’m still working on it.")
    ]
    
    let puns = [
        (question: "How does Moses make his coffee?", punchline: "Hebrews it!"),
        (question: "What did the cheese factory look like after it exploded in France?", punchline: "There was da-brie was everywhere."),
        (question: "I told my friend 10 jokes to make him laugh.", punchline: "Sadly, no pun in ten did.")
    ]
    
    let dadJokes = [
        (question: "What does a baby computer call his father?", punchline: "Data."),
        (question: "What did the blanket say when it fell off the bed?", punchline: "Oh, sheet."),
        (question: "Never date a tennis player.", punchline: "Love means nothing to them.")
    ]
    
    var body: some View {
        TabView {
            ViewJoke(title: "Good Jokes", jokes: goodJokes)
                .tabItem {
                    Label("Good", systemImage: "face.smiling")
                }
            
            ViewJoke(title: "Puns", jokes: puns)
                .tabItem {
                    Label("Pun", systemImage: "moon.zzz.fill")
                }
            
            ViewJoke(title: "Dad Jokes", jokes: dadJokes)
                .tabItem {
                    Label("Dad", systemImage: "mustache")
                }
        }
        
    }
}

#Preview {
    ContentView()
}
