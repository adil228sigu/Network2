import UIKit
import SnapKit
import Kingfisher
class ProductDetailViewController: UIViewController {

    var product: Products
    
    init(product: Products) {
        self.product = product
        super.init(nibName: nil, bundle: nil)
    }


    lazy var imageView: UIImageView = {
        let img = UIImageView()
        img.contentMode = .scaleAspectFill
        img.clipsToBounds = true
        img.layer.cornerRadius = 8
        return img
    }()
    lazy var titleLabel: UILabel = {
        let ttl = UILabel()
        ttl.font = .boldSystemFont(ofSize: 20)
        ttl.numberOfLines = 0
        return ttl
    }()
    lazy var descriptionLabel: UILabel = {
        let lbl = UILabel()
        lbl.textColor = .darkGray
        lbl.numberOfLines = 0
        return lbl
    }()
    lazy var priceLabel: UILabel = {
        let priceLabel = UILabel()
        priceLabel.font = .systemFont(ofSize: 18)
        return priceLabel
    }()

    func setUp(product: Products) {
        self.product = product
        titleLabel.text = product.title
        descriptionLabel.text = product.description
        priceLabel.text = "Цена: $\(product.price)"
        
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
        loadImage()
    }

    private func setupUI() {
        view.addSubview(imageView)
        view.addSubview(titleLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(priceLabel)

        imageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(16)
            make.centerX.equalToSuperview()
            make.height.equalTo(200)
            make.width.equalTo(200)
        }

        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview().inset(16)
        }

        descriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview().inset(16)
        }

        priceLabel.snp.makeConstraints { make in
            make.top.equalTo(descriptionLabel.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview().inset(16)
        }
    }

    private func loadImage() {
        guard let url = URL(string: product.thumbnail) else { return }
        imageView.kf.setImage(with: url, placeholder: UIImage(systemName: "photo"))
    }

}
