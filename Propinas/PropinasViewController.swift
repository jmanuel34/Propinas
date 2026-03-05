//
//  ViewController.swift
//  Propinas
//
//  Created by Tardes on 5/3/26.
//

import UIKit

class PropinasViewController: UIViewController, UITableViewDataSource {
    
    @IBOutlet weak var miTabla: UITableView!
    @IBOutlet weak var cantidad: UITextField!
    
    var listaPropinas: [Double] = []

    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaPropinas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableView.dequeueReusableCell(withIdentifier: "miTabla", for: indexPath)
        let valor = listaPropinas[indexPath.row]
        celda.textLabel?.text = "Propina: \(valor) €"
        return celda    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        listaPropinas.append(50.0)
        listaPropinas.append(35.0)
        listaPropinas.append(35.0)
        miTabla.dataSource = self
        
        
    }
    @IBAction func añadirPropina(_ sender: Any) {

        if let texto = cantidad.text, let valor = Double(texto) {
            listaPropinas.append(valor)
            miTabla.reloadData() // Actualiza la lista visualmente
            cantidad.text = "" // Limpia el campo
        }
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
            if segue.identifier == "irADetalle" {
                let pantallaDestino = segue.destination as! DetailViewController
                // Calculamos la suma total antes de enviarla
                let sumaTotal = listaPropinas.reduce(0, +)
                pantallaDestino.totalRecibido = sumaTotal
                print (sumaTotal)
            }
        }
}

