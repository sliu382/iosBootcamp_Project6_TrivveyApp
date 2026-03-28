//
//  Question.swift
//  iOS_Bootcamp_Project6
//
//  Created by Siyu Liu on 3/27/26.
//

import SwiftUI

struct Question: Identifiable, Codable {
    let id = UUID()
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
}
