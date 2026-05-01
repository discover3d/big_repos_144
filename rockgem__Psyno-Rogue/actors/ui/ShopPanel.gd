extends Panel

var current_selected




func _ready():
	for display in $DisplayBox.get_children():
		display.clicked.connect(on_clicked)


func _on_back_pressed():
	hide()


func on_clicked(own):
	current_selected = own
	
	$CanvasLayer/ConfirmControl.show()


func _on_confirm_pressed():
	
	
	ManagerBilling.payment.consumePurchase()


func _on_cancel_pressed():
	$CanvasLayer/ConfirmControl.hide()
