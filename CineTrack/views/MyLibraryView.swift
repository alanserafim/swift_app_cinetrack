//
//  MyLibraryView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI

struct MyLibraryView: View {
    var body: some View {
        VStack {
            Text("Sua biblioteca do Core Data")
                .font(.headline)
                .foregroundColor(.secondary)
        }
        .navigationTitle("Minha Lista")
    }
}
