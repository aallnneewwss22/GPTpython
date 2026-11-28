from gptpython.ui.main_window import MainWindow


def test_main_window_properties(qtbot):
    window = MainWindow()
    qtbot.addWidget(window)

    assert window.windowTitle() == "GPTpython"
    assert window.label.text() == "Hello World!"
