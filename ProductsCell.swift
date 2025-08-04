//
//  ProductsCell.swift
//  Network2
//
//  Created by Adilzhan Otarbek on 4.08.2025.
//

import UIKit
import SnapKit

class ProductsCell: UITableViewCell {
    
    
    var task: Products?
    var delegate: ViewController?
    var index = 0
    
    lazy var cotegoryLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .boldSystemFont(ofSize: 12)
        lbl.textColor = .darkGray
        return lbl
    }()
    
    lazy var titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 15)
        return lbl
    }()
    
    func setUp(task: Products) {
        self.task = task
        cotegoryLabel.text = task.category
        titleLabel.text = task.title
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .white
        contentView.addSubview(cotegoryLabel)
        contentView.addSubview(titleLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(10)
            make.leading.equalToSuperview().offset(16)
            make.trailing.equalToSuperview().inset(16)
                    }
        cotegoryLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(16)
            make.leading.equalToSuperview().offset(16)
            make.trailing.equalToSuperview().inset(16)
            make.bottom.equalToSuperview().inset(16)

            
        }
        
        
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}
