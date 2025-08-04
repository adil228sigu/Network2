//
//  NetWork.swift
//  Network2
//
//  Created by Adilzhan Otarbek on 4.08.2025.
//

import UIKit
import Alamofire


class NetWork {
    static let shared = NetWork()
    
    
    func getCurrencies(completion: @escaping ([Products]) -> ()) {
        let url = URL(string: "https://dummyjson.com/products")!

        AF.request(url).responseDecodable(of: ProductResponse.self) { response in
            switch response.result {
            case .success(let productResponse):
                completion(productResponse.products)
            case .failure(let error):
                print("❌ Error decoding: \(error)")
                completion([])
            }
        }
    }

}
