import UIKit

final class HeroDetailViewController: UIViewController {
    var hero: Hero!
    @IBOutlet weak var heroImageView: UIImageView!
    @IBOutlet weak var heroNameLabel: UILabel!
    @IBOutlet weak var heroSubtitleLabel: UILabel!
    @IBOutlet weak var statsTitleLabel: UILabel!
    @IBOutlet var statNameLabels: [UILabel]!
    @IBOutlet var statValueLabels: [UILabel]!
    @IBOutlet var statBars: [UIProgressView]!
    @IBOutlet var infoNameLabels: [UILabel]!
    @IBOutlet var infoValueLabels: [UILabel]!

    private let red = UIColor(red: 0.90, green: 0.05, blue: 0.10, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad()
        overrideUserInterfaceStyle = .dark
        view.backgroundColor = .black
        title = "PROFILE"
        navigationItem.largeTitleDisplayMode = .never
        heroImageView.layer.cornerRadius = 14
        heroImageView.clipsToBounds = true
        heroImageView.contentMode = .scaleAspectFill
        heroImageView.backgroundColor = UIColor(white: 0.11, alpha: 1)
        heroImageView.tintColor = .darkGray
        heroImageView.image = UIImage(systemName: "person.crop.rectangle")
        heroNameLabel.text = hero.name.uppercased()
        heroNameLabel.textColor = .white
        heroNameLabel.font = .systemFont(ofSize: 30, weight: .black)
        heroSubtitleLabel.text = hero.biography.publisher.readable.uppercased()
        heroSubtitleLabel.textColor = red
        statsTitleLabel.text = "POWER LEVELS"
        statsTitleLabel.textColor = red

        // Sort storyboard outlets by vertical position (IBOutletCollection order is not guaranteed).
        func ordered<T: UIView>(_ views: [T]) -> [T] {
            views.sorted { $0.convert(.zero, to: view).y < $1.convert(.zero, to: view).y }
        }
        let names = ordered(statNameLabels)
        let values = ordered(statValueLabels)
        let bars = ordered(statBars)
        let stats: [(String, Int?)] = [
            ("Intelligence", hero.powerstats.intelligence), ("Strength", hero.powerstats.strength),
            ("Speed", hero.powerstats.speed), ("Durability", hero.powerstats.durability),
            ("Power", hero.powerstats.power), ("Combat", hero.powerstats.combat)
        ]
        for i in 0..<min(stats.count, names.count, values.count, bars.count) {
            names[i].text = stats[i].0
            names[i].textColor = .white
            values[i].text = stats[i].1.map { "\($0) / 100" } ?? "Unknown"
            values[i].textColor = red
            bars[i].progress = Float(max(0, min(100, stats[i].1 ?? 0))) / 100
            bars[i].progressTintColor = red
            bars[i].trackTintColor = UIColor(white: 0.24, alpha: 1)
        }
        let height = hero.appearance.height?.first(where: { $0.contains("cm") }) ?? hero.appearance.height?.first
        let info: [(String, String?)] = [
            ("Real name", hero.biography.fullName), ("Gender", hero.appearance.gender),
            ("Species", hero.appearance.race), ("Height", height),
            ("Eye color", hero.appearance.eyeColor), ("Hair color", hero.appearance.hairColor),
            ("Alignment", hero.biography.alignment), ("Birthplace", hero.biography.placeOfBirth)
        ]
        let infoNames = ordered(infoNameLabels)
        let infoValues = ordered(infoValueLabels)
        for i in 0..<min(info.count, infoNames.count, infoValues.count) {
            infoNames[i].text = info[i].0
            infoNames[i].textColor = .lightGray
            infoValues[i].text = info[i].1.readable
            infoValues[i].textColor = .white
        }
        HeroAPI.shared.image(at: hero.images.lg ?? hero.images.md) { [weak self] image in
            self?.heroImageView.image = image ?? UIImage(systemName: "person.crop.rectangle")
        }
    }
}
