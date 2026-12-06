> **Research prototype for learning.** It is not a medical device and must not give diagnoses or treatment advice. No real patient data is used anywhere in this project.

# body-rover

**Project B: Body.** A small wheeled rover with a Pixar-lamp-style neck (three joints: turn, lean, tilt). The head carries a camera, a light ring, a microphone and a speaker. A Raspberry Pi is the brain and an Arduino is the "spinal cord" that drives motors and servos. Part of the `care-companion` project.

**Test away from people at first** (motors, servos, batteries). Label every demo as a prototype.

## The actions (fixed interface)
The runtime talks to the robot through these only:
- `look()` returns what the camera sees
- `turn(angle)`
- `move(distance)`
- `say(text)`
- `express(name)` plays a named animation from a fixed library and sets the light ring
- optional, read-only: `read_sensor()` (hobby sensor, not a medical measurement)

The model picks animation names, never raw servo angles or motor commands.

## The neck works when (Week 5)
- [ ] All three joints move smoothly and hold a pose without buzzing or drooping
- [ ] The head stays steady when the base drives and stops, with no wobble
- [ ] It does not tip at full reach, including when turning or braking
- [ ] The wires survive 100 full movements without snagging or pulling loose

Keep the look flexible until all four pass. Start with a shorter neck than the concept render.

## Safety checks (wheels and joints)
- [ ] Speed cap
- [ ] Tip test with the neck raised
- [ ] No finger-sized gaps at the joints; low-torque servos
- [ ] Ultrasonic or bump stop
- [ ] Emergency stop that halts all motors and servos
- [ ] Battery low in the chassis; AA packs first, proper charger and LiPo bag if LiPo
- [ ] No unsupervised use around children, babies or pets
- [ ] It never drives into a bedroom to wake anyone

## Privacy rules
- Hardware mic mute with a visible light state; a lens cap or sliding shutter for the camera
- Face or person **detection** only, used to aim the head. No face recognition. No stored images.
- A live view of the camera, if built, is home-network only, password-protected, off by default, shows a light while on, and is never recorded.
- Camera captures and debug frames are in `.gitignore`. Do not commit images or video of people.

## Parts and wiring
Parts list, wiring diagram and power layout go in `docs/`. Motors and servos use their own supply with grounds connected.

## Layout
- `firmware/` Arduino code (motors, ultrasonic, light ring)
- `pi/` Python on the Raspberry Pi (camera, detector, animations, voice)
- `sim/` the simulated lamp and robot, so the chain still works if the hardware slips
- `docs/` wiring diagrams, parts list, photos of the build (no people)

## Results (fill in)
- Detector frames per second on the Pi:
- Delay from the end of speech to the first spoken word:
- What worked, what did not:
