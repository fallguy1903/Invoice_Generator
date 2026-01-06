//
//  InventoryController.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 31/12/25.
//

import Foundation
import UIKit
internal import CoreData

class InventoryController : UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        self.title = "New Invoice"
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        showCustomerDetails()
    }
    
    func showCustomerDetails() {
        let request: NSFetchRequest<Customer> = Customer.fetchRequest()
        let context = (UIApplication.shared.delegate as! AppDelegate)
                        .persistentContainer.viewContext
        do {
            let customers = try context.fetch(request)
            
            for customer in customers {
                print(customer.name ?? "No name",
                      customer.email ?? "No email")
            }
        } catch {
            print("Fetch failed:", error)
        }
        
    }
}
