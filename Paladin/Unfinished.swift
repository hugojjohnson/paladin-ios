//
//  Unfinished.swift
//  Paladin
//
//  Created by Hugo Johnson on 24/8/2025.
//

import SwiftUI

struct UnfinishedView: View {
    let data: ServerResult

    var body: some View {
        VStack {
            Text("✅ Success!")
                .font(.title)
                .padding()
            Text(data.fact)
                .padding()
            Text("Length: \(data.length)")
                .foregroundColor(.gray)
        }
    }
}
