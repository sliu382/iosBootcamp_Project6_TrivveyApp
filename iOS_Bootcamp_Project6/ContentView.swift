//
//  ContentView.swift
//  iOS_Bootcamp_Project6
//
//  Created by Siyu Liu on 3/27/26.
//

import SwiftUI

struct ContentView: View {
        // store questions
    @State private var questions: [Question] = []
    var body: some View {
        NavigationStack {
            List {
                // Add NavigationLink to QuestionView for each question
                ForEach(questions){ question in
                    NavigationLink {
                        QuestionView(question: question)
                    } label: {
                        Text(question.question)
                    }
                }
                
            }
            // Add navigationTitle
            .navigationTitle(Text("Trivvey"))
            // Add shuffle button in toolbar
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button{
                        questions.shuffle()
                    } label: {
                        Image(systemName: "shuffle")
                    }
                }
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            // decode the questions
            questions = try! JSONDecoder().decode([Question].self, from: data)
        }
    }
}

#Preview {
    ContentView()
}
