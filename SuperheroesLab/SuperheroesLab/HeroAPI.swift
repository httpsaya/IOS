import UIKit

// One request loads every hero. Images use URLSession too.
final class HeroAPI {
    static let shared = HeroAPI()
    private let imageCache = NSCache<NSURL, UIImage>()
    private init() {}

    func fetchHeroes(completion: @escaping (Result<[Hero], Error>) -> Void) {
        let url = URL(string: "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json")!
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error { completion(.failure(error)); return }
            guard let data = data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            do { completion(.success(try JSONDecoder().decode([Hero].self, from: data))) }
            catch { completion(.failure(error)) }
        }.resume()
    }

    func image(at url: URL?, completion: @escaping (UIImage?) -> Void) {
        guard let url = url else { DispatchQueue.main.async { completion(nil) }; return }
        if let image = imageCache.object(forKey: url as NSURL) {
            DispatchQueue.main.async { completion(image) }
            return
        }
        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            let image = data.flatMap(UIImage.init(data:))
            if let image = image { self?.imageCache.setObject(image, forKey: url as NSURL) }
            DispatchQueue.main.async { completion(image) }
        }.resume()
    }
}
