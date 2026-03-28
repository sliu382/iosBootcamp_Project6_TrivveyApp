//
//  QuestionView.swift
//  iOS_Bootcamp_Project6
//
//  Created by Siyu Liu on 3/27/26.
//

import SwiftUI

struct QuestionView: View {
    let question: Question
    @State private var selectedAnswer: String? = nil
    var body: some View {
        VStack (spacing:40) {
            Text(question.question)
                .font(.system(size:18, weight:.bold))
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity)
                .background(RoundedRectangle(cornerRadius:10)
                    .foregroundStyle(Color.gray.opacity(0.2))
                    .frame(width:380, height: 100))
                .padding(.horizontal)
            
            //Answers
            VStack (spacing: 20) {
                HStack{
                    answer(label:"A.", text: question.A)
                    answer(label:"B.", text: question.B)
                }
                .padding(.horizontal)
                
                HStack{
                    answer(label:"C.", text: question.C)
                    answer(label:"D.", text: question.D)
                }
                .padding(.horizontal)
            }
            
            if question.answer == selectedAnswer {
                Text("Correct!")
                    .foregroundStyle(Color.green)
                    .font(.system(size:20, weight:.bold))
            } else if selectedAnswer == nil {
            } else{
                Text("Try Again!")
                    .foregroundStyle(Color.red)
                    .font(.system(size:20, weight:.bold))
            }
            
        }
        
    }
        
        //function for each box
        func answer(label: String, text: String) -> some View {
            Button(action:{
                selectedAnswer = String(label[label.startIndex])
            }) {
                HStack{
                    Text(label)
                        .font(.system(size:24, weight:.bold))
                    Text(text)
                        .lineLimit(3)
                        .minimumScaleFactor(0.5)
                }
                .frame(maxWidth: .infinity, minHeight:80)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius:10)
                        .fill(Color.gray.opacity(0.2))
                        .stroke(Color.blue)
                )
            }
            .foregroundStyle(Color.black)
            
    }
}

#Preview {
    let question: Question = Question(question:"A flashing red traffic light signifies that a driver should do what?",A: "stop",B:"speed up",C: "proceed with caution", D:"honk the horn", answer: "A")
    QuestionView(question: question)
}
