//
//  SACustomizeRoutePopupVC.swift
//  DemoCalendar
//
//  Created by Rahul on 19/05/25.
//

import UIKit
struct Item {
    var type: String? = ""
    let id: UUID
    let name: String
    var imageName: String?
}
//struct Location {
//    let id: UUID
//    let label: String
//    let hour: String
//    var attractions: [Item]
//    var shopping: [Item]
//    var placeToEat: [Item]
//    var health: [Item]
//}

struct RouteModel {
    let hour: String
    let label: String
    let imageName: String?
//    let id: UUID? = UUID()
    var attractions: [Item]?
    var shopping: [Item]?
    var placeToEat: [Item]?
    var health: [Item]?
    
    func getItems(for category: String) -> [Item] {
        switch category {
        case "Attractions": return attractions ?? []
        case "Shopping": return shopping ?? []
        case "PlaceToEat": return placeToEat ?? []
        case "Health": return health ?? []
        default: return []
        }
    }
}

protocol PopupViewControllerDelegate: AnyObject {
    func popupViewControllerDidFinish(
        selectedData: [RouteModel]
    )
}
class SACustomizeRoutePopupVC: UIViewController {
    
    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var lbl_count: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var btn_next: UIButton!
    @IBOutlet weak var btn_skip: UIButton!
    @IBOutlet weak var view_dateSelection: CRView!
    @IBOutlet weak var view_heightDateSelection: NSLayoutConstraint!
    weak var delegate: PopupViewControllerDelegate?
//    @IBOutlet weak var view_collectionViewCHeight: NSLayoutConstraint!
    @IBOutlet weak var view_popupCHeight: NSLayoutConstraint!
    // Sample Data Initialization
    private var locations: [RouteModel] = [
        RouteModel(
            hour: "12 Hrs", label: "Hubli-Dharwad" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Agadi Thota"),
                Item(id: UUID(), name: "Utsav Rock Garden"),
                Item(id: UUID(), name: "Nrupatunga Betta"),
                Item(id: UUID(), name: "Siddharoodha Math")
            ],
            shopping: [
                Item(id: UUID(), name: "Urban Oasis Mall"),
                Item(id: UUID(), name: "Galaxy Mall")
            ],
            placeToEat: [
                Item(id: UUID(), name: "The Sigdi"),
                Item(id: UUID(), name: "Gufha"),
                Item(id: UUID(), name: "Basaveshwar Khanavali"),
                Item(id: UUID(), name: "Gurudatta Bhavan")
            ],
            health: [
                Item(id: UUID(), name: "Sushruta Hospitals"),
                Item(id: UUID(), name: "SeCURE Hospital"),
                Item(id: UUID(), name: "KIMS Hospital"),
                Item(id: UUID(), name: "Suchirayu Hospital")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Bijapur" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Gol Gumbaz"),
                Item(id: UUID(), name: "Ibrahim Rauza"),
                Item(id: UUID(), name: "Jumma Masjid"),
                Item(id: UUID(), name: "The Citadel")
            ],
            shopping: [
                Item(id: UUID(), name: "Nice Gift Centre"),
                Item(id: UUID(), name: "Patil Planet Mall"),
                Item(id: UUID(), name: "Signature Mall")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Qaswa Hills Restaurant"),
                Item(id: UUID(), name: "Anna Idli Gruha"),
                Item(id: UUID(), name: "Hanafi Restaurant"),
                Item(id: UUID(), name: "Kamat Restaurant")
            ],
            health: [
                Item(id: UUID(), name: "Adarsha Hospital"),
                Item(id: UUID(), name: "Al Ameen Medical College Hospital"),
                Item(id: UUID(), name: "Vasudeva Hospitals Pvt. Ltd"),
                Item(id: UUID(), name: "Sanjeevini Super Specialty Hospital")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Gulbarga" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Gulbarga Fort"),
                Item(id: UUID(), name: "Sharana Basaveshwara Temple"),
                Item(id: UUID(), name: "Khwaja Bande Nawaz Dargah"),
                Item(id: UUID(), name: "Buddha Vihar")
            ],
            shopping: [
                Item(id: UUID(), name: "Super Market Complex"),
                Item(id: UUID(), name: "City Centre Mall"),
                Item(id: UUID(), name: "Reliance Mall")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Hotel New Nalanda"),
                Item(id: UUID(), name: "Hotel Swagat"),
                Item(id: UUID(), name: "Hotel Mayura"),
                Item(id: UUID(), name: "Hotel Shabari")
            ],
            health: [
                Item(id: UUID(), name: "ESI Hospital"),
                Item(id: UUID(), name: "Basaveshwar Teaching and General Hospital"),
                Item(id: UUID(), name: "United Hospital"),
                Item(id: UUID(), name: "Apex Hospital")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Badami" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Badami Cave Temples"),
                Item(id: UUID(), name: "Agastya Lake"),
                Item(id: UUID(), name: "Bhutanatha Temples"),
                Item(id: UUID(), name: "Badami Fort")
            ],
            shopping: [
                Item(id: UUID(), name: "Local Handicraft Shops"),
                Item(id: UUID(), name: "Badami Market")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Hotel Mayura Chalukya"),
                Item(id: UUID(), name: "Banashree Restaurant"),
                Item(id: UUID(), name: "Hotel Anand Deluxe")
            ],
            health: [
                Item(id: UUID(), name: "Government Hospital Badami"),
                Item(id: UUID(), name: "Primary Health Centre Badami")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Pattadakal" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Pattadakal Temple Complex"),
                Item(id: UUID(), name: "Virupaksha Temple"),
                Item(id: UUID(), name: "Mallikarjuna Temple"),
                Item(id: UUID(), name: "Sangameshwara Temple")
            ],
            shopping: [
                Item(id: UUID(), name: "Local Handicraft Shops")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Hotel Mayura Chalukya"),
                Item(id: UUID(), name: "Local Eateries")
            ],
            health: [
                Item(id: UUID(), name: "Primary Health Centre Pattadakal")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Aihole" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Durga Temple"),
                Item(id: UUID(), name: "Lad Khan Temple"),
                Item(id: UUID(), name: "Ravana Phadi Cave Temple"),
                Item(id: UUID(), name: "Hucchimalli Temple")
            ],
            shopping: [
                Item(id: UUID(), name: "Local Handicraft Shops")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Hotel Mayura Chalukya"),
                Item(id: UUID(), name: "Local Eateries")
            ],
            health: [
                Item(id: UUID(), name: "Primary Health Centre Aihole")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Dandeli" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Dandeli Wildlife Sanctuary"),
                Item(id: UUID(), name: "Kavala Caves"),
                Item(id: UUID(), name: "Syntheri Rocks"),
                Item(id: UUID(), name: "Supa Dam")
            ],
            shopping: [
                Item(id: UUID(), name: "Dandeli Market"),
                Item(id: UUID(), name: "Local Handicraft Shops")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Amara Homestay Restaurant"),
                Item(id: UUID(), name: "Bison River Resort Restaurant"),
                Item(id: UUID(), name: "Local Eateries")
            ],
            health: [
                Item(id: UUID(), name: "Government Hospital Dandeli"),
                Item(id: UUID(), name: "Primary Health Centre Dandeli")
            ]
        ),
        RouteModel(
            hour: "12 Hrs", label: "Gokarna" ,imageName: "3rd_image",
            attractions: [
                Item(id: UUID(), name: "Om Beach"),
                Item(id: UUID(), name: "Kudle Beach"),
                Item(id: UUID(), name: "Mahabaleshwar Temple"),
                Item(id: UUID(), name: "Half Moon Beach")
            ],
            shopping: [
                Item(id: UUID(), name: "Gokarna Market"),
                Item(id: UUID(), name: "Local Handicraft Shops")
            ],
            placeToEat: [
                Item(id: UUID(), name: "Namaste Café"),
                Item(id: UUID(), name: "Prema Restaurant"),
                Item(id: UUID(), name: "Shree Shakti Restaurant")
            ],
            health: [
                Item(id: UUID(), name: "Government Hospital Gokarna"),
                Item(id: UUID(), name: "Primary Health Centre Gokarna")
            ]
        )
    ]
    // Updated Categories
    private let categories = ["Attractions", "Shopping", "PlaceToEat", "Health"]

    private var selectedLocations: Set<String> = []
    private var selectedData: [RouteModel] = []
    private var currentStep = 1
    

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateCountLabel()
        updatePopupHeight()
        btn_skip.isHidden = currentStep == 1
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionView.collectionViewLayout.invalidateLayout()
        collectionView.layoutIfNeeded()
    }
    private func setupUI() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.5)
            
        lbl_title.text = "Select Locations"

        collectionView.backgroundColor = .white
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: "SASelectLocationCVCell", bundle: nil), forCellWithReuseIdentifier: "SASelectLocationCVCell")
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.minimumInteritemSpacing = 0
            layout.minimumLineSpacing = 0
            layout.sectionInset = .zero
        }
        btn_next.addTarget(self, action: #selector(nextStep), for: .touchUpInside)
        btn_skip.addTarget(self, action: #selector(skipStep), for: .touchUpInside)
    }
    @IBAction func closebtnAction(_ sender: Any) {
        dismiss(animated: true)

    }
    
    private func updateCountLabel() {
        let count = collectionView.numberOfItems(inSection: 0)
        lbl_count.text = "\(count) Locations available "
    }
    @objc private func nextStep() {
        if currentStep < 5 {
            currentStep += 1
            lbl_title.text = currentStep == 1 ? "Customize Your Routes" : "Top \(categories[currentStep - 2])"
            btn_skip.isHidden = (currentStep == 1)
        } else {
            print(selectedData)
            delegate?.popupViewControllerDidFinish(selectedData: selectedData)
            dismiss(animated: true)
            return
        }
        DispatchQueue.main.async {
            self.collectionView.reloadData()
            self.collectionView.collectionViewLayout.invalidateLayout()
            self.collectionView.layoutIfNeeded()

            self.updatePopupHeight()
            self.updateCountLabel()


        }
        view.layoutIfNeeded() // Optional: remove if layout works fine without it
    }
    func updatePopupHeight(){
        var height = 300
        if currentStep > 1{
            height = height - 101 
            view_dateSelection.isHidden = true
            view_heightDateSelection.constant = 0
        }
        let count = collectionView.numberOfItems(inSection: 0)
        let rows = ceil(CGFloat(count) / CGFloat(2))
        let totalHeight = (rows * 77) + CGFloat(height)
        let maxAllowedHeight = UIScreen.main.bounds.height * 0.7

        view_popupCHeight.constant = min(totalHeight, maxAllowedHeight)
    }
    @objc private func skipStep() {
        nextStep() // Directly go to the next step
    }
    
}

