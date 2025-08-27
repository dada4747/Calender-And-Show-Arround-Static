import UIKit

class SAFixedRoutePopupVC: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    var routes: [RouteModel] = []
    let specialCounts = [2, 6, 10, 14]
    // MARK: - Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupRoutes()
        setupCollectionView()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    // MARK: - Setup Methods
    
    private func setupRoutes() {
        routes = [
            RouteModel(hour: "08:00", label: "Route 1", imageName: "3rd_image"),
            RouteModel(hour: "09:00", label: "Route 2", imageName: "2nd_image"),
            RouteModel(hour: "10:00", label: "Route 3", imageName: "2nd_image"),
            RouteModel(hour: "11:00", label: "Route 4", imageName: "6th_image"),
            RouteModel(hour: "09:00", label: "Route 5", imageName: "2nd_image"),
            RouteModel(hour: "10:00", label: "Route 6", imageName: "2nd_image"),
            RouteModel(hour: "08:00", label: "Route 7", imageName: "3rd_image"),
            RouteModel(hour: "09:00", label: "Route 8", imageName: "2nd_image"),
            RouteModel(hour: "10:00", label: "Route 9", imageName: "2nd_image"),
            RouteModel(hour: "11:00", label: "Route 10", imageName: "6th_image"),
        ]
    }
    
    @IBAction func closebtnAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    private func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: "SAHorizontalRouteCVCell", bundle: nil), forCellWithReuseIdentifier: "SAHorizontalRouteCVCell")
        collectionView.register(UINib(nibName: "SAVerticalRouteCVCell", bundle: nil), forCellWithReuseIdentifier: "SAVerticalRouteCVCell")
        collectionView.register(UINib(nibName: "SAAddLocationCVCell", bundle: nil), forCellWithReuseIdentifier: "SAAddLocationCVCell")
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .vertical
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
            layout.sectionInset = UIEdgeInsets(top: 40, left: 10, bottom: 20, right: 10)
        }
        DispatchQueue.main.async{
            self.collectionView.reloadData()
            self.collectionView.layoutIfNeeded()
        }
    }
    private func itemFor(indexPath: IndexPath) -> RouteModel? {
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
            return RouteModel(hour: "", label: "Empty", imageName: "")

        }

        let targetIndex = isSwapRow
              ? (indexPath.item % 2 == 0 ? secondIndex : firstIndex)  // Swap row
              : (indexPath.item % 2 == 0 ? firstIndex : secondIndex)  // Normal row
          
          return stringForItem(at: targetIndex)
    }
    // Returns route string or "Add Route" for the last item
    private func stringForItem(at index: Int) -> RouteModel? {
        guard index < routes.count else { return  RouteModel(hour: "", label: "Empty", imageName: "") }
        return routes[index]

    }
    // MARK: - Debug Methods
}
// MARK: - UICollectionViewDataSource
extension SAFixedRoutePopupVC : UICollectionViewDelegate, UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int { 1 }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let totalItems = routes.count + 1
        if specialCounts.contains(routes.count) {
            return totalItems + 1
        }
        return totalItems
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard itemFor(indexPath: indexPath) != nil else {
            // Fallback cell
            return collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath)
        }
        var totalItems = routes.count + 1
        if specialCounts.contains(routes.count) {
            totalItems += 1
        }
        
        let row = indexPath.item / 2
        
        let rows = Int(ceil(Double(totalItems) / 2.0))
        let isLastRow = (row == rows - 1)
        
        
        guard let item = itemFor(indexPath: indexPath) else {
            // Fallback cell
            return collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath)
        }
        
        if isLastRow {
            if item.label == "Empty" {
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath) as! SAHorizontalRouteCVCell
                cell.lbl_route.text = "Empty"
                cell.contentView.alpha = 0.0
                return cell
            }
        }
        
        let isRowOdd = ((indexPath.item / 2) % 2 == 1) // Row is odd (1, 3, 5, ...)
        let isLastRows = (row == Int(ceil(Double(routes.count) / 2.0)) - 1)
        let isSpecialIndex = (indexPath.item % 4 == 0 || indexPath.item % 4 == 3)
        let cell: UICollectionViewCell
        let isLastCell = item.label == routes.last?.label && isLastRows

        if isSpecialIndex {
            let customCell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath) as! SAHorizontalRouteCVCell
            customCell.configure(model: item,isMirrored: isRowOdd)
            configureArrowView(for: customCell, isLastCell: isLastCell)
            cell = customCell
        } else {
            let arrowCell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAVerticalRouteCVCell", for: indexPath) as! SAVerticalRouteCVCell
            arrowCell.configure(model: item,isMirrored: isRowOdd)
            configureArrowView(for: arrowCell, isLastCell: isLastCell)
            cell = arrowCell
        }
        // Set alpha and mirror based on row type (odd/even)
        cell.contentView.alpha = 1
        cell.contentView.transform = isRowOdd ? CGAffineTransform(scaleX: -1, y: 1) : CGAffineTransform.identity
        return cell
    }
    func configureArrowView(for cell: UIView, isLastCell: Bool) {
        if let arrowView = cell.value(forKey: "arrowView") as? UIView {
            arrowView.alpha = isLastCell ? 0 : 1
        }
    }
}
// MARK: - UICollectionViewDelegateFlowLayout
extension SAFixedRoutePopupVC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let availableWidth = collectionView.bounds.width
        let width = availableWidth / 2
        return CGSize(width: width, height: 140)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let row = indexPath.item / 2
        
        let isLastRows = (row == Int(ceil(Double(routes.count) / 2.0)) - 1)
        guard let item = itemFor(indexPath: indexPath) else {
            // Fallback cell
            return
        }
        if item.label == routes.last?.label && isLastRows {
            routes.append(RouteModel(hour: "23:00", label: "Route \(routes.count + 1)", imageName: "2nd_image"))
        }
        DispatchQueue.main.async{
            self.collectionView.reloadData()
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 40, left: 0, bottom: 20, right: 0)
    }
}
