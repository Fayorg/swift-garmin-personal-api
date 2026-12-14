import Foundation

public struct Endpoint<Response: Sendable>: Sendable {
    public let path: String
    public let query: [URLQueryItem]
    public let accept: String
    let decodeResponse: @Sendable (RawResponse) throws -> Response

    public init(
        path: String,
        query: [URLQueryItem] = [],
        accept: String = "application/json",
        decode: @escaping @Sendable (RawResponse) throws -> Response
    ) {
        self.path = path
        self.query = query
        self.accept = accept
        self.decodeResponse = decode
    }

    public func decode(_ raw: RawResponse) throws -> Response {
        try decodeResponse(raw)
    }

    public var pathAndQuery: String {
        guard !query.isEmpty else {
            return path
        }
        var components = URLComponents()
        components.queryItems = query
        return path + "?" + (components.percentEncodedQuery ?? "")
    }
}

extension Endpoint where Response: Decodable {
    public init(path: String, query: [URLQueryItem] = [], accept: String = "application/json") {
        self.init(path: path, query: query, accept: accept, decode: { raw in
            try Endpoint.decodeJSON(Response.self, from: raw)
        })
    }

    static func decodeJSON(_ type: Response.Type, from raw: RawResponse) throws -> Response {
        if raw.isEmpty, let emptyType = Response.self as? any EmptyResponseRepresentable.Type,
           let empty = emptyType.emptyResponse as? Response {
            return empty
        }
        do {
            return try JSONDecoder().decode(Response.self, from: raw.data)
        } catch {
            throw GarminAPIError.decoding(underlying: error, body: GarminPersonalAPIClient.truncatedBody(raw.data))
        }
    }
}

public protocol EmptyResponseRepresentable {
    static var emptyResponse: Self { get }
}

extension Optional: EmptyResponseRepresentable {
    public static var emptyResponse: Optional<Wrapped> { nil }
}

extension Array: EmptyResponseRepresentable {
    public static var emptyResponse: [Element] { [] }
}

struct QueryBuilder {
    private(set) var items: [URLQueryItem] = []

    mutating func add(_ name: String, _ value: String?) {
        if let value {
            items.append(URLQueryItem(name: name, value: value))
        }
    }

    mutating func add(_ name: String, _ value: Int?) {
        add(name, value.map { String($0) })
    }

    mutating func add(_ name: String, _ value: Double?) {
        add(name, value.map { String($0) })
    }

    mutating func add(_ name: String, _ value: Bool?) {
        add(name, value.map { $0 ? "true" : "false" })
    }

    mutating func add(_ name: String, _ value: CalendarDate?) {
        add(name, value?.description)
    }

    mutating func add(_ name: String, _ values: [String]?) {
        for value in values ?? [] {
            items.append(URLQueryItem(name: name, value: value))
        }
    }
}

public struct ActivitySearchQuery: Sendable, Hashable {
    public var start: Int?
    public var limit: Int?
    public var startDate: CalendarDate?
    public var endDate: CalendarDate?
    public var favorite: Int?
    public var sortBy: String?
    public var sortOrder: String?
    public var excludeChildren: Bool?
    public var search: String?
    public var activityType: String?
    public var activitySubType: String?
    public var eventType: String?
    public var minDistance: Int?
    public var maxDistance: Int?
    public var minDuration: Int?
    public var maxDuration: Int?
    public var minElevation: Int?
    public var maxElevation: Int?
    public var upperLatitude: Double?
    public var rightLongitude: Double?
    public var lowerLatitude: Double?
    public var leftLongitude: Double?
    public var lowerMaxDepth: Int?
    public var upperMaxDepth: Int?
    public var decoDive: Bool?
    public var minElapsedDuration: Int?
    public var maxElapsedDuration: Int?
    public var minBottomTime: Int?
    public var maxBottomTime: Int?
    public var minAvgPower: Int?
    public var excludedActivitySubType: [String]?
    public var requiredField: [String]?

    public init(
        start: Int? = nil,
        limit: Int? = nil,
        startDate: CalendarDate? = nil,
        endDate: CalendarDate? = nil,
        activityType: String? = nil,
        sortBy: String? = nil,
        sortOrder: String? = nil,
        excludeChildren: Bool? = nil
    ) {
        self.start = start
        self.limit = limit
        self.startDate = startDate
        self.endDate = endDate
        self.activityType = activityType
        self.sortBy = sortBy
        self.sortOrder = sortOrder
        self.excludeChildren = excludeChildren
    }

    var queryItems: [URLQueryItem] {
        var query = QueryBuilder()
        query.add("start", start)
        query.add("limit", limit)
        query.add("favorite", favorite)
        query.add("sortOrder", sortOrder)
        query.add("excludeChildren", excludeChildren)
        query.add("sortBy", sortBy)
        query.add("search", search)
        query.add("activityType", activityType)
        query.add("activitySubType", activitySubType)
        query.add("eventType", eventType)
        query.add("minDistance", minDistance)
        query.add("maxDistance", maxDistance)
        query.add("minDuration", minDuration)
        query.add("maxDuration", maxDuration)
        query.add("minElevation", minElevation)
        query.add("maxElevation", maxElevation)
        query.add("startDate", startDate)
        query.add("endDate", endDate)
        query.add("upperLatitude", upperLatitude)
        query.add("rightLongitude", rightLongitude)
        query.add("lowerLatitude", lowerLatitude)
        query.add("leftLongitude", leftLongitude)
        query.add("lowerMaxDepth", lowerMaxDepth)
        query.add("upperMaxDepth", upperMaxDepth)
        query.add("decoDive", decoDive)
        query.add("minElapsedDuration", minElapsedDuration)
        query.add("maxElapsedDuration", maxElapsedDuration)
        query.add("minBottomTime", minBottomTime)
        query.add("maxBottomTime", maxBottomTime)
        query.add("minAvgPower", minAvgPower)
        query.add("excludedActivitySubType", excludedActivitySubType)
        query.add("requiredField", requiredField)
        return query.items
    }
}
