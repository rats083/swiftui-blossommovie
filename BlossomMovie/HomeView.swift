//
//  HomeView.swift
//  BlossomMovie
//
//  Created by Admin on 29/12/25.
//

import SwiftUI

struct HomeView: View {
    var heroTitle: String = Constants.testTitleURL
      
    
    var body: some View {
        GeometryReader { geo in
            ScrollView {
                LazyVStack(spacing: 0) {
                    AsyncImage(url: URL(string: heroTitle)){ image in
                        image
                            .resizable()
                            .scaledToFit()
                            .overlay {
                                LinearGradient(
                                    stops: [
                                        Gradient.Stop(color: .clear, location: 0.8),
                                        Gradient.Stop(color: .gradient, location: 1.0),
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom)
                            }
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: geo.size.width, height: geo.size.height * 0.85)
                    
                    HStack {
                        Button {
                            
                        } label: {
                            Text(Constants.playString)
                                .ghostButtonStyle()
                        }
                        Button {
                            
                        } label: {
                            Text(Constants.downloadString)
                                .ghostButtonStyle()
                        }
                    }
                    .padding()
                    
                    HorizontalListView(headerTitle: Constants.topRatedMovieString)
                    HorizontalListView(headerTitle: Constants.trendingTVString)
                    HorizontalListView(headerTitle: Constants.topRatedMovieString)
                    HorizontalListView(headerTitle: Constants.topRatedTVString)
                    
                    
                }
                
            }
        }
    }
}
 
#Preview {
    HomeView()
}
