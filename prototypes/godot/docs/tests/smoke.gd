extends SceneTree

func _initialize():
    run.call_deferred()

func run():
    var stage = load("res://main.tscn").instantiate()
    root.add_child(stage)
    await create_timer(0.5).timeout
    assert(stage.panel == "title")
    assert(stage.profile.path == "user://lastlost-campaign-qa.dat")
    print("PASS title and QA profile, closing normally")
    stage.shutdown()
