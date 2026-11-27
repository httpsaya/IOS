import UIKit

final class HeroesViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var messageLabel: UILabel!

    private var heroes: [Hero] = []
    private let red = UIColor(red: 0.90, green: 0.05, blue: 0.10, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "HEROFLIX"
        navigationItem.prompt = "DISCOVER YOUR NEXT LEGEND"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.navigationBar.tintColor = red
        let bar = UINavigationBarAppearance()
        bar.configureWithOpaqueBackground()
        bar.backgroundColor = .black
        bar.titleTextAttributes = [.foregroundColor: UIColor.white]
        bar.largeTitleTextAttributes = [.foregroundColor: red, .font: UIFont.systemFont(ofSize: 35, weight: .black)]
        navigationController?.navigationBar.standardAppearance = bar
        navigationController?.navigationBar.scrollEdgeAppearance = bar
        navigationController?.navigationBar.compactAppearance = bar
        overrideUserInterfaceStyle = .dark
        view.backgroundColor = .black
        tableView.backgroundColor = .black
        tableView.separatorStyle = .none
        tableView.rowHeight = 86
        tableView.dataSource = self
        tableView.delegate = self
        activityIndicator.color = red
        messageLabel.textColor = .lightGray
        load()
    }

    private func load() {
        activityIndicator.startAnimating()
        messageLabel.isHidden = false
        messageLabel.text = "Loading heroes..."
        HeroAPI.shared.fetchHeroes { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.activityIndicator.stopAnimating()
                switch result {
                case .success(let heroes):
                    self.heroes = heroes
                    self.messageLabel.isHidden = !heroes.isEmpty
                    self.messageLabel.text = heroes.isEmpty ? "No heroes found" : ""
                    self.tableView.reloadData()
                case .failure:
                    self.messageLabel.text = "Unable to load heroes"
                    let alert = UIAlertController(title: "No connection", message: "Check your internet connection.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in self.load() })
                    self.present(alert, animated: true)
                }
            }
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { heroes.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HeroCell", for: indexPath) as! HeroCell
        cell.show(heroes[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let detail = storyboard!.instantiateViewController(withIdentifier: "HeroDetailViewController") as! HeroDetailViewController
        detail.hero = heroes[indexPath.row] // Pass the already-loaded hero; no second request.
        navigationController?.pushViewController(detail, animated: true)
    }
}