// MARK: - Collection View Delegate and Data Source
extension SACustomizeRoutePopupVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard currentStep > 1 else { return locations.count }
        guard !selectedLocations.isEmpty else { return 0 }
        let category = categories[currentStep - 2]
        return selectedLocations
            .compactMap { locationName in
                locations.first(where: { $0.label == locationName })
            }
            .flatMap { getItems(for: $0, category: category) }
            .count
    }
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.bounds.width / 2
        return CGSize(width: width, height: 77)
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SASelectLocationCVCell", for: indexPath) as! SASelectLocationCVCell
        print("collectionView width:", collectionView.frame.width)
        print("cell width:", cell.frame.width)
        print("contentView width:", cell.contentView.frame.width)
        let text: String
        switch currentStep {
        case 1:
            let location = locations[indexPath.item]
            text = location.label
            cell.lbl_label.text = text
            cell.view_selection.isHidden = !selectedLocations.contains(location.label)
            cell.view_background.backgroundColor = selectedLocations.contains(location.label) ? cell.customColor : .clear
        default:
            guard !selectedLocations.isEmpty else { return cell }
            let category = categories[currentStep - 2]
            var allItems: [(locationName: String, item: Item)] = []

            for locationName in selectedLocations {
                if let location = locations.first(where: { $0.label == locationName }) {
                    let items = getItems(for: location, category: category)
                    for item in items {
                        allItems.append((locationName: locationName, item: item))
                    }
                }
            }

            guard indexPath.item < allItems.count else { return cell }
            let (locationName, item) = allItems[indexPath.item]
            text = item.name

            let isSelected = selectedData
                .first(where: { $0.label == locationName })?
                .getItems(for: category)
                .contains(where: { $0.name == item.name }) ?? false

            cell.configureCell(model: item, isSelected: isSelected)
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        switch currentStep {
        case 1:
            // Location Selection
            let location = locations[indexPath.item]
            if selectedLocations.contains(location.label) {
                selectedLocations.remove(location.label)
                selectedData.removeAll { $0.label == location.label }
            } else {
                selectedLocations.insert(location.label)
                selectedData.append(RouteModel(hour: location.hour, label: location.label, imageName: location.imageName))
            }
        default:
            // Category Item Selection
            guard !selectedLocations.isEmpty else { return }
            let category = categories[currentStep - 2]
            var allItems: [(locationName: String, item: Item)] = []

            for locationName in selectedLocations {
                if let location = locations.first(where: { $0.label == locationName }) {
                    let items = getItems(for: location, category: category)
                    for item in items {
                        allItems.append((locationName: locationName, item: item))
                    }
                }
            }
            
            guard indexPath.item < allItems.count else { return }
            let (locationName, item) = allItems[indexPath.item]

            if let index = selectedData.firstIndex(where: { $0.label == locationName }) {
                var route = selectedData[index]
                var items = route.getItems(for: category)
                if let existingIndex = items.firstIndex(where: { $0.name == item.name }) {
                    items.remove(at: existingIndex)
                } else {
                    items.append(item)
                }
                switch category {
                case "Attractions": route.attractions = items
                case "Shopping": route.shopping = items
                case "PlaceToEat": route.placeToEat = items
                case "Health": route.health = items
                default: break
                }
                selectedData[index] = route
            }
        }
        // Only reload the tapped cell for better performance and less jumpiness
        DispatchQueue.main.async {
            self.collectionView.reloadData()
            self.collectionView.collectionViewLayout.invalidateLayout()
            self.collectionView.layoutIfNeeded()

        }
    }

    // Helper method to get items based on category
    private func getItems(for location: RouteModel, category: String) -> [Item] {
        switch category {
        case "Attractions": return location.attractions!
        case "Shopping": return location.shopping!
        case "PlaceToEat": return location.placeToEat!
        case "Health": return location.health!
        default: return []
        }
    }
    
    
}

