import UIKit

class SAAddCostomRouteTVCell: UITableViewCell {
    
    @IBOutlet weak var lbl_dayNo: UILabel!
    @IBOutlet weak var lbl_dayHours: UILabel!
    
    @IBOutlet weak var lbl_routeName: UILabel!
    @IBOutlet weak var lbl_routeTime: UILabel!
    @IBOutlet weak var coll_route: UICollectionView!
    @IBOutlet weak var collectionViewHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var lbl_selectedDate: UILabel!
    @IBOutlet weak var lbl_selectedTime: UILabel!
    
    var addButtonTapped: (() -> Void)?
    var sectionIndex: Int = 0
    var parentDeleteHandler: ((Int, Int) -> Void)?
    var onTimeSelected: ((Int, Date) -> Void)?

    
    var routes: RouteGroup? 
    let specialCounts = [2, 6, 10, 14, 18, 22, 26]
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
    }
    
    
    @IBAction func addDateAndTimeBtnAction(_ sender: UIButton) {
        let tag = sender.tag // 10 for adult, 11 for child

        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .dateAndTime
        datePicker.preferredDatePickerStyle = .wheels
        
        let alert = UIAlertController(title: tag == 10 ? "Select From Time" : "Select To Time", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
        alert.view.addSubview(datePicker)
        datePicker.frame = CGRect(x: 15, y: 40, width: alert.view.bounds.width - 30, height: 200)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Select", style: .default, handler: { _ in
            self.onTimeSelected?(self.sectionIndex, datePicker.date)
        }))
        
        if let viewController = self.parentViewController {
            viewController.present(alert, animated: true)
        }
    }
    
    func configure(with: RouteGroup, section: Int){
        if let result = DateFormatterHelper.formatDateAndTime(from: with.timeAndDate) {
            print("lbldate = \(result.date)") // 26-05-2025
            print("lbltime = \(result.time)")
            lbl_selectedDate.text = result.date
            lbl_selectedTime.text = result.time
        }
  
        self.routes = with
        lbl_dayHours.text = with.routeHrs
        lbl_routeName.text = with.routeName
        lbl_routeTime.text = with.routeHrs

        self.sectionIndex = section
        
        updateCollectionViewHeight()
    }
    private func setupCollectionView() {
        coll_route.dataSource = self
        coll_route.delegate = self
        
        coll_route.register(UINib(nibName: "SAHorizontalRouteCVCell", bundle: nil), forCellWithReuseIdentifier: "SAHorizontalRouteCVCell")
        coll_route.register(UINib(nibName: "SAVerticalRouteCVCell", bundle: nil), forCellWithReuseIdentifier: "SAVerticalRouteCVCell")
        coll_route.register(UINib(nibName: "SAAddLocationCVCell", bundle: nil), forCellWithReuseIdentifier: "SAAddLocationCVCell")
        
        if let layout = coll_route.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .vertical
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
            layout.sectionInset = .zero
        }
    }
    
    
    
    private func updateCollectionViewHeight() {
        let totalItems = calculateTotalItems()
        let rows = Int(ceil(Double(totalItems) / 2.0))
        collectionViewHeightConstraint.constant = CGFloat(rows * 160)
        coll_route.reloadData()
        updateSuperviewTableViewHeight()
    }
    
    private func updateSuperviewTableViewHeight() {
        guard let tableView = self.superview(of: UITableView.self),
              let indexPath = tableView.indexPath(for: self),
              let delegate = tableView.delegate as? ShowArroundReviewViewController else {
            return
        }
        delegate.updateCellHeight(at: indexPath)
    }
    
    // Helper to get item for indexPath considering zigzag swap on every 2nd row
    private func itemFor(indexPath: IndexPath) -> RouteModel? {
        let totalItems = calculateTotalItems()
        
        guard indexPath.item < totalItems else { return nil }
        
        if let routeModel = routeModelForLastRow(at: indexPath, routesCount: routes!.routes.count, specialCounts: specialCounts) {
            return routeModel
        }
        
        let row = indexPath.item / 2
        let isSwapRow = (row % 2 == 1) // every 2nd row (1, 3, 5, ...)
        
        // Calculate indices of the two items in this row
        let firstIndex = row * 2
        let secondIndex = firstIndex + 1
        let targetIndex = isSwapRow == (indexPath.item % 2 == 0) ? secondIndex : firstIndex
        return stringForItem(at: targetIndex)
    }
    
    // Returns route string or "Add Route" for the last item
    private func stringForItem(at index: Int) -> RouteModel? {
        guard index < routes!.routes.count else {
            return RouteModel(hour: "", label: "Add Route", imageName: "")
        }
        return routes?.routes[index]
    }
    
    private func calculateTotalItems() -> Int {
        var total = routes!.routes.count + 1 // +1 for Add Route cell
        if specialCounts.contains(routes!.routes.count) {
            total += 1
        }
        return total
    }
    
    
    func routeModelForLastRow(at indexPath: IndexPath, routesCount: Int, specialCounts: [Int]) -> RouteModel? {
        let totalItems = calculateTotalItems()
        let row = indexPath.item / 2
        let rows = Int(ceil(Double(totalItems) / 2.0))
        let isLastRow = (row == rows - 1)
        
        guard isLastRow && specialCounts.contains(routesCount) else { return nil }
        
        let isLeftCell = indexPath.item % 2 == 0
        return isLeftCell ? RouteModel(hour: "", label: "Empty", imageName: "") :
        RouteModel(hour: "", label: "Add Route", imageName: "")
    }
}

// MARK: - UICollectionViewDataSource
extension SAAddCostomRouteTVCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func numberOfSections(in collectionView: UICollectionView) -> Int { 1 }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let totalItems = calculateTotalItems()
        return totalItems
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard itemFor(indexPath: indexPath) != nil else {
            // Fallback cell
            return collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath)
        }
        let totalItems = calculateTotalItems()
        
        let row = indexPath.item / 2
        let rows = Int(ceil(Double(totalItems) / 2.0))
        let isLastRow = (row == rows - 1)
        let isRowOdd = (row % 2 == 1) // Row is odd (1, 3, 5, ...)
        
        guard let item = itemFor(indexPath: indexPath) else {
            // Fallback cell
            return collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath)
        }
        
        if isLastRow {
            if item.label == "Empty" {
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath) as! SAHorizontalRouteCVCell
                cell.lbl_route.text = "Empty"
                //                cell.contentView.isHidden = true
                cell.contentView.alpha = 0.0
                return cell
            }
        }
        
        if item.label == "Add Route" {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAAddLocationCVCell", for: indexPath) as! SAAddLocationCVCell
            cell.contentView.transform = !isRowOdd ? CGAffineTransform(scaleX: -1, y: 1) : CGAffineTransform.identity
            cell.configure(isMirrored: !isRowOdd)
            cell.delegate = self
            
            return cell
        }
        
        let isSpecialIndex = (indexPath.item % 4 == 0 || indexPath.item % 4 == 3)
        let cell: UICollectionViewCell
        
        if isSpecialIndex {
            let customCell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAHorizontalRouteCVCell", for: indexPath) as! SAHorizontalRouteCVCell
            customCell.configure(model: item,isMirrored: isRowOdd)
            customCell.resetCloseViews()
            if indexPath.item != 0 {
                customCell.configureCloseView(isMirrored: isRowOdd)
            }
            customCell.removeButtonTapped = { [weak self] in
                guard let self = self,
                      let index = self.routes?.routes.firstIndex(where: { $0.label == item.label && $0.hour == item.hour }) else { return }
                self.parentDeleteHandler?(self.sectionIndex, index)
            }
            cell = customCell
        } else {
            let arrowCell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAVerticalRouteCVCell", for: indexPath) as! SAVerticalRouteCVCell
            arrowCell.configure(model: item,isMirrored: isRowOdd)
            arrowCell.configureCloseView(isMirrored: isRowOdd)
            
            arrowCell.removeButtonTapped = { [weak self] in
                guard let self = self,
                      let index = self.routes?.routes.firstIndex(where: { $0.label == item.label && $0.hour == item.hour }) else { return }
                self.parentDeleteHandler?(self.sectionIndex, index)
            }
            cell = arrowCell
        }
        // Set alpha and mirror based on row type (odd/even)
        cell.contentView.alpha = 1
        cell.contentView.transform = isRowOdd ? CGAffineTransform(scaleX: -1, y: 1) : CGAffineTransform.identity
        
        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension SAAddCostomRouteTVCell: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let availableWidth = collectionView.bounds.width
        let width = availableWidth / 2
        return CGSize(width: width, height: 160)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}
// MARK: - SAAddLocationCVCellDelegate
extension SAAddCostomRouteTVCell: SAAddLocationCVCellDelegate {
    func didTapAddPlace() {
        addButtonTapped?()
    }
}
