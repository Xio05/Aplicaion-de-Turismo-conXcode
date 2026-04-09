import UIKit

final class PlaceTableViewCell: UITableViewCell {

    static let identifier = "PlaceTableViewCell"

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 22)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let locationLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18)
        label.textColor = .darkGray
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let firstImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.tintColor = .systemBlue
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = UIColor.systemGray6
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let secondImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.tintColor = .systemTeal
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = UIColor.systemGray6
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let cardView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 14
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.systemGray4.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func configure(with place: Place) {
        statusLabel.text = place.isAvailable ? "Disponible" : "No disponible"
        statusLabel.textColor = place.isAvailable ? .systemTeal : .systemRed
        nameLabel.text = place.name
        locationLabel.text = place.location
        descriptionLabel.text = place.description
        if place.imageNames.indices.contains(0) {
            firstImageView.image = UIImage(systemName: place.imageNames[0])
        } else {
            firstImageView.image = UIImage(systemName: "photo")
        }
        if place.imageNames.indices.contains(1) {
            secondImageView.image = UIImage(systemName: place.imageNames[1])
        } else {
            secondImageView.image = UIImage(systemName: "photo.fill")
        }
    }
    private func setupCell() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = UIColor.systemGroupedBackground

        contentView.addSubview(cardView)

        cardView.addSubview(statusLabel)
        cardView.addSubview(nameLabel)
        cardView.addSubview(locationLabel)
        cardView.addSubview(firstImageView)
        cardView.addSubview(secondImageView)
        cardView.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([

            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),

            statusLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            statusLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            statusLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            nameLabel.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 8),
            nameLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            locationLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            locationLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            locationLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            firstImageView.topAnchor.constraint(equalTo: locationLabel.bottomAnchor, constant: 16),
            firstImageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            firstImageView.widthAnchor.constraint(equalToConstant: 90),
            firstImageView.heightAnchor.constraint(equalToConstant: 90),

            secondImageView.topAnchor.constraint(equalTo: locationLabel.bottomAnchor, constant: 16),
            secondImageView.leadingAnchor.constraint(equalTo: firstImageView.trailingAnchor, constant: 12),
            secondImageView.widthAnchor.constraint(equalToConstant: 90),
            secondImageView.heightAnchor.constraint(equalToConstant: 90),

            descriptionLabel.topAnchor.constraint(equalTo: firstImageView.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            descriptionLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
        ])
    }
}
