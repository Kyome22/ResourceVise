/*
 TemporaryFileCleanupResult.swift
 DataSource

 Created by Takuto Nakamura on 2026/12/20.
 
*/

public struct TemporaryFileCleanupResult: Sendable {
    public var fileCount: Int
    public var byteCount: Int64
    public var removalErrors: [any Error]

    public init(fileCount: Int = .zero, byteCount: Int64 = .zero, removalErrors: [any Error] = []) {
        self.fileCount = fileCount
        self.byteCount = byteCount
        self.removalErrors = removalErrors
    }
}
