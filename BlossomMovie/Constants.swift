//
//  Constants.swift
//  BlossomMovie
//
//  Created by Admin on 29/12/25.
//

import Foundation
import SwiftUI

struct Constants {
    static let homeString = "Home"
    static let upComingString = "Upcoming"
    static let searchString = "Search"
    static let downloadString = "Download"
    
    static let playString = "Play"
    
    static let trendingMoviewString = "Trending Movies"
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movies"
    static let topRatedTVString = "Top Rated TV"
    
    static let homeIconString = "house"
    static let upComingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "arrow.down.to.line"
    
    static let testTitleURL = "https://image.tmdb.org/t/p/w500/nnl6OWkyPpuMm595hmAxNW3rZFn.jpg"
    static let testTitleURL2 = "https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg"
    static let testTitleURL3 = "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"

}

extension Text {
    func ghostButtonStyle() -> some View {
        self
            .frame(width: 100, height: 40)
            .foregroundStyle(.buttonText)
            .bold()
            .background{
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(.buttonBorder ,lineWidth: 5)
            }
    }
}
