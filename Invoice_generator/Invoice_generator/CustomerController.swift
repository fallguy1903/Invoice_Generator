//
//  CustomerController.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 02/01/26.
//
import UIKit
import Foundation
internal import CoreData

class CustomerController: UIViewController {
    //MARK: UI Components
    
    enum dropdownType {
        case country
        case state
    }
    
    var activeDropdown : dropdownType?
    
    var tableViewTopConstraint: NSLayoutConstraint!
    var tableViewLeadingConstraint: NSLayoutConstraint!
    var tableViewTrailingConstraint: NSLayoutConstraint!
    
    var selectedCountry : String = ""
    var selectedState: String = ""
    var isDropdownVisible = false
    var countries: [Country] = []
    var states: [State] = []
    
    let tableView = UITableView()
    
    var customerNameLabel: UILabel = {
        var label = UILabel()
        label.text = "Customer Name"
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = .gray
        return label
    }()
    
    var customerName : UITextField = {
        var customerName = UITextField()
        customerName.placeholder = "Whom are you selling to?"
        customerName.borderStyle = .roundedRect
        return customerName
        
    }()
    
    var emailLabel: UILabel = {
        var label = UILabel()
        label.text = "Email"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        return label
    }()
    
    var email : UITextField = {
        let email = UITextField()
        email.borderStyle = .roundedRect
        return email
    }()
    
    var streetLabel: UILabel = {
        var label = UILabel()
        label.text = "Street"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        return label
    }()
    
    var street : UITextField = {
        let street = UITextField()
        street.borderStyle = .roundedRect
        return street
    }()
    
    var countryLabel : UILabel = {
        var label = UILabel()
        label.text = "Country"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        return label
    }()
    
