//
//  SAAvailableRentalServiceVC.swift
//  DemoCalendar
//
//  Created by Rahul on 21/05/25.
//

import UIKit

class SAAvailableRentalServiceVC: UIViewController {
    
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lbl_selectedCount: UILabel!

    var vehicles: [String: [RentalItem]] = [:]
    var selectedVehicles: [String] = []
    
    var vehicleCategories: [String] {
        return vehicles
            .filter { !$0.value.isEmpty }
            .map { $0.key }.sorted()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_selectedCount.text = "\(selectedVehicles.count) Selected"

        headerView.viewShadow()
        setupRoutes()
        setupCollectionView()
        self.navigationItem.hidesBackButton = true
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    private func setupRoutes() {
//        routes = [
//            RouteModel(hour: "12/hr", label: "Car", imageName: "ic_sa_car"),
//            RouteModel(hour: "24/hr", label: "Bike", imageName: "ic_sa_bike"),
//            RouteModel(hour: "10/hr", label: "Stay", imageName: "ic_sa_stay"),
//            RouteModel(hour: "20/hr", label: "Auto", imageName: "ic_sa_auto"),
//            RouteModel(hour: "30/hr", label: "Bicycle", imageName: "ic_sa_bicycle"),
//            RouteModel(hour: "40/hr", label: "Boat", imageName: "ic_sa_boat"),
//            RouteModel(hour: "25/hr", label: "Stay", imageName: "ic_sa_stay"),
//            RouteModel(hour: "15/hr", label: "Car", imageName: "ic_sa_car"),
//            RouteModel(hour: "10/hr", label: "Car", imageName: "ic_sa_car"),
//            
//        ]
        vehicles =  [
            "Car": [
                RentalItem(rate: "$10", name: "Audi", img: "img_car2"),
                RentalItem(rate: "$10", name: "BMW", img: "img_car"),
                RentalItem(rate: "$10", name: "Ferrari", img: "img_car1")

            ],

            "Bike": [
                RentalItem(rate: "$12", name: "FZS", img: "img_bike1"),
                RentalItem(rate: "$10", name: "Pulsar", img: "img_bike"),
                RentalItem(rate: "$12", name: "Ather EV", img: "img_bike")
            ],
            "Bicycle": [
                RentalItem(rate: "$05", name: "Honda", img: "img_bicycle1"),
                RentalItem(rate: "$09", name: "Hero", img: "img_bicycle2"),
                RentalItem(rate: "$09", name: "Aventon", img: "img_bicycle3")
            ],
            "Auto": [
                RentalItem(rate: "$05", name: "Mahindra EV", img: "img_autoMahindra"),
                RentalItem(rate: "$09", name: "Bajaj EV", img: "img_autoBajaj"),
                RentalItem(rate: "$09", name: "Treo Plus", img: "img_autoTreoPlus")
            ],
            "Stay": [
                RentalItem(rate: "$05", name: "Flat", img: "ic_stay1"),
                RentalItem(rate: "$09", name: "Room", img: "ic_stay1")
            ],
            "Boat":[
                RentalItem(rate: "$05", name: "Two Seater", img: "img_bike"),
                RentalItem(rate: "$09", name: "Cruse", img: "img_bike")
            ],
        
        ].filter{ !$0.value.isEmpty }
    }
    
    func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: "SAAvailableRetalCVCell", bundle: nil), forCellWithReuseIdentifier: "SAAvailableRetalCVCell")

    }
    
    @IBAction func backBtnAction(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func skipAction(_ sender: Any) {
        
    }
    
    @IBAction func nextBtnAction(_ sender: Any) {
        let selected = selectedVehicles
        if !selected.isEmpty {
            let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SAAvailableVehiclesVC") as! SAAvailableVehiclesVC
            destVC.allVehiclesByCategory = vehicles.filter{ !$0.value.isEmpty && selected.contains($0.key)}
            self.navigationController?.pushViewController(destVC, animated: true)
        }else{
            print("show toat atleast select one ")
        }
    }
}
extension SAAvailableRentalServiceVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return vehicleCategories.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAAvailableRetalCVCell", for: indexPath) as! SAAvailableRetalCVCell
        let isSelected = selectedVehicles.contains{$0 == vehicleCategories[indexPath.item]}
        cell.configureCell(model: vehicleCategories[indexPath.item], isSelected: isSelected)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedRoute = vehicleCategories[indexPath.row]
        
        if let index = selectedVehicles.firstIndex(where: { $0 == selectedRoute && $0 == selectedRoute }) {
            selectedVehicles.remove(at: index)
        } else {
            selectedVehicles.append(selectedRoute)
        }
        self.lbl_selectedCount.text = "\(selectedVehicles.count) Selected"
        collectionView.reloadItems(at: [indexPath])
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.width - 40) / 2
        return CGSize(width: width, height: 160)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 10, bottom: 20, right: 10)
    }
}
