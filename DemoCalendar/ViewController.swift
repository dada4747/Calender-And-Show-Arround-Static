//
//  ViewController.swift
//  DemoCalendar
//
//  Created by Rahul on 21/02/25.
//
import UIKit
class ViewController: UIViewController, CalendarViewControllerDelegate {
    func didSelectDate(_ date: Date) {
        if dateIndex == 10 {
            checkDate = date
            checkOtDate = checkDate.addingTimeInterval(24*60*60)

        }
        else{
            checkOtDate = date
        }
        updateCheckinCheckoutDate()
    }
    
    
    
    @IBOutlet weak var lbl_checkin: UILabel!
    
    @IBOutlet weak var lblCheckout: UILabel!
    
    
    var checkDate: Date = Date()
    var checkOtDate: Date = Date()
    var dateIndex: Int = 0
    var flightPrices : [[String : Any]] = [[:]]
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        for family in UIFont.familyNames {
//            print("Font family: \(family)")
//            for font in UIFont.fontNames(forFamilyName: family) {
//                print("Font name: \(font)")
//            }
//        }
        
    }
    
    @IBAction func selectCheckInCheckOut(_ sender: UIButton) {
        self.fetchFlightPrices(from: "BLR", to: "HDY", tripType: "twoway", segmentType: "0") { flightPrices in
            if let flightPrices = flightPrices {
                self.flightPrices = flightPrices
            } else {
                print("Failed to fetch flight prices.")
            }
        }
    
        let calendar_popView = Bundle.main.loadNibNamed("HorizonCalendarPopView", owner: nil, options: nil)![0] as! HorizonCalendarPopView
                dateIndex = sender.tag

        calendar_popView.delegate = self
        if sender.tag == 10 {
            calendar_popView.minSelectableDate = Date()
            calendar_popView.fareData = flightPrices

        } else {
            calendar_popView.minSelectableDate = checkDate//.addingTimeInterval(24*60*60)
        }

        UIApplication.shared.keyWindow?.addSubview(calendar_popView)
        
        
        
        
        
        
//        let STORYBOARD_MAIN : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
//        let nextObj = STORYBOARD_MAIN.instantiateViewController(withIdentifier: "CalendarViewController") as! CalendarViewController
//        dateIndex = sender.tag
//        nextObj.delegate = self
//        if sender.tag == 10 {
//            nextObj.minSelectableDate = Date()
//        } else {
//            nextObj.minSelectableDate = checkDate//.addingTimeInterval(24*60*60)
//        }
//        self.present(nextObj, animated: true)
    }
    
    func updateCheckinCheckoutDate(){
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM, yyyy"
        lbl_checkin.text = "\(formatter.string(from: checkDate))"
        lblCheckout.text = "\(formatter.string(from: checkOtDate))"
        
    }
    
    @IBAction func seatAction(_ sender: Any) {
//        loadJSONFile()
//        showMapViewHotels()
        
//        loadJSONFile()
        showAroundVC() 
//        SARentalTravelModel.adultCount = 2
//        SARentalTravelModel.childCount = 1
//        SARentalTravelModel.infantCount = 1
//        
//                let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SATravellerListVC") as! SATravellerListVC
//                self.navigationController?.pushViewController(destVC, animated: true)

//        ZigZagRoutesViewController
//        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ZigZagRoutesViewController") as! ZigZagRoutesViewController
//        self.navigationController?.pushViewController(destVC, animated: true)
        
    }
    func showAroundVC(){
        
//        CircularRouteViewController
//        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "CircularRouteViewController") as! CircularRouteViewController
//
//        self.navigationController?.pushViewController(destVC, animated: true)
////        RouteOffersViewController ShowArroundReviewViewController


        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ShowArroundReviewViewController") as! ShowArroundReviewViewController
        self.navigationController?.pushViewController(destVC, animated: true)
    }
    func showMapViewHotels(){
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "HotelMapViewController") as! HotelMapViewController

