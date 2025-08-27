//
//  HotelMapViewController.swift
//  DemoCalendar
//
//  Created by Rahul on 24/03/25.
//

import UIKit

//class HotelMapViewController: UIViewController {
import UIKit
import UIKit
import MapKit

// MARK: - Hotels View Controller
class HotelMapViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, MKMapViewDelegate {
    var hotelsList_array: [DHotelSearchItem] = []
    private var selectedHotel: DHotelSearchItem?
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var collectionView:UICollectionView!
    
    //    private let mapView = MKMapView()
    //    private var collectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hotelsList_array = DHotelSearchModel.hotelsSearch_array
        
        selectedHotel = hotelsList_array.first // Set the first hotel as selected initially
        setupUI()
        setupMap()
        collectionView.reloadData()
    }
    //    private func fitAllAnnotations()
    private func fitAllAnnotations() {
        guard !mapView.annotations.isEmpty else { return }
        
        var zoomRect = MKMapRect.null
        for annotation in mapView.annotations {
            let annotationPoint = MKMapPoint(annotation.coordinate)
            let pointRect = MKMapRect(x: annotationPoint.x, y: annotationPoint.y, width: 0.1, height: 0.1)
            zoomRect = zoomRect.union(pointRect)
        }
        
        let edgePadding = UIEdgeInsets(top: 50, left: 50, bottom: 50, right: 50)
        mapView.setVisibleMapRect(zoomRect, edgePadding: edgePadding, animated: true)
    }
    private func setupUI() {
        view.backgroundColor = .white
        
        mapView.delegate = self
        mapView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mapView)
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 120, height: 60)
        layout.minimumLineSpacing = 10
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(HotelCollectionViewCell.self, forCellWithReuseIdentifier: "HotelCell")
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mapView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.6),
            
            collectionView.topAnchor.constraint(equalTo: mapView.bottomAnchor, constant: 10),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            collectionView.heightAnchor.constraint(equalToConstant: 80)
        ])
    }
    
    private func setupMap() {
        for hotel in hotelsList_array {
            let annotation = HotelAnnotation(hotel: hotel)
            mapView.addAnnotation(annotation)
        }
        
        //        if let firstHotel = hotelsList_array.first
        fitAllAnnotations()
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return hotelsList_array.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HotelCell", for: indexPath) as! HotelCollectionViewCell
        let hotel = hotelsList_array[indexPath.item]
        cell.configure(with: hotel, isSelected: hotel.resultToken == selectedHotel?.resultToken)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedHotel = hotelsList_array[indexPath.item]
        updateSelection()
    }
    
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        guard let hotelAnnotation = annotation as? HotelAnnotation else { return nil }
        let identifier = "HotelAnnotationView"
        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? HotelAnnotationView
        
        if annotationView == nil {
            annotationView = HotelAnnotationView(annotation: annotation, reuseIdentifier: identifier)
        }
        annotationView?.configure(with: hotelAnnotation.hotel, isSelected: hotelAnnotation.hotel.resultToken == selectedHotel?.resultToken)
        return annotationView
    }
    
    func mapView(_ mapView: MKMapView, didSelect annotation: MKAnnotation) {
        guard let hotelAnnotation = annotation as? HotelAnnotation else { return }
        selectedHotel = hotelAnnotation.hotel
        
        let region = MKCoordinateRegion(center: hotelAnnotation.coordinate,
                                        latitudinalMeters: 100, // Keep moderate zoom
                                        longitudinalMeters: 100) // Adjust as needed
        mapView.setRegion(region, animated: true)
        updateSelection()
    }
    
    private func updateSelection() {
        collectionView.reloadData()
        
        // Find the selected hotel index
        if let selectedHotel = selectedHotel, let selectedIndex = hotelsList_array.firstIndex(where: { $0.resultToken == selectedHotel.resultToken }) {
            let indexPath = IndexPath(item: selectedIndex, section: 0)
            collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        }
        
        mapView.removeAnnotations(mapView.annotations)
        setupMap()
    }
}












// MARK: - Hotel Model
//struct Hotel {
//    let name: String
//    let token: String
//    let price: Int
//    let latitude: Double
//    let longitude: Double
//}