    var stateLabel: UILabel = {
        var label = UILabel()
        label.text = "State"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize:14, weight: .medium)
        return label
    }()
    
    var city : UITextField = {
        let city = UITextField()
        city.borderStyle = .roundedRect
        return city
    }()
    
    
    var zip : UITextField = {
        let zip = UITextField()
        zip.borderStyle = .roundedRect
        return zip
    }()
    
    var cityLabel: UILabel = {
        var label = UILabel()
        label.text = "City"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize:14, weight: .medium)
        return label
    }()
    
    var zipLabel: UILabel = {
        var label = UILabel()
        label.text = "Zip"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize:14, weight: .medium)
        return label
    }()
    
    
    let countryButton = UIButton(type: .system)
    
    let stateButton = UIButton(type: .system)
    
    let countryStateStackView: UIStackView = {
        let countryStateStackView = UIStackView()
        countryStateStackView.axis = .horizontal
        countryStateStackView.distribution = .fillEqually
        countryStateStackView.spacing = 8
        return countryStateStackView
    }()
    
    let cityZipStackView: UIStackView = {
        let cityZipStackView = UIStackView()
        cityZipStackView.axis = .horizontal
        cityZipStackView.distribution = .fillEqually
        cityZipStackView.spacing = 8
        return cityZipStackView
    }()
    
    let doneButton : UIButton = UIButton()

    //MARK: - Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "New Customer"
        
        setupCountryButton()
        setupStateButton()
        setupStackView()
        setupCityZipStackView()
        setupSubviews()
        setupConstraints()
        setupTableView()
        fetchCountryDetails()
        setupDoneButton()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("View DId Appear")
        customerName.becomeFirstResponder()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("View will appear")
        tableView.isHidden = true
        activeDropdown = nil

        tableView.reloadData()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        print("View will disappear")
        view.endEditing(true)
        tableView.isHidden = true
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("view did disappear")
        activeDropdown = nil
        isDropdownVisible = false
    }
    

    //MARK: - setup
    
    func setupSubviews() {
        view.addSubview(customerNameLabel)
        view.addSubview(customerName)
        view.addSubview(emailLabel)
        view.addSubview(email)
        view.addSubview(streetLabel)
        view.addSubview(street)
        view.addSubview(countryStateStackView)
        view.addSubview(countryLabel)
        view.addSubview(stateLabel)
        view.addSubview(cityZipStackView)
        view.addSubview(cityLabel)
        view.addSubview(doneButton)
        view.addSubview(zipLabel)
    }
    
    
    
    func setupCountryButton() {
        countryButton.setTitle("Select Country", for: .normal)
        countryButton.backgroundColor = .systemGray5
        countryButton.layer.cornerRadius = 8
        countryButton.translatesAutoresizingMaskIntoConstraints = false
        
        countryButton.addTarget(
            self,
            action: #selector(countryButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    func setupStateButton() {
        stateButton.setTitle("Select State", for: .normal)
        stateButton.backgroundColor = .systemGray5
        stateButton.layer.cornerRadius = 8
        stateButton.translatesAutoresizingMaskIntoConstraints = false
        
        stateButton.addTarget(
            self,
            action: #selector(stateButtonTapped),
            for: .touchUpInside
        )
    }
    
    @objc func countryButtonTapped() {
        activeDropdown = .country

        updateDropdownConstraints(relativeTo: countryButton)
    }
    
    @objc func stateButtonTapped() {
        activeDropdown = .state
        updateDropdownConstraints(relativeTo: stateButton)
    }
    
    func setupStackView() {
        countryStateStackView.addArrangedSubview(countryButton)
        countryStateStackView.addArrangedSubview(stateButton)
    }
    
    func setupCityZipStackView() {
        cityZipStackView.addArrangedSubview(city)
        cityZipStackView.addArrangedSubview(zip)
    }
    
    func updateDropdownConstraints(relativeTo button: UIButton) {
        NSLayoutConstraint.deactivate([
            tableViewTopConstraint,
            tableViewLeadingConstraint,
            tableViewTrailingConstraint
        ])

        tableViewTopConstraint = tableView.topAnchor.constraint(
            equalTo: button.bottomAnchor,
            constant: 4
        )
        tableViewLeadingConstraint = tableView.leadingAnchor.constraint(
            equalTo: button.leadingAnchor
        )
        tableViewTrailingConstraint = tableView.trailingAnchor.constraint(
            equalTo: button.trailingAnchor
        )

        NSLayoutConstraint.activate([
            tableViewTopConstraint,
            tableViewLeadingConstraint,
            tableViewTrailingConstraint
        ])

        tableView.reloadData()
        tableView.isHidden = false

        UIView.animate(withDuration: 0.25) {
            self.view.layoutIfNeeded()
        }
    }
    
    func setupDoneButton() {
        
            
        doneButton.setTitle("Done", for: .normal)
        doneButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        doneButton.backgroundColor = .systemBlue
        doneButton.layer.cornerRadius = 10
        doneButton.setTitleColor(.white, for: .normal)
            
        doneButton.addTarget(
            self,
            action: #selector(doneButtonTapped),
            for: .touchUpInside
        )
    }
    
    @objc func doneButtonTapped() {
        guard let name = customerName.text,
              let email = email.text,
              let street = street.text,
              let city = city.text,
              let zip = zip.text else {
            print("Invalid Input")
            return
        }
        saveCustomers(
            name: name,
            email: email,
            street: street,
            country: selectedCountry,
            state: selectedState,
            city: city,
            zip: zip    
        )
        
        let vc = SimpleTableVC()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func saveCustomers(name: String, email: String, street: String, country: String, state: String, city: String, zip: String) {
        let context = (UIApplication.shared.delegate as! AppDelegate)
                            .persistentContainer.viewContext

            let customer = Customer(context: context)

            customer.name = name
            customer.email = email
            customer.street = street
            customer.country = country
            customer.state = state
            customer.city = city
            customer.zip = zip
            customer.createdAt = Date()

            do {
                try context.save()
                print("Customer saved")
            } catch {
                print("Save failed:", error)
            }
    }
    
}

