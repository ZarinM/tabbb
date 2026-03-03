//
//  TableViewController.swift
//  todoList
//
//  Created by Olzhas Akhmetov on 22.09.2024.
//

import UIKit

class TableViewController: UITableViewController {
    
    var arrayTask:[TaskItem] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        
        // arrayTask.append(TaskItem(name: name, surname: surname, phone: phone))
        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false
        
        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        do {
            if let data = UserDefaults.standard.data(forKey: "taskItemArray") {
                
                let array = try JSONDecoder().decode([TaskItem].self, from: data)
                
                arrayTask = array
                
                tableView.reloadData()
            }
        } catch {
            print("unable to encode \(error)")
        }
    }
    
    
    // MARK: - Table view data source
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return arrayTask.count
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")
        cell.textLabel?.text = arrayTask[indexPath.row].name + " " + arrayTask[indexPath.row].surname
        cell.detailTextLabel?.text = arrayTask[indexPath.row].phone
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(identifier: "PersonViewController") as! PersonViewController 
        vc.before = arrayTask[indexPath.row]
        vc.after = arrayTask[indexPath.row]
        navigationController?.show( vc, sender: self)
    }
  
}
