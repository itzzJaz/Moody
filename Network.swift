//
//  Network.swift
//  Moody
//
//  Created by Jazlaan Jamsheer on 26/03/2026.
//

import Foundation

struct QuoteResponse: Codable {
    let quote: Quote
}

struct Quote: Codable {
    let body: String
    let author: String?
}


func getQuote() async throws -> Quote {
    let endpoint = "https://favqs.com/api/qotd"
    guard let url = URL(string: endpoint) else {
        throw QError.invalidURL
    }
    
    let (data, response) = try await URLSession.shared.data(from: url)
    
    guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
        throw QError.badResponse
    }
    
    do {
        let decoder = JSONDecoder()
        let quoteResponse = try decoder.decode(QuoteResponse.self, from: data)
        return quoteResponse.quote
    } catch {
        throw QError.noData
    }
}


enum QError: Error {
    case invalidURL
    case badResponse
    case noData
}