        self.navigationController?.pushViewController(destVC, animated: true)

    }

    // Function that accepts JSON data as [String: Any]
    func processJSONData(data: [String: Any]) {
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EasiAirlineVC") as! EasiAirlineVC
        self.navigationController?.pushViewController(destVC, animated: true)
    }

    func loadJSONFile() {
        // Locate JSON file in the app bundle
        if let path = Bundle.main.path(forResource: "response2", ofType: "json") {
            do {
                let fileURL = URL(fileURLWithPath: path)
                let jsonData = try Data(contentsOf: fileURL)
                
                // Convert JSON Data to Dictionary
                if let jsonDict = try JSONSerialization.jsonObject(with: jsonData, options: []) as? [String: Any] {
                    processJSONData(data: jsonDict)
//                    DHotelSearchModel.createModels(result_dict: jsonDict)
//                    showMapViewHotels()

                } else {
                    print("Failed to convert JSON to Dictionary")
                }
            } catch {
                print("Error loading JSON file: \(error.localizedDescription)")
            }
        } else {
            print("JSON file not found")
        }
    }
    
}
extension ViewController {

    func fetchFlightPrices(from: String, to: String, tripType: String, segmentType: String, completion: @escaping ([[String: Any]]?) -> Void) {
        var components = URLComponents(string: "https://ezyairlines.com/webservices/mobile/index.php/ajax/get_available_flight_prices")!
        
        // Adding query parameters
        components.queryItems = [
            URLQueryItem(name: "from", value: from),
            URLQueryItem(name: "to", value: to),
            URLQueryItem(name: "trip_type", value: tripType),
            URLQueryItem(name: "segment_type", value: segmentType)
        ]
        
        guard let url = components.url else {
            print("Invalid URL")
            completion(nil)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Error fetching flight prices: \(error.localizedDescription)")
                completion(nil)
                return
            }

            guard let data = data else {
                print("No data received")
                completion(nil)
                return
            }

            do {
                if let jsonArray = try JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]] {
                    DispatchQueue.main.async {
                        completion(jsonArray)
                        print(jsonArray)
                    }
                } else {
                    print("Failed to parse JSON")
                    completion(nil)
                }
            } catch {
                print("Error decoding JSON: \(error)")
                completion(nil)
            }
        }
        
        task.resume()
    }
}
//
//  DHotelSearchModel.swift
//  Hoetus
//
//  Created by Rahul on 14/01/24.
//
//DHotelSearchModel.createModels(result_dict: result)

import UIKit

// MARK:- DHotelSearchModel
struct DHotelSearchModel {
    
    // static info...
    static var search_id = ""
    static var booking_source = ""
    static var hotelsSearch_array: [DHotelSearchItem] = []
    static var hotelAmeitiesList: [String:String] = [:]
    static var mode = ""
    // create search items...
    static func clearModels(){
        self.hotelsSearch_array = []
        
    }
    static func createModels(result_dict: [String: Any]) {
        
        if let searchID = result_dict["search_id"] as? Int {
            self.search_id = "\(searchID)"
        }
        
        if let bookingSource = result_dict["booking_source"] as? String {
            self.booking_source = "\(bookingSource)"
        }
        if let mode = result_dict["mode"] as? String {
            self.mode = "\(mode)"
        }
        if let data_dict = result_dict["data"] as? [String: Any] {
            
            if let hotelList_dict = data_dict["HotelSearchResult"] as? [String: Any] {
                
                if let list_array = hotelList_dict["HotelResults"] as? [[String: Any]] {
                    for hotel_dict in list_array {
                        let searchItem = DHotelSearchItem.init(details: hotel_dict)
                        self.hotelsSearch_array.append(searchItem)
                    }
                }
            }
        }
        if let hotelAmenitiesList = result_dict["HotelAmenitiesList"] as? [String:String] {
            //print(hotelAmenitiesList)
            self.hotelAmeitiesList = hotelAmenitiesList
        }
        
//        DHotelFilters.getHotelssAndPrice_fromResponse()
    }
}



// MARK:- DHotelSearchItem
struct DHotelSearchItem {
    
    // elements...
    var resultIndex: String?
    var resultToken: String?
    
    var hotel_id: String?
    var hotel_name: String?
    var hotel_code: String?
    
    var latitude: Double = 0.0
    var longitude: Double = 0.0
    
    var hotel_img: String?
    var hotel_address: String?
    var hotel_location: String?
    
