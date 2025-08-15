//
//  BrandEndpoint.swift
//
//
//  Created by Abdelrahman Mohamed on 15.08.2025.
//

import Foundation
import NetworkLayer

public enum BrandEndpoint {
    case getHomeSections(page: Int?)
}
 
extension BrandEndpoint: Endpoint {
    
    // Base URL for the API
    public var baseURL: String {
        return "https://api-v2-b2sit6oh3a-uc.a.run.app"
    }
    
    // Path for each case
    public var path: String {
        switch self {
        case .getHomeSections(page: let page):
            if let page = page {
                return "home_sections?page=\(page)"
            } else {
                return "home_sections"
            }
        }
    }
    
    // HTTP method for each case
    public var method: HTTPMethod {
        switch self {
        case .getHomeSections:
            return .get
        }
    }
    
    // Parameters are nil for GET requests
    public var parameters: [String: Any]? {
        return nil
    }
    
    // Content type for requests
    public var contentType: String {
        return "application/json"
    }
}
