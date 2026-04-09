import UIKit



final class PlacesListViewController: UIViewController {



  private let places = Place.sampleData()



  private let tableView: UITableView = {

    let tableView = UITableView(frame: .zero, style: .plain)

    tableView.translatesAutoresizingMaskIntoConstraints = false

    tableView.separatorStyle = .none

    tableView.backgroundColor = .systemGroupedBackground

    tableView.rowHeight = UITableView.automaticDimension

    tableView.estimatedRowHeight = 260

    return tableView

  }()



  override func viewDidLoad() {

    super.viewDidLoad()

    setupUI()

    setupTableView()

  }



  private func setupUI() {

    title = "Travel App"

    view.backgroundColor = .systemGroupedBackground



    view.addSubview(tableView)



    NSLayoutConstraint.activate([

      tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),

      tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),

      tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

      tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)

    ])

  }



  private func setupTableView() {

    tableView.register(PlaceTableViewCell.self, forCellReuseIdentifier: PlaceTableViewCell.identifier)

    tableView.dataSource = self

    tableView.delegate = self

  }

}



extension PlacesListViewController: UITableViewDataSource, UITableViewDelegate {

  func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

    places.count

  }



  func tableView(

    _ tableView: UITableView,

    cellForRowAt indexPath: IndexPath

  ) -> UITableViewCell {

    guard let cell = tableView.dequeueReusableCell(

      withIdentifier: PlaceTableViewCell.identifier,

      for: indexPath

    ) as? PlaceTableViewCell else {

      return UITableViewCell()

    }



    cell.configure(with: places[indexPath.row])

    return cell

  }



  func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    let selectedPlace = places[indexPath.row]



    let alert = UIAlertController(

      title: selectedPlace.name,

      message: "Ubicación: \(selectedPlace.location)",

      preferredStyle: .alert

    )

    alert.addAction(UIAlertAction(title: "Aceptar", style: .default))

    present(alert, animated: true)

  }

}