    var hotel_rating: Double = 0
    var hotel_class: Int = 0
    var hotel_price: Float = 0.0
    var hotel_currency = "USD"
    var hotel_gst : Float = 0.0
    var wifi = false
    var breakfast = false
    var parking = false
    var swim = false
    var gym  = false
    var smokingroom = false
    var hotelAminities: [String] = []
    var booking_source: String? = ""
    var hotel_info: [String: Any] = [:]
    var roomType: String? = ""
    var shareLink : String? = ""
    var mealType: String? = ""
    init(details: [String: Any]) {
        
        self.resultIndex = ""
        self.resultToken = ""
        
        self.hotel_id = ""
        self.hotel_name = ""
        self.hotel_code = ""
        
        self.hotel_img = ""
        self.hotel_address = ""
        self.hotel_location = ""
        self.hotel_info = details
        
        // hotels id, code, name...
        if let result_index = details["ResultIndex"] as? Int {
            self.resultIndex = String(result_index)
        }
        if let result_token = details["ResultToken"] as? String {
            self.resultToken = result_token
        }
        if let booking_source = details["booking_source"] as? String{
            self.booking_source = booking_source
        }
        if let hotelID = details["id"] as? String {
            self.hotel_id = hotelID
        }
        if let hotelName = details["HotelName"] as? String {
            self.hotel_name = hotelName
        }
        if let hotelCode = details["HotelCode"] as? String {
            self.hotel_code = hotelCode
        }
        if let latitude = details["Latitude"] as? String {
            self.latitude = Double(latitude)!
        }
        if let longitude = details["Longitude"] as? String {
            self.longitude = Double(longitude)!
        }
        
        
        
        // hotel image, address, location...
        if let hotelImg = details["HotelPicture"] as? String {
            self.hotel_img = hotelImg
        }
        if let hotelAddress = details["HotelAddress"] as? String {
            self.hotel_address = hotelAddress
        }
        if let hotelLocation = details["HotelLocation"] as? String {
            self.hotel_location = hotelLocation
        }
        
        // hotel rating, class, currency, price
        if let hotel_rate = details["StarRating"] as? Int {
            self.hotel_rating = Double(hotel_rate)
        }
        if let hotelRate = details["StarRating"] as? String {
            self.hotel_rating = Double(hotelRate) ?? 0
        }
        if let shareLink = details["share_link"] as? String {
            self.shareLink = shareLink
        }
        if let hotelClass = details["class"] as? Int {
            self.hotel_class = hotelClass
        }
        if let meals = details["room_meal_types"] as? [String] {
            self.mealType = meals.first
        }
        if let price_dict = details["Price"] as? [String: Any] {
            
            self.hotel_price = Float(String.init(describing: price_dict["RoomPrice"]!))!.rounded()
            self.hotel_gst = Float(String.init(describing: price_dict["_GST"])) ?? 0
            
            if let hotelCurrency = price_dict["currency"] as? String {
                self.hotel_currency = hotelCurrency
            }
//            if let hotel_gst = price_dict["_GST"] as? String {
//                self.hotel_gst = Int!
//            }
        }
        if let rooms = details["rooms"] as? [String] {
            if rooms.isEmpty {
                roomType = "Room Type Not Available"
            }else{
                self.roomType = rooms.first
            }
        }
        // amenities...
        if let amenities_dict = details["HotelAmenities"] as? [String] {
            print(amenities_dict)
            self.hotelAminities = amenities_dict
            
//            amenities_dict.forEach { item in
//                if item.lowercased().contains("wifi"){
//                    self.wifi = true
//                }else if item.lowercased().contains("breakfast"){
//                    self.breakfast = true
//
//                }else if item.lowercased().contains("parking"){
//                                    self.parking = true
//
//                }else if item.lowercased().contains("pool") || item.lowercased().contains("swimming") {
//                                    self.swim = true
//
//                }else if item.lowercased().contains("gym") {
//                    self.gym = true
//                }else if item.lowercased().contains("Non-smoking rooms") {
//                    self.smokingroom = true
//                }
//            }
        }
    }
}
/*class CircularRouteViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    private var collectionView: UICollectionView!
    private var routes: [(imageName: String, name: String)] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupRoutes()
        setupCollectionView()
    }
    
    private func setupRoutes() {
        routes = [
            ("start_image", "First"), ("1st_image", "Second"),
            ("3rd_image", "Third"), ("4th_image", "Fourth"),
            ("5th_image", "Fifth")//, ("6th_image", "Sixth"),
            //            ("6th_image", "Seventh"), ("6th_image", "eight")
        ]
    }
    
    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 0
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(RouteCell.self, forCellWithReuseIdentifier: "RouteCell")
        
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        var total = 0
        if routes.count % 2 == 0 {
            total = routes.count * 2
        }else{
            total = (routes.count * 2) + 2
        }
        
        return total //routes.count * 2 - 1//
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RouteCell", for: indexPath) as! RouteCell
        // Hide cells after the last visible place cell
        var totalPlaceCells = routes.count - 2
        
        if routes.count % 2 == 0 {
            totalPlaceCells = routes.count - 2
        }else{
            totalPlaceCells = routes.count - 2
        }
        
        
        
        let row = indexPath.item / 4 // Calculate the row number (0-based)
        print("row:\(row) item:\(indexPath.item)")
        let isReversed = row % 2 == 1 // Reverse every second row
        
        let adjustedIndex = isReversed ? ((row + 1) * 4 - 1) - (indexPath.item % 4) : indexPath.item
        let placeIndex = adjustedIndex / 2
        print("placed index:\(placeIndex)")
        
        if adjustedIndex % 2 == 0, placeIndex < routes.count {
            let route = routes[placeIndex]
            //            print("placed route:\(route.name)")
            cell.configure(with: route.imageName, name: route.name, isArrow: false)
        } else {
            if placeIndex > totalPlaceCells  {
                cell.isHidden = true
            }else{
                cell.isHidden = false
                
                let isFirstInRow = (indexPath.item % 4 == 0)
                let isLastInRow = ((indexPath.item + 1) % 4 == 0)
                var arrowImage: String = "arrow_center_special"
                var shouldMirror = false
                
                if isFirstInRow {
                    arrowImage = "arrow_right_special"
                    shouldMirror = isReversed
                } else if isLastInRow {
                    arrowImage = "arrow_left_special"
                    shouldMirror = true
                } else {
                    arrowImage = "arrow_center_special"
                    // For center arrows: mirror only for odd rows
                    shouldMirror = row % 2 == 0 ? false : true
                }
                
                cell.configure(with: arrowImage, name: "", isArrow: true, isMirrored: shouldMirror)
            }
            // Arrow Logic
            
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width / 4 - 16
        return CGSize(width: width, height: 80)
    }
}

class RouteCell: UICollectionViewCell {
    private let imageView = UIImageView()
    private let nameLabel = UILabel()
    private let arrowView = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupUI() {
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        
        nameLabel.textAlignment = .center
        nameLabel.font = .systemFont(ofSize: 14, weight: .medium)
        
        arrowView.backgroundColor = .darkGray
        
        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(arrowView)
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        arrowView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            imageView.widthAnchor.constraint(equalToConstant: 40),
            imageView.heightAnchor.constraint(equalToConstant: 40),
            
            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 4),
            nameLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            arrowView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            arrowView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            arrowView.widthAnchor.constraint(equalToConstant: 40),
            arrowView.heightAnchor.constraint(equalToConstant: 2)
        ])
    }
    func configure(with imageName: String, name: String, isArrow: Bool, isMirrored: Bool = false) {
        if isArrow {
            imageView.isHidden = false
            nameLabel.isHidden = true
            arrowView.isHidden = true
            imageView.image = UIImage(named: imageName)
            imageView.contentMode = .scaleAspectFit
            
            // Apply mirror transformation if needed
            imageView.transform = isMirrored ? CGAffineTransform(scaleX: -1, y: 1) : .identity
        } else {
            imageView.isHidden = false
            nameLabel.isHidden = false
            arrowView.isHidden = true
            imageView.image = UIImage(named: imageName)
            nameLabel.text = name
            imageView.transform = .identity // Reset transform for normal images
        }
    }
}
*/

