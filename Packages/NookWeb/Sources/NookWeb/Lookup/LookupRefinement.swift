// Licensed under GPL-3.0. See LICENSE.
//
//  LookupRefinement.swift
//  NookWeb
//
//  Reduces the JSON reply of a refinement model to the terms sent to tab and history search.
//  Foundation only, so `Checks/LookupRefinementCheck.swift` can compile it.
//

import Foundation

public enum LookupRefinement {
    /// The terms field of the reply, at most eight whitespace-separated words within 160 characters.
    /// Malformed provider output throws instead of becoming a search query.
    public static func searchTerms(from reply: String) throws -> String {
        struct Reply: Decodable { let terms: String }
        let terms = try LookupJSON.decoded(Reply.self, from: reply).terms
        return String(terms.prefix(160)).split(whereSeparator: \.isWhitespace).prefix(8).joined(separator: " ")
    }
}