import XCTest
import SwiftTreeSitter
import TreeSitterLess

final class TreeSitterLessTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_less())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading LESS grammar")
    }
}