// UIButton Corner Radios Designable
@IBDesignable
class CRButton: UIButton {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet {
            layer.cornerRadius = cornerRadius
        }
    }
    
    @IBInspectable var maskBounds: Bool = false {
        didSet {
            layer.masksToBounds = maskBounds
        }
    }
    
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet {
            layer.borderWidth = borderWidth
        }
    }
    
    @IBInspectable var borderColor: UIColor = UIColor.clear {
        didSet {
            layer.borderColor = borderColor.cgColor
        }
    }
    
    @IBInspectable var circleRadius: Bool = false
    
    override open func layoutSubviews() {
        super.layoutSubviews()
        
        // dynamic radius...
        if circleRadius == true {
            layer.cornerRadius = frame.size.height / 2
        }
    }
}
// UIView Corner Radiuls Designable
@IBDesignable
class CRView: UIView {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet {
            layer.cornerRadius = cornerRadius
        }
    }
    
    @IBInspectable var maskBounds: Bool = false {
        didSet {
            layer.masksToBounds = maskBounds
        }
    }
    
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet {
            layer.borderWidth = borderWidth
        }
    }
    
    @IBInspectable var borderColor: UIColor = UIColor.clear {
        didSet {
            layer.borderColor = borderColor.cgColor
        }
    }
}
@IBDesignable
class CardView: UIView {

    @IBInspectable var cornerRadius: CGFloat = 5 //10
    @IBInspectable var shadowOffsetWidth: Int = 1 //1
    @IBInspectable var shadowOffsetHeight: Int = 3 //2
    @IBInspectable var shadowColor: UIColor? = UIColor.darkGray //UIColor.lightGray
    @IBInspectable var shadowOpacity: Float = 0.5

    override func layoutSubviews() {

        layer.cornerRadius = cornerRadius
        let shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: cornerRadius)

        layer.masksToBounds = false
        layer.shadowColor = shadowColor?.cgColor
        layer.shadowOffset = CGSize(width: shadowOffsetWidth, height: shadowOffsetHeight);
        layer.shadowOpacity = shadowOpacity
        layer.shadowPath = shadowPath.cgPath
    }
}
@IBDesignable
class CardViewWithShadow: UIView {
    @IBInspectable var cornerRadius: CGFloat = 8
    @IBInspectable var hasShadow: Bool = true
    @IBInspectable var shadowColor: UIColor = .darkGray
    @IBInspectable var shadowOpacity: Float = 0.3
    @IBInspectable var shadowRadius: CGFloat = 4
    @IBInspectable var borderWidth: CGFloat = 0
    @IBInspectable var borderColor: UIColor = .clear
    
    override func layoutSubviews() {
        super.layoutSubviews()

        // Apply corner radius and border
        layer.cornerRadius = cornerRadius
        layer.borderWidth = borderWidth
        layer.borderColor = borderColor.cgColor
        layer.masksToBounds = false

        if hasShadow {
            // Apply shadow on all sides
            layer.shadowColor = shadowColor.cgColor
            layer.shadowOpacity = shadowOpacity
            layer.shadowOffset = CGSize(width: 0, height: 0) // Centered shadow
            layer.shadowRadius = shadowRadius
            layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: cornerRadius).cgPath
        } else {
            // Remove shadow
            layer.shadowColor = nil
            layer.shadowOpacity = 0
            layer.shadowOffset = .zero
            layer.shadowRadius = 0
            layer.shadowPath = nil
        }
    }
}
// UIImageView Corner Radios Designable
@IBDesignable
class CRImageView: UIImageView {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet {
            layer.cornerRadius = cornerRadius
        }
    }
    
    @IBInspectable var maskBounds: Bool = false {
        didSet {
            layer.masksToBounds = maskBounds
        }
    }
    
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet {
            layer.borderWidth = borderWidth
        }
    }
    
    @IBInspectable var borderColor: UIColor = UIColor.clear {
        didSet {
            layer.borderColor = borderColor.cgColor
        }
    }
    
    @IBInspectable var circleRadius: Bool = false
    
    override open func layoutSubviews() {
        super.layoutSubviews()
        
        // dynamic radius...
        if circleRadius == true {
            layer.cornerRadius = frame.size.height / 2
        }
    }
}
@IBDesignable
public class RoundedView: UIView {

