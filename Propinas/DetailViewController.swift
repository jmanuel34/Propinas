//
//  DetailViewController.swift
//  Propinas
//
//  Created by Tardes on 5/3/26.
//

import UIKit

class DetailViewController: UIViewController {
    var totalRecibido: Double = 0.0

    @IBOutlet weak var resultado: UILabel!
    
    @IBOutlet weak var empleados: UILabel!
    
    //@IBOutlet weak var stepper: UIStepper!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Configuración inicial del stepper
                //stepper.minimumValue = 1
                //stepper.value = 1
        actualizarCalculos(numEmpleados: 1)
    }
    @IBAction func stepperCambiado(_ sender: UIStepper) {
        actualizarCalculos(numEmpleados: Int(sender.value))
    }
    
    func actualizarCalculos(numEmpleados: Int) {
            empleados.text = "Empleados: \(numEmpleados)"
            
            let division = totalRecibido / Double(numEmpleados)
            resultado.text = String(format: "Cada uno recibe: %.2f €", division)
        }


}
