class VisionTest < Picotest::Test
  FACE = { x: 0.1, y: 0.2, width: 0.3, height: 0.4, mouth_open: 0.5, smile: -0.6, brow: 0.7, turn: 0.8 }
  NO_LANDMARKS = { x: 0.0, y: 0.0, width: 0.0, height: 0.0, mouth_open: 0.0, smile: 0.0, brow: 0.0, turn: 0.0 }

  def message_of
    yield
    nil
  rescue => e
    e.message
  end

  def test_recognize_text_returns_the_text
    assert_equal("text of 看板.png", Vision.recognize_text("看板.png"))
  end

  def test_detect_faces_returns_a_hash_for_each_face
    assert_equal([FACE, NO_LANDMARKS], Vision.detect_faces("two.png"))
  end

  def test_an_image_without_a_face_gives_no_faces
    assert_equal([], Vision.detect_faces("empty"))
  end

  def test_an_unreadable_image_is_an_argument_error
    assert_raise(ArgumentError) { Vision.recognize_text("missing") }
    assert_raise(ArgumentError) { Vision.detect_faces("missing") }
    assert_equal("cannot read image: missing", message_of { Vision.detect_faces("missing") })
  end

  def test_a_failed_request_is_a_vision_error
    assert_raise(Vision::Error) { Vision.recognize_text("broken") }
    assert_equal("request failed", message_of { Vision.detect_faces("broken") })
    assert_equal(StandardError, Vision::Error.superclass)
  end
end

class VisionCameraTest < Picotest::Test
  def teardown
    Vision::Camera.stop
  end

  def test_start_uses_the_front_camera_and_the_default_intervals
    Vision::Camera.start
    assert_equal("1|500|2000", Vision::Camera.snapshot[:state])
  end

  def test_start_takes_the_position_and_the_intervals
    Vision::Camera.start(position: :back, interval_ms: 40, text_interval_ms: 90)
    assert_equal("0|40|90", Vision::Camera.snapshot[:state])
  end

  def test_a_snapshot_has_the_faces_and_the_text_and_a_growing_seq
    Vision::Camera.start
    first = Vision::Camera.snapshot
    assert_equal([:state, :faces, :text, :seq], first.keys)
    assert_equal([0.1, 0.0], first[:faces].map { |face| face[:x] })
    assert_equal("seen", first[:text])
    assert_equal(first[:seq] + 1, Vision::Camera.snapshot[:seq])
  end

  def test_a_stopped_camera_has_no_result
    Vision::Camera.start
    Vision::Camera.stop
    snap = Vision::Camera.snapshot
    assert_equal(["stopped", [], ""], [snap[:state], snap[:faces], snap[:text]])
  end
end