    @IBInspectable public var topLeftRadius: CGFloat = 0     { didSet { setNeedsLayout() } }
    @IBInspectable public var topRightRadius: CGFloat = 0    { didSet { setNeedsLayout() } }
    @IBInspectable public var bottomLeftRadius: CGFloat = 0  { didSet { setNeedsLayout() } }
    @IBInspectable public var bottomRightRadius: CGFloat = 0 { didSet { setNeedsLayout() } }

    private var shapeLayer: CAShapeLayer?

    public override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
    }

    private func applyCustomCorners() {
        let path = UIBezierPath()

        let width = bounds.width
        let height = bounds.height

        let tr = min(topRightRadius, min(width, height) / 2)
        let tl = min(topLeftRadius, min(width, height) / 2)
        let br = min(bottomRightRadius, min(width, height) / 2)
        let bl = min(bottomLeftRadius, min(width, height) / 2)

        // Start from top-left
        path.move(to: CGPoint(x: 0 + tl, y: 0))
        path.addLine(to: CGPoint(x: width - tr, y: 0))
        path.addQuadCurve(to: CGPoint(x: width, y: tr), controlPoint: CGPoint(x: width, y: 0))
        path.addLine(to: CGPoint(x: width, y: height - br))
        path.addQuadCurve(to: CGPoint(x: width - br, y: height), controlPoint: CGPoint(x: width, y: height))
        path.addLine(to: CGPoint(x: bl, y: height))
        path.addQuadCurve(to: CGPoint(x: 0, y: height - bl), controlPoint: CGPoint(x: 0, y: height))
        path.addLine(to: CGPoint(x: 0, y: tl))
        path.addQuadCurve(to: CGPoint(x: tl, y: 0), controlPoint: CGPoint(x: 0, y: 0))
        path.close()

        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
        shapeLayer = mask
    }
}
/*
////Row 1: item 0 , item 1
////Row 2: item 3, item 2
////Row 3: item 4, item 5
////Row 4: Add cell, item 6
import UIKit

class CostomRouteTVCell: UITableViewCell {
    
    @IBOutlet weak var coll_route: UICollectionView!
    @IBOutlet weak var collectionViewHeightConstraint: NSLayoutConstraint!
    
    private var routes: [String] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupRoutes()
        setupCollectionView()
        updateCollectionViewHeight()
    }
    
    private func setupRoutes() {
        // Sample routes, replace with your object array as needed
        routes = [
            "Route 1", "Route 2", "Route 3", "Route 4",
//            "Route 5", "Route 6", "Route 7" , "Route 8", //"Route 9","Route 10",// "Route 11", "Route 12", "Route 13", "Route 14", "Route 15", "Route 16"
        ]
    }
    
    private func setupCollectionView() {
        coll_route.dataSource = self
        coll_route.delegate = self
        
        coll_route.register(UINib(nibName: "CustomRouteOffersCVCell", bundle: nil), forCellWithReuseIdentifier: "CustomRouteOffersCVCell")
        coll_route.register(UINib(nibName: "SAAddLocationCVCell", bundle: nil), forCellWithReuseIdentifier: "SAAddLocationCVCell")
        
        if let layout = coll_route.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .vertical
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
            layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        }
    }
    
    private func updateCollectionViewHeight() {
        let specialCounts = [2, 6, 10, 14]
        var totalItems = routes.count + 1 // +1 for Add Route cell
        if specialCounts.contains(routes.count) {
            totalItems += 1
        }
        let rows = Int(ceil(Double(totalItems) / 2.0))
        collectionViewHeightConstraint.constant = CGFloat(rows * 160) // Adjust height per cell
        coll_route.reloadData()
    }
    
    // Helper to get item for indexPath considering zigzag swap on every 2nd row
    private func itemFor(indexPath: IndexPath) -> String? {
        let specialCounts = [2, 6, 10, 14]
        var totalItems = routes.count + 1
        if specialCounts.contains(routes.count) {
            totalItems += 1
        }
        let row = indexPath.item / 2
        let rows = Int(ceil(Double(totalItems) / 2.0))
        let isLastRow = (row == rows - 1)
        let isSwapRow = (row % 2 == 1) // every 2nd row (1, 3, 5, ...)
        
        // Calculate indices of the two items in this row
        let firstIndex = row * 2
        let secondIndex = firstIndex + 1
        
        // Check bounds
        let totalIndex = indexPath.item
        guard totalIndex < totalItems else { return nil }
        
        if isLastRow && specialCounts.contains(routes.count) {
            if indexPath.item % 2 == 0 {
                return "Empty" // Alpha cell on left for this specific pattern
            } else {
                return "Add Route" // Add Route always on right side
            }
        }
        
        if isSwapRow {
            // On swap rows, reverse order: secondIndex, firstIndex
            if indexPath.item % 2 == 0 {
                return stringForItem(at: secondIndex)
            } else {
                return stringForItem(at: firstIndex)
            }
        } else {
            // Normal order rows
            if indexPath.item % 2 == 0 {
                return stringForItem(at: firstIndex)
            } else {
                return stringForItem(at: secondIndex)
            }
        }
    }
    
    // Returns route string or "Add Route" for the last item
    private func stringForItem(at index: Int) -> String? {
        if index == routes.count {
            return "Add Route"
        } else if index < routes.count {
            return routes[index]
        }
        return nil
    }
}

// MARK: - UICollectionViewDataSource
extension CostomRouteTVCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func numberOfSections(in collectionView: UICollectionView) -> Int { 1 }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let specialCounts = [2, 6, 10, 14]
        let totalItems = routes.count + 1 // +1 for Add Route cell
        
        // If the route count is one of the special counts, add one more item (Empty + Add Route)
        if specialCounts.contains(routes.count) {
            return totalItems + 1
        }
        
        return totalItems
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let item = itemFor(indexPath: indexPath) else {
            // Fallback cell
            return collectionView.dequeueReusableCell(withReuseIdentifier: "CustomRouteOffersCVCell", for: indexPath)
        }
        let specialCounts = [2, 6, 10, 14]
        var totalItems = routes.count + 1
        if specialCounts.contains(routes.count) {
            totalItems += 1
        }

        let row = indexPath.item / 2
        let isRowEven = (row % 2 == 0) ? "Even" : "Odd"
        print("Row \(row) is \(isRowEven), Route: \(item ?? "Unknown"), Index: \(indexPath.item)")
        let rows = Int(ceil(Double(totalItems) / 2.0))
        let isLastRow = (row == rows - 1)
        
        guard let item = itemFor(indexPath: indexPath) else {
            // Fallback cell
            return collectionView.dequeueReusableCell(withReuseIdentifier: "CustomRouteOffersCVCell", for: indexPath)
        }
        print(indexPath.item)
        print(routes.count)
        if isLastRow {
            if item == "Empty" {
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CustomRouteOffersCVCell", for: indexPath) as! CustomRouteOffersCVCell
                cell.lbl_route.text = "Empty"
    //            cell.contentView.isHidden = true
                cell.contentView.alpha = 0.5
                return cell
            }
        }
        
        if item == "Add Route" {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAAddLocationCVCell", for: indexPath) as! SAAddLocationCVCell
            cell.delegate = self
            return cell
        }
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CustomRouteOffersCVCell", for: indexPath) as! CustomRouteOffersCVCell
        cell.lbl_route.text = item
        cell.contentView.alpha = 1
        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension CostomRouteTVCell: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let availableWidth = collectionView.bounds.width
        let width = availableWidth / 2
        return CGSize(width: width, height: 160)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}
// MARK: - SAAddLocationCVCellDelegate
extension CostomRouteTVCell: SAAddLocationCVCellDelegate {
    func didTapAddPlace() {
        // Add new route to the routes array
        routes.append("Route \(routes.count + 1)")
        print("Added Route \(routes.count)")
        updateCollectionViewHeight()
    }
}
*/
extension UIView {
    
    func viewShadow() {
        
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowOpacity = 1
        self.layer.shadowRadius = 1.0
        self.layer.shadowColor = UIColor.lightGray.cgColor
    }
}
struct DateFormatterHelper {
    
    static func formatDateAndTime(from input: String) -> (date: String, time: String)? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")
        
        guard let date = inputFormatter.date(from: input) else {
            return nil
        }
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let dateString = dateFormatter.string(from: date)
        
        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "hh:mm a"
        let timeString = timeFormatter.string(from: date)
        
        return (dateString, timeString)
    }
}
