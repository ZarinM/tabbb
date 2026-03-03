//
//  PersonViewController.swift
//  todoList
//
//  Created by Зарина Муратова on 20.02.2026.
//

import UIKit

class PersonViewController: UIViewController {
    
    
    @IBOutlet weak var textfield: UITextField!
    
    @IBOutlet weak var textfield2: UITextField!
    
    
    @IBOutlet weak var textfield3: UITextField!
    
   
    var before : TaskItem?
    var after : TaskItem?
    
   
    override func viewDidLoad() {
        super.viewDidLoad()

            if let after = after {
                textfield.text = after.name
                textfield2.text = after.surname
                textfield3.text = after.phone
            }
        }
        
        // Do any additional setup after loading the view.
    
    
        
@IBAction func changes(_ sender: Any) {
    guard let name = textfield.text,
          let surname = textfield2.text,
          let phone = textfield3.text,
          !name.isEmpty,  !surname.isEmpty,  !phone.isEmpty
    else {
        print("пустой")
        return
    }
        let updatedTaskItem = TaskItem(name: name, surname: surname, phone: phone)
        do {
            if let data = UserDefaults.standard.data(forKey: "taskItemArray") {
                var array = try JSONDecoder().decode([TaskItem].self, from: data)
                if let original = before,
                    let index = array.firstIndex(where: {
                        $0.name == original.name && $0.surname == original.surname && $0.phone == original.phone
                    }) {
                    array[index] = updatedTaskItem
                    let encodedData = try JSONEncoder().encode(array)
                    UserDefaults.standard.set(encodedData, forKey: "taskItemArray")
                    navigationController?.popViewController(animated: true)
                }
                }
        } catch {
                print(error)
        }
}
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
