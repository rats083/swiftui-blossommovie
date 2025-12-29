//
//  HorizontalListView.swift
//  BlossomMovie
//
//  Created by Admin on 29/12/25.
//

import SwiftUI

struct HorizontalListView: View {
    let headerTitle: String
    let titles = [Constants.testTitleURL, Constants.testTitleURL2, Constants.testTitleURL3]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(headerTitle)
                .font(.headline)
            ScrollView(.horizontal) {
                LazyHStack{
                    ForEach(titles, id: \.self) { title in
                        AsyncImage(url: URL(string: title)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 200)
                    }
                }
            }
        }
        .frame(height: 250)
        .padding(10)
    }
}

#Preview {
    HorizontalListView(headerTitle: Constants.trendingMoviewString)
}
