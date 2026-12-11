class_name Condition extends Resource



enum Result {

	PASS,

	FAIL,

}



var data:= {}


func evaluate(_data:= {}) -> Result:

	data = _data

	return Result.PASS




static func run(_data:= {}) -> Result:

	return Result.PASS