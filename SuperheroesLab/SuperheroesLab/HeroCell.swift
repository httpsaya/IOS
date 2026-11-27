import UIKit

final class HeroCell: UITableViewCell {
    @IBOutlet weak var heroNameLabel: UILabel!
    @IBOutlet weak var genderImageView: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        backgroundColor = .black
        contentView.backgroundColor = UIColor(white: 0.10, alpha: 1)
        contentView.layer.cornerRadius = 13
        contentView.layer.masksToBounds = true
        heroNameLabel.textColor = .white
        heroNameLabel.font = .systemFont(ofSize: 20, weight: .bold)
    }

    func show(_ hero: Hero) {
        heroNameLabel.text = hero.name
        switch hero.appearance.gender?.lowercased() {
        case "male":
            genderImageView.image = UIImage(systemName: "person.fill")
            genderImageView.tintColor = .systemBlue
        case "female":
            genderImageView.image = UIImage(systemName: "person.fill")
            genderImageView.tintColor = .systemPink
        default:
            genderImageView.image = UIImage(systemName: "questionmark.circle.fill")
            genderImageView.tintColor = .gray
        }
    }

    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        UIView.animate(withDuration: 0.16) {
            self.contentView.transform = highlighted ? CGAffineTransform(scaleX: 0.96, y: 0.94) : .identity
            self.contentView.backgroundColor = UIColor(white: highlighted ? 0.22 : 0.10, alpha: 1)
        }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        heroNameLabel.text = nil
        genderImageView.image = nil
        contentView.transform = .identity
    }
}
