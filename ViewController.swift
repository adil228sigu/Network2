//
//  ViewController.swift
//  Network2
//
//  Created by Adilzhan Otarbek on 4.08.2025.
//

import UIKit
import Alamofire
class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
   
    
    
    var products = [Products]()
    
    
    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ProductsCell.self, forCellReuseIdentifier: "ProductCell")

        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .white
        view.addSubview(tableView)
        getProducts()
        tableView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.verticalEdges.equalToSuperview().inset(16)
        }
    }
    
    private func getProducts() {
        NetWork.shared.getCurrencies { products in
            DispatchQueue.main.async {
                self.products = products
                self.tableView.reloadData()
            }
        }
    }
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProductCell", for: indexPath) as? ProductsCell else {return UITableViewCell() }
        
        cell.setUp(task: products[indexPath.row])
        cell.delegate = self
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedProduct = products[indexPath.row]
        let detailVC = ProductDetailViewController(product: selectedProduct)
        navigationController?.pushViewController(detailVC, animated: true)
    }


}