// MARK: - Hotel Annotation
class HotelAnnotation: NSObject, MKAnnotation {
    let coordinate: CLLocationCoordinate2D
    let hotel: DHotelSearchItem

    init(hotel: DHotelSearchItem) {
        self.hotel = hotel
        self.coordinate = CLLocationCoordinate2D(latitude: hotel.latitude, longitude: hotel.longitude)
    }
}

// MARK: - Custom Pin View
//class HotelAnnotationView: MKAnnotationView {
//    private let priceLabel = UILabel()
//
//    override init(annotation: MKAnnotation?, reuseIdentifier: String?) {
//        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
//        setupView()
//    }
//
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    private func setupView() {
//        frame = CGRect(x: 0, y: 0, width: 50, height: 30)
//        layer.cornerRadius = 5
//        layer.borderWidth = 1
//        layer.borderColor = UIColor.black.cgColor
//        backgroundColor = .white
//
//        priceLabel.frame = bounds
//        priceLabel.textAlignment = .center
//        priceLabel.font = UIFont.systemFont(ofSize: 14, weight: .bold)
//        addSubview(priceLabel)
//    }
//
//    func configure(with hotel: Hotel, isSelected: Bool) {
//        priceLabel.text = "$\(hotel.price)"
//        backgroundColor = isSelected ? .blue : .white
//        priceLabel.textColor = isSelected ? .white : .black
//        frame = isSelected ? CGRect(x: 0, y: 0, width: 60, height: 40) : CGRect(x: 0, y: 0, width: 50, height: 30)
//    }
//}

// MARK: - Hotel Collection View Cell
class HotelCollectionViewCell: UICollectionViewCell {
    private let nameLabel = UILabel()
    private let priceLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        layer.cornerRadius = 5
        layer.borderWidth = 1
        layer.borderColor = UIColor.gray.cgColor
        backgroundColor = .white

        nameLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        nameLabel.textAlignment = .center

        priceLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        priceLabel.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [nameLabel, priceLabel])
        stack.axis = .vertical
        stack.spacing = 5
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    func configure(with hotel: DHotelSearchItem, isSelected: Bool) {
        nameLabel.text = hotel.hotel_name
        priceLabel.text = "$\(hotel.hotel_price)"
        backgroundColor = isSelected ? .blue : .white
        priceLabel.textColor = isSelected ? .white : .black
    }
}







class HotelAnnotationView: MKAnnotationView {
    private let containerView = UIView()
    private let backgroundImageView = UIImageView()
    private let priceLabel = UILabel()

    override init(annotation: MKAnnotation?, reuseIdentifier: String?) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        addSubview(containerView)

        // Configure Container View
        containerView.clipsToBounds = true

        // Configure Background ImageView (stretches to fill containerView)
        backgroundImageView.contentMode = .scaleToFill
        backgroundImageView.clipsToBounds = true
        containerView.addSubview(backgroundImageView)

        // Configure Price Label (centered but moved upwards)
        priceLabel.textAlignment = .center
        priceLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        priceLabel.adjustsFontSizeToFitWidth = true
        priceLabel.minimumScaleFactor = 0.8
        containerView.addSubview(priceLabel)
    }

    func configure(with hotel: DHotelSearchItem, isSelected: Bool) {
        priceLabel.text = "$\(hotel.hotel_price)"

        // Calculate dynamic width based on text size
        let textWidth = priceLabel.intrinsicContentSize.width + 32 // Adding padding
        let height = isSelected ? 56 : 41

        // Set container frame
        containerView.frame = CGRect(x: 0, y: 0, width: Int(textWidth), height: height)
        frame = containerView.frame

        // Background image fills container
        backgroundImageView.frame = containerView.bounds

        // Move Price Label slightly **UP**
        let labelYOffset: CGFloat = -5 // Adjust this value to move it more or less
        priceLabel.frame = CGRect(x: 0, y: labelYOffset, width: textWidth, height: CGFloat(height))
        priceLabel.center.x = containerView.center.x

        // Apply different styles based on selection state
        backgroundImageView.image = UIImage(named: isSelected ? "selectedBackground" : "defaultBackground")
        priceLabel.textColor = isSelected ? .white : .black
    }
}
