// Licensed under GPL-3.0. See LICENSE.
//
//  LookupRefinementCheck.swift
//  NookWeb
//
//  How a refinement model's JSON reply becomes the tab and history search query: whitespace is
//  collapsed, a reply too long is cut to eight words, and malformed output never becomes a query.
//
//    L=Packages/NookWeb/Sources/NookWeb/Lookup
//    swiftc $L/LookupModels.swift $L/LookupJSON.swift $L/LookupRefinement.swift \
//           Packages/NookWeb/Checks/LookupRefinementCheck.swift -o /tmp/lookup-refinement && /tmp/lookup-refinement
//

import Foundation

@main
struct LookupRefinementCheck {
    static func main() throws {
        let terms = try LookupRefinement.searchTerms(from: #"{"terms":"  staging   approvals  "}"#)
        precondition(terms == "staging approvals")
        let empty = try LookupRefinement.searchTerms(from: #"{"terms":" "}"#)
        precondition(empty.isEmpty)
        let long = try LookupRefinement.searchTerms(from: #"{"terms":"one two three four five six seven eight nine"}"#)
        precondition(long == "one two three four five six seven eight")
        do {
            _ = try LookupRefinement.searchTerms(from: "not JSON")
            preconditionFailure("Malformed provider output must not become a search query")
        } catch { }
        print("Lookup refinement checks passed")
    }
}