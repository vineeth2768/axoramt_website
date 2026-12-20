import '../models/product.dart';

/// ZENTOR product catalogue.
const List<Product> demoProducts = [
  Product(
    id: 'zentor-stirrup-bender',
    name: 'ZENTOR Automatic Stirrup Bender',
    categoryId: 'bar-bending-machinery',
    shortDescription:
        'Compact tabletop rebar & stirrup bending machine with dual angle '
        'presets and twin foot-pedal operation.',
    description:
        'The ZENTOR Automatic Stirrup Bender is built for fast, accurate '
        'stirrup and hook fabrication on site or in the rebar yard. Dual '
        'graduated angle-adjustment sliders let operators set two repeatable '
        'bend angles and switch effortlessly using the twin foot pedals, while '
        'a front emergency stop button and heavy-duty hardened bending rollers '
        'keep production safe and consistent.',
    imageId: 'assets/images/products/zentor_stirrup_bender.jpg',
    availability: Availability.inStock,
    isFeatured: true,
    highlights: [
      'Dual preset angle sliders',
      'Twin foot-pedal control',
      'Front emergency stop switch',
    ],
    specifications: [
      ProductSpec('Brand', 'ZENTOR'),
      ProductSpec('Machine type', 'Tabletop stirrup & rebar bender'),
      ProductSpec('Bending control', 'Dual angle sliders + 2 foot pedals'),
      ProductSpec('Safety', 'Front E-stop & heavy-duty side handles'),
      ProductSpec('Application', 'Rebar stirrups, hooks & light bars'),
    ],
  ),
  Product(
    id: 'zentor-concrete-mixer',
    name: 'ZENTOR Portable Concrete Mixer',
    categoryId: 'concrete-machinery',
    shortDescription:
        'Heavy-duty drum concrete mixer on 4 pneumatic wheels with tow bar '
        'and geared tilt wheel.',
    description:
        'Designed for everyday job-site concrete and mortar mixing, the ZENTOR '
        'Portable Concrete Mixer combines a deep steel mixing drum with a '
        'full-ring gear drive and an enclosed motor housing. Four wide '
        'pneumatic wheels and a hinged tow bar make positioning effortless, '
        'while the large handwheel provides smooth, controlled drum tilting.',
    imageId: 'assets/images/products/zentor_concrete_mixer.jpg',
    availability: Availability.inStock,
    isFeatured: true,
    highlights: [
      '4-wheel chassis with tow bar',
      'Full-ring gear drum drive',
      'Enclosed ventilated motor housing',
    ],
    specifications: [
      ProductSpec('Brand', 'ZENTOR'),
      ProductSpec('Chassis', '4 pneumatic wheels with tow bar'),
      ProductSpec('Drum tilt', 'Large manual handwheel'),
      ProductSpec('Drive', 'Ring-gear drum with enclosed motor box'),
      ProductSpec('Application', 'Site concrete, screed & mortar mixing'),
    ],
  ),
  Product(
    id: 'zentor-bar-bender',
    name: 'ZENTOR Heavy-Duty Bar Bending Machine',
    categoryId: 'bar-bending-machinery',
    shortDescription:
        'Industrial floor-standing rebar bender with forward/reverse push-button '
        'panel and heavy steel worktable.',
    description:
        'Built for continuous high-volume rebar processing, the ZENTOR '
        'Heavy-Duty Bar Bending Machine features a reinforced steel cabinet, '
        'a precision-machined rotary bending disc and dual side guide rails. '
        'The front control panel provides rotary power isolation, Start, Stop, '
        'Forward, Reverse and Emergency Stop controls, backed by Power, Run '
        'and Fault status indicators and an industrial 3-phase power socket.',
    imageId: 'assets/images/products/zentor_bar_bender.jpg',
    availability: Availability.inStock,
    isFeatured: true,
    highlights: [
      'Start / Stop / Forward / Reverse panel',
      'Dual rotary isolators & status lamps',
      'Industrial 3-phase power socket',
    ],
    specifications: [
      ProductSpec('Brand', 'ZENTOR'),
      ProductSpec('Machine type', 'Floor-standing heavy-duty bar bender'),
      ProductSpec('Controls', 'Start, Stop, Forward, Reverse, E-Stop'),
      ProductSpec('Indicators', 'Power, Run & Fault lamps'),
      ProductSpec('Power connection', 'Industrial 3-phase CEE socket'),
    ],
  ),
  Product(
    id: 'zentor-plate-compactor',
    name: 'ZENTOR XR750 Plate Compactor',
    categoryId: 'compaction-equipment',
    shortDescription:
        'Vibratory plate compactor powered by an XR750 163cc engine with '
        'heavy-duty steel base plate.',
    description:
        'The ZENTOR XR750 Plate Compactor delivers reliable compaction for '
        'granular soils, crushed aggregate, trenches and interlocking pavers. '
        'Driven by an XR750 163cc 4-stroke petrol engine mounted on a '
        'vibration-isolated steel frame, it features a foldable padded operator '
        'handle with throttle control, an integrated front lifting handle and '
        'a curved-edge steel compaction plate.',
    imageId: 'assets/images/products/zentor_plate_compactor.jpg',
    availability: Availability.inStock,
    isFeatured: true,
    highlights: [
      'XR750 163cc 4-stroke petrol engine',
      'Foldable padded handle with throttle',
      'Heavy-duty bevelled steel base plate',
    ],
    specifications: [
      ProductSpec('Brand', 'ZENTOR'),
      ProductSpec('Engine', 'XR750 163cc petrol engine'),
      ProductSpec('Handle', 'Foldable padded frame with throttle lever'),
      ProductSpec('Base plate', 'Heavy-duty bevelled steel plate'),
      ProductSpec('Application', 'Soil, gravel, asphalt & paver compaction'),
    ],
  ),
];
