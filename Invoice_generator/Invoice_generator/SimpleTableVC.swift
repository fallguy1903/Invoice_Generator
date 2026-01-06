import UIKit

class SimpleTableVC: UIViewController {

    let tableView = UITableView()

    var data = [
        "Fruits": ["Apple", "Banana"],
        "Vegetables": ["Carrot", "Potato"]
    ]

    let sectionTitles = ["Fruits", "Vegetables"]

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        tableView.dataSource = self
        tableView.delegate = self
        
        setupNavigation()
    }
    func setupNavigation() {
        navigationItem.rightBarButtonItem = editButtonItem
    }

    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        tableView.setEditing(editing, animated: animated)
    }
}


extension SimpleTableVC: UITableViewDataSource, UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        return sectionTitles.count
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {

        let sectionTitle = sectionTitles[section]
        return data[sectionTitle]?.count ?? 0
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)

        let sectionTitle = sectionTitles[indexPath.section]
        let item = data[sectionTitle]![indexPath.row]

        cell.textLabel?.text = item

        return cell
    }

    func tableView(_ tableView: UITableView,
                   titleForHeaderInSection section: Int) -> String? {

        switch section {
        case 0:
            return "custom Header 1"
        case 1:
            return "custom Header 2"
        default:
            return "default"
        }
    }
     
    func tableView(_ tableView: UITableView,
                   viewForHeaderInSection section: Int) -> UIView? {

        let container = UIView()
        container.backgroundColor = .systemGray6

        let label = UILabel()
        if section == 0 {
            label.text = "CH1"
        }
        else {
            label.text = "CH2"
        }
        label.font = .boldSystemFont(ofSize: 16)

        container.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            label.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])

        return container
    }
    
    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        return 44
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        let sectionTitle = sectionTitles[indexPath.section]
        let item = data[sectionTitle]![indexPath.row]

        print("Tapped \(item) in \(sectionTitle)")
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView,
                       trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
        -> UISwipeActionsConfiguration? {

            let delete = UIContextualAction(style: .destructive,
                                            title: "Delete") { _, _, completion in

                let key = self.sectionTitles[indexPath.section]
                self.data[key]?.remove(at: indexPath.row)

                tableView.deleteRows(at: [indexPath], with: .automatic)
                completion(true)
            }

            return UISwipeActionsConfiguration(actions: [delete])
        }
    func tableView(_ tableView: UITableView,
                   canMoveRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    func tableView(_ tableView: UITableView,
                   moveRowAt sourceIndexPath: IndexPath,
                   to destinationIndexPath: IndexPath) {

        let sourceKey = sectionTitles[sourceIndexPath.section]
        let destinationKey = sectionTitles[destinationIndexPath.section]
        
        
        let movedItem = data[sourceKey]!.remove(at: sourceIndexPath.row)
        
        
        data[destinationKey]!.insert(movedItem, at: destinationIndexPath.row)
    }
}
    
