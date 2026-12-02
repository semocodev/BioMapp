/// Coarse kingdom/class the user manually tags an observation with. In v2,
/// this same tag will route the photo to the matching computer-vision model
/// instead of the user picking it by hand.
enum DomainHint { plant, insect, fungus, reptile, mammal, unknown }

/// How precise an identification is. Not every observation can be pinned to
/// species level — landing on genus or family is a valid, non-failure result.
enum TaxonRank { species, genus, family, unknown }

/// Where a [SpeciesSuggestion] came from. Only `manual` is produced in v1;
/// the rest are reserved for v2 computer-vision providers.
enum SuggestionSource {
  manual,
  plantnet,
  kindwiseInsect,
  kindwisePlant,
  customModel,
}
